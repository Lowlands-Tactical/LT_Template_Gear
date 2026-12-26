/*

	File: LT_wpn_Main.sqf
	Author: Brainless_Ben

	Description:
	Rifleman primary weapon, options of the VN period. Selected with the weapon parameter "[Weapon] Main".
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
		[1, "M16A1",
			[
				["vn_m16"],
				["vn_m16_20_mag", "vn_m16_20_t_mag"],
				[[""], [""], ["vn_s_m16"], ["vn_bipod_m16"], ["vn_o_4x_m16"]]
			]
		],
		[2, "M16A1 (Camo)",
			[
				["vn_m16_camo"],
				["vn_m16_20_mag", "vn_m16_20_t_mag"],
				[[""], [""], ["vn_s_m16"], ["vn_bipod_m16"], ["vn_o_4x_m16"]]
			]
		],
		[3, "M63A",
			[
				["vn_m63a"],
				["vn_m63a_30_mag", "vn_m63a_30_t_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "XM177E2 (Stock)",
			[
				["vn_xm177_stock"],
				["vn_m16_30_mag", "vn_m16_30_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], [""]]
			]
		],
		[5, "XM177E2 (Stock/ Camo)",
			[
				["vn_xm177_stock_camo"],
				["vn_m16_30_mag", "vn_m16_30_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], [""]]
			]
		]
	]
]

//=====================================================================================
