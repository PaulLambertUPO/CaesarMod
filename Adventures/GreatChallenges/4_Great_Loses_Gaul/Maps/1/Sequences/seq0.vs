ObjList ol;
Building bld;
int i;

SetGlobalBloodlust(false);//bloodlust is bugged and its effect is kept active even in other games if the current one is quit before the ritual ends

DiplCeaseFire(1, 2, true);
DiplCeaseFire(2, 1, true);

DiplShareView(1, 2, true);
DiplShareView(2, 1, true);

DiplShareSupport(1, 2, true);
DiplShareSupport(2, 1, true);

EnvWriteInt("/En_MaxWaves", 16 + GetDifficulty() * 4);
EnvWriteInt("/En_CurrentWave", 0);
EnvWriteInt("/En_FinalWave", 0);
EnvWriteInt("/En_End", 0);
for (i = 1; i <= 8; i += 1)
	EnvWriteInt("/En_AttackCorridor" + i, 0);

_PlaceEx(cWatchEye, 6224, 712, 1);
_PlaceEx(cWatchEye, 4817, 3585, 1);
_PlaceEx(cWatchEye, 4903, 6119, 1);
_PlaceEx(cWatchEye, 5963, 8277, 1);
_PlaceEx(cWatchEye, 7692, 8665, 1);
_PlaceEx(cWatchEye, 10000, 9090, 1);
_PlaceEx(cWatchEye, 10987, 12929, 1);
_PlaceEx(cWatchEye, 13447, 12112, 1);
_PlaceEx(cWatchEye, 15171, 12958, 1);

SetShortcutSel(1, 1, G_Vercingetorix.GetObjList());

NO_Doomed.obj.AsHero().SetAutocast(true);

G_GergoviaDefenders.SetCommand("stand_position");
G_CorridorDefenders.SetCommand("stand_position");

ol = Union(G_Chieftains, G_GergoviaDefenders).GetObjList();
for (i = ol.count - 1; i >= 0; i -= 1) {
	ol[i].AddItem("Bear teeth amulet");
	ol[i].AddItem("Belt of might");
	ol[i].AddItem("Herb amulet of luck");
}

bld = NO_Gergovia.obj.AsBuilding();

NO_Village1.SetCommand("tribute", bld);
for (i = 2; i <= 5; i += 1)
	GetNamedObj("NO_Village" + i).SetCommand("tribute", NO_Village1);

bld.Research("Gaul Horseman");
bld.Research("Gaul Exceptional Horseshoes");
bld.Research("Strengthen Stronghold Defences I");
bld.Research("Strengthen Stronghold Defences II");
bld.Research("Fights");
bld.Research("Trident Warrior Exp1");
bld.Research("Trident Warrior Exp2");
bld.Research("Trident Warrior Exp3");
bld.Research("Ritual Chamber");
bld.Research("Ghoul Summoning");

NO_Arena.obj.CmdDisable("Hire Keltill");
NO_Arena.obj.CmdDisable("Hire Larax");

gergovia_stonehenge.obj.CmdDisable("sacrifice");
gergovia_stonehenge.obj.CmdDisable("gold_rain");
gergovia_stonehenge.obj.CmdDisable("starvation");
gergovia_stonehenge.obj.CmdDisable("earthquake");
gergovia_stonehenge.obj.CmdDisable("uprising");
gergovia_stonehenge.obj.CmdDisable("teuton_horde");