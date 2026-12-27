/*

	File: LT_wpn_AT.sqf
	Author: Brainless_Ben

	Description:
	Light anti-tank launcher, [[launchers], [magazines], [attachments]], options of the VN period. Selected with the weapon parameter "[Weapon] AT".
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
				[]
			]
		]

*/

//=====================================================================================

[
	[2, 2, 2],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "M20A1B1",
			[
				["vn_m20a1b1_01"],
				["vn_m20a1b1_wp_mag", "vn_m20a1b1_heat_mag"],
				[]
			]
		],
		[2, "M72 LAW",
			[
				["vn_m72"],
				["vn_m72_mag"],
				[]
			]
		]
	]
]

//=====================================================================================
