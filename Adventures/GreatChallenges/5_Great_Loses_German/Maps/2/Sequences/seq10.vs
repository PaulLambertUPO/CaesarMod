int difficulty;

difficulty = GetDifficulty();

Sleep(240000 - difficulty * 30000);

while (Q_FinalWave.IsEmpty) {
	if (Q_UpperCampAssault.IsEmpty) {
		int i;
		if (IsAIHelperRunning("UpperCampAssault")) {
			StopAIHelper("UpperCampAssault");
			Sleep(1000);
		}
		SpawnGroupInHolder("Q_UpperCampAssault", "S_UnbreakableRomanTown");
		Q_UpperArmyAssault.SetCommand("attach", Q_UpperAssaultHero.GetObjList()[0]);
		Q_UpperAssaultHero.SetCommand("attack", AreaCenter("A_UpperCampAssault"));
		Q_UpperAssaultHero.GetObjList()[0].AsHero().SetAutocast(true);
		EnvWriteInt("/En_NewMessenger", 1);
		for (i = 0; i < 40; i += 1)
			if (WaitNonEmptyQuery(Q_FinalWave, 12000 - difficulty * 1500))
				break;
	}
	if (Q_FinalWave.IsEmpty)
		if (!IsAIHelperRunning("UpperCampAssault"))
			if (!Intersect(Q_UpperCampAssault, AreaObjs("A_CampAssault", cMilitary)).IsEmpty)
				RunAIHelper("UpperCampAssault", "siege", "Q_UpperCampAssault", "S_MainCamp");
			else if (Q_UpperAssaultHero.IsEmpty)
				AttackArea(Q_UpperArmyAssault, "A_CampAssault");
			else
				Q_UpperAssaultHero.SetCommand("attack", AreaCenter("A_CampAssault"));
	Sleep(10000);
}

if (!IsAIHelperRunning("UpperCampAssault"))
	Q_UpperCampAssault.SetCommand("advance_enter", NO_EnemyTown);