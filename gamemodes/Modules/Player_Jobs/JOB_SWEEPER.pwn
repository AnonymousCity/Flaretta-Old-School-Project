#include <YSI\y_hooks>

#define MAX_SWEEPER_VEHICLES 3

enum sweeperrute
{
	sweeper_rute,
	sweeper_finish,
	Float:sweeper_posx,
	Float:sweeper_posy,
	Float:sweeper_posz
};
new SweepVeh[MAX_SWEEPER_VEHICLES];

stock const SweeperRute[][sweeperrute] =
{
	{0, 0, 1299.5275, -1860.8693, 13.3807}, // sweep1
	{0, 0, 1327.2460, -1855.4475, 13.1977}, // sweep2
	{0, 0, 1470.6664, -1874.9772, 13.1970}, // sweep3
	{0, 0, 1677.3230, -1868.5210, 13.2088}, // sweep4
	{0, 0, 1693.1381, -1815.0498, 13.2144}, // sweep5
	{0, 0, 1824.3843, -1829.7762, 13.2286}, // sweep6
	{0, 0, 1826.8539, -1754.6660, 13.2009}, // sweep7
	{0, 0, 2083.7615, -1754.2650, 13.2213}, // sweep8
	{0, 0, 2079.3792, -1609.8480, 13.1981}, // sweep9
	{0, 0, 2001.0743, -1614.8497, 13.2074}, // sweep10
	{0, 0, 1998.3728, -1749.6016, 13.2113}, // sweep11
	{0, 0, 1818.8531, -1755.9607, 13.2107}, // sweep12
	{0, 0, 1818.1171, -1829.9132, 13.2345}, // sweep13
	{0, 0, 1687.2653, -1814.3210, 13.2031}, // sweep14
	{0, 0, 1675.8917, -1863.8844, 13.2203}, // sweep15
	{0, 0, 1365.5328, -1866.7310, 13.2140}, // sweep16
	{0, 0, 1304.1802, -1850.8949, 13.2020}, // sweep17
	{0, 1, 1298.8824, -1865.7700, 13.3645}, // sweep18finish
	{1, 0, 1300.1389, -1862.2128, 13.2597}, // sweep2cp1
	{1, 0, 1294.4298, -1849.9686, 13.1080}, // sweep2cp2
	{1, 0, 1246.9657, -1849.8970, 13.1079}, // sweep2cp3
	{1, 0, 1182.3009, -1849.2289, 13.1278}, // sweep2cp4
	{1, 0, 1172.7251, -1709.9861, 13.3394}, // sweep2cp5
	{1, 0, 1039.7939, -1709.9081, 13.1156}, // sweep2cp6
	{1, 0, 1034.2249, -1569.9915, 13.1158}, // sweep2cp7
	{1, 0, 920.0427, -1568.1366, 13.1079}, // sweep2cp8
	{1, 0, 920.2336, -1420.9106, 12.9622}, // sweep2cp9
	{1, 0, 920.4272, -1343.8693, 13.0144}, // sweep2cp10
	{1, 0, 914.6095, -1319.9713, 13.2191}, // sweep2cp11
	{1, 0, 745.6188, -1317.2736, 13.1157}, // sweep2cp12
	{1, 0, 656.7095, -1316.9026, 13.1194}, // sweep2cp13
	{1, 0, 625.4764, -1323.0812, 13.2968}, // sweep2cp14
	{1, 0, 631.5995, -1404.6677, 13.0608}, // sweep2cp15
	{1, 0, 708.0999, -1408.5051, 13.1049}, // sweep2cp16
	{1, 0, 1060.4916, -1409.8945, 13.1170}, // sweep2cp17
	{1, 0, 1037.5632, -1715.1333, 13.1157}, // sweep2cp18
	{1, 0, 1172.9399, -1716.0537, 13.3767}, // sweep2cp19
	{1, 0, 1175.6410, -1854.7562, 13.1235}, // sweep2cp20
	{1, 0, 1298.9684, -1857.1763, 13.3828}, // sweep2cp21
	{1, 1, 1299.2594, -1868.5696, 13.5469}, // sweep2finish
	{2, 0, 1300.2809, -1866.9883, 13.2517}, // sweep3cp1
	{2, 0, 1306.4879, -1854.9080, 13.0877}, // sweep3cp2
	{2, 0, 1350.6901, -1865.2000, 13.0873}, // sweep3cp3
	{2, 0, 1489.2313, -1874.7476, 13.0885}, // sweep3cp4
	{2, 0, 1572.0930, -1867.8870, 13.0874}, // sweep3cp5
	{2, 0, 1569.1583, -1729.7496, 13.0883}, // sweep3cp6
	{2, 0, 1531.7275, -1727.8190, 13.0868}, // sweep3cp7
	{2, 0, 1524.9589, -1589.5061, 13.0884}, // sweep3cp8
	{2, 0, 1405.7129, -1589.6118, 13.0613}, // sweep3cp9
	{2, 0, 1310.1050, -1720.8547, 13.0873}, // sweep3cp11
	{2, 0, 1309.8033, -1835.6211, 13.0869}, // sweep3cp12
	{2, 0, 1301.8741, -1851.3246, 13.0887}, // sweep3cp13
	{2, 1, 1299.5701, -1867.7777, 13.2513}  // sweep3finish
};


