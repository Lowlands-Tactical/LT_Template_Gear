/*

	File: LT_wpn_Handgun.sqf
	Author: Brainless_Ben

	Description:
	Handgun, options of the VN period. Selected with the weapon parameter "[Weapon] Handgun".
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
	[2, 3, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, ".38 Revolver",
			[
				["vn_p38s"],
				["vn_m10_mag"],
				[[""], [""], [""], [""], [""]]
			]
		],
		[2, "Mk22 Mod 0",
			[
				["vn_mk22"],
				["vn_mk22_mag"],
				[[""], [""], ["vn_s_mk22"], [""], [""]]
			]
		],
		[3, "M1911",
			[
				["vn_m1911"],
				["vn_m1911_mag"],
				[[""], [""], [""], [""], [""]]
			]
		]
	]
]

//=====================================================================================
