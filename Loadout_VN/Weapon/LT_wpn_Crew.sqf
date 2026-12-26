/*

	File: LT_wpn_Crew.sqf
	Author: Brainless_Ben

	Description:
	Vehicle crew weapon, options of the VN period. Selected with the weapon parameter "[Weapon] Crew".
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
				["vn_m3a1_mag", "vn_m3a1_t_mag"],
				[[""], [""], ["vn_s_m3a1"], [""], [""]]
			]
		],
		[2, "M/45 Submachinegun (Folded)",
			[
				["vn_m45_fold"],
				["vn_m45_mag", "vn_m45_t_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[3, "M/45 Submachinegun",
			[
				["vn_m45"],
				["vn_m45_mag", "vn_m45_t_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "M/45 Submachinegun (Camo)",
			[
				["vn_m45_camo"],
				["vn_m45_mag", "vn_m45_t_mag"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
