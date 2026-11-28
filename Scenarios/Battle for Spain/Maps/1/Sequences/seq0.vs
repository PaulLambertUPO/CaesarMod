ObjList ol;
int i;

ol = GetPlayerUnits(15, cGDruid);

for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].AsUnit().SetSpecial(sneak, false);
	ol[i].AsUnit().SetLastAttackTime();
	ol[i].SetVisible(true);
}