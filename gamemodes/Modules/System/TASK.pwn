/*


         TASK OPTIMIZED LUNARPRIDE

*/

GetElapsedTime(time, &hours, &minutes, &seconds)
{
    hours = 0;
    minutes = 0;
    seconds = 0;

    if(time >= 3600) //jika lebih dari 1 jam (3600 = 1 jam)
    {
        hours = (time / 3600); //pembagian waktu per jam di bagi time/3600
        time -= (hours * 3600); //pengurangan di time , ex 2 jam terpakai maka di kalikan 2 * 3600 = time-7200
    }
    while (time >= 60) //hitungan menit.
    {
        minutes++; //hitungan menit bertambah selama time masih bervalue 60.
        time -= 60; // waktu berkurang per menit hitungan 60 sec dari time.
    }
    return (seconds = time);
}

ptask onlineTimer[1000](playerid)
{	
	new datestring[64], Float:x,Float:y,Float:z;
	new hours,
	minutes,
	seconds,
	days,
	months,
	years;
	new MonthName[12][] =
	{
		"January", "February", "March", "April", "May", "June",
		"July",	"August", "September", "October", "November", "December"
	};
	getdate(years, months, days);
 	gettime(hours, minutes, seconds);
	GetPlayerPos(playerid, x,y,z);
	PlayerTextDrawSetString(playerid, GPSLocation[playerid], GetLocation(x, y, z));
	
	// Increase server uptime
	up_seconds ++;
	if(up_seconds == 60)
	{
	    up_seconds = 0, up_minutes ++;
	    if(up_minutes == 60)
	    {
	        up_minutes = 0, up_hours ++;
	        if(up_hours == 24) up_hours = 0, up_days ++;
			new tstr[128], rand = RandomEx(0, 20);
			format(tstr, sizeof(tstr), ""BLUE_E"UPTIME: "WHITE_E"The server has been online for %s.", Uptime());
			SendClientMessageToAll(COLOR_WHITE, tstr);
			if(hours > 18)
			{
				SetWorldTime(0);
				WorldTime = 0;
			}
			else
			{
				SetWorldTime(hours);
				WorldTime = hours;
			}
			SetWeather(rand);
			WorldWeather = rand;

			// Sync Server
			mysql_tquery(g_SQL, "OPTIMIZE TABLE `bisnis`,`houses`,`toys`,`vehicle`");
			//SetTimer("changeWeather", 10000, false);
		}
	}
	return 1;
}

task ServerRestart[1000]()
{
	/*Server restaer timer*/
    if(g_ServerRestart)
    {
		switch(g_RestartTime)
		{
			case 1:
			{
				g_ServerRestart = 0;
				g_RestartTime = 0;
				GameModeExit();
			}
			case 3:
			{
				for(new i = 0, j = GetPlayerPoolSize(); i <= j; i++) if(IsPlayerConnected(i))
					KickEx(i);

				g_RestartTime--;
			}
			default: {
				new times[3];
				GetElapsedTime(g_RestartTime--, times[0], times[1], times[2]);
			}
		}
    }
	return 1;
}

