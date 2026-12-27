#ifndef BLUE_GEAR
    #define BLUE_GEAR 1
#endif
#ifndef RED_GEAR
    #define RED_GEAR 11
#endif
#ifndef GREEN_GEAR
    #define GREEN_GEAR 18
#endif
#ifndef WPN_MAIN
    #define WPN_MAIN 0
#endif
#ifndef WPN_CREW
    #define WPN_CREW 0
#endif
#ifndef WPN_GL
    #define WPN_GL 0
#endif
#ifndef WPN_AIR
    #define WPN_AIR 0
#endif
#ifndef WPN_DMR
    #define WPN_DMR 0
#endif
#ifndef WPN_SR
    #define WPN_SR 0
#endif
#ifndef WPN_AR
    #define WPN_AR 0
#endif
#ifndef WPN_MTR
    #define WPN_MTR 0
#endif
#ifndef WPN_AT
    #define WPN_AT 0
#endif
#ifndef WPN_AA
    #define WPN_AA 0
#endif
#ifndef WPN_MMG
    #define WPN_MMG 0
#endif
#ifndef WPN_MAT
    #define WPN_MAT 0
#endif
#ifndef WPN_HG
    #define WPN_HG 0
#endif
#ifndef SHORT_RADIO
    #define SHORT_RADIO 0
#endif
#ifndef LONG_RADIO
    #define LONG_RADIO 1
#endif
#ifndef GEAR_NVG
    #define GEAR_NVG 0
#endif
#ifndef WEAPON_ATT
    #define WEAPON_ATT 9
#endif
#ifndef WEAPON_SCOPE
    #define WEAPON_SCOPE 1
#endif

#define LT_GEAR_VN_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21
#define LT_GEAR_VN_T "Use customGear","US Army Olive","US Army ERDL Brown","US Navy Olive","US Special Forces 66 Leopard","US Special Forces Tiger","AUS Army Olive","AUS SAS ERDL","ROK Army Frog","MACV Olive","MACV Black","VC Main Army Black","VC Local Cadre Mix","Korea Army Black","Polish Army Brown","PAVN Army","PAVN Marines","PAVN Commandos","FANK Olive","ARVN Olive","ARVN Ranger BDQ","RLA Army Frog"
// Weapon parameters: 0 = default option of the side, then the options in Loadout_VN\Weapon\LT_wpn_<class>.sqf
// The numbers and names have to match the option numbers and names in those files
#define LT_WPN_MAIN_V 0,1,2,3,4,5
#define LT_WPN_MAIN_T "Side default: BLU M63A | OPF XM177E2 (Stock) | IND XM177E2 (Stock/ Camo)","M16A1","M16A1 (Camo)","M63A","XM177E2 (Stock)","XM177E2 (Stock/ Camo)"
#define LT_WPN_CREW_V 0,1,2,3,4
#define LT_WPN_CREW_T "Side default: BLU M/45 Submachinegun (Folded) | OPF M/45 Submachinegun | IND M/45 Submachinegun (Camo)","M3A1 Grease Gun","M/45 Submachinegun (Folded)","M/45 Submachinegun","M/45 Submachinegun (Camo)"
#define LT_WPN_GL_V 0,1,2,3,4,5
#define LT_WPN_GL_T "Side default: BLU Handheld GL | OPF XM177E2 (M203) | IND XM177E2 (M203/ Camo)","M16A1 (M203)","M16A1 (M203 Camo)","Handheld GL","XM177E2 (M203)","XM177E2 (M203/ Camo)"
#define LT_WPN_AIR_V 0,1,2,3,4
#define LT_WPN_AIR_T "Side default: BLU GAU-5A/A | OPF M/45 Submachinegun | IND M/45 Submachinegun (Camo)","M3A1 Grease Gun","GAU-5A/A","M/45 Submachinegun","M/45 Submachinegun (Camo)"
#define LT_WPN_DMR_V 0,1,2,3,4,5
#define LT_WPN_DMR_T "Side default: BLU M14 (Camo) | OPF M16A1 | IND M16A1 (Camo)","XM21 Sniper Rifle [US M16A1 Black]","XM21 Sniper Rifle [US M16A1 Camo]","M14 (Camo)","M16A1","M16A1 (Camo)"
#define LT_WPN_SR_V 0,1
#define LT_WPN_SR_T "Side default: M40 Sniper Rifle","M40 Sniper Rifle"
#define LT_WPN_AR_V 0,1,2,3,4
#define LT_WPN_AR_T "Side default: BLU M63A LMG | OPF M60 Shorty | IND M60 Shorty (Camo)","M60","M63A LMG","M60 Shorty","M60 Shorty (Camo)"
#define LT_WPN_MTR_V 0,1
#define LT_WPN_MTR_T "Side default: M29 Mortar","M29 Mortar"
#define LT_WPN_AT_V 0,1,2
#define LT_WPN_AT_T "Side default: M72 LAW","M20A1B1","M72 LAW"
#define LT_WPN_AA_V 0,1
#define LT_WPN_AA_T "Side default: 9K32 Strela-2M","9K32 Strela-2M"
#define LT_WPN_MMG_V 0,1
#define LT_WPN_MMG_T "Side default: M60","M60"
#define LT_WPN_MAT_V 0,1,2
#define LT_WPN_MAT_T "Side default: BLU/IND M20A1B1 | OPF RPG-7","M20A1B1","RPG-7"
#define LT_WPN_HG_V 0,1,2,3
#define LT_WPN_HG_T "Side default: BLU Mk22 Mod 0 | OPF/IND M1911",".38 Revolver","Mk22 Mod 0","M1911"

