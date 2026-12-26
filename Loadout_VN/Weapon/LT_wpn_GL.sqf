/*

	File: LT_wpn_GL.sqf
	Author: Brainless_Ben

	Description:
	Grenadier. A rifle that does not take the grenade shells itself gets a handheld grenade launcher. extra = [[grenade shells], [grenade shells with NVG on]], options of the VN period. Selected with the weapon parameter "[Weapon] GL".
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
				[[""], [""], [""], [""], [""]],
				[[""], [""]]
			]
		]

*/

//=====================================================================================

[
	[3, 4, 5],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "M16A1 (M203)",
			[
				["vn_m16_m203"],
				["vn_m16_20_mag", "vn_m16_20_t_mag"],
				[[""], [""], ["vn_s_m16"], ["vn_bipod_m16"], ["vn_o_4x_m16"]],
				[["vn_40mm_m381_he_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag", "vn_40mm_m682_smoke_r_mag"], ["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m661_flare_g_mag", "vn_40mm_m662_flare_r_mag"]]
			]
		],
		[2, "M16A1 (M203 Camo)",
			[
				["vn_m16_m203_camo"],
				["vn_m16_20_mag", "vn_m16_20_t_mag"],
				[[""], [""], ["vn_s_m16"], ["vn_bipod_m16"], ["vn_o_4x_m16"]],
				[["vn_40mm_m381_he_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag", "vn_40mm_m682_smoke_r_mag"], ["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m661_flare_g_mag", "vn_40mm_m662_flare_r_mag"]]
			]
		],
		[3, "Handheld GL",
			[
				["vn_m63a"],
				["vn_m63a_30_mag", "vn_m63a_30_t_mag"],
				[[""], [""], [""], [""], [""]],
				[["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag"], ["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag"]]
			]
		],
		[4, "XM177E2 (M203)",
			[
				["vn_xm177_m203"],
				["vn_m16_30_mag", "vn_m16_30_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], [""]],
				[["vn_40mm_m381_he_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag", "vn_40mm_m682_smoke_r_mag"], ["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m661_flare_g_mag", "vn_40mm_m662_flare_r_mag"]]
			]
		],
		[5, "XM177E2 (M203/ Camo)",
			[
				["vn_xm177_m203_camo"],
				["vn_m16_30_mag", "vn_m16_30_t_mag"],
				[[""], [""], [""], ["vn_bipod_m16"], [""]],
				[["vn_40mm_m381_he_mag", "vn_40mm_m680_smoke_w_mag", "vn_40mm_m715_smoke_g_mag", "vn_40mm_m682_smoke_r_mag"], ["vn_40mm_m381_he_mag", "vn_40mm_m583_flare_w_mag", "vn_40mm_m661_flare_g_mag", "vn_40mm_m662_flare_r_mag"]]
			]
		]
	]
]

//=====================================================================================
