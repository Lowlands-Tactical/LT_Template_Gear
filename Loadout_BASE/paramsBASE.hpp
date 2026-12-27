#ifndef BLUE_GEAR
    #define BLUE_GEAR 9
#endif
#ifndef RED_GEAR
    #define RED_GEAR 2
#endif
#ifndef GREEN_GEAR
    #define GREEN_GEAR 3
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
    #define LONG_RADIO 2
#endif
#ifndef GEAR_NVG
    #define GEAR_NVG 0
#endif
#ifndef WEAPON_ATT
    #define WEAPON_ATT 5
#endif
#ifndef WEAPON_SCOPE
    #define WEAPON_SCOPE 1
#endif

#define LT_GEAR_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15
#define LT_GEAR_T "Use customGear","NATO","CSAT","AAF","Woodland","Winter","Desert","Jungle","Korps Mariniers","NFP Green","NFP Tan","NFP Winter","Special Forces Black","PMC","Marechaussee","DSI"
// Weapon parameters: 0 = default option of the side, then the options in Loadout_BASE\Weapon\LT_wpn_<class>.sqf
// The numbers and names have to match the option numbers and names in those files
#define LT_WPN_MAIN_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18
#define LT_WPN_MAIN_T "Side default: BLU Colt C7 NLD [NAF] | OPF KH2002 Sama | IND F2000 (Camo)","MX","KH2002 Sama","F2000 (Camo)","Colt C7 NLD [NAF]","Mk 16 Standard","HK416A5 11 in (Black) [HK416]","M4A1 5.56 mm (Black)","H&K HK33KA2 (RIS)","MX (SF)","MSBS Grot / MSBS Grot (Black) / MSBS Grot (Camo)","AK-15","Vektor R5 Carbine","HK416A5 11 in (Black) [DSI]","Remington ACR-E (Mid/Black)","G36K (RIS/Grip)","HK416 14.5 in (Black) [NAF]","MCX Virtus (Black) [NAF]","MX (Winter)"
#define LT_WPN_CREW_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19
#define LT_WPN_CREW_T "Side default: BLU Colt C8 NLD [NAF] | OPF KH2002C Sama | IND F2000 Tactical (Camo)","MXC","KH2002C Sama","F2000 Tactical (Camo)","Colt C8 NLD [NAF]","Mk 16 CQC","HK416 CQC [HK416]","M4A1 5.56 mm CQB (Black)","H&K HK33A2","MXC (SF)","MSBS Grot / MSBS Grot (Black) / MSBS Grot (Camo)","AK-15K","Vektor R5 Carbine","HK416 CQC [DSI]","Remington ACR-E (Carbine/Black)","G36C","HK416 10.4 in (Black) [NAF]","MCX Rattler (Black) [NAF]","MXC (Winter)","M590A1 [NAF]"
#define LT_WPN_GL_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19
#define LT_WPN_GL_T "Side default: BLU Colt C7 NLD GL [NAF] | OPF KH2002 Sama KGL | IND F2000 EGLM (Camo)","MX 3GL","KH2002 Sama KGL","F2000 EGLM (Camo)","Colt C7 NLD GL [NAF]","Mk 16 Standard EGLM","HK416A5 11 in GL (Black) [HK416]","M4A1 5.56 mm GL (Black)","H&K HK33KA2 (RIS/GL)","MX 3GL (SF)","MSBS Grot GL / MSBS Grot GL (Black) / MSBS Grot GL (Camo)","AK-15 GL","Vektor R5 Carbine GL","HK416A5 11 in GL (Black) [DSI]","Remington ACR-E (GL/Mid/Black)","G36K AG36 (RIS)","HK416 14.5 in GL (Black) [NAF]","HK416 10.4 in GL (Black) [NAF]","MX 3GL (Winter)","Colt C8 NLD GL"
#define LT_WPN_AIR_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13
#define LT_WPN_AIR_T "Side default: BLU MCX Rattler (Black) [NAF] | OPF Scorpion Evo 3 A1 | IND CPW","MXC","Scorpion Evo 3 A1","CPW","Vector SMG [NLD Colt]","H&K MP5K-PDW","MXC (SF)","MP5K","Vector SMG [UNA (WS)]","H&K MP5SD6","Remington ACR-E (Compact/Black)","G36C","MCX Rattler (Black) [NAF]","MXC (Winter)"
#define LT_WPN_DMR_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18
#define LT_WPN_DMR_T "Side default: BLU HK417 16.5 in (Black) [NAF] | OPF VS-121 | IND Mk14 Mod 1 EBR","MXM","VS-121","Mk14 Mod 1 EBR","RRA LAR-15 AMR","FN TPR","H&K HK416 D20 [HK416]","M4A1 5.56 mm (Black)","H&K PSG1","MXM (SF)","MSBS Grot MR / MSBS Grot MR (Black) / MSBS Grot MR (Camo)","Cyrus (Black)","Mk14 Mod 1 EBR (Black)","H&K HK416 D20 [DSI]","Remington ACR-E (Long/Black)","G36K (RIS/Grip)","HK417 16.5 in (Black) [NAF]","HK417 16.5 in AFG / GripPod (Black) [NAF]","MXM (Winter)"
#define LT_WPN_SR_V 0,1,2,3,4
#define LT_WPN_SR_T "Side default: BLU AX338 (Black) [NAF] | OPF M200 Intervention | IND GM6 Lynx","M200 Intervention","GM6 Lynx","AX338 (Black) [NAF]","AX308 (Black) [NAF]"
#define LT_WPN_AR_V 0,1,2,3,4,5,6,7,8,9,10,11,12,13
#define LT_WPN_AR_T "Side default: BLU FN Minimi [NAF] | OPF Negev NG7 | IND Stoner 99 LMG","MX LSW","Negev NG7","Stoner 99 LMG","FN Minimi SPW","MX LSW (SF)","RPK","Vektor SS-77 Compact","Mk 48 Mod 1","M60E4","H&K G36V","FN Minimi [NAF]","Diemaco C7 LSW / LOAW (Black) [NAF]","MX LSW (Winter)"
#define LT_WPN_MTR_V 0,1
#define LT_WPN_MTR_T "Side default: Mk6 Mortar","Mk6 Mortar"
#define LT_WPN_AT_V 0,1,2,3,4,5,6,7,8,9
#define LT_WPN_AT_T "Side default: BLU Panzerfaust 3 [NAF] | OPF RPG-32 | IND Panzerfaust 3 [CUP]","PzF3","RPG-32","MAAWS Mk4 Mod 0 (Green)","Panzerfaust 3 [NAF]","M72 LAW [NAF]","Mk153 SMAW (Black) [CUP]","M47 Dragon [CUP]","RPG-7V [CUP]","Panzerfaust 3 [CUP]"
#define LT_WPN_AA_V 0,1,2,3,4
#define LT_WPN_AA_T "Side default: BLU FIM-92 Stinger [CUP] | OPF Titan MPRL (Hex) | IND Titan MPRL (Geometric)","Titan MPRL (Olive)","Titan MPRL (Hex)","Titan MPRL (Geometric)","FIM-92 Stinger [CUP]"
#define LT_WPN_MMG_V 0,1,2,3,4,5
#define LT_WPN_MMG_T "Side default: BLU FN MAG [NAF] | OPF Vektor SS-77 | IND M60","MAG 60.20 (RIS/Plastic)","Vektor SS-77","M60","FN MAG [NAF]","Milkor M32A1 (Tan) [NAF]"
#define LT_WPN_MAT_V 0,1,2,3,4
#define LT_WPN_MAT_T "Side default: BLU FGM-148 Javelin [CUP] | OPF Spike LR | IND Spike LR (Olive)","Titan MPRL Compact (Tropic)","Spike LR","Spike LR (Olive)","FGM-148 Javelin [CUP]"
#define LT_WPN_HG_V 0,1,2,3,4,5,6,7,8
#define LT_WPN_HG_T "Side default: BLU Glock 17 (Black) [NAF] | OPF MP-443 Grach [CSAT] | IND Custom Covert II","P99","MP-443 Grach [CSAT]","Custom Covert II","G17 (Black)","Desert Eagle","MP-443 Grach [AK15]","SigSauer P226R Elite (.40)","Glock 17 (Black) [NAF]"

class lt_Empty_02 
{
    title = "========== Template setting ==========";
    values[] = {0};
    texts[] = {"========== [BASE / Western Sahara] =========="};
    default = 0;
};
class lt_gear_camo_blue
{
    title = "[BLUEFOR] - Camoflage";
    values[] = {LT_GEAR_V};
    texts[] = {LT_GEAR_T};
    default = BLUE_GEAR;
};
class lt_gear_camo_red
{
    title = "[OPFOR] - Camoflage";
    values[] = {LT_GEAR_V};
    texts[] = {LT_GEAR_T};
    default = RED_GEAR;
};
class lt_gear_camo_green
{
    title = "[GUER] - Camoflage";
    values[] = {LT_GEAR_V};
    texts[] = {LT_GEAR_T};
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
    values[] = {0/*,1*/,2};
    texts[] = {"Nobody"/*,"Radioman(GM/VN)"*/,"Role Specific"};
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
