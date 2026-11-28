ObjList outposts;
Conversation conv;
int i, r;
bool i_flag = false, c_flag = false;

outposts = GetSettlements(cOutpost, 0);

while (outposts.count > 0) {
	for (i = outposts.count - 1; i >= 0; i -= 1) {
		if (outposts[i].player == 1) {
			if (outposts[i].IsHeirOf("IOutpost")) {
				r += 1;
				SpawnGroupInHolder("B_Prisoners" + r, outposts[i]);
				if (!i_flag) {
					conv.Init("FreePrisoners");
					conv.SetActor("Prisoner", Group("B_Prisoners" + r).GetObjList()[0].AsUnit());
					conv.Run();
					i_flag = true;
				}
			}
			else if (outposts[i].IsHeirOf("COutpost")) {
				GetNamedObj("CH_" + outposts[i].name).obj.AddItem("Healing water");
				SpawnGroupInHolder("B_Camel", outposts[i]);
				if (!c_flag) {
					conv.Init("FreshFood");
					conv.SetActor("Camel", Group("B_Camel").GetObjList()[0].AsUnit());
					conv.Run();
					Group("B_Camel").RemoveFromAllGroups();
					c_flag = true;
				}
			}
			else if (outposts[i].IsHeirOf("GOutpost")) {
				Unit u;
				point vect, pt;
				str chosen_unit;

				vect = Point(0, 600);
				vect.Rot(rand(361));
				pt = outposts[i].pos + vect;

				SpawnGroupInHolder("B_DarkGuy", outposts[i]);
				u = B_DarkGuy.GetObjList()[0].AsUnit();
				u.SetCommand("move", pt);
				Sleep(4000);

				conv.Init("Polymorph");
				conv.SetActor("DarkGuy", u);
				conv.Run();
				chosen_unit = ConvResult("Polymorph");
				SpawnGroupInHolder(chosen_unit, outposts[i]);
				u.SetCommand("idle");
				pt = u.pos;
				u.Erase();
				Group(chosen_unit).GetObjList()[0].AsUnit().SetPos(pt);
				Group(chosen_unit).RemoveFromAllGroups();
			}
			outposts.Remove(outposts[i]);
		}
	}
	Sleep(1500);
}