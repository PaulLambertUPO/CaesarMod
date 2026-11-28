ObjList neutral_buildings, nearby_units;
Obj o;
int i, c;

neutral_buildings = GetSettlements(cBaseVillage, 15);
neutral_buildings.AddList(GetSettlements(cBaseShipyard, 15));

while (neutral_buildings.count > 0) {
	for (i = neutral_buildings.count - 1; i >= 0; i -= 1) {
		o = neutral_buildings[i];
		nearby_units = o.AsBuilding().settlement.ObjectsAround(cMilitary);
		c = nearby_units.count;
		if (c > 0) {
			int j, p;
			for (j = 0; j < 10; j += 1) {
				p = nearby_units[rand(c)].player;
				if (p != 6)
					if (p != 9)
						if (p < 14) {//enemy support players must be changed to their real counterparts
							if (p == 10)
								p = 2;
							else if (p == 11)
								p = 3;
							else if (p == 12)
								p = 4;
							else if (p == 13)
								p = 5;
							o.SetPlayer(p);
							neutral_buildings.Remove(o);
							break;
						}
			}
		}
	}
	Sleep(1500);
}