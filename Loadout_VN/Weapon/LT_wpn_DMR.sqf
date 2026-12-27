/*

	File: LT_wpn_DMR.sqf
	Author: Brainless_Ben

	Description:
	Designated marksman and spotter, options of the VN period. Selected with the weapon parameter "[Weapon] DMR".
	The file returns [default option per side, options]:
	  default option per side = [WEST, EAST, GUER], the option number that "Side default" gives
	  option = [number, "name", [[weapons], [magazines], [[IR laser], [flashlight], [muzzle], [bipod], [scope]], extra]]
	  weapons     = one is picked at random
	  magazines   = [magazine, tracer magazine] for Main, GL and Crew, [magazine] for the other rifles, all magazines for AT, AA and MAT
	  attachments = one item per slot is picked at random, [""] is nothing. Launchers: only the scope slot is used (some launchers take an optic), leave the other slots empty. [] means no attachments
	The number is the value in the mission parameters, the name is its text. Keep the numbers in the paramsVN.hpp up to date.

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
	[3, 4, 5],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "XM21 Sniper Rifle [US M16A1 Black]",
			[
				["vn_m21"],
				["vn_m14_mag"],
				[[""], [""], ["vn_s_m14"], [""], ["vn_o_9x_m14"]]
			]
		],
		[2, "XM21 Sniper Rifle [US M16A1 Camo]",
			[
				["vn_m21"],
				["vn_m14_mag"],
				[[""], [""], ["vn_s_m14"], ["vn_b_camo_m14"], ["vn_o_9x_m14"]]
			]
		],
		[3, "M14 (Camo)",
			[
				["vn_m14_camo"],
				["vn_m14_t_mag"],
				[["vn_b_m14"], ["vn_b_m14"], [""], ["vn_b_camo_m14"], ["vn_o_9x_m14"]]
			]
		],
		[4, "M16A1",
			[
				["vn_m16"],
				["vn_m16_20_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], ["vn_o_9x_m16"]]
			]
		],
		[5, "M16A1 (Camo)",
			[
				["vn_m16_camo"],
				["vn_m16_20_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], ["vn_o_9x_m16"]]
			]
		]
	]
]

//=====================================================================================
