#include <YSI\y_hooks>
hook OnGameModeInit()
{
	new objectcourier;
	CourierVehicle[0] = AddStaticVehicle(498,1810.2512,-2023.3713,13.2477,178.8721,2,1);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[0], -1.210, -0.670, 0.900, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[0], 1.216, -0.709, 0.870, 0.000, 0.000, 179.700);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[0], -1.221, -1.271, 0.400, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[0], 1.230, -0.229, 0.320, 0.000, 0.000, 179.800);

	CourierVehicle[1] = AddStaticVehicle(498,1806.4646,-2023.3853,13.2360,178.7234,2,1);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[1], -1.210, -0.670, 0.900, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[1], 1.216, -0.709, 0.870, 0.000, 0.000, 179.700);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[1], -1.221, -1.271, 0.400, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[1], 1.230, -0.229, 0.320, 0.000, 0.000, 179.800);


	CourierVehicle[2] = AddStaticVehicle(498,1802.8726,-2023.2373,13.2253,180.4355,2,1);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[2], -1.210, -0.670, 0.900, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[2], 1.216, -0.709, 0.870, 0.000, 0.000, 179.700);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[2], -1.221, -1.271, 0.400, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[2], 1.230, -0.229, 0.320, 0.000, 0.000, 179.800);

	CourierVehicle[3] = AddStaticVehicle(498,1799.3228,-2023.1688,13.2148,180.9726,2,1);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[3], -1.210, -0.670, 0.900, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "AMAZING", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[3], 1.216, -0.709, 0.870, 0.000, 0.000, 179.700);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[3], -1.221, -1.271, 0.400, 0.000, 0.000, 0.000);
	objectcourier = CreateDynamicObject(18667,0.0,0.0,-1000.0,0.0,0.0,0.0,0,0,-1,300.0,300.0);
	SetDynamicObjectMaterialText(objectcourier, 0, "PRIME", 130, "Courier New", 110, 1, -1, 0, 0);
	AttachDynamicObjectToVehicle(objectcourier, CourierVehicle[3], 1.230, -0.229, 0.320, 0.000, 0.000, 179.800);

}

IsACourierVeh(carid)
{
	for(new v = 0; v < sizeof(CourierVehicle); v++)
	{
		if(carid == CourierVehicle[v]) return 1;
	}
	return 0;
}


Dialog:CourierSidejob(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		if(pData[playerid][pDelayCourier] > 0) return Error(playerid, "Kamu harus menunggu %d Menit untuk menjadi pengantar paket", pData[playerid][pDelayCourier]/60);
		//SendCustomMessage(playerid, "SIDEJOB", "Icon merah {FFFFFF}di radar map adalah lokasi pengiriman paket ke rumah");
		//SendCustomMessage(playerid, "SIDEJOB", "Setelah sampai rumah, keluar dari kendaraan lalu antar paket ke pintu rumah");
		//SendCustomMessage(playerid, "SIDEJOB", "Jika sudah mengantar 10 paket, mohon kembalikan kendaraan ke tempat awal");
		SendCustomMessage(playerid, "SIDEJOB", "Silahkan antarkan paket ke rumah yang sudah ditandai pada MAP.");
		new String2[212];
		format(String2,sizeof(String2),"Deliveries~n~%d/10", CourierCount[playerid]);
		PlayerTextDrawSetString(playerid, PlayerCrate[playerid][1], String2);

		TextDrawShowForPlayer(playerid, PlayerCrateTD);
		PlayerTextDrawShow(playerid, PlayerCrate[playerid][0]);
		PlayerTextDrawShow(playerid, PlayerCrate[playerid][1]);

		CourierJob[playerid] = true;
		CourierCount[playerid] = 0;
		pData[playerid][pInsidejob] = 5;
		new rand[10], count = 0;
		foreach(new hid : Houses) count++;
		for(new id = 0; id < 10; id++)
		{
			rand[id] = RandomEx(0, count);
			if(rand[id] == rand[id]) rand[id] = RandomEx(0, count);
			CourierStatus[playerid][id] = false;
			CourierID[playerid][id] = rand[id];

			CourierPlayerX[playerid][id] = hData[CourierID[playerid][id]][hExtposX];
			CourierPlayerY[playerid][id] = hData[CourierID[playerid][id]][hExtposY];
			CourierPlayerZ[playerid][id] = hData[CourierID[playerid][id]][hExtposZ];
			SetPlayerMapIcon(playerid, 50+id, CourierPlayerX[playerid][id], CourierPlayerY[playerid][id], CourierPlayerZ[playerid][id], 0, COLOR_RED, MAPICON_GLOBAL);
			//MapIconCourier[playerid][id] = CreateDynamicMapIcon(CourierPlayerX[playerid][id], CourierPlayerY[playerid][id], CourierPlayerZ[playerid][id], 0, COLOR_RED, _, _, playerid, _, MAPICON_GLOBAL);
		}
	}
	else
	{
		RemovePlayerFromVehicle(playerid);
		SetVehicleToRespawn(GetPlayerVehicleID(playerid));
	}
	return 1;
}


