/*

File: XEH_PostInit.sqf
Author: Brainless_Ben

Description:
Defines gear/weapon settings to be used in initPosts

*/

_ltMission = getMissionConfigValue "LT_Loadout_ID";
if (isNil "_ltMission") exitWith
{
	Diag_log format ["[LT] (XEH_Gear) %1 Eject is not mission template", __FILE__];
};

// Every machine builds its own tables from the config and the mission parameters, nothing is sent over the network
_timeStart = diag_tickTime;
_missionPeriod = MissionSettings get "Period";
_missionScope = MissionSettings get "SCOPE";
_missionAtt = MissionSettings get "ATT";

_fnc_weaponItems={
    params [
        ["_missionScope", MissionSettings get "SCOPE", [MissionSettings get "SCOPE"]],
        ["_caseNum", MissionSettings get "ATT", [MissionSettings get "ATT"]],
        ["_attArr", [], [[]]],
        ["_wpnName", "Error", ["Error"]],
        ["_weapon", "", [""]]
    ];

    private _result = [["","","","",[],[],""],["","","",""]];
    if !(isClass (configFile >> "cfgWeapons" >> _weapon)) exitWith 
    {
        ["XEH_Gear",format ["%1: Wrong weapon classname '%2', slot stays empty", _wpnName, _weapon],2] call LT_fnc_log;
        _result
    };

    if !(_missionScope) then {_attArr set [4,""]};
    _attIR = (_attArr #0);
    _attFL = (_attArr #1);

    _attachments = switch (_caseNum) do
    {
        case 0: {[_attIR,"","",(_attArr #4)]};
        case 1: {[_attFL,"","",(_attArr #4)]};
        case 2: {[_attIR,(_attArr #2),"",(_attArr #4)]};
        case 3: {[_attFL,(_attArr #2),"",(_attArr #4)]};
        case 4: {[_attIR,"",(_attArr #3),(_attArr #4)]};
        case 5: {[_attFL,"",(_attArr #3),(_attArr #4)]};
        case 6: {["",(_attArr #2),(_attArr #3),(_attArr #4)]};
        case 7: {[_attIR,(_attArr #2),(_attArr #3),(_attArr #4)]};
        case 8: {[_attFL,(_attArr #2),(_attArr #3),(_attArr #4)]};
        case 9: {["","","",(_attArr #4)]}; // None unless scope is true
    };

    _result = [[_weapon,_attachments #1,_attachments #0,_attachments #3,[],[],_attachments #2],_attachments];

    ["XEH_Gear",format ["WeaponWithAttachments: %1", _result #0],2] call LT_fnc_log;

    _result
};

// Keeps the valid classnames of a list (array or single string). Only when none is valid the fallback is used and logged
// (also when a mod is not loaded). A class is valid when it exists, is usable (scope >= 1) and fits the slot:
// _type 1 = primary weapon, 2 = handgun, 4 = launcher, 801 = uniform, 701 = vest, 605 = helmet, 616 = NVG, -1 = no type check
// (in cfgVehicles the class has to be a backpack)
_fnc_keep = {
	params [
		["_list", [], [[], ""]],
		["_fallback", [], [[]]],
		["_section", "cfgWeapons", [""]],
		["_name", "?", [""]],
		["_type", -1, [0]]
	];
	private _all = flatten [_list];
	// && is lazy on purpose: >> would raise an error on a non-string
	private _valid = _all select {
		(_x isEqualType "") && {
			private _cfg = configFile >> _section >> _x;
			(isClass _cfg) && {(getNumber (_cfg >> "scope")) >= 1} && {
				switch (true) do
				{
					case (_type in [1,2,4]): {(getNumber (_cfg >> "type")) == _type};
					case (_type > 0): {(getNumber (_cfg >> "ItemInfo" >> "type")) == _type};
					case (_section == "cfgVehicles"): {(getNumber (_cfg >> "isBackpack")) == 1};
					default {true};
				}
			}
		}
	};
	private _dropped = (_all - _valid) - [""];
	if ((_dropped isNotEqualTo []) && (_valid isNotEqualTo [])) then
	{
		["XEH_Gear", format ["%1: invalid or wrong slot type, removed: %2", _name, _dropped], 1] call LT_fnc_log;
	};
	if (_valid isEqualTo []) exitWith
	{
		["XEH_Gear", format ["%1: no valid class in %2 (invalid or wrong slot type), fallback %3 used", _name, _list, _fallback], 1] call LT_fnc_log;
		_fallback
	};
	_valid
};

// A magazine that fits the weapon: the given one, else the given fallback magazine, else the first compatible magazine
_fnc_mag = {
	params [
		["_mag", "", [""]],
		["_weapon", "", [""]],
		["_fallbackMag", "", [""]],
		["_name", "?", [""]]
	];
	if (isClass (configFile >> "cfgMagazines" >> _mag)) exitWith {_mag};
	private _result = if (isClass (configFile >> "cfgMagazines" >> _fallbackMag)) then
    {
        _fallbackMag
    } else
    {
        (compatibleMagazines _weapon) param [0, ""]
    };
	["XEH_Gear", format ["%1: magazine '%2' not valid, '%3' used", _name, _mag, _result], 1] call LT_fnc_log;
	_result
};

// Picks one random weapon and one random item per attachment slot of a class, and applies the attachment setting of the mission.
// _magTypes is the number of magazine types: 2 (normal and tracer) for Rifle, GL and Crew, 1 for the others.
// Returns the weapon table that the loadouts and crates use. _wSet holds the weapons of the side, it is filled in the loop below
_fnc_wTable = {
    params [["_class", "Main", [""]], ["_name", "?", [""]], ["_magTypes", 1, [0]]];
    private _entry = _wSet get _class;
    private _items = [_missionScope, _missionAtt, ((_entry #2) apply {selectRandom _x}), _name, selectRandom (_entry #0)] call _fnc_weaponItems;
    createHashMapFromArray[
        ["Weapon",  _entry #0],
        ["Ammo",    (_entry #1) select [0, _magTypes]],
        ["WithAtt", _items #0],
        ["Att",     _items #1]
    ]
};

// Weapon table of a launcher or MMG: only a scope and a bipod, the attachment parameter does not count for these
_fnc_wTableSP = {
    params [["_weapons", [""], [[]]], ["_ammo", [""], [[]]], ["_scope", "", [""]], ["_bipod", "", [""]]];
    createHashMapFromArray[
        ["Weapon",  _weapons],
        ["Ammo",    _ammo],
        ["WithAtt", [_weapons #0,"","",_scope,[_ammo #0,1],[],_bipod]]
    ]
};

_sides = TabletSettings get "SIDES";
_loadRole = TabletSettings get "ROLES";
{
    _timeSide = diag_tickTime;
    // Define switchConditions for gear/weapon switch
    _sideGear = (MissionSettings get "GEAR") get _x;

    // Every side starts from "nothing chosen": placeholders that are never valid.
    // The variables have to exist here: a variable first set inside an include (a case scope) is lost after that scope.
    // Only what the includes do not set (or set wrong) is replaced by a fallback further down.
    // Clothing
    _unif = [""];
    _vest = [""];
    _helm = [""];
    _unifMedic = [""];
    _vestMedic = [""];
    _helmMedic = [""];
    _nvgs = [""];
    _goggles = [""];
    _unifCrew = [""];
    _vestCrew = [""];
    _helmCrew = [""];
    _unifHeliP = [""];
    _unifHeliC = [""];
    _vestHeli = [""];
    _helmHeli = [""];
    _unifJet = [""];
    _helmJet = [""];
    _unifSniper = [""];
    _backpackSmall = [""];
    _backpackLarge = [""];
    _backpackMedic = [""];
    _backpackRadio = [""];

    // Priority 1: the mission parameters. The includes fill the variables above.
    // isNil: an error inside an include (for example a custom file) only stops that include, the rest of the script keeps running.
    isNil {
        switch (_missionPeriod) do
        {
            case "BASE": { 
                #include "\lt_template_gear\Loadout_BASE\SwitchGearBASE.sqf"
            };
            case "GM": { 
                #include "\lt_template_gear\Loadout_GM\SwitchGearGM.sqf"
            };
            case "VN": { 
                #include "\lt_template_gear\Loadout_VN\SwitchGearVN.sqf"
            };
        };
    };
    // Priority 2: fallback, only for what is empty or invalid after the includes (every use is logged).
    // Clothing: a valid default exists for every slot
    _unif = [_unif,["U_B_CombatUniform_mcam"],"cfgWeapons","_unif",801] call _fnc_keep;
    _vest = [_vest,["V_PlateCarrier1_rgr"],"cfgWeapons","_vest",701] call _fnc_keep;
    _helm = [_helm,["H_HelmetB"],"cfgWeapons","_helm",605] call _fnc_keep;

    _unifMedic = [_unifMedic,_unif,"cfgWeapons","_unifMedic",801] call _fnc_keep;
    _vestMedic = [_vestMedic,_vest,"cfgWeapons","_vestMedic",701] call _fnc_keep;
    _helmMedic = [_helmMedic,_helm,"cfgWeapons","_helmMedic",605] call _fnc_keep;

    _unifCrew = [_unifCrew,_unif,"cfgWeapons","_unifCrew",801] call _fnc_keep;
    _vestCrew = [_vestCrew,_vest,"cfgWeapons","_vestCrew",701] call _fnc_keep;
    _helmCrew = [_helmCrew,_helm,"cfgWeapons","_helmCrew",605] call _fnc_keep;

    _unifHeliP = [_unifHeliP,["NAF_U_HeliCoveralls_Support"],"cfgWeapons","_unifHeliP",801] call _fnc_keep;
    _unifHeliC = [_unifHeliC,_unifHeliP,"cfgWeapons","_unifHeliC",801] call _fnc_keep;
    _vestHeli = [_vestHeli,["V_TacVest_blk"],"cfgWeapons","_vestHeli",701] call _fnc_keep;
    _helmHeli = [_helmHeli,["H_PilotHelmetHeli_O"],"cfgWeapons","_helmHeli",605] call _fnc_keep;

    _unifJet = [_unifJet,_unifHeliP,"cfgWeapons","_unifJet",801] call _fnc_keep;
    _unifSniper = [_unifSniper,_unif,"cfgWeapons","_unifSniper",801] call _fnc_keep;
    _helmJet = [_helmJet,_helmHeli,"cfgWeapons","_helmJet",605] call _fnc_keep;

    // A period without NVG (VN) has an empty list, that is only worth a warning when the mission uses NVG
    _nvgs = if ((_nvgs isEqualTo [""]) && !(MissionSettings get "NVG")) then {["NVGoggles"]} else {[_nvgs,["NVGoggles"],"cfgWeapons","_nvgs",616] call _fnc_keep};

    _backpackSmall = [_backpackSmall,["B_AssaultPack_mcamo"],"cfgVehicles","_backpackSmall"] call _fnc_keep;
    _backpackLarge = [_backpackLarge,["B_Carryall_oucamo"],"cfgVehicles","_backpackLarge"] call _fnc_keep;
    _backpackMedic = [_backpackMedic,_backpackSmall,"cfgVehicles","_backpackMedic"] call _fnc_keep;
    _backpackRadio = [_backpackRadio,["B_RadioBag_01_sage_F"],"cfgVehicles","_backpackRadio"] call _fnc_keep;

    // Weapons: LT_fnc_weaponSets resolves every weapon class (customWeapon, selected set, side default, fallbacks) and logs every fallback
    _wSet = [_x, _missionPeriod, MissionSettings get "WEAPON"] call LT_fnc_weaponSets;

    // Weapon classes with attachments. The names are only used in the log
    _tableRifle = ["Main", "Rifle", 2] call _fnc_wTable;
    _tableGL = ["GL", "Rifle(GL)", 2] call _fnc_wTable;
    _tableCrew = ["Crew", "Rifle(Crew)", 2] call _fnc_wTable;
    _tableAir = ["Air", "Air"] call _fnc_wTable;
    _tableHG = ["Handgun", "HG"] call _fnc_wTable;
    _tableDMR = ["DMR", _loadRole #9] call _fnc_wTable;
    _tableAR = ["AR", _loadRole #10] call _fnc_wTable;
    _tableSR = ["SR", "SR"] call _fnc_wTable;

    // Launchers can have a scope (some do); it is always applied when the option has one, the scope parameter only counts for primary weapons.
    // AT keeps all its launchers and AT and MAT all their magazines, the others only use the first one
    _wAT = _wSet get "AT";
    _wAA = _wSet get "AA";
    _wMAT = _wSet get "MAT";
    _wMMG = _wSet get "MMG";
    _tableAT = [_wAT #0, _wAT #1, selectRandom ((_wAT #2) #4)] call _fnc_wTableSP;
    _tableAA = [[(_wAA #0) #0], [(_wAA #1) #0], selectRandom ((_wAA #2) #4)] call _fnc_wTableSP;
    _tableMAT = [[(_wMAT #0) #0], _wMAT #1, selectRandom ((_wMAT #2) #4)] call _fnc_wTableSP;
    _mmg_Scope = if (_missionScope) then {selectRandom ((_wMMG #2) #4)} else {""};
    // An MMG always gets its bipod when the option has one, the attachment parameter does not count for it
    _mmg_Bipod = selectRandom ((_wMMG #2) #3);
    _tableMMG = [[(_wMMG #0) #0], [(_wMMG #1) #0], _mmg_Scope, _mmg_Bipod] call _fnc_wTableSP;
    _tableMMG set ["Att", [_mmg_Scope,_mmg_Bipod]];
    // In the crates the MMG has a full belt in it, one round is only right for the launchers
    _mmg_Mag = (_wMMG #1) #0;
    (_tableMMG get "WithAtt") set [4, [_mmg_Mag, (getNumber (configFile >> "CfgMagazines" >> _mmg_Mag >> "count")) max 1]];

    // Define GL Ammo
    _glHand = (UnitWeapons get "GLHG") get _missionPeriod;
    _glExtra = (_wSet get "GL") param [3, []];
    _itemsGL = _glExtra param [0, [""]];
    _itemsGLNVG = _glExtra param [1, [""]];
    if ((_itemsGL param [0, ""]) == "") then {_itemsGL = ((ItemsGear get "GL") get _missionPeriod)#0};
    if ((_itemsGLNVG param [0, ""]) == "") then {_itemsGLNVG = ((ItemsGear get "GL") get _missionPeriod)#1};
    // Handheld grenade launcher: the GL rifle is the same as Main, or none of the grenade shells fit the GL rifle itself
    _rifleGL = (_tableGL get "Weapon") #0;
    _glCompat = (compatibleMagazines _rifleGL) apply {toLowerANSI _x};
    _glBool = (_rifleGL == ((_tableRifle get "Weapon") #0)) || ((_itemsGL findIf {(toLowerANSI _x) IN _glCompat}) < 0);
    _ammoGL = if ((MissionSettings get "NVG")) then{_itemsGLNVG;}else{_itemsGL;};
    _tableGL set ["GLWeapon", [_glBool,_glHand]];
    _tableGL set ["GLAmmo", [_ammoGL,(ItemsGear get "GL") get "Amount"]];

    // The tables of this side
    _itemsAir = (ItemsGear get "AIR") get _missionPeriod;
    _gear = createHashMapFromArray[
        ["Default", [_unif,_vest,_helm]],
        ["Medic",   [_unifMedic,_vestMedic,_helmMedic]],
        ["Vehicle", [_unifCrew,_vestCrew,_helmCrew]],
        ["Heli",    [_unifHeliP,_unifHeliC,_vestHeli,_helmHeli]],
        ["Sniper",  _unifSniper],
        ["Jet",     [_unifJet,_itemsAir #0,_helmJet]],
        ["BPS",     [_backpackSmall,_backpackLarge,_backpackMedic,_backpackRadio]],
        ["Backpack",[selectRandom _backpackSmall,selectRandom _backpackLarge,selectRandom _backpackMedic,selectRandom _backpackRadio,_itemsAir #1]],
        ["UAV",     (ItemsGear get "UAV") get _x],
        ["NVG",     [(MissionSettings get "NVG"),_nvgs,(ItemsGear get "NVG")]],
        ["Goggles", _goggles]
    ];
    // SR (sniper) and MTR are for the crates and the mortar team. MTR = [bags, items], [] is no mortar
    _weapons = createHashMapFromArray[
        ["Rifle",   _tableRifle],
        ["RifleGL", _tableGL],
        ["Crew",    _tableCrew],
        ["AIR",     _tableAir],
        ["HG",      _tableHG],
        ["SR",      _tableSR],
        ["MTR",     _wSet get "MTR"],
        [_loadRole #7, /*riflat*/ _tableAT],
        [_loadRole #8, /*riflaa*/ _tableAA],
        [_loadRole #9, /*dmr*/    _tableDMR],
        [_loadRole #10,/*ar*/     _tableAR],
        [_loadRole #14,/*mmg*/    _tableMMG],
        [_loadRole #15,/*mat*/    _tableMAT]
    ];

    // Every side has its own global variables, they are used by the loadouts, the crates and LT_Template_Base
    switch (_x) do
    {
        case "WEST": {westGear = _gear; westWeapons = _weapons;};
        case "EAST": {eastGear = _gear; eastWeapons = _weapons;};
        case "GUER": {guerGear = _gear; guerWeapons = _weapons;};
    };
    ["XEH_Gear",format ["Gear set for side:%1 ", _x],2] call LT_fnc_log;
    ["XEH_Gear",format ["Weapon set for side:%1 ",_x],2] call LT_fnc_log;
    ["Timing",["Gear tables for %1: %2 ms",_x,round ((diag_tickTime - _timeSide) * 1000)],2] call LT_fnc_log;
}forEach _sides;

// The crate tables are only used on the server, LT_fnc_crateTables builds them when the first crate is filled

["XEH_Gear","Template Gear PostInit finished",2] call LT_fnc_log;
["Timing",["Gear PostInit: %1 ms",round ((diag_tickTime - _timeStart) * 1000)],2] call LT_fnc_log;

LT_gear_ready = true;