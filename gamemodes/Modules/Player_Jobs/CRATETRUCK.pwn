// Sistem Crate (Trucker): 1 = Component, 2 = Product, 3 = Fishing Material, 4 = Material
#define MAX_LOAD_BOX	10
#define CRATE_PAY		125	// $1.25 per crate

new const CrateName[5][20] = {"-", "Component", "Product", "Fishing Material", "Material"};
// ambil, antar, ambil, antar, ...
new const Float:CratePos[8][3] = {
	{324.4113, 905.0868, 21.5862}, {797.7953, -616.8799, 16.3359},
	{-50.61, -233.28, 6.76}, {-279.67, -2148.42, 28.54},
	{2843.5730, -1516.8301, 11.2997}, {403.8266, -2088.7598, 7.8359},
	{329.0964, 874.5450, 20.3990}, {-258.54, -2189.92, 28.97}
};

new FishMaterial = 100;
new VehLoadType[MAX_VEHICLES], VehLoadCount[MAX_VEHICLES], VehLoadOwner[MAX_VEHICLES];

InitCrateSystem()
{
	new str[96];
	for(new t = 1; t <= 4; t++)
	{
		new p = (t - 1) * 2;
		format(str, sizeof(str), "[CRATE: %s]\n{FFFFFF}/getcrate", CrateName[t]);
		CreateDynamic3DTextLabel(str, COLOR_YELLOW, CratePos[p][0], CratePos[p][1], CratePos[p][2] + 0.5, 15.0);
		format(str, sizeof(str), "[ANTAR: %s]\n{FFFFFF}/unloadcrate", CrateName[t]);
		CreateDynamic3DTextLabel(str, COLOR_YELLOW, CratePos[p + 1][0], CratePos[p + 1][1], CratePos[p + 1][2] + 0.5, 15.0);
	}
	return 1;
}

IsATruckCrate(vehicleid)
{
	switch(GetVehicleModel(vehicleid))
	{
		case 456, 414, 499, 455: return 1;
	}
	return 0;
}

// Indeks kendaraan pribadi, -1 jika bukan.
GetLoadVehicle(vehicleid)
{
	foreach(new pv : PVehicles)
	{
		if(pvData[pv][cVeh] != vehicleid) continue;
		if(VehLoadOwner[vehicleid] != pvData[pv][cID])
		{
			VehLoadOwner[vehicleid] = pvData[pv][cID];
			VehLoadCount[vehicleid] = pvData[pv][cCrateComponent];
			VehLoadType[vehicleid] = pvData[pv][cCrateComponent] > 0 ? 1 : 0;
		}
		return pv;
	}
	return -1;
}

DropLoad(playerid)
{
	pData[playerid][pCrate] = 0;
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	RemovePlayerAttachedObject(playerid, 9);
}

CMD:getcrate(playerid, params[])
{
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "Kamu bukan Trucker.");
	if(IsPlayerInAnyVehicle(playerid)) return Error(playerid, "Keluar dari kendaraan terlebih dahulu.");
	if(pData[playerid][pCrate] > 0) return Error(playerid, "Kamu masih membawa crate.");
	for(new t = 1; t <= 4; t++)
	{
		new p = (t - 1) * 2;
		if(!IsPlayerInRangeOfPoint(playerid, 4.0, CratePos[p][0], CratePos[p][1], CratePos[p][2])) continue;
		pData[playerid][pCrate] = t;
		SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
		SetPlayerAttachedObject(playerid, 9, 2912, 1, 0.233, 0.359, -0.198, 1.400, 0.000, 0.000, 0.640, 0.625, 0.654);
		Info(playerid, "Kamu membawa crate %s. Muat dengan /loadcrate di belakang truk.", CrateName[t]);
		return 1;
	}
	return Error(playerid, "Kamu tidak di titik pengambilan crate. Cek /gps > My Mission > Lokasi Crate.");
}

CMD:loadcrate(playerid, params[])
{
	new type = pData[playerid][pCrate], vehicleid = GetPVarInt(playerid, "LastVehicleID"), Float:x, Float:y, Float:z;
	if(type < 1 || type > 4) return Error(playerid, "Kamu tidak membawa crate.");
	if(IsPlayerInAnyVehicle(playerid)) return Error(playerid, "Keluar dari kendaraan terlebih dahulu.");
	GetVehicleBoot(vehicleid, x, y, z);
	if(GetPlayerDistanceFromPoint(playerid, x, y, z) > 3.0) return Error(playerid, "Kendaraan terakhirmu terlalu jauh.");
	if(!IsATruckCrate(vehicleid)) return Error(playerid, "Gunakan truk crate.");
	new pv = GetLoadVehicle(vehicleid);
	if(pv == -1) return Error(playerid, "Crate hanya bisa dimuat ke kendaraan pribadi.");
	if(VehLoadCount[vehicleid] > 0 && VehLoadType[vehicleid] != type) return Error(playerid, "Truk sedang membawa crate %s.", CrateName[VehLoadType[vehicleid]]);
	if(VehLoadCount[vehicleid] >= MAX_LOAD_BOX) return Error(playerid, "Truk sudah penuh.");

	VehLoadType[vehicleid] = type;
	VehLoadCount[vehicleid]++;
	if(type == 1) pvData[pv][cCrateComponent] = VehLoadCount[vehicleid];
	DropLoad(playerid);
	Info(playerid, "Crate %s dimuat: %d/%d.", CrateName[type], VehLoadCount[vehicleid], MAX_LOAD_BOX);
	return 1;
}

CMD:unloadcrate(playerid, params[])
{
	new vehicleid = GetPlayerVehicleID(playerid);
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "Kamu bukan Trucker.");
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return Error(playerid, "Kamu harus mengemudikan truk.");
	new pv = GetLoadVehicle(vehicleid);
	if(pv == -1 || VehLoadCount[vehicleid] < 1) return Error(playerid, "Truk ini kosong.");

	new type = VehLoadType[vehicleid], count = VehLoadCount[vehicleid], p = (type - 1) * 2 + 1;
	if(!IsPlayerInRangeOfPoint(playerid, 8.0, CratePos[p][0], CratePos[p][1], CratePos[p][2])) return Error(playerid, "Ini bukan tujuan crate %s.", CrateName[type]);
	switch(type)
	{
		case 1:
		{
			if(Component > 50000) return Error(playerid, "Gudang component penuh.");
			Component += count + 10;
			pvData[pv][cCrateComponent] = 0;
			TextDrawHideForPlayer(playerid, PlayerCrateTD);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][0]);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][1]);
		}
		case 2: Product += count * 10;
		case 3: FishMaterial += count * 10;
		case 4: Material += count * 10;
	}
	Server_Save();

	new str[64];
	format(str, sizeof(str), "Trucker %s x%d", CrateName[type], count);
	AddPlayerSalary(playerid, str, count * CRATE_PAY);
	VehLoadCount[vehicleid] = 0;
	VehLoadType[vehicleid] = 0;
	return 1;
}

CMD:dropcrate(playerid, params[])
{
	if(pData[playerid][pCrate] > 0)
	{
		DropLoad(playerid);
		Info(playerid, "Crate dibuang.");
	}
	return 1;
}

Dialog:CrateGPS(playerid, response, listitem, inputtext[])
{
	if(!response) return 1;
	SetGpsCheckpoint(playerid, CratePos[listitem][0], CratePos[listitem][1], CratePos[listitem][2], 3.5);
	Gps(playerid, "Lokasi crate ditandai.");
	return 1;
}
