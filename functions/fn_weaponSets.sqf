/*

	File: fn_weaponSets.sqf
	Author: Brainless_Ben

	Description:
	Builds the weapons of one side for every weapon class (Main, Crew, GL, Air, DMR, SR, AR, MTR, AT, AA, MMG, MAT, Handgun, Bino).
	Every weapon class has its own file Loadout_<period>\Weapon\LT_wpn_<class>.sqf with the options of that class (see those files).
	Every class is resolved in this order, the first valid result wins:
	1. Scripts\customWeapon.sqf of the mission (only the classes the file defines)
	2. the option that is selected for that class with the mission parameters (all sides share the selection)
	3. the default option of the side ("Side default" in the parameters), only logged as a fallback when a selected option failed
	4. a substitute class (SR >> DMR, GL/Crew/DMR/AR >> Main, Air >> Crew), logged
	5. Reference\LT_wpn_CUSTOM.sqf, the fallback for missions that do not come from the template, logged
	A class is valid when it holds at least one existing weapon of the right type. Invalid magazines and attachments are replaced or dropped.
	MTR is not a weapon but the mortar of the mortar team: bags and items. Without one the class stays empty.
	A customWeapon.sqf can hold the classes directly, or one HashMap per side (keys WEST, EAST, GUER).
	A customWeapon.sqf in the old format (one variable per weapon) is still read, and logged.

	Parameters:
	_this select 0 = Side of the weapons as string, "WEST", "EAST" or "GUER" (String)
	_this select 1 = Period "BASE", "GM" or "VN" (String)
	_this select 2 = Selected option per class, from the mission parameters: HashMap, class name >> option number. 0 or no entry = default option of the side (HashMap)

	Example:
	_weapons = ["WEST", "BASE", createHashMapFromArray [["Main", 4], ["AT", 0]]] call LT_fnc_weaponSets;

	Returns:
	HashMap, class name >> [weapons, magazines, attachments, extra] (see the weapon set files in Loadout_<period>\Weapon)
	MTR >> [bags, items], [] when there is no mortar

*/

private ["_roles", "_sideIdx", "_files", "_selIdx", "_defNr", "_fnc_classFile", "_fnc_option", "_ref", "_custom", "_ret", "_classes", "_chain",
	"_result", "_class", "_res", "_src", "_sub", "_summary", "_fallbacks", "_level",
	"_fnc_load", "_fnc_resolve", "_fnc_resolveMortar", "_fnc_legacy",
	"_rifle", "_rifleGL", "_rifle_Mags", "_rifle_Mags_Tr", "_rifleCrew", "_rifleCrew_Mags", "_rifleCrew_Mags_Tr",
	"_rifleAttRailIR", "_rifleAttRailFL", "_rifleAttMuzzle", "_rifleAttBipod", "_rifleAttScope", "_itemsGL", "_itemsGLNVG",
	"_rifleMark", "_rifleMark_Mags", "_rifleMarkAttRailIR", "_rifleMarkAttRailFL", "_rifleMarkAttMuzzle", "_rifleMarkAttBipod", "_rifleMarkAttScope",
	"_rifleAir", "_rifleAir_Mags", "_rifleAirAttRailIR", "_rifleAirAttRailFL", "_rifleAirAttMuzzle", "_rifleAirAttBipod", "_rifleAirAttScope",
	"_rifleAR", "_rifleAR_Mags", "_rifleARAttRailIR", "_rifleARAttRailFL", "_rifleARAttMuzzle", "_rifleARAttBipod", "_rifleARAttScope",
	"_handGun", "_handGun_Mags", "_handGunAttRailIR", "_handGunAttRailFL", "_handGunAttMuzzle", "_handGunAttBipod", "_handGunAttScope",
	"_launcher", "_launcher_Mags", "_launcherAA", "_launcherAA_Mags", "_mmg", "_mmg_Mag", "_mmg_Scope", "_mat", "_mat_Mags"];

