Settlement elephant_fort;
ObjList ol;
Obj o;
int difficulty, i;

difficulty = GetDifficulty();

Sleep(500);

elephant_fort = GetSettlement("S_TributeFort");

while (true) {
	ClassPlayerAreaObjs(cPeasant, 1, "A_Sacrifice").SetPlayer(3);
	ol = ClassPlayerAreaObjs(cPeasant, 3, "A_SacrificeExtended").GetObjList();
	if (ol.count >= 50) {
		RunConv("C_Conv3");
		View(AreaCenter("A_MovePointCenter"), false);
		for (i = 0; i < 50; i += 1)
			ol[i].Damage(100000);
		ol = SpawnGroup("GodsGift");
		for (i = ol.count - 1; i >= 0; i -= 1) {
			o = ol[i];
			if (o.IsAlive) {
				o.AddItem("Charm of Seth");
				o.AddItem("Charm of Thoth");
				o.AddItem("Charm of Ra");
				o.AddItem("Charm of Isis");
				o.AsUnit().SetLevel(50 - difficulty * 10);
				CreateFeedback("Lightning3", o.AsUnit());
			}
		}
		if (!IsAIHelperRunning("GuardCentralArea"))
			RunAIHelper("GuardCentralArea", "guard area", "GodsGift", "A_MovePointCenter");
	}
	if (elephant_fort.food >= 10000) {
		ol = SpawnGroupInHolder("Elephants", "S_TributeFort");
		for (i = ol.count - 1; i >= 0; i -= 1)
			ol[i].AsUnit().SetLevel(18 - difficulty * 6);
		ol.SetCommand("attack", AreaCenter("A_Elephants"));
		ol.RemoveFromAllGroups();
		elephant_fort.SetFood(elephant_fort.food - 10000);
	}
	if (elephant_fort.gold >= 5000) {
		ol = SpawnGroupInHolder("Elephants", "S_TributeFort");
		for (i = ol.count - 1; i >= 0; i -= 1)
			ol[i].AsUnit().SetLevel(18 - difficulty * 6);
		ol.SetCommand("attack", AreaCenter("A_Elephants"));
		ol.RemoveFromAllGroups();
		elephant_fort.SetGold(elephant_fort.gold - 5000);
	}
	Sleep(1000);
}