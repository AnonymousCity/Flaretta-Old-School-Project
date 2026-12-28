#define MAX_VEHICLE_FACTION 100

enum factionvehicle
{
    fVehicleID,
	fVehicleModel,
    fVehicleFuel,
	fVehicleColor1,
    fVehicleColor2,
	fVehicleFaction,
	Float:fVehicleHealth,
	Float:fVehiclePos[4],
	fVehicleOwner,
	fVehicleObject,
    fVehicle
}
new FactionVehicle[MAX_VEHICLE_FACTION][factionvehicle],
    Iterator:FVehicle<MAX_VEHICLE_FACTION>;

IsFactionVeh(carid)
{
	foreach(new vehid : FVehicle) 
    {
	    if(carid == FactionVehicle[vehid][fVehicle]) return 1;
	}
	return 0;
}

CMD:spawn(playerid, params)
{
	if(IsPlayerInRangeOfPoint(playerid, 3.0, 1646.6549, -1649.3608, 0.6324))
	{
        if(pData[playerid][pFaction] == 1)
        {
            ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_SAPDVEHICLE, "LSPD:", sapvehicle, sizeof(sapvehicle));
        }
    }
    else if(IsPlayerInRangeOfPoint(playerid, 3.0, 1136.4114, -1311.9768, 13.5808))
    {
        if(pData[playerid][pFaction] != 3)
	        return Error(playerid, "You must be at medical officer faction!.");

        ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_SAGSVEHICLE, "SAMD:", samdvehicle, sizeof(samdvehicle));  
    }
    else if(IsPlayerInRangeOfPoint(playerid, 3.0, 1405.6246, -1774.1731, 13.5469))
	{
		if(pData[playerid][pFaction] != 2)
	        return Error(playerid, "You must be at Sana officer faction!.");
        ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_SAMDVEHICLE, "SAGS:", sagsvehicle, sizeof(sanavehicle));  
    }
    else if(IsPlayerInRangeOfPoint(playerid, 3.0, 736.1498, -1338.3966, 13.8414))
	{
		if(pData[playerid][pFaction] != 4)
	        return Error(playerid, "You must be at Sana officer faction!.");
        ShowPlayerSelectionMenu(playerid, MODEL_SELECTION_SANAVEHICLE, "SANA:", sanavehicle, sizeof(sanavehicle));  
    }
    return 1;
}

CMD:despawn(playerid, params)
{
	new vehicleid = GetPlayerVehicleID(playerid);
    foreach(new vehid : FVehicle)
    {
        if(vehicleid == FactionVehicle[vehid][fVehicle])
        {
            // Sapd Vehicle
            if(IsPlayerInRangeOfPoint(playerid, 50.0, 1646.6549, -1649.3608, 0.6324))
            {
                if(pData[playerid][pFaction] == 1)
                {
                    if (FactionVehicle[vehid][fVehicle] != INVALID_VEHICLE_ID) 
					{
                        if(IsValidVehicle(FactionVehicle[vehid][fVehicle]))
                            DestroyVehicle(FactionVehicle[vehid][fVehicle]);
                        
                        FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                    }
                    new current = vehid,
                        next = Iter_Next(FVehicle, current);

                    Iter_Remove(FVehicle, current);

                    vehid = next;
                    GameTextForPlayer(playerid, "~w~Vehicles ~r~Despawned", 3500, 3);
                }
            }
            else if(IsPlayerInRangeOfPoint(playerid, 3.0, 1136.4114, -1311.9768, 13.5808))
            {
                if(pData[playerid][pFaction] != 3)
                    return Error(playerid, "You must be at medical officer faction!.");

                if (FactionVehicle[vehid][fVehicle] != INVALID_VEHICLE_ID) 
				{
                    if(IsValidVehicle(FactionVehicle[vehid][fVehicle]))
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]);
                    
                    FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                }
                new current = vehid,
                    next = Iter_Next(FVehicle, current);

                Iter_Remove(FVehicle, current);

                vehid = next;
                GameTextForPlayer(playerid, "~w~Vehicles ~r~Despawned", 3500, 3); 
            }
            else if(IsPlayerInRangeOfPoint(playerid, 3.0, 1405.6246, -1774.1731, 13.5469))
            {
                if(pData[playerid][pFaction] != 2)
                    return Error(playerid, "You must be at Sags officer faction!.");
                if (FactionVehicle[vehid][fVehicle] != INVALID_VEHICLE_ID) 
				{
                    if(IsValidVehicle(FactionVehicle[vehid][fVehicle]))
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]);
                    
                    FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                }
                new current = vehid,
                    next = Iter_Next(FVehicle, current);

                Iter_Remove(FVehicle, current);

                vehid = next;
                GameTextForPlayer(playerid, "~w~Vehicles ~r~Despawned", 3500, 3); 
            }
            else if(IsPlayerInRangeOfPoint(playerid, 3.0, 736.1498, -1338.3966, 13.8414))
            {
                if(pData[playerid][pFaction] != 4)
                    return Error(playerid, "You must be at Sana officer faction!.");
                if (FactionVehicle[vehid][fVehicle] != INVALID_VEHICLE_ID) 
				{
                    if(IsValidVehicle(FactionVehicle[vehid][fVehicle]))
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]);
                    
                    FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                }
                new current = vehid,
                    next = Iter_Next(FVehicle, current);

                Iter_Remove(FVehicle, current);

                vehid = next;
                GameTextForPlayer(playerid, "~w~Vehicles ~r~Despawned", 3500, 3); 
            }
        }
    }
    return 1;
}

