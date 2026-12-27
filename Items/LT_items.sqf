/*

	File: LT_items.sqf
	Author: Brainless_Ben

	Description:
	Central item lists of the template. Every item class that the loadouts, role items and crates use is defined here, the
	other files only refer to it. Items that depend on the period (BASE, GM, VN) are arrays in the order BASE, GM, VN.
	The old index lists (miscList, link, radio, ...) keep the order of the old XEH_preInit.sqf, so existing "#N" lookups keep working.
	New code uses the names: (LT_items get "misc") get "rangeCard".

	Returns:
	HashMap with the keys misc, miscList, link, radio, throw, throwAmt, sniper, sniperAmt, gl, medic, medicAmt, playerAmmo, singleUse, extraLoad, maxWeight, expl, mines

	Example:
	LT_items = call compile preprocessFileLineNumbers "\lt_template_gear\Items\LT_items.sqf";

*/

private ["_misc", "_itemsLink", "_itemsRadio", "_itemsTrow", "_itemsTrowAmt", "_itemsSniper", "_itemsSniperAmt", "_itemsGL", "_medic", "_medicAmt", "_hasSOG", "_playerAmmo", "_singleUse", "_extraLoad", "_maxWeight", "_itemsExpl", "_itemsMines"];

// Name and class of every general item
_misc =
[
	["cableTie",        "ACE_CableTie"],	// _items #0
	["hcam",            "ItemcTabHCam"],	// _items #1
	["cTabMisc",        "ItemcTabMisc"],	// _items #2
	["rope6",           "ACE_rope6"],	// _items #3
	["rangeCard",       "ACE_RangeCard"],	// _items #4
	["spottingScope",   "ACE_SpottingScope"],	// _items #5
	["wirecutter",      "ACE_wirecutter"],	// _items #6
	["mineDetector",    "MineDetector"],	// _items #7
	["clacker",         "ACE_M26_Clacker"],	// _items #8
	["defusalKit",      "ACE_DefusalKit"],	// _items #9
	["flagRed",         "ACE_marker_flags_red"],	// _items #10
	["flagGreen",       "ACE_marker_flags_green"],	// _items #11
	["flashlight",      "ACE_Flashlight_XL50"],	// _items #12
	["eTool",           "ACE_EntrenchingTool"],	// _items #13
	["irStrobe",        "ACE_IR_Strobe_Item"],	// _items #14
	["uavBattery",      "ACE_UAVBattery"],	// _items #15
	["firstAid",        "FirstAidKit"],	// _items #16
	["paintBlack",      "ACE_SpraypaintBlack"],	// _items #17
	["paintBlue",       "ACE_SpraypaintBlue"],	// _items #18
	["paintGreen",      "ACE_SpraypaintGreen"],	// _items #19
	["paintRed",        "ACE_SpraypaintRed"],	// _items #20
	["chemGreen",       "Chemlight_green"],	// _items #21
	["chemIR",          "ACE_Chemlight_IR"],	// _items #22
	["flareGreen",      "ACE_HandFlare_Green"],	// _items #23
	["flareRed",        "ACE_HandFlare_Red"],	// _items #24
	["paintWhite",      "ACE_SpraypaintWhite"],	// _items #25
	["paintYellow",     "ACE_SpraypaintYellow"],	// _items #26
	["gps",             "ItemGPS"],	// _items #27
	["rangeTable82",    "ACE_RangeTable_82mm"]	// new, no old index
];