class lt_Empty_02 
{
    title = "========== Template setting ==========";
    values[] = {0};
    texts[] = {"========== [ S.O.G. Prairie fire ] =========="};
    default = 0;
};
class lt_gear_camo_blue
{
    title = "[BLUEFOR] - Camoflage";
    values[] = {LT_GEAR_VN_V};
    texts[] = {LT_GEAR_VN_T};
    default = BLUE_GEAR;
};
class lt_gear_camo_red
{
    title = "[OPFOR] - Camoflage";
    values[] = {LT_GEAR_VN_V};
    texts[] = {LT_GEAR_VN_T};
    default = RED_GEAR;
};
class lt_gear_camo_green
{
    title = "[GUER] - Camoflage";
    values[] = {LT_GEAR_VN_V};
    texts[] = {LT_GEAR_VN_T};
    default = GREEN_GEAR;
};
class lt_Empty_wpn
{
    title = "========== Weapon setting (all sides) ==========";
    values[] = {0};
    texts[] = {"========== Side default = default weapon set of each side (see the template README) =========="};
    default = 0;
};
class lt_wpn_main
{
    title = "[Weapon] Main (rifleman)";
    values[] = {LT_WPN_MAIN_V};
    texts[] = {LT_WPN_MAIN_T};
    default = WPN_MAIN;
};
class lt_wpn_crew
{
    title = "[Weapon] Crew";
    values[] = {LT_WPN_CREW_V};
    texts[] = {LT_WPN_CREW_T};
    default = WPN_CREW;
};
class lt_wpn_gl
{
    title = "[Weapon] Grenadier (GL)";
    values[] = {LT_WPN_GL_V};
    texts[] = {LT_WPN_GL_T};
    default = WPN_GL;
};
class lt_wpn_air
{
    title = "[Weapon] Air crew";
    values[] = {LT_WPN_AIR_V};
    texts[] = {LT_WPN_AIR_T};
    default = WPN_AIR;
};
class lt_wpn_dmr
{
    title = "[Weapon] DMR / spotter";
    values[] = {LT_WPN_DMR_V};
    texts[] = {LT_WPN_DMR_T};
    default = WPN_DMR;
};
class lt_wpn_sr
{
    title = "[Weapon] Sniper (SR)";
    values[] = {LT_WPN_SR_V};
    texts[] = {LT_WPN_SR_T};
    default = WPN_SR;
};
class lt_wpn_ar
{
    title = "[Weapon] Autorifleman (AR)";
    values[] = {LT_WPN_AR_V};
    texts[] = {LT_WPN_AR_T};
    default = WPN_AR;
};
class lt_wpn_mtr
{
    title = "[Weapon] Mortar type";
    values[] = {LT_WPN_MTR_V};
    texts[] = {LT_WPN_MTR_T};
    default = WPN_MTR;
};
class lt_wpn_at
{
    title = "[Weapon] Anti-tank (AT)";
    values[] = {LT_WPN_AT_V};
    texts[] = {LT_WPN_AT_T};
    default = WPN_AT;
};
class lt_wpn_aa
{
    title = "[Weapon] Anti-air (AA)";
    values[] = {LT_WPN_AA_V};
    texts[] = {LT_WPN_AA_T};
    default = WPN_AA;
};
class lt_wpn_mmg
{
    title = "[Weapon] Machine gun (MMG)";
    values[] = {LT_WPN_MMG_V};
    texts[] = {LT_WPN_MMG_T};
    default = WPN_MMG;
};
class lt_wpn_mat
{
    title = "[Weapon] Medium AT (MAT)";
    values[] = {LT_WPN_MAT_V};
    texts[] = {LT_WPN_MAT_T};
    default = WPN_MAT;
};
class lt_wpn_handgun
{
    title = "[Weapon] Handgun";
    values[] = {LT_WPN_HG_V};
    texts[] = {LT_WPN_HG_T};
    default = WPN_HG;
};
class lt_gear_SR
{
    title = "Short range radio settings";
    values[] = {0};
    texts[] = {"Nobody"};
    default = SHORT_RADIO;
};
class lt_gear_radiopack
{
    title = "Long range radio settings";
    values[] = {0,1};
    texts[] = {"Nobody","Radioman(GM/VN)"};
    default = LONG_RADIO;
};
class lt_gear_nvg
{
    title = "Nightvision settings (Also affects grenadier colours Smoke/Light)";
    values[] = {0,1};
    texts[] = {"False","True"};
    default = GEAR_NVG;
};
class lt_gear_weapon_att
{
    title = "Weapon Attachments (primary weapons and handgun, not launchers)";
    values[] = {0,1,2,3,4,5,6,7,8,9};
    texts[] = {"Infrarood laser","Flashlight","Infrarood laser/Silencer","Flash/Silencer","Infrarood laser/Bipod","Flash/Bipod","Silencer/Bipod","Infrarood laser/Silencer/Bipod","Flash/Silencer/Bipod","No Attachments"};
    default = WEAPON_ATT;
};
class lt_gear_weapon_scope
{
    title = "Weapon Scope (primary weapons, not launchers)";
    values[] = {0,1};
    texts[] = {"False","True"};
    default = WEAPON_SCOPE;
};
