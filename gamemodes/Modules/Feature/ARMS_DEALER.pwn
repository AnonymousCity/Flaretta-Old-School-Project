//291.35, -106.30, 1001.51
#define JOB_ARMSDEALER 14

enum E_CRAFT
{
	cName[20],
	cWeapon,
	cMaterial,
	cType // -1 = tidak dijual lagi
};

new const gCraft[TOTAL_CRAFT][E_CRAFT] = {
	{"Silenced Pistol", 23, 350, 0},
	{"Colt45 9mm",      22, 400, 0},
	{"Desert Eagle",    24, 600, 0},
	{"Shotgun",         25, 500, 1},
	{"Rifle",           33, 600, -1},
	{"MP5",             29, 1800, 2},
	{"AK-47",           30, 2500, 3}
};

// material per 1 clip (30 ammo): Pistol, SG, SMG, AK. Surplus = setengahnya
new const gClipCost[4] = {50, 75, 150, 250};

CraftFromList(listitem)
{
	new n;
	for(new i = 0; i < TOTAL_CRAFT; i++)
	{
		if(gCraft[i][cType] == -1) continue;
		if(n++ == listitem) return i;
	}
	return -1;
}

CreateArmsPoint()
{
	//JOBS
	new strings[200];
	CreateDynamicPickup(1239, 23, 291.35, -106.30, 1001.51, -1, -1, -1, 50);
	format(strings, sizeof(strings), "{7fffd4}[Arms Dealer]\n{FFFFFF}/getjob /accept job\n/buyschematic /creategun /createammo\n/weap clipammo");
	CreateDynamic3DTextLabel(strings, COLOR_GREY, 291.35, -106.30, 1001.51, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //
}

Arms_CanCraft(playerid)
{
	if(pData[playerid][pJob] != JOB_ARMSDEALER && pData[playerid][pJob2] != JOB_ARMSDEALER) { Error(playerid, "Kamu bukan Arms Dealer!"); return 0; }
	if(pData[playerid][pFaction] != 0) { Error(playerid, "Anggota faction tidak bisa melakukan ini!"); return 0; }
	if(!IsPlayerInRangeOfPoint(playerid, 3.5, 291.35, -106.30, 1001.51)) { Error(playerid, "Kamu harus diblackmarket!"); return 0; }
	if(!gExtraLoaded[playerid]) { Error(playerid, "Data belum dimuat."); return 0; }
	if(pData[playerid][pArmsDealerStatus] == 1 || pData[playerid][pActivityTime] > 0) { Error(playerid, "Anda masih memiliki activity progress!"); return 0; }
	return 1;
}

Arms_ShowList(playerid, dialogid)
{
	new list[600], line[96];
	strcat(list, "Senjata\tMaterial\tSchematic\n");
	for(new i = 0; i < TOTAL_CRAFT; i++)
	{
		if(gCraft[i][cType] == -1) continue;
		format(line, sizeof(line), "%s\t%d\t%s %s\n", gCraft[i][cName], gCraft[i][cMaterial], gTypeName[gCraft[i][cType]],
			HasSchematic(playerid, gCraft[i][cType]) ? ("(Punya)") : ("(Belum)"));
		strcat(list, line);
	}
	ShowPlayerDialog(playerid, dialogid, DIALOG_STYLE_TABLIST_HEADERS, "Create Gun", list, "Buat", "Batal");
	return 1;
}

CMD:creategun(playerid, params[])
{
	if(!Arms_CanCraft(playerid)) return 1;
	return Arms_ShowList(playerid, DIALOG_ARMS_GUN);
}

Arms_Start(playerid, kind, index, time)
{
	pData[playerid][pArmsDealerStatus] = 1;
	TogglePlayerControllable(playerid, 0);
	ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 1, 0, 0, 0, 0, 1);
	PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Creating...");
	PlayerTextDrawShow(playerid, ActiveTD[playerid]);
	pData[playerid][pArmsDealer] = SetTimerEx("Arms_Finish", time, false, "iiii", playerid, pData[playerid][pID], kind, index);
	return 1;
}

