# LT_Template_Gear

Gear mod of **Lowlands Tactical**. Gives players and vehicles a loadout, based on their role, the period of the mission and the mission parameters.

Works together with **[LT_Template_Base](https://github.com/Lowlands-Tactical/LT_Template_Base)**, which is required.

- PBO prefix: `lt_template_gear`

## Periods

The period is set in Eden under *Scenario > Tijdperk settings* (`LT_Loadout_ID`). Every period has its own folder.

| Folder | Period | Extra mods |
| --- | --- | --- |
| `Loadout_BASE` | Modern | the weapon and gear mods of the modset (NAF, CUP, NIArms, JCA and others) |
| `Loadout_GM` | Cold War | Global Mobilization |
| `Loadout_VN` | Vietnam | S.O.G. Prairie Fire |

Only the gear of the chosen period is used. A class of a mod that is not loaded is replaced and logged.

## How it works

1. `XEH_preInit.sqf` builds the item lists and role groups, `XEH_postInit.sqf` builds the gear and weapon tables per side (`westGear`, `westWeapons` and so on).
2. Every machine builds its own tables from the config and the mission parameters. Nothing is sent over the network.
3. Every player with a role (`LT_unit_role`, set in Eden) gets his loadout once at the start, through `LT_fnc_initPostUnit` and `LT_fnc_unitLoadout`. After a respawn ACE gives the player the gear he had when he died.
4. Vehicles and crates with a `LT_veh_role` are filled on the server by `LT_fnc_vehicleLoadout`. The crate tables are built there by `LT_fnc_crateTables` when the first crate is filled.

Units with the role `custom` and civilians get no loadout.

### Roles

`com`, `sql`, `jtac`, `ftl`, `gren`, `comms`, `rifl`, `riflat`, `riflaa`, `dmr`, `ar`, `aar`, `medic`, `eng`, `mmg`, `mat`, `vhco`, `vhgu`, `vhdr`, `pilot`, `crew`, `jet`, `lvdw`, `snp` (sniper), `spt` (spotter), `mtrgnr` (mortar gunner), `mtrass` (mortar assistant).

Everything a role gets is one row in `Items/LT_roles.sqf`: weapon class, extra weapon, backpack, binoculars, clothing, where its items go and its traits (engineer, medic and so on). The top of the file explains the columns.

To add a role: add a row there, add it to the end of the `ROLES` list in `XEH_PreInit.sqf` of `LT_Template_Base`, and to the role attribute in its `cfg3DEN.hpp`. A role that is in only one of the first two lists is reported in the RPT.

The role also sets `ACE_IsEngineer`, so a value that is stored on a slot in an old mission is ignored.

## Mission parameters

The parameters are in `params*.hpp` per period and are included in the `description.ext` of the mission. The defaults can be changed with a `#define` before the include.

| Parameter | Meaning | Define |
| --- | --- | --- |
| `lt_gear_camo_blue/red/green` | Camouflage per side | `BLUE_GEAR`, `RED_GEAR`, `GREEN_GEAR` |
| `lt_wpn_<class>` | Weapon per class, the same for all sides. 0 = the default of the side | `WPN_<CLASS>` |
| `lt_gear_SR` | Short range radio | `SHORT_RADIO` |
| `lt_gear_radiopack` | Long range radio: nobody, by role or everybody | `LONG_RADIO` |
| `lt_gear_nvg` | Night vision | `GEAR_NVG` |
| `lt_gear_weapon_att` | Attachments on primary weapons and handguns | `WEAPON_ATT` |
| `lt_gear_weapon_scope` | Scope on primary weapons | `WEAPON_SCOPE` |

## Weapons

Weapon classes: `Main`, `Crew`, `GL`, `Air`, `DMR`, `SR`, `AR`, `MTR` (the mortar), `AT`, `AA`, `MMG`, `MAT`, `Handgun`.

Every class has one file per period with all its options: `Loadout_<period>/Weapon/LT_wpn_<Class>.sqf`.

```sqf
[
	[1, 2, 3],	// default option of WEST, EAST and GUER
	[
		[1, "Name in the parameter",
			[
				["weapon"],
				["magazine", "tracer magazine"],
				[["IR laser"], ["flashlight"], ["muzzle"], ["bipod"], ["scope"]]
			]
		]
	]
]
```

- More than one weapon or attachment in a list: one is picked at random.
- `Main`, `Crew` and `GL` have a magazine and a tracer magazine, the other rifles only a magazine. `AT`, `AA` and `MAT` list all their magazines.
- `GL` has a fourth line: `[[shells], [shells with NVG on]]`. A rifle that does not take the shells itself gets a handheld launcher.
- `MTR` is the mortar itself and has its own format: the bags per side and the range tables. The gunner carries the first bag (tube) as backpack, the assistant the second (bipod). Spare bags and range tables are in the *Crate Mortar*, the mortar is refilled with the rearm option of the crate. The mortar team has the `Main` weapon.
- Launchers have `[]` for the attachments, or `[[], [], [], [], ["scope"]]`.

Which role uses which weapon class is in `Items/LT_roles.sqf`.

### Order and fallback

`LT_fnc_weaponSets` resolves every class in this order. The first one with a valid weapon is used:

1. `Scripts\customWeapon.sqf` of the mission
2. the option of the mission parameter
3. the default option of the side
4. another class: `GL`, `Crew`, `DMR` and `AR` use `Main`, `Air` uses `Crew`, `SR` uses `DMR`. `MTR` has no replacement: without a mortar the team gets a normal backpack and the crate only holds range tables
5. `Reference/LT_wpn_CUSTOM.sqf`

A magazine that does not fit the weapon is replaced by the first one that does. Every replacement is a `WARNING` with `weaponSets` in the RPT and the chat. An attachment that does not fit is left out, that is only in the RPT (`attachment does not fit`).

### Adding a weapon

1. Copy the empty option from the top of the class file to the end of the list and give it the next number.
2. Fill in the classnames.
3. Start `tools/update_weapon_params.bat`. It writes the numbers and names of all weapon files to the lists in `params*.hpp`, shows the side defaults behind *Side default*, and reports double numbers and side defaults that do not exist.
4. Build the mod again.

## Camouflage

A camo set is a file `Loadout_<period>/Camo/LT_camo_<Name>.sqf` that sets the clothing variables (`_unif`, `_vest`, `_helm`, `_unifSniper` and so on). A slot that is empty or invalid falls back to a default and is logged with `XEH_Gear`.

The number and the name in the mission parameters are in the lines `Number:` and `Name:` at the top of the file. To add one:

1. Copy an existing camo file and give it the next number and a new name. Never change the number of an existing set, missions store it.
2. Fill in the classnames.
3. Start `tools/update_weapon_params.bat`. It writes the lists in `params*.hpp` and the cases in `SwitchGear*.sqf`.
4. Build the mod again.

A new clothing variable also needs an empty start value at the top of the loop in `XEH_postInit.sqf`. Without it the value is lost after the `case`.

## Own gear for one mission

- **Weapons:** `Scripts\customWeapon.sqf` is read when it exists. It returns a HashMap with only the classes to replace, for all sides or per side with the keys `"WEST"`, `"EAST"` and `"GUER"`. The mission templates have an example at the top of the file. Files in the old format (one variable per weapon) still work.
- **Clothing:** choose *Use customGear* (value 0) for the camouflage of the side, the mod then reads `Scripts\customGear.sqf`.

## Amounts and items

All item classes and the amounts a player carries are in `Items/LT_items.sqf`:

| List | Contents |
| --- | --- |
| `_playerAmmo` | magazines, launcher rounds and GL shells per player |
| `_maxWeight` | weight limit of the loadout in kg, spare rockets, launchers and belts are left out to stay below it. The point where a player is overloaded is `maxSoldierLoad` in `config.cpp` |
| `_extraLoad` | free space on top of the loadout: uniform, vest, backpack |
| `_itemsTrowAmt` | grenades and smoke, `#0` is every player, `#5` is extra for some roles |
| `_medicAmt` | medical items, `#4` is every player, `#5` is the medic backpack |
| `_itemsSniper` | sniper and spotter items per period |

The amounts in crates are in `functions/fn_crateTables.sqf`.

The weight multiplier for stamina is `_loadCoef` near the end of `functions/fn_unitLoadout.sqf`. ACE keeps its own copy in `ace_movement_loadCoef`, so both are set there.

## Load times

The RPT has a line with `(Timing)` for every step: the PreInit and PostInit of both mods, the tables per side, the crate tables and the loadout of the player.

## Folders

| Folder / file | Contents |
| --- | --- |
| `config.cpp` | CfgPatches, CfgFunctions, CfgRemoteExec and Extended Event Handlers |
| `XEH_preInit.sqf` | Role groups (`RoleSettings`) and items per role (`ItemsGear`) |
| `XEH_postInit.sqf` | Gear and weapon tables per side |
| `Items/` | Central item lists and amounts |
| `functions/` | `initPostUnit`, `unitLoadout`, `vehicleLoadout`, `crateTables`, `weaponSets`, `resetMaxLoad` |
| `Loadout_*/` | Per period: `Camo/`, `Weapon/`, `params*.hpp` and `SwitchGear*.sqf` |
| `tools/` | `update_weapon_params.bat`, rebuilds the weapon and camo lists of the mission parameters |
| `Reference/` | Fallback sets for custom gear and weapons |

## Requirements

CBA_A3, ACE3 and ACRE2 (through LT_Template_Base), plus the mods of the chosen period.

## Credits

Lowlands Tactical, mainly Brainless_Ben.
