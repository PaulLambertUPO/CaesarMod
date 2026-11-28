//void, Obj This, point pt

Hero this;

this = This.AsHero();

if (.IsValid)
	if (.IsAlive) {
		ObjList h_army;
		Obj o;
		point pt_dir;
		int i;
		bool ai_mainly_ranged_army;

		.FormSetupAndMoveTo(pt, 0, 0, true);

		for (i = 0; i < 3; i += 1) {
			if (.IsArmyOutside)
				break;
			.FormKeepMoving(500);
		}

		while (true) {
			if (.IsEnemyInSquadSight) {
				if (.AI) {//this part is thought to help AI heroes invading through gates (British ones in particular)
					h_army = .army;
					h_army.Add(this);
					ai_mainly_ranged_army = .IsRanged + h_army.ObjClass("Ranged").count > h_army.count / 2;
					for (i = h_army.count - 1; i >= 0; i -= 1) {
						o = h_army[i];
						if (o.IsAlive) {
							o = o.AsUnit().BestTargetInSquadSightMisZeroDamage;
							if (o.IsAlive) {
								if (o.IsSentry) {
									if (ai_mainly_ranged_army) {
										.AddCommand(true, "advance", pt);
										.AddCommand(true, "engage");
										Sleep(30);//prevent possible loops with other commands
										return;
									}
								}
								else {
									.AddCommand(true, "advance", pt);
									.AddCommand(true, "engage");
									Sleep(30);//prevent possible loops with other commands
									return;
								}
							}
						}
					}
				}
				else {
					if (.BestTargetInSquadSightMisZeroDamage.IsAlive) {
						.AddCommand(true, "advance", pt);
						.AddCommand(true, "engage");
						Sleep(30);//prevent possible loops with other commands
						return;
					}
					h_army = .army;
					for (i = h_army.count - 1; i >= 0; i -= 1) {
						o = h_army[i];
						if (o.IsAlive)
							if (o.AsUnit().BestTargetInSquadSightMisZeroDamage.IsAlive) {
								.AddCommand(true, "advance", pt);
								.AddCommand(true, "engage");
								Sleep(30);//prevent possible loops with other commands
								return;
							}
					}
				}
			}
			if (!.HasPath)
				break;
			.FormKeepMoving(1000);
		}

		pt_dir = .GetFinalPartyOrientation() - Point(1024, 1024);

		if (pt_dir.x != 0)
			.Face(.pos + pt_dir);
		else if (pt_dir.y != 0)
			.Face(.pos + pt_dir);
	}

Sleep(30);//prevent possible loops with other commands