Dialog:SpawnVehiclePD(playerid, response, listitem, inputtext[])
{
    if (response)
	{
        new pos[2];
        if(!sscanf(inputtext, "dd",pos[0],pos[1])) 
        {
            new id = cellmin;
            if((id = Iter_Free(FVehicle)) != cellmin)
            {
                Iter_Add(FVehicle, id);
                SetPVarInt(playerid, "Color1", pos[0]);
                SetPVarInt(playerid, "Color2", pos[1]);
                OnFactionVehicleRespawn(id, playerid);
            }
        }
    }
	return 1;
}

OnFactionVehicleRespawn(id, playerid)
{
    if (IsValidVehicle(FactionVehicle[id][fVehicle]))
		DestroyVehicle(FactionVehicle[id][fVehicle]), FactionVehicle[id][fVehicle] = INVALID_VEHICLE_ID;
    new Float:x, Float:y, Float:z, Float:A;
    new modelid = GetPVarInt(playerid, "FactionModelVehicle");
    new pos1 = GetPVarInt(playerid, "Color1");
    new pos2 = GetPVarInt(playerid, "Color2");
    GetPlayerPos(playerid, x, y, z);
    GetPlayerFacingAngle(playerid, A);
    FactionVehicle[id][fVehicle] = CreateVehicle(modelid, x, y, z, A, pos1, pos2, VEHICLE_RESPAWN, 1);
    if(IsValidVehicle(FactionVehicle[id][fVehicle]))
	{
        PutPlayerInVehicle(playerid, FactionVehicle[id][fVehicle], 0);
        DeletePVar(playerid, "FactionModelVehicle");
        DeletePVar(playerid, "Color1");
        DeletePVar(playerid, "Color2");
        FactionVehicle[id][fVehicleFaction] = pData[playerid][pFaction];
        FactionVehicle[id][fVehicleOwner] = pData[playerid][pID];
        if(GetVehicleModel(FactionVehicle[id][fVehicle]) == 426 && pData[playerid][pFaction] == 3)
        {
            FactionVehicle[id][fVehicleObject] = CreateDynamicObject(11702,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(FactionVehicle[id][fVehicleObject], FactionVehicle[id][fVehicle], 0.000, -0.480, 0.860, 0.000, 0.000, 0.000);
        }
        SendCustomMessage(playerid, "VEHICLE", "You have succefully spawned Vehicles '"YELLOW_E"/despawn"WHITE_E"' to despawn vehicles");
    }
    return 1;
}

IsSAPDCar(carid)
{
	for(new v = 0; v < MAX_VEHICLE_FACTION; v++) 
	{
	    if(carid == FactionVehicle[v][fVehicle]) return 1;
	}
	return 0;
}

CMD:respawnsapd(playerid, params[])
{
	if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 3)
			return PermissionError(playerid);
			
	foreach(new vehid : FVehicle)
    {
        if (IsValidVehicle(FactionVehicle[vehid][fVehicle]))
        {
            if(FactionVehicle[vehid][fVehicleFaction] == 1)
            {
                foreach(new i : Player)
                {
                    if(GetPlayerState(i) != PLAYER_STATE_DRIVER && GetPlayerVehicleID(i) != vehid)
                    {
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]), FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                        DestroyDynamicObject(FactionVehicle[vehid][fVehicleObject]);
                    }
                }
            }
        }
    }
	SendStaffMessage(COLOR_RED, "AdmCmd: Admin "YELLOW_E"%s "WHITE_E"has respawned vehicle sapd.", pData[playerid][pAdminname]);
	return 1;
}

