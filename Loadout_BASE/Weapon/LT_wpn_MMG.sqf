/*

	File: LT_wpn_MMG.sqf
	Author: Brainless_Ben

	Description:
	Medium machine gun, of the attachments only the bipod (always) and the scope are used, options of the BASE period. Selected with the weapon parameter "[Weapon] MMG".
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
		[1, "MAG 60.20 (RIS/Plastic)",
			[
				["CUP_lmg_FNMAG_RIS_modern"],
				["CUP_100Rnd_TE4_LRT4_Green_Tracer_762x51_Belt_M"],
				[[""], [""], [""], [""], ["JCA_optic_IHO_black_magnifier"]]
			]
		],
		[2, "Vektor SS-77",
			[
				["LMG_S77_lxWS"],
				["100Rnd_762x51_S77_Red_lxWS"],
				[[""], [""], [""], [""], ["JCA_optic_IHO_black_magnifier"]]
			]
		],
		[3, "M60",
			[
				["hlc_lmg_m60"],
				["hlc_200Rnd_762x51_M_M60E4"],
				[[""], [""], [""], [""], ["JCA_optic_IHO_black_magnifier"]]
			]
		],
		[4, "FN MAG [NAF]",
			[
				["LMG_NAF_FN_MAG"],
				["NAF_100Rnd_762x51_Belt"],
				[[""], [""], [""], ["NAF_bipod_FN_MAG_blk"], ["NAF_optic_CompM4_blk"]]
			]
		],
		[5, "Milkor M32A1 (Tan) [NAF]",
			[
				["GL_NAF_M32_tan"],
				["NAF_6Rnd_40mm_HE"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
