bool to_guard_1 = true, to_guard_2 = true;

Q_Stonehenge1.SetCommand("stand_position");
Q_Stonehenge2.SetCommand("stand_position");

while (to_guard_1 || to_guard_2) {
	Sleep(2000);
	if (to_guard_1)
		if (!ClassPlayerAreaObjs(cMilitary, 1, "A_Stonehenge1").IsEmpty) {
			RunAIHelper("Stonehenge1", "guard area", "Q_Stonehenge1", "A_Stonehenge1");
			to_guard_1 = false;
		}
	if (to_guard_2)
		if (!ClassPlayerAreaObjs(cMilitary, 1, "A_Stonehenge2").IsEmpty) {
			RunAIHelper("Stonehenge2", "guard area", "Q_Stonehenge2", "A_Stonehenge2");
			to_guard_2 = false;
		}
}