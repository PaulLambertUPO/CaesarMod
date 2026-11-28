int difficulty;

difficulty = GetDifficulty();

Sleep(120000 - difficulty * 30000);

while (Q_FinalWave.IsEmpty) {
	if (Q_LowerCampAssault.IsEmpty) {
		int i;
		if (IsAIHelperRunning("LowerCampAssault")) {
			StopAIHelper("LowerCampAssault");
			Sleep(1000);
		}
		SpawnGroupInHolder("Q_LowerCampAssault", "S_UnbreakableRomanTown");
		Q_LowerArmyAssault.SetCommand("attach", Q_LowerAssaultHero.GetObjList()[0]);
		Q_LowerAssaultHero.SetCommand("attack", AreaCenter("A_LowerCampAssault"));
		Q_LowerAssaultHero.GetObjList()[0].AsHero().SetAutocast(true);
		EnvWriteInt("/En_NewMessenger", 1);
		for (i = 0; i < 30; i += 1)
			if (WaitNonEmptyQuery(Q_FinalWave, 12000 - difficulty * 1000))
				break;
	}
	if (Q_FinalWave.IsEmpty)
		if (!IsAIHelperRunning("LowerCampAssault"))
			if (!Intersect(Q_LowerCampAssault, AreaObjs("A_CampAssault", cMilitary)).IsEmpty)
				RunAIHelper("LowerCampAssault", "siege", "Q_LowerCampAssault", "S_MainCamp");
			else if (Q_LowerAssaultHero.IsEmpty)
				AttackArea(Q_LowerArmyAssault, "A_CampAssault");
			else
				Q_LowerAssaultHero.SetCommand("attack", AreaCenter("A_CampAssault"));
	Sleep(10000);
}

if (!IsAIHelperRunning("LowerCampAssault"))
	Q_LowerCampAssault.SetCommand("advance_enter", NO_EnemyTown);