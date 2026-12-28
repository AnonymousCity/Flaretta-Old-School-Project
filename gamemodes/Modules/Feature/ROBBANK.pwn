CMD:robbank(playerid, params[])
{
	new count;
	if(pData[playerid][pFamily] == -1) return Error(playerid, "Kamu Bukan Anggota Geng/Family Official!");
	if(pData[playerid][RobbankTime] >= gettime()) return Error(playerid, "You've must wait %d seconds to robbery bank", pData[playerid][RobbankTime] - gettime());
	if(pData[playerid][IsLoggedIn] == false) return Error(playerid, "You must logged in!");
	if(pData[playerid][pInjured] >= 1) return Error(playerid, "You can't use this at this moment!");
	if(!IsPlayerInRangeOfPoint(playerid, 3.0,  -2694.427734, 811.030944, 1500.968750)) return Error(playerid, "KAMU TIDAK DI TEMPAT ROB BANK");

    foreach(new i : Player)
    {
        if(pData[i][pFaction] == 1 && pData[i][pOnDuty] == 1)
        {
            count++;
        }
    }
	if(count < 4)
	{
		return Info(playerid, "kepolisian harus minimal 4++ untuk melakukan perampokan.");
	}

    foreach(new i : Player)
    {
        if(pData[i][pFaction] == 3 && pData[i][pOnDuty] == 1)
        {
            count++;
        }
    }
	if(count < 2)
	{
		return Info(playerid, "Anggota SAMD harus minimal 2++ untuk melakukan perampokan.");
	}

	pData[playerid][pActivity] = SetTimerEx("RobBank", 7000, true, "idd", playerid);

	PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Rob BANK...");
	PlayerTextDrawShow(playerid, ActiveTD[playerid]);
	ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
	TogglePlayerControllable(playerid, 0);
	ApplyAnimation(playerid, "BOMBER","BOM_Plant_Loop",4.1, 1, 1, 1, 1, 1, 1);

	return 1;
}

//Bank
function RobBank(playerid)
{
	new rand = RandomEx(1,4);
    if(!IsValidTimer(pData[playerid][pActivity])) return 0;
	{
	    if(pData[playerid][pActivityTime] >= 100)
	    {
		    if(rand == 1)
		    {
		    	InfoTD_MSG(playerid, 8000, "Robbery ~r~Failed!");
		    	TogglePlayerControllable(playerid, 1);
		    	HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
				PlayerTextDrawHide(playerid, ActiveTD[playerid]);
				KillTimer(pData[playerid][pActivity]);
				pData[playerid][pEnergy] -= 2;
				pData[playerid][pActivityTime] = 0;
		    	Info(playerid, "Anda gagal membobol Bank, Lakukan lagi sebelum Polisi datang");
		        TogglePlayerControllable(playerid, 1);
				return 1;
			}
		}
 		else if(pData[playerid][pActivityTime] < 100)
 		{
	    	pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
	    	PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		}
	    if(pData[playerid][pActivityTime] >= 100)
	    {
		    if(rand == 2)
		    {
		    	InfoTD_MSG(playerid, 8000, "Robbery ~r~Failed!");
		    	TogglePlayerControllable(playerid, 1);
		    	HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
				PlayerTextDrawHide(playerid, ActiveTD[playerid]);
				KillTimer(pData[playerid][pActivity]);
				pData[playerid][pEnergy] -= 2;
				pData[playerid][pActivityTime] = 0;
		    	Info(playerid, "Anda gagal membobol Bank, Lakukan lagi sebelum Polisi datang");
		        TogglePlayerControllable(playerid, 1);
				return 1;
			}
		}
 		else if(pData[playerid][pActivityTime] < 100)
 		{
	    	pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
	    	PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		}
	    if(pData[playerid][pActivityTime] >= 100)
	    {
		    if(rand == 3)
		    {
		    	InfoTD_MSG(playerid, 8000, "Robbery ~r~Failed!");
		    	TogglePlayerControllable(playerid, 1);
		    	HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
				PlayerTextDrawHide(playerid, ActiveTD[playerid]);
				KillTimer(pData[playerid][pActivity]);
				pData[playerid][pEnergy] -= 2;
				pData[playerid][pActivityTime] = 0;
				Info(playerid, "silakan coba kembali");
		    	Info(playerid, "Anda gagal membobol Bank, Lakukan lagi sebelum Polisi datang");
		        TogglePlayerControllable(playerid, 1);
				return 1;
			}
		}
 		else if(pData[playerid][pActivityTime] < 100)
 		{
	    	pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
	    	PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		}
	    if(pData[playerid][pActivityTime] >= 100)
	    {
		    if(rand == 4)
		    {
		    	InfoTD_MSG(playerid, 8000, "Robbery ~g~Succesfully!");
		    	TogglePlayerControllable(playerid, 1);
		    	HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
				PlayerTextDrawHide(playerid, ActiveTD[playerid]);
				KillTimer(pData[playerid][pActivity]);
				pData[playerid][pHunger] -= 5;
				pData[playerid][pEnergy] -= 8;
				pData[playerid][pActivityTime] = 0;
				ClearAnimations(playerid);
				pData[playerid][RobbankTime] = gettime() + 172800;
		    	new RandRobBank = Random(5764, 4214);
		    	pData[playerid][pRedMoney] += RandRobBank;
		    	Info(playerid, "Anda berhasil merampok BANK, cepat pergi dari lokasi sebelum polisi datang");
		    	new string[1280];
				format(string, sizeof(string), "You takes Robbery Bank Red Money "LG_E"%s", FormatMoney(RandRobBank));
                SendClientMessage(playerid, ARWIN, string);
				SendAdminMessage(COLOR_RED, "* %s Has Robbery Bank Pliss Admin Spec", pData[playerid][pName]);
				
				new Float:x, Float:y, Float:z;
				GetPlayerPos(playerid, x, y, z);                
                SendClientMessageToAll(COLOR_RED, "[ALARM KOTA] {FFFF00}'Telah Terjadi Perampokan Di Bank' {ffffff}warga harap menjauh dari perampokan");
                if(pData[playerid][pFaction] == 1)
				{
					SendFactionMessage(1, COLOR_BLUE, "ALARM: "WHITE_E"saat ini sedang terjadi perampokan BANK di "YELLOW_E"Lokasi: %s", GetLocation(x, y, z));
				}
                foreach(new p : Player)
                {
                    if(pData[p][pFaction] == 1)
                    {
                        SetPlayerRaceCheckpoint(p, 1, 1444.840209, -1120.588745, 23.959011, 1444.840209, -1120.588745, 23.959011, 4.0);
                    }
                }                
			}
		}
	 	else if(pData[playerid][pActivityTime] < 100)
		{
		   	pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
		   	PlayerPlaySound(playerid, 1053, 0.0, 0.0, 0.0);
		}
	}
	return 1;
}