ptask PlayerDelay[1000](playerid)
{
	if(pData[playerid][IsLoggedIn] == false) return 0;
	NavUpdate(playerid);
		//VIP Expired Checking
	if(pData[playerid][pVip] > 0)
	{
		if(pData[playerid][pVipTime] != 0 && pData[playerid][pVipTime] <= gettime())
		{
			Info(playerid, "Maaf, Level VIP player anda sudah habis! sekarang anda adalah player biasa!");
			pData[playerid][pVip] = 0;
			pData[playerid][pVipTime] = 0;
		}
	}
		//ID Card Expired Checking
	if(pData[playerid][pIDCard] > 0)
	{
		if(pData[playerid][pIDCardTime] != 0 && pData[playerid][pIDCardTime] <= gettime())
		{
			Info(playerid, "Masa berlaku ID Card anda telah habis, silahkan perpanjang kembali!");
			pData[playerid][pIDCard] = 0;
			pData[playerid][pIDCardTime] = 0;
		}
	}

	if(pData[playerid][pExitJob] != 0 && pData[playerid][pExitJob] <= gettime())
	{
		Info(playerid, "Now you can exit from your current job!");
		pData[playerid][pExitJob] = 0;
	}
	if(pData[playerid][pDriveLic] > 0)
	{
		if(pData[playerid][pDriveLicTime] != 0 && pData[playerid][pDriveLicTime] <= gettime())
		{
			Info(playerid, "Masa berlaku Driving anda telah habis, silahkan perpanjang kembali!");
			pData[playerid][pDriveLic] = 0;
			pData[playerid][pDriveLicTime] = 0;
		}
	}
	if(pData[playerid][pDriveLicMobil] > 0)
	{
		if(pData[playerid][pDriveLicCarTime] != 0 && pData[playerid][pDriveLicCarTime] <= gettime())
		{
			Info(playerid, "Masa berlaku Driving anda telah habis, silahkan perpanjang kembali!");
			pData[playerid][pDriveLicMobil] = 0;
			pData[playerid][pDriveLicCarTime] = 0;
		}
	}
	if(pData[playerid][pWeaponLic] > 0)
	{
		if(pData[playerid][pWeaponLicTime] != 0 && pData[playerid][pWeaponLicTime] <= gettime())
		{
			Info(playerid, "Masa berlaku License Weapon anda telah habis, silahkan perpanjang kembali!");
			pData[playerid][pWeaponLic] = 0;
			pData[playerid][pWeaponLicTime] = 0;
		}
	}
	if(pData[playerid][pDelayTruckerDeli] > 0)
	{
		pData[playerid][pDelayTruckerDeli]--;
        if(pData[playerid][pDelayTruckerDeli] <= 1)
        {
            SendClientMessage(playerid, COLOR_ARWIN, "JOB: "YELLOW_E"Sekarang, anda sudah bisa bekerja truck crate kembali!");
            pData[playerid][pDelayTruckerDeli] = 0;
        }			
	}
	//Player JobTime Delay
	if(pData[playerid][pJobTime] > 0)
	{
		pData[playerid][pJobTime]--;
	}
	if(pData[playerid][pDelayBaggage] > 0)
	{
		pData[playerid][pDelayBaggage]--;
	}
	if(TaxiOrders[playerid][TaxiTime] > 0)
	{
		TaxiOrders[playerid][TaxiTime]--;
	}
	if(pData[playerid][pDelaytruck] > 0)
	{
		pData[playerid][pDelaytruck]--;
	}
	if(pData[playerid][pDelayDeer] > 0)
	{
		pData[playerid][pDelayDeer]--;
	}
	if(pData[playerid][pDelayLumber] > 0)
	{
		pData[playerid][pDelayLumber]--;
	}
	if(pData[playerid][pDelayJobSapi] > 0)
	{
		pData[playerid][pDelayJobSapi]--;
	}
	if(pData[playerid][pDelayProduct] > 0)
	{
		pData[playerid][pDelayProduct]--;
	}
	if(pData[playerid][pDelayminer] > 0)
	{
		pData[playerid][pDelayminer]--;
	}
	if(pData[playerid][pSideJobTime] > 0)
	{
		pData[playerid][pSideJobTime]--;
	}
	if(pData[playerid][pSweeperTime] > 0)
	{
        if(--pData[playerid][pSweeperTime] == 0) SendClientMessage(playerid, COLOR_ARWIN, "SIDEJOB: "YELLOW_E"You can now work as a street cleaner again!");
	}
	if(pData[playerid][pDelayCourier] > 0)
	{
        if(--pData[playerid][pDelayCourier] == 0) SendClientMessage(playerid, COLOR_ARWIN, "SIDEJOB: "YELLOW_E"You can now work as a street cleaner again!");
	}
	if(pData[playerid][pForklifterTime] > 0)
	{
		pData[playerid][pForklifterTime]--;
	}
	if(pData[playerid][pBusTime] > 0)
	{
		pData[playerid][pBusTime]--;
	}
	if(pData[playerid][pMowerTime] > 0)
	{
		pData[playerid][pMowerTime]--;
	}
	if(pData[playerid][pPizzaTime] > 0)
	{
		pData[playerid][pPizzaTime]--;
	}	
	// Duty Delay
	if(pData[playerid][pDutyHour] > 0)
	{
		pData[playerid][pDutyHour]--;
	}
	// Get Loc timer
	if(pData[playerid][pSuspectTimer] > 0)
	{
		pData[playerid][pSuspectTimer]--;
	}
	if(pData[playerid][pDelayIklan] > 0)
	{
		pData[playerid][pDelayIklan]--;
	}
	 // TOLL
	if(pData[playerid][pTollDelays] > 0)
	{
		pData[playerid][pTollDelays]--;
	}
		//Warn Player Check
	if(pData[playerid][pWarn] >= 20)
	{
		new ban_time = gettime() + (5 * 86400), query[512], PlayerIP[16], giveplayer[24];
		GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
		GetPlayerName(playerid, giveplayer, sizeof(giveplayer));
		pData[playerid][pWarn] = 0;
			//SetPlayerPosition(playerid, 227.46, 110.0, 999.02, 360.0000, 10);
		BanPlayerMSG(playerid, playerid, "20 Total Warning", true);
		SendClientMessageToAllEx(COLOR_RED, "Server: "GREY2_E"Player %s(%d) telah otomatis dibanned permanent dari server. [Reason: 20 Total Warning]", giveplayer, playerid);

		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO banneds(name, ip, admin, reason, ban_date, ban_expire) VALUES ('%s', '%s', 'Server Ban', '20 Total Warning', %i, %d)", giveplayer, PlayerIP, gettime(), ban_time);
		mysql_tquery(g_SQL, query);
		KickEx(playerid);
	}
	return 1;
}