Arms_OnGun(playerid, listitem)
{
	new i = CraftFromList(listitem);
	if(i == -1 || !Arms_CanCraft(playerid)) return 1;
	if(!HasSchematic(playerid, gCraft[i][cType])) return Error(playerid, "Butuh Schematic %s. /buyschematic", gTypeName[gCraft[i][cType]]);
	if(pData[playerid][pMaterial] < gCraft[i][cMaterial]) return Error(playerid, "Material tidak cukup! (Butuh: %d)", gCraft[i][cMaterial]);
	if(gExtra[playerid][exBag][i] >= MAX_ILEGAL) return Error(playerid, "Maksimal %d per senjata.", MAX_ILEGAL);
	pData[playerid][pMaterial] -= gCraft[i][cMaterial];
	return Arms_Start(playerid, 0, i, 10000);
}

CMD:createammo(playerid, params[])
{
	if(!Arms_CanCraft(playerid)) return 1;
	if(!gClipLoaded[playerid]) return Error(playerid, "Data clip belum dimuat.");
	new list[512], line[64];
	strcat(list, "Clip (30 ammo)\tMaterial\tPunya\n");
	for(new k = 0; k < 8; k++)
	{
		format(line, sizeof(line), "%s %s\t%d\t%d\n", gTypeName[k / 2], (k % 2) ? ("Surplus") : ("Biasa"), (k % 2) ? gClipCost[k / 2] / 2 : gClipCost[k / 2], gClips[playerid][k]);
		strcat(list, line);
	}
	ShowPlayerDialog(playerid, DIALOG_CLIP, DIALOG_STYLE_TABLIST_HEADERS, "Create Ammo Clip", list, "Buat", "Batal");
	return 1;
}

Arms_OnClip(playerid, k)
{
	if(k < 0 || k >= 8 || !Arms_CanCraft(playerid) || !gClipLoaded[playerid]) return 1;
	if(gClips[playerid][k] >= MAX_CLIPS) return Error(playerid, "Maksimal %d clip per jenis.", MAX_CLIPS);
	new cost = (k % 2) ? gClipCost[k / 2] / 2 : gClipCost[k / 2];
	if(pData[playerid][pMaterial] < cost) return Error(playerid, "Material tidak cukup! (Butuh: %d)", cost);
	pData[playerid][pMaterial] -= cost;
	return Arms_Start(playerid, 1, k, 5000);
}

// Tipe senjata yang sedang dipegang, -1 jika tidak didukung
HeldCraftType(weaponid)
{
	if(weaponid == 28) return 2; // Micro Uzi lama tetap bisa diisi clip SMG
	for(new i = 0; i < TOTAL_CRAFT; i++) if(gCraft[i][cWeapon] == weaponid) return gCraft[i][cType];
	return -1;
}

