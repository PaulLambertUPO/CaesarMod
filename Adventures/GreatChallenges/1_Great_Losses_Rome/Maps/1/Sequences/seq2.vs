int i;
ObjList ol;

Sleep(10000);

while (true) {
	if (WaitNonEmptyQuery(ClassPlayerAreaObjs(cMilitary, 1, "A_NearingRome1"), 1000))
		break;
	if (WaitNonEmptyQuery(ClassPlayerAreaObjs(cMilitary, 1, "A_NearingRome2"), 1000))
		break;
	if (WaitNonEmptyQuery(ClassPlayerAreaObjs(cMilitary, 1, "A_NearingRome3"), 1000))
		break;
	Sleep(50);
}

ol = Q_FrontGuard1.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_FrontGuard" + (i + 1)));
	ol[i].AddCommand(false, "stand_position");
}
ol = Q_FrontGuard2.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_FrontGuard" + (i + 1)) - Point(50, 50));
	ol[i].AddCommand(false, "stand_position");
}
ol = Q_FrontGuard3.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_RightFrontGuard" + (i + 1)));
	ol[i].AddCommand(false, "stand_position");
}
ol = Q_FrontGuard4.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_RightFrontGuard" + (i + 1)) - Point(50, 0));
	ol[i].AddCommand(false, "stand_position");
}
ol = Q_FrontGuard5.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_LeftFrontGuard" + (i + 1)));
	ol[i].AddCommand(false, "stand_position");
}
ol = Q_FrontGuard6.GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].SetCommand("attack", AreaCenter("A_LeftFrontGuard" + (i + 1)) - Point(0, 50));
	ol[i].AddCommand(false, "stand_position");
}