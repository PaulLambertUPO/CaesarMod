ObjList ol_ships, ol_units;
Ship sh;
int i;

while (true) {
	while (!T_AllShips.IsEmpty) {
		for (i = 1; i <= 3; i += 1) {
			if (GetNamedObj("Sh_" + i).obj.player == 1)
				Group("T_Ships" + i).Damage(500000);
			ol_ships.AddList(Group("T_Ships" + i).GetObjList());
		}
		ol_ships.ClearDead();
		for (i = ol_ships.count - 1; i >= 0; i -= 1) {
			sh = ol_ships[i].AsShip();
			if (sh.IsAlive)
				if (sh.UnitsCount > 0)
					sh.SetCommand("unboardall", GetRandomPointInArea(StrMid(sh.name, 1, StrLen(sh.name))));
				else
					sh.Damage(sh.maxhealth);
		}
		Sleep(2500);
	}
	if (!T_RGroups.IsEmpty) {
		ol_units = T_RGroups.GetObjList();
		for (i = ol_units.count - 1; i >= 0; i -= 1)
			if (!ol_units[i].AsUnit().InHolder) {
				ol_units[i].AsUnit().SetNoAIFlag(false);
				ol_units[i].RemoveFromAllGroups();
			}
	}
	Sleep(2500);
}