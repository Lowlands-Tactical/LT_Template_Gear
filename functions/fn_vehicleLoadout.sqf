/*

File: fn_vehicleLoadout.sqf
Author: Brainless_Ben

Description:
Function to set vehicle loadout.

Parameters:
_this select 0 = vehicle
_this select 1 = side vehicle or variable LT_veh_side
_this select 2 = loadout type

Example:
[this, west, "Crate Medium"] call LT_fnc_vehicleLoadout

*/

_return = false;
if (!isServer) exitWith {_return};

// Set Variables
_vehicle = param [0, objNull, [objNull]];
_vehSide = param [1, _vehicle getVariable ["LT_veh_side","WEST"],[_vehicle getVariable ["LT_veh_side","WEST"]]];
_loadout = param [2, _vehicle getVariable["LT_veh_role","Custom"],[_vehicle getVariable["LT_veh_role","Custom"]]];
_setRespawn = _vehicle getVariable ["LT_veh_setRepawn", 0];

// Eject vaulty variables
if (_vehSide == "CIV") exitWith
{
	["vehicleLoadout",format ["Side is civilian for Vehicle: %1", typeOf _vehicle],3] call LT_fnc_log;
	_return
};
if !(_loadout isEqualType "") exitWith 
{
	["vehicleLoadout",format ["Loadout is not STRING: %1 for Vehicle: %2", _loadout,typeOf _vehicle],3] call LT_fnc_log;
	_return
};
["vehicleLoadout",format ["Vehicle %1 has side %2 and Loadout: %3",typeOf _vehicle, _vehSide, _loadout],2] call LT_fnc_log;

_check = true;
switch (_loadout) do
{
	case "None";
	case "Empty":
	{
		clearWeaponCargoGlobal _vehicle;
		clearMagazineCargoGlobal _vehicle;
		clearItemCargoGlobal _vehicle;
		clearBackpackCargoGlobal _vehicle;
		_check = false;
	};
	case "Custom":
	{
		_check = false;
	};
	default
	{
		clearWeaponCargoGlobal _vehicle;
		clearMagazineCargoGlobal _vehicle;
		clearItemCargoGlobal _vehicle;
		clearBackpackCargoGlobal _vehicle;
	};
};

