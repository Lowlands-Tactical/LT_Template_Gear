#include "\lt_template_base\macros.inc"

class ctrlEdit;
class ctrlCombo;
class LT_Loadout;
class Cfg3DEN
{
	class Mission
	{
		class Scenario
		{
			class AttributeCategories
			{
				class LT_Category_Other
				{
					class Attributes
					{
						class LT_Loadout: LT_Loadout
						{
							displayName="Tijdperk settings";
							tooltip="Tijdperk voor je scenario defineerd gear/weapons";
							property="LT_Loadout_ID";
							control="Combo";
							defaultValue="'BASE'";
							typeName="STRING";
							class Values
							{
								class LT_Loadout_0 {name = "[LT-Base] Huidig"; value = "BASE"; default = 1;};
								class LT_Loadout_1 {name = "[LT-GM] Koude Oorlog"; value = "GM";};
								class LT_Loadout_2 {name = "[LT-VN] Vietnam"; value = "VN";};
							};
						};
					};
				};
			};
		};
	};
};
