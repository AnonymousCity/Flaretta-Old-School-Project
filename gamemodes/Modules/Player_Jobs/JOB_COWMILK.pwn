/*
    > Development by Kathryn
    > 29/12/2024
*/

// Function
CreateJoinCow()
{
	//JOBS
	new strings[128];
	CreateDynamicPickup(1239, 23, 300.1208, 1141.2588, 9.1375, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[PEMERAS SUSU SAPI]\n{ffffff}Jadilah Pekerja Pemerah susu sapi disini\n{7fffd4}/getjob /accept job");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, 300.1208, 1141.2588, 9.1375, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // truck
}

new Float:PozitieStup[8][8] = {{258.014282, 1139.993774, 9.933820},{255.551727, 1150.276733, 10.363146},{235.379791, 1123.418823, 10.765070},{244.727416, 1130.552368, 9.953646},{235.005798, 1149.620361, 11.503596},{230.755661, 1135.236450, 11.248697},{246.757904, 1138.832153, 10.253477},{257.702087, 1123.939941, 9.621202}};

function MilkingCow(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(pData[playerid][pStatusMilking] != 1) return 0;

	if(pData[playerid][pActivityTime] >= 100)
	{
		new randomMilk = random(3) + 1;
		pData[playerid][pRawMilk] += randomMilk;
		TogglePlayerControllable(playerid, 1);
		pData[playerid][pActivityTime] = 0;
		pData[playerid][pStatusMilking] = 0;
		KillTimer(pData[playerid][pMilkingTime]);
		HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
		PlayerTextDrawHide(playerid, ActiveTD[playerid]);
		ClearAnimations(playerid);
		SendCustomMessage(playerid, "WORK", "You successfully milked the cow, and you got "YELLOW_E"%d liters {ffffff}of milk!", randomMilk);
	}
	else if(pData[playerid][pActivityTime] < 100)
	{
		pData[playerid][pActivityTime] += 5;
		SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
	}
	return 1;
}

function Dairy(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	if(pData[playerid][pStatusDairy] != 1) return 0;

	if(pData[playerid][pActivityTime] >= 100)
	{
		TogglePlayerControllable(playerid, 1);
		new totalsusumentah = pData[playerid][pRawMilk];
		pData[playerid][pRawMilk] -= totalsusumentah;
		ClearAnimations(playerid);
		pData[playerid][pMilk] += totalsusumentah;
		pData[playerid][pActivityTime] = 0;
		pData[playerid][pStatusDairy] = 0;
		KillTimer(pData[playerid][pDairyTime]);
		HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
		PlayerTextDrawHide(playerid, ActiveTD[playerid]);
		SendCustomMessage(playerid, "WORK", "Milk processing has been successful.");
		SendCustomMessage(playerid, "WORK", "Now processed milk can be sold at production sites!");
	}
	else if(pData[playerid][pActivityTime] < 100)
	{
		pData[playerid][pActivityTime] += 10;
		SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
		ApplyAnimation(playerid, "BD_FIRE", "wash_up", 4.1, 0, 0, 0, 0, 0, 1);
	}
	return 1;
}

CMD:milking(playerid, params[])
{
	if(pData[playerid][pDelayJobSapi] > 0)
		return Error(playerid, "Anda harus menunggu {FFFF00}%d {ffffff}Menit untuk bisa bekerja kembali.", pData[playerid][pDelayJobSapi] / 60);

	if(pData[playerid][pRawMilk] == 20)
		return Error(playerid, "You have reached the maximum carrying limit for RawMilk in your inventory!");

	if(pData[playerid][pMilk] == 50)
		return Error(playerid, "You have reached the maximum carrying limit for Milk in your inventory!");

	if(pData[playerid][pStatusMilking] == 1)
		return Error(playerid, "Wait for the milking progress to complete!");

	if(pData[playerid][pJob] == 11 || pData[playerid][pJob2] == 11)
	{
		new found = 0;
		for(new i = 0; i != sizeof(PozitieStup); i++)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.0, PozitieStup[i][0], PozitieStup[i][1], PozitieStup[i][2]))
			{
				found = 1;
				TogglePlayerControllable(playerid, 0);
				ApplyAnimation(playerid, "BOMBER", "BOM_Plant_Loop", 4.0, 1, 0, 0, 0, 0, 1);
				pData[playerid][pStatusMilking] = 1;
				pData[playerid][pMilkingTime] = SetTimerEx("MilkingCow", 1000, true, "d", playerid);
				PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Milking..");
				PlayerTextDrawShow(playerid, ActiveTD[playerid]);
				ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
				break;
			}
		}
		if(!found) return Error(playerid, "There are no cows around!");
	}
	else return Error(playerid, "You are not a milk worker!");
	return 1;
}

CMD:dairy(playerid, params[])
{
	if(pData[playerid][pMilk] == 50)
		return Error(playerid, "You have reached the maximum carrying limit for Milk in your inventory!");

	if(pData[playerid][pDelayJobSapi] > 0) return Error(playerid, "Anda harus menunggu {00FFFF}%d {ffffff}Menit untuk bisa bekerja kembali.", pData[playerid][pDelayJobSapi] / 60);
	if(pData[playerid][pJob] == 11 || pData[playerid][pJob2] == 11)
	{
		if(IsPlayerInRangeOfPoint(playerid, 4.0, 313.0279, 1147.0638, 8.5859))
		{
			if(pData[playerid][pActivityTime] > 5)
				return Error(playerid, "You are still in the process of processing milk!");

			if(pData[playerid][pRawMilk] < 1)
				return Error(playerid, "You don't have any expressed milk!");

			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			TogglePlayerControllable(playerid, 0);

			pData[playerid][pStatusDairy] = 1;
			pData[playerid][pDairyTime] = SetTimerEx("Dairy", 1000, true, "d", playerid);
			PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Milking..");
			PlayerTextDrawShow(playerid, ActiveTD[playerid]);
			ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
		}
		else return Error(playerid, "You are not near the milk processing table!");
	}
	else return Error(playerid, "You are not a milk worker!");
	return 1;
}

CMD:sellmilk(playerid, params[])
{
	if(pData[playerid][pJob] == 11 || pData[playerid][pJob2] == 11)
	{
		if(IsPlayerInRangeOfPoint(playerid, 4.0, -279.67, -2148.42, 28.54))
		{
			if(pData[playerid][pStatusMilking] == 1) return Error(playerid, "You still have activity progress!");
			if(pData[playerid][pMilk] < 50) return Error(playerid, "You must have cow's milk, at least 20 liters!");

			AddPlayerSalary(playerid, "Job(Pemerah Susu)", 1500);
			pData[playerid][pMilk] = 0;
			Product += 20;
			Server_Save();
			pData[playerid][pDelayJobSapi] += 1800;

			// Pesan sukses dengan informasi pendapatan total
			new msg[128];
			format(msg, sizeof(msg), "INFO: {ffffff}You managed to sell all the milk you had, for a total income of {3BBD44}$15.00{ffffff}!");
			SendClientMessageEx(playerid, ARWIN, msg);
		}
		else return Error(playerid, "You are not in the selling area!");
	}
	else return Error(playerid, "You are not a milk worker!");
	return 1;
}