_itemsLink=[
    ["ItemMap","ItemCompass","ItemWatch","ItemAndroid"],                // (_itemsLink #0)
    ["ItemMap","gm_ge_army_conat2","gm_watch_kosei_80","ACE_DAGR"],     // (_itemsLink #1)
    ["vn_b_item_map","vn_b_item_compass","vn_b_item_watch","ACE_DAGR"]  // (_itemsLink #2)
];
_itemsRadio=[
    ["ACRE_PRC343","ACRE_PRC152","ACRE_PRC117F"],   // (_itemsRadio #0)
    ["ACRE_SEM52SL","ACRE_SEM70","ACRE_PRC117F"],   // (_itemsRadio #1)
    ["","ACRE_PRC77","ACRE_PRC117F"]                // (_itemsRadio #2)
];
_itemsTrow=[
    ["HandGrenade","SmokeShell","SmokeShellGreen","SmokeShellRed","SmokeShellYellow","SmokeShellPurple"],                                                                   // (_itemsTrow #0)
    ["gm_handgrenade_frag_dm51a1","gm_smokeshell_wht_gc","gm_smokeshell_grn_gc","gm_smokeshell_red_gc","gm_smokeshell_yel_gc","gm_smokeshell_blu_gc"],                      // (_itemsTrow #1)
    ["vn_m67_grenade_mag","vn_m18_white_mag","vn_m18_green_mag","vn_m18_red_mag","vn_m18_yellow_mag","vn_m18_purple_mag"]                                                   // (_itemsTrow #2)
];
_itemsTrowAmt=[
    [3,1,1],                // (_itemsTrowAmt #0) every player (vest)
    [16,16,8,8,8,8],        // (_itemsTrowAmt #1)
    [10,5,5,5,5,5],         // (_itemsTrowAmt #2)
    [20,10,10,10,10,10],    // (_itemsTrowAmt #3)
    [30,20,20,20,20,20],    // (_itemsTrowAmt #4)
    [0,2,2,3,3,3]           // (_itemsTrowAmt #5) extra for the radio roles, dmr, snp and spt (vest)
];
// Sniper and spotter: [ballistic computer, wind meter, tripod, spotting scope, entrenching tool], "" is nothing
_itemsSniper=[
    ["ACE_ATragMX","ACE_Kestrel4500","ACE_Tripod","ACE_SpottingScope","ACE_EntrenchingTool"],   // (_itemsSniper #0)
    ["ACE_ATragMX","ACE_Kestrel4500","ACE_Tripod","ACE_SpottingScope","ACE_EntrenchingTool"],   // (_itemsSniper #1)
    ["","","","ACE_SpottingScope","ACE_EntrenchingTool"]                                        // (_itemsSniper #2)
];
_itemsSniperAmt=[1,1,1,1,1];
_itemsGL=[
    [
        ["1Rnd_HE_Grenade_shell","1Rnd_Smoke_Grenade_shell","1Rnd_SmokeGreen_Grenade_shell","1Rnd_SmokeRed_Grenade_shell"],
        ["1Rnd_HE_Grenade_shell","UGL_FlareWhite_F","UGL_FlareGreen_F","UGL_FlareRed_F"]
    ],// (_itemsGL #0)
    [
        ["1Rnd_HE_Grenade_shell","1Rnd_Smoke_Grenade_shell","1Rnd_SmokeGreen_Grenade_shell","1Rnd_SmokeRed_Grenade_shell"],
        ["1Rnd_HE_Grenade_shell","UGL_FlareWhite_F","UGL_FlareGreen_F","UGL_FlareRed_F"]
    ],// (_itemsGL #1)
    [
        ["vn_40mm_m381_he_mag","vn_40mm_m680_smoke_w_mag","vn_40mm_m715_smoke_g_mag","vn_40mm_m682_smoke_r_mag"],
        ["vn_40mm_m381_he_mag","vn_40mm_m583_flare_w_mag","vn_40mm_m661_flare_g_mag","vn_40mm_m662_flare_r_mag"]
    ]// (_itemsGL #2)
];

_medic=[
    "ACE_fieldDressing",    // _medic #0
    "ACE_elasticBandage",   // _medic #1
    "ACE_quikclot",         // _medic #2
    "ACE_tourniquet",       // _medic #3
    "ACE_splint",           // _medic #4
    "ACE_painkillers",      // _medic #5
    "ACE_morphine",         // _medic #6
    "ACE_epinephrine",      // _medic #7
    "ACE_bloodIV",          // _medic #8
    "ACE_plasmaIV_500",     // _medic #9
    "ACE_salineIV_500",     // _medic #10
    "ACE_bodyBag",          // _medic #11
    "ACE_surgicalKit",      // _medic #12
    "ACE_personalAidKit"    // _medic #13
];
_medicAmt=[
    [100,100,20,24,30,10,60,40,12,12,4,20,2,20],// (_medicAmt #0)
    [50,50,10,12,15,5,30,20,6,6,2,10,1,10],     // (_medicAmt #1)
    [25,25,5,6,8,3,15,10,3,3,1,5,1,5],          // (_medicAmt #2)
    [13,13,3,3,4,2,8,5,2,2,1,3,1,3],            // (_medicAmt #3)
    [6,6,6,2,2,1,1,2,1],                        // (_medicAmt #4) every player (uniform): 6 medical items, PAK, cable ties, helmet cam
    [50,50,10,12,15,5,30,20,6,6,2,10,1,4]       // (_medicAmt #5) medic backpack
];
// Without ACE medical (the mod ace_nomedical, used in VN) the ACE items do not exist. Then there are only first aid kits (#0) and
// medikits (#13), the lists keep the same length and order
if !(isClass (configFile >> "CfgWeapons" >> "ACE_fieldDressing")) then
{
    _hasSOG = isClass (configFile >> "CfgWeapons" >> "vn_b_item_firstaidkit");
    _medic = _medic apply {""};
    _medic set [0, ["FirstAidKit", "vn_b_item_firstaidkit"] select _hasSOG];
    _medic set [13, ["Medikit", "vn_b_item_medikit_01"] select _hasSOG];
    _medicAmt=[
        [60,0,0,0,0,0,0,0,0,0,0,0,0,4], // (_medicAmt #0)
        [30,0,0,0,0,0,0,0,0,0,0,0,0,2], // (_medicAmt #1)
        [15,0,0,0,0,0,0,0,0,0,0,0,0,1], // (_medicAmt #2)
        [8,0,0,0,0,0,0,0,0,0,0,0,0,1],  // (_medicAmt #3)
        [4,0,0,0,0,0,0,2,1],            // (_medicAmt #4) every player (uniform): first aid kits, no medikit, cable ties, helmet cam
        [15,0,0,0,0,0,0,0,0,0,0,0,0,1]  // (_medicAmt #5) medic backpack
    ];
};

