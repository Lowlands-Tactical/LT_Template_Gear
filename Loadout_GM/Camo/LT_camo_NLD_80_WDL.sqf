/*

File: LT_camo_NLD80.sqf
Number: 1
Name: NLD 80 Woodland
Author: Shiftysean	

Description:
Nederlandse landmacht in de jaren 80, Olive kleuren.
Reset player weapons set from mission parameters

*/

//=====================================================================================

// Define clothing that will be used
_unif = ["gm_xx_uniform_soldier_bdu_nogloves_80_oli","gm_xx_uniform_soldier_bdu_rolled_80_oli"];
_vest = ["gm_ge_army_vest_80_rifleman","gm_ge_army_vest_80_rifleman_smg","gm_ge_army_vest_80_leader","gm_ge_army_vest_80_machinegunner"];
_helm = ["gm_ge_headgear_m62_net","gm_ge_headgear_m62"];

_unifMedic = _unif;
_vestMedic = ["gm_ge_army_vest_80_medic"];
_helmMedic = _helm;

_nvgs = ["gm_ferod51_oli"];
_goggles = ["gm_ge_facewear_dustglasses"];

_unifCrew = _unif;
_vestCrew = ["gm_ge_army_vest_80_rifleman"];
_helmCrew = ["gm_ge_headgear_crewhat_80_blk"];

_unifHeliP = ["NAF_U_HeliCoveralls_Support"];
_unifHeliC = ["NAF_U_HeliCoveralls_Support"];
_vestHeli = _vest;
_helmHeli = ["gm_ge_headgear_hat_80_m62_oli","gm_ge_headgear_sidecap_80_m62_oli"];

_unifJet = ["NAF_U_PilotCoveralls_Support"];
_helmJet = ["gm_ge_headgear_sph4_oli"];
_unifSniper = ["U_B_T_Sniper_F"];

_backpackSmall = ["gm_dk_army_backpack_73_oli"];
_backpackLarge = ["gm_ge_army_backpack_90_oli"];
_backpackMedic = ["gm_dk_army_backpack_73_oli"];
_backpackRadio = ["CUP_B_Kombat_Radio_Olive"];	// Not gm_ge_backpack_sem35_oli, that one weighs 13.5 kg empty

//=====================================================================================