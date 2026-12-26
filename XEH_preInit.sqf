/*

File: XEH_PreInit.sqf
Author: Brainless_Ben

Description:
Defines global variables and hashmaps used in the template.

*/

_timeStart = diag_tickTime;
lt_vehicleGearIsSet = 0;

// Central item lists, see Items\LT_items.sqf (every "_items #N" below keeps its old index)
LT_items = call compile preprocessFileLineNumbers "\lt_template_gear\Items\LT_items.sqf";
_items = LT_items get "miscList";
_itemsLink = LT_items get "link";
_itemsRadio = LT_items get "radio";
_itemsTrow = LT_items get "throw";
_itemsTrowAmt = LT_items get "throwAmt";
_itemsSniper = LT_items get "sniper";
_itemsSniperAmt = LT_items get "sniperAmt";
_itemsGL = LT_items get "gl";
_medic = LT_items get "medic";
_medicAmt = LT_items get "medicAmt";
_itemNames = LT_items get "misc";

// What every role gets, see Items\LT_roles.sqf
RoleSettings = createHashMapFromArray (call compile preprocessFileLineNumbers "\lt_template_gear\Items\LT_roles.sqf");
_roles = TabletSettings get "ROLES";
_roleErrors = (_roles - (keys RoleSettings)) + ((keys RoleSettings) - _roles);
if (_roleErrors isNotEqualTo []) then
{
	["XEH_Gear",format ["Roles that are not in both LT_roles.sqf and the ROLES list of the Base: %1",_roleErrors],3] call LT_fnc_log;
};