CMD:weap(playerid, params[])
{
	new action[12], kind[10];
	if(sscanf(params, "s[12]S()[10]", action, kind) || strcmp(action, "clipammo", true)) return Usage(playerid, "/weap clipammo [biasa/surplus]");
	if(!gClipLoaded[playerid]) return Error(playerid, "Data clip belum dimuat.");
	if(pData[playerid][pInjured]) return Error(playerid, "Anda sedang pingsan.");

	UpdateWeapons(playerid);
	new weaponid = GetPlayerWeaponEx(playerid), type = HeldCraftType(weaponid);
	if(type == -1) return Error(playerid, "Pegang senjata (Pistol, SG, SMG, atau AK) yang ingin diisi.");

	new slot = g_aWeaponSlots[weaponid], ammo = pData[playerid][pAmmo][slot];
	new current = (gSurplus[playerid] >> slot) & 1, use = current;
	if(!strcmp(kind, "biasa", true) && !isnull(kind)) use = AMMO_BIASA;
	else if(!strcmp(kind, "surplus", true) && !isnull(kind)) use = AMMO_SURPLUS;
	else if(ammo <= 0 && gClips[playerid][type * 2 + current] < 1) use = !current;

	if(use == AMMO_SURPLUS && pData[playerid][pFamily] == -1) return Error(playerid, "Ammo surplus khusus anggota family. Warga hanya bisa memakai peluru biasa.");

	if(use != current && ammo > 0) return Error(playerid, "Habiskan ammo lama dulu sebelum ganti jenis ammo.");
	new k = type * 2 + use;
	if(gClips[playerid][k] < 1) return Error(playerid, "Anda tidak punya clip %s yang sesuai.", gTypeName[type]);
	if(ammo >= MAX_AMMO) return Error(playerid, "Ammo sudah penuh (%d).", MAX_AMMO);

	gClips[playerid][k]--;
	GivePlayerWeaponEx(playerid, weaponid, CLIP_SIZE);
	if(use == AMMO_SURPLUS) gSurplus[playerid] |= (1 << slot);
	Clips_Save(playerid);
	Extra_Save(playerid);
	Info(playerid, "Clip %s dipakai (+%d ammo). Sisa clip: %d.", gTypeName[type], CLIP_SIZE, gClips[playerid][k]);
	return 1;
}

CMD:giveclip(playerid, params[])
{
	new otherid, typename[8], kind[10], amount;
	if(sscanf(params, "us[8]s[10]d", otherid, typename, kind, amount)) return Usage(playerid, "/giveclip [id] [pistol/sg/smg/ak] [biasa/surplus] [jumlah]");
	if(otherid == playerid || !IsPlayerConnected(otherid) || !NearPlayer(playerid, otherid, 4.0)) return Error(playerid, "Player tidak dekat.");
	if(!gClipLoaded[playerid] || !gClipLoaded[otherid]) return Error(playerid, "Data belum dimuat.");
	new t = -1;
	for(new x = 0; x < 4; x++) if(!strcmp(typename, gTypeName[x], true)) t = x;
	if(t == -1 || (strcmp(kind, "biasa", true) && strcmp(kind, "surplus", true))) return Error(playerid, "Tipe atau jenis clip salah.");
	new k = t * 2 + (!strcmp(kind, "surplus", true) ? AMMO_SURPLUS : AMMO_BIASA);
	if(amount < 1 || amount > gClips[playerid][k] || gClips[otherid][k] + amount > MAX_CLIPS) return Error(playerid, "Clip tidak cukup atau penerima penuh.");
	gClips[playerid][k] -= amount;
	gClips[otherid][k] += amount;
	Clips_Save(playerid);
	Clips_Save(otherid);
	Info(playerid, "Anda memberi %d clip %s ke %s.", amount, gTypeName[t], ReturnName(otherid));
	Info(otherid, "%s memberi anda %d clip %s.", ReturnName(playerid), amount, gTypeName[t]);
	return 1;
}

CMD:takegun(playerid, params[])
{
	if(!gExtraLoaded[playerid]) return Error(playerid, "Data belum dimuat.");
	if(pData[playerid][pInjured]) return Error(playerid, "Anda sedang pingsan.");
	new i = strval(params) - 1;
	if(isnull(params) || i < 0 || i >= TOTAL_CRAFT) return Usage(playerid, "/takegun [nomor di /gunbag]");
	if(gExtra[playerid][exBag][i] < 1) return Error(playerid, "Anda tidak punya %s.", gCraft[i][cName]);
	UpdateWeapons(playerid);
	new weaponid = gCraft[i][cWeapon], slot = g_aWeaponSlots[weaponid];
	if(pData[playerid][pGuns][slot]) return Error(playerid, "Slot senjata ini masih terisi.");
	gExtra[playerid][exBag][i]--;
	pData[playerid][pAmmo][slot] = 0;
	GivePlayerWeaponEx(playerid, weaponid, 0);
	Extra_Save(playerid);
	Info(playerid, "%s diambil. Isi dengan /weap clipammo.", gCraft[i][cName]);
	return 1;
}

