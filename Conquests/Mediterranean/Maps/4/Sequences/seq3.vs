while (true) {
	Sleep(480000);
	if (NO_Town2.obj.player != 1) {
		SpawnGroupInHolder("C_Reinforcements1", NO_Town2).SetPlayer(NO_Town2.obj.player);
		C_Reinforcements1.RemoveFromAllGroups();
	}
	if (NO_Town3.obj.player != 1) {
		SpawnGroupInHolder("C_Reinforcements2", NO_Town3).SetPlayer(NO_Town3.obj.player);
		C_Reinforcements2.RemoveFromAllGroups();
	}
}