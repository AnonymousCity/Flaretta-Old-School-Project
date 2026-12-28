// Hauling 7 rute + Fuel Cargo (restock gas station)
#define TOTAL_ROUTE     7
#define JOB_EXPIRE      (20 * 60 * 1000)
#define FUEL_LOAD       1000
#define FUEL_X          326.57
#define FUEL_Y          857.31
#define FUEL_Z          20.40

enum E_ROUTE
{
	rName[32],
	rModel,
	Float:rX, Float:rY, Float:rZ, Float:rA,
	Float:rDX, Float:rDY, Float:rDZ,
	rPay
};

new const gRoute[TOTAL_ROUTE][E_ROUTE] = {
	{"Ocean Docks Export",  435,  2791.4016, -2494.5452, 14.2522,  89.5366, -2471.2942,   783.0248, 35.1719, 15000},
	{"Ocean Docks Import",  591,  2784.3132, -2456.6299, 14.2415,  89.4938,  -576.2687,  2569.0842, 53.5156, 30000},
	{"Chiliad Depot",       450, -1963.0142, -2436.3079, 31.2311, 226.1548,  1424.8624,  2333.4939, 10.8203, 28000},
	{"Angel Pine",          450, -1863.1541, -1720.5603, 22.3558, 122.1463,  1201.5385,   171.6184, 20.5035, 22000},
	{"Easter Factory",      584, -1053.6145,  -658.6473, 32.6319, 260.6392,  1613.7815,  2236.2046, 10.3787, 24000},
	{"Blueberry",           450,  -459.3511,   -48.3457, 60.5507, 182.7280,  2415.7803, -2470.1309, 13.6300, 20000},
	{"Las Venturas Depot",  450,   847.0450,   921.0422, 13.9579, 201.2555,  -980.1684,  -713.3505, 32.0078, 18000}
};

// nilai 0 = kosong, selain itu playerid + 1 / index + 1
new gRouteOwner[TOTAL_ROUTE];
new gStationOwner[MAX_GSTATION];
new gRouteJob[MAX_PLAYERS];
new gCargoJob[MAX_PLAYERS];
new gJobStage[MAX_PLAYERS]; // 1 = ambil muatan, 2 = antar
new gJobTrailer[MAX_PLAYERS];
new gJobTimer[MAX_PLAYERS];
new gCargoList[MAX_PLAYERS][20];

Trucker_Busy(playerid)
{
	return (gRouteJob[playerid] || gCargoJob[playerid] || pData[playerid][pMission] > -1 || pData[playerid][pHauling] > -1);
}

Job_CanStart(playerid)
{
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) { Error(playerid, "You are not trucker job."); return 0; }
	if(pData[playerid][pDelaytruck] > 0) { Error(playerid, "Anda harus menunggu %d menit lagi.", pData[playerid][pDelaytruck] / 60); return 0; }
	if(Trucker_Busy(playerid)) { Error(playerid, "Anda masih punya mission/hauling aktif."); return 0; }
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || !IsAHaulTruck(GetPlayerVehicleID(playerid))) { Error(playerid, "Anda harus mengemudikan truck hauling."); return 0; }
	return 1;
}

Job_Checkpoint(playerid, Float:x, Float:y, Float:z)
{
	gGpsCP[playerid] = false;
	DisablePlayerRaceCheckpoint(playerid);
	SetPlayerRaceCheckpoint(playerid, 1, x, y, z, x, y, z, 10.0);
	return 1;
}

Job_Release(playerid)
{
	if(!gRouteJob[playerid] && !gCargoJob[playerid]) return 0;
	if(gRouteJob[playerid]) gRouteOwner[gRouteJob[playerid] - 1] = 0;
	if(gCargoJob[playerid]) gStationOwner[gCargoJob[playerid] - 1] = 0;
	gRouteJob[playerid] = 0;
	gCargoJob[playerid] = 0;
	gJobStage[playerid] = 0;
	KillTimer(gJobTimer[playerid]);
	if(IsValidVehicle(gJobTrailer[playerid])) DestroyVehicle(gJobTrailer[playerid]);
	gJobTrailer[playerid] = 0;
	DisablePlayerRaceCheckpoint(playerid);
	return 1;
}

