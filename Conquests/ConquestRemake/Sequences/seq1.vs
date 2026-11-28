Settlement set;
point p;

ExploreAll();
SetFog(false);

set = GetSettlement("S_Town1");
p = set.GetCentralBuilding().pos;

while (true) {
	if (set.player == 1) {
		Unit u;
		int i;
		for (i = 30 - Group("B_Archers").count; i > 0; i -= 1) {
			u = Place(cBBowman, p, 1).AsUnit();
			u.SetLevel(MAX(4, u.inherentlevel));
			u.SetFeeding(false);
			u.AddToGroup("B_Archers");
			set.ForceAddUnit(u);
		}
	}
	Sleep(60000);
}