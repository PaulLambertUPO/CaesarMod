ObjList enemy_heroes;
Unit u;
int i;

while (true) {
	Sleep(60000);
	enemy_heroes = GetPlayerUnits(2, cHero);
	enemy_heroes.AddList(GetPlayerUnits(3, cHero));
	enemy_heroes.AddList(GetPlayerUnits(4, cHero));
	for (i = enemy_heroes.count - 1; i >= 0; i -= 1) {
		u = enemy_heroes[i].AsUnit();
		if (u.IsAlive)
			if (u.inherentlevel < 24) {
				u.SetLevel(u.inherentlevel + 1);
				CreateFeedback("Experience", u);
			}
	}
}