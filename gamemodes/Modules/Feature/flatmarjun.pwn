#include <YSI\y_hooks>

#define MAX_FLATMARJUN 100
#define STATUS_SIRAM    1
#define STATUS_GROWING  0
#define STATUS_PANEN    3

enum E_FLATMARJUN
{
    MarjunID,
    MarjunQuantity,
    MarjunStatus,
    MarjunObj,
    Float:MarjunX,
    Float:MarjunY,
    Float:MarjunZ,
    MarjunTimer,
    Text3D:MarjunText,
};
new MarjunData[MAX_FLATMARJUN][E_FLATMARJUN],
    Iterator:Marjuns<MAX_FLATMARJUN>;

CMD:flatmarijuana(playerid)
{
    new id = -1;
    if ((id = FlatRoom_Inside(playerid)) != -1)
    {
        if (FlatRoom[id][flatRoomSeal])
            return Error(playerid, "This flat is sealed by the authority");

        if (!FlatRoom_IsOwner(playerid, id))
            return Error(playerid, "You're not the owner or builder of this flat");

        ShowPlayerDialog(playerid, DIALOG_FLATMARJUN, DIALOG_STYLE_LIST, "Exotisct - Plant Flat", "Tanam Marijuana", "Confirm", "Close");
        return 1;
    }
    Error(playerid,"You're not in range of any flat");
    return 1;
}

Marjun_Save(id)
{
    new query[2248];
    format(query, sizeof query,"UPDATE flat_marjun SET posX='%f', posY='%f', posZ='%f', status=%d, quantity=%d",
        MarjunData[id][MarjunX],
        MarjunData[id][MarjunY],
        MarjunData[id][MarjunZ],
        MarjunData[id][MarjunStatus],
        MarjunData[id][MarjunQuantity]);

    format(query, sizeof query,"%s WHERE id = %d", query, id);
    return mysql_tquery(g_SQL, query);
}

function LoadFlatMarjun()
{
    static did;
	
	new rows = cache_num_rows();
 	if(rows)
  	{
		for(new i; i < rows; i++)
		{
			cache_get_value_name_int(i, "id", did);
			cache_get_value_name_float(i, "posX", MarjunData[did][MarjunX]);
			cache_get_value_name_float(i, "posY", MarjunData[did][MarjunY]);
			cache_get_value_name_float(i, "posZ", MarjunData[did][MarjunZ]);
			cache_get_value_name_int(i, "status", MarjunData[did][MarjunStatus]);
			cache_get_value_name_int(i, "quantity", MarjunData[did][MarjunQuantity]);

			MarjunData[did][MarjunObj] = CreateDynamicObject(
				2241,
				MarjunData[did][MarjunX],
				MarjunData[did][MarjunY],
				MarjunData[did][MarjunZ],
				0.0, 0.0, 0.0
			);

			marjun_refresh(did);
            MarjunData[did][MarjunTimer] = SetTimerEx("Marjun_UpdateStatus", 30000, false, "i", did);
			Iter_Add(Marjuns, did);
		}
		printf("[FLAT-MARIJUANA] %d Loaded.", rows);
	}
}

marjun_refresh(id)
{
    if(id != -1)
    {
        if(IsValidDynamic3DTextLabel(MarjunData[id][MarjunText]))
            DestroyDynamic3DTextLabel(MarjunData[id][MarjunText]);

        new stats[55];
        if(MarjunData[id][MarjunStatus] == STATUS_GROWING)
        {
            stats = "{7fff00}Growing{ffffff}";
        }
        else if(MarjunData[id][MarjunStatus] == STATUS_SIRAM)
        {
            stats = "{ff0000}Need Water{ffffff}";
        }
        else
        {
            stats = "{ffff00}Harvest{ffffff}";
        }

        if(MarjunData[id][MarjunStatus] == STATUS_GROWING)
        {
            new string[156];
            format(string, sizeof(string), "{FFFF00}[Marijuana %d]{FFFFFF}\nQuantity: %d/30\nStatus: %s", id, MarjunData[id][MarjunQuantity], stats);
            MarjunData[id][MarjunText] = CreateDynamic3DTextLabel(string, COLOR_WHITE, MarjunData[id][MarjunX], MarjunData[id][MarjunY], MarjunData[id][MarjunZ], 10.0);
        }
        else if(MarjunData[id][MarjunStatus] == STATUS_SIRAM)
        {
            new string[256];
            format(string, sizeof(string), "{FFFF00}[Marijuana %d]{FFFFFF}\nQuantity: %d/30\nStatus: %s\nPress {FFFF00}[H] {FFFFFF}to watering this plant", id, MarjunData[id][MarjunQuantity], stats);
            MarjunData[id][MarjunText] = CreateDynamic3DTextLabel(string, COLOR_WHITE, MarjunData[id][MarjunX], MarjunData[id][MarjunY], MarjunData[id][MarjunZ], 10.0);
        }
        else if(MarjunData[id][MarjunStatus] == STATUS_PANEN)
        {
            new string[256];
            format(string, sizeof(string), "{FFFF00}[Marijuana %d]{FFFFFF}\nQuantity: %d/30\nStatus: %s\nPress {FFFF00}[H] {FFFFFF}to take this marijuana", id, MarjunData[id][MarjunQuantity], stats);
            MarjunData[id][MarjunText] = CreateDynamic3DTextLabel(string, COLOR_WHITE, MarjunData[id][MarjunX], MarjunData[id][MarjunY], MarjunData[id][MarjunZ], 10.0);
        }
    }
}

