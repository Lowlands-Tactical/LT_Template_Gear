/*

	File: LT_wpn_Handgun.sqf
	Author: Brainless_Ben

	Description:
	Handgun, options of the BASE period. Selected with the weapon parameter "[Weapon] Handgun".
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
				[[""], [""], [""], [""], [""]]
			]
		]

*/

//=====================================================================================

[
	[8, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "P99",
			[
				["hgun_P07_F"],
				["16Rnd_9x21_Mag"],
				[[""], [""], ["muzzle_snds_l"], [""], [""]]
			]
		],
		[2, "MP-443 Grach [CSAT]",
			[
				["hgun_Rook40_F"],
				["16Rnd_9x21_Mag"],
				[[""], [""], ["muzzle_snds_L"], [""], [""]]
			]
		],
		[3, "Custom Covert II",
			[
				["hgun_ACPC2_F"],
				["9Rnd_45ACP_Mag"],
				[[""], ["acc_flashlight_pistol"], ["muzzle_snds_acp"], [""], [""]]
			]
		],
		[4, "G17 (Black)",
			[
				["CUP_hgun_Glock17_blk"],
				["CUP_17Rnd_9x19_glock17"],
				[[""], [""], ["muzzle_snds_L"], [""], [""]]
			]
		],
		[5, "Desert Eagle",
			[
				["CUP_hgun_Deagle"],
				["CUP_7Rnd_50AE_Deagle"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[6, "MP-443 Grach [AK15]",
			[
				["hgun_Rook40_F"],
				["16Rnd_9x21_Mag"],
				[[""], [""], ["muzzle_snds_l"], [""], [""]]
			]
		],
		[7, "SigSauer P226R Elite (.40)",
			[
				["hlc_pistol_P226R_40Elite"],
				["hlc_12Rnd_40sw_JHP_P226"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[8, "Glock 17 (Black) [NAF]",
			[
				["hgun_NAF_G17G5_blk"],
				["NAF_17Rnd_9x19_G17"],
				[[""], ["NAF_acc_PL2_blk"], ["muzzle_snds_L"], [""], [""]]
			]
		]
	]
]

//=====================================================================================
