ObjList ol;
Obj o;
int i;

{
	Building b;
	b = NO_Town1.obj.AsBuilding();
	b.Research("Heroes' Wisdom");
	b.Research("Warriors' Wisdom");
}

while (true) {
	ol = GetPlayerUnits(1, cMilitary);
	for (i = ol.count - 1; i >= 0; i -= 1) {
		o = ol[i];
		if (o.IsAlive)
			if (o.stamina >= o.maxstamina)
				if (o.health < o.maxhealth) {
					o.Heal(30);
					CreateFeedback("Heal", o.AsUnit());
				}
	}
	Sleep(5000);
}