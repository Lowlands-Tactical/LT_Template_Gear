/*

File: LT_wpn_DSI.sqf
Tijdperl: Heden
Author: Brainless_Ben

Description:
Reset player weapons set from mission parameters

*/

//=====================================================================================

_rifle = ["arifle_SPAR_01_blk_F"];
_rifleGL = ["arifle_SPAR_01_GL_blk_F"];
_rifle_Mags	= "30Rnd_556x45_Stanag";
_rifle_Mags_Tr = "30Rnd_556x45_Stanag_Tracer_Green";

_rifleCrew = ["CUP_arifle_HK416_CQB_Black"];
_rifleCrew_Mags = _rifle_Mags;
_rifleCrew_Mags_Tr = _rifle_Mags_Tr;

_rifleAttRailIR = ["ACE_acc_pointer_green"];
_rifleAttRailFL = ["acc_flashlight"];
_rifleAttMuzzle = ["JCA_muzzle_snds_556_advanced_black"];
_rifleAttBipod = ["hlc_grip_PMVFG_Black"];
_rifleAttScope = ["hlc_optic_HensoldtZO_lo_Docter_2D"];

_itemsGL = ["1Rnd_HE_Grenade_shell","1Rnd_Smoke_Grenade_shell","1Rnd_SmokeGreen_Grenade_shell","1Rnd_SmokeRed_Grenade_shell"];
_itemsGLNVG = ["1Rnd_HE_Grenade_shell","UGL_FlareWhite_F","UGL_FlareGreen_F","UGL_FlareRed_F"];

_rifleMark = ["hlc_rifle_416D20"];
_rifleMark_Mags = _rifle_Mags_Tr;
_rifleMarkAttRailIR = _rifleAttRailIR;
_rifleMarkAttRailFL = _rifleAttRailFL;
_rifleMarkAttMuzzle = _rifleAttMuzzle;
_rifleMarkAttBipod = _rifleAttBipod;
_rifleMarkAttScope = ["JCA_optic_AICO_black"];

_rifleAir = ["hlc_smg_mp5sd6"];
_rifleAir_Mags = "hlc_30Rnd_9x19_B_MP5";
_rifleAirAttRailIR = [""];
_rifleAirAttRailFL = [""];
_rifleAirAttMuzzle = [""];
_rifleAirAttBipod = [""];
_rifleAirAttScope = ["optic_Holosight_blk_F"];

_rifleAR = ["hlc_lmg_mk48mod1"];
_rifleAR_Mags = "hlc_200Rnd_762x51_M_M60E4";
_rifleARAttRailIR = ["ACE_acc_pointer_green"];
_rifleARAttRailFL = [""];
_rifleARAttMuzzle = ["hlc_muzzle_A1_FlashHider"];
_rifleARAttBipod = [""];
_rifleARAttScope = ["optic_Holosight_blk_F"];

_handGun = ["hlc_pistol_P226R_40Elite"];
_handGun_Mags = "hlc_12Rnd_40sw_JHP_P226";
_handGunAttRailIR = [""];
_handGunAttRailFL = [""];
_handGunAttMuzzle = [""];
_handGunAttBipod = [""];
_handGunAttScope = [""];

_launcher = ["gm_pzf3_blk"];
_launcher_Mags = ["gm_1Rnd_60mm_heat_dm22_pzf3","gm_1Rnd_60mm_heat_dm32_pzf3"];

//=====================================================================================
