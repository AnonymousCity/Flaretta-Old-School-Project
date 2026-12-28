//Job Taxi
CreateJoinTaxiPoint()
{
	//JOBS
	new strings[128];
	CreateDynamicPickup(1239, 23, -2159.04, 640.36, 1052.38, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[TAXI JOBS]\n{ffffff}Jadilah Pekerja Taxi disini\n{7fff00}/getjob /accept job\nUse: /takefood\nAmbil sesuai pesanan pelanggan");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, -2159.04, 640.36, 1052.38, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Taxi

}

#define MAX_ORDER (10)
#define MAX_TAXI_ORDERS 100

enum taxiData {
	bool:taxiExists,
	taxiType,
	taxiPlayer,
	taxiCallerID,
	taxiCallerName[MAX_PLAYER_NAME],
	taxiCallerPhone,
	Float:taxiPosX,
	Float:taxiPosY,
	Float:taxiPosZ,
	taxiZone[32],
	TaxiTime,
	OrderUsed
};
new TaxiData[MAX_TAXI_ORDERS][taxiData];
new TaxiOrderIndex[MAX_PLAYERS][MAX_TAXI_ORDERS];

new TaxiOrders[MAX_PLAYERS][taxiData];

//Taxi
CMD:taxiduty(playerid, params[])
{
	if(pData[playerid][pJob] == 1 || pData[playerid][pJob2] == 1)
	{
		new modelid = GetVehicleModel(GetPlayerVehicleID(playerid));

		if(modelid != 438 && modelid != 420)
			return Error(playerid, "Kamu harus berada didalam Taxi.");

		if(pData[playerid][pTaxiDuty] == 0)
		{
			pData[playerid][pTaxiDuty] = 1;

			TaxiLabel[playerid] = Create3DTextLabel("Taxi", COLOR_YELLOW, 0.0, 0.0, 0.0, 15.0, 0);
			Attach3DTextLabelToPlayer(TaxiLabel[playerid], playerid, 0.0, 0.0, 0.3);

			SetPlayerColor(playerid, COLOR_YELLOW);
			SendClientMessageToAllEx(COLOR_YELLOW, "[TAXI]"WHITE_E"[ %s sedang On duty ] {ffffff}Gunakan {7fffd4}[ /call 933 ] {ffffff}untuk memanggil taksi", ReturnName(playerid));
		}
		else
		{
			pData[playerid][pTaxiDuty] = 0;
			Delete3DTextLabel(TaxiLabel[playerid]);
			SetPlayerColor(playerid, COLOR_WHITE);
			Servers(playerid, "Anda off duty!");
		}
	}
	else return Error(playerid, "Anda bukan pekerja taxi driver.");
	return 1;
}

stock GetPlayerZoneName(playerid, output[], size = sizeof(output))
{
	new Float:x, Float:y, Float:z;
	GetPlayerPos(playerid, x, y, z);

	new city[28];
	//GetZoneName(x, y, z, city, sizeof(city));

	format(output, size, "%s", city);
}

CheckPassengers(vehicleid)
{
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
		if(IsPlayerInAnyVehicle(i))
		{
			if(GetPlayerVehicleID(i) == vehicleid && i != GetVehicleDriver(vehicleid))
			{

				return 1;

			}
		}
	}
	return 0;
}
stock SendTaxiCallNotification(callerid)
{
	new lstr[256], pname[MAX_PLAYER_NAME];
	new zone[MAX_ZONE_NAME];
	new otherid;
	GetPlayer3DZone(otherid, zone, sizeof(zone));

	GetPlayerName(callerid, pname, sizeof(pname));

	foreach (new i : Player)
	{
		if (pData[i][pJob] == 1 || pData[i][pJob2] == 1)
		{
			SendClientMessage(i, 0x00FF00FF, "|__________ TAXI CALL __________|");

			format(lstr, sizeof(lstr), "Caller: (ID: %d) %s (Ph: %d) Current Location: %s (Type '/taximenu' to accept)", callerid, pname, pData[callerid][pPhone], zone);
			SendClientMessage(i, -1, lstr);
		}
	}
	return 1;
}
/*Taxi_Add(playerid, type = 1)
{
    for (new i = 0; i != MAX_ORDER; i ++)
    {
        if(!TaxiData[i][taxiExists])
        {
            TaxiData[i][taxiExists] = true;
            TaxiData[i][taxiType] = type;
            TaxiData[i][taxiPlayer] = playerid;
            return i;
        }
    }
    return -1;
}*/

stock Taxi_Remove(taxiorderid)
{
	if(taxiorderid != -1 && TaxiData[taxiorderid][taxiExists])
	{
		TaxiData[taxiorderid][taxiExists] = false;
		TaxiData[taxiorderid][taxiPlayer] = INVALID_PLAYER_ID;
	}
	return 1;
}

