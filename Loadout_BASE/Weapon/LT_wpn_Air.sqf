/*

	File: LT_wpn_Air.sqf
	Author: Brainless_Ben

	Description:
	Air crew weapon, options of the BASE period. Selected with the weapon parameter "[Weapon] Air".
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
	[12, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MXC",
			[
				["arifle_MXC_F"],
				["30Rnd_65x39_caseless_mag"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], [""], ["optic_aco"]]
			]
		],
		[2, "Scorpion Evo 3 A1",
			[
				["SMG_02_F"],
				["30Rnd_9x21_Mag_SMG_02_Tracer_Green"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_L"], [""], ["optic_aco_grn_smg"]]
			]
		],
		[3, "CPW",
			[
				["hgun_PDW2000_F"],
				["30Rnd_9x21_Yellow_Mag"],
				[[""], [""], ["muzzle_snds_L"], [""], ["optic_holosight_smg"]]
			]
		],
		[4, "Vector SMG [NLD Colt]",
			[
				["SMG_01_F"],
				["30Rnd_45ACP_Mag_SMG_01_Tracer_Red"],
				[[""], ["acc_flashlight_smg_01"], ["muzzle_snds_acp"], [""], ["JCA_optic_ARO_black"]]
			]
		],
		[5, "H&K MP5K-PDW",
			[
				["hlc_smg_mp5k_PDW"],
				["hlc_30Rnd_9x19_B_MP5"],
				[[""], [""], ["muzzle_snds_L"], [""], ["JCA_optic_ARO_black"]]
			]
		],
		[6, "MXC (SF)",
			[
				["arifle_NAF_MXC_SF"],
				["30Rnd_65x39_caseless_black_mag_Tracer"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_h_snd_f"], ["bipod_02_F_blk"], ["JCA_optic_IHO_sand_magnifier"]]
			]
		],
		[7, "MP5K",
			[
				["SMG_05_F"],
				["30Rnd_9x21_Mag_SMG_02"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_l"], [""], ["optic_aco_grn_smg"]]
			]
		],
		[8, "Vector SMG [UNA (WS)]",
			[
				["SMG_01_Holo_F"],
				["30Rnd_45ACP_Mag_SMG_01"],
				[[""], ["acc_flashlight_smg_01"], [""], [""], ["optic_Holosight_smg"]]
			]
		],
		[9, "H&K MP5SD6",
			[
				["hlc_smg_mp5sd6"],
				["hlc_30Rnd_9x19_B_MP5"],
				[[""], [""], [""], [""], ["optic_Holosight_blk_F"]]
			]
		],
		[10, "Remington ACR-E (Compact/Black)",
			[
				["hlc_rifle_ACR_SBR_black"],
				["hlc_30rnd_Paracord_556x45_M"],
				[["JCA_acc_LaserModule_black_Pointer"], ["acc_flashlight"], ["hlc_muzzle_SF3P_556"], ["hlc_grip_PMVFG_Black"], ["JCA_optic_MROS_black_magnifier"]]
			]
		],
		[11, "G36C",
			[
				["CUP_arifle_G36C"],
				["CUP_30Rnd_TE1_Green_Tracer_556x45_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], ["saber_light_lxWS"], ["hlc_muzzle_FSC30"], ["JCA_bipod_04_black"], ["JCA_optic_AHO_black"]]
			]
		],
		[12, "MCX Rattler (Black) [NAF]",
			[
				["arifle_NAF_MCX_Rattler_blk"],
				["NAF_30Rnd_300BLK_Rattler"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["NAF_muzzle_snds_Rattler_blk"], [""], ["NAF_optic_Romeo4_blk"]]
			]
		],
		[13, "MXC (Winter)",
			[
				["arifle_NAF_MXC_WTR"],
				["30Rnd_65x39_caseless_black_mag"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], [""], ["optic_Holosight_blk_F"]]
			]
		]
	]
]

//=====================================================================================
