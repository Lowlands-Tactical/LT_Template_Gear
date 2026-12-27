/*

File: LT_camo_NLD90.sqf
Number: 2
Name: NLD 90 Woodland
Author: Shiftysean		

Description:
Nederlandse landmacht halverwege de jaren 90, DPM woodland camo en iets meer persoonlijke bescherming.
Reset player weapons set from mission parameters

*/

//=====================================================================================

// Define clothing that will be used
_unif = ["NAF_U_GVT_wdl","NAF_U_GVTV_wdl","NAF_U_GVTT_wdl"];
_vest = ["V_TacVest_oli","gm_ge_vest_sov_80_oli","gm_ge_vest_sov_armor_80_oli"];
_helm = ["NAF_H_HelmetIA_wdl"];

_unifMedic = _unif;
_vestMedic = _vest;
_helmMedic = _helm;

_nvgs = ["gm_ferod51_oli"];
_goggles = ["gm_ge_facewear_dustglasses"];

_unifCrew = _unif;
_vestCrew = _vest;
_helmCrew = ["H_HelmetCrew_I"];

_unifHeliP = ["NAF_U_HeliCoveralls_Support"];
_unifHeliC = ["NAF_U_HeliCoveralls_Support"];
_vestHeli = _vest;
_helmHeli = ["H_PilotHelmetHeli_O"];

_unifJet = ["NAF_U_PilotCoveralls_Support"];
_helmJet = _helmHeli;
_unifSniper = ["U_B_T_Sniper_F"];

_backpackSmall = ["gm_dk_army_backpack_73_oli"];
_backpackLarge = ["gm_ge_army_backpack_90_oli"];
_backpackMedic = ["gm_dk_army_backpack_73_oli"];
_backpackRadio = ["CUP_B_Kombat_Radio_Olive"];	// Not gm_ge_backpack_sem35_oli, that one weighs 13.5 kg empty

//=====================================================================================