CMD:fare(playerid, params[])
{
	if(pData[playerid][pTaxiDuty] == 0)
		return Error(playerid, "Anda harus On duty taxi.");

	new vehicleid = GetPlayerVehicleID(playerid);
	new modelid = GetVehicleModel(vehicleid);

	if(modelid != 438 && modelid != 420)
		return Error(playerid, "Anda harus mengendarai taxi.");

	if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
		return Error(playerid, "Anda bukan driver.");


	if(pData[playerid][pFare] == 0)
	{
		if(CheckPassengers(vehicleid) != 1) return Error(playerid,"Tidak ada penumpang!");
		GetPlayerPos(playerid, Float:pData[playerid][pFareOldX], Float:pData[playerid][pFareOldY], Float:pData[playerid][pFareOldZ]);
		pData[playerid][pFareTimer] = SetTimerEx("FareUpdate", 1000, true, "ii", playerid, GetVehiclePassenger(vehicleid));
		pData[playerid][pFare] = 1;
		pData[playerid][pTotalFare] = 5;
		new formatted[128];
		format(formatted,128,"%s", FormatMoney(pData[playerid][pTotalFare]));
		TextDrawShowForPlayer(playerid, TDEditor_TD[11]);
		TextDrawShowForPlayer(playerid, DPvehfare[playerid]);
		TextDrawSetString(DPvehfare[playerid], formatted);
		Info(playerid, "Anda telah mengaktifkan taxi fare, silahkan menuju ke tempat tujuan!");
		//passanger
		TextDrawShowForPlayer(GetVehiclePassenger(vehicleid), TDEditor_TD[11]);
		TextDrawShowForPlayer(GetVehiclePassenger(vehicleid), DPvehfare[GetVehiclePassenger(vehicleid)]);
		TextDrawSetString(DPvehfare[GetVehiclePassenger(vehicleid)], formatted);
		Info(GetVehiclePassenger(vehicleid), "Taxi fare telah aktif!");
	}
	else
	{
		TextDrawHideForPlayer(playerid, TDEditor_TD[11]);
		TextDrawHideForPlayer(playerid, DPvehfare[playerid]);
		KillTimer(pData[playerid][pFareTimer]);
		Info(playerid, "Anda telah menonaktifkan taxi fare pada total: {00FF00}%s", FormatMoney(pData[playerid][pTotalFare]));
		//passanger
		Info(GetVehiclePassenger(vehicleid), "Taxi fare telah di non aktifkan pada total: {00FF00}%s", FormatMoney(pData[playerid][pTotalFare]));
		TextDrawHideForPlayer(GetVehiclePassenger(vehicleid), TDEditor_TD[11]);
		TextDrawHideForPlayer(GetVehiclePassenger(vehicleid), DPvehfare[GetVehiclePassenger(vehicleid)]);
		pData[playerid][pFare] = 0;
		pData[playerid][pTotalFare] = 0;
	}
	return 1;
}


function FareUpdate(playerid, passanger)
{
	new formatted[128];
	GetPlayerPos(playerid,pData[playerid][pFareNewX],pData[playerid][pFareNewY],pData[playerid][pFareNewZ]);
	new Float:totdistance = GetDistanceBetweenPoints(pData[playerid][pFareOldX],pData[playerid][pFareOldY],pData[playerid][pFareOldZ], pData[playerid][pFareNewX],pData[playerid][pFareNewY],pData[playerid][pFareNewZ]);
	if(totdistance > 300.0)
	{
		new argo = RandomEx(4, 10);
		pData[playerid][pTotalFare] += argo;
		format(formatted,128,"%s", FormatMoney(pData[playerid][pTotalFare]));
		TextDrawShowForPlayer(playerid, DPvehfare[playerid]);
		TextDrawSetString(DPvehfare[playerid], formatted);
		GetPlayerPos(playerid,Float:pData[playerid][pFareOldX],Float:pData[playerid][pFareOldY],Float:pData[playerid][pFareOldZ]);
		//passanger
		TextDrawShowForPlayer(passanger, DPvehfare[passanger]);
		TextDrawSetString(DPvehfare[passanger], formatted);
	}
	return 1;
}

CMD:taxioderacc(playerid, params[])
{
	if(pData[playerid][pTaxiDuty] == 0)
		return Error(playerid, "Anda harus On duty taxi.");

	new taxiorderid;
	if(sscanf(params,"ds[32]", taxiorderid))
		return Usage(playerid, "/taxioderacc [order id]");

	if((taxiorderid < 0 || taxiorderid >= MAX_ORDER) || !TaxiData[taxiorderid][taxiExists])
		return Error(playerid, "ID ask is not listed, please check in /taximenu until %d.", MAX_ORDER);

	Info(playerid, "You have successfully taken the order, see the location on the Map!.");
	new zone[MAX_ZONE_NAME];
	new otherid;
	GetPlayer3DZone(otherid, zone, sizeof(zone));
	new Float:sX, Float:sY, Float:sZ;
	GetPlayerPos(otherid, sX, sY, sZ);
	SetPlayerCheckpoint(playerid, sX, sY, sZ, 5.0);

	Taxi_Remove(taxiorderid);
	return 1;
}

