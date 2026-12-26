/*

	File: LT_wpn_AA.sqf
	Author: Brainless_Ben

	Description:
	Anti-air launcher, [[launchers], [magazines], [attachments]], options of the BASE period. Selected with the weapon parameter "[Weapon] AA".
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
				[]
			]
		]

*/

//=====================================================================================

[
	[4, 2, 3],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "Titan MPRL (Olive)",
			[
				["launch_B_Titan_olive_F"],
				["Titan_AA"],
				[]
			]
		],
		[2, "Titan MPRL (Hex)",
			[
				["launch_O_Titan_F"],
				["Titan_AA"],
				[]
			]
		],
		[3, "Titan MPRL (Geometric)",
			[
				["launch_I_Titan_eaf_F"],
				["Titan_AA"],
				[]
			]
		],
		[4, "FIM-92 Stinger [CUP]",
			[
				["CUP_launch_FIM92Stinger"],
				["CBA_FakeLauncherMagazine"],
				[]
			]
		]
	]
]

//=====================================================================================
