/*

	File: LT_wpn_Crew.sqf
	Author: Brainless_Ben

	Description:
	Vehicle crew weapon, options of the GM period. Selected with the weapon parameter "[Weapon] Crew".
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
	[1, 3, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MP2A1 9x19 mm [NLD 80]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM51_mp2_blk", "gm_32Rnd_9x19mm_B_DM51_mp2_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "MP2A1 9x19 mm [NLD 90]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM51_mp2_blk", "gm_32Rnd_9x19mm_B_DM51_mp2_blk"],
				[[""], [""], ["gm_suppressor_atec150_556mm_blk"], [""], ["gm_c79a1_blk"]]
			]
		],
		[3, "MP2A1 9x19 mm [G3A3]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM11_mp2_blk", "gm_32Rnd_9x19mm_AP_DM91_mp2_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "MP2A1 9x19 mm [G11K2]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM11_mp2_blk", "gm_32Rnd_9x19mm_AP_DM91_mp2_blk"],
				[["gm_surefire_l72_red_bayonetg11_blk"], ["gm_surefire_l60_wht_bayonetg11_blk"], [""], [""], ["gm_g11_lps_prism11mm_blk"]]
			]
		],
		[5, "MP2A1 9x19 mm [G36A1]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM11_mp2_blk", "gm_32Rnd_9x19mm_AP_DM91_mp2_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[6, "MP2A1 9x19 mm [SG542]",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM11_mp2_blk", "gm_32Rnd_9x19mm_AP_DM91_mp2_blk"],
				[[""], [""], ["gm_suppressor_atec150_762mm_blk"], [""], [""]]
			]
		]
	]
]

//=====================================================================================
