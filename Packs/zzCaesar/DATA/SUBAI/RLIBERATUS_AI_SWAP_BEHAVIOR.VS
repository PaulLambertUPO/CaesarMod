//void, Obj This

Sleep(20000 + rand(10001));

{
	Unit this;

	this = This.AsUnit();

	if (.IsValid)
		while (.IsAlive) {
			if (.AI)
				if (.HasSpecial(cripple))
					.ExecCmd("cripple_to_penetration", .pos, this, false);
				else if (.HasSpecial(penetration))
					.ExecCmd("penetration_to_cripple", .pos, this, false);
			Sleep(20000 + rand(10001));
		}
}

//without this instruction, the game crashes
while (true)
	Sleep(86400000);