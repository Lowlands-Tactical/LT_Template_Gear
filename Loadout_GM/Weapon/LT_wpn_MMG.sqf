/*

	File: LT_wpn_MMG.sqf
	Author: Brainless_Ben

	Description:
	Medium machine gun, the scope is the last attachment, options of the GM period. Selected with the weapon parameter "[Weapon] MMG".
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
	[1, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "LMG M/62 7.62x51 mm",
			[
				["gm_lmgm62_blk"],
				["gm_120Rnd_762x51mm_B_T_DM21A2_mg3_grn"],
				[[""], [""], [""], [""], ["gm_c79a1_blk"]]
			]
		],
		[2, "HMG PKM 7.62x54 mmR",
			[
				["gm_hmgpkm_prp"],
				["gm_100Rnd_762x54mmR_B_T_7t2_pk_grn"],
				[[""], [""], [""], [""], ["gm_c79a1_blk"]]
			]
		],
		[3, "M60",
			[
				["hlc_lmg_m60"],
				["hlc_200Rnd_762x51_M_M60E4"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