/*ShowTaxiOrderList(playerid)
{
    new gstr[1024], lstr[128], mstr[64];
    new bool:found = false;
    new idx = 0;

    // Reset mapping agar tidak tertukar antar buka dialog
    for (new j = 0; j < MAX_ORDER; j++)
    {
        TaxiOrderIndex[playerid][j] = -1;
    }

    for (new i = 0; i < MAX_ORDER; i++)
    {
        if (!TaxiData[i][taxiExists]) continue;

        found = true;

        // Simpan index asli dari TaxiData untuk mapping ke listitem
        TaxiOrderIndex[playerid][idx] = i;
        idx++;

        new order_owner = TaxiData[i][taxiPlayer];

        // Buat informasi untuk kolom ketiga (sekarang termasuk nama dan nomor HP)
        format(mstr, sizeof(mstr), "Name: %s, Ph: %d", TaxiData[i][taxiCallerName], TaxiData[i][taxiCallerPhone]);

        // Format baris untuk dialog
        format(lstr, sizeof(lstr), "#%d\t%s\t%s\n", order_owner, pData[order_owner][pName], mstr);
        strcat(gstr, lstr, sizeof(gstr));
    }

    if (!found)
        return Error(playerid, "There are no orders in the list.");

    ShowPlayerDialog(playerid, DIALOG_ORDER_TAXI, DIALOG_STYLE_TABLIST_HEADERS, "Order Taxi", gstr, "Next", "Cancel");

    // Debug mapping (optional, bisa dihapus nanti)
    for (new d = 0; d < idx; d++)
    {
        printf("MAPPING: playerid %d listitem %d -> taxiIndex %d", playerid, d, TaxiOrderIndex[playerid][d]);
    }
}*/

stock ShowTaxiOrderList(playerid)
{
	new dialogStr[1024], line[128];
	new idx = 0;

	for (new i = 0; i < MAX_TAXI_ORDERS; i++)
	{
		if (TaxiData[i][taxiExists])
		{
			format(line, sizeof(line), "%s (Location: %s)\n", TaxiData[i][taxiCallerName], GetLocation(TaxiData[i][taxiPosX], TaxiData[i][taxiPosY], TaxiData[i][taxiPosZ]));
			strcat(dialogStr, line);
			TaxiOrderIndex[playerid][idx++] = i;
		}
	}

	if (idx == 0)
		return ShowPlayerDialog(playerid, DIALOG_ORDER_TAXI, DIALOG_STYLE_MSGBOX, "Order Taxi", "Tidak ada order saat ini.", "Tutup", "");

	ShowPlayerDialog(playerid, DIALOG_ORDER_TAXI, DIALOG_STYLE_LIST, "Daftar Order Taxi", dialogStr, "Lihat", "Batal");
	return 1;
}

stock CreateTaxiRequest(playerid)
{
	new orderID = -1;
	for (new i = 0; i < MAX_TAXI_ORDERS; i++)
	{
		if (!TaxiData[i][taxiExists])
		{
			orderID = i;
			break;
		}
	}

	if (orderID == -1)
		return Error(playerid, "Maaf, semua slot order penuh.");

	GetPlayerName(playerid, TaxiData[orderID][taxiCallerName], MAX_PLAYER_NAME);
	TaxiOrders[playerid][OrderUsed] = true;
	TaxiOrders[playerid][TaxiTime] = 600;
	TaxiData[orderID][taxiCallerID] = playerid;
	TaxiData[orderID][taxiCallerPhone] = 933;
	TaxiData[orderID][taxiExists] = true;

	GetPlayerPos(playerid, TaxiData[orderID][taxiPosX], TaxiData[orderID][taxiPosY], TaxiData[orderID][taxiPosZ]);
	//GetPlayerZoneName(playerid, TaxiData[orderID][taxiZone], sizeof(TaxiData[][taxiZone]));

	Info(playerid, "Anda telah memanggil taksi. Silakan tunggu driver mendekat.");
	return 1;
}

CMD:taximenu(playerid, params[])
{
	if (!pData[playerid][pTaxiDuty])
		return Error(playerid, "Anda harus On duty sebagai taxi driver.");

	new callerid = pData[playerid][pLastCaller];

	if (!IsPlayerConnected(callerid))
	{
		SendClientMessage(playerid, COLOR_GREY, "Penelepon tidak lagi online.");
		return 1;
	}

	pData[playerid][pCurrentTaxiCaller] = callerid;

	ShowPlayerDialog(playerid, DIALOG_TAXI_MENU, DIALOG_STYLE_LIST, "Taxi Menu", "Setup Fare\nOrder Taxi\nTrack Order", "Select", "Cancel");
	return 1;
}