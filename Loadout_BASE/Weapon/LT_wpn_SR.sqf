/*

	File: LT_wpn_SR.sqf
	Author: Brainless_Ben

	Description:
	Sniper, options of the BASE period. Selected with the weapon parameter "[Weapon] SR".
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
	[3, 1, 2],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "M200 Intervention",
			[
				["srifle_LRR_F"],
				["7Rnd_408_Mag"],
				[[""], [""], [""], [""], ["optic_LRPS"]]
			]
		],
		[2, "GM6 Lynx",
			[
				["srifle_GM6_F"],
				["5Rnd_127x108_Mag"],
				[[""], [""], [""], ["bipod_01_F_blk"], ["optic_LRPS"]]
			]
		],
		[3, "AX338 (Black) [NAF]",
			[
				["srifle_NAF_AX338_blk"],
				["NAF_10Rnd_338LM_AX"],
				[[""], [""], ["muzzle_snds_338_black"], ["bipod_01_F_blk"], ["optic_LRPS"]]
			]
		],
		[4, "AX308 (Black) [NAF]",
			[
				["srifle_NAF_AX308_blk"],
				["NAF_10Rnd_762x51_AX"],
				[[""], [""], ["muzzle_snds_B"], ["bipod_01_F_blk"], ["optic_LRPS"]]
			]
		]
	]
]

//=====================================================================================
