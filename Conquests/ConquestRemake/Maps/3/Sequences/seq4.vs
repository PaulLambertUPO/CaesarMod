ObjList units_to_disease;
Obj o;
int i, j;

while (true) {
	for (i = 1; i <= 5; i += 1) {
		units_to_disease = Union(
			ClassPlayerAreaObjs(cUnit, 1, "A_Disease" + i),
			ClassPlayerAreaObjs(cUnit, 7, "A_Disease" + i)
		).GetObjList();
		for (j = units_to_disease.count - 1; j >= 0; j -= 1) {
			o = units_to_disease[j];
			if (o.IsAlive)
				o.AsUnit().Disease();
		}
	}
	Sleep(1000);
}