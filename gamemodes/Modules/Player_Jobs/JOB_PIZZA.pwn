//======== Pizza ===========
new SedangAnterPizza[MAX_PLAYERS];

new PizzaVeh[4];

AddPizzaVehicle()
{
	PizzaVeh[0] = CreateVehicle(448, 2097.8132, -1801.0336, 13.3828, 90.4882, 3, 3, VEHICLE_RESPAWN);
	PizzaVeh[1] = CreateVehicle(448, 2097.4968, -1799.1537, 13.3889, 85.5582, 3, 3, VEHICLE_RESPAWN);
	PizzaVeh[2] = CreateVehicle(448, 2097.2063, -1797.0315, 13.3889, 91.6577, 3, 3, VEHICLE_RESPAWN);
	PizzaVeh[3] = CreateVehicle(448, 2097.0862, -1795.3657, 13.3889, 92.7439, 3, 3, VEHICLE_RESPAWN);
}

IsAPizzaVeh(carid)
{
	for(new v = 0; v < sizeof(PizzaVeh); v++) {
		if(carid == PizzaVeh[v]) return 1;
	}
	return 0;
}

CMD:getpizza(playerid, params[])
{
	new vehicleid = GetPlayerVehicleID(playerid);
	if(!IsPlayerInRangeOfPoint(playerid,3, 2102.2874, -1803.4904, 13.5547)) return Error(playerid, "Kamu Tidak Di Tempat Ambil Pizza");
	{
		if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER && !IsAPizzaVeh(vehicleid)) return Error(playerid, "Kamu Tidak Sedang Menaiki Pizza Kendaraan!");
		if(SedangAnterPizza[playerid] == 1)
			return Error(playerid, "Kamu sedang membawa pizza!");

		if(pData[playerid][pPizzaTime] > 0)
		{
			Error(playerid, "Anda harus menunggu "YELLOW_E"%d "WHITE_E"detik lagi.", pData[playerid][pPizzaTime]);
			return 1;
		}
		new houseid = random(100);
		houseid += 25;
		SetPlayerCheckpoint(playerid, hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ], 4.0);

		SendClientMessageEx(playerid, COLOR_ARWIN,"PIZZA JOB: {FFFFFF}Pergi ke rumah no. %d (checkpoint ditandai di map)",houseid);
		SetPlayerAttachedObject(playerid, 1 , 2814, 1,0.11,0.36,0.0,0.0,90.0);
		SedangAnterPizza[playerid] =1;
		return 1;
	}
}
