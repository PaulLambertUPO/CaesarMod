WaitEnvIntBetween("/En_FinalWave", 1, 1, -1);

RunConv("Retreat");
RemoveNote("Protect the chieftains.");
GiveNote("Final wave.");

SetFog(false);

{
	ObjList ol;
	int i, remaining_waves;

	Sleep(500);
	for (i = 1; i <= 8; i += 1)
		Group("G_CorridorDefenders" + i).RemoveFromGroup("G_CorridorDefenders" + i);
	Sleep(500);
	if (!IsAIHelperRunning("LastStand"))
		RunAIHelper("LastStand", "guard area", "G_CorridorDefenders", "A_GergoviaEntrance");
	Sleep(2500);

	remaining_waves = MAX(0, EnvReadInt("/En_MaxWaves") - EnvReadInt("/En_CurrentWave"));
	for (i = 1; i < remaining_waves; i += 1)
		SpawnGroup("R_Invaders" + (1 + i - i / 8 * 8));
	SpawnGroup("R_Invaders");
	R_FinalArmy.SetCommand("attach", NO_FinalRomanHero);
	NO_FinalRomanHero.obj.AsHero().SetAutocast(true);
	Sleep(500);

	ol = R_Invaders.GetObjList();
	for (i = ol.count - 1; i >= 0; i -= 1)
		ol[i].AddItem("Veteran Medal");

	AttackArea(R_Invaders, "A_FinalWave");
	for (i = 0; i < 10; i += 1)
		if (WaitEmptyQuery(R_Invaders, 18000))
			break;
	AttackArea(R_Invaders, "A_FinalSiege");
	for (i = 0; i < 10; i += 1)
		if (WaitEmptyQuery(R_Invaders, 6000))
			break;
}

while (!R_Invaders.IsEmpty) {
	AttackArea(Subtract(R_Invaders, Group("R_Siegers")), "A_FinalSiege");
	ClassPlayerAreaObjs(cMilitary, 4, "A_FinalSiege").AddToGroup("R_Siegers");
	if (!IsAIHelperRunning("FinalSiege"))
		RunAIHelper("FinalSiege", "siege", "R_Siegers", "S_Gergovia");
	if (!G_CorridorDefenders.IsEmpty)
		if (!IsAIHelperRunning("LastStand"))
			RunAIHelper("LastStand", "guard area", "G_CorridorDefenders", "A_GergoviaEntrance");
	Sleep(10000);
}

EnvWriteInt("/En_End", 1);