/*

	File: LT_wpn_GL.sqf
	Author: Brainless_Ben

	Description:
	Grenadier. A rifle that does not take the grenade shells itself gets a handheld grenade launcher. extra = [[grenade shells], [grenade shells with NVG on]], options of the BASE period. Selected with the weapon parameter "[Weapon] GL".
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
				[[""], [""], [""], [""], [""]],
				[[""], [""]]
			]
		]

*/

//=====================================================================================

[
	[4, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MX 3GL",
			[
				["arifle_MX_GL_F"],
				["30Rnd_65x39_caseless_mag", "30Rnd_65x39_caseless_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[2, "KH2002 Sama KGL",
			[
				["arifle_Katiba_GL_F"],
				["30Rnd_65x39_caseless_green", "30Rnd_65x39_caseless_green_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco_grn"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[3, "F2000 EGLM (Camo)",
			[
				["arifle_Mk20_GL_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Yellow"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_m"], [""], ["optic_aco_grn"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[4, "Colt C7 NLD GL [NAF]",
			[
				["arifle_NAF_C7NLD_GL"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[5, "Mk 16 Standard EGLM",
			[
				["CUP_arifle_Mk16_STD_EGLM"],
				["30Rnd_556x45_Stanag_Sand", "30Rnd_556x45_Stanag_Sand_Tracer_Green"],
				[["hlc_acc_DBALPL_Side"], ["hlc_acc_SF660"], ["hlc_muzzle_Miter18T"], ["hlc_grip_PMVFG_Black", "hlc_grip_AFG2"], ["hlc_optic_HensoldtZO_lo_Docter"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[6, "HK416A5 11 in GL (Black) [HK416]",
			[
				["arifle_SPAR_01_GL_blk_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[7, "M4A1 5.56 mm GL (Black)",
			[
				["JCA_arifle_M4A1_GL_black_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[8, "H&K HK33KA2 (RIS/GL)",
			[
				["hlc_rifle_hk33a2RIS_GL"],
				["hlc_30rnd_556x45_M_HK33", "hlc_30rnd_556x45_M_HK33"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["hlc_muzzle_A1_FlashHider"], ["hlc_grip_AFG2"], ["optic_Yorris"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[9, "MX 3GL (SF)",
			[
				["arifle_NAF_MX_GL_SF"],
				["30Rnd_65x39_caseless_black_mag", "30Rnd_65x39_caseless_black_mag_Tracer"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_h_snd_f"], ["bipod_02_F_blk"], ["JCA_optic_IHO_sand_magnifier"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[10, "MSBS Grot GL / MSBS Grot GL (Black) / MSBS Grot GL (Camo)",
			[
				["arifle_MSBS65_GL_F", "arifle_MSBS65_GL_black_F", "arifle_MSBS65_GL_camo_F"],
				["30Rnd_65x39_caseless_msbs_mag", "30Rnd_65x39_caseless_msbs_mag_Tracer"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_ti_blk_f"], ["bipod_01_F_blk", "bipod_02_F_blk", "bipod_03_F_blk"], ["optic_hamr"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[11, "AK-15 GL",
			[
				["arifle_AK12_GL_F"],
				["30Rnd_762x39_AK12_Mag_F", "30Rnd_762x39_AK12_Mag_Tracer_F"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["ace_muzzle_mzls_b"], ["bipod_01_f_blk"], ["optic_erco_blk_f"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[12, "Vektor R5 Carbine GL",
			[
				["arifle_VelkoR5_GL_lxWS"],
				["35Rnd_556x45_Velko_reload_tracer_green_lxWS", "35Rnd_556x45_Velko_tracer_green_lxWS"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["suppressor_l_lxWS"], [""], ["optic_aco"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[13, "HK416A5 11 in GL (Black) [DSI]",
			[
				["arifle_SPAR_01_GL_blk_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["hlc_grip_PMVFG_Black"], ["hlc_optic_HensoldtZO_lo_Docter_2D"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[14, "Remington ACR-E (GL/Mid/Black)",
			[
				["hlc_rifle_ACR_GL_mid_black"],
				["hlc_30rnd_Paracord_556x45_EPR", "hlc_30rnd_Paracord_556x45_M"],
				[["JCA_acc_LaserModule_black_Pointer"], ["acc_flashlight"], ["hlc_muzzle_SF3P_556"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_MROS_black_magnifier"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[15, "G36K AG36 (RIS)",
			[
				["CUP_arifle_G36K_RIS_AG36"],
				["CUP_30Rnd_556x45_G36", "CUP_30Rnd_TE1_Green_Tracer_556x45_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], ["saber_light_lxWS"], ["hlc_muzzle_FSC30"], ["JCA_bipod_04_black"], ["JCA_optic_AHO_black"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[16, "HK416 14.5 in GL (Black) [NAF]",
			[
				["arifle_NAF_HK416_145_GL_blk"],
				["NAF_30Rnd_556x45_HK416", "NAF_30Rnd_556x45_HK416_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[17, "HK416 10.4 in GL (Black) [NAF]",
			[
				["arifle_NAF_HK416_10_GL_blk"],
				["NAF_30Rnd_556x45_HK416", "NAF_30Rnd_556x45_HK416_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[18, "MX 3GL (Winter)",
			[
				["arifle_NAF_MX_GL_WTR"],
				["30Rnd_65x39_caseless_black_mag", "30Rnd_65x39_caseless_black_mag_Tracer"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], [""], ["optic_Holosight_blk_F"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		],
		[19, "Colt C8 NLD GL",
			[
				["arifle_NAF_C8NLD_GL"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]],
				[["1Rnd_HE_Grenade_shell", "1Rnd_Smoke_Grenade_shell", "1Rnd_SmokeGreen_Grenade_shell", "1Rnd_SmokeRed_Grenade_shell"], ["1Rnd_HE_Grenade_shell", "UGL_FlareWhite_F", "UGL_FlareGreen_F", "UGL_FlareRed_F"]]
			]
		]
	]
]

//=====================================================================================
