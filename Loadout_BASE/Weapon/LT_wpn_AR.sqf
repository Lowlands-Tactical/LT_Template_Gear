/*

	File: LT_wpn_AR.sqf
	Author: Brainless_Ben

	Description:
	Autorifleman, options of the BASE period. Selected with the weapon parameter "[Weapon] AR".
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
	[11, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "MX LSW",
			[
				["arifle_MX_SW_F"],
				["100Rnd_65x39_caseless_mag_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h_mg"], ["bipod_01_f_snd"], ["optic_hamr"]]
			]
		],
		[2, "Negev NG7",
			[
				["LMG_Zafir_F"],
				["150Rnd_762x54_Box"],
				[[""], [""], [""], [""], ["optic_arco_ak_blk_f"]]
			]
		],
		[3, "Stoner 99 LMG",
			[
				["LMG_Mk200_F"],
				["200Rnd_65x39_cased_Box_Tracer"],
				[["acc_pointer_ir"], ["acc_flashlight"], ["muzzle_snds_h"], ["bipod_01_f_snd"], ["optic_hamr"]]
			]
		],
		[4, "FN Minimi SPW",
			[
				["LMG_03_F"],
				["hlc_200rnd_556x45_M_SAW"],
				[[""], [""], ["hlc_muzzle_A1_FlashHider"], [""], ["JCA_optic_ARO_black"]]
			]
		],
		[5, "MX LSW (SF)",
			[
				["arifle_NAF_MX_AR_SF"],
				["100Rnd_65x39_caseless_black_mag_tracer"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["muzzle_snds_h_snd_f"], ["bipod_02_F_blk"], ["JCA_optic_IHO_sand_magnifier"]]
			]
		],
		[6, "RPK",
			[
				["arifle_RPK12_F"],
				["75rnd_762x39_AK12_Mag_F"],
				[["ace_acc_pointer_green"], ["acc_flashlight"], ["ace_muzzle_mzls_b"], [""], ["optic_arco_blk_f"]]
			]
		],
		[7, "Vektor SS-77 Compact",
			[
				["LMG_S77_Compact_lxWS"],
				["100Rnd_762x51_S77_Green_Tracer_lxWS"],
				[["ACE_acc_pointer_green"], ["acc_flashlight"], [""], [""], ["optic_MRCO"]]
			]
		],
		[8, "Mk 48 Mod 1",
			[
				["hlc_lmg_mk48mod1"],
				["hlc_200Rnd_762x51_M_M60E4"],
				[["ACE_acc_pointer_green"], [""], ["hlc_muzzle_A1_FlashHider"], [""], ["optic_Holosight_blk_F"]]
			]
		],
		[9, "M60E4",
			[
				["hlc_lmg_M60E4"],
				["hlc_200Rnd_762x51_M_M60E4"],
				[["hlc_acc_AIM1D_Generic"], [""], [""], [""], ["JCA_optic_MROS_black"]]
			]
		],
		[10, "H&K G36V",
			[
				["hlc_rifle_G36V"],
				["hlc_100rnd_556x45_M_G36"],
				[["JCA_acc_LaserModule_black_Pointer"], [""], ["hlc_muzzle_E1_FlashHider"], [""], ["JCA_optic_MROS_black"]]
			]
		],
		[11, "FN Minimi [NAF]",
			[
				["LMG_NAF_FN_Minimi"],
				["200Rnd_556x45_Box_F"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], ["NAF_bipod_FN_Minimi_blk"], ["NAF_optic_CompM4_blk"]]
			]
		],
		[12, "Diemaco C7 LSW / LOAW (Black) [NAF]",
			[
				["arifle_NAF_C7LSW_blk"],
				["NAF_100Rnd_556x45_CMag"],
				[["NAF_acc_LMD_blk"], ["NAF_acc_LMD_fl_blk"], ["muzzle_snds_M"], [""], ["NAF_optic_CompM4_blk"]]
			]
		],
		[13, "MX LSW (Winter)",
			[
				["arifle_NAF_MX_AR_WTR"],
				["100Rnd_65x39_caseless_black_mag"],
				[["acc_pointer_IR"], ["acc_flashlight"], ["muzzle_snds_65_TI_blk_F"], ["bipod_01_F_blk"], ["optic_Holosight_blk_F"]]
			]
		]
	]
]

//=====================================================================================
