/*

	File: fn_crateTables.sqf
	Author: Brainless_Ben

	Description:
	Builds the tables with the contents of every crate type: itemsCrates, gearCrates and weaponCrates.
	Only LT_fnc_vehicleLoadout uses them and that runs on the server, so they are built there, when the first crate is filled.

	itemsCrates:	CRATENAME >> period = ARRAY of items, Amount = ARRAY of SCALARS
	gearCrates:		SIDE >> CRATENAME
		period		= ARRAY of items
		Amount		= ARRAY of SCALARS
		Backpack	= ARRAY isBackpack + arrays of backpacks
		addToBP		= ARRAY [BOOL, items, amounts] extra items in the backpacks
	weaponCrates:	SIDE >> CRATENAME >> weapon name = ARRAY
		0 = HASHMAP weapon
		1 = BOOL isLauncher
		2 = SCALAR amount of weapons
		3 = BOOL ammo only
		4 = ARRAY of SCALARS ammo amounts

	Example:
	[] call LT_fnc_crateTables;

	Returns:
	true when the tables were built (Bool)

*/

private ["_timeStart", "_loadName", "_loadRole", "_missionPeriod", "_mortar", "_mortarBags", "_mortarItems", "_gear", "_weapons",
	"_items", "_itemsLink", "_itemsRadio", "_itemsTrow", "_itemsTrowAmt", "_medic", "_medicAmt", "_itemsExpl", "_itemsMines"];

if (!isServer) exitWith {false};

_timeStart = diag_tickTime;
_missionPeriod = MissionSettings get "Period";
_loadName = TabletSettings get "LOAD";
_loadRole = TabletSettings get "ROLES";
_items = LT_items get "miscList";
_itemsLink = LT_items get "link";
_itemsRadio = LT_items get "radio";
_itemsTrow = LT_items get "throw";
_itemsTrowAmt = LT_items get "throwAmt";
_medic = LT_items get "medic";
_medicAmt = LT_items get "medicAmt";
_itemsExpl = LT_items get "expl";
_itemsMines = LT_items get "mines";