ptask FarmDetect[1000](playerid)
{
	if(pData[playerid][IsLoggedIn] == true)
	{
		if(pData[playerid][pPlant] >= 20)
		{
			pData[playerid][pPlant] = 0;
			pData[playerid][pPlantTime] = 600;
		}
		if(pData[playerid][pPlantTime] > 0)
		{
			pData[playerid][pPlantTime]--;
			if(pData[playerid][pPlantTime] < 1)
			{
				pData[playerid][pPlantTime] = 0;
				pData[playerid][pPlant] = 0;
			}
		}
		new pid = GetClosestPlant(playerid);
		if(pid != -1)
		{
			if(IsPlayerInDynamicCP(playerid, PlantData[pid][PlantCP]) && pid != -1)
			{
				new type[24], mstr[128];
				if(PlantData[pid][PlantType] == 1)
				{
					type = "Potato";
				}
				else if(PlantData[pid][PlantType] == 2)
				{
					type = "Wheat";
				}
				else if(PlantData[pid][PlantType] == 3)
				{
					type = "Orange";
				}
				else if(PlantData[pid][PlantType] == 4)
				{
					type = "Marijuana";
				}
				if(PlantData[pid][PlantTime] > 1)
				{
					format(mstr, sizeof(mstr), "~w~Plant Type: ~g~%s ~n~~w~Plant Time: ~r~%s", type, ConvertToMinutes(PlantData[pid][PlantTime]));
					InfoTD_MSG(playerid, 1000, mstr);
				}
				else
				{
					format(mstr, sizeof(mstr), "~w~Plant Type: ~g~%s ~n~~w~Plant Time: ~g~Now", type);
					InfoTD_MSG(playerid, 1000, mstr);
				}
			}
		}
	}
	return 1;
}

ptask playerTimer[1000](playerid)
{
	if(pData[playerid][IsLoggedIn] == true)
	{
		pData[playerid][pPaycheck] ++;
		pData[playerid][pSeconds] ++, pData[playerid][pCurrSeconds] ++;
		if(pData[playerid][pOnDuty] >= 1)
		{
			pData[playerid][pOnDutyTime]++;
		}
		if(pData[playerid][pTaxiDuty] >= 1)
		{
			pData[playerid][pTaxiTime]++;
		}
		if(pData[playerid][pSeconds] == 60)
		{
			PlayerTimerLevel(playerid);
			pData[playerid][pMinutes]++;
			pData[playerid][pCurrMinutes]++;
			pData[playerid][pSeconds] = 0;
			pData[playerid][pCurrSeconds] = 0;

			switch(pData[playerid][pMinutes])
			{	
				case 20:
				{
					pData[playerid][pLevelUp] += 3;
					if(pData[playerid][pVip] == 1) pData[playerid][pLevelUp] += 4;
					if(pData[playerid][pVip] == 2) pData[playerid][pLevelUp] += 5;
					if(pData[playerid][pVip] == 3) pData[playerid][pLevelUp] += 6;
				}			
				case 40:
				{
					if(pData[playerid][pPaycheck] >= 3600)
					{
						Info(playerid, "Waktunya mengambil paycheck!");
						Servers(playerid, "{ffff00}silahkan pergi ke bank atau ATM terdekat untuk mengambil paycheck.");
						PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
					}
				}
				case 60:
				{
					if(pData[playerid][pPaycheck] >= 3600)
					{
						Info(playerid, "Waktunya mengambil paycheck!");
						Servers(playerid, "{ffff00}silahkan pergi ke bank atau ATM terdekat untuk mengambil paycheck.");
						PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0);
					}
					
					pData[playerid][pHours]++;
					SetExpPlayer(playerid, 1); // EXP per jam
					pData[playerid][pMinutes] = 0;
					UpdatePlayerData(playerid);
				}
			}
			if(pData[playerid][pCurrHours] == 1 || pData[playerid][pCurrHours] == 2 || pData[playerid][pCurrHours] == 3)
			{
				SendClientMessage(playerid, -1, "Waktu Anda Sudah Bertambah 1 jam");
			}

			// Update jam
			if(pData[playerid][pCurrMinutes] == 60)
			{
				pData[playerid][pCurrMinutes] = 0;
				pData[playerid][pCurrHours]++;
			}
		}
	}
	return 1;
}

