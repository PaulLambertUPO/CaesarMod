WaitQueryCountBetween(Subtract(ClassPlayerAreaObjs(cUnit, 1, "A_SkeletonAmbush"), ClassPlayerAreaObjs(cBaseAnimal, 1, "A_SkeletonAmbush")), 1, -1, -1);

{
	ObjList ol;
	Unit u;
	int i;

	SpawnGroup("SkeletonAmbush");

	ol = SkeletonGuards.GetObjList();
	for (i = ol.count - 1; i >= 0; i -= 1) {
		ol[i].AddItem("Charm of Athena");
		ol[i].AddItem("God's Gift");
		ol[i].AsUnit().SetSpecial(keen_sight, true);
	}

	RunAIHelper("AmbushSkeleton", "guard area", "SkeletonGuards", "A_SkeletonAmbush");
}