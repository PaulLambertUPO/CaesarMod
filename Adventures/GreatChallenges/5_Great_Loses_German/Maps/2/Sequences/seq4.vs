ObjList ol_ranged, ol_melee, ol_temp;
int difficulty, i, j, x, h, t, m, v;

difficulty = GetDifficulty();

while (Q_FinalWave.IsEmpty) {
	if (WaitQueryCountBetween(Intersect(AreaObjs("A_MidRomanDest7", cMilitary), Q_SpawnInvaders), 1, -1, 1000)) {
		ol_ranged = UnitsInSettlement("S_MidOutpost", cRanged).GetObjList();
		ol_melee = UnitsInSettlement("S_MidOutpost", cMelee).GetObjList();
		if (ol_ranged.count + ol_melee.count > 0) {
			ol_ranged.SetPlayer(3);
			ol_melee.SetPlayer(3);
			ol_ranged.AddToGroup("Q_MidTemp");
			ol_melee.AddToGroup("Q_MidTemp");
			x = ol_melee.ObjClass(cTAxeman).count;
			h = ol_ranged.ObjClass(cTHuntress).count;
			t = ol_melee.ObjClass(cTTeutonRider).count + ol_ranged.ObjClass(cTTeutonArcher).count + ol_melee.ObjClass(cTTeutonWolf).count;
			m = ol_melee.ObjClass(cTMaceman).count;
			v = ol_melee.ObjClass(cTValkyrie).count;
			EnvWriteInt(1, "QueuedBuild/TAxeman", EnvReadInt(1, "QueuedBuild/TAxeman") + x);
			EnvWriteInt(1, "QueuedBuild/THuntress", EnvReadInt(1, "QueuedBuild/THuntress") + h);
			EnvWriteInt(1, "QueuedBuild/TTeutonRider", EnvReadInt(1, "QueuedBuild/TTeutonRider") + t);
			EnvWriteInt(1, "QueuedBuild/TMaceman", EnvReadInt(1, "QueuedBuild/TMaceman") + m);
			EnvWriteInt(1, "QueuedBuild/TValkyrie", EnvReadInt(1, "QueuedBuild/TValkyrie") + v);
			Sleep(10000);
			View(AreaCenter("A_MidRomanDest6"), false);
			ol_ranged.ClearDead();
			ol_melee.ClearDead();
			j = 1;
			for (i = ol_ranged.count - 1; i >= 0; i -= 1) {
				ol_ranged[i].AsUnit().SetLevel(ol_ranged[i].AsUnit().inherentlevel + 26);
				ol_ranged[i].SetPos(AreaCenter("A_AmbushMidAPos" + j));
				j += 1;
				if (j > 25)
					j = 1;
			}
			j = 1;
			for (i = ol_melee.count - 1; i >= 0; i -= 1) {
				ol_melee[i].AsUnit().SetLevel(ol_melee[i].AsUnit().inherentlevel + 26);
				ol_melee[i].SetPos(AreaCenter("A_AmbushMidIPos" + j));
				j += 1;
				if (j > 12)
					j = 1;
			}
			AttackArea(Q_MidTemp, "A_MidRomanDest7");
			while (true) {
				Sleep(500);
				if (Q_MidTemp.IsEmpty)
					break;
				if (Q_RomansMidHero1.IsEmpty)
					if (Q_RomansMidHero2.IsEmpty)
						if (Q_RomansMidHero3.IsEmpty)
							if (Q_RomansMid1.IsEmpty)
								if (Q_RomansMid2.IsEmpty)
									if (Q_RomansMid3.IsEmpty)
										break;
			}
			if (!Q_MidTemp.IsEmpty) {
				ol_temp = Q_MidTemp.GetObjList();
				ol_temp.SetPlayer(1);
				for (i = ol_temp.count - 1; i >= 0; i -= 1)
					ol_temp[i].AsUnit().SetLevel(ol_temp[i].AsUnit().inherentlevel - (24 + difficulty));
				ol_temp.SetCommand("enter", NO_MidOutpost);
				Q_MidTemp.RemoveFromAllGroups();
			}
			EnvWriteInt(1, "QueuedBuild/TAxeman", MAX(0, EnvReadInt(1, "QueuedBuild/TAxeman") - x));
			EnvWriteInt(1, "QueuedBuild/THuntress", MAX(0, EnvReadInt(1, "QueuedBuild/THuntress") - h));
			EnvWriteInt(1, "QueuedBuild/TTeutonRider", MAX(0, EnvReadInt(1, "QueuedBuild/TTeutonRider") - t));
			EnvWriteInt(1, "QueuedBuild/TMaceman", MAX(0, EnvReadInt(1, "QueuedBuild/TMaceman") - m));
			EnvWriteInt(1, "QueuedBuild/TValkyrie", MAX(0, EnvReadInt(1, "QueuedBuild/TValkyrie") - v));
		}
	}
}