ptask PlayerEnterToll[1000](playerid)
{	
	foreach (new i : Tolls)
	{
		if(IsPlayerInRangeOfPoint(playerid, 10, TollGate[i][tPos][0], TollGate[i][tPos][1], TollGate[i][tPos][2]) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER) // masuk basemen news
		{
			GameTextForPlayer(playerid, "~p~TOLL GATE~n~~w~USE ~R~/PAYTOLL~w~ OR PRESS~n~~r~H~n~~w~TO PAY TOLL FEE", 1000, 4);
		}
	}
	return 1;
}

task ELMTimer[125]()
{
	//loop to process ELM.
	for(new v = 1, x = GetVehiclePoolSize(); v <= x; v++)
	{
		if(pvData[v][vELM])
		{
			new panels, doors, lights, tires;
			GetVehicleDamageStatus(v, panels, doors, lights, tires);

			switch(Flash[v])
			{
				case 0: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 2, tires);
				}
				case 1: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 5, tires);
				}
				case 2: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 2, tires);
				}
				case 3: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 4, tires);
				}
				case 4: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 5, tires);
				}
				case 5: 
				{
					UpdateVehicleDamageStatus(v, panels, doors, 4, tires);
				}
			}
			if (Flash[v] >= 5) Flash[v] = 0;
			else Flash[v] ++;
		}
	}
	return 1;
}

stock NavUpdate(playerid)
{
    static second, minute, hour, day, month, year;
    gettime(hour, minute, second);
    getdate(year, month, day);
    static Float:posPlayer[4], tempstr[32], tempsta[32];
    if(IsPlayerInVehicle(playerid, GetPlayerVehicleID(playerid)))
    {
        GetVehiclePos(GetPlayerVehicleID(playerid), posPlayer[0], posPlayer[1], posPlayer[2]);
        GetVehicleZAngle(GetPlayerVehicleID(playerid), posPlayer[3]);
    } else {
        GetPlayerPos(playerid, posPlayer[0], posPlayer[1], posPlayer[2]);
        GetPlayerFacingAngle(playerid, posPlayer[3]);
    }

    if(posPlayer[3] >= 355.0 || posPlayer[3] < 5.0) tempstr = "North", tempsta = "N";
    else if(posPlayer[3] >= 265.0 && posPlayer[3] < 275.0) tempstr = "East", tempsta = "E";
    else if(posPlayer[3] >= 175.0 && posPlayer[3] < 185.0) tempstr = "Southeast", tempsta = "SE";
    else if(posPlayer[3] >= 85.0 && posPlayer[3] < 95.0) tempstr = "South", tempsta = "S";
    else if(posPlayer[3] >= 225.0 && posPlayer[3] < 235.0) tempstr = "Southwest", tempsta = "SW";
    else if(posPlayer[3] >= 140.0 && posPlayer[3] < 150.0) tempstr = "West", tempsta = "W";
    else if(posPlayer[3] >= 50.0 && posPlayer[3] < 60.0) tempstr = "Northwest", tempsta = "NW";
    else if(posPlayer[3] >= 317.0 && posPlayer[3] < 327.0) tempstr = "Northeast", tempsta = "NE";
    else tempstr = "North", tempsta = "N";

    //arah mata angin
    PlayerTextDrawSetString(playerid, Compas[playerid][1], tempstr);
    //arah mata angin #2
    PlayerTextDrawSetString(playerid, Compas[playerid][0], tempsta);
    //Time
    PlayerTextDrawSetString(playerid, Compas[playerid][3], sprintf("%02d:%02d:%02d", hour, minute, second));
    //Days
    PlayerTextDrawSetString(playerid, Compas[playerid][4], sprintf("%02d %s %02d", day, GetMonth(month), year));
    //Location
    PlayerTextDrawSetString(playerid, Compas[playerid][2], GetLocation(posPlayer[0], posPlayer[1], posPlayer[2]));
}

