/*

	File: LT_wpn_SR.sqf
	Author: Brainless_Ben

	Description:
	Sniper, options of the GM period. Selected with the weapon parameter "[Weapon] SR".
	The file returns [default option per side, options]:
	  default option per side = [WEST, EAST, GUER], the option number that "Side default" gives
	  option = [number, "name", [[weapons], [magazines], [[IR laser], [flashlight], [muzzle], [bipod], [scope]], extra]]
	  weapons     = one is picked at random
	  magazines   = [magazine, tracer magazine] for Main, GL and Crew, [magazine] for the other rifles, all magazines for AT, AA and MAT
	  attachments = one item per slot is picked at random, [""] is nothing. Launchers: only the scope slot is used (some launchers take an optic), leave the other slots empty. [] means no attachments
	The number is the value in the mission parameters, the name is its text. Keep the numbers in the paramsGM.hpp up to date.

	Empty option for when one is added
		[00, "Name",
			[
				[""],
				[""],
				[[""], [""], [""], [""], [""]]
			]
		]

*/

//=====================================================================================

[
	[1, 1, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "PSG1",
			[
				["gm_psg1_blk"],
				["gm_20Rnd_762x51mm_B_T_DM21_g3_blk"],
				[[""], [""], [""], [""], ["gm_zf6x42_psg1_stanag_blk"]]
			]
		]
	]
]

//=====================================================================================
