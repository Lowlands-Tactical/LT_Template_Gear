/*

	File: fn_isDisposable.sqf
	Author: Brainless_Ben

	Description:
	Checks if a launcher can only be fired once. These get loaded spare launchers instead of loose rockets, for players and in crates.
	A disposable launcher (CBA) has no reload time in its config. Launchers that do not show it in their config are in the
	singleUse list of Items\LT_items.sqf.

	Parameters:
	_this select 0 = Class name of the launcher (String)

	Example:
	_disposable = ["vn_m72"] call LT_fnc_isDisposable;

	Returns:
	true when the launcher can only be fired once (Bool)

*/

private ["_inList", "_noReload"];

params [["_weapon", "", [""]]];

_inList = (_weapon IN (LT_items get "singleUse"));
_noReload = !((getNumber (configFile >> "CfgWeapons" >> _weapon >> "magazineReloadTime")) > 1);

(_inList || _noReload)
