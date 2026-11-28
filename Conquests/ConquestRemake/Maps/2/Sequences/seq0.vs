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
	if (NO_Town4.obj.player != 1) {
		SpawnGroupInHolder("C_Reinforcements3", NO_Town4).SetPlayer(NO_Town4.obj.player);
		C_Reinforcements3.RemoveFromAllGroups();
	}
	if (NO_Town5.obj.player != 1) {
		SpawnGroupInHolder("C_Reinforcements4", NO_Town5).SetPlayer(NO_Town5.obj.player);
		C_Reinforcements4.RemoveFromAllGroups();
	}
	if (NO_Town6.obj.player != 1) {
		SpawnGroupInHolder("C_Reinforcements5", NO_Town6).SetPlayer(NO_Town6.obj.player);
		C_Reinforcements5.RemoveFromAllGroups();
	}
}