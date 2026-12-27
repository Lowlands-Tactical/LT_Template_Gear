/*

	File: LT_wpn_DMR.sqf
	Author: Brainless_Ben

	Description:
	Designated marksman and spotter, options of the BASE period. Selected with the weapon parameter "[Weapon] DMR".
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
	[16, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MXM",
			[
				["arifle_MXM_F"],
				["30Rnd_65x39_caseless_mag"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], ["bipod_01_f_snd"], ["optic_hamr"]]
			]
		],
		[2, "VS-121",
			[
				["srifle_DMR_01_F"],
				["10Rnd_762x54_Mag"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_b"], ["bipod_02_f_blk"], ["optic_dms"]]
			]
		],
		[3, "Mk14 Mod 1 EBR",
			[
				["srifle_EBR_F"],
				["20Rnd_762x51_Mag"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_b"], ["bipod_03_f_blk"], ["optic_mrco"]]
			]
		],
		[4, "RRA LAR-15 AMR",
			[
				["hlc_rifle_samr2"],
				["30Rnd_556x45_Stanag"],
				[["JCA_acc_LaserModule_sand_Pointer"], ["JCA_acc_flashlight_tactical_sand"], ["hlc_muzzle_556NATO_OpsInc12th"], ["JCA_bipod_04_sand"], ["optic_DMS"]]
			]
		],
		[5, "FN TPR",
			[
				["hlc_WP_SSR"],
				["hlc_20Rnd_762x51_B_SCARH_Tan"],
				[["hlc_acc_DBALPL_Side"], ["hlc_acc_SF660"], ["hlc_muzzle_Miter18T"], ["hlc_grip_PMVFG_Black", "hlc_grip_AFG2"], ["hlc_optic_ATACR"]]
			]
		],
		[6, "H&K HK416 D20 [HK416]",
			[
				["hlc_rifle_416D20"],
				["30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_AICO_black"]]
			]
		],
		[7, "M4A1 5.56 mm (Black)",
			[
				["JCA_arifle_M4A1_black_F"],
				["30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["JCA_bipod_04_black"], ["JCA_optic_AICO_black"]]
			]
		],
		[8, "H&K PSG1",
			[
				["hlc_rifle_psg1"],
				["hlc_20rnd_762x51_T_G3"],
				[[""], [""], [""], ["bipod_01_F_blk"], [""]]
			]
		],
		[9, "MXM (SF)",
			[
				["arifle_NAF_MXM_SF"],
				["30Rnd_65x39_caseless_black_mag_Tracer"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_h_snd_f"], ["bipod_02_F_blk"], ["optic_Hamr"]]
			]
		],
		[10, "MSBS Grot MR / MSBS Grot MR (Black) / MSBS Grot MR (Camo)",
			[
				["arifle_MSBS65_Mark_F", "arifle_MSBS65_Mark_black_F", "arifle_MSBS65_Mark_camo_F"],
				["30Rnd_65x39_caseless_msbs_mag"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_ti_blk_f"], ["bipod_01_F_blk", "bipod_02_F_blk", "bipod_03_F_blk"], ["optic_sos"]]
			]
		],
		[11, "Cyrus (Black)",
			[
				["srifle_DMR_05_blk_F"],
				["10Rnd_93x64_DMR_05_Mag"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_93mmg"], ["bipod_01_f_blk"], ["ace_optic_sos_pip"]]
			]
		],
		[12, "Mk14 Mod 1 EBR (Black)",
			[
				["srifle_EBR_blk_lxWS"],
				["20Rnd_762x51_Mag_blk_lxWS"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], [""], ["bipod_01_F_blk"], ["optic_Hamr_sand_lxWS"]]
			]
		],
		[13, "H&K HK416 D20 [DSI]",
			[
				["hlc_rifle_416D20"],
				["30Rnd_556x45_Stanag_Tracer_Green"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], ["JCA_muzzle_snds_556_advanced_black"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_AICO_black"]]
			]
		],
		[14, "Remington ACR-E (Long/Black)",
			[
				["hlc_rifle_ACR_full_black"],
				["hlc_30rnd_Paracord_556x45_M"],
				[["JCA_acc_LaserModule_black_Pointer"], ["acc_flashlight"], ["hlc_muzzle_SF3P_556"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_AICO_black"]]
			]
		],
		[15, "G36K (RIS/Grip)",
			[
				["CUP_arifle_G36K_RIS"],
				["CUP_30Rnd_TE1_Green_Tracer_556x45_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], ["saber_light_lxWS"], ["hlc_muzzle_FSC30"], ["JCA_bipod_04_black"], ["JCA_optic_AHO_black"]]
			]
		],
		[16, "HK417 16.5 in (Black) [NAF]",
			[
				["arifle_NAF_HK417_blk"],
				["NAF_20Rnd_762x51_HK417"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_B"], ["bipod_01_F_blk"], ["optic_DMS"]]
			]
		],
		[17, "HK417 16.5 in AFG / GripPod (Black) [NAF]",
			[
				["arifle_NAF_HK417_AFG_blk", "arifle_NAF_HK417_GripPod_blk"],
				["NAF_20Rnd_762x51_HK417"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_B"], [""], ["NAF_optic_CompM4_3x_blk"]]
			]
		],
		[18, "MXM (Winter)",
			[
				["arifle_NAF_MXM_WTR"],
				["30Rnd_65x39_caseless_black_mag"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], ["bipod_01_F_blk"], ["optic_DMS"]]
			]
		]
	]
]

//=====================================================================================