params [
	["_unitSide", "WEST", [""]],
	["_period", "BASE", [""]],
	["_classSets", createHashMap, [createHashMap]]
];

_roles = TabletSettings get "ROLES";
_sideIdx = ["WEST", "EAST", "GUER"] find _unitSide;
_classes = ["Main", "Crew", "GL", "Air", "DMR", "SR", "AR", "MTR", "AT", "AA", "MMG", "MAT", "Handgun"];
_chain = createHashMapFromArray [["GL", "Main"], ["Crew", "Main"], ["Air", "Crew"], ["DMR", "Main"], ["SR", "DMR"], ["AR", "Main"]];

// Loads a file that returns a value of the type of _type, an error in the file gives an empty _type
_fnc_load = {
	params [["_path", "", [""]], ["_type", createHashMap]];
	private _content = nil;
	isNil {_content = call compile preprocessFileLineNumbers _path};
	if (isNil "_content") exitWith
	{
		["weaponSets", format ["%1 has an error", _path], 3] call LT_fnc_log;
		_type
	};
	if !(_content isEqualType _type) exitWith
	{
		["weaponSets", format ["%1 does not return the expected type", _path], 3] call LT_fnc_log;
		_type
	};
	_content
};

// Cleans the mortar entry: the bags of the side and the items. Returns [] when there is no valid bag
_fnc_resolveMortar = {
	params [["_entry", [], [[]]]];
	private ["_raw", "_bags", "_dropped", "_items"];

	_raw = ((_entry param [0, []]) param [_sideIdx max 0, []]) - [""];
	_bags = _raw select {isClass (configFile >> "cfgVehicles" >> _x)};
	_dropped = _raw - _bags;

	_items = (_entry param [1, []]) - [""];
	if (_dropped isNotEqualTo []) then
	{
		["weaponSets", format ["%1 MTR: class not found, dropped: %2", _unitSide, _dropped], 1] call LT_fnc_log;
	};

	if (_bags isEqualTo []) then {[]} else {[_bags, _items]}
};

