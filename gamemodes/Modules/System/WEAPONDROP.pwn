// Senjata jatuh saat pemain pingsan
#define MAX_DROPPED_GUN 200

enum E_DROPGUN { dgWeapon, dgAmmo, dgObject, Text3D:dgLabel, Float:dgX, Float:dgY, Float:dgZ, dgInt, dgWorld, dgExpire };
new DropGun[MAX_DROPPED_GUN][E_DROPGUN], LiveAmmo[MAX_PLAYERS][13];

stock GetDropModel(weaponid)
{
	static const model[47] = {0,331,333,334,335,336,337,338,339,341,321,322,323,324,325,326,342,343,344,0,0,0,346,347,348,349,350,351,352,353,355,356,372,357,358,359,360,361,362,363,364,365,366,367,368,369,371};
	return model[weaponid];
}

RemoveDroppedGun(id)
{
	DestroyDynamicPickup(DropGun[id][dgObject]);
	DestroyDynamic3DTextLabel(DropGun[id][dgLabel]);
	DropGun[id][dgWeapon] = 0;
}

task DropGunUpdate[1000]()
{
	foreach(new i : Player)
	{
		if(pData[i][pInjured] != 0) continue;
		new weaponid, ammo;
		for(new s = 1; s < 13; s++)
		{
			GetPlayerWeaponData(i, s, weaponid, ammo);
			LiveAmmo[i][s] = (weaponid == pData[i][pGuns][s]) ? ammo : 0;
		}
	}
	for(new id = 0; id < MAX_DROPPED_GUN; id++)
	{
		if(DropGun[id][dgWeapon] && gettime() >= DropGun[id][dgExpire]) RemoveDroppedGun(id);
	}
}

DropPlayerWeapons(playerid)
{
	new Float:x, Float:y, Float:z, count, str[128];
	GetPlayerPos(playerid, x, y, z);
	for(new s = 1; s < 13; s++)
	{
		new weaponid = pData[playerid][pGuns][s], ammo = pData[playerid][pAmmo][s];
		if(weaponid < 1 || weaponid > 46 || (ammo < 1 && !(22 <= weaponid <= 34)) || !GetDropModel(weaponid)) continue;
		if(LiveAmmo[playerid][s] > 0 && LiveAmmo[playerid][s] < ammo) ammo = LiveAmmo[playerid][s];

		new id = -1;
		for(new i = 0; i < MAX_DROPPED_GUN; i++) if(!DropGun[i][dgWeapon]) { id = i; break; }
		if(id == -1) break;

		new Float:px = x + 0.5 * floatsin(float(count * 55), degrees), Float:py = y + 0.5 * floatcos(float(count * 55), degrees);
		DropGun[id][dgWeapon] = weaponid;
		DropGun[id][dgAmmo] = ammo;
		DropGun[id][dgX] = px;
		DropGun[id][dgY] = py;
		DropGun[id][dgZ] = z;
		DropGun[id][dgInt] = GetPlayerInterior(playerid);
		DropGun[id][dgWorld] = GetPlayerVirtualWorld(playerid);
		DropGun[id][dgExpire] = gettime() + 300;
		DropGun[id][dgObject] = CreateDynamicPickup(GetDropModel(weaponid), 1, px, py, z - 0.4, DropGun[id][dgWorld], DropGun[id][dgInt]);
		format(str, sizeof(str), "%s (%d)\n{FFFFFF}/ambilsenjata", ReturnWeaponName(weaponid), ammo);
		DropGun[id][dgLabel] = CreateDynamic3DTextLabel(str, 0xFFFF00FF, px, py, z - 0.6, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, DropGun[id][dgWorld], DropGun[id][dgInt]);
		count++;
	}
	if(count)
	{
		ResetPlayerWeaponsEx(playerid);
		for(new i = 0; i < MAX_WEAPONS; i++) WeaponLegalStatus[playerid][i] = false;
		Info(playerid, "Senjata kamu terjatuh di tempat kamu pingsan.");
	}
	return 1;
}

CMD:ambilsenjata(playerid, params[])
{
	if(pData[playerid][pInjured] != 0) return Error(playerid, "Kamu sedang pingsan.");
	if(GetPlayerState(playerid) != PLAYER_STATE_ONFOOT) return Error(playerid, "Kamu harus berjalan kaki.");
	for(new id = 0; id < MAX_DROPPED_GUN; id++)
	{
		if(!DropGun[id][dgWeapon]) continue;
		if(GetPlayerInterior(playerid) != DropGun[id][dgInt] || GetPlayerVirtualWorld(playerid) != DropGun[id][dgWorld]) continue;
		if(!IsPlayerInRangeOfPoint(playerid, 1.8, DropGun[id][dgX], DropGun[id][dgY], DropGun[id][dgZ])) continue;

		new weaponid = DropGun[id][dgWeapon], slot = g_aWeaponSlots[weaponid];
		if(pData[playerid][pGuns][slot] != 0 && pData[playerid][pGuns][slot] != weaponid) continue;

		GivePlayerWeaponEx(playerid, weaponid, DropGun[id][dgAmmo]);
		Info(playerid, "Kamu mengambil %s.", ReturnWeaponName(weaponid));
		RemoveDroppedGun(id);
		return 1;
	}
	return Error(playerid, "Tidak ada senjata yang bisa diambil di dekatmu.");
}
