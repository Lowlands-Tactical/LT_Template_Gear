/*

	File: LT_wpn_DMR.sqf
	Author: Brainless_Ben

	Description:
	Designated marksman and spotter, options of the GM period. Selected with the weapon parameter "[Weapon] DMR".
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
		[1, "FN FAL 50.00",
			[
				["arifle_SLR_V_lxWS"],
				["20Rnd_762x51_slr_lxWS"],
				[[""], [""], ["suppressor_h_lxWS"], [""], ["gm_feroz24_ris_blk"]]
			]
		],
		[2, "C7A1 5.56x45 mm (Black)",
			[
				["gm_c7a1_blk"],
				["gm_30Rnd_556x45mm_B_M855_stanag_gry"],
				[[""], [""], [""], [""], ["gm_feroz24_ris_blk"]]
			]
		],
		[3, "G3A3 7.62x51 mm (Olive)",
			[
				["gm_g3a3_oli"],
				["gm_20Rnd_762x51mm_AP_DM151_g3_blk"],
				[[""], [""], [""], [""], ["gm_blits_stanagClaw_oli"]]
			]
		],
		[4, "G8A2 7.62x51 mm (Black)",
			[
				["gm_g8a2_blk"],
				["gm_20Rnd_762x51mm_AP_DM151_g3_blk"],
				[[""], [""], [""], ["gm_g8_bipod_blk"], ["gm_blits_stanagHK_blk"]]
			]
		],
		[5, "G8A1 7.62x51 mm (Black)",
			[
				["gm_g8a1_blk"],
				["gm_20Rnd_762x51mm_B_T_DM21_g3_blk"],
				[[""], [""], [""], ["gm_g8_bipod_blk"], ["gm_feroz24_stanagClaw_blk"]]
			]
		]
	]
]

//=====================================================================================