_sides = TabletSettings get "SIDES";
// Unit weapons and magazines - Build arrays like this: Type >> Period >> Side >>["magazine","weapon"]
UnitWeapons = createHashMapFromArray[
    ["riflaa",createHashMapFromArray[
        ["BASE",createHashMapFromArray[
            [_sides #0,["Titan_AA","launch_B_Titan_olive_F"]],
            [_sides #1,["Titan_AA","launch_O_Titan_F"]],
            [_sides #2,["Titan_AA","launch_I_Titan_eaf_F"]]
        ]],
        ["GM",createHashMapFromArray[
            [_sides #0,["gm_1Rnd_70mm_he_m585_fim43","gm_fim43_oli"]],
            [_sides #1,["gm_1Rnd_72mm_he_9m32m","gm_9k32m_oli"]],
            [_sides #2,["gm_1Rnd_70mm_he_m585_fim43","gm_fim43_oli"]]
        ]],
        ["VN",createHashMapFromArray[
            [_sides #0,["vn_sa7b_mag","vn_sa7b"]],
            [_sides #1,["vn_sa7b_mag","vn_sa7b"]],
            [_sides #2,["vn_sa7b_mag","vn_sa7b"]]
        ]]
    ]],
    ["mmg",createHashMapFromArray[
        ["BASE",createHashMapFromArray[
            [_sides #0,["CUP_100Rnd_TE4_LRT4_Green_Tracer_762x51_Belt_M","CUP_lmg_FNMAG_RIS_modern"]],
            [_sides #1,["100Rnd_762x51_S77_Red_lxWS","LMG_S77_lxWS"]],
            [_sides #2,["hlc_200Rnd_762x51_M_M60E4","hlc_lmg_m60"]],
            ["SCOPE","JCA_optic_IHO_black_magnifier"]
        ]],
        ["GM",createHashMapFromArray[
            [_sides #0,["gm_120Rnd_762x51mm_B_T_DM21A2_mg3_grn","gm_lmgm62_blk"]],
            [_sides #1,["gm_100Rnd_762x54mmR_B_T_7t2_pk_grn","gm_hmgpkm_prp"]],
            [_sides #2,["hlc_200Rnd_762x51_M_M60E4","hlc_lmg_m60"]],
            ["SCOPE","gm_c79a1_blk"]
        ]],
        ["VN",createHashMapFromArray[
            [_sides #0,["vn_m60_100_mag","vn_m60"]],
            [_sides #1,["vn_m60_100_mag","vn_m60"]],
            [_sides #2,["vn_m60_100_mag","vn_m60"]],
            ["SCOPE",""]
        ]]
    ]],
    ["mat",createHashMapFromArray[
        ["BASE",createHashMapFromArray[
            [_sides #0,[["Titan_AT"],"launch_B_Titan_short_tna_F"]],
            [_sides #1,[["ace_spike_lr"],"ace_spike_launcher"]],
            [_sides #2,[["ace_spike_lr"],"ace_spike_launcher_olive"]]
        ]],
        ["GM",createHashMapFromArray[
            [_sides #0,[["gm_1Rnd_84x245mm_heat_t_DM12_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM12a1_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM22_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM32_carlgustaf"],"gm_pzf84_oli"]],
            [_sides #1,[["gm_1Rnd_84x245mm_heat_t_DM12_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM12a1_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM22_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM32_carlgustaf"],"gm_pzf84_oli"]],
            [_sides #2,[["gm_1Rnd_84x245mm_heat_t_DM12_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM12a1_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM22_carlgustaf","gm_1Rnd_84x245mm_heat_t_DM32_carlgustaf"],"gm_pzf84_oli"]]
        ]],
        ["VN",createHashMapFromArray[
            [_sides #0,[["vn_m20a1b1_heat_mag","vn_m20a1b1_wp_mag"],"vn_m20a1b1_01"]],
            [_sides #1,[["vn_rpg7_mag"],"vn_rpg7"]],
            [_sides #2,[["vn_m20a1b1_heat_mag","vn_m20a1b1_wp_mag"],"vn_m20a1b1_01"]]
        ]]
    ]],
    ["GLHG",createHashMapFromArray[
        ["BASE","glaunch_GLX_lxWS"],
        ["GM","gm_pallad_d_brn"],
        ["VN","vn_m79_p"]
    ]],
    ["BINO",createHashMapFromArray[
        ["BASE","Rangefinder"],
        ["GM","gm_ferod16_oli"],
        ["VN","vn_m19_binocs_grey"]
    ]],
    ["LASER",createHashMapFromArray[
        ["BASE",["Laserdesignator_01_khk_F","Laserbatteries"]],
        ["GM",["gm_lp7_oli",""]],
        ["VN",["vn_mk21_binocs",""]]
    ]]
];

_loadRole = TabletSettings get "ROLES";
ItemsGear= createHashMapFromArray [
    ["UAV",createHashMapFromArray[
        [_sides #0,["B_UavTerminal","B_UAV_01_backpack_F"]],
        [_sides #1,["O_UavTerminal","O_UAV_01_backpack_F"]],
        [_sides #2,["I_UavTerminal","I_UAV_01_backpack_F"]]
    ]],
    ["AIR",createHashMapFromArray[
        ["BASE",["V_Rangemaster_belt","B_Parachute"]],
        ["GM",["V_Rangemaster_belt","gm_backpack_rs9_parachute"]],
        ["VN",["V_Rangemaster_belt","vn_b_pack_t10_01"]]
    ]],
    ["LVDW",[["NAF_Digbag_extra","NAF_BigDigBag_extra"],"\lt_template_base\Logos\lvdwcamo.paa"]],
    ["Link",createHashMapFromArray[
        ["BASE",    (_itemsLink #0)],
        ["GM",      (_itemsLink #1)],
        ["VN",      (_itemsLink #2)],
        ["Amount",  [1,1,1,0]]
    ]],
    ["Radio",createHashMapFromArray[
        ["BASE",    (_itemsRadio #0)],
        ["GM",      (_itemsRadio #1)],
        ["VN",      (_itemsRadio #2)],
        ["Amount",  [1,1,1]]
    ]],
    ["Uniform",createHashMapFromArray[
        ["BASE",    [_medic #0,_medic #1,_medic #2,_medic #3,_medic #4,_medic #5,_medic #13,_items #0,_items #1]],
        ["GM",      [_medic #0,_medic #1,_medic #2,_medic #3,_medic #4,_medic #5,_medic #13,_items #0,_items #1]],
        ["VN",      [_medic #0,_medic #1,_medic #2,_medic #3,_medic #4,_medic #5,_medic #13,_items #0,_items #1]],
        ["Amount",  (_medicAmt #4)]
    ]],
    ["Vest",createHashMapFromArray[
        ["BASE",    [(_itemsTrow #0) #0,(_itemsTrow #0) #1,(_itemsTrow #0) #2]],
        ["GM",      [(_itemsTrow #1) #0,(_itemsTrow #1) #1,(_itemsTrow #1) #2]],
        ["VN",      [(_itemsTrow #2) #0,(_itemsTrow #2) #1,(_itemsTrow #2) #2]],
        ["Amount",  (_itemsTrowAmt #0)]
    ]],
    ["VestExtra",createHashMapFromArray[
        ["BASE",    (_itemsTrow #0)],
        ["GM",      (_itemsTrow #1)],
        ["VN",      (_itemsTrow #2)],
        ["Amount",  (_itemsTrowAmt #5)]
    ]],
    ["GL",createHashMapFromArray[
        ["BASE",    (_itemsGL #0)],
        ["GM",      (_itemsGL #1)],
        ["VN",      (_itemsGL #2)],
        ["Amount",  ((LT_items get "playerAmmo") get "gl")]
    ]],
    ["NVG",createHashMapFromArray[
        ["BASE",    [_items #12,_items #14,_items #21,_items #22]],
        ["GM",      [_items #12,"",_items #21,_items #22]],
        ["VN",      [_items #12,"",_items #21,_items #22]],
        ["Amount",  [1,4,2,2]]
    ]],
    ["com",createHashMapFromArray[
        ["BASE",    [_items #2,_items #23,_items #24]],
        ["GM",      ["",_items #23,_items #24]],
        ["VN",      ["",_items #23,_items #24]],
        ["Amount",  [1,4,4]]
    ]],
    // The crew radio of the jtac comes from LT_roles.sqf and the radio preset of the group
    ["jtac",createHashMapFromArray[
        ["BASE",    [_items #13]],
        ["GM",      [_items #13]],
        ["VN",      [_items #13]],
        ["Amount",  [1]]
    ]],
    ["gren",createHashMapFromArray[
        ["BASE",    [_items #6]],
        ["GM",      [_items #6]],
        ["VN",      [_items #6]],
        ["Amount",  [1]]
    ]],
    ["riflat",createHashMapFromArray[
        ["BASE",    [_items #6]],
        ["GM",      [_items #6]],
        ["VN",      [_items #6]],
        ["Amount",  [1]]
    ]],
    ["dmr",createHashMapFromArray[
        ["BASE",    [_items #4,_items #5,_items #13]],
        ["GM",      [_items #4,_items #5,_items #13]],
        ["VN",      [_items #4,_items #5,_items #13]],
        ["Amount",  [1,1,1]]
    ]],
    ["snp",createHashMapFromArray[
        ["BASE",    (_itemsSniper #0)],
        ["GM",      (_itemsSniper #1)],
        ["VN",      (_itemsSniper #2)],
        ["Amount",  _itemsSniperAmt]
    ]],
    ["spt",createHashMapFromArray[
        ["BASE",    (_itemsSniper #0)],
        ["GM",      (_itemsSniper #1)],
        ["VN",      (_itemsSniper #2)],
        ["Amount",  _itemsSniperAmt]
    ]],
    ["mtrgnr",createHashMapFromArray[
        ["BASE",    [_itemNames get "rangeTable82"]],
        ["GM",      [_itemNames get "rangeTable82"]],
        ["VN",      [_itemNames get "rangeTable82"]],
        ["Amount",  [1]]
    ]],
    ["mtrass",createHashMapFromArray[
        ["BASE",    [_itemNames get "rangeTable82"]],
        ["GM",      [_itemNames get "rangeTable82"]],
        ["VN",      [_itemNames get "rangeTable82"]],
        ["Amount",  [1]]
    ]],
    ["medic",createHashMapFromArray[
        ["BASE",    _medic],
        ["GM",      _medic],
        ["VN",      _medic],
        ["Amount",  (_medicAmt #5)]
    ]],
    ["eng",createHashMapFromArray[
        ["BASE",    [_items #6,_items #7,_items #8,_items #9,_items #10,_items #11]],
        ["GM",      [_items #6,_items #7,_items #8,_items #9,_items #10,_items #11]],
        ["VN",      [_items #6,_items #7,_items #8,_items #9,_items #10,_items #11]],
        ["Amount",  [1,1,1,1,6,6]]
    ]],
    ["pilot",createHashMapFromArray[
        ["BASE",    [(_itemsLink #0 #3),_items #13] +(_itemsTrow #0) +_medic +[(UnitWeapons get "BINO") get "BASE"]],
        ["GM",      [(_itemsLink #1 #3),_items #13] +(_itemsTrow #1) +_medic +[(UnitWeapons get "BINO") get "GM"]],
        ["VN",      [(_itemsLink #2 #3),_items #13] +(_itemsTrow #2) +_medic +[(UnitWeapons get "BINO") get "VN"]],
        ["Amount",  [1,1] +(_itemsTrowAmt #2) +(_medicAmt #3) +[1]]
    ]]
];

["XEH_Gear","Template Gear PreInit finished",2] call LT_fnc_log;
["Timing",["Gear PreInit: %1 ms",round ((diag_tickTime - _timeStart) * 1000)],2] call LT_fnc_log;