// Cleans one class entry: valid weapons, magazines that fit and attachments that exist. Returns [] when there is no valid weapon
_fnc_resolve = {
	params [["_class", "", [""]], ["_entry", [], [[]]]];
	private ["_type", "_raw", "_weapons", "_dropped", "_compat", "_compatLow", "_fits", "_mags", "_m0", "_m1", "_att", "_extra", "_index", "_list", "_isMag", "_fitItems"];
	if (_entry isEqualTo []) exitWith {[]};
	if (_class == "MTR") exitWith {[_entry] call _fnc_resolveMortar};

	_type = switch (_class) do
	{
		case "Handgun": {2};
		case "AT";
		case "AA";
		case "MAT": {4};
		case "Bino": {-1};
		default {1};
	};

	// && is lazy on purpose: >> raises an error on a value that is not a string
	_raw = flatten [_entry param [0, []]];
	_weapons = _raw select {
		(_x isEqualType "") && {_x != ""} && {isClass (configFile >> "cfgWeapons" >> _x)} &&
		{(getNumber (configFile >> "cfgWeapons" >> _x >> "scope")) >= 1} &&
		{(_type < 0) || {(getNumber (configFile >> "cfgWeapons" >> _x >> "type")) == _type}}
	};
	_dropped = (_raw - _weapons) - [""];
	if (_dropped isNotEqualTo []) then
	{
		["weaponSets", format ["%1 %2: invalid or wrong type, dropped: %3", _unitSide, _class, _dropped], 1] call LT_fnc_log;
	};
	if (_weapons isEqualTo []) exitWith {[]};

	// Magazines
	_isMag = {(_this isEqualType "") && {_this != ""} && {isClass (configFile >> "cfgMagazines" >> _this)}};
	_raw = flatten [_entry param [1, []]];
	_compat = compatibleMagazines (_weapons #0);
	_compatLow = _compat apply {toLowerANSI _x};
	// A magazine has to exist and fit the weapon of this class. A weapon without a magazine list (melee) only needs an existing magazine
	_fits = {(_this call _isMag) && {(_compatLow isEqualTo []) || ((toLowerANSI _this) IN _compatLow)}};
	_mags = [];
	switch (true) do
	{
		case (_class IN ["AT", "AA", "MAT"]):
		{
			_mags = _raw select {_x call _fits};
			if (_mags isEqualTo []) then
			{
				_mags = _compat select [0, 2];
				["weaponSets", format ["%1 %2: no fitting magazine in %3, %4 used", _unitSide, _class, _raw, _mags], 1] call LT_fnc_log;
			};
			if (_mags isEqualTo []) then {_mags = [""]};
		};
		case (_class IN ["Main", "GL", "Crew"]):
		{
			_m0 = _raw param [0, ""];
			if !(_m0 call _fits) then
			{
				_m0 = _compat param [0, ""];
				["weaponSets", format ["%1 %2: magazine '%3' does not fit, '%4' used", _unitSide, _class, _raw param [0, ""], _m0], 1] call LT_fnc_log;
			};
			_m1 = _raw param [1, _m0];
			if !(_m1 call _fits) then
			{
				["weaponSets", format ["%1 %2: tracer magazine '%3' does not fit, '%4' used", _unitSide, _class, _m1, _m0], 1] call LT_fnc_log;
				_m1 = _m0;
			};
			_mags = [_m0, _m1];
		};
		case (_class == "Bino"): {_mags = []};
		// A melee weapon has no magazine, so there is nothing to replace or report
		case ((_compat isEqualTo []) && ((_raw param [0, ""]) == "")): {_mags = [""]};
		default
		{
			_m0 = _raw param [0, ""];
			if !(_m0 call _fits) then
			{
				_m0 = _compat param [0, ""];
				["weaponSets", format ["%1 %2: magazine '%3' does not fit, '%4' used", _unitSide, _class, _raw param [0, ""], _m0], 1] call LT_fnc_log;
			};
			_mags = [_m0];
		};
	};

	// Attachments [IR, flashlight, muzzle, bipod, scope]
	_att = [];
	_fitItems = (compatibleItems (_weapons #0)) apply {toLowerANSI _x};
	for "_index" from 0 to 4 do
	{
		_list = (flatten [(_entry param [2, []]) param [_index, [""]]]) select {_x isEqualType ""};
		_dropped = _list select {(_x != "") && {!isClass (configFile >> "cfgWeapons" >> _x)}};
		if (_dropped isNotEqualTo []) then
		{
			["weaponSets", format ["%1 %2: attachment not found, dropped: %3", _unitSide, _class, _dropped], 1] call LT_fnc_log;
			_list = _list - _dropped;
		};
		// Exists but does not fit this weapon: only in the RPT, the weapon works without it
		_dropped = _list select {(_x != "") && (_fitItems isNotEqualTo []) && !((toLowerANSI _x) IN _fitItems)};
		if (_dropped isNotEqualTo []) then
		{
			["weaponSets", format ["%1 %2: attachment does not fit %3, dropped: %4", _unitSide, _class, _weapons #0, _dropped], 2] call LT_fnc_log;
			_list = _list - _dropped;
		};
		if (_list isEqualTo []) then {_list = [""]};
		_att pushBack _list;
	};

	_extra = _entry param [3, []];
	[_weapons, _mags, _att, _extra]
};

// Old customWeapon.sqf format: one variable per weapon, converted to the class entries
_fnc_legacy = {
	private _mainAtt = [_rifleAttRailIR, _rifleAttRailFL, _rifleAttMuzzle, _rifleAttBipod, _rifleAttScope];
	createHashMapFromArray [
		["Main",	[_rifle, [_rifle_Mags, _rifle_Mags_Tr], _mainAtt]],
		["GL",		[_rifleGL, [_rifle_Mags, _rifle_Mags_Tr], _mainAtt, [_itemsGL, _itemsGLNVG]]],
		["Crew",	[_rifleCrew, [_rifleCrew_Mags, _rifleCrew_Mags_Tr], _mainAtt]],
		["Air",		[_rifleAir, [_rifleAir_Mags], [_rifleAirAttRailIR, _rifleAirAttRailFL, _rifleAirAttMuzzle, _rifleAirAttBipod, _rifleAirAttScope]]],
		["DMR",		[_rifleMark, [_rifleMark_Mags], [_rifleMarkAttRailIR, _rifleMarkAttRailFL, _rifleMarkAttMuzzle, _rifleMarkAttBipod, _rifleMarkAttScope]]],
		["AR",		[_rifleAR, [_rifleAR_Mags], [_rifleARAttRailIR, _rifleARAttRailFL, _rifleARAttMuzzle, _rifleARAttBipod, _rifleARAttScope]]],
		["Handgun",	[_handGun, [_handGun_Mags], [_handGunAttRailIR, _handGunAttRailFL, _handGunAttMuzzle, _handGunAttBipod, _handGunAttScope]]],
		["AT",		[_launcher, _launcher_Mags]],
		["AA",		[[_launcherAA], [_launcherAA_Mags]]],
		["MMG",		[[_mmg], [_mmg_Mag], [[""], [""], [""], [""], [_mmg_Scope]]]],
		["MAT",		[[_mat], _mat_Mags]]
	]
};

// The file of a class: [default option per side, options]. Loaded once, a missing file is logged and has no options
_files = createHashMap;
_fnc_classFile = {
	params [["_class", "", [""]]];
	if !(_class IN _files) then
	{
		private _file = createHashMapFromArray [["defaults", [0, 0, 0]], ["options", []]];
		private _path = format ["\lt_template_gear\Loadout_%1\Weapon\LT_wpn_%2.sqf", _period, _class];
		if (fileExists _path) then
		{
			private _data = [_path, []] call _fnc_load;
			if (count _data == 2) then
			{
				_file set ["defaults", _data #0];
				_file set ["options", _data #1];
			};
		}else
		{
			["weaponSets", format ["%1: %2 does not exist", _unitSide, _path], 3] call LT_fnc_log;
		};
		_files set [_class, _file];
	};
	_files get _class
};
// The entry of an option number of a class, [] when there is none
_fnc_option = {
	params [["_class", "", [""]], ["_number", 0, [0]]];
	private _found = (([_class] call _fnc_classFile) get "options") select {(_x #0) == _number};
	if (_found isEqualTo []) then {[]} else {(_found #0) #2}
};
_ref = ["\lt_template_gear\Reference\LT_wpn_CUSTOM.sqf"] call _fnc_load;

// customWeapon.sqf of the mission. The old format sets variables, so they have to exist and _x has to hold the side
_custom = createHashMap;
if (fileExists "Scripts\customWeapon.sqf") then
{
	_x = _unitSide;
	_rifle = [""]; _rifleGL = [""]; _rifle_Mags = ""; _rifle_Mags_Tr = "";
	_rifleCrew = [""]; _rifleCrew_Mags = ""; _rifleCrew_Mags_Tr = "";
	_rifleAttRailIR = [""]; _rifleAttRailFL = [""]; _rifleAttMuzzle = [""]; _rifleAttBipod = [""]; _rifleAttScope = [""];
	_itemsGL = ["", "", "", ""]; _itemsGLNVG = ["", "", "", ""];
	_rifleMark = [""]; _rifleMark_Mags = "";
	_rifleMarkAttRailIR = [""]; _rifleMarkAttRailFL = [""]; _rifleMarkAttMuzzle = [""]; _rifleMarkAttBipod = [""]; _rifleMarkAttScope = [""];
	_rifleAir = [""]; _rifleAir_Mags = "";
	_rifleAirAttRailIR = [""]; _rifleAirAttRailFL = [""]; _rifleAirAttMuzzle = [""]; _rifleAirAttBipod = [""]; _rifleAirAttScope = [""];
	_rifleAR = [""]; _rifleAR_Mags = "";
	_rifleARAttRailIR = [""]; _rifleARAttRailFL = [""]; _rifleARAttMuzzle = [""]; _rifleARAttBipod = [""]; _rifleARAttScope = [""];
	_handGun = [""]; _handGun_Mags = "";
	_handGunAttRailIR = [""]; _handGunAttRailFL = [""]; _handGunAttMuzzle = [""]; _handGunAttBipod = [""]; _handGunAttScope = [""];
	_launcher = [""]; _launcher_Mags = [""]; _launcherAA = ""; _launcherAA_Mags = "";
	_mmg = ""; _mmg_Mag = ""; _mmg_Scope = ""; _mat = ""; _mat_Mags = [""];

	_ret = nil;
	isNil {_ret = call compileScript ["Scripts\customWeapon.sqf"]; if (isNil "_ret") then {_ret = 0}};
	switch (true) do
	{
		case (isNil "_ret"): {["weaponSets", format ["%1: Scripts\customWeapon.sqf has an error, the file is ignored", _unitSide], 3] call LT_fnc_log};
		case (_ret isEqualType createHashMap): {_custom = _ret getOrDefault [_unitSide, _ret]};
		default
		{
			_custom = call _fnc_legacy;
			["weaponSets", format ["%1: Scripts\customWeapon.sqf uses the old format (one variable per weapon), update it to the HashMap format", _unitSide], 1] call LT_fnc_log;
		};
	};
};

// Resolve every class
_result = createHashMap;
_summary = [];
_fallbacks = [];
{
	_class = _x;
	_src = "";
	_res = [_class, _custom getOrDefault [_class, []]] call _fnc_resolve;
	if (_res isNotEqualTo []) then {_src = "customWeapon"};

	if (_src == "") then
	{
		_selIdx = _classSets getOrDefault [_class, 0];
		if (_selIdx > 0) then
		{
			_res = [_class, [_class, _selIdx] call _fnc_option] call _fnc_resolve;
			if (_res isNotEqualTo []) then {_src = format ["option %1", _selIdx]};
		};
	};
	if (_src == "") then
	{
		_defNr = (([_class] call _fnc_classFile) get "defaults") param [_sideIdx max 0, 0];
		_res = [_class, [_class, _defNr] call _fnc_option] call _fnc_resolve;
		if (_res isNotEqualTo []) then
		{
			_src = format ["default option %1", _defNr];
			// The default option is the normal choice for "Side default", it is only a fallback when a selected option failed
			if (_selIdx > 0) then {_fallbacks pushBack format ["%1 (option %2 failed, default option %3)", _class, _selIdx, _defNr]};
		};
	};
	if (_src == "") then
	{
		_sub = _chain getOrDefault [_class, ""];
		if (_sub != "") then
		{
			_res = _result getOrDefault [_sub, []];
			if (_res isNotEqualTo []) then {_src = format ["substitute %1", _sub]; _fallbacks pushBack format ["%1 (%2)", _class, _src]};
		};
	};
	if (_src == "") then
	{
		_res = [_class, _ref getOrDefault [_class, []]] call _fnc_resolve;
		_src = ["reference fallback", "none"] select (_res isEqualTo []);
		// Not every period has a mortar, that is only a warning when one was selected
		if ((_class != "MTR") || (_selIdx > 0)) then {_fallbacks pushBack format ["%1 (%2)", _class, _src]};
	};
	_result set [_class, _res];
	_summary pushBack format ["%1: %2", _class, _src];
} forEach _classes;

// Only the classes that came from a fallback are a warning
_level = [1, 2] select (_fallbacks isEqualTo []);
if (_fallbacks isNotEqualTo []) then
{
	["weaponSets", format ["%1: fallback applied for %2", _unitSide, _fallbacks], _level] call LT_fnc_log;
};
["weaponSets", format ["%1 weapons: %2", _unitSide, _summary], 2] call LT_fnc_log;

_result
