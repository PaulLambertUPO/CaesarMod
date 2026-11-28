//void, Obj This

Hero this;

this = This.AsHero();

if (.IsValid)
	if (.IsAlive)
		if (!.InHolder) {
			ObjList h_army;
			Obj o, target;
			point pt_ai_start;
			int i;
			bool melee, no_enemy_to_fight, is_ai = false;

			Sleep(rand(151));//avoid "thundering herd" for multiple units that start the command simultaneously

			melee = !.IsRanged;

			if (.AI) {
				is_ai = true;
				pt_ai_start = .pos;
			}

			{
				str cmd;

				h_army = .army;
				for (i = h_army.count - 1; i >= 0; i -= 1) {
					o = h_army[i];
					if (o.IsAlive) {
						cmd = o.command;
						if (cmd != "engage")
							if (cmd != "attack")
								if (cmd != "engage_unit_type_exclusive")
									if (cmd != "attack_unit_type_exclusive")
										o.SetCommand("engage");
					}
				}
			}

			while (.IsEnemyInSquadSight) {
				target = .BestTargetInSquadSight;
				no_enemy_to_fight = !.IsValidTarget(target);
				h_army = .army;
				for (i = h_army.count - 1; i >= 0; i -= 1) {
					o = h_army[i];
					if (o.IsAlive) {
						if (o.command == "idle")
							o.SetCommand("engage");
						if (no_enemy_to_fight) {
							target = o.AsUnit().BestTargetInSquadSight;
							if (target.IsAlive)
								no_enemy_to_fight = false;
						}
					}
				}
				if (no_enemy_to_fight)
					break;

				while (.IsValidTarget(target)) {
					if (.GotoAttack(target, 1500, true, 15000))
						if (.IsValidTarget(target))
							if (target.AsCatapult().IsValid) {
								while (.Attack(target))
									if (melee)
										if (.HasSpecial(trample))
											target.Damage(.damage);
							}
							else
								while (.Attack(target))
									;
					if (is_ai)
						if (rand(3) == 0)
							if (.DistTo(pt_ai_start) >= 1600) {//avoid chasing enemies for extremely long distances
								.AddCommand(true, "move", (.pos + pt_ai_start) / 2);
								Sleep(30);//prevent possible loops with other commands
								return;
							}
					target = .BestTargetInSquadSight;
				}

				if (.Stop(500))
					Sleep(500);
			}
		}

Sleep(30);//prevent possible loops with other commands