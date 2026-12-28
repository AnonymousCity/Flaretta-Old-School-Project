//spec
new PlayerText: SpectatorInfoTD[MAX_PLAYERS][8];

LoadTdSpec(playerid)
{
    // spec Info
    SpectatorInfoTD[playerid][0] = CreatePlayerTextDraw(playerid, 214.000, 306.000, "LD_BUM:blkdot");
    PlayerTextDrawTextSize(playerid, SpectatorInfoTD[playerid][0], 209.000, 129.000);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][0], 150);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][0], 255);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][0], 4);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][0], 1);

    SpectatorInfoTD[playerid][1] = CreatePlayerTextDraw(playerid, 320.000, 310.000, "~g~Cecep_Sugeni_(100)");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][1], 0.379, 1.399);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][1], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][1], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][1], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][1], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][1], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][1], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][1], 1);

    SpectatorInfoTD[playerid][2] = CreatePlayerTextDraw(playerid, 320.000, 333.000, "Cash:~y~_$50.00");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][2], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][2], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][2], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][2], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][2], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][2], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][2], 1);

    SpectatorInfoTD[playerid][3] = CreatePlayerTextDraw(playerid, 320.000, 349.000, "HP:~y~_100.0");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][3], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][3], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][3], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][3], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][3], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][3], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][3], 1);

    SpectatorInfoTD[playerid][4] = CreatePlayerTextDraw(playerid, 320.000, 364.000, "AM:~y~_95.0");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][4], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][4], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][4], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][4], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][4], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][4], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][4], 1);

    SpectatorInfoTD[playerid][5] = CreatePlayerTextDraw(playerid, 320.000, 379.000, "Int:~y~7_~w~WID:~y~15");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][5], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][5], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][5], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][5], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][5], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][5], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][5], 1);

    SpectatorInfoTD[playerid][6] = CreatePlayerTextDraw(playerid, 320.000, 394.000, "Keys:~y~_0");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][6], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][6], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][6], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][6], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][6], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][6], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][6], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][6], 1);

    SpectatorInfoTD[playerid][7] = CreatePlayerTextDraw(playerid, 320.000, 412.000, "FPS:~y~_52_~w~Ping:~y~_102ms");
    PlayerTextDrawLetterSize(playerid, SpectatorInfoTD[playerid][7], 0.328, 1.500);
    PlayerTextDrawAlignment(playerid, SpectatorInfoTD[playerid][7], 2);
    PlayerTextDrawColor(playerid, SpectatorInfoTD[playerid][7], -1);
    PlayerTextDrawSetShadow(playerid, SpectatorInfoTD[playerid][7], 1);
    PlayerTextDrawSetOutline(playerid, SpectatorInfoTD[playerid][7], 1);
    PlayerTextDrawBackgroundColor(playerid, SpectatorInfoTD[playerid][7], 150);
    PlayerTextDrawFont(playerid, SpectatorInfoTD[playerid][7], 1);
    PlayerTextDrawSetProportional(playerid, SpectatorInfoTD[playerid][7], 1);
}

ShowTextdrawSpec(playerid, bool:status)
{
    if(!status)
	{
		for(new i = 0; i < 8; i ++) {
			PlayerTextDrawHide(playerid, SpectatorInfoTD[playerid][i]);
		}
	}
	else
	{
		for(new i = 0; i < 8; i ++) {
			PlayerTextDrawShow(playerid, SpectatorInfoTD[playerid][i]);
		}
	}
	return 1;
}

stock GetHealth(playerid)
{
	new Float:health;
	GetPlayerHealth(playerid, health);
	return floatround(health);
}

stock GetArmor(playerid)
{
	new Float:armor;
 	GetPlayerArmour(playerid, armor);
	return floatround(armor);
}

CMD:spec(playerid, params[])
{
    if(pData[playerid][pAdmin] < 1)
		if(pData[playerid][pHelper] < 2)
			return PermissionError(playerid);

	if(pData[playerid][pAdminDuty] != 1) return Error(playerid, "Anda harus on duty Sebagai Administrator");

    if(!isnull(params) && !strcmp(params, "off", true))
    {
        if(GetPlayerState(playerid) != PLAYER_STATE_SPECTATING)
            return Error(playerid, "You are not spectating any player.");

		pData[pData[playerid][pSpec]][playerSpectated]--;
        PlayerSpectatePlayer(playerid, INVALID_PLAYER_ID);
        PlayerSpectateVehicle(playerid, INVALID_VEHICLE_ID);

        SetSpawnInfo(playerid, 0, pData[playerid][pSkin], pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ], pData[playerid][pPosA], 0, 0, 0, 0, 0, 0);
        TogglePlayerSpectating(playerid, false);
		pData[playerid][pSpec] = -1;
		ShowTextdrawSpec(playerid, false);

        return Servers(playerid, "You are no longer in spectator mode.");
    }
	new otherid;
    if(sscanf(params, "u", otherid))
        return Usage(playerid, "/spectate [playerid/PartOfName] - Type '/spec off' to stop spectating.");

    if(!IsPlayerConnected(otherid))
        return Error(playerid, "Player belum masuk!");
		
	//if(otherid == playerid)
		//return Error(playerid, "You can't spectate yourself bro..");

    if(pData[playerid][pAdmin] < pData[otherid][pAdmin])
        return Error(playerid, "You can't spectate admin higher than you.");
		
	if(pData[otherid][pSpawned] == 0)
	{
	    Error(playerid, "%s(%i) isn't spawned!", pData[otherid][pName], otherid);
	    return true;
	}

    if(GetPlayerState(playerid) != PLAYER_STATE_SPECTATING)
    {
        GetPlayerPos(playerid, pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ]);
        GetPlayerFacingAngle(playerid, pData[playerid][pPosA]);

        pData[playerid][pInt] = GetPlayerInterior(playerid);
        pData[playerid][pWorld] = GetPlayerVirtualWorld(playerid);
    }
    SetPlayerInterior(playerid, GetPlayerInterior(otherid));
    SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(otherid));

    TogglePlayerSpectating(playerid, 1);

    if(IsPlayerInAnyVehicle(otherid))
	{
		new vID = GetPlayerVehicleID(otherid);
        PlayerSpectateVehicle(playerid, GetPlayerVehicleID(otherid));
		if(GetPlayerState(otherid) == PLAYER_STATE_DRIVER)
	    {
	    	Servers(playerid, "You are now spectating %s(%i) who is driving a %s(%d).", pData[otherid][pName], otherid, GetVehicleModelName(GetVehicleModel(vID)), vID);
		}
		else
		{
		    Servers(playerid, "You are now spectating %s(%i) who is a passenger in %s(%d).", pData[otherid][pName], otherid, GetVehicleModelName(GetVehicleModel(vID)), vID);
		}
	}
    else
	{
        PlayerSpectatePlayer(playerid, otherid);
	}
	pData[otherid][playerSpectated]++;
	ShowTextdrawSpec(playerid, true);
    SendStaffMessage(COLOR_LIGHTRED, "%s now spectating %s (ID: %d).", pData[playerid][pAdminname], pData[otherid][pName], otherid);
    Servers(playerid, "You are now spectating %s (ID: %d).", pData[otherid][pName], otherid);
    pData[playerid][pSpec] = otherid;
    return 1;
}