itemsCrates = createHashMapFromArray[
	[_loadName #1 /*Crate Squad*/,createHashMapFromArray[
		["BASE",    [_items #13,_items #14,(_itemsExpl #1 #0)] +(_itemsTrow #0) +_medic],
		["GM",      [_items #13,"",(_itemsExpl #2 #0)] +(_itemsTrow #1) +_medic],
		["VN",      [_items #13,"",(_itemsExpl #3 #0)] +(_itemsTrow #2) +_medic],
		["Amount",  [2,8,8] +(_itemsTrowAmt #1) +(_medicAmt #2)]
	]],
	[_loadName #2 /*Crate Peleton*/,createHashMapFromArray[
		["BASE",    [_items #17,_items #18,_items #19,_items #20,_items #25,_items #26,_items #13,_items #14,_items #15,(_itemsRadio #0 #1)]],
		["GM",      [_items #17,_items #18,_items #19,_items #20,_items #25,_items #26,_items #13,"","",(_itemsRadio #1 #1)]],
		["VN",      [_items #17,_items #18,_items #19,_items #20,_items #25,_items #26,_items #13,"","",(_itemsRadio #2 #1)]],
		["Amount",  [10,10,10,10,10,10,6,16,4,3]]
	]],
	[_loadName #3 /*Crate Small*/,createHashMapFromArray[
		["BASE",    [_items #3,_items #15] +(_itemsTrow #0) +_medic],
		["GM",      [_items #3,""] +(_itemsTrow #1) +_medic],
		["VN",      [_items #3,""] +(_itemsTrow #2) +_medic],
		["Amount",  [3,1] +(_itemsTrowAmt #2) +(_medicAmt #3)]
	]],
	[_loadName #4 /*Crate Medium*/,createHashMapFromArray[
		["BASE",    [_items #3,_items #15] +(_itemsTrow #0) +_medic],
		["GM",      [_items #3,""] +(_itemsTrow #1) +_medic],
		["VN",      [_items #3,""] +(_itemsTrow #2) +_medic],
		["Amount",  [6,2] +(_itemsTrowAmt #3) +(_medicAmt #2)]
	]],
	[_loadName #5 /*Crate Large*/,createHashMapFromArray[
		["BASE",    [_items #3,_items #15] +(_itemsTrow #0) +_medic],
		["GM",      [_items #3,""] +(_itemsTrow #1) +_medic],
		["VN",      [_items #3,""] +(_itemsTrow #2) +_medic],
		["Amount",  [12,4] +(_itemsTrowAmt #4) +(_medicAmt #1)]
	]],
	[_loadName #6 /*Crate Explosives*/,createHashMapFromArray[
		["BASE",    [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsExpl #1)],
		["GM",      [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsExpl #2)],
		["VN",      [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsExpl #3)],
		["Amount",  [2,2,2,10,10] +(_itemsExpl #0)]
	]],
	[_loadName #7 /*Crate Mines*/,createHashMapFromArray[
		["BASE",    [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsMines #1)],
		["GM",      [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsMines #2)],
		["VN",      [_items #7,_items #8,_items #9,_items #10,_items #11] +(_itemsMines #3)],
		["Amount",  [2,2,2,10,10] +(_itemsMines #0)]
	]],
	[_loadName #8 /*Crate Medical*/,createHashMapFromArray[
		["BASE",    _medic],
		["GM",      _medic],
		["VN",      _medic],
		["Amount",  (_medicAmt #0)]
	]],
	[_loadName #11 /*Crate Comms*/,createHashMapFromArray[
		["BASE",    (_itemsLink #0) +(_itemsRadio #0) +((UnitWeapons get "LASER") get "BASE")],
		["GM",      (_itemsLink #1) +(_itemsRadio #1) +((UnitWeapons get "LASER") get "GM")],
		["VN",      (_itemsLink #2) +(_itemsRadio #2) +((UnitWeapons get "LASER") get "VN")],
		["Amount",  [8,8,8,2] +[8,2,0] +[2,2]]
	]],
	[_loadName #12 /*Crate NVG*/,createHashMapFromArray[
		["BASE",    [_items #12,_items #14,_items #21,_items #22]],
		["GM",      [_items #12,_items #14,_items #21,_items #22]],
		["VN",      [_items #12,_items #14,_items #21,_items #22]],
		["Amount",  [8,16,16,16]]
	]],
	[_loadName #13 /*Crate UAV*/,createHashMapFromArray[
		["BASE",    [_items #15,(_itemsRadio #0)#2] +((UnitWeapons get "LASER") get "BASE")],
		["GM",      [_items #15,(_itemsRadio #1)#2] +((UnitWeapons get "LASER") get "GM")],
		["VN",      [_items #15,(_itemsRadio #2)#2] +((UnitWeapons get "LASER") get "VN")],
		["Amount",  [10,1] +[1,1]]
	]]
];

gearCrates = createHashMap;
weaponCrates = createHashMap;
{
	_gear = switch (_x) do
	{
		case "EAST": {eastGear};
		case "GUER": {guerGear};
		default {westGear};
	};
	_weapons = switch (_x) do
	{
		case "EAST": {eastWeapons};
		case "GUER": {guerWeapons};
		default {westWeapons};
	};

	// Mortar of the side: [bags, items], see LT_wpn_MTR.sqf. Without one the crate only holds range tables
	_mortar = _weapons get "MTR";
	_mortarBags = _mortar param [0, []];
	_mortarItems = _mortar param [1, [(LT_items get "misc") get "rangeTable82"]];

	gearCrates set [_x, createHashMapFromArray[
		[_loadName #1 /*Crate Squad*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "Backpack")#2,2,"medic"],[(_gear get "Backpack")#0,1,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #2 /*Crate Peleton*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "UAV")#1,1,"none"],[(_gear get "Backpack")#2,1,"medic"],[(_gear get "Backpack")#0,1,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #4 /*Crate Medium*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "UAV")#1,1,"none"],[(_gear get "Backpack")#2,1,"medic"],[(_gear get "Backpack")#0,1,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #5 /*Crate Large*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "UAV")#1,2,"none"],[(_gear get "Backpack")#2,2,"medic"],[(_gear get "Backpack")#0,2,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #6 /*Crate Explosives*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "Backpack")#0,1,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #7 /*Crate Mines*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "Backpack")#0,1,"eng"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #8 /*Crate Medical*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "Backpack")#2,3,"medic"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #10 /*Crate Air*/,createHashMapFromArray[
			[_missionPeriod,[]],
			["Amount",      []],
			["Backpack",    [true,[(_gear get "Backpack")#0,2,"pilot"]]],
			["addToBP",     [true,[((_weapons get "AIR") get "Ammo")#0,((_weapons get "HG") get "Ammo")#0],[10,5]]]
		]],
		[_loadName #12 /*Crate NVG*/,createHashMapFromArray[
			[_missionPeriod,[selectRandom ((_gear get "NVG")#1)]],
			["Amount",      [8]],
			["Backpack",    [false,["",0,""]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #13 /*Crate UAV*/,createHashMapFromArray[
			[_missionPeriod,[(_gear get "UAV")#0]],
			["Amount",      [1]],
			["Backpack",    [true,[(_gear get "UAV")#1,5,"none"]]],
			["addToBP",     [false,[],[]]]
		]],
		[_loadName #14 /*Crate Mortar*/,createHashMapFromArray[
			[_missionPeriod,_mortarItems],
			["Amount",      _mortarItems apply {2}],
			["Backpack",    [_mortarBags isNotEqualTo []] +(_mortarBags apply {[_x,2,"none"]})],
			["addToBP",     [false,[],[]]]
		]]
	]];

	weaponCrates set [_x, createHashMapFromArray[
		[_loadName #1 /*Crate Squad*/,createHashMapFromArray[
			["Rifle",       [_weapons get "Rifle",false,0,true,[48,12]]],
			["RifleGL",     [_weapons get "RifleGL",false,0,true,[24,12,6,6]]],
			["Crew",        [_weapons get "Crew",false,0,true,[24,6]]],
			["AIR",         [_weapons get "AIR",false,0,true,[16]]],
			["HG",          [_weapons get "HG",false,0,true,[16]]],
			[_loadRole #7,  [_weapons get (_loadRole #7),true,4,true,[4]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,4,true,[4]]],
			[_loadRole #9,  [_weapons get (_loadRole #9),false,0,true,[12]]],
			["SR",          [_weapons get "SR",false,0,true,[12]]],
			[_loadRole #10, [_weapons get (_loadRole #10),false,0,true,[6]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,0,true,[6]]],
			[_loadRole #15, [_weapons get (_loadRole #15),true,0,true,[4]]]
		]],
		[_loadName #2 /*Crate Peleton*/,createHashMapFromArray[
			[_loadRole #7,  [_weapons get (_loadRole #7),true,1,false,[6]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,1,false,[6]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,1,false,[6]]],
			[_loadRole #15, [_weapons get (_loadRole #15),true,1,false,[4]]]
		]],
		[_loadName #3 /*Crate Small*/,createHashMapFromArray[
			["Rifle",       [_weapons get "Rifle",false,0,true,[8,8]]],
			["RifleGL",     [_weapons get "RifleGL",false,0,true,[10,5,0,0]]],
			["Crew",        [_weapons get "Crew",false,0,true,[8,8]]],
			["AIR",         [_weapons get "AIR",false,0,true,[8]]],
			["HG",          [_weapons get "HG",false,0,true,[8]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,0,true,[2]]],
			[_loadRole #9,  [_weapons get (_loadRole #9),false,0,true,[4]]],
			["SR",          [_weapons get "SR",false,0,true,[4]]],
			[_loadRole #10, [_weapons get (_loadRole #10),false,0,true,[3]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,0,true,[3]]]
		]],
		[_loadName #4 /*Crate Medium*/,createHashMapFromArray[
			["Rifle",       [_weapons get "Rifle",false,0,true,[16,16]]],
			["RifleGL",     [_weapons get "RifleGL",false,0,true,[20,10,4,4]]],
			["Crew",        [_weapons get "Crew",false,0,true,[16,16]]],
			["AIR",         [_weapons get "AIR",false,0,true,[16]]],
			["HG",          [_weapons get "HG",false,0,true,[16]]],
			[_loadRole #7,  [_weapons get (_loadRole #7),true,6,true,[6]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,6,true,[6]]],
			[_loadRole #9,  [_weapons get (_loadRole #9),false,0,true,[10]]],
			["SR",          [_weapons get "SR",false,0,true,[10]]],
			[_loadRole #10, [_weapons get (_loadRole #10),false,0,true,[6]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,0,true,[6]]],
			[_loadRole #15, [_weapons get (_loadRole #15),true,0,true,[4]]]
		]],
		[_loadName #5 /*Crate Large*/,createHashMapFromArray[
			["Rifle",       [_weapons get "Rifle",false,0,true,[24,24]]],
			["RifleGL",     [_weapons get "RifleGL",false,0,true,[30,15,8,8]]],
			["Crew",        [_weapons get "Crew",false,0,true,[24,24]]],
			["AIR",         [_weapons get "AIR",false,0,true,[24]]],
			["HG",          [_weapons get "HG",false,0,true,[24]]],
			[_loadRole #7,  [_weapons get (_loadRole #7),true,8,true,[8]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,8,true,[8]]],
			[_loadRole #9,  [_weapons get (_loadRole #9),false,0,true,[20]]],
			["SR",          [_weapons get "SR",false,0,true,[20]]],
			[_loadRole #10, [_weapons get (_loadRole #10),false,0,true,[8]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,0,true,[8]]],
			[_loadRole #15, [_weapons get (_loadRole #15),true,0,true,[8]]]
		]],
		[_loadName #9 /*Crate Weapons*/,createHashMapFromArray[
			["Rifle",       [_weapons get "Rifle",false,4,false,[0]]],
			["RifleGL",     [_weapons get "RifleGL",false,4,false,[0]]],
			["Crew",        [_weapons get "Crew",false,4,false,[0]]],
			["AIR",         [_weapons get "AIR",false,2,false,[0]]],
			["HG",          [_weapons get "HG",false,8,false,[0]]],
			[_loadRole #7,  [_weapons get (_loadRole #7),true,4,false,[0]]],
			[_loadRole #8,  [_weapons get (_loadRole #8),true,4,false,[0]]],
			[_loadRole #9,  [_weapons get (_loadRole #9),false,4,false,[0]]],
			["SR",          [_weapons get "SR",false,4,false,[0]]],
			[_loadRole #10, [_weapons get (_loadRole #10),false,2,false,[0]]],
			[_loadRole #14, [_weapons get (_loadRole #14),false,1,false,[0]]],
			[_loadRole #15, [_weapons get (_loadRole #15),true,2,false,[0]]]
		]]
	]];
} forEach (TabletSettings get "SIDES");

["Timing", ["Crate tables: %1 ms", round ((diag_tickTime - _timeStart) * 1000)], 2] call LT_fnc_log;

true