function Arms_Finish(playerid, pid, kind, index)
{
	if(!IsPlayerConnected(playerid) || pData[playerid][pID] != pid) return 0;
	if(pData[playerid][pArmsDealerStatus] != 1) return 0;
	pData[playerid][pArmsDealerStatus] = 0;
	TogglePlayerControllable(playerid, 1);
	ClearAnimations(playerid);
	PlayerTextDrawHide(playerid, ActiveTD[playerid]);
	pData[playerid][pEnergy] -= 3;

	if(kind == 0)
	{
		gExtra[playerid][exBag][index]++;
		Info(playerid, "%s jadi (tanpa ammo), tersimpan di /gunbag.", gCraft[index][cName]);
	}
	else
	{
		gClips[playerid][index]++;
		Clips_Save(playerid);
		Info(playerid, "Clip %s %s jadi. Pakai dengan /weap clipammo.", gTypeName[index / 2], (index % 2) ? ("Surplus") : ("Biasa"));
	}
	Extra_Save(playerid);
	return 1;
}

CMD:gunbag(playerid, params[])
{
	new list[700], line[64];
	for(new i = 0; i < TOTAL_CRAFT; i++)
	{
		format(line, sizeof(line), "%d. %s: %d\n", i + 1, gCraft[i][cName], gExtra[playerid][exBag][i]);
		strcat(list, line);
	}
	format(line, sizeof(line), "\nAmmo biasa: %d\nAmmo surplus: %d", gExtra[playerid][exAmmo][AMMO_BIASA], gExtra[playerid][exAmmo][AMMO_SURPLUS]);
	strcat(list, line);
	for(new k = 0; k < 8; k++)
	{
		if(!gClips[playerid][k]) continue;
		format(line, sizeof(line), "\nClip %s %s: %d", gTypeName[k / 2], (k % 2) ? ("Surplus") : ("Biasa"), gClips[playerid][k]);
		strcat(list, line);
	}
	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "Gun Bag", list, "Tutup", "");
	return 1;
}

CMD:loadgun(playerid, params[])
{
	new num, typename[10], amount, type;
	if(sscanf(params, "ds[10]d", num, typename, amount)) return Usage(playerid, "/loadgun [nomor di /gunbag] [biasa/surplus] [jumlah]");
	if(!gExtraLoaded[playerid]) return Error(playerid, "Data belum dimuat.");
	if(num < 1 || num > TOTAL_CRAFT) return Error(playerid, "Nomor senjata 1-%d.", TOTAL_CRAFT);
	if(!strcmp(typename, "biasa", true)) type = AMMO_BIASA;
	else if(!strcmp(typename, "surplus", true)) type = AMMO_SURPLUS;
	else return Error(playerid, "Tipe ammo: biasa atau surplus.");
	if(type == AMMO_SURPLUS && pData[playerid][pFamily] == -1) return Error(playerid, "Ammo surplus khusus anggota family.");
	if(amount < 1 || amount > gExtra[playerid][exAmmo][type]) return Error(playerid, "Ammo %s anda tidak cukup.", typename);

	UpdateWeapons(playerid);
	new i = num - 1, weaponid = gCraft[i][cWeapon], slot = g_aWeaponSlots[weaponid];
	new bool:held = (pData[playerid][pGuns][slot] == weaponid);
	if(!held)
	{
		if(pData[playerid][pGuns][slot]) return Error(playerid, "Slot senjata ini terisi senjata lain.");
		if(gExtra[playerid][exBag][i] < 1) return Error(playerid, "Anda tidak punya %s.", gCraft[i][cName]);
		pData[playerid][pAmmo][slot] = 0;
	}
	else if(((gSurplus[playerid] >> slot) & 1) != type) return Error(playerid, "Tipe ammo berbeda, /unloadgun dulu.");
	if(pData[playerid][pAmmo][slot] + amount > MAX_AMMO) return Error(playerid, "Maksimal ammo %d.", MAX_AMMO);

	if(!held) gExtra[playerid][exBag][i]--;
	gExtra[playerid][exAmmo][type] -= amount;
	GivePlayerWeaponEx(playerid, weaponid, amount);
	if(type == AMMO_SURPLUS) gSurplus[playerid] |= (1 << slot);
	Extra_Save(playerid);
	Info(playerid, "%s diisi %d ammo %s.", gCraft[i][cName], amount, typename);
	return 1;
}