stock ConvertUnixTime(unix_time, type = CONVERT_TIME_TO_SECONDS)
{
	switch(type)
	{
		case CONVERT_TIME_TO_SECONDS:
		{
			unix_time %= 60;
		}
		case CONVERT_TIME_TO_MINUTES:
		{
			unix_time = (unix_time / 60) % 60;
		}
		case CONVERT_TIME_TO_HOURS:
		{
			unix_time = (unix_time / 3600) % 24;
		}
		case CONVERT_TIME_TO_DAYS:
		{
			unix_time = (unix_time / 86400) % 30;
		}
		case CONVERT_TIME_TO_MONTHS:
		{
			unix_time = (unix_time / 2629743) % 12;
		}
		case CONVERT_TIME_TO_YEARS:
		{
			unix_time = (unix_time / 31556926) + 1970;
		}
		default:
			unix_time %= 60;
	}
	return unix_time;
}

#define AFK_LIMIT 600 // 10 menit

new gIdleTime[MAX_PLAYERS], gAfkCode[MAX_PLAYERS], gAfkOwner[MAX_PLAYERS];
new Float:gAfkPos[MAX_PLAYERS][6];

AfkIdleCheck(playerid)
{
	if(gAfkOwner[playerid] != pData[playerid][pID])
	{
		gAfkOwner[playerid] = pData[playerid][pID];
		gIdleTime[playerid] = 0;
		gAfkCode[playerid] = 0;
	}
	if(pData[playerid][pSpawned] != 1 || pData[playerid][pInjured] || pData[playerid][pJail] > 0 || pData[playerid][pArrest] > 0 || GetPlayerState(playerid) == PLAYER_STATE_SPECTATING)
	{
		gIdleTime[playerid] = 0;
		gAfkCode[playerid] = 0;
		return 0;
	}
	if(gAfkCode[playerid])
	{
		SetPlayerChatBubble(playerid, "[MODE AFK]", COLOR_YELLOW, 10.0, 1100);
		if(++gIdleTime[playerid] % 60 == 0) Info(playerid, "Kamu dalam mode AFK. Ketik /afk %d untuk keluar.", gAfkCode[playerid]);
		return 1;
	}

	new Float:now[6], keys, updown, leftright, bool:moved;
	GetPlayerPos(playerid, now[0], now[1], now[2]);
	GetPlayerCameraFrontVector(playerid, now[3], now[4], now[5]);
	GetPlayerKeys(playerid, keys, updown, leftright);
	for(new i = 0; i < 6; i++)
	{
		if(floatabs(now[i] - gAfkPos[playerid][i]) > (i < 3 ? 0.5 : 0.03)) moved = true;
		gAfkPos[playerid][i] = now[i];
	}
	if(moved || keys || updown || leftright) gIdleTime[playerid] = 0;
	else if(++gIdleTime[playerid] >= AFK_LIMIT)
	{
		gAfkCode[playerid] = 1000 + random(9000);
		gIdleTime[playerid] = 0;
		TogglePlayerControllable(playerid, 0);
		Info(playerid, "Kamu masuk mode AFK. Ketik /afk %d untuk keluar.", gAfkCode[playerid]);
		return 1;
	}
	return 0;
}

CMD:afk(playerid, params[])
{
	if(!gAfkCode[playerid]) return Info(playerid, "Kamu tidak dalam mode AFK.");
	if(isnull(params) || strval(params) != gAfkCode[playerid]) return Error(playerid, "Kode salah. Ketik /afk %d", gAfkCode[playerid]);
	gAfkCode[playerid] = 0;
	gIdleTime[playerid] = 0;
	TogglePlayerControllable(playerid, 1);
	Info(playerid, "Kamu keluar dari mode AFK.");
	return 1;
}

ptask AfkCheck[1000](playerid)  {
	new str[300];
	if(AfkIdleCheck(playerid)) return 1;
    if(p_tick[playerid] > 0) {
        p_tick[playerid] = 0, p_afktime[playerid] = 0;
        return 1;
    }
    if(p_tick[playerid] == 0) {
        p_afktime[playerid]++;
    }
    /*if(p_afktime[playerid] > 0) {
        format(str, sizeof str,"[ATIP] %d Second(s)",p_afktime[playerid]);
        SetPlayerChatBubble(playerid, str, COLOR_YELLOW, 10.0, 1000);
    }*/
    new afk_minutes = ConvertUnixTime(p_afktime[playerid], CONVERT_TIME_TO_MINUTES);
	new afk_seconds = ConvertUnixTime(p_afktime[playerid]);

	if(afk_minutes > 0)
	{
		format(str, sizeof str, "[AFK] %d:%02d Menit(s).", afk_minutes, afk_seconds);
	}
	else format(str, sizeof str, "[AFK] %d Detik(s).", afk_seconds);
	SetPlayerChatBubble(playerid, str, COLOR_GREEN, 10.0, 1000);
    return 1;
}