/*

	File: LT_wpn_AT.sqf
	Author: Brainless_Ben

	Description:
	Light anti-tank launcher, [[launchers], [magazines], [attachments]], options of the GM period. Selected with the weapon parameter "[Weapon] AT".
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
				[]
			]
		]

*/

//=====================================================================================

[
	[1, 1, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "PzF44-2",
			[
				["gm_pzf44_2_oli_feroz2x17"],
				["gm_1Rnd_44x537mm_heat_dm32_pzf44_2"],
				[]
			]
		],
		[2, "PzF84 [NLD 90]",
			[
				["gm_pzf84_win_feroz2x17"],
				["gm_1Rnd_84x245mm_heat_t_DM22_carlgustaf"],
				[]
			]
		],
		[3, "PzF3 [G11K2]",
			[
				["gm_pzf3_blk"],
				["gm_1Rnd_60mm_heat_dm32_pzf3", "gm_1Rnd_60mm_heat_dm32_pzf3"],
				[]
			]
		],
		[4, "PzF3 [G36A1]",
			[
				["gm_pzf3_blk"],
				["gm_1Rnd_60mm_heat_dm32_pzf3", "gm_1Rnd_60mm_heat_dm22_pzf3"],
				[]
			]
		],
		[5, "PzF84 [SG542]",
			[
				["gm_pzf84_win_feroz2x17"],
				["gm_1Rnd_84x245mm_ILLUM_DM16_carlgustaf", "gm_1Rnd_84x245mm_heat_t_DM32_carlgustaf"],
				[]
			]
		]
	]
]

//=====================================================================================
