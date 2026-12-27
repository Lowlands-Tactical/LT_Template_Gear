/*

	File: LT_wpn_AT.sqf
	Author: Brainless_Ben

	Description:
	Light anti-tank launcher, [[launchers], [magazines], [attachments]], options of the BASE period. Selected with the weapon parameter "[Weapon] AT".
	The file returns [default option per side, options]:
	  default option per side = [WEST, EAST, GUER], the option number that "Side default" gives
	  option = [number, "name", [[weapons], [magazines], [[IR laser], [flashlight], [muzzle], [bipod], [scope]], extra]]
	  weapons     = one is picked at random
	  magazines   = [magazine, tracer magazine] for Main, GL and Crew, [magazine] for the other rifles, all magazines for AT, AA and MAT
	  attachments = one item per slot is picked at random, [""] is nothing. Launchers: only the scope slot is used (some launchers take an optic), leave the other slots empty. [] means no attachments
	The number is the value in the mission parameters, the name is its text. Keep the numbers in the paramsBASE.hpp up to date.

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
	[4, 2, 9],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "PzF3",
			[
				["gm_pzf3_blk"],
				["gm_1Rnd_60mm_heat_dm22_pzf3", "gm_1Rnd_60mm_heat_dm32_pzf3"],
				[]
			]
		],
		[2, "RPG-32",
			[
				["launch_RPG32_F"],
				["RPG32_F", "RPG32_HE_F"],
				[]
			]
		],
		[3, "MAAWS Mk4 Mod 0 (Green)",
			[
				["launch_MRAWS_green_rail_F"],
				["MRAWS_HEAT_F", "MRAWS_HE_F"],
				[]
			]
		],
		[4, "Panzerfaust 3 [NAF]",
			[
				["launch_NAF_Pzf3"],
				["NAF_1Rnd_110mm_Pzf3_DM22", "NAF_1Rnd_110mm_Pzf3_DM32"],
				[]
			]
		],
		[5, "M72 LAW [NAF]",
			[
				["launch_NAF_M72_Loaded"],
				["CBA_FakeLauncherMagazine"],
				[]
			]
		],
		[6, "Mk153 SMAW (Black) [CUP]",
			[
				["CUP_launch_Mk153Mod0_blk"],
				["CUP_SMAW_HEDP_M", "CUP_SMAW_HEAA_M", "CUP_SMAW_NE_M"],
				[[], [], [], [], ["CUP_optic_SMAW_Scope"]]
			]
		],
		[7, "M47 Dragon [CUP]",
			[
				["CUP_launch_M47"],
				["CUP_Dragon_EP1_M"],
				[]
			]
		],
		[8, "RPG-7V [CUP]",
			[
				["CUP_launch_RPG7V"],
				["CUP_PG7VL_M", "CUP_OG7_M", "CUP_PG7VR_M"],
				[[], [], [], [], ["CUP_optic_PGO7V3"]]
			]
		],
		[9, "Panzerfaust 3 [CUP]",
			[
				["CUP_launch_PzF3"],
				["CBA_FakeLauncherMagazine"],
				[]
			]
		]
	]
]

//=====================================================================================
