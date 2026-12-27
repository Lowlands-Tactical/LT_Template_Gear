/*

	File: LT_wpn_AR.sqf
	Author: Brainless_Ben

	Description:
	Autorifleman, options of the VN period. Selected with the weapon parameter "[Weapon] AR".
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
		[1, "M60",
			[
				["vn_m60"],
				["vn_m60_100_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "M63A LMG",
			[
				["vn_m63a_lmg"],
				["vn_m63a_100_t_mag"],
				[[""], [""], [""], ["vn_bipod_m63a"], [""]]
			]
		],
		[3, "M60 Shorty",
			[
				["vn_m60_shorty"],
				["vn_m60_100_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[4, "M60 Shorty (Camo)",
			[
				["vn_m60_shorty_camo"],
				["vn_m60_100_mag"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