forward Marjun_UpdateStatus(i);
public Marjun_UpdateStatus(i)
{
    if (Iter_Contains(Marjuns, i))
    {
        if (MarjunData[i][MarjunStatus] == STATUS_GROWING)
        {
            MarjunData[i][MarjunStatus] = STATUS_SIRAM;
            Marjun_Save(i);
            marjun_refresh(i);
        }
        KillTimer(MarjunData[i][MarjunTimer]);
    }
    return 1;
}


hook OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if (PRESSED(KEY_CTRL_BACK))
    {
        if(pData[playerid][pFlatMarjunStatus] == 1) return 0;
        foreach (new i : Marjuns)
        {
            if (IsPlayerInRangeOfPoint(playerid, 3.0, MarjunData[i][MarjunX], MarjunData[i][MarjunY], MarjunData[i][MarjunZ]))
            {
                if (MarjunData[i][MarjunStatus] == STATUS_SIRAM)
                {

                    TogglePlayerControllable(playerid, 0);
                    pData[playerid][pFlatMarjunStatus] = 1;
                    SetPlayerAttachedObject(playerid, 9, 18676, 1,  0.742, 0.308, -2.230, -16.800, -17.500, 133.200, 0.684, 0.579, 1.000);
                    SetPlayerAttachedObject(playerid, 8, 19621, 6,  0.086, 0.029, 0.017, 102.600, 42.500, 89.200, 1.000, 1.000, 1.000);
                    pData[playerid][pFlatMarjunTime] = SetTimerEx("Marjun_Proggres", 2000, true, "ii", playerid, i);
                    PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Watering...");
                    PlayerTextDrawShow(playerid, ActiveTD[playerid]);
                    ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
                    ApplyAnimation(playerid, "SHOP", "ROB_Loop_Threat", 4.0, 1, 0, 0, 0, 0, 1);
                }
                else if (MarjunData[i][MarjunStatus] == STATUS_PANEN)
                {
                    if (IsValidDynamic3DTextLabel(MarjunData[i][MarjunText]))
                        DestroyDynamic3DTextLabel(MarjunData[i][MarjunText]);

                    Info(playerid, "You harvested the marijuana! (+%d)", MarjunData[i][MarjunQuantity]);

                    pData[playerid][pMarijuana] = min(pData[playerid][pMarijuana] + MarjunData[i][MarjunQuantity], MAX_ILEGAL);
                    MarjunData[i][MarjunQuantity] = 0;
                    MarjunData[i][MarjunStatus] = STATUS_GROWING;

                    MarjunData[i][MarjunTimer] = SetTimerEx("Marjun_UpdateStatus", 30000, false, "i", i);

                    Marjun_Save(i);
                    marjun_refresh(i);
                }
                else
                {
                    Error(playerid, "This plant doesn't need interact now.");
                    return 1;
                }
            }
        }
    }
    return 1;
}

