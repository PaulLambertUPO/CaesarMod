Building b;
Unit u;
point p;
int i;

b = NO_Town1.obj.AsBuilding();
p = b.pos;

EnvWriteInt(1, "MaxElephants", 4);

b.Research("Mahout Mastery");
b.Research("Spoils of war");

for (i = 0; i < 4; i += 1) {
	u = Place(cCWarElephant, p, 1).AsUnit();
	u.SetLevel(20);
	u.SetFeeding(false);
	b.settlement.ForceAddUnit(u);
}