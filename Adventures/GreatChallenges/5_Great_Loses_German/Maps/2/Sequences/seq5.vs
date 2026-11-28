ObjList ol_ranged, ol_melee, ol_temp;
int difficulty, i, j, x, h, t, m, v;

difficulty = GetDifficulty();

while (Q_FinalWave.IsEmpty) {
	if (WaitQueryCountBetween(Intersect(AreaObjs("A_DownRomanDest7", cMilitary), Q_SpawnInvaders), 1, -1, 1000)) {
		ol_ranged = UnitsInSettlement("S_DownOutpost", cRanged).GetObjList();
		ol_melee = UnitsInSettlement("S_DownOutpost", cMelee).GetObjList();
		if (ol_ranged.count + ol_melee.count > 0) {
			ol_ranged.SetPlayer(3);
			ol_melee.SetPlayer(3);
			ol_ranged.AddToGroup("Q_DownTemp");
			ol_melee.AddToGroup("Q_DownTemp");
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
			View(AreaCenter("A_DownRomanDest6"), false);
			ol_ranged.ClearDead();
			ol_melee.ClearDead();
			j = 1;
			for (i = ol_ranged.count - 1; i >= 0; i -= 1) {
				ol_ranged[i].AsUnit().SetLevel(ol_ranged[i].AsUnit().inherentlevel + 26);
				ol_ranged[i].SetPos(AreaCenter("A_AmbushDownAPos" + j));
				j += 1;
				if (j > 25)
					j = 1;
			}
			j = 1;
			for (i = ol_melee.count - 1; i >= 0; i -= 1) {
				ol_melee[i].AsUnit().SetLevel(ol_melee[i].AsUnit().inherentlevel + 26);
				ol_melee[i].SetPos(AreaCenter("A_AmbushDownIPos" + j));
				j += 1;
				if (j > 14)
					j = 1;
			}
			AttackArea(Q_DownTemp, "A_DownRomanDest7");
			while (true) {
				Sleep(500);
				if (Q_DownTemp.IsEmpty)
					break;
				if (Q_RomansDownHero1.IsEmpty)
					if (Q_RomansDownHero2.IsEmpty)
						if (Q_RomansDownHero3.IsEmpty)
							if (Q_RomansDown1.IsEmpty)
								if (Q_RomansDown2.IsEmpty)
									if (Q_RomansDown3.IsEmpty)
										break;
			}
			if (!Q_DownTemp.IsEmpty) {
				ol_temp = Q_DownTemp.GetObjList();
				ol_temp.SetPlayer(1);
				for (i = ol_temp.count - 1; i >= 0; i -= 1)
					ol_temp[i].AsUnit().SetLevel(ol_temp[i].AsUnit().inherentlevel - (24 + difficulty));
				ol_temp.SetCommand("enter", NO_DownOutpost);
				Q_DownTemp.RemoveFromAllGroups();
			}
			EnvWriteInt(1, "QueuedBuild/TAxeman", MAX(0, EnvReadInt(1, "QueuedBuild/TAxeman") - x));
			EnvWriteInt(1, "QueuedBuild/THuntress", MAX(0, EnvReadInt(1, "QueuedBuild/THuntress") - h));
			EnvWriteInt(1, "QueuedBuild/TTeutonRider", MAX(0, EnvReadInt(1, "QueuedBuild/TTeutonRider") - t));
			EnvWriteInt(1, "QueuedBuild/TMaceman", MAX(0, EnvReadInt(1, "QueuedBuild/TMaceman") - m));
			EnvWriteInt(1, "QueuedBuild/TValkyrie", MAX(0, EnvReadInt(1, "QueuedBuild/TValkyrie") - v));
		}
	}
}