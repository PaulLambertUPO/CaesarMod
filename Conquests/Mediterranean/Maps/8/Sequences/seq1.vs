while (true) {
	if (NO_Town2.obj.player != 1) {
		SpawnGroupInHolder("T_Valkyries1", NO_Town2).SetPlayer(NO_Town2.obj.player);
		T_Valkyries1.RemoveFromAllGroups();
	}
	if (NO_Town3.obj.player != 1) {
		SpawnGroupInHolder("T_Valkyries2", NO_Town3).SetPlayer(NO_Town3.obj.player);
		T_Valkyries2.RemoveFromAllGroups();
	}
	Sleep(600000);
}