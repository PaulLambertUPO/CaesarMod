Obj shipyard;
int timer;

shipyard = NO_AthensShipyard;

while (true) {
	Sleep(20000);
	timer -= 20000;
	if (timer <= 0) {
		timer = 300000;
		if (shipyard.player == 2)
			SpawnGroup("H_Boats");
		else if (shipyard.player == 3)
			SpawnGroup("H_Boats");
	}
	if (!H_Boats.IsEmpty)
		if (shipyard.player == 2)
			H_Boats.SetCommand("unload", shipyard);
		else if (shipyard.player == 3)
			H_Boats.SetCommand("unload", shipyard);
		else
			H_Boats.Damage(20000);
}