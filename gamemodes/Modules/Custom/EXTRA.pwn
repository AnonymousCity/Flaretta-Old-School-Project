// Data tambahan: schematic, tas senjata, ammo, cocaine, heroine
// Tabel `extra_data` dibuat otomatis saat server start.
#define MAX_AMMO        250
#define MAX_ILEGAL      15
#define TOTAL_CRAFT     7

#define AMMO_BIASA      0
#define AMMO_SURPLUS    1

// dipindah dari NATIVE.pwn karena dipakai lebih awal
new const g_aWeaponSlots[] = 
{
    0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 10, 10, 10, 10, 10, 10, 8, 8, 8, 0, 0, 0, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5, 4, 6, 6, 7, 7, 7, 7, 8, 12, 9, 9, 9, 11, 11, 11
};

enum E_EXTRA
{
	exSchem,
	exBag[TOTAL_CRAFT],
	exAmmo[2],
	exCoca,
	exCocaine,
	exOpium,
	exHeroin
};
new gExtra[MAX_PLAYERS][E_EXTRA];
new bool:gExtraLoaded[MAX_PLAYERS];
new gSurplus[MAX_PLAYERS]; // bitmask slot senjata berisi ammo surplus

// Tipe senjata: 0 Pistol, 1 SG, 2 SMG, 3 AK. Satu clip = 30 ammo.
#define CLIP_SIZE       30
#define MAX_CLIPS       10
new gClips[MAX_PLAYERS][8]; // tipe * 2 + jenis ammo
new bool:gClipLoaded[MAX_PLAYERS];
new PlayerText:gSurplusTD[MAX_PLAYERS], bool:gSurplusMade[MAX_PLAYERS], gHudState[MAX_PLAYERS];

SurplusHud(playerid)
{
	new weaponid = GetPlayerWeapon(playerid), state_ = 0;
	if(22 <= weaponid <= 34)
	{
		new slot = g_aWeaponSlots[weaponid];
		if(pData[playerid][pGuns][slot] == weaponid && pData[playerid][pAmmo][slot] <= 0) state_ = 2;
		else if(pData[playerid][pFamily] != -1 && (gSurplus[playerid] & (1 << slot))) state_ = 1;
	}
	if(state_ == gHudState[playerid]) return 1;
	gHudState[playerid] = state_;
	if(!gSurplusMade[playerid])
	{
		gSurplusTD[playerid] = CreatePlayerTextDraw(playerid, 610.0, 52.0, "_");
		PlayerTextDrawAlignment(playerid, gSurplusTD[playerid], 2);
		PlayerTextDrawFont(playerid, gSurplusTD[playerid], 1);
		PlayerTextDrawLetterSize(playerid, gSurplusTD[playerid], 0.18, 0.9);
		PlayerTextDrawColor(playerid, gSurplusTD[playerid], 0xFFCC00FF);
		PlayerTextDrawSetOutline(playerid, gSurplusTD[playerid], 1);
		gSurplusMade[playerid] = true;
	}
	if(state_ == 0) return PlayerTextDrawHide(playerid, gSurplusTD[playerid]);
	if(state_ == 2) PlayerTextDrawSetString(playerid, gSurplusTD[playerid], "AMMO 0");
	else PlayerTextDrawSetString(playerid, gSurplusTD[playerid], "SURPLUS");
	PlayerTextDrawShow(playerid, gSurplusTD[playerid]);
	return 1;
}

function Clips_Loaded(playerid, pid)
{
	if(!IsPlayerConnected(playerid) || pData[playerid][pID] != pid) return 1;
	if(cache_num_rows())
	{
		new col[4];
		for(new i = 0; i < 8; i++)
		{
			format(col, sizeof(col), "c%d", i);
			cache_get_value_name_int(0, col, gClips[playerid][i]);
		}
	}
	gClipLoaded[playerid] = true;
	return 1;
}

Clips_Save(playerid)
{
	if(!gClipLoaded[playerid]) return 0;
	new query[256];
	mysql_format(g_SQL, query, sizeof(query), "REPLACE INTO extra_clips (pid,c0,c1,c2,c3,c4,c5,c6,c7) VALUES (%d,%d,%d,%d,%d,%d,%d,%d,%d)",
		pData[playerid][pID], gClips[playerid][0], gClips[playerid][1], gClips[playerid][2], gClips[playerid][3],
		gClips[playerid][4], gClips[playerid][5], gClips[playerid][6], gClips[playerid][7]);
	mysql_tquery(g_SQL, query);
	return 1;
}

