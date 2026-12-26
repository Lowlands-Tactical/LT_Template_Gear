/*

	File: LT_wpn_MTR.sqf
	Author: Brainless_Ben

	Description:
	Mortar of the mortar team, options of the BASE period. Selected with the weapon parameter "[Weapon] Mortar type".
	The mortar is not placed on the map: the mortar team carries it as backpack, spare bags are in the Crate Mortar. The team has the Main weapon.
	There are no loose rounds: ACE CSW is off, so they cannot be loaded by hand. The mortar is refilled with the rearm option of the crate.
	The file returns [default option per side, options]:
	  default option per side = [WEST, EAST, GUER], the option number that "Side default" gives
	  option  = [number, "name", [[bags WEST, bags EAST, bags GUER], [items]]]
	  bags    = the backpacks that are needed to build the mortar, in the order [gunner, assistant], normally [tube, bipod]. The crate holds 2 of each
	  items   = range tables and other items, the crate holds 2 of each
	The number is the value in the mission parameters, the name is its text. Start tools\update_weapon_params.bat after a change.
	Without an option the crate only holds range tables.

	Empty option for when one is added
		[00, "Name",
			[
				[["", ""], ["", ""], ["", ""]],
				[""]
			]
		]

*/

//=====================================================================================

[
	[1, 1, 1],	// Default option per side: [WEST, EAST, GUER]. The numbers are the option numbers below, 0 is no default
	[
		[1, "Mk6 Mortar",
			[
				[["B_Mortar_01_weapon_F", "B_Mortar_01_support_F"], ["O_Mortar_01_weapon_F", "O_Mortar_01_support_F"], ["I_Mortar_01_weapon_F", "I_Mortar_01_support_F"]],
				["ACE_RangeTable_82mm"]
			]
		]
	]
]

//=====================================================================================
