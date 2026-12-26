/*

	File: LT_wpn_Crew.sqf
	Author: Brainless_Ben

	Description:
	Vehicle crew weapon, options of the BASE period. Selected with the weapon parameter "[Weapon] Crew".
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
	[4, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MXC",
			[
				["arifle_MXC_F"],
				["30Rnd_65x39_caseless_mag", "30Rnd_65x39_caseless_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco"]]
			]
		],
		[2, "KH2002C Sama",
			[
				["arifle_Katiba_C_F"],
				["30Rnd_65x39_caseless_green", "30Rnd_65x39_caseless_green_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco_grn"]]
			]
		],
		[3, "F2000 Tactical (Camo)",
			[
				["arifle_Mk20C_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Yellow"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_m"], [""], ["optic_aco_grn"]]
			]
		],
		[4, "Colt C8 NLD [NAF]",
			[
				["arifle_NAF_C8NLD", "arifle_NAF_C8NLD_AFG", "arifle_NAF_C8NLD_GripPod"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]]
			]
		],
		[5, "Mk 16 CQC",
			[
				["CUP_arifle_Mk16_CQC"],
				["30Rnd_556x45_Stanag_Sand", "30Rnd_556x45_Stanag_Sand_Tracer_Green"],
				[["hlc_acc_DBALPL_Side"], ["hlc_acc_SF660"], ["hlc_muzzle_Miter18T"], ["hlc_grip_PMVFG_Black", "hlc_grip_AFG2"], ["hlc_optic_HensoldtZO_lo_Docter"]]
			]
		],
		[6, "HK416 CQC [HK416]",
			[
				["CUP_arifle_HK416_CQB_Black"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]]
			]
		],
		[7, "M4A1 5.56 mm CQB (Black)",
			[
				["JCA_arifle_M4A1_short_black_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]]
			]
		],
		[8, "H&K HK33A2",
			[
				["hlc_rifle_hk33a2"],
				["hlc_30rnd_556x45_M_HK33", "hlc_30rnd_556x45_M_HK33"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["hlc_muzzle_A1_FlashHider"], ["hlc_grip_AFG2"], ["optic_Yorris"]]
			]
		],
		[9, "MXC (SF)",
			[
				["arifle_NAF_MXC_SF"],
				["30Rnd_65x39_caseless_black_mag", "30Rnd_65x39_caseless_black_mag_Tracer"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_h_snd_f"], ["bipod_02_F_blk"], ["JCA_optic_IHO_sand_magnifier"]]
			]
		],
		[10, "MSBS Grot / MSBS Grot (Black) / MSBS Grot (Camo)",
			[
				["arifle_MSBS65_F", "arifle_MSBS65_black_F", "arifle_MSBS65_camo_F"],
				["30Rnd_65x39_caseless_msbs_mag", "30Rnd_65x39_caseless_msbs_mag_Tracer"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_ti_blk_f"], ["bipod_01_F_blk", "bipod_02_F_blk", "bipod_03_F_blk"], ["optic_hamr"]]
			]
		],
		[11, "AK-15K",
			[
				["arifle_AK12U_F"],
				["30Rnd_762x39_AK12_Mag_F", "30Rnd_762x39_AK12_Mag_Tracer_F"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["ace_muzzle_mzls_b"], ["bipod_01_f_blk"], ["optic_erco_blk_f"]]
			]
		],
		[12, "Vektor R5 Carbine",
			[
				["arifle_VelkoR5_lxWS"],
				["35Rnd_556x45_Velko_reload_tracer_green_lxWS", "35Rnd_556x45_Velko_tracer_green_lxWS"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["suppressor_l_lxWS"], [""], ["optic_aco"]]
			]
		],
		[13, "HK416 CQC [DSI]",
			[
				["CUP_arifle_HK416_CQB_Black"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["hlc_grip_PMVFG_Black"], ["hlc_optic_HensoldtZO_lo_Docter_2D"]]
			]
		],
		[14, "Remington ACR-E (Carbine/Black)",
			[
				["hlc_rifle_ACR_Carb_black"],
				["hlc_30rnd_Paracord_556x45_EPR", "hlc_30rnd_Paracord_556x45_M"],
				[["JCA_acc_LaserModule_black_Pointer"], ["acc_flashlight"], ["hlc_muzzle_SF3P_556"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_MROS_black_magnifier"]]
			]
		],
		[15, "G36C",
			[
				["CUP_arifle_G36C"],
				["CUP_30Rnd_556x45_G36", "CUP_30Rnd_TE1_Green_Tracer_556x45_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], ["saber_light_lxWS"], ["hlc_muzzle_FSC30"], ["JCA_bipod_04_black"], ["JCA_optic_AHO_black"]]
			]
		],
		[16, "HK416 10.4 in (Black) [NAF]",
			[
				["arifle_NAF_HK416_10_blk", "arifle_NAF_HK416_10_AFG_blk", "arifle_NAF_HK416_10_GripPod_blk"],
				["NAF_30Rnd_556x45_HK416", "NAF_30Rnd_556x45_HK416_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]]
			]
		],
		[17, "MCX Rattler (Black) [NAF]",
			[
				["arifle_NAF_MCX_Rattler_blk"],
				["NAF_30Rnd_300BLK_Rattler", "NAF_30Rnd_300BLK_Rattler_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["NAF_muzzle_snds_Rattler_blk"], [""], ["NAF_optic_Romeo4_blk"]]
			]
		],
		[18, "MXC (Winter)",
			[
				["arifle_NAF_MXC_WTR"],
				["30Rnd_65x39_caseless_black_mag", "30Rnd_65x39_caseless_black_mag_Tracer"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], [""], ["optic_Holosight_blk_F"]]
			]
		],
		[19, "M590A1 [NAF]",
			[
				["sgun_NAF_M590A1"],
				["NAF_8Rnd_12Gauge_Buck", "NAF_8Rnd_12Gauge_Slug"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
