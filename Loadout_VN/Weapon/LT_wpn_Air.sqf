/*

	File: LT_wpn_Air.sqf
	Author: Brainless_Ben

	Description:
	Air crew weapon, options of the VN period. Selected with the weapon parameter "[Weapon] Air".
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
	[2, 3, 4],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "M3A1 Grease Gun",
			[
				["vn_m3a1"],
				["vn_m3a1_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "GAU-5A/A",
			[
				["vn_gau5a"],
				["vn_m16_20_t_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[3, "M/45 Submachinegun",
			[
				["vn_m45"],
				["vn_m45_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "M/45 Submachinegun (Camo)",
			[
				["vn_m45_camo"],
				["vn_m45_mag"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
