/*

	File: LT_wpn_Main.sqf
	Author: Brainless_Ben

	Description:
	Rifleman primary weapon, options of the BASE period. Selected with the weapon parameter "[Weapon] Main".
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
		[1, "MX",
			[
				["arifle_MX_F"],
				["30Rnd_65x39_caseless_mag", "30Rnd_65x39_caseless_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], ["bipod_01_f_snd"], ["optic_aco"]]
			]
		],
		[2, "KH2002 Sama",
			[
				["arifle_Katiba_F"],
				["30Rnd_65x39_caseless_green", "30Rnd_65x39_caseless_green_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco_grn"]]
			]
		],
		[3, "F2000 (Camo)",
			[
				["arifle_Mk20_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Yellow"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_m"], [""], ["optic_aco_grn"]]
			]
		],
		[4, "Colt C7 NLD [NAF]",
			[
				["arifle_NAF_C7NLD", "arifle_NAF_C7NLD_AFG", "arifle_NAF_C7NLD_GripPod"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]]
			]
		],
		[5, "Mk 16 Standard",
			[
				["CUP_arifle_Mk16_STD"],
				["30Rnd_556x45_Stanag_Sand", "30Rnd_556x45_Stanag_Sand_Tracer_Green"],
				[["hlc_acc_DBALPL_Side"], ["hlc_acc_SF660"], ["hlc_muzzle_Miter18T"], ["hlc_grip_PMVFG_Black", "hlc_grip_AFG2"], ["hlc_optic_HensoldtZO_lo_Docter"]]
			]
		],
		[6, "HK416A5 11 in (Black) [HK416]",
			[
				["arifle_SPAR_01_blk_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]]
			]
		],
		[7, "M4A1 5.56 mm (Black)",
			[
				["JCA_arifle_M4A1_black_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_ACOG_black"]]
			]
		],
		[8, "H&K HK33KA2 (RIS)",
			[
				["hlc_rifle_hk33a2RIS"],
				["hlc_30rnd_556x45_M_HK33", "hlc_30rnd_556x45_M_HK33"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["hlc_muzzle_A1_FlashHider"], ["hlc_grip_AFG2"], ["optic_Yorris"]]
			]
		],
		[9, "MX (SF)",
			[
				["arifle_NAF_MX_SF"],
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
		[11, "AK-15",
			[
				["arifle_AK12_F"],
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
		[13, "HK416A5 11 in (Black) [DSI]",
			[
				["arifle_SPAR_01_blk_F"],
				["30Rnd_556x45_Stanag", "30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["hlc_grip_PMVFG_Black"], ["hlc_optic_HensoldtZO_lo_Docter_2D"]]
			]
		],
		[14, "Remington ACR-E (Mid/Black)",
			[
				["hlc_rifle_ACR_MID_black"],
				["hlc_30rnd_Paracord_556x45_EPR", "hlc_30rnd_Paracord_556x45_M"],
				[["JCA_acc_LaserModule_black_Pointer"], ["acc_flashlight"], ["hlc_muzzle_SF3P_556"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_MROS_black_magnifier"]]
			]
		],
		[15, "G36K (RIS/Grip)",
			[
				["CUP_arifle_G36K_RIS"],
				["CUP_30Rnd_556x45_G36", "CUP_30Rnd_TE1_Green_Tracer_556x45_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], ["saber_light_lxWS"], ["hlc_muzzle_FSC30"], ["JCA_bipod_04_black"], ["JCA_optic_AHO_black"]]
			]
		],
		[16, "HK416 14.5 in (Black) [NAF]",
			[
				["arifle_NAF_HK416_145_blk", "arifle_NAF_HK416_145_AFG_blk", "arifle_NAF_HK416_145_GripPod_blk"],
				["NAF_30Rnd_556x45_HK416", "NAF_30Rnd_556x45_HK416_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]]
			]
		],
		[17, "MCX Virtus (Black) [NAF]",
			[
				["arifle_NAF_MCX_Virtus_blk"],
				["NAF_30Rnd_300BLK_MCX", "NAF_30Rnd_300BLK_MCX_Tracer"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], [""], [""], ["NAF_optic_Romeo4_blk"]]
			]
		],
		[18, "MX (Winter)",
			[
				["arifle_NAF_MX_WTR"],
				["30Rnd_65x39_caseless_black_mag", "30Rnd_65x39_caseless_black_mag_Tracer"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], ["bipod_01_F_blk"], ["optic_Holosight_blk_F"]]
			]
		]
	]
]

//=====================================================================================
