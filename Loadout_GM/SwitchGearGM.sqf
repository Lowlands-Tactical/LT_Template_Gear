/*

File: SwitchGearGM.sqf
Author: Brainless_Ben

Description:
To be included into prepPlayerLoadout function for the end switch case

The cases are written by tools\update_weapon_params.bat, from the Number and Name lines at the top of every file in Loadout_GM\Camo.
Do not change them by hand. Case 0 is the customGear.sqf of the mission.
*/

switch (_sideGear) do 
{
	case 0:
	{
		if (fileExists "Scripts\customGear.sqf") then 
		{
			call compileScript ["Scripts\customGear.sqf"]
		} else 
		{
			#include "\lt_template_gear\Reference\LT_camo_CUSTOM.sqf"
		};
	};
	case 1:
	{
		#include "\lt_template_gear\Loadout_GM\Camo\LT_camo_NLD_80_WDL.sqf"
	};
	case 2:
	{
		#include "\lt_template_gear\Loadout_GM\Camo\LT_camo_NLD_90_WDL.sqf"
	};
	case 3:
	{
		#include "\lt_template_gear\Loadout_GM\Camo\LT_camo_DE_80_Summer.sqf"
	};
	case 4:
	{
		#include "\lt_template_gear\Loadout_GM\Camo\LT_camo_DE_90.sqf"
	};
	case 5:
	{
		#include "\lt_template_gear\Loadout_GM\Camo\LT_camo_DE_90_FLAK.sqf"
	};
};
