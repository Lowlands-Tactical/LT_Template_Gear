/*

File: fn_unitLoadout.sqf
Author: Brainless_Ben

Description:
Function to set unit loadout.

Parameters:
_this select 0 = unit
_this select 1 = side unit
_this select 2 = unit role

Example:
[this, "WEST",""] call LT_fnc_unitLoadout

*/

_unit = param [0, objNull, [objNull]];
_unitSide = param [1, "WEST", ["WEST"]];
_unitRole = param [2, _unit getVariable ["LT_unit_role","custom"],[_unit getVariable ["LT_unit_role","custom"]]];
_return = false;
if !(local _unit) exitWith {_return};
// Another machine can send this to a player who is still loading. His own LT_fnc_InitPostUnit gives the loadout when the tables are there
if !(missionNamespace getVariable ["LT_gear_ready", false]) exitWith
{
	["unitLoadout",format ["Gear tables not ready yet, loadout of %1 skipped",name _unit],2] call LT_fnc_log;
	_return
};
_timeStart = diag_tickTime;

// Eject incorrect
if ((_unitRole == "custom") OR (_unitSide == "CIV")) exitWith 
{
	["unitLoadout",format ["Role:%1 of Side:%2 is incorrect no gear is set for Unit:%3",_unitRole,_unitSide, name _unit],3] call LT_fnc_log;
    _return
};
if !(_unitRole IN RoleSettings) exitWith
{
	["unitLoadout",format ["Role:%1 of Unit:%2 does not exist, see Items\LT_roles.sqf",_unitRole, name _unit],3] call LT_fnc_log;
	_return
};
["unitLoadout",format ["Unit %1 has Side %2 and Role: %3",name _unit, _unitSide, _unitRole],2] call LT_fnc_log;
_return = true;

//Apply ACE Drag/Carry to apply ignore weight
[_unit,true,[0,1.2,0],180,true,true] call ace_dragging_fnc_setDraggable;
[_unit,true,[.35,-.1,-1.2],180,true,true] call ace_dragging_fnc_setCarryable;

// Map/GPS/Bino
_unitLink = _unit getVariable ["LT_unit_link", true];
//PersMedic Nades
_unitItems = _unit getVariable ["LT_unit_item", true];
//Wapens Munitie
_unitWeapon = _unit getVariable ["LT_unit_weapon", true];
//Role items
_unitSpecial = _unit getVariable ["LT_unit_gear", true];
// Checks resets variables
_missionPeriod = MissionSettings get "Period";
_missionRadioLong = switch (typeName (MissionSettings get "RadioLong")) do
{
	case "BOOL":{MissionSettings get "RadioLong"};
	case "STRING":{false};
};

// Define gear/weapon/items
_gearUnits = switch (_unitSide) do {
	case "WEST":{westGear};
	case "EAST":{eastGear};
	case "GUER":{guerGear};
};
_weaponUnits = switch (_unitSide) do {
	case "WEST":{westWeapons};
	case "EAST":{eastWeapons};
	case "GUER":{guerWeapons};
};
// What the role gets, see Items\LT_roles.sqf
(RoleSettings get _unitRole) params ["_roleWeapon","_roleExtra","_rolePack","_roleBino","_roleClothing","_roleItemsCont","_roleTraits",["_roleRadios",[]]];

// The mortar team carries the mortar as backpack: the gunner the first bag (tube), the assistant the second (bipod), see LT_wpn_MTR.sqf
_mortarBags = (_weaponUnits get "MTR") param [0, []];
_mortarBag = switch (_rolePack) do
{
	case "mortarTube": {_mortarBags param [0, ""]};
	case "mortarBase": {_mortarBags param [1, ""]};
	default {""};
};

// Remove everything start from fresh
removeUniform _unit;
removeVest _unit;
removeHeadgear _unit;
removeBackpackGlobal _unit;
removeAllAssignedItems _unit;
_unitWeapons = weapons _unit;
{_unit removeWeapon _x}forEach _unitWeapons;

// (Re)set unit traits
_unit setUnitTrait ["UAVHacker", false];
_unit setUnitTrait ["medic", false];
_unit setUnitTrait ["engineer", false];
_unit setUnitTrait ["explosiveSpecialist", false];
_unit ForceFlagTexture "";