ptask CourierTimer[1000](playerid)
{
	if(CourierJob[playerid] && !IsPlayerInAnyVehicle(playerid) && CourierCrate[playerid])
	{
		TimerCourier[playerid]--;

		new str[256];
		format(str, sizeof(str), "~w~Return To Vehicle ~n~in ~y~%d seconds", TimerCourier[playerid]);
		GameTextForPlayer(playerid, str, 1000, 6);
		PlayerPlaySound(playerid, 1056, 0.0, 0.0, 0.0);

		if(TimerCourier[playerid] == 0)
		{
			TimerCourier[playerid] = 0;
			CourierJob[playerid] = false;

			SetVehicleToRespawn(pData[playerid][pLastCar]);
			AddPlayerSalary(playerid, "San Andreas Express", 4000);

			SendClientMessageEx(playerid, COLOR_ARWIN, "COURIER: {ffffff}Courier sidejob failed, {3BBD44}$40.00 {ffffff}has been issued for your next paycheck");
			SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: {ffffff}Your salary statement has been updated, please check command {ffff00}'/mysalary'");

			CourierCount[playerid] = 0;
			CourierCrate[playerid] = 0;
			pData[playerid][pInsidejob] = 0;
			RemovePlayerAttachedObject(playerid, 9);
			pData[playerid][pDelayCourier] = 1800;

			for(new i = 0; i < 2; i++)
			{
				TextDrawHideForPlayer(playerid, PlayerCrateTD);
				PlayerTextDrawHide(playerid, PlayerCrate[playerid][i]);
			}

			for(new id; id < 10; id++)
				CourierStatus[playerid][id] = false;
		}
	}
	return 1;
}

#include <YSI\y_hooks>
hook OnPlayerConnect(playerid)
{
	TimerCourier[playerid] = 0;
	CourierCrate[playerid] = 0;
	CourierCount[playerid] = 0 ;
	CourierJob[playerid] = false;
	for(new i; i < 10; i++)
	{
		CourierStatus[playerid][i] = false;
		MapIconCourier[playerid][i] = -1;
	}
	return 1;
}

hook OnPlayerDisconnect(playerid, reason)
{
	if(CourierJob[playerid] && CourierCrate[playerid])
	{
		TimerCourier[playerid] = 0;
		CourierJob[playerid] = false;
		SetVehicleToRespawn(pData[playerid][pLastCar]);
		CourierCount[playerid] = 0;
		CourierCrate[playerid] = 0;
		RemovePlayerAttachedObject(playerid, 9);
		for(new i = 0; i < 2; i++)
		{
			TextDrawHideForPlayer(playerid, PlayerCrateTD);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][i]);
		}
		for(new id; id < 10; id++) CourierStatus[playerid][id] = false;
	}
	return 1;
}

hook OnPlayerEnterRaceCP(playerid)
{
	if(CourierJob[playerid] && CourierCrate[playerid] == 1 && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
	{
		CourierCrate[playerid] = 2;
		SetPlayerSpecialAction(playerid,SPECIAL_ACTION_CARRY);
		SetPlayerAttachedObject(playerid, 9, 1220, 1, 0.002953, 0.469660, -0.009797, 269.851104, 34.443557, 0.000000, 0.804894, 0.800000, 0.822361 );
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(CourierJob[playerid] && CourierCount[playerid] == 10 && IsACourierVeh(GetPlayerVehicleID(playerid)) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
	{
		for(new i = 0; i < 2; i++)
		{
			TextDrawHideForPlayer(playerid, PlayerCrateTD);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][i]);
		}
		AddPlayerSalary(playerid, "San Andreas Express", 4000);
		SendClientMessageEx(playerid, COLOR_ARWIN, "COURIER: {ffffff}Courier sidejob completed, {3BBD44}$40.00 {ffffff}has been issued for your next paycheck");
		SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: {ffffff}Your salary statement has been updated, please check command {ffff00}'/mysalary'");
		TimerCourier[playerid] = 0;
		CourierJob[playerid] = false;
		CourierCount[playerid] = 0;
		pData[playerid][pInsidejob] = 0;
		RemovePlayerFromVehicle(playerid);
		SetVehicleToRespawn(GetPlayerVehicleID(playerid));
		pData[playerid][pDelayCourier] = 1800;
		DisablePlayerRaceCheckpoint(playerid);
	}
	return 1;
}