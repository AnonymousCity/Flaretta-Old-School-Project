#include <YSI\y_hooks>

#define MAX_DEER 15
#define STATUS_TERTEMBAK     0
#define STATUS_TERSEDIA     1
#define STATUS_RESPAWN     2

enum E_DEER
{
	DeerID,
	DeerObj,
	DeerStatus,
	Float:DeerX,
	Float:DeerY,
	Float:DeerZ,
	Text3D:DeerText,
	DeerRespawnTimer,
	DeerRespawnTick
};

new DeerData[MAX_DEER][E_DEER],
Iterator:Deers<MAX_DEER>;

LoadPointHunt()
{
	new strings[256];
	CreateDynamicPickup(1239, 23, 1421.2810,271.1791,19.5547, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[JOB HUNT]\n{ffffff}Jadilah Pekerja Pemburu Rusa disini\n{7fffd4}/getjobhunt");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, 1421.2810,271.1791,19.5547, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);

	CreateDynamicPickup(1239, 23, -418.7068,-1759.4836,6.2188, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[JOB HUNT]\n{ffffff}Gunakan {FFFF00}/selldeer {FFFFFF}- Untuk menjual daging rusa\n{FFFF00}$50.00/50 daging");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, -418.7068,-1759.4836,6.2188, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
}

CMD:selldeer(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, -418.7068,-1759.4836,6.2188))
		return Error(playerid, "Anda tidak berada di dekat penjualan Daging Rusa");

	if(pData[playerid][pDagingRusa] < 50)
		return Error(playerid, "Anda tidak memiliki 50 daging rusa");

	if(pData[playerid][pJob] == 13 || pData[playerid][pJob2] == 13)
	{
		AddPlayerSalary(playerid, "Job(Pemburu)", 5000);
		pData[playerid][pDelayDeer] = 3600;
		Info(playerid, "Anda menjual semua Daging Rusa dengan total uang "GREEN_E"$50.00");
		pData[playerid][pDagingRusa] = 0;
	}
	else
		return Error(playerid, "Anda bukan pekerja hunting rusa");

	return 1;
}

CMD:getjobhunt(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, 1421.2810,271.1791,19.5547))
		return Error(playerid, "kamu tidak berada di sekitar Area Getjob Hunt");

	ShowPlayerDialog(playerid, DIALOG_GETJOB_Hunt, DIALOG_STYLE_LIST, "Exotisct - Hunt", "Job\t1\nJob\t2", "Confirm", "Close");
	return 1;
}

CMD:gotodeer(playerid, params[])
{
	if(pData[playerid][pAdmin] < 7)
		return PermissionError(playerid);

	new id;
	if(sscanf(params, "u", id))
		return Usage(playerid, "/gotodeer [id deer]");

	if(id < 0 || id >= MAX_DEER)
		return Error(playerid, "ID deer tidak valid.");

	new Float:x = DeerData[id][DeerX];
	new Float:y = DeerData[id][DeerY];
	new Float:z = DeerData[id][DeerZ];

	SetPlayerPos(playerid, x, y, z + 1.0);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);

	Info(playerid, "Berhasil teleport ke rusa dengan ID: %d", id);
	return 1;
}



hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == DIALOG_GETJOB_Hunt)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0:
				{
					pData[playerid][pJob] = 13;
					Info(playerid, "Kamu berhasil memilih JOB 1");
				}
				case 1:
				{
					pData[playerid][pJob2] = 13;
					Info(playerid, "Kamu berhasil memilih JOB 2");
				}
			}
		}
	}
	return 1;
}

Hunt_Refresh(id)
{
	if(id != -1)
	{
		if(IsValidDynamic3DTextLabel(DeerData[id][DeerText]))
			DestroyDynamic3DTextLabel(DeerData[id][DeerText]);

		new stats[55];
		if(DeerData[id][DeerStatus] == STATUS_TERSEDIA)
		{
			stats = "{7fff00}Tersedia{ffffff}";
		}
		else
		{
			stats = "{ff0000}Tertembak{ffffff}";
		}

		if(DeerData[id][DeerStatus] == STATUS_TERSEDIA)
		{
			new string[64];
			format(string, sizeof(string), "Rusa\nStatus: %s", stats);
			DeerData[id][DeerText] = CreateDynamic3DTextLabel(string, COLOR_WHITE, DeerData[id][DeerX], DeerData[id][DeerY], DeerData[id][DeerZ] + 0.5, 10.0);
		}
		else if(DeerData[id][DeerStatus] == STATUS_TERTEMBAK)
		{
			new string[120];
			format(string, sizeof(string), "Rusa\nStatus: %s\nTekan {3BBD44}Y {FFFFFF}memotong daging", stats);
			DeerData[id][DeerText] = CreateDynamic3DTextLabel(string, COLOR_WHITE, DeerData[id][DeerX], DeerData[id][DeerY], DeerData[id][DeerZ] + 0.5, 10.0);
		}
	}
}