function Job_Expired(playerid)
{
	if(Job_Release(playerid)) Error(playerid, "Waktu pengantaran habis, job dibatalkan.");
	return 1;
}

Haul_Show(playerid)
{
	new list[1024], line[128], status[48];
	strcat(list, "Rute\tGaji\tStatus\n");
	for(new i = 0; i < TOTAL_ROUTE; i++)
	{
		if(gRouteOwner[i]) format(status, sizeof(status), "{FF0000}Already Taken (%s)", pData[gRouteOwner[i] - 1][pName]);
		else status = "{00FF00}Tersedia";
		format(line, sizeof(line), "%s\t%s\t%s\n", gRoute[i][rName], FormatMoney(gRoute[i][rPay]), status);
		strcat(list, line);
	}
	ShowPlayerDialog(playerid, DIALOG_ROUTES, DIALOG_STYLE_TABLIST_HEADERS, "Hauling", list, "Ambil", "Tutup");
	return 1;
}

CMD:hauling(playerid, params[])
{
	if(!strcmp(params, "cancel", true) && !isnull(params))
	{
		if(!Job_Release(playerid)) return Error(playerid, "Tidak ada job aktif.");
		return Info(playerid, "Job dibatalkan.");
	}
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "You are not trucker job.");
	return Haul_Show(playerid);
}

Haul_Take(playerid, route)
{
	if(route < 0 || route >= TOTAL_ROUTE) return 0;
	if(gRouteOwner[route]) return Error(playerid, "Misi hauling already taken.");
	if(!Job_CanStart(playerid)) return 1;

	gRouteOwner[route] = playerid + 1;
	gRouteJob[playerid] = route + 1;
	gJobStage[playerid] = 1;
	gJobTrailer[playerid] = CreateVehicle(gRoute[route][rModel], gRoute[route][rX], gRoute[route][rY], gRoute[route][rZ], gRoute[route][rA], 1, 1, -1);
	gJobTimer[playerid] = SetTimerEx("Job_Expired", JOB_EXPIRE, false, "i", playerid);
	Job_Checkpoint(playerid, gRoute[route][rX], gRoute[route][rY], gRoute[route][rZ]);
	Info(playerid, "Ambil trailer di checkpoint. Gaji rute %s: %s. Batal: /hauling cancel", gRoute[route][rName], FormatMoney(gRoute[route][rPay]));
	return 1;
}

Cargo_Pay(gsid)
{
	new Float:dist = VectorSize(gsData[gsid][gsPosX] - FUEL_X, gsData[gsid][gsPosY] - FUEL_Y, 0.0);
	return 10000 + floatround(dist) * 3;
}

Cargo_Show(playerid)
{
	new list[1600], line[160], status[48], count;
	strcat(list, "Fuel Biz\tStok\tGaji\tStatus\n");
	foreach(new id : GStation)
	{
		if(gsData[id][gsStock] >= 7000 || count >= sizeof(gCargoList[])) continue;
		if(gStationOwner[id]) format(status, sizeof(status), "{FF0000}Already Taken (%s)", pData[gStationOwner[id] - 1][pName]);
		else status = "{00FF00}Tersedia";
		format(line, sizeof(line), "#%d %s\t%d L\t%s\t%s\n", id, GetLocation(gsData[id][gsPosX], gsData[id][gsPosY], gsData[id][gsPosZ]), gsData[id][gsStock], FormatMoney(Cargo_Pay(id)), status);
		strcat(list, line);
		gCargoList[playerid][count++] = id;
	}
	if(!count) return Error(playerid, "Semua fuel biz stoknya masih cukup.");
	for(new i = count; i < sizeof(gCargoList[]); i++) gCargoList[playerid][i] = -1;
	ShowPlayerDialog(playerid, DIALOG_CARGOFUEL, DIALOG_STYLE_TABLIST_HEADERS, "Fuel Cargo", list, "Ambil", "Tutup");
	return 1;
}

CMD:cargo(playerid, params[])
{
	if(!strcmp(params, "cancel", true) && !isnull(params))
	{
		if(!Job_Release(playerid)) return Error(playerid, "Tidak ada job aktif.");
		return Info(playerid, "Job dibatalkan.");
	}
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "You are not trucker job.");
	return Cargo_Show(playerid);
}

