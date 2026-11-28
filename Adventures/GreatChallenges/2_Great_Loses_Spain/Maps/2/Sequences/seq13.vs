int i;

NO_SecondDruid.SetCommand("standstill");
T_CampGuards.SetCommand("stand_position");

WaitNonEmptyQuery(ClassPlayerAreaObjs(cUnit, 1, "A_CampArea"), -1);

SpawnGroup("T_CampTribunes");
RunAIHelper("GuardCamp", "guard area", "T_CampTribunes", "A_CampArea");

WaitEmptyQuery(T_CampTribunes, -1);

NO_SecondDruid.obj.AsUnit().SetLastAttackTime();
NO_SecondDruid.obj.SetVisible(true);

Sleep(1000);

RunConv("SecondDruid");

NO_SecondDruid.SetMessengerStatus(false);
NO_SecondDruid.SetPlayer(1);

EnvWriteInt("/En_DruidFound", 1);

if (IsNoteActive("RomanCamp"))
	RemoveNote("RomanCamp");

for (i = 11; i <= 17; i += 1)
	ExploreArea(1, "A_Expl" + i);

if (ShipYard.obj.player != 1)
	GiveNote("CaptureShip");

if (EnvReadInt("/En_LaraxFound") != 1)
	GiveNote("FindLarax");