/*

	File: LT_wpn_Air.sqf
	Author: Brainless_Ben

	Description:
	Air crew weapon, options of the GM period. Selected with the weapon parameter "[Weapon] Air".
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
		[1, "MP2A1 9x19 mm",
			[
				["gm_mp2a1_blk"],
				["gm_32Rnd_9x19mm_B_DM51_mp2_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "GV M/75 Carbine 7.62x51 mm [G3A3]",
			[
				["gm_gvm75carb_oli"],
				["gm_20Rnd_762x51mm_AP_DM151_g3_blk"],
				[[""], [""], ["gm_bayonet_g3_oli"], [""], [""]]
			]
		],
		[3, "G53A3 5.56x45 mm (Black)",
			[
				["gm_hk53a3_blk"],
				["gm_30Rnd_556x45mm_B_T_DM21_hk33_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "GV M/75 Carbine 7.62x51 mm [SG542]",
			[
				["gm_gvm75carb_oli"],
				["gm_20Rnd_762x51mm_AP_DM151_g3_blk"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[5, "SG551 5.56x45 mm",
			[
				["gm_sg551_oli"],
				["gm_30Rnd_556x45mm_B_T_DM21_sg550_brn"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
