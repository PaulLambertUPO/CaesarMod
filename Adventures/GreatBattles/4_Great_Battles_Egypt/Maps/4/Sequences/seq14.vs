int i, ship_interval, timer;

ship_interval = 360000 + GetDifficulty() * 60000;

timer = ship_interval;

while (true) {
	Sleep(5000);
	timer -= 5000;
	if (timer <= 0) {
		timer = ship_interval;
		if (NO_Pelusio.obj.player == 1)
			if (NO_PelusioShipyard.obj.player == 1) {
				SpawnGroup("R_HelpFleet");
				SpawnGroupInHolder("R_HelpCrew" + i, R_HelpShip);
				if (i >= 4)
					i = 0;
				else
					i += 1;
			}
	}
	if (!R_HelpFleet.IsEmpty) {
		Ship sh;
		sh = R_HelpShip.obj.AsShip();
		if (sh.IsAlive)
			if (sh.UnitsCount <= 0)
				sh.Damage(sh.health);
			else if (sh.command != "unboardall")
				sh.SetCommand("unboardall", GetRandomPointInArea("A_DropPelusio"));
	}
	else if (!R_HelpCrew.IsEmpty) {
		R_HelpCrew.SetPlayer(1);
		R_HelpCrew.SetCommand("advance_enter", NO_Pelusio);
		R_HelpCrew.RemoveFromAllGroups();
	}
}