// Add loadout to crate in order, Items/Gear/Weapons
if (_check) then
{
	_missionPeriod = MissionSettings get "Period";

	// First crate of the mission: build the crate tables. isNil runs it in one go, so crates that load at the same time wait for it
	if (isNil "weaponCrates") then {isNil {[] call LT_fnc_crateTables}};
	
	_loadItemCrate = itemsCrates get _loadout;
	if !(isNil "_loadItemCrate") then
	{
		_loadItem = _loadItemCrate get _missionPeriod;
		_loadItemAmt = _loadItemCrate get "Amount";
		{
			_vehicle addItemCargoGlobal [_x, _loadItemAmt select _forEachIndex];
		}forEach _loadItem;
	};

	_loadGearSide = gearCrates get _vehSide;
	_loadGearCrate = _loadGearSide get _loadout;
	if !(isNil "_loadGearCrate") then
	{
		_loadGear = _loadGearCrate get _missionPeriod;
		_loadGearAmt = _loadGearCrate get "Amount";
		_loadGearPack = _loadGearCrate get "Backpack";
		if !(_loadGear isEqualTypeArray []) then
		{
			{
				_vehicle addItemCargoGlobal [_x, _loadGearAmt select _forEachIndex];
			}forEach _loadGear;
		};
		if (_loadGearPack #0) then
		{
			{
				if ((typeName _x) == (typeName [])) then
				{
					_backpack = _x #0;
					_amtBP = _x #1;
					_typeBP = _x #2;
					_vehicle addBackpackCargoGlobal [_backpack,_amtBP];
					{
						_type = _x getVariable "LoadType";
						if ((typeOf _x == _backpack) && (isNil "_type")) then
						{
							_x setVariable ["LoadType", _typeBP];
							if (_typeBP != "none") then
							{
								_pack = _x;
								// Some backpacks have their own standard content (SOG), empty them before they are filled
								clearWeaponCargoGlobal _pack;
								clearMagazineCargoGlobal _pack;
								clearItemCargoGlobal _pack;
								_items = (ItemsGear get _typeBP) get _missionPeriod;
								_itemsAmt = (ItemsGear get _typeBP) get "Amount";
								{
									_pack addItemCargoGlobal [_x, _itemsAmt select _forEachIndex];
								}forEach _items;

								_addToBP = _loadGearCrate get "addToBP";
								if (_addToBP #0) then
								{
									_ammoAdd = _addToBP #1;
									_amtAdd = _addToBP #2;
									{
										_pack addItemCargoGlobal [_x, _amtAdd select _forEachIndex];
									}forEach _ammoAdd;
								};
								[_pack, ((ceil(loadabs _pack)) + 100)] remoteExec ["LT_fnc_resetMaxLoad", 2];
							};
						};
					}forEach (everyBackpack _vehicle);
				};
			}forEach _loadGearPack;
		};
	};

	_loadWeaponSide = weaponCrates get _vehSide;
	_loadWeaponCrate = _loadWeaponSide get _loadout;
	if !(isNil "_loadWeaponCrate") then
	{
		{
			_loadWeaponHash = (_loadWeaponCrate get _x) #0;		//HASH
			_loadWeapon = (_loadWeaponHash get "Weapon");		//STRING
			_loadAmmo = (_loadWeaponHash get "Ammo");			//ARRAY
			_loadWeaponAtt = (_loadWeaponHash get "WithAtt");	//ARRAY
			_loadWeaponLaunch = (_loadWeaponCrate get _x) #1;	//BOOL
			_loadWeaponAmt = (_loadWeaponCrate get _x) #2;		//SCALAR
			_loadAmmoOnly = (_loadWeaponCrate get _x) #3;		//BOOL
			_loadAmmoAmt = +((_loadWeaponCrate get _x) #4);	//ARRAY copy, the resize below may not change the crate table
			_loadGLAmmo = (_loadWeaponHash get "GLAmmo") #0;	//ARRAY
			_loadGLAmmoAmt = +((_loadWeaponCrate get _x) #4);	//ARRAY copy, separate from the magazines
			_loadGLWpn = (_loadWeaponHash get "GLWeapon");		//ARRAY

			//Resize ammo amount arrays
			if (((count _loadAmmoAmt) != (count _loadAmmo))) then
			{
				_loadAmmoAmt resize [(count _loadAmmo),(_loadAmmoAmt #0)];
			};
			
			// A disposable launcher has no ammo of its own, so an ammo crate gets loaded launchers instead
			_disposableAmmo = false;
			if (_loadWeaponLaunch) then
			{
				_disposableAmmo = [_loadWeaponAtt #0] call LT_fnc_isDisposable;
			};

			if (_loadAmmoOnly) then
			{
				if !(isNil "_loadGLAmmo") then
				{
					if ((count _loadGLAmmoAmt) != (count _loadGLAmmo)) then
					{
						_loadGLAmmoAmt resize [(count _loadGLAmmo),(_loadGLAmmoAmt #0)];
					};
					{
						_vehicle addItemCargoGlobal [_x, _loadGLAmmoAmt select _forEachIndex];
					}forEach _loadGLAmmo;
				};
				
				if (_disposableAmmo) then
				{
					_vehicle addWeaponWithAttachmentsCargoGlobal [_loadWeaponAtt, _loadAmmoAmt #0];
				}else
				{
					{
						_vehicle addItemCargoGlobal [_x, _loadAmmoAmt select _forEachIndex];
					}forEach _loadAmmo;
				};
			}else
			{
				if !(isNil "_loadGLWpn") then
				{
					if (_loadGLWpn #0) then
					{
						// Handheld grenade launcher, a classname without attachments
						_vehicle addWeaponCargoGlobal [_loadGLWpn #1,2];
					};
				};
				
				if (_loadWeaponLaunch) then
				{
					_loadWeapon = selectRandom _loadWeapon;
					_disposable = [_loadWeapon] call LT_fnc_isDisposable;
					if (_disposable) then
					{
						_vehicle addWeaponWithAttachmentsCargoGlobal [_loadWeaponAtt,_loadWeaponAmt];
					}else
					{
						_vehicle addWeaponWithAttachmentsCargoGlobal [_loadWeaponAtt,_loadWeaponAmt];
						{
							_vehicle addItemCargoGlobal [_x, _loadAmmoAmt select _forEachIndex];
						}forEach _loadAmmo;
					};
				}else
				{
					_vehicle addWeaponWithAttachmentsCargoGlobal [_loadWeaponAtt,_loadWeaponAmt];
					{
						_vehicle addItemCargoGlobal [_x, _loadAmmoAmt select _forEachIndex];
					}forEach _loadAmmo;
				};
			};
		}forEach _loadWeaponCrate;
	};
	sleep 0.2;

	[_vehicle, ((ceil(loadabs _vehicle)) + 2000)] remoteExec ["LT_fnc_resetMaxLoad", 2];

	_return = true;
}else{_return = false};

sleep 0.2;

if (_setRespawn == 0) then 
{
	if (_vehicle isKindOf "LandVehicle" OR _vehicle isKindOf "Air" OR _vehicle isKindOf "Ship") then 
	{
		_vehRespawn = _vehicle getVariable ["LT_veh_respawn", 0];
		["vehicleLoadout",["Vehicle: %1 has Respawn: %2", _vehicle, _vehRespawn],2] call LT_fnc_log;
		if (_vehRespawn != 0) then 
		{
			_vehicle setVariable ["LT_veh_setRepawn", 1];
			_delay = _vehicle getVariable ["LT_veh_respawn_delay",15];
			if (_delay < 15) then {_delay = 15;};
			[_vehicle, _delay] call FRED_fnc_vehicleRespawn;
		};
	};
};

_return