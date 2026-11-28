//void, Obj This, Obj target

Druid this;

this = This.AsDruid();

if (.IsValid)
	if (.IsAlive)
		if (target != this) {
			Unit u;

			u = target.AsUnit();

			if (u.IsValid)
				if (u.IsAlive)
					if (!u.InHolder)
						if (.CanSee(u)) {
							while (!.GotoAttack(u, 5000, false, 0)) {
								if (u.IsDead)
									return;
								if (u.InHolder)
									return;
								if (.InRange(u))
									break;
								if (!.CanSee(u))
									break;
							}

							if (u.IsAlive)
								if (!u.InHolder)
									if (.CanSee(u)) {
										CreateFeedback("Lightning3", u);
										u.PlaySound("Data/Sound Entities/JupiterAnger.xml");
										if (u.AsHero().IsValid)
											u.Damage(40);
										else
											u.Damage(250);
										.Damage(.health);
									}
						}
		}