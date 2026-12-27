/*

	File: LT_wpn_AR.sqf
	Author: Brainless_Ben

	Description:
	Autorifleman, options of the GM period. Selected with the weapon parameter "[Weapon] AR".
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
	[1, 2, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "Vektor SS-77",
			[
				["LMG_S77_lxWS"],
				["100Rnd_762x51_S77_Green_lxWS"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "MG3 7.62x51 mm",
			[
				["gm_mg3_blk"],
				["gm_120Rnd_762x51mm_B_T_DM21A2_mg3_grn"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
