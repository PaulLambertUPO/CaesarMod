Sleep(6000);
while (true) {
	ShowAnnouncement("Sacrif", Translatef("Peasants for the ritual: %s1/50", ClassPlayerAreaObjs(cPeasant, 3, "A_SacrificeExtended").count));
	Sleep(2000);
}