//Set clothing: [uniforms, vests, headgear], one of each is picked at random
_gearDefault = _gearUnits get "Default";
_gearHeli = _gearUnits get "Heli";
_clothing = switch (_roleClothing) do
{
	case "Medic": {_gearUnits get "Medic"};
	case "Vehicle": {_gearUnits get "Vehicle"};
	case "Pilot": {[_gearHeli #0, _gearHeli #2, _gearHeli #3]};
	case "AirCrew": {[_gearHeli #1, _gearHeli #2, _gearHeli #3]};
	case "Jet": {[(_gearUnits get "Jet") #0, [(_gearUnits get "Jet") #1], (_gearUnits get "Jet") #2]};
	case "Sniper": {[_gearUnits get "Sniper", _gearDefault #1, _gearDefault #2]};
	default {_gearDefault};
};
_unif = selectRandom (_clothing #0);
if (_unit isUniformAllowed _unif) then
{
	_unit addUniform _unif;
}else
{
	_unit forceAddUniform _unif;
};
_unit addVest (selectRandom (_clothing #1));
_unit addHeadGear (selectRandom (_clothing #2));

//Set backpack
_packArr = _gearUnits get "BPS";
_backpack = switch (_rolePack) do
{
	case "large": {selectRandom (_packArr #1)};
	case "medic": {selectRandom (_packArr #2)};
	// Longrange radio backpack, comms always has one
	case "radio": {selectRandom (_packArr #([0, 3] select ((_missionRadioLong) || (_unitRole == "comms"))))};
	case "air": {(_gearUnits get "Backpack") #4};
	case "lvdw": {selectRandom ((ItemsGear get "LVDW") #0)};
	case "mortarTube";
	// Without a mortar bag the mortar team gets a normal backpack
	case "mortarBase": {if (_mortarBag != "") then {_mortarBag} else {selectRandom (_packArr #0)}};
	default {selectRandom (_packArr #0)};
};
// The bag of the lvdw is from NAF, without that mod (VN) he gets a normal backpack
if ((_rolePack == "lvdw") && !(isClass (configFile >> "CfgVehicles" >> _backpack))) then {_backpack = selectRandom (_packArr #0);};
_unit addBackpackGlobal _backpack;
if (_rolePack == "lvdw") then {_unit ForceFlagTexture ((ItemsGear get "LVDW") #1);};
// Head ornament of the lvdw (LT_Template_Base). Another role takes it off again
if ((_rolePack == "lvdw") || !(isNull (_unit getVariable ["LT_lvdw_ornament", objNull]))) then
{
	[_unit, (_rolePack == "lvdw")] remoteExecCall ["LT_fnc_lvdwOrnament", 2];
};
clearAllItemsFromBackpack _unit;

// Ammo amounts per player, see Items\LT_items.sqf
_playerAmmo = LT_items get "playerAmmo";
// Spare rockets, launchers and belts for the backpack: [class, is a launcher]. They are added at the end, as long as the weight allows it
_spares = [];
_spareLauncher = [];

// Unit link items
_itemsLink = ItemsGear get "Link";
// A copy: the jtac puts the UAV terminal in this list, that may not end up in the shared list of the other roles
_linkItems = +(_itemsLink get _missionPeriod);
_nvgBool = (_gearUnits get "NVG")#0;

_linkAmt = [0,1,1,0];
if (_unitLink) then
{
	if (_rolePack == "radio") then
	{
		if (_unitRole == "jtac") then
		{
			_uavTerminal = (_gearUnits get "UAV")#0;
			_linkItems set [3,_uavTerminal];
		};
		_linkAmt = [1,1,1,1];
	}else
	{
		_linkAmt = _itemsLink get "Amount";
	};
	if (_nvgBool) then
	{
		_nvgs = (_gearUnits get "NVG")#1;
		// A helmet with a built-in NVG is removed when an NVG is linked: put it back and drop the extra NVG
		_helmet = headgear _unit;
		_nvgLink = selectRandom _nvgs;
		_unit linkItem _nvgLink;
		if ((headgear _unit) != _helmet) then
		{
			_unit unlinkItem _nvgLink;
			_unit addHeadgear _helmet;
			["unitLoadout",format ["Helmet %1 has a built-in NVG, the linked NVG is removed",_helmet],2] call LT_fnc_log;
		};
	};
	_binoItem = (UnitWeapons get "BINO") get _missionPeriod;
	_laserItem = (UnitWeapons get "LASER") get _missionPeriod;
	if (_roleBino) then
	{
		_unit addWeapon _binoItem;
	}else
	{
		(uniformContainer _unit) addItemCargoGlobal [_laserItem #1, 2];
		_unit addWeapon _laserItem #0;
	};
};
_goggles = (_gearUnits get "Goggles");
if ((goggles _unit) == "") then {_unit addGoggles (selectRandom _goggles)};
{
	if ((_linkAmt select _forEachIndex) == 1) then
	{
		_unit linkItem _x;
		// Not every item fits in a slot (ACE_DAGR is a normal item), then it goes in the uniform
		if ((_x != "") && !((toLowerANSI _x) IN ((assignedItems _unit) apply {toLowerANSI _x}))) then
		{
			(uniformContainer _unit) addItemCargoGlobal [_x, 1];
		};
	};
}forEach _linkItems;

// Radios of the unit: the role decides which radios he gets (Items\LT_roles.sqf), the group (callsign) decides the channels
_itemsRadios = (ItemsGear get "Radio") get _missionPeriod;
_radioPreset = [_unit, _unitSide, _unitRole] call LT_fnc_radioPreset;
_radioLong = (("long" IN _roleRadios) || ((_radioPreset param [2, 0]) > 0));
_radioCrewHas = if (_radioPreset isEqualTo []) then {"crew" IN _roleRadios} else {(_radioPreset #3) > 0};

// Unit gear items
if (_unitItems) then
{
	_itemsUniform = ItemsGear get "Uniform";
	_uniformItems = _itemsUniform get _missionPeriod;
	_uniformAmt = _itemsUniform get "Amount";
	{
		(uniformContainer _unit) addItemCargoGlobal [_x, _uniformAmt select _forEachIndex];
	}forEach _uniformItems;
	_itemsVest = ItemsGear get "Vest";
	_vestItems = _itemsVest get _missionPeriod;
	_vestAmt = _itemsVest get "Amount";
	{
		(vestContainer _unit) addItemCargoGlobal [_x, _vestAmt select _forEachIndex];
	}forEach _vestItems;

	if ((_rolePack == "radio") || (_roleExtra IN ["DMR", "SR"])) then
	{
		_itemsVest = ItemsGear get "VestExtra";
		_vestItems = _itemsVest get _missionPeriod;
		_vestAmt = _itemsVest get "Amount";
		{
			(vestContainer _unit) addItemCargoGlobal [_x, _vestAmt select _forEachIndex];
		}forEach _vestItems;
	};

	if (_nvgBool) then
	{
		_nvgHash = (_gearUnits get "NVG")#2;
		_nvgItems = (_nvgHash get _missionPeriod);
		_nvgAmt = (_nvgHash get "Amount");
		{
			(uniformContainer _unit) addItemCargoGlobal [_x, _nvgAmt select _forEachIndex];
		}forEach _nvgItems;
	};
	
	if (MissionSettings get "RadioShort") then
	{
		(uniformContainer _unit) addItemCargoGlobal [_itemsRadios #0,1];
	};
	if (_radioLong) then
	{
		if (_missionRadioLong OR (_unitRole == "comms")) then
		{
			(uniformContainer _unit) addItemCargoGlobal [_itemsRadios #1,1];
		};
	};
};

// Unit role items/weapons
if (_unitSpecial) then
{
	_roleItems = (ItemsGear get _unitRole) get _missionPeriod;
	if ((_roleItemsCont != "") && !(isNil "_roleItems")) then
	{
		_roleAmt = (ItemsGear get _unitRole) get "Amount";
		// The range tables of the mortar team belong to the mortar type, not every type has one
		if ((_rolePack IN ["mortarTube", "mortarBase"]) && (_mortarBags isNotEqualTo [])) then
		{
			_roleItems = (_weaponUnits get "MTR") param [1, []];
			_roleAmt = _roleItems apply {1};
		};
		_roleCont = switch (_roleItemsCont) do
		{
			case "vest": {vestContainer _unit};
			case "uniform": {uniformContainer _unit};
			default {backpackContainer _unit};
		};
		{
			_roleCont addItemCargoGlobal [_x, _roleAmt select _forEachIndex];
		}forEach _roleItems;
	};

	if (_unitRole == "jtac") then
	{
		_uavBackpack = (_gearUnits get "UAV")#1;
		_uavBackpack createVehicle (position _unit);
	};

	if (_roleExtra != "") then
	{
		// Weapon class to the name in the weapon table of the side (XEH_postInit.sqf)
		_weaponHash = _weaponUnits get (switch (_roleExtra) do
		{
			case "AT": {"riflat"};
			case "AA": {"riflaa"};
			case "MAT": {"mat"};
			case "DMR": {"dmr"};
			case "AR": {"ar"};
			case "MMG": {"mmg"};
			default {_roleExtra};
		});
		_weaponSP = _weaponHash get "Weapon";
		_ammoSP = _weaponHash get "Ammo";
		_weaponAttSP = _weaponHash get "WithAtt";
		switch (_roleExtra) do
		{
			case "AT";
			case "AA";
			case "MAT":
			{
				_weaponSP = selectRandom _weaponSP;
				_disposable = [_weaponSP] call LT_fnc_isDisposable;
				if (_disposable) then
				{
					_spareLauncher = _weaponAttSP;
					for "_i" from 1 to (_playerAmmo get (["disposableAT", "disposableAA"] select (_roleExtra == "AA"))) do {_spares pushBack [_weaponSP, true];};
					// A launcher of the singleUse list has a real rocket, it is loaded when the launcher is added
					if (_weaponSP IN (LT_items get "singleUse")) then {(backpackContainer _unit) addItemCargoGlobal [_ammoSP #0, 1];};
					_unit addWeapon _weaponSP;
				}else
				{
					// The first rocket is for in the launcher, the types take turns for the spares
					(backpackContainer _unit) addItemCargoGlobal [_ammoSP #0, 1];
					for "_i" from 1 to (_playerAmmo get "launcher") do {{_spares pushBack [_x, false];}forEach _ammoSP;};
					_spares deleteAt 0;
					_unit addWeapon _weaponSP;
					// Scope of a reloadable launcher (disposable launchers get it through the cargo entry)
					if ((_weaponAttSP param [3, ""]) != "") then {_unit addSecondaryWeaponItem (_weaponAttSP #3);};
				};
			};
			case "SR";
			case "DMR":
			{
				{
					(vestContainer _unit) addItemCargoGlobal [_x, _playerAmmo get "marksman"];
				}forEach _ammoSP;
				_unit addWeapon (selectRandom _weaponSP);
				{
					_unit addPrimaryWeaponItem _x;
				}forEach (_weaponHash get "Att");
			};
			case "AR";
			case "MMG":
			{
				// The first belt is for in the weapon
				(backpackContainer _unit) addItemCargoGlobal [_ammoSP #0, 1];
				for "_i" from 1 to (_playerAmmo get "machinegun") do {{_spares pushBack [_x, false];}forEach _ammoSP;};
				_spares deleteAt 0;
				_unit addWeapon (selectRandom _weaponSP);
				{
					_unit addPrimaryWeaponItem _x;
				}forEach (_weaponHash get "Att");
			};
		};
	};
	if (_unitRole == "aar") then
	{
		_ammoSP = ((_weaponUnits get "ar")get "Ammo")#0;
		(backpackContainer _unit) addItemCargoGlobal [_ammoSP, 1];
		for "_i" from 2 to (_playerAmmo get "assistant") do {_spares pushBack [_ammoSP, false];};
	};
};

// Unit default weapons
if (_unitWeapon) then
{
	_weaponHash = switch (_roleWeapon) do
	{
		case "Main": {_weaponUnits get "Rifle"};
		case "GL": {_weaponUnits get "RifleGL"};
		case "Crew": {_weaponUnits get "Crew"};
		case "Air": {_weaponUnits get "AIR"};
		default {false};
	};
	if (_roleWeapon == "GL") then
	{
		_glHG = _weaponHash get "GLWeapon";
		_glAmmo = (_weaponHash get "GLAmmo")#0;
		_glAmt = (_weaponHash get "GLAmmo")#1;
		{
			(backpackContainer _unit) addItemCargoGlobal [_x, _glAmt select _forEachIndex];
		}forEach _glAmmo;
		if (_glHG #0) then
		{
			(backpackContainer _unit) addWeaponCargoGlobal [(_glHG #1), 1];
		};
	};
	if (typeName _weaponHash != typeName true) then
	{
		_weapon = _weaponHash get "Weapon";
		_ammo = _weaponHash get "Ammo";
		_weaponAtt = _weaponHash get "Att";
		_ammoAmt = if ((count _ammo) < 2) then {[_playerAmmo get "magsSingle"]} else {_playerAmmo get "mags"};
		{
			(vestContainer _unit) addItemCargoGlobal [_x, _ammoAmt select _forEachIndex];
		}forEach _ammo;
		_unit addWeapon (selectRandom _weapon);
		removeAllPrimaryWeaponItems _unit;
		{
			_unit addPrimaryWeaponItem _x;
		}forEach _weaponAtt;
	};
	_weaponHash = _weaponUnits get "HG";
	_weapon = _weaponHash get "Weapon";
	_ammo = _weaponHash get "Ammo";
	_weaponAtt = _weaponHash get "Att";
	(vestContainer _unit) addItemCargoGlobal [_ammo #0, _playerAmmo get "handgun"];
	_unit addWeapon (selectRandom _weapon);
	removeAllHandgunItems _unit;
	{
		_unit addHandgunItem _x;
	}forEach _weaponAtt;
};

// Crew radio (117F), in the vest or backpack wherever there is room
if ((_unitItems) && (_radioCrewHas)) then
{
	_radioCrew = _itemsRadios #2;
	if ((_radioCrew != "") && !(_radioCrew IN (items _unit))) then
	{
		_radioConts = [vestContainer _unit, backpackContainer _unit, uniformContainer _unit] select {!isNull _x};
		_radioIdx = _radioConts findIf {_x canAdd _radioCrew};
		_radioCont = _radioConts select (_radioIdx max 0);
		_radioCont addItemCargoGlobal [_radioCrew, 1];
	};
};

// Everything else is in place: add the spares until the weight limit is reached. 1 kg is 22.046 of the load of the game
_maxLoad = (LT_items get "maxWeight") * 22.046;
_unitLoad = loadAbs _unit;
_leftOut = [];
{
	_x params ["_spare", "_isLauncher"];
	_mass = if (_isLauncher) then
	{
		getNumber (configFile >> "CfgWeapons" >> _spare >> "WeaponSlotsInfo" >> "mass")
	}else
	{
		getNumber (configFile >> "CfgMagazines" >> _spare >> "mass")
	};
	if ((_unitLoad + _mass) <= _maxLoad) then
	{
		_unitLoad = _unitLoad + _mass;
		if (_isLauncher) then
		{
			(backpackContainer _unit) addWeaponWithAttachmentsCargoGlobal [_spareLauncher, 1];
		}else
		{
			(backpackContainer _unit) addItemCargoGlobal [_spare, 1];
		};
	}else
	{
		_leftOut pushBack _spare;
	};
}forEach _spares;
["Weight", ["%1 (%2) carries %3 kg, limit %4 kg, left out: %5", name _unit, _unitRole, (round (_unitLoad / 2.2046)) / 10, LT_items get "maxWeight", _leftOut], 2] call LT_fnc_log;

// Reset unit gear load with extra space
_extraLoad = LT_items get "extraLoad";
[(uniformContainer _unit), (ceil(loadabs (uniformContainer _unit))) +(_extraLoad #0)] remoteExec ["LT_fnc_resetMaxLoad", 2];
[(vestContainer _unit), (ceil(loadabs (vestContainer _unit))) +(_extraLoad #1)] remoteExec ["LT_fnc_resetMaxLoad", 2];
// Not for a mortar bag: it has no storage, and items in it are lost when the mortar is built
if (_mortarBag == "") then
{
	[(backpackContainer _unit), (ceil(loadabs (backpackContainer _unit))) +(_extraLoad #2)] remoteExec ["LT_fnc_resetMaxLoad", 2];
};

//setUnitTrait per role
{_unit setUnitTrait [_x, true]} forEach _roleTraits;

// ACE looks at its own variable before the trait, and old missions can have a value stored on the slot. The role decides:
// 0 = no engineer, 1 = engineer (2 = advanced engineer, not used)
_unit setVariable ["ACE_IsEngineer", parseNumber (_unit getUnitTrait "engineer"), true];

_unit setUnitTrait ["audibleCoef", 0.4];
_unit setUnitTrait ["camouflageCoef", 0.4];

// Weight multiplier for stamina: 1 is normal, lower is lighter. ACE movement keeps its own copy of the first value it sees and
// writes that back on every inventory change, so the copy has to be set as well
_loadCoef = 0.2;
_unit setVariable ["ace_movement_loadCoef", _loadCoef, true];
_unit setUnitTrait ["loadCoef", _loadCoef];

// Apply the "Radio Channel Setup" attribute of the unit once the radios are in place
[_unit] spawn LT_fnc_radioSetup;

["Timing", ["Loadout of %1: %2 ms", name _unit, round ((diag_tickTime - _timeStart) * 1000)], 2] call LT_fnc_log;

_return