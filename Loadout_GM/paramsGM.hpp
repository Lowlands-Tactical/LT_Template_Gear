#ifndef BLUE_GEAR
    #define BLUE_GEAR 1
#endif
#ifndef RED_GEAR
    #define RED_GEAR 3
#endif
#ifndef GREEN_GEAR
    #define GREEN_GEAR 2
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
    #define SHORT_RADIO 1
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

#define LT_GEAR_GM_V 0,1,2,3,4,5
#define LT_GEAR_GM_T "Use customGear","NLD 80 Woodland","NLD 90 Woodland","DE 80 Summer","DE 90","DE 90 FLAK"
// Weapon parameters: 0 = default option of the side, then the options in Loadout_GM\Weapon\LT_wpn_<class>.sqf
// The numbers and names have to match the option numbers and names in those files
#define LT_WPN_MAIN_V 0,1,2,3,4,5,6,7
#define LT_WPN_MAIN_T "Side default: BLU/IND FN FAL 50.00 (Wood) | OPF G3A3 7.62x51 mm (Olive)","FN FAL 50.00 (Wood)","C7A1 5.56x45 mm (Black)","G3A3 7.62x51 mm (Olive)","G11K2 4.73x33 mm","G36A1 5.56x45 mm","SG542 7.62x51 mm","SG550 5.56x45 mm"
#define LT_WPN_CREW_V 0,1,2,3,4,5,6
#define LT_WPN_CREW_T "Side default: BLU/IND MP2A1 9x19 mm [NLD 80] | OPF MP2A1 9x19 mm [G3A3]","MP2A1 9x19 mm [NLD 80]","MP2A1 9x19 mm [NLD 90]","MP2A1 9x19 mm [G3A3]","MP2A1 9x19 mm [G11K2]","MP2A1 9x19 mm [G36A1]","MP2A1 9x19 mm [SG542]"
#define LT_WPN_GL_V 0,1,2,3,4,5,6,7
#define LT_WPN_GL_T "Side default: BLU/IND FN FAL 50.00 GL (Wood) | OPF Handheld GL [G3A3]","FN FAL 50.00 GL (Wood)","Handheld GL [NLD 90]","Handheld GL [G3A3]","Handheld GL [G11K2]","Handheld GL [G36A1]","Handheld GL [SG542]","Handheld GL [SG550]"
#define LT_WPN_AIR_V 0,1,2,3,4,5
#define LT_WPN_AIR_T "Side default: BLU/IND MP2A1 9x19 mm | OPF GV M/75 Carbine 7.62x51 mm [G3A3]","MP2A1 9x19 mm","GV M/75 Carbine 7.62x51 mm [G3A3]","G53A3 5.56x45 mm (Black)","GV M/75 Carbine 7.62x51 mm [SG542]","SG551 5.56x45 mm"
#define LT_WPN_DMR_V 0,1,2,3,4,5
#define LT_WPN_DMR_T "Side default: BLU/IND FN FAL 50.00 | OPF G3A3 7.62x51 mm (Olive)","FN FAL 50.00","C7A1 5.56x45 mm (Black)","G3A3 7.62x51 mm (Olive)","G8A2 7.62x51 mm (Black)","G8A1 7.62x51 mm (Black)"
#define LT_WPN_SR_V 0,1
#define LT_WPN_SR_T "Side default: PSG1","PSG1"
#define LT_WPN_AR_V 0,1,2
#define LT_WPN_AR_T "Side default: BLU/IND Vektor SS-77 | OPF MG3 7.62x51 mm","Vektor SS-77","MG3 7.62x51 mm"
#define LT_WPN_MTR_V 0,1
#define LT_WPN_MTR_T "Side default: Milan Launcher","Milan Launcher"
#define LT_WPN_AT_V 0,1,2,3,4,5
#define LT_WPN_AT_T "Side default: PzF44-2","PzF44-2","PzF84 [NLD 90]","PzF3 [G11K2]","PzF3 [G36A1]","PzF84 [SG542]"
#define LT_WPN_AA_V 0,1,2
#define LT_WPN_AA_T "Side default: BLU/IND FIM-43 | OPF Strela-2M","FIM-43","Strela-2M"
#define LT_WPN_MMG_V 0,1,2,3
#define LT_WPN_MMG_T "Side default: BLU LMG M/62 7.62x51 mm | OPF HMG PKM 7.62x54 mmR | IND M60","LMG M/62 7.62x51 mm","HMG PKM 7.62x54 mmR","M60"
#define LT_WPN_MAT_V 0,1
#define LT_WPN_MAT_T "Side default: PzF84","PzF84"
#define LT_WPN_HG_V 0,1,2
#define LT_WPN_HG_T "Side default: BLU/IND Custom Covert II | OPF P1 9x19 mm","Custom Covert II","P1 9x19 mm"

class lt_Empty_02 
{
    title = "========== Template setting ==========";
    values[] = {0};
    texts[] = {"========== [ Global Mobilization ] =========="};
    default = 0;
};
class lt_gear_camo_blue
{
    title = "[BLUEFOR] - Camoflage";
    values[] = {LT_GEAR_GM_V};
    texts[] = {LT_GEAR_GM_T};
    default = BLUE_GEAR;
};
class lt_gear_camo_red
{
    title = "[OPFOR] - Camoflage";
    values[] = {LT_GEAR_GM_V};
    texts[] = {LT_GEAR_GM_T};
    default = RED_GEAR;
};
class lt_gear_camo_green
{
    title = "[GUER] - Camoflage";
    values[] = {LT_GEAR_GM_V};
    texts[] = {LT_GEAR_GM_T};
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
    values[] = {0,1};
    texts[] = {"Nobody","Everyone"};
    default = SHORT_RADIO;
};
class lt_gear_radiopack
{
    title = "Long range radio settings";
    values[] = {0,1,2};
    texts[] = {"Nobody","Radioman(GM/VN)","Role Specific"};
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
