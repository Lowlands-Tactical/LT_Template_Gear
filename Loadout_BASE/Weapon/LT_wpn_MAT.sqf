/*

	File: LT_wpn_MAT.sqf
	Author: Brainless_Ben

	Description:
	Medium anti-tank launcher, [[launchers], [magazines], [attachments]], options of the BASE period. Selected with the weapon parameter "[Weapon] MAT".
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
		[1, "Titan MPRL Compact (Tropic)",
			[
				["launch_B_Titan_short_tna_F"],
				["Titan_AT"],
				[]
			]
		],
		[2, "Spike LR",
			[
				["ace_spike_launcher"],
				["ace_spike_lr"],
				[]
			]
		],
		[3, "Spike LR (Olive)",
			[
				["ace_spike_launcher_olive"],
				["ace_spike_lr"],
				[]
			]
		],
		[4, "FGM-148 Javelin [CUP]",
			[
				["CUP_launch_Javelin"],
				["CUP_Javelin_M"],
				[]
			]
		]
	]
]

//=====================================================================================
