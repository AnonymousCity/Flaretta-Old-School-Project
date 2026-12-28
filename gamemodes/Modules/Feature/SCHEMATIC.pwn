// Sistem Schematic (terpisah dari ARMS_DEALER.pwn)
// Tipe: 0 Pistol, 1 SG, 2 SMG, 3 AK. Disimpan di bit 8-11 pada exSchem.
new const gTypeName[4][8] = {"Pistol", "SG", "SMG", "AK"};
new const gSchemPrice[4] = {5000, 7500, 15000, 25000}; // $50, $75, $150, $250
new const gSchemLegacy[4] = {0x07, 0x08, 0x20, 0x40};      // schematic lama per senjata tetap berlaku

HasSchematic(playerid, type)
{
	return (gExtra[playerid][exSchem] & ((1 << (8 + type)) | gSchemLegacy[type])) != 0;
}

CMD:buyschematic(playerid, params[])
{
	if(!Arms_CanCraft(playerid)) return 1;

	new list[256], line[64];
	strcat(list, "Schematic\tHarga\tStatus\n");
	for(new t = 0; t < 4; t++)
	{
		format(line, sizeof(line), "Schematic %s\t%s\t", gTypeName[t], FormatMoney(gSchemPrice[t]));
		strcat(list, line);
		if(HasSchematic(playerid, t)) strcat(list, "Punya\n");
		else strcat(list, "Belum\n");
	}
	ShowPlayerDialog(playerid, DIALOG_BUYSCHEM, DIALOG_STYLE_TABLIST_HEADERS, "Buy Schematic", list, "Beli", "Batal");
	return 1;
}

Arms_OnSchematic(playerid, t)
{
	if(t < 0 || t >= 4 || !Arms_CanCraft(playerid)) return 1;
	if(HasSchematic(playerid, t)) return Error(playerid, "Anda sudah punya Schematic %s.", gTypeName[t]);
	if(pData[playerid][pMoney] < gSchemPrice[t]) return Error(playerid, "Uang tidak cukup! (Butuh: %s)", FormatMoney(gSchemPrice[t]));
	GivePlayerMoneyEx(playerid, -gSchemPrice[t]);
	Server_AddMoney(gSchemPrice[t]);
	gExtra[playerid][exSchem] |= (1 << (8 + t));
	Extra_Save(playerid);
	Info(playerid, "Anda membeli Schematic %s.", gTypeName[t]);
	return 1;
}

CMD:giveschematic(playerid, params[])
{
	if(pData[playerid][pAdmin] < 5) return Error(playerid, "Anda bukan admin level 5.");
	new otherid, typename[8], t = -1;
	if(sscanf(params, "us[8]", otherid, typename)) return Usage(playerid, "/giveschematic [id] [pistol/sg/smg/ak]");
	for(new x = 0; x < 4; x++) if(!strcmp(typename, gTypeName[x], true)) t = x;
	if(t == -1 || !IsPlayerConnected(otherid) || !gExtraLoaded[otherid]) return Error(playerid, "Player/tipe tidak valid.");
	gExtra[otherid][exSchem] |= (1 << (8 + t));
	Extra_Save(otherid);
	Info(playerid, "Schematic %s diberikan.", gTypeName[t]);
	return 1;
}