// Ammo every player carries. The crates have their own amounts (weaponCrates in XEH_postInit.sqf)
// Lines with (max): the first one is always given, the others only as long as the player stays below _maxWeight
_playerAmmo =
[
	["mags",		[5, 4]],	// Rifle, GL and Crew: [magazine, tracer magazine]
	["magsSingle",	7],			// Weapons with one magazine type (Air)
	["marksman",	6],			// dmr, snp and spt
	["machinegun",	3],			// (max) ar and mmg
	["assistant",	3],			// (max) aar, magazines for the ar
	["launcher",	3],			// (max) Reloadable launcher, per magazine type
	["disposableAT",	2],		// (max) Spare disposable launchers of riflat and mat
	["disposableAA",	0],		// (max) Spare disposable launchers of riflaa, these are heavy and do not fit back in a backpack once dropped
	["handgun",		2],
	["gl",			[10, 3, 2, 2]]	// Grenade launcher, same order as the GL shells
];

// Launchers that can be fired once, but do not show that in their config. Players and crates get loaded launchers instead of loose rockets.
// CBA disposable launchers are found automatically (LT_fnc_isDisposable). The class name has to be written exactly like in the weapon file
_singleUse = ["vn_m72"];

// Free space on top of the loadout of a player: [uniform, vest, backpack]. A rifle magazine takes about 8 to 10
_extraLoad = [50, 100, 400];

// Weight limit in kg for the loadout, only spare rockets, launchers and belts are left out to stay below it.
// A player is overloaded at 54.4 kg (maxSoldierLoad in config.cpp), so this leaves about 4 kg for what he picks up
_maxWeight = 50;

_itemsExpl=[
    [20,10],                                                        // (_itemsExpl #0)
    ["DemoCharge_Remote_Mag","SatchelCharge_Remote_Mag"],           // (_itemsExpl #1)
    ["gm_explosive_petn_charge","gm_explosive_plnp_charge"],        // (_itemsExpl #2)
    ["vn_mine_satchel_remote_02_mag","vn_mine_cartridge_mag"]       // (_itemsExpl #3)
];
_itemsMines=[
    [20,5,10,10,10],                                                                                                                    // (_itemsMines #0)
    ["APERSMine_Range_Mag","APERSMineDispenser_Mag","ATMine_Range_Mag","APERSBoundingMine_Range_Mag","SLAMDirectionalMine_Wire_Mag"],   // (_itemsMines #1)
    ["","gm_mine_at_tm46","gm_mine_at_dm21","gm_mine_ap_dm31",""],                                                                      // (_itemsMines #2)
    ["","","","",""]                                                                                                                    // (_itemsMines #3)
];

createHashMapFromArray
[
	["misc",		createHashMapFromArray _misc],
	["miscList",	_misc apply {_x #1}],
	["link",		_itemsLink],
	["radio",		_itemsRadio],
	["throw",		_itemsTrow],
	["throwAmt",	_itemsTrowAmt],
	["sniper",		_itemsSniper],
	["sniperAmt",	_itemsSniperAmt],
	["gl",			_itemsGL],
	["medic",		_medic],
	["medicAmt",	_medicAmt],
	["playerAmmo",	createHashMapFromArray _playerAmmo],
	["singleUse",	_singleUse],
	["extraLoad",	_extraLoad],
	["maxWeight",	_maxWeight],
	["expl",		_itemsExpl],
	["mines",		_itemsMines]
]