CMD:unloadgun(playerid, params[])
{
	if(!gExtraLoaded[playerid]) return Error(playerid, "Data belum dimuat.");
	if(pData[playerid][pFaction] != 0) return Error(playerid, "Senjata faction tidak bisa disimpan.");
	UpdateWeapons(playerid);
	new weaponid = GetPlayerWeaponEx(playerid), i = -1;
	for(new x = 0; x < TOTAL_CRAFT; x++) if(gCraft[x][cWeapon] == weaponid) i = x;
	if(i == -1) return Error(playerid, "Pegang senjata yang ingin disimpan.");

	new slot = g_aWeaponSlots[weaponid], type = (gSurplus[playerid] >> slot) & 1;
	new ammo = pData[playerid][pAmmo][slot];
	// ammo yang melebihi kapasitas tas akan hilang, jadi tolak
	if(gExtra[playerid][exAmmo][type] + ammo > MAX_AMMO) return Error(playerid, "Tas ammo tidak muat (maks %d).", MAX_AMMO);
	if(gExtra[playerid][exBag][i] >= MAX_ILEGAL) return Error(playerid, "Maksimal %d per senjata.", MAX_ILEGAL);
	gExtra[playerid][exAmmo][type] += ammo;
	gExtra[playerid][exBag][i]++;
	gSurplus[playerid] &= ~(1 << slot);
	ResetWeapon(playerid, weaponid);
	Extra_Save(playerid);
	Info(playerid, "%s disimpan ke gun bag.", gCraft[i][cName]);
	return 1;
}

CMD:givebag(playerid, params[])
{
	new otherid, item[10], amount;
	if(sscanf(params, "us[10]d", otherid, item, amount)) return Usage(playerid, "/givebag [id] [nomor senjata/biasa/surplus] [jumlah]");
	if(otherid == playerid || !IsPlayerConnected(otherid) || !NearPlayer(playerid, otherid, 4.0)) return Error(playerid, "Player tidak dekat.");
	if(!gExtraLoaded[playerid] || !gExtraLoaded[otherid]) return Error(playerid, "Data belum dimuat.");
	if(amount < 1) return Error(playerid, "Jumlah tidak valid.");

	if(!strcmp(item, "biasa", true) || !strcmp(item, "surplus", true))
	{
		new type = !strcmp(item, "surplus", true) ? AMMO_SURPLUS : AMMO_BIASA;
		if(amount > gExtra[playerid][exAmmo][type] || gExtra[otherid][exAmmo][type] + amount > MAX_AMMO) return Error(playerid, "Ammo tidak cukup atau penerima penuh.");
		gExtra[playerid][exAmmo][type] -= amount;
		gExtra[otherid][exAmmo][type] += amount;
	}
	else
	{
		new i = strval(item) - 1;
		if(i < 0 || i >= TOTAL_CRAFT || amount > gExtra[playerid][exBag][i]) return Error(playerid, "Senjata tidak cukup.");
		if(gExtra[otherid][exBag][i] + amount > MAX_ILEGAL) return Error(playerid, "Penerima maksimal %d per senjata.", MAX_ILEGAL);
		gExtra[playerid][exBag][i] -= amount;
		gExtra[otherid][exBag][i] += amount;
	}
	Extra_Save(playerid);
	Extra_Save(otherid);
	Info(playerid, "Barang diberikan ke %s.", ReturnName(otherid));
	Info(otherid, "%s memberi anda barang, cek /gunbag.", ReturnName(playerid));
	return 1;
}
