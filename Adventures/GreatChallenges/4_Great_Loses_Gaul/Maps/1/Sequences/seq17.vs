WaitQueryCountBetween(G_GergoviaFrontLine, 0, 23, -1);

RunAIHelper("DefendMainReach", "guard area", "G_GergoviaFrontLine", "A_GergoviaEntrance");

WaitQueryCountBetween(G_GergoviaFrontLine, 0, 16, -1);

{
	ObjList ol;
	int i;

	ol = SpawnGroup("G_GergoviaAmbush");

	for (i = ol.count - 1; i >= 0; i -= 1) {
		ol[i].AddItem("Bear teeth amulet");
		ol[i].AddItem("Belt of might");
		ol[i].AddItem("Herb amulet of luck");
	}

	ol.AddToGroup("G_GergoviaFrontLine");
}

if (!IsAIHelperRunning("DefendMainReach"))
	RunAIHelper("DefendMainReach", "guard area", "G_GergoviaFrontLine", "A_GergoviaEntrance");