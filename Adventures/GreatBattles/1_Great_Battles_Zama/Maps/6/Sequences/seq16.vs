while (NO_Utica.obj.player != 1) {
	if (NO_Village1.obj.player == 1)
		if (NO_Village2.obj.player == 1)
			if (NO_Village3.obj.player == 1)
				if (NO_Village4.obj.player == 1)
					if (NO_Village5.obj.player == 1) {
						ObjList ol;
						int i;
						GetSettlement("S_Utica").SetFood(0);
						ol = Q_EnemyTownDefenders.GetObjList();
						for (i = ol.count - 1; i >= 0; i -= 1)
							ol[i].AsUnit().SetFood(0);
						ClassPlayerObjs(cWagon, 4).Damage(500);
						Place(cWatchEyeSmall, NO_Utica.obj.pos, 1);
						break;
					}
	Sleep(10000);
}
WaitSettlementCapture("S_Utica", 1, -1);
EnvWriteInt("/En_UticaTaken", 1);
if (IsNoteActive("City of Utica"))
	RemoveNote("City of Utica");