Hunt_Save(id)
{
	new query[2248];
	format(query, sizeof query,"UPDATE deer_data SET posX='%f', posY='%f', posZ='%f', status=%d",
		DeerData[id][DeerX],
		DeerData[id][DeerY],
		DeerData[id][DeerZ],
		DeerData[id][DeerStatus]);

	format(query, sizeof query,"%s WHERE id = %d", query, id);
	return mysql_tquery(g_SQL, query);
}

function LoadDeer()
{
	static did;

	new rows = cache_num_rows();
	if(rows)
	{
		for(new i; i < rows; i++)
		{
			cache_get_value_name_int(i, "id", did);
			cache_get_value_name_float(i, "posX", DeerData[did][DeerX]);
			cache_get_value_name_float(i, "posY", DeerData[did][DeerY]);
			cache_get_value_name_float(i, "posZ", DeerData[did][DeerZ]);
			cache_get_value_name_int(i, "status", DeerData[did][DeerStatus]);

			DeerData[did][DeerObj] = CreateDynamicObject(
				19315,
				DeerData[did][DeerX],
				DeerData[did][DeerY],
				DeerData[did][DeerZ] - 0.9,
				0.0, 0.0, 0.0
			);

			if(DeerData[did][DeerStatus] == STATUS_TERTEMBAK)
			{
				DeerData[did][DeerStatus] = STATUS_TERTEMBAK;
				SetDynamicObjectRot(DeerData[did][DeerObj], 90.0, 0.0, 90.0); // rotasi rusa
				SetDynamicObjectPos(DeerData[did][DeerObj], DeerData[did][DeerX], DeerData[did][DeerY], DeerData[did][DeerZ] - 0.9);
			}

			Hunt_Refresh(did);
			Iter_Add(Deers, did);
		}
		printf("[HUNT-DEERS] %d Loaded.", rows);
	}
}

CMD:createdeer(playerid, params[])
{
	if(pData[playerid][pAdmin] < 7)
		return PermissionError(playerid);

	new id = Iter_Free(Deers);
	if(id == -1)
		return Error(playerid, "ID deers full");

	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);

	DeerData[id][DeerX] = x;
	DeerData[id][DeerY] = y;
	DeerData[id][DeerZ] = z;
	DeerData[id][DeerStatus] = STATUS_TERSEDIA;

	DeerData[id][DeerObj] = CreateDynamicObject(19315, x, y, z - 0.5, 0.0, 0.0, 0.0);
	Hunt_Refresh(id);
	Iter_Add(Deers, id);

	new query[512];
	mysql_format(g_SQL, query, sizeof(query),
		"INSERT INTO deer_data (id, posX, posY, posZ, status) VALUES ('%d', '%f', '%f', '%f', '%d')",
		id, DeerData[id][DeerX], DeerData[id][DeerY], DeerData[id][DeerZ], DeerData[id][DeerStatus]);
	mysql_tquery(g_SQL, query, "OnDeerCreated", "i", id);

	Info(playerid, "Berhasil create rusa dengan ID: %d", id);
	return 1;
}

function OnDeerCreated(local_id)
{
	new inserted_id = cache_insert_id();

	DeerData[local_id][DeerID] = inserted_id;

	Hunt_Save(local_id);
	Hunt_Refresh(local_id);
	return 1;
}


public OnPlayerShootDynamicObject(playerid, weaponid, STREAMER_TAG_OBJECT:objectid, Float:x, Float:y, Float:z)
{
	if(pData[playerid][pJob] == 13 || pData[playerid][pJob2] == 13)
	{
		if(weaponid == 34) // sniper
		{
			foreach (new i : Deers)
			{
				if (DeerData[i][DeerObj] == objectid && DeerData[i][DeerStatus] == STATUS_TERSEDIA)
				{
					if(pData[playerid][pHuntLic] != 1) return Error(playerid, "Anda tidak memiliki License Hunting");

					DeerData[i][DeerStatus] = STATUS_TERTEMBAK;

					SetDynamicObjectRot(DeerData[i][DeerObj], 90.0, 0.0, 90.0); // rotasi rusa

					GetDynamicObjectPos(objectid, x, y, z);
					SetDynamicObjectPos(objectid, x, y, z - 0.4);

					Hunt_Refresh(i);
					Hunt_Save(i);
					break;
				}
			}
		}
	}

	return 1;
}