function Marjun_Proggres(playerid, id)
{
    if(!IsPlayerConnected(playerid)) return 0;
	if(pData[playerid][pFlatMarjunStatus] != 1) return 0;
	if(pData[playerid][pActivityTime] >= 100)
	{
        if (MarjunData[id][MarjunTimer] != 0)
        {
            KillTimer(MarjunData[id][MarjunTimer]);
            MarjunData[id][MarjunTimer] = 0;
        }


		TogglePlayerControllable(playerid, 1);
        ClearAnimations(playerid);
		InfoTD_MSG(playerid, 3000, "Berhasil!");
		KillTimer(pData[playerid][pFlatMarjunTime]);
		pData[playerid][pFlatMarjunStatus] = 0;
		pData[playerid][pActivityTime] = 0;

        RemovePlayerAttachedObject(playerid, 9);
        RemovePlayerAttachedObject(playerid, 8);

        if(IsValidDynamic3DTextLabel(MarjunData[id][MarjunText]))
            DestroyDynamic3DTextLabel(MarjunData[id][MarjunText]);

        MarjunData[id][MarjunStatus] = STATUS_GROWING;
        new inc = random(5) + 1;

        MarjunData[id][MarjunQuantity] += inc;
        if (MarjunData[id][MarjunQuantity] >= 30)
        {
            MarjunData[id][MarjunQuantity] = 30;
            MarjunData[id][MarjunStatus] = STATUS_PANEN;
            Info(playerid, "This marijuana plant is ready to harvest!");
        }
        else
        {
            MarjunData[id][MarjunStatus] = STATUS_GROWING;
            MarjunData[id][MarjunTimer] = SetTimerEx("Marjun_UpdateStatus", 30000, false, "i", id);
        }
        Info(playerid, "You watered the plant, Quantity increased by %d!", inc);

        Marjun_Save(id);
        marjun_refresh(id);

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

CMD:deleteflatmarjun(playerid, params[])
{
    if (pData[playerid][pAdmin] < 7)
        return PermissionError(playerid);

    new marjunid;
    if (sscanf(params, "d", marjunid))
        return Usage(playerid, "/deleteflatmarjun [marjun id]");

    if (!Iter_Contains(Marjuns, marjunid))
        return Error(playerid, "ID marijuana tersebut tidak ditemukan.");

    if (IsValidDynamicObject(MarjunData[marjunid][MarjunObj]))
        DestroyDynamicObject(MarjunData[marjunid][MarjunObj]);

    if (IsValidDynamic3DTextLabel(MarjunData[marjunid][MarjunText]))
        DestroyDynamic3DTextLabel(MarjunData[marjunid][MarjunText]);

    if (MarjunData[marjunid][MarjunTimer] != 0)
    {
        KillTimer(MarjunData[marjunid][MarjunTimer]);
        MarjunData[marjunid][MarjunTimer] = 0;
    }

    new query[128];
    format(query, sizeof(query), "DELETE FROM flat_marjun WHERE id = %d", MarjunData[marjunid][MarjunID]);
    mysql_tquery(g_SQL, query);

    // Reset data
    MarjunData[marjunid][MarjunID] = -1;
    MarjunData[marjunid][MarjunQuantity] = 0;
    MarjunData[marjunid][MarjunStatus] = -1;
    Iter_Remove(Marjuns, marjunid);

    Info(playerid, "Tanaman Marijuana ID %d berhasil dihapus.", marjunid);
    return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_FLATMARJUN)
    {
        if(response)
        {
            if(listitem == 0)
            {
                ShowPlayerDialog(playerid, DIALOG_CONFIRMMARJUN, DIALOG_STYLE_MSGBOX, "Exotisct - Plant Flat", "Anda yakin ingin menaruh Tanaman Marijuana Di flat?", "Confirm", "Close");
            }
        }
    }
    if(dialogid == DIALOG_CONFIRMMARJUN)
    {
        if(response)
        {
            new id = Iter_Free(Marjuns);
            if(id == -1)
                return Error(playerid, "ID marijuana full");
            new Float:x, Float:y, Float:z;
            GetPlayerPos(playerid, x, y, z);

            MarjunData[id][MarjunStatus] = STATUS_GROWING;
            MarjunData[id][MarjunObj] = CreateDynamicObject(2241, x, y, z - 0.5, 0.0, 0.0, 0.0);
            marjun_refresh(id);
            Iter_Add(Marjuns, id);

            new query[512];
            mysql_format(g_SQL, query, sizeof(query),
            "INSERT INTO flat_marjun (id, posX, posY, posZ, status, quantity) VALUES ('%d', '%f', '%f', '%f', '%d', '%d')",
            id, MarjunData[id][MarjunX], MarjunData[id][MarjunY], MarjunData[id][MarjunZ], MarjunData[id][MarjunStatus], MarjunData[id][MarjunQuantity]);
            mysql_tquery(g_SQL, query, "OnFlarmarjunCreate", "i", id);

            Info(playerid, "Berhasil membuat tanaman marijuana");
            pData[playerid][pEditFlatMarjun] = id;
            EditDynamicObject(playerid, MarjunData[id][MarjunObj]);
        }
    }
    return 1;
}

function OnFlarmarjunCreate(local_id)
{
    new inserted_id = cache_insert_id(); 

    MarjunData[local_id][MarjunID] = inserted_id;

    Marjun_Save(local_id);
    marjun_refresh(local_id);
    return 1;
}