ObjList enemy_heroes;
Obj h;
int i;

while (true) {
	enemy_heroes = GetPlayerUnits(2, cHero);
	enemy_heroes.AddList(GetPlayerUnits(3, cHero));
	enemy_heroes.AddList(GetPlayerUnits(8, cHero));
	for (i = enemy_heroes.count - 1; i >= 0; i -= 1) {
		h = enemy_heroes[i];
		if (h.IsAlive) {
			if (!h.HasItem("Scroll of Death"))
				h.AddItem("Scroll of Death");
			if (!h.HasItem("Scroll of Life"))
				h.AddItem("Scroll of Life");
		}
	}
	Sleep(60000);
}