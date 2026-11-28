ObjList player_sets;
Settlement set;
int i;

NO_Town1.obj.AsBuilding().Research("Learning");

while (true) {
	player_sets = GetSettlements(cBaseTownhall, 1);
	for (i = player_sets.count - 1; i >= 0; i -= 1) {
		set = player_sets[i].AsBuilding().settlement;
		set.SetFood(set.food + 600);
	}
	Sleep(30000);
}