Extra_CreateTable()
{
	mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS extra_data (pid INT PRIMARY KEY, schem INT DEFAULT 0, bag0 INT DEFAULT 0, bag1 INT DEFAULT 0, bag2 INT DEFAULT 0, bag3 INT DEFAULT 0, bag4 INT DEFAULT 0, bag5 INT DEFAULT 0, bag6 INT DEFAULT 0, ammo_biasa INT DEFAULT 0, ammo_surplus INT DEFAULT 0, surplus INT DEFAULT 0, coca INT DEFAULT 0, cocaine INT DEFAULT 0, opium INT DEFAULT 0, heroin INT DEFAULT 0)");
	mysql_tquery(g_SQL, "CREATE TABLE IF NOT EXISTS extra_clips (pid INT PRIMARY KEY, c0 INT DEFAULT 0, c1 INT DEFAULT 0, c2 INT DEFAULT 0, c3 INT DEFAULT 0, c4 INT DEFAULT 0, c5 INT DEFAULT 0, c6 INT DEFAULT 0, c7 INT DEFAULT 0)");
	return 1;
}

Extra_Reset(playerid)
{
	new empty[E_EXTRA];
	gExtra[playerid] = empty;
	gExtraLoaded[playerid] = false;
	gSurplus[playerid] = 0;
	for(new i = 0; i < 8; i++) gClips[playerid][i] = 0;
	gClipLoaded[playerid] = false;
	if(gSurplusMade[playerid]) PlayerTextDrawDestroy(playerid, gSurplusTD[playerid]);
	gSurplusMade[playerid] = false;
	gHudState[playerid] = 0;
	return 1;
}

Extra_Load(playerid)
{
	Extra_Reset(playerid);
	new query[128];
	mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM extra_data WHERE pid='%d'", pData[playerid][pID]);
	mysql_tquery(g_SQL, query, "Extra_Loaded", "ii", playerid, pData[playerid][pID]);
	mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM extra_clips WHERE pid='%d'", pData[playerid][pID]);
	mysql_tquery(g_SQL, query, "Clips_Loaded", "ii", playerid, pData[playerid][pID]);
	return 1;
}

function Extra_Loaded(playerid, pid)
{
	if(!IsPlayerConnected(playerid) || pData[playerid][pID] != pid) return 1;
	if(cache_num_rows())
	{
		new col[8];
		cache_get_value_name_int(0, "schem", gExtra[playerid][exSchem]);
		for(new i = 0; i < TOTAL_CRAFT; i++)
		{
			format(col, sizeof(col), "bag%d", i);
			cache_get_value_name_int(0, col, gExtra[playerid][exBag][i]);
		}
		cache_get_value_name_int(0, "ammo_biasa", gExtra[playerid][exAmmo][AMMO_BIASA]);
		cache_get_value_name_int(0, "ammo_surplus", gExtra[playerid][exAmmo][AMMO_SURPLUS]);
		cache_get_value_name_int(0, "surplus", gSurplus[playerid]);
		cache_get_value_name_int(0, "coca", gExtra[playerid][exCoca]);
		cache_get_value_name_int(0, "cocaine", gExtra[playerid][exCocaine]);
		cache_get_value_name_int(0, "opium", gExtra[playerid][exOpium]);
		cache_get_value_name_int(0, "heroin", gExtra[playerid][exHeroin]);
	}
	gExtraLoaded[playerid] = true;
	return 1;
}

Extra_Save(playerid)
{
	// jangan menimpa data sebelum selesai dimuat
	if(!gExtraLoaded[playerid]) return 0;
	new query[768];
	mysql_format(g_SQL, query, sizeof(query), "REPLACE INTO extra_data (pid,schem,bag0,bag1,bag2,bag3,bag4,bag5,bag6,ammo_biasa,ammo_surplus,surplus,coca,cocaine,opium,heroin) VALUES (%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d)",
		pData[playerid][pID], gExtra[playerid][exSchem],
		gExtra[playerid][exBag][0], gExtra[playerid][exBag][1], gExtra[playerid][exBag][2], gExtra[playerid][exBag][3],
		gExtra[playerid][exBag][4], gExtra[playerid][exBag][5], gExtra[playerid][exBag][6],
		gExtra[playerid][exAmmo][AMMO_BIASA], gExtra[playerid][exAmmo][AMMO_SURPLUS], gSurplus[playerid],
		gExtra[playerid][exCoca], gExtra[playerid][exCocaine], gExtra[playerid][exOpium], gExtra[playerid][exHeroin]);
	mysql_tquery(g_SQL, query);
	return 1;
}
