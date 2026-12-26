/*

	File: LT_roles.sqf
	Author: Brainless_Ben

	Description:
	What every role gets, one row per role. LT_fnc_unitLoadout reads the row of the unit.

	[role, [weapon, extra weapon, backpack, binoculars, clothing, role items, traits, radios]]
	  weapon       = weapon class of the normal weapon: "Main", "GL", "Crew" or "Air", "" is none
	  extra weapon = weapon class next to it (or instead of it): "AT", "AA", "MAT", "DMR", "SR", "AR" or "MMG", "" is none
	  backpack     = "small", "large", "radio", "medic", "air" (parachute), "mortarTube", "mortarBase", "lvdw"
	                 "radio" is a small backpack when the long range radio is off, only comms always gets the radio
	                 "radio" roles also get a GPS and the extra vest items
	  binoculars   = true is normal binoculars, false is a laser designator with batteries
	  clothing     = clothing of the camo set: "Default", "Medic", "Vehicle", "Pilot", "AirCrew", "Jet", "Sniper"
	  role items   = where the items of the role go: "vest", "uniform", "backpack", "" is no role items. The items are in ItemsGear (XEH_preInit.sqf)
	  traits       = "engineer", "explosiveSpecialist", "medic", "UAVHacker"
	  radios       = "long" is the long range radio (152), "crew" is the crew radio (117F, only in groups that use one). Everybody gets the short range radio (343)
	                 The role decides the radios, the group decides the channels (LT_fnc_radioPreset in LT_Template_Base)

	A new role also has to be in the ROLES list of LT_Template_Base (XEH_PreInit.sqf, always at the end) and in the Eden attribute (cfg3DEN.hpp).
	A role that is in only one of the lists is an error in the RPT.

	Example:
	RoleSettings = createHashMapFromArray (call compile preprocessFileLineNumbers "\lt_template_gear\Items\LT_roles.sqf");

	Returns:
	Array of [role, settings]

*/

//=====================================================================================

[
//	 role      [weapon  extra  backpack      bino   clothing   role items  traits                                radios]
	["com",    ["GL",   "",    "radio",      false, "Default", "vest",     ["UAVHacker"],                        ["long", "crew"]]],
	["sql",    ["GL",   "",    "radio",      false, "Default", "",         [],                                   ["long"]]],
	["jtac",   ["GL",   "",    "radio",      false, "Default", "vest",     ["UAVHacker"],                        ["long", "crew"]]],
	["ftl",    ["GL",   "",    "radio",      false, "Default", "",         [],                                   ["long"]]],
	["gren",   ["GL",   "",    "small",      false, "Default", "uniform",  ["engineer"],                         []]],
	["comms",  ["GL",   "",    "radio",      false, "Default", "",         ["UAVHacker"],                        ["long", "crew"]]],
	["rifl",   ["Main", "",    "small",      true,  "Default", "",         [],                                   []]],
	["riflat", ["Main", "AT",  "large",      true,  "Default", "uniform",  ["engineer"],                         []]],
	["riflaa", ["Main", "AA",  "large",      true,  "Default", "",         [],                                   []]],
	["dmr",    ["",     "DMR", "small",      false, "Default", "backpack", [],                                   []]],
	["ar",     ["",     "AR",  "small",      true,  "Default", "",         [],                                   []]],
	["aar",    ["Main", "",    "small",      false, "Default", "",         [],                                   []]],
	["medic",  ["Main", "",    "medic",      true,  "Medic",   "backpack", ["medic"],                            []]],
	["eng",    ["Crew", "",    "small",      true,  "Default", "backpack", ["engineer", "explosiveSpecialist"],  ["long"]]],
	["snp",    ["",     "SR",  "small",      false, "Sniper",  "backpack", [],                                   []]],
	["spt",    ["",     "DMR", "small",      false, "Sniper",  "backpack", [],                                   ["long"]]],
	["mmg",    ["",     "MMG", "large",      true,  "Default", "",         [],                                   []]],
	["mat",    ["Main", "MAT", "large",      true,  "Default", "",         [],                                   []]],
	["mtrgnr", ["Main", "",    "mortarTube", false, "Default", "vest",     [],                                   []]],
	["mtrass", ["Main", "",    "mortarBase", false, "Default", "vest",     [],                                   ["long"]]],
	["vhco",   ["Crew", "",    "radio",      false, "Vehicle", "",         ["engineer"],                         ["long", "crew"]]],
	["vhgu",   ["Crew", "",    "small",      true,  "Vehicle", "",         ["engineer", "explosiveSpecialist"],  ["long"]]],
	["vhdr",   ["Crew", "",    "small",      true,  "Vehicle", "",         ["medic"],                            ["long"]]],
	["pilot",  ["Air",  "",    "air",        false, "Pilot",   "",         ["engineer", "explosiveSpecialist"],  ["long", "crew"]]],
	["crew",   ["Air",  "",    "air",        false, "AirCrew", "",         ["medic"],                            ["long"]]],
	["jet",    ["Air",  "",    "air",        false, "Jet",     "",         ["medic"],                            ["long", "crew"]]],
	["lvdw",   ["Main", "",    "lvdw",       true,  "Default", "",         [],                                   []]]
]

//=====================================================================================
