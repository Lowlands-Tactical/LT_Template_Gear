/*

	File: LT_wpn_CUSTOM.sqf
	Author: Brainless_Ben

	Description:
	Weapon set per class (fallback). This is the last-resort fallback: a HashMap, class name >> [weapons, magazines, attachments, extra]. Every class is used when the class file of the period gives nothing.
	  weapons      = array of classnames, one is picked at random
	  magazines    = [magazine, tracer magazine] for Main/GL/Crew, [magazine] for the other rifles, all magazines for AT/AA/MAT
	  attachments  = [IR laser, flashlight, muzzle, bipod, scope], each an array of classnames (one is picked at random)
	  extra        = GL only: [grenade shells, grenade shells with NVG on]
	Every use of this file is logged as a warning by LT_fnc_weaponSets (tag weaponSets). Bino is not used yet, MTR (the mortar) has no fallback.

*/

//=====================================================================================

createHashMapFromArray
[
	["Main", [
		["arifle_SDAR_F"],
		["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_red"],
		[[""], [""], [""], [""], [""]]
	]],
	["GL", [
		["arifle_SDAR_F"],
		["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_red"],
		[[""], [""], [""], [""], [""]],
		[["", "", "", ""], ["", "", "", ""]]
	]],
	["Crew", [
		["SMG_02_F"],
		["30Rnd_9x21_Mag_SMG_02", "30Rnd_9x21_Mag_SMG_02_Tracer_Red"],
		[[""], [""], [""], [""], [""]]
	]],
	["Air", [
		["SMG_01_F"],
		["30Rnd_45ACP_Mag_SMG_01"],
		[[""], [""], [""], [""], [""]]
	]],
	["DMR", [
		["srifle_GM6_F"],
		["5Rnd_127x108_Mag"],
		[[""], [""], [""], [""], [""]]
	]],
	["AR", [
		["LMG_Mk200_F"],
		["200Rnd_65x39_cased_Box"],
		[[""], [""], [""], [""], [""]]
	]],
	["Handgun", [
		["hgun_ACPC2_F"],
		["9Rnd_45ACP_Mag"],
		[[""], [""], [""], [""], [""]]
	]],
	["AT", [
		["launch_NLAW_F"],
		[""],
		[]
	]],
	["SR", [
		["srifle_GM6_F"],
		["5Rnd_127x108_Mag"],
		[[""], [""], [""], [""], [""]]
	]],
	["AA", [
		["launch_B_Titan_F"],
		["Titan_AA"],
		[]
	]],
	["MMG", [
		["LMG_Zafir_F"],
		["150Rnd_762x54_Box"],
		[[""], [""], [""], [""], [""]]
	]],
	["MAT", [
		["launch_B_Titan_short_F"],
		["Titan_AT"],
		[]
	]],
	["Bino", [
		["Camera_lxWS"],
		[],
		[]
	]]
]

//=====================================================================================