Dialog:DialogSweeper(playerid, response, listitem, inputtext[])
{
	if(response)
	{
		switch(listitem)
		{
			case 0:
			{
				if(DialogSweeper[0] == false) // Kalau False atau tidak dipilih
				{
					DialogSweeper[0] = true; // Dialog 0 telah di pilih
					DialogSaya[playerid][0] = true;
					SweeperSteps[playerid][0] = 1;
					KerjaSweeper[playerid] = 1;
					pData[playerid][pInsidejob] = 6;
					SendClientMessage(playerid, COLOR_ARWIN, "SIDEJOBINFO: {FFFFFF}Ikutilah checkpoint yang tersedia pada Radar");
					if(SweeperRute[SweeperSteps[playerid][0]][sweeper_rute] == 0) SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][0]][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]][sweeper_posz], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posz], 5);
				}
				else SendClientMessage(playerid,-1,"ERROR: Route already taken by Someone");
			}
			case 1:
			{
				if(DialogSweeper[1] == false) // Kalau False atau tidak dipilih
				{
					DialogSweeper[1] = true; // Dialog 1 telah di pilih
					DialogSaya[playerid][1] = true;
					SweeperSteps[playerid][1] = 18;
					KerjaSweeper[playerid] = 1;
					pData[playerid][pInsidejob] = 6;
					if(SweeperRute[SweeperSteps[playerid][1]][sweeper_rute] == 1) SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][1]][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]][sweeper_posz], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posz], 5);
					SendClientMessage(playerid, COLOR_ARWIN, "SIDEJOBINFO: {FFFFFF}Ikutilah checkpoint yang tersedia pada Radar");
				}
				else SendClientMessage(playerid,-1,"ERROR: Route already taken by Someone");
			}
			case 2:
			{
				if(DialogSweeper[2] == false) // Kalau False atau tidak dipilih
				{
					DialogSweeper[2] = true; // Dialog 1 telah di pilih
					DialogSaya[playerid][2] = true;
					SweeperSteps[playerid][2] = 41;
					KerjaSweeper[playerid] = 1;
					pData[playerid][pInsidejob] = 6;
					if(SweeperRute[SweeperSteps[playerid][2]][sweeper_rute] == 2) SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][2]][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]][sweeper_posz], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posz], 5);
					SendClientMessage(playerid, COLOR_ARWIN, "SIDEJOBINFO: {FFFFFF}Ikutilah checkpoint yang tersedia pada Radar");
				}
				else SendClientMessage(playerid,-1,"ERROR: Route already taken by Someone");
			}
		}
	}
	else
	{
		pData[playerid][pInsidejob] = 0;
		RemovePlayerFromVehicle(playerid);
		SetVehicleToRespawn(GetPlayerVehicleID(playerid));
	}
	return 1;
}

#include <YSI\y_hooks>

hook OnGameModeInit()
{
	new strings[212];
	//SIDE JOB SWEEPER VEHICLE
	SweepVeh[0] = AddStaticVehicle(574, 1303.5151, -1878.5725, 14.0000, 0.0000, 1, 1);
	SweepVeh[1] = AddStaticVehicle(574, 1301.2148, -1878.5293, 14.0000, 0.0000, 1, 1);
	SweepVeh[2] = AddStaticVehicle(574, 1298.8950, -1878.4896, 14.0000, 0.0000, 1, 1);
	for(new x;x<MAX_SWEEPER_VEHICLES; x++)
	{
		format(strings, sizeof(strings), ""GREEN_E"SWEPEER-%d", SweepVeh[x]);
		SetVehicleNumberPlate(SweepVeh[x], strings);
		SetVehicleToRespawn(SweepVeh[x]);
	}
}

hook OnPlayerStateChange(playerid, newstate, oldstate)
{
	if(oldstate == PLAYER_STATE_DRIVER || oldstate == PLAYER_STATE_PASSENGER)
	{
		if(KerjaSweeper[playerid] != 0)
		{
			KerjaSweeper[playerid] = 0;
			pData[playerid][pInsidejob] = 0;
			for(new i = 0; i < 3; i++)
			{
				if(DialogSaya[playerid][i] == true) // Cari apakah dia punya salah satu diantara 10 dialog tersebut
				{
					DialogSaya[playerid][i] = false; // Ubah Jadi Dia ga punya dialog lagi Kalau Udah Disconnect (Bukan dia lagi pemilik)
					DialogSweeper[i] = false; // Jadi ga ada yang punya nih dialog
					SetVehicleToRespawn(GetPlayerVehicleID(playerid));
				}
			}
			DisablePlayerRaceCheckpoint(playerid);
		}
	}
	if(newstate == PLAYER_STATE_DRIVER && newstate != PLAYER_STATE_PASSENGER)
	{
		if(IsASweeperVeh(GetPlayerVehicleID(playerid)))
		{
			new String[212];
			if(pData[playerid][pSweeperTime] == 0)
			{
				format(String, sizeof(String), "Route\tPrice\n");
				format(String, sizeof(String), "%sRoute A: Idlewood\n", String);
				format(String, sizeof(String), "%sRoute B: Verona Beach\n", String);
				format(String, sizeof(String), "%sRoute C: Market\n", String);
				Dialog_Show(playerid, DialogSweeper, DIALOG_STYLE_TABLIST_HEADERS, "Sweeper Sidejob", String, "Select", "Cancel");
			}
			else
			{
				format(String, sizeof(String),"ERROR: Kamu harus menunggu %d Menit untuk menjadi Street Cleaner", pData[playerid][pSweeperTime]/60);
				SendClientMessage(playerid, COLOR_GREY, String);
				RemovePlayerFromVehicle(playerid);
				pData[playerid][pInsidejob] = 0;
				SetVehicleToRespawn(GetPlayerVehicleID(playerid));
			}
		}
	}
	return 1;
}

IsASweeperVeh(carid)
{
	for(new v = 0; v < MAX_SWEEPER_VEHICLES; v++)
	{
		if(carid == SweepVeh[v]) return 1;
	}
	return 0;
}