CMD:respawnsags(playerid, params[])
{
	if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 3)
			return PermissionError(playerid);

	foreach(new vehid : FVehicle)
    {
        if (IsValidVehicle(FactionVehicle[vehid][fVehicle]))
        {
            if(FactionVehicle[vehid][fVehicleFaction] == 2)
            {
                foreach(new i : Player)
                {
                    if(GetPlayerState(i) != PLAYER_STATE_DRIVER && GetPlayerVehicleID(i) != vehid)
                    {
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]), FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                        DestroyDynamicObject(FactionVehicle[vehid][fVehicleObject]);
                    }
                }
            }
        }
    }
	SendStaffMessage(COLOR_RED, "AdmCmd: Admin "YELLOW_E"%s "WHITE_E"has respawned vehicle sags.", pData[playerid][pAdminname]);
	return 1;
}

CMD:respawnsamd(playerid, params[])
{
	if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 3)
			return PermissionError(playerid);

	foreach(new vehid : FVehicle)
    {
        if (IsValidVehicle(FactionVehicle[vehid][fVehicle]))
        {
            if(FactionVehicle[vehid][fVehicleFaction] == 3)
            {
                foreach(new i : Player)
                {
                    if(GetPlayerState(i) != PLAYER_STATE_DRIVER && GetPlayerVehicleID(i) != vehid)
                    {
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]), FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                        DestroyDynamicObject(FactionVehicle[vehid][fVehicleObject]);
                    }
                }
            }
        }
    }
	SendStaffMessage(COLOR_RED, "AdmCmd: Admin "YELLOW_E"%s "WHITE_E"has respawned vehicle samd.", pData[playerid][pAdminname]);
	return 1;
}

CMD:respawnsana(playerid, params[])
{
	if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 3)
			return PermissionError(playerid);

	foreach(new vehid : FVehicle)
    {
        if (IsValidVehicle(FactionVehicle[vehid][fVehicle]))
        {
            if(FactionVehicle[vehid][fVehicleFaction] == 4)
            {
                foreach(new i : Player)
                {
                    if(GetPlayerState(i) != PLAYER_STATE_DRIVER && GetPlayerVehicleID(i) != vehid)
                    {
                        DestroyVehicle(FactionVehicle[vehid][fVehicle]), FactionVehicle[vehid][fVehicle] = INVALID_VEHICLE_ID;
                        DestroyDynamicObject(FactionVehicle[vehid][fVehicleObject]);
                    }
                }
            }
        }
    }
	SendStaffMessage(COLOR_RED, "AdmCmd: Admin "YELLOW_E"%s "WHITE_E"has respawned vehicle sana.", pData[playerid][pAdminname]);
	return 1;
}

CMD:respawndmv(playerid, params[])
{
	if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 3)
			return PermissionError(playerid);
			
	for(new x;x<sizeof(DmvVeh);x++)
	{
		if(IsVehicleEmpty(DmvVeh[x]))
		{
			SetVehicleToRespawn(DmvVeh[x]);
			SetValidVehicleHealth(DmvVeh[x], 2000);
			SetVehicleFuel(DmvVeh[x], 1000);
			SwitchVehicleDoors(DmvVeh[x], false);
		}
	}
	SendStaffMessage(COLOR_RED, "Admin %s has respawned DMV vehicles.", pData[playerid][pAdminname]);
	return 1;
}