hook OnPlayerKeyStateChange(playerid,newkeys,oldkeys)
{
	if(newkeys == KEY_YES)
	{
		foreach(new i : Deers)
		{
			if(pData[playerid][pJob] == 13 || pData[playerid][pJob2] == 13)
			{
				if(IsPlayerInRangeOfPoint(playerid, 2.0, DeerData[i][DeerX], DeerData[i][DeerY], DeerData[i][DeerZ]) && DeerData[i][DeerStatus] == STATUS_TERTEMBAK)
				{
					if(GetPlayerWeapon(playerid) != 4)
						return Error(playerid, "Anda harus memegang pisau!");

					if(pData[playerid][pHuntLic] != 1) return Error(playerid, "Anda tidak memiliki License Hunting");

					TogglePlayerControllable(playerid, 0);
					pData[playerid][pHuntStatus] = 1;
					pData[playerid][pHuntTime] = SetTimerEx("Hunt_Proggres", 1000, true, "ii", playerid, i);
					PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
					PlayerTextDrawShow(playerid, ActiveTD[playerid]);
					ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					ApplyAnimation(playerid, "BOMBER", "BOM_Plant", 4.1, 1, 0, 0, 0, 0, 1);
				}
			}

		}
	}
	return 1;
}

function Hunt_Proggres(playerid, id)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(pData[playerid][pHuntStatus] != 1) return 0;
	if(pData[playerid][pActivityTime] >= 100)
	{
		TogglePlayerControllable(playerid, 1);
		ClearAnimations(playerid);
		InfoTD_MSG(playerid, 3000, "Berhasil!");
		KillTimer(pData[playerid][pHuntTime]);
		pData[playerid][pHuntStatus] = 0;
		new rand = randomex(1, 5);
		pData[playerid][pDagingRusa] += rand;
		pData[playerid][pActivityTime] = 0;

		if(IsValidDynamicObject(DeerData[id][DeerObj]))
			DestroyDynamicObject(DeerData[id][DeerObj]);

		DeerData[id][DeerStatus] = STATUS_RESPAWN;
		DeerData[id][DeerRespawnTick] = GetTickCount();
		DeerData[id][DeerRespawnTimer] = SetTimerEx("UpdateDeerLabel", 1000, true, "i", id);

		Hunt_Refresh(id);
		Hunt_Save(id);

		HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
		PlayerTextDrawHide(playerid, ActiveTD[playerid]);
	}
	else if(pData[playerid][pActivityTime] < 100)
	{
		pData[playerid][pActivityTime] += 13;
		SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
	}
	return 0;
}

function UpdateDeerLabel(id)
{
	if(IsValidDynamic3DTextLabel(DeerData[id][DeerText]))
		DestroyDynamic3DTextLabel(DeerData[id][DeerText]);

	if(!Iter_Contains(Deers, id)) return 0;

	static const totalRespawnTime = 60000;
	new remaining = totalRespawnTime - (GetTickCount() - DeerData[id][DeerRespawnTick]);

	if(remaining <= 0)
	{
		KillTimer(DeerData[id][DeerRespawnTimer]);
		DeerData[id][DeerRespawnTimer] = 0;

		// Respawn rusa
		DeerData[id][DeerStatus] = STATUS_TERSEDIA;
		DeerData[id][DeerObj] = CreateDynamicObject(19315, DeerData[id][DeerX], DeerData[id][DeerY], DeerData[id][DeerZ] - 0.5, 0.0, 0.0, 0.0);
		Hunt_Refresh(id);
		Hunt_Save(id);
		return 1;
	}

	new seconds = remaining / 1000;
	new label[128];
	format(label, sizeof(label), "Rusa\n{FF0000}Tidak tersedia\n{FFFFFF}%d detik", seconds);
	DeerData[id][DeerText] = CreateDynamic3DTextLabel(label, COLOR_WHITE, DeerData[id][DeerX], DeerData[id][DeerY], DeerData[id][DeerZ] + 0.5, 10.0);

	return 1;
}