Cargo_Take(playerid, listitem)
{
	if(listitem < 0 || listitem >= sizeof(gCargoList[])) return 0;
	new id = gCargoList[playerid][listitem];
	if(id < 0) return 0;
	if(gStationOwner[id]) return Error(playerid, "Misi fuel cargo already taken.");
	if(gsData[id][gsStock] >= 7000) return Error(playerid, "Fuel biz ini sudah di-restock.");
	if(!Job_CanStart(playerid)) return 1;

	gStationOwner[id] = playerid + 1;
	gCargoJob[playerid] = id + 1;
	gJobStage[playerid] = 1;
	gJobTrailer[playerid] = CreateVehicle(584, FUEL_X, FUEL_Y, FUEL_Z, 290.67, 1, 1, -1);
	gJobTimer[playerid] = SetTimerEx("Job_Expired", JOB_EXPIRE, false, "i", playerid);
	Job_Checkpoint(playerid, FUEL_X, FUEL_Y, FUEL_Z);
	Info(playerid, "Ambil tanker di depot fuel. Gaji: %s. Batal: /cargo cancel", FormatMoney(Cargo_Pay(id)));
	return 1;
}

Cargo_Gps(playerid)
{
	if(!gCargoJob[playerid]) return Error(playerid, "You dont have hauling.");
	new id = gCargoJob[playerid] - 1;
	if(gJobStage[playerid] == 1) Job_Checkpoint(playerid, FUEL_X, FUEL_Y, FUEL_Z);
	else Job_Checkpoint(playerid, gsData[id][gsPosX], gsData[id][gsPosY], gsData[id][gsPosZ]);
	return 1;
}

// return 1 jika checkpoint milik job ini
Job_OnCheckpoint(playerid)
{
	if(!gRouteJob[playerid] && !gCargoJob[playerid]) return 0;

	new Float:x, Float:y, Float:z, route = gRouteJob[playerid] - 1, id = gCargoJob[playerid] - 1;
	if(route >= 0)
	{
		if(gJobStage[playerid] == 1) x = gRoute[route][rX], y = gRoute[route][rY], z = gRoute[route][rZ];
		else x = gRoute[route][rDX], y = gRoute[route][rDY], z = gRoute[route][rDZ];
	}
	else
	{
		if(gJobStage[playerid] == 1) x = FUEL_X, y = FUEL_Y, z = FUEL_Z;
		else x = gsData[id][gsPosX], y = gsData[id][gsPosY], z = gsData[id][gsPosZ];
	}
	// checkpoint lain (misal GPS) dibiarkan lewat
	if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z)) return 0;

	new vehicleid = GetPlayerVehicleID(playerid);
	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER || GetVehicleTrailer(vehicleid) != gJobTrailer[playerid])
	{
		Error(playerid, "Pasang trailer job anda, lalu masuk lagi ke checkpoint.");
		return 1;
	}

	if(gJobStage[playerid] == 1)
	{
		if(id >= 0)
		{
			if(GasOil < FUEL_LOAD)
			{
				Error(playerid, "Stok GasOil server kurang dari %d liter.", FUEL_LOAD);
				return 1;
			}
			GasOil -= FUEL_LOAD;
			Job_Checkpoint(playerid, gsData[id][gsPosX], gsData[id][gsPosY], gsData[id][gsPosZ]);
		}
		else Job_Checkpoint(playerid, gRoute[route][rDX], gRoute[route][rDY], gRoute[route][rDZ]);
		gJobStage[playerid] = 2;
		Info(playerid, "Muatan siap, antarkan ke checkpoint tujuan.");
		return 1;
	}

	if(id >= 0)
	{
		new pay = Cargo_Pay(id);
		gsData[id][gsStock] += FUEL_LOAD;
		Server_MinMoney(pay);
		AddPlayerSalary(playerid, "Trucker (Fuel Cargo)", pay);
		GStation_Refresh(id);
		GStation_Save(id);
	}
	else AddPlayerSalary(playerid, "Trucker (Hauling)", gRoute[route][rPay]);

	DetachTrailerFromVehicle(vehicleid);
	Job_Release(playerid);
	pData[playerid][pDelaytruck] = 1800;
	pData[playerid][pSkillsTruck] += randomex(5, 10);
	return 1;
}
