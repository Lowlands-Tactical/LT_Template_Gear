/*

	File: LT_wpn_GL.sqf
	Author: Brainless_Ben

	Description:
	Grenadier. A rifle that does not take the grenade shells itself gets a handheld grenade launcher. extra = [[grenade shells], [grenade shells with NVG on]], options of the GM period. Selected with the weapon parameter "[Weapon] GL".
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
				[[""], [""], [""], [""], [""]],
				[[""], [""]]
			]
		]

*/

//=====================================================================================

[
	[1, 3, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "FN FAL 50.00 GL (Wood)",
			[
				["arifle_SLR_GL_lxWS"],
				["20Rnd_762x51_slr_lxWS", "20Rnd_762x51_slr_reload_tracer_green_lxWS"],
				[[""], [""], [""], [""], [""]],
				[["1Rnd_40mm_HE_lxWS", "1Rnd_58mm_AT_lxWS", "1Rnd_50mm_Smoke_lxWS"], ["1Rnd_40mm_HE_lxWS", "1Rnd_58mm_AT_lxWS", "1Rnd_50mm_Smoke_lxWS"]]
			]
		],
		[2, "Handheld GL [NLD 90]",
			[
				["gm_c7a1_blk"],
				["gm_30Rnd_556x45mm_B_M855_stanag_gry", "gm_30Rnd_556x45mm_B_T_M856_stanag_gry"],
				[[""], [""], ["gm_suppressor_atec150_556mm_blk"], [""], ["gm_c79a1_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[3, "Handheld GL [G3A3]",
			[
				["gm_g3a3_oli"],
				["gm_20Rnd_762x51mm_AP_DM151_g3_blk", "gm_20Rnd_762x51mm_B_T_DM21A2_g3_blk"],
				[[""], ["gm_maglite_2d_hkslim_blk"], ["gm_bayonet_g3_oli"], [""], [""]],
				[["gm_1rnd_67mm_heat_dm22a1_g3", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["gm_1rnd_67mm_heat_dm22a1_g3", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[4, "Handheld GL [G11K2]",
			[
				["gm_g11k2_blk"],
				["gm_50Rnd_473x33mm_B_DM11_g11_blk", "gm_50Rnd_473x33mm_B_T_DM21_g11_blk"],
				[["gm_surefire_l72_red_bayonetg11_blk"], ["gm_surefire_l60_wht_bayonetg11_blk"], [""], [""], ["gm_g11_lps_prism11mm_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[5, "Handheld GL [G36A1]",
			[
				["gm_g36a1_blk"],
				["gm_30Rnd_556x45mm_B_DM11_g36_blk", "gm_30Rnd_556x45mm_B_T_DM21_g36_blk"],
				[[""], [""], [""], [""], [""]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[6, "Handheld GL [SG542]",
			[
				["gm_sg542_oli"],
				["gm_20Rnd_762x51mm_AP_DM151_sg542_blk", "gm_20Rnd_762x51mm_B_T_DM21_sg542_blk"],
				[[""], [""], ["gm_suppressor_atec150_762mm_blk"], [""], [""]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[7, "Handheld GL [SG550]",
			[
				["gm_sg550_oli"],
				["gm_30Rnd_556x45mm_B_DM11_sg550_brn", "gm_30Rnd_556x45mm_B_T_DM21_sg550_brn"],
				[[""], [""], [""], [""], [""]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		]
	]
]

//=====================================================================================
