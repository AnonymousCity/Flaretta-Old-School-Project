
//----------[ Function Login Register]----------
function OnPlayerDataLoaded(playerid, race_check)
{
	CameraLogin(playerid);
	PlayAudioStreamForPlayer(playerid, "http://b.top4top.io/m_34473bqdf1.mp3");
	if (race_check != g_MysqlRaceCheck[playerid]) return Kick(playerid);

	cache_get_value_name(0, "password", pData[playerid][pPassword], 65);
	cache_get_value_name(0, "salt", pData[playerid][pSalt], 17);
	cache_get_value_name_int(0, "verifycode", pData[playerid][pVerifyCode]);
	cache_get_value_name_int(0, "registered", pData[playerid][pRegister]);

	new query[248], PlayerIP[16];
	if(cache_num_rows() > 0)
	{		
		if(pData[playerid][pRegister] == 0)
		{
			new str[400];
			format(str, sizeof(str), "UCP: {15D4ED}%s\n{ffffff}Silahkan masukkan PIN yang sudah di kirimkan oleh BOT", pData[playerid][pUCP]);
			ShowPlayerDialog(playerid, DIALOG_VERIFYCODE, DIALOG_STYLE_INPUT, "Verify Account", str, "Input", "Cancel");
		}
		else
		{
			new lstring[512];
			format(lstring, sizeof lstring, "{ffffff}This account is {32cd32}Registered\n{ffffff}User control panel: {15D4ED}%s\n\n{ffffff}You still have {FFFF00}%i/3 altempt(s)\n{ffffff}You have 60 second, so please input your password", pData[playerid][pUCP], pData[playerid][LoginAttempts]);
			Dialog_Show(playerid, DialogLogin, DIALOG_STYLE_PASSWORD, "Welcome to Exotisct", lstring, "Login", "Abort");
			InterpolateCameraPos(playerid, -1.9223, -1240.7756, 117.9103, 1142.4589, -717.8170, 139.2966, 25000, CAMERA_MOVE);
			InterpolateCameraLookAt(playerid, 186.6470, -1261.1404, 78.2794, 1280.0114, -640.1159, 106.2128, 25000, CAMERA_MOVE);
		}
	}
	else
	{
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX,"Account Unregistered","{FFFF00}Nama Akun ini belum terdaftar!\n{ffffff}Silahkan daftar di Official Discord kami {15D4ED}"SERVER_NAME"\n{ffffff}Link Discord: {15D4ED}"TEXT_WEBURL"","Okay","");
        SetTimerEx("KickTimer", 3000, 0, "i", playerid);
        
	}
	mysql_format(g_SQL, query, sizeof(query), "SELECT * FROM `banneds` WHERE `name` = '%s' OR `ip` = '%s' OR (`longip` != 0 AND (`longip` & %i) = %i) LIMIT 1", pData[playerid][pUCP], pData[playerid][pIP], BAN_MASK, (Ban_GetLongIP(PlayerIP) & BAN_MASK));
	mysql_tquery(g_SQL, query, "CheckBanUCP", "i", playerid);
	return 1;
}

function CheckBanUCP(playerid)
{
	if(cache_num_rows() > 0)
	{
		new Reason[40], PlayerName[24], BannedName[24];
	    new banTime_Int, banDate, banIP[16];
		cache_get_value_name(0, "name", BannedName);
		cache_get_value_name(0, "admin", PlayerName);
		cache_get_value_name(0, "reason", Reason);
		cache_get_value_name(0, "ip", banIP);
		cache_get_value_name_int(0, "ban_expire", banTime_Int);
		cache_get_value_name_int(0, "ban_date", banDate);

		new currentTime = gettime();
        if(banTime_Int != 0 && banTime_Int <= currentTime) // Unban the player.
		{
			new query[248];
			mysql_format(g_SQL, query, sizeof(query), "DELETE FROM banneds WHERE name = '%s'", pData[playerid][pUCP]);
			mysql_tquery(g_SQL, query);
				
			Servers(playerid, "Welcome back to server, its been %s since your ban was lifted.", ReturnTimelapse(banTime_Int, gettime()));
		}
		else
		{
			foreach(new pid : Player)
			{
				if(pData[pid][pTogLog] == 0)
				{
					SendClientMessageEx(pid, COLOR_RED, "[SERVER]: "GREY2_E"%s(%i) has been auto-kicked for ban evading.", pData[playerid][pUCP], playerid);
				}
			}
			new query[248], PlayerIP[16];
  			mysql_format(g_SQL, query, sizeof query, "UPDATE `banneds` SET `last_activity_timestamp` = '%d' WHERE `name` = '%s'", gettime(), pData[playerid][pUCP]);
			mysql_tquery(g_SQL, query);
				
			pData[playerid][IsLoggedIn] = false;
			printf("[BANNED INFO]: Ban Getting Called on %s", pData[playerid][pUCP]);
			GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
			
			InfoTD_MSG(playerid, 5000, "~r~~h~You are banned from this server!");
			//for(new l; l < 20; l++) SendClientMessageEx(playerid, COLOR_DARK, "\n");
			SendClientMessageEx(playerid, COLOR_RED, "You are banned from this server!");
			if(banTime_Int == 0)
			{
				new lstr[512];
				format(lstr, sizeof(lstr), "{FF0000}You are banned from this server!\n\n"LB2_E"Ban Info:\n{FF0000}Name UCP: {778899}%s\n{FF0000}IP: {778899}%s\n{FF0000}Admin: {778899}%s\n{FF0000}Ban Date: {778899}%s\n{FF0000}Ban Reason: {778899}%s\n{FF0000}Ban Time: {778899}Permanent\n\n{FFFFFF}Merasa tidak bersalah terkena banned? Appeal di Exotisct-rp.xyz", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason);
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""RED_E"BANNED", lstr, "Exit", "");
			}
			else
			{
				new lstr[512];
				format(lstr, sizeof(lstr), "{FF0000}You are banned from this server!\n\n"LB2_E"Ban Info:\n{FF0000}Name UCP: {778899}%s\n{FF0000}IP: {778899}%s\n{FF0000}Admin: {778899}%s\n{FF0000}Ban Date: {778899}%s\n{FF0000}Ban Reason: {778899}%s\n\n{FFFFFF}Merasa tidak bersalah terkena banned? Appeal di Exotisct-rp.xyz", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason);
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""RED_E"BANNED", lstr, "Exit", "");
			}
			KickEx(playerid);
			return 1;
  		}
	}
	return 1;
}

function CheckBanAccount(playerid, namachar[])
{
	if(cache_num_rows() > 0)
	{
		new Reason[40], PlayerName[24], BannedName[24];
	    new banTime_Int, banDate, banIP[16];
		cache_get_value_name(0, "name", BannedName);
		cache_get_value_name(0, "admin", PlayerName);
		cache_get_value_name(0, "reason", Reason);
		cache_get_value_name(0, "ip", banIP);
		cache_get_value_name_int(0, "ban_expire", banTime_Int);
		cache_get_value_name_int(0, "ban_date", banDate);

		new currentTime = gettime();
        if(banTime_Int != 0 && banTime_Int <= currentTime) // Unban the player.
		{
			new query[248];
			mysql_format(g_SQL, query, sizeof(query), "DELETE FROM banneds WHERE name = '%s'", pData[playerid][pName]);
			mysql_tquery(g_SQL, query);
				
			Servers(playerid, "Welcome back to server, its been %s since your ban was lifted.", ReturnTimelapse(banTime_Int, gettime()));
		}
		else
		{
			foreach(new pid : Player)
			{
				if(pData[pid][pTogLog] == 0)
				{
					SendClientMessageEx(pid, COLOR_RED, "[SERVER]: "GREY2_E"%s(%i) has been auto-kicked for ban evading.", pData[playerid][pName], playerid);
				}
			}
			new query[248], PlayerIP[16];
  			mysql_format(g_SQL, query, sizeof query, "UPDATE `banneds` SET `last_activity_timestamp` = '%d' WHERE `name` = '%s'", gettime(), pData[playerid][pName]);
			mysql_tquery(g_SQL, query);
				
			pData[playerid][IsLoggedIn] = false;
			printf("[BANNED INFO]: Ban Getting Called on %s", pData[playerid][pName]);
			GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
			
			InfoTD_MSG(playerid, 5000, "~r~~h~You are account banned from this server!");
			//for(new l; l < 20; l++) SendClientMessageEx(playerid, COLOR_DARK, "\n");
			SendClientMessageEx(playerid, COLOR_RED, "You are account banned from this server!");
			if(banTime_Int == 0)
			{
				new lstr[512];
				format(lstr, sizeof(lstr), "{FF0000}You are account banned from this server!\n\n"LB2_E"Ban Info:\n{FF0000}Name : {778899}%s\n{FF0000}IP: {778899}%s\n{FF0000}Admin: {778899}%s\n{FF0000}Ban Date: {778899}%s\n{FF0000}Ban Reason: {778899}%s\n{FF0000}Ban Time: {778899}Permanent\n\n{FFFFFF}Merasa tidak bersalah terkena banned? Appeal di Exotisct-rp.xyz", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason);
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""RED_E"BANNED", lstr, "Exit", "");
			}
			else
			{
				new lstr[512];
				format(lstr, sizeof(lstr), "{FF0000}You are account banned from this server!\n\n"LB2_E"Ban Info:\n{FF0000}Name : {778899}%s\n{FF0000}IP: {778899}%s\n{FF0000}Admin: {778899}%s\n{FF0000}Ban Date: {778899}%s\n{FF0000}Ban Reason: {778899}%s\n\n{FFFFFF}Merasa tidak bersalah terkena banned? Appeal di Exotisct-rp.xyz", BannedName, PlayerIP, PlayerName, ReturnDate(banDate), Reason);
				ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, ""RED_E"BANNED", lstr, "Exit", "");
			}
			KickEx(playerid);
			return 1;
  		}
	}
	return 1;
}

function AssignPlayerData(playerid)
{
	new aname[MAX_PLAYER_NAME], name[MAX_PLAYER_NAME], ucp[22], email[40], age[128], ip[128], regdate[50], lastlogin[50],
	str[412];
	
	cache_get_value_name_int(0, "reg_id", pData[playerid][pID]);
	if(pData[playerid][pID] < 1)
	{
		Error(playerid, "Database player not found!");
		KickEx(playerid);
		return 1;
	}	
	// cache_get_value_name_int(0, "reg_id", pData[playerid][pID]);
	cache_get_value_name(0, "ucp", ucp);
	format(pData[playerid][pUCP], 22, "%s", ucp);
	cache_get_value_name(0, "username", name);
	format(pData[playerid][pName], MAX_PLAYER_NAME, "%s", name);
	cache_get_value_name(0, "adminname", aname);
	format(pData[playerid][pAdminname], MAX_PLAYER_NAME, "%s", aname);	
	cache_get_value_name(0, "ip", ip);
	format(pData[playerid][pIP], 128, "%s", ip);
	cache_get_value_name(0, "email", email);
	format(pData[playerid][pEmail], 40, "%s", email);
	cache_get_value_name_int(0, "admin", pData[playerid][pAdmin]);
	cache_get_value_name_int(0, "servermod", pData[playerid][pServerModerator]);
	cache_get_value_name_int(0, "eventmod", pData[playerid][pEventModerator]);
	cache_get_value_name_int(0, "factionmod", pData[playerid][pFactionModerator]);
	cache_get_value_name_int(0, "familymod", pData[playerid][pFamilyModerator]);
	cache_get_value_name_int(0, "helper", pData[playerid][pHelper]);
	cache_get_value_name_int(0, "level", pData[playerid][pLevel]);
	cache_get_value_name_int(0, "levelup", pData[playerid][pLevelUp]);
	cache_get_value_name_int(0, "cschar", pData[playerid][pCS]);
	cache_get_value_name_int(0, "fightstyle", pData[playerid][pFightStyle]);
	cache_get_value_name_int(0, "vip", pData[playerid][pVip]);
	cache_get_value_name_int(0, "vip_time", pData[playerid][pVipTime]);
	cache_get_value_name_int(0, "gold", pData[playerid][pGold]);
	cache_get_value_name(0, "reg_date", regdate);
	format(pData[playerid][pRegDate], 128, "%s", regdate);
	cache_get_value_name(0, "last_login", lastlogin);
	format(pData[playerid][pLastLogin], 128, "%s", lastlogin);
	cache_get_value_name_int(0, "money", pData[playerid][pMoney]);
	cache_get_value_name_int(0, "redmoney", pData[playerid][pRedMoney]);
	cache_get_value_name_int(0, "bmoney", pData[playerid][pBankMoney]);
	cache_get_value_name_int(0, "brek", pData[playerid][pBankRek]);
	cache_get_value_name_int(0, "starterpack", pData[playerid][pStarterpack]);
	cache_get_value_name_int(0, "ramadhan", pData[playerid][pRamadhan]);
	cache_get_value_name_int(0, "boombox", pData[playerid][pBoombox]);
	cache_get_value_name_int(0, "phone", pData[playerid][pPhone]);
	cache_get_value_name_int(0, "phonestatus", pData[playerid][pPhoneStatus]);
	cache_get_value_name_int(0, "phonecredit", pData[playerid][pPhoneCredit]);
	cache_get_value_name_int(0, "phonebook", pData[playerid][pPhoneBook]);
	cache_get_value_name_int(0, "phonebook", pData[playerid][pPhoneBook]);
	cache_get_value_name_int(0, "wt", pData[playerid][pWT]);
	cache_get_value_name_int(0, "hours", pData[playerid][pHours]);
	cache_get_value_name_int(0, "minutes", pData[playerid][pMinutes]);
	cache_get_value_name_int(0, "seconds", pData[playerid][pSeconds]);
	cache_get_value_name_int(0, "paycheck", pData[playerid][pPaycheck]);
	cache_get_value_name_int(0, "skin", pData[playerid][pSkin]);
	cache_get_value_name_int(0, "facskin", pData[playerid][pFacSkin]);
	cache_get_value_name_int(0, "gender", pData[playerid][pGender]);
	cache_get_value_name(0, "age", age);
	format(pData[playerid][pAge], 128, "%s", age);
	cache_get_value_name_int(0, "indoor", pData[playerid][pInDoor]);
	cache_get_value_name_int(0, "inhouse", pData[playerid][pInHouse]);
	cache_get_value_name_int(0, "inbiz", pData[playerid][pInBiz]);
	cache_get_value_name_int(0, "infamily", pData[playerid][pInFamily]);
	cache_get_value_name_float(0, "posx", pData[playerid][pPosX]);
	cache_get_value_name_float(0, "posy", pData[playerid][pPosY]);
	cache_get_value_name_float(0, "posz", pData[playerid][pPosZ]);
	cache_get_value_name_float(0, "posa", pData[playerid][pPosA]);
	cache_get_value_name_int(0, "interior", pData[playerid][pInt]);
	cache_get_value_name_int(0, "world", pData[playerid][pWorld]);
	cache_get_value_name_float(0, "health", pData[playerid][pHealth]);
	cache_get_value_name_float(0, "armour", pData[playerid][pArmour]);
	cache_get_value_name_int(0, "hunger", pData[playerid][pHunger]);
	cache_get_value_name_int(0, "bladder", pData[playerid][pBladder]);
	cache_get_value_name_int(0, "energy", pData[playerid][pEnergy]);
	cache_get_value_name_int(0, "sick", pData[playerid][pSick]);
	cache_get_value_name_int(0, "hospital", pData[playerid][pHospital]);
	cache_get_value_name_int(0, "injured", pData[playerid][pInjured]);
	cache_get_value_name_int(0, "duty", pData[playerid][pOnDuty]);
	cache_get_value_name_int(0, "dutytime", pData[playerid][pOnDutyTime]);
	cache_get_value_name_int(0, "faction", pData[playerid][pFaction]);
	cache_get_value_name_int(0, "factionrank", pData[playerid][pFactionRank]);
	cache_get_value_name_int(0, "factionlead", pData[playerid][pFactionLead]);
	cache_get_value_name_int(0, "family", pData[playerid][pFamily]);
	cache_get_value_name_int(0, "familyrank", pData[playerid][pFamilyRank]);
	cache_get_value_name_int(0, "jail", pData[playerid][pJail]);
	cache_get_value_name_int(0, "jail_time", pData[playerid][pJailTime]);
	cache_get_value_name_int(0, "arrest", pData[playerid][pArrest]);
	cache_get_value_name_int(0, "arrest_time", pData[playerid][pArrestTime]);
	cache_get_value_name_int(0, "suspect", pData[playerid][pSuspect]);
	cache_get_value_name_int(0, "suspect_time", pData[playerid][pSuspectTimer]);
	cache_get_value_name_int(0, "ask_time", pData[playerid][pAskTime]);
	cache_get_value_name_int(0, "warn", pData[playerid][pWarn]);
	cache_get_value_name_int(0, "job", pData[playerid][pJob]);
	cache_get_value_name_int(0, "job2", pData[playerid][pJob2]);
	cache_get_value_name_int(0, "jobtime", pData[playerid][pJobTime]);
	cache_get_value_name_int(0, "sidejobtime", pData[playerid][pSideJobTime]);
	cache_get_value_name_int(0, "sidejob_mowertime", pData[playerid][pMowerTime]);
	cache_get_value_name_int(0, "sidejob_bustime", pData[playerid][pBusTime]);
	cache_get_value_name_int(0, "sidejob_forkliftertime", pData[playerid][pForklifterTime]);
	cache_get_value_name_int(0, "sidejob_sweepertime", pData[playerid][pSweeperTime]);
	cache_get_value_name_int(0, "sidejob_couriertime", pData[playerid][pDelayCourier]);
	cache_get_value_name_int(0, "exitjob", pData[playerid][pExitJob]);
	cache_get_value_name_int(0, "taxitime", pData[playerid][pTaxiTime]);
	cache_get_value_name_int(0, "myricous", pData[playerid][pObat]);
	cache_get_value_name_int(0, "medicine", pData[playerid][pMedicine]);
	cache_get_value_name_int(0, "medkit", pData[playerid][pMedkit]);
	cache_get_value_name_int(0, "mask", pData[playerid][pMask]);
	cache_get_value_name_int(0, "helmet", pData[playerid][pHelmet]);
	cache_get_value_name_int(0, "snack", pData[playerid][pSnack]);
	cache_get_value_name_int(0, "sprunk", pData[playerid][pSprunk]);
	cache_get_value_name_int(0, "gas", pData[playerid][pGas]);
	cache_get_value_name_int(0, "bandage", pData[playerid][pBandage]);
	cache_get_value_name_int(0, "gps", pData[playerid][pGPS]);
	cache_get_value_name_int(0, "material", pData[playerid][pMaterial]);
	cache_get_value_name_int(0, "component", pData[playerid][pComponent]);
	cache_get_value_name_int(0, "food", pData[playerid][pFood]);
	cache_get_value_name_int(0, "seed", pData[playerid][pSeed]);
	cache_get_value_name_int(0, "potato", pData[playerid][pPotato]);
	cache_get_value_name_int(0, "wheat", pData[playerid][pWheat]);
	cache_get_value_name_int(0, "orange", pData[playerid][pOrange]);
	cache_get_value_name_int(0, "price1", pData[playerid][pPrice1]);
	cache_get_value_name_int(0, "price2", pData[playerid][pPrice2]);
	cache_get_value_name_int(0, "price3", pData[playerid][pPrice3]);
	cache_get_value_name_int(0, "price4", pData[playerid][pPrice4]);
	cache_get_value_name_int(0, "marijuana", pData[playerid][pMarijuana]);
	Extra_Load(playerid);
	cache_get_value_name_int(0, "plant", pData[playerid][pPlant]);
	cache_get_value_name_int(0, "plant_time", pData[playerid][pPlantTime]);
	cache_get_value_name_int(0, "fishtool", pData[playerid][pFishTool]);
	cache_get_value_name_int(0, "fish", pData[playerid][pFish]);
	cache_get_value_name_int(0, "worm", pData[playerid][pWorm]);
	cache_get_value_name_int(0, "idcard", pData[playerid][pIDCard]);
	cache_get_value_name_int(0, "idcard_time", pData[playerid][pIDCardTime]);
	cache_get_value_name_int(0, "drivelic", pData[playerid][pDriveLic]);
	cache_get_value_name_int(0, "BizLic", pData[playerid][pBizLic]);
	cache_get_value_name_int(0, "BizLic_time", pData[playerid][pBizLicTime]);
	cache_get_value_name_int(0, "drivelictruck", pData[playerid][pDriveLicTruck]);
	cache_get_value_name_int(0, "drivelictruck_time", pData[playerid][pDriveLicTruckTime]);
	cache_get_value_name_int(0, "drivelicmobil", pData[playerid][pDriveLicMobil]);
	cache_get_value_name_int(0, "drivelic_time", pData[playerid][pDriveLicTime]);
	cache_get_value_name_int(0, "driveliccar_time", pData[playerid][pDriveLicCarTime]);
	cache_get_value_name_int(0, "weaponlic", pData[playerid][pWeaponLic]);
	cache_get_value_name_int(0, "weaponlic_time", pData[playerid][pWeaponLicTime]);
	cache_get_value_name_int(0, "huntlic_time", pData[playerid][pHuntLicTime]);
	cache_get_value_name_int(0, "hbemode", pData[playerid][pHBEMode]);
	cache_get_value_name_int(0, "togpm", pData[playerid][pTogPM]);
	cache_get_value_name_int(0, "toglog", pData[playerid][pTogLog]);
	cache_get_value_name_int(0, "togads", pData[playerid][pTogAds]);
	cache_get_value_name_int(0, "togwt", pData[playerid][pTogWT]);
	cache_get_value_name_int(0, "borax", pData[playerid][pBorax]);
	
	cache_get_value_name_int(0, "Gun1", pData[playerid][pGuns][0]);
	cache_get_value_name_int(0, "Gun2", pData[playerid][pGuns][1]);
	cache_get_value_name_int(0, "Gun3", pData[playerid][pGuns][2]);
	cache_get_value_name_int(0, "Gun4", pData[playerid][pGuns][3]);
	cache_get_value_name_int(0, "Gun5", pData[playerid][pGuns][4]);
	cache_get_value_name_int(0, "Gun6", pData[playerid][pGuns][5]);
	cache_get_value_name_int(0, "Gun7", pData[playerid][pGuns][6]);
	cache_get_value_name_int(0, "Gun8", pData[playerid][pGuns][7]);
	cache_get_value_name_int(0, "Gun9", pData[playerid][pGuns][8]);
	cache_get_value_name_int(0, "Gun10", pData[playerid][pGuns][9]);
	cache_get_value_name_int(0, "Gun11", pData[playerid][pGuns][10]);
	cache_get_value_name_int(0, "Gun12", pData[playerid][pGuns][11]);
	cache_get_value_name_int(0, "Gun13", pData[playerid][pGuns][12]);
	
	cache_get_value_name_int(0, "Ammo1", pData[playerid][pAmmo][0]);
	cache_get_value_name_int(0, "Ammo2", pData[playerid][pAmmo][1]);
	cache_get_value_name_int(0, "Ammo3", pData[playerid][pAmmo][2]);
	cache_get_value_name_int(0, "Ammo4", pData[playerid][pAmmo][3]);
	cache_get_value_name_int(0, "Ammo5", pData[playerid][pAmmo][4]);
	cache_get_value_name_int(0, "Ammo6", pData[playerid][pAmmo][5]);
	cache_get_value_name_int(0, "Ammo7", pData[playerid][pAmmo][6]);
	cache_get_value_name_int(0, "Ammo8", pData[playerid][pAmmo][7]);
	cache_get_value_name_int(0, "Ammo9", pData[playerid][pAmmo][8]);
	cache_get_value_name_int(0, "Ammo10", pData[playerid][pAmmo][9]);
	cache_get_value_name_int(0, "Ammo11", pData[playerid][pAmmo][10]);
	cache_get_value_name_int(0, "Ammo12", pData[playerid][pAmmo][11]);
	cache_get_value_name_int(0, "Ammo13", pData[playerid][pAmmo][12]);
	cache_get_value_name_int(0, "kepala", pData[playerid][pHead]);
	cache_get_value_name_int(0, "perut", pData[playerid][pPerut]);
	cache_get_value_name_int(0, "lengankiri", pData[playerid][pLHand]);
	cache_get_value_name_int(0, "lengankanan", pData[playerid][pRHand]);
	cache_get_value_name_int(0, "kakikiri", pData[playerid][pLFoot]);
	cache_get_value_name_int(0, "kakikanan", pData[playerid][pRFoot]);
	cache_get_value_name_int(0, "kurir", pData[playerid][pKurirEnd]);
	cache_get_value_name_int(0, "sparepart", pData[playerid][pSparepart]);
	cache_get_value_name_int(0, "senter", pData[playerid][pFlashlight]);
	cache_get_value_name(0, "Toggle", str);
	sscanf(str, "p<|>dd", TogglePlayer[playerid][ToggleDate], TogglePlayer[playerid][ToggleTime]);
	cache_get_value_name_int(0, "streamer", pData[playerid][pStreamer]);
	cache_get_value_name_int(0, "repairkit", pData[playerid][pRepairKit]);
	cache_get_value_name_int(0, "delaytruckdeli", pData[playerid][pDelayTruckerDeli]);
	cache_get_value_name_int(0, "delaydeer", pData[playerid][pDelayDeer]);
	cache_get_value_name_int(0, "rawmilk", pData[playerid][pRawMilk]);
    cache_get_value_name_int(0, "milk", pData[playerid][pMilk]);
	cache_get_value_name_int(0, "sidejobid", pData[playerid][pInsidejob]);
	cache_get_value_name_int(0, "accent", pData[playerid][pAccent]);

	cache_get_value_name_int(0, "delaytruck", pData[playerid][pDelaytruck]);
	cache_get_value_name_int(0, "delaybaggage", pData[playerid][pDelayBaggage]);
	cache_get_value_name_int(0, "delaysapi", pData[playerid][pDelayJobSapi]);
	cache_get_value_name_int(0, "delaylumber", pData[playerid][pDelayLumber]);
	cache_get_value_name_int(0, "delayminer", pData[playerid][pDelayminer]);
	cache_get_value_name_int(0, "delayproduct", pData[playerid][pDelayProduct]);
	cache_get_value_name_int(0, "gymvip", pData[playerid][pGymVip]);

	//skills
	cache_get_value_name_int(0, "skillstruck", pData[playerid][pSkillsTruck]);
	cache_get_value_name_int(0, "skillsfish", pData[playerid][pSkillsFish]);
	cache_get_value_name_int(0, "skillsmech", pData[playerid][pSkillsMech]);
	cache_get_value_name_int(0, "skillsfarmer", pData[playerid][pSkillsFarmer]);

	cache_get_value_name_int(0, "furnstore", pData[playerid][pFurnStore]);

	cache_get_value_name_int(0, "inflat", pData[playerid][pInFlat]);
	
	cache_get_value_name_int(0, "phoneringtone", pData[playerid][pCallRingtone]);
	cache_get_value_name_int(0, "phonetextringtone", pData[playerid][pTextRingtone]);

	cache_get_value_name_int(0, "dagingrusa", pData[playerid][pDagingRusa]);
	cache_get_value_name_int(0, "huntlicense", pData[playerid][pHuntLic]);
	new columnWeaponSTatus[24];
	for (new i = 21; i < 46; i++)
	{
		format(columnWeaponSTatus, sizeof(columnWeaponSTatus), "weaponstatus%d", i);
		cache_get_value_name_int(0, columnWeaponSTatus, WeaponLegalStatus[playerid][i]);
	}

	
	for (new i; i < 17; i++)
	{
		WeaponSettings[playerid][i][Position][0] = -0.116;
		WeaponSettings[playerid][i][Position][1] = 0.189;
		WeaponSettings[playerid][i][Position][2] = 0.088;
		WeaponSettings[playerid][i][Position][3] = 0.0;
		WeaponSettings[playerid][i][Position][4] = 44.5;
		WeaponSettings[playerid][i][Position][5] = 0.0;
		WeaponSettings[playerid][i][Bone] = 1;
		WeaponSettings[playerid][i][Hidden] = false;
	}
	
	SetPlayerHealthEx(playerid, pData[playerid][pHealth]);
	SetPlayerArmourEx(playerid, pData[playerid][pArmour]);

	WeaponTick[playerid] = 0;
	WeaponTick[playerid] = 0;
	EditingWeapon[playerid] = 0;
	
	new string[128];
	mysql_format(g_SQL, string, sizeof(string), "SELECT * FROM weaponsettings WHERE Owner = '%d'", pData[playerid][pID]);
	mysql_tquery(g_SQL, string, "OnWeaponsLoaded", "d", playerid);

	new strong[128];
	mysql_format(g_SQL, strong, sizeof(strong), "SELECT * FROM `contacts` WHERE `ID` = '%d'", pData[playerid][pID]);
	mysql_tquery(g_SQL, strong, "LoadContact", "d", playerid);

	mysql_format(g_SQL, string, sizeof(string), "SELECT * FROM baju WHERE Owner='%s' LIMIT 1", pData[playerid][pName]);
	mysql_tquery(g_SQL, string, "LoadPlayerBaju", "i", playerid);

	//OnHistoryCallAdded(playerid);
	KillTimer(pData[playerid][LoginTimer]);
	pData[playerid][LoginTimer] = 0;
	pData[playerid][IsLoggedIn] = true;

	SetTimerEx("SpawnNotif", 6000, false, "i", playerid);
	
	MySQL_LoadPlayerToys(playerid);
	LoadPlayerVehicle(playerid);

	SetSpawnInfo(playerid, NO_TEAM, pData[playerid][pSkin], pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ], pData[playerid][pPosA], 0, 0, 0, 0, 0, 0);
	SpawnPlayer(playerid);
	pData[playerid][pNotifSpawn] = 1;

	foreach(new ii : Player)
	{
		if(pData[ii][pTogLog] == 0)
		{
			SendClientMessageEx(ii, ARWIN, "[SERVER]: "YELLOW_E"%s "WHITE_E"connected to the server.", pData[playerid][pName]);
		}
	}
	SendClientMessageEx(playerid, ARWIN, ""WHITE_E"Hey "BLUE_E"%s"WHITE_E", Welcome Back To "RED_E"GTA:Street Roleplay", pData[playerid][pName]);
	SendClientMessageEx(playerid, ARWIN, ""WHITE_E"[Civilland MOTD]: "GREEN_E"Please Read the rules first");
	SendClientMessageEx(playerid, ARWIN, ""WHITE_E"Visit Us and register on our discord at "YELLOW_E"discord.gg/pT54NwSGgq "WHITE_E"to stay updated.");
	return 1;
}

function CekNamaDobelJing(playerid, name[])
{
	new rows = cache_num_rows();
	if(rows > 0)
	{
		Dialog_Show(playerid, DialogChar, DIALOG_STYLE_INPUT, "Create Character", "ERROR: This name is already used by the other player!\nInsert your new Character Name\n\nExample: Finn_Xanderz, Javier_Cooper etc.", "Create", "Back");
	}
	else 
	{
		new characterQuery[178];
		mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "INSERT INTO players ( username, ucp, reg_date ) VALUES ('%s', '%s', CURRENT_TIMESTAMP())", name, GetName(playerid));
		mysql_tquery(g_SQL, characterQuery, "OnPlayerRegister", "d", playerid);

		SetPlayerName(playerid, name);
		format(pData[playerid][pName], MAX_PLAYER_NAME, name);
	}
}


function OnPlayerRegister(playerid)
{
	if(pData[playerid][IsLoggedIn] == true)
		return Error(playerid, "You already logged in!");
		
	pData[playerid][pID] = cache_insert_id();
	pData[playerid][IsLoggedIn] = true;

	pData[playerid][pPosX] = DEFAULT_POS_X;
	pData[playerid][pPosY] = DEFAULT_POS_Y;
	pData[playerid][pPosZ] = DEFAULT_POS_Z;
	pData[playerid][pPosA] = DEFAULT_POS_A;
	pData[playerid][pInt] = 0;
	pData[playerid][pWorld] = 0;
	pData[playerid][pGender] = 0;
	
	format(pData[playerid][pAdminname], MAX_PLAYER_NAME, "None");
	format(pData[playerid][pEmail], 40, "None");
	pData[playerid][pHealth] = 100.0;
	pData[playerid][pArmour] = 0.0;
	pData[playerid][pLevel] = 1;
	pData[playerid][pHunger] = 100;
	pData[playerid][pBladder] = 100;
	pData[playerid][pEnergy] = 100;
	pData[playerid][pBankMoney] = 10000;

	pData[playerid][pHead] = 100;
	pData[playerid][pPerut] = 100;
	pData[playerid][pLHand] = 100;
	pData[playerid][pRHand] = 100;
	pData[playerid][pLFoot] = 100;
	pData[playerid][pRFoot] = 100;
	TogglePlayer[playerid][ToggleDate] = TogglePlayer[playerid][ToggleTime] = 1;
	new query[128], rand = RandomEx(111111, 999999);
	new rek = rand+pData[playerid][pID];
	mysql_format(g_SQL, query, sizeof(query), "SELECT brek FROM players WHERE brek='%d'", rek);
	mysql_tquery(g_SQL, query, "BankRek", "id", playerid, rek);
	
	SetSpawnInfo(playerid, NO_TEAM, 0, pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ], pData[playerid][pPosA], 0, 0, 0, 0, 0, 0);
	SpawnPlayer(playerid);
	return 1;
}

function BankRek(playerid, brek)
{
	if(cache_num_rows() > 0)
	{
		//Rekening Exist
		new query[128], rand = RandomEx(11111, 99999);
		new rek = rand+pData[playerid][pID];
		mysql_format(g_SQL, query, sizeof(query), "SELECT brek FROM players WHERE brek='%d'", rek);
		mysql_tquery(g_SQL, query, "BankRek", "is", playerid, rek);
		Info(playerid, "Your Bank rekening number is same with someone. We will research new.");
	}
	else
	{
		new query[128];
	    mysql_format(g_SQL, query, sizeof(query), "UPDATE players SET brek='%d' WHERE reg_id=%d", brek, pData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		pData[playerid][pBankRek] = brek;
	}
    return true;
}

function PhoneNumber(playerid, phone)
{
	if(cache_num_rows() > 0)
	{
		//Rekening Exist
		new query[128], rand = RandomEx(1111, 9888);
		new phones = rand+pData[playerid][pID];
		mysql_format(g_SQL, query, sizeof(query), "SELECT phone FROM players WHERE phone='%d'", phones);
		mysql_tquery(g_SQL, query, "PhoneNumber", "is", playerid, phones);
		Info(playerid, "Your Phone number is same with someone. We will research new.");
	}
	else
	{
		new query[128];
	    mysql_format(g_SQL, query, sizeof(query), "UPDATE players SET phone='%d' WHERE reg_id=%d", phone, pData[playerid][pID]);
		mysql_tquery(g_SQL, query);
		pData[playerid][pPhone] = phone;
	}
    return true;
}

function PlayerTimerLevel(playerid)
{
    if (pData[playerid][pCurrHours] >= 2) // Jika pemain telah bermain selama 2 jam atau lebih
    {
		pData[playerid][pLevel] += 1; // Menaikkan level
		pData[playerid][pHours] ++; // Tambahkan jam
        // Update skor pemain
        SetPlayerScore(playerid, pData[playerid][pLevel]);

        // Tampilkan pesan level up
        new msg[128];
        format(msg, sizeof(msg), "~g~Level Up!~n~~w~Sekarang Anda level ~r~%d", pData[playerid][pLevel]);
        GameTextForPlayer(playerid, msg, 6000, 1);
        PlayerPlaySound(playerid, 1139, 0.0, 0.0, 0.0); // Efek suara level up
		PlayAudioStreamForPlayer(playerid, "http://g.top4top.io/m_3370dbyx21.mp3");

		pData[playerid][pCurrHours] = 0;
		pData[playerid][pCurrMinutes] = 0;
		pData[playerid][pCurrSeconds] = 0;
    }
}

function OnLoginTimeout(playerid)
{
	pData[playerid][LoginTimer] = 0;

	ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "Login", "You have been kicked for taking too long to login successfully to your account.", "Okay", "");
	KickEx(playerid);
	return 1;
}


function _KickPlayerDelayed(playerid)
{
	Kick(playerid);
	return 1;
}

function SafeLogin(playerid)
{
	// Main Menu Features.
	SetPlayerVirtualWorld(playerid, 0);
}

//---------[ Textdraw ]----------

// Info textdraw timer for hiding the textdraw
function InfoTD_MSG(playerid, ms_time, text[])
{
	if(GetPVarInt(playerid, "InfoTDshown") != -1)
	{
	    PlayerTextDrawHide(playerid, InfoTD[playerid]);
	    KillTimer(GetPVarInt(playerid, "InfoTDshown"));
	}

    PlayerTextDrawSetString(playerid, InfoTD[playerid], text);
    PlayerTextDrawShow(playerid, InfoTD[playerid]);
	SetPVarInt(playerid, "InfoTDshown", SetTimerEx("InfoTD_Hide", ms_time, false, "i", playerid));
}

function InfoTD_Hide(playerid)
{
	SetPVarInt(playerid, "InfoTDshown", -1);
	PlayerTextDrawHide(playerid, InfoTD[playerid]);
}

function MessageTextdraw(playerid, ms_time, text[])
{
	if(GetPVarInt(playerid, "InfoMessageShown") != -1)
	{
	    PlayerTextDrawHide(playerid, MessageTD[playerid]);
	    KillTimer(GetPVarInt(playerid, "InfoMessageShown"));
	}

    PlayerTextDrawSetString(playerid, MessageTD[playerid], text);
    PlayerTextDrawShow(playerid, MessageTD[playerid]);
	SetPVarInt(playerid, "InfoMessageShown", SetTimerEx("Message_Hide", ms_time, false, "i", playerid));
}

function Message_Hide(playerid)
{
	SetPVarInt(playerid, "InfoMessageShown", -1);
	PlayerTextDrawHide(playerid, MessageTD[playerid]);
}

//---------[Admin Function ]----------

function a_ChangeAdminName(otherplayer, playerid, nname[])
{
	if(cache_num_rows() > 0)
	{
		// Name Exists
		Error(playerid, "Akun "DARK_E"'%s' "GREY_E"Telah ada! Harap gunakan yang lain", nname);
	}
	else
	{
		new query[512];
	    format(query, sizeof(query), "UPDATE players SET adminname='%e' WHERE reg_id=%d", nname, pData[otherplayer][pID]);
		mysql_tquery(g_SQL, query);
		format(pData[otherplayer][pAdminname], MAX_PLAYER_NAME, "%s", nname);
		Servers(playerid, "You has set admin name player %s to %s", pData[otherplayer][pName], nname);
	}
    return true;
}

function LoadStats(playerid, PlayersName[])
{
	if(!cache_num_rows())
	{
		Error(playerid, "Account '%s' does not exist.", PlayersName);
	}
	else
	{
		new email[40], admin, helper, level, levelup, vip, viptime, coin, regdate[40], lastlogin[40], money, bmoney, brek,
			jam, menit, detik, gender, age[40], faction, family, warn, job, job2, int, world, ucp[30], reg_id, phonestatus, phone, twitter[40];
		cache_get_value_index(0, 0, email);
		cache_get_value_index_int(0, 1, admin);
		cache_get_value_index_int(0, 2, helper);
		cache_get_value_index_int(0, 3, level);
		cache_get_value_index_int(0, 4, levelup);
		cache_get_value_index_int(0, 5, vip);
		cache_get_value_index_int(0, 6, viptime);
		cache_get_value_index_int(0, 7, coin);
		cache_get_value_index(0, 8, regdate);
		cache_get_value_index(0, 9, lastlogin);
		cache_get_value_index_int(0, 10, money);
		cache_get_value_index_int(0, 11, bmoney);
		cache_get_value_index_int(0, 12, brek);
		cache_get_value_index_int(0, 13, jam);
		cache_get_value_index_int(0, 14, menit);
		cache_get_value_index_int(0, 15, detik);
		cache_get_value_index_int(0, 16, gender);
		cache_get_value_index(0, 17, age);
		cache_get_value_index_int(0, 18, faction);
		cache_get_value_index_int(0, 19, family);
		cache_get_value_index_int(0, 20, warn);
		cache_get_value_index_int(0, 21, job);
		cache_get_value_index_int(0, 22, job2);
		cache_get_value_index_int(0, 23, int);
		cache_get_value_index_int(0, 24, world);
		cache_get_value_index(0, 25, ucp);
		cache_get_value_index_int(0, 26, reg_id);
		cache_get_value_index_int(0, 27, phone);
		cache_get_value_index_int(0, 28, phonestatus);
		cache_get_value_index(0, 29, twitter);

		
		new header[248], scoremath = ((level)*5), fac[24], Cache:checkfamily, gstr[2468], query[128];
	
		if(faction == 1)
		{
			fac = "San Andreas Police";
		}
		else if(faction == 2)
		{
			fac = "San Andreas Goverment";
		}
		else if(faction == 3)
		{
			fac = "San Andreas Medic";
		}
		else if(faction == 4)
		{
			fac = "San Andreas News";
		}
		else
		{
			fac = "None";
		}
		
		new name1[30];
		if(vip == 1)
		{
			name1 = ""LG_E"Bronze";
		}
		else if(vip == 2)
		{
			name1 = ""YELLOW_E"Silver";
		}
		else if(vip == 3)
		{
			name1 = ""PURPLE_E"Diamond";
		}
		else
		{
			name1 = "None";
		}
		
		new pstatus[36];
		if(phonestatus == 1)
		{
			format(pstatus, 36, "{7fff00}Online{ffffff}");
		}
		else
		{
			format(pstatus, 36, "{ff0000}Offline{ffffff}");
		}

		format(query, sizeof(query), "SELECT * FROM `familys` WHERE `ID`='%d'", family);
		checkfamily = mysql_query(g_SQL, query);
		
		new rows = cache_num_rows(), fname[128];
		
		if(rows)
		{
			new fam[128];
			cache_get_value_name(0, "name", fam);
			format(fname, 128, fam);
		}
		else
		{
			format(fname, 128, "None");
		}

		format(header,sizeof(header),"Statistics "WHITE_E"("BLUE_E"%s"WHITE_E")", ReturnTime());
		format(gstr,sizeof(gstr),""RED_E"In Character"WHITE_E"\n");
		format(gstr,sizeof(gstr),"%sGender: [%s] | Money: ["LG_E"%s"WHITE_E"] | Bank: ["LG_E"%s"WHITE_E"] | Rekening Bank: [%d]\n", gstr, (gender == 2) ? ("Female") : ("Male"), FormatMoney(money), FormatMoney(bmoney), brek);
		format(gstr,sizeof(gstr),"%sPhone Number: [%d] | Birdthdate: [%s] | Job: [%s] | Job2: [%s]\n", gstr, phone, age, GetJobName(job), GetJobName(job2));
		format(gstr,sizeof(gstr),"%sFaction: [%s] | Family: [%s] | Phone Status : [%s] | Twitter : [{0099ff}%s{ffffff}]\n\n", gstr, fac, fname, pstatus, twitter);
		format(gstr,sizeof(gstr),"%s"RED_E"Out of Character"WHITE_E"\n", gstr);
		format(gstr,sizeof(gstr),"%sUCP: [{15D4ED}%s{ffffff}] | Name: [{15D4ED}%s{ffffff}] | UID: [%d] | Level score: [%d/%d]\n", gstr, ucp, PlayersName, reg_id, levelup, scoremath);
		format(gstr,sizeof(gstr),"%sEmail: [%s] | Warning:[{ff0000}%d/20{ffffff}] | Last Login: [%s]\n", gstr, email, warn, lastlogin);
		format(gstr,sizeof(gstr),"%sStaff: [%s{FFFFFF}] | Time Played: [%d hour(s) %d minute(s) %02d second(s)] | Gold Coin: [{ffff00}%d{ffffff}]\n", gstr, GetStaffRank(admin), jam, menit, detik, coin);
		if(viptime != 0)
		{
			format(gstr,sizeof(gstr),"%sVIP Level: [%s{FFFFFF}] | VIP Time: [%s]\n", gstr, name1, ReturnTimelapse(gettime(), viptime));
		}
		else
		{
			format(gstr,sizeof(gstr),"%sVIP Level: [%s{FFFFFF}] | VIP Time: [None]\n", gstr, name1, GetVipRank(vip));
		}
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, header, gstr, "Close", "");
		
		cache_delete(checkfamily);
	}
	return true;
}

stock SetExpPlayer(playerid, exp)
{
	new scoremath = pData[playerid][pLevel] * 108;

	pData[playerid][pLevelUp] += exp;

	if(pData[playerid][pLevel] < 100 && pData[playerid][pLevelUp] >= scoremath)
	{
		pData[playerid][pLevel]++;
		SetPlayerScore(playerid, pData[playerid][pLevel]);
		pData[playerid][pLevelUp] -= scoremath;
	}
	return 1;
}

function CheckPlayerIP(playerid, zplayerIP[])
{
	new count = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(count)
	{
		datez = 0;
 		line = "";
 		format(line, sizeof(line), "Names matching IP: %s:\n\n", zplayerIP);
 		for(new i = 0; i != count; i++)
		{
			// Get the name  ache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\t\t");
		}

		tstr = "{ACB5BA}Aliases for {70CAFA}", strcat(tstr, zplayerIP);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	else
 	{
		Error(playerid, "No other accounts from this IP!");
	}
	return 1;
}

function CheckPlayerIP2(playerid, zplayerIP[])
{
	new rows = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(!rows)
	{
		Error(playerid, "No other accounts from this IP!");
	}
	else
 	{
 		datez = 0;
 		line = "";
 		format(line, sizeof(line), "Names matching IP: %s:\n\n", zplayerIP);
 		for(new i = 0; i != rows; i++)
		{
			// Get the name from the cache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\t\t");
		}

		tstr = "{ACB5BA}Aliases for {70CAFA}", strcat(tstr, zplayerIP);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	return 1;
}

function JailPlayer(playerid)
{
	ShowPlayerDialog(playerid, -1, DIALOG_STYLE_LIST, "Close", "Close", "Close", "Close");
	SetPlayerPositionEx(playerid, -310.64, 1894.41, 34.05, 178.17, 2000);
	SetPlayerInterior(playerid, 10);
	SetPlayerVirtualWorld(playerid, 100);
	SetPlayerWantedLevel(playerid, 0);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	//ResetPlayerWeaponsEx(playerid);
	pData[playerid][pInBiz] = -1;
	pData[playerid][pInHouse] = -1;
	pData[playerid][pInDoor] = -1;
	pData[playerid][pInFamily] = -1;	
	pData[playerid][pCuffed] = 0;
	PlayerPlaySound(playerid, 1186, 0, 0, 0);
	return true;
}

//-----------[ Banneds Function ]----------

function OnOBanQueryData(adminid, NameToBan[], banReason[], banTime)
{
	new mstr[512];
	mstr = "";
	if(!cache_num_rows())
	{
		Error(adminid, "Account '%s' does not exist.", NameToBan);
	}
	else
	{
		new datez, PlayerIP[16];
		cache_get_value_index(0, 0, PlayerIP);
		if(banTime != 0)
	    {
			datez = gettime() + (banTime * 86400);
            Servers(adminid, "You have temp-banned %s (IP: %s) from the server.", NameToBan, PlayerIP);
			SendClientMessageToAllEx(COLOR_RED, "Server: "GREY2_E"Admin %s telah membanned offline player %s selama %d hari. [Reason: %s]", pData[adminid][pAdminname], NameToBan, banTime, banReason);
		}
		else
		{
			Servers(adminid, "You have permanent-banned %s (IP: %s) from the server.", NameToBan, PlayerIP);
			SendClientMessageToAllEx(COLOR_RED, "Server: "GREY2_E"Admin %s telah membanned offline player %s secara permanent. [Reason: %s]", pData[adminid][pAdminname], NameToBan, banReason);
		}
		new query[512];
		mysql_format(g_SQL, query, sizeof(query), "INSERT INTO banneds(name, ip, admin, reason, ban_date, ban_expire) VALUES ('%s', '%s', '%s', '%s', UNIX_TIMESTAMP(), %d)", NameToBan, PlayerIP, pData[adminid][pAdminname], banReason, datez);
		mysql_tquery(g_SQL, query);
	}
	return true;
}


//-------------[ Player Update Function ]----------

function DragUpdate(playerid, targetid)
{
    if(pData[targetid][pDragged] && pData[targetid][pDraggedBy] == playerid)
    {
        static
        Float:fX,
        Float:fY,
        Float:fZ,
        Float:fAngle;

        GetPlayerPos(playerid, fX, fY, fZ);
        GetPlayerFacingAngle(playerid, fAngle);

        fX -= 3.0 * floatsin(-fAngle, degrees);
        fY -= 3.0 * floatcos(-fAngle, degrees);

        SetPlayerPos(targetid, fX, fY, fZ);
        SetPlayerInterior(targetid, GetPlayerInterior(playerid));
        SetPlayerVirtualWorld(targetid, GetPlayerVirtualWorld(playerid));
		//ApplyAnimation(targetid, "PED", "BIKE_fall_off", 4.1, 0, 1, 1, 1, 0, 1);
		ApplyAnimation(targetid,"PED","WALK_civi",4.1,1,1,1,1,1);
    }
    return 1;
}

function UnfreezePee(playerid)
{
    TogglePlayerControllable(playerid, 1);
    pData[playerid][pBladder] = 100;
    ClearAnimations(playerid);
	StopLoopingAnim(playerid);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	return 1;
}

function UnfreezeSleep(playerid)
{
    TogglePlayerControllable(playerid, 1);
    pData[playerid][pEnergy] = 100;
	pData[playerid][pHunger] -= 3;
    ClearAnimations(playerid);
	StopLoopingAnim(playerid);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	InfoTD_MSG(playerid, 3000, "Sleeping Done!");
	return 1;
}

function RefullCar(playerid, vehicleid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	//if(!IsValidVehicle(vehicleid)) return 0;
	if(pData[playerid][pActivityStatus] != 1) return 0;
	if(GetNearestVehicleToPlayer(playerid, 3.8, false) == vehicleid)
    {
		if(pData[playerid][pActivityTime] >= 100 && IsValidVehicle(vehicleid))
		{
			new fuels = GetVehicleFuel(vehicleid);
		
			SetVehicleFuel(vehicleid, fuels+300);
			InfoTD_MSG(playerid, 8000, "Refulling done!");
			//SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s has successfully refulling the vehicle.", ReturnName(playerid));
			KillTimer(pData[playerid][pActivity]);
			pData[playerid][pActivityStatus] = 0;
			pData[playerid][pActivityTime] = 0;
			HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
			PlayerTextDrawHide(playerid, ActiveTD[playerid]);
		}
		else if(pData[playerid][pActivityTime] < 100 && IsValidVehicle(vehicleid))
		{
			pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
		}
		else
		{
			Error(playerid, "Refulling fail! Anda tidak berada didekat kendaraan tersebut!");
			KillTimer(pData[playerid][pActivity]);
			pData[playerid][pActivityStatus] = 0;
			pData[playerid][pActivityTime] = 0;
			HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
			PlayerTextDrawHide(playerid, ActiveTD[playerid]);
		}
	}
	else
	{
		Error(playerid, "Refulling fail! Anda tidak berada didekat kendaraan tersebut!");
		KillTimer(pData[playerid][pActivity]);
		pData[playerid][pActivityStatus] = 0;
		pData[playerid][pActivityTime] = 0;
		HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
		PlayerTextDrawHide(playerid, ActiveTD[playerid]);
		return 1;
	}
	return 1;
}

//Bank
function SearchRek(playerid, rek)
{
	if(!cache_num_rows())
	{
		// Rekening tidak ada
		Error(playerid, "Rekening bank "YELLOW_E"'%d' "WHITE_E"tidak terdaftar!", rek);
		pData[playerid][pTransfer] = 0;
	    
	}
	else
	{
	    // Proceed
		new query[128];
		mysql_format(g_SQL, query, sizeof(query), "SELECT username,brek FROM players WHERE brek='%d'", rek);
		mysql_tquery(g_SQL, query, "SearchRek2", "id", playerid, rek);
	}
}

function SearchRek2(playerid, rek)
{
	if(cache_num_rows())
	{
		new name[128], brek, mstr[128];
		cache_get_value_index(0, 0, name);
		cache_get_value_index_int(0, 1, brek);
		
		//format(pData[playerid][pTransferName], 128, "%s" name);
		pData[playerid][pTransferName] = name;
		pData[playerid][pTransferRek] = brek;
		format(mstr, sizeof(mstr), ""WHITE_E"No Rek Target: "YELLOW_E"%d\n"WHITE_E"Nama Target: "YELLOW_E"%s\n"WHITE_E"Jumlah: "GREEN_E"%s\n\n"WHITE_E"Anda yakin akan melanjutkan mentransfer?", brek, name, FormatMoney(pData[playerid][pTransfer]));
		ShowPlayerDialog(playerid, DIALOG_BANKCONFIRM, DIALOG_STYLE_MSGBOX, ""LB_E"Bank", mstr, "Transfer", "Cancel");
	}
	return true;
}

//----------[ JOB FUNCTION ]-------------

//Server Timer
function pCountDown()
{
	Count--;
	if(0 >= Count)
	{
		Count = -1;
		KillTimer(countTimer);
		foreach(new ii : Player)
		{
 			if(showCD[ii] == 1)
   			{
   				GameTextForPlayer(ii, "~w~GO~r~!~g~!~b~!", 2500, 6);
   				PlayerPlaySound(ii, 1057, 0, 0, 0);
   				showCD[ii] = 0;
			}
		}
	}
	else
	{
		foreach(new ii : Player)
		{
 			if(showCD[ii] == 1)
   			{
				GameTextForPlayer(ii, CountText[Count-1], 2500, 6);
				PlayerPlaySound(ii, 1056, 0, 0, 0);
   			}
		}
	}
	return 1;
}


//----------[ Other Function ]-----------

function SetPlayerToUnfreeze(playerid, Float:x, Float:y, Float:z, Float:a)
{
    if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z))
        return 0;

    pData[playerid][pFreeze] = 0;
    SetPlayerPos(playerid, x, y, z);
	SetPlayerFacingAngle(playerid, a);
    TogglePlayerControllable(playerid, 1);
    return 1;
}

/*function SetVehicleToUnfreeze(playerid, vehicleid, Float:x, Float:y, Float:z, Float:a)
{
    if(!IsPlayerInRangeOfPoint(playerid, 15.0, x, y, z))
        return 0;

    pData[playerid][pFreeze] = 0;
    SetVehiclePos(vehicleid, x, y, z);
	SetVehicleZAngle(vehicleid, a);
    TogglePlayerControllable(playerid, 1);
    return 1;
}*/

//==========[ Whitelist System ]

function KickTimer(playerid)
{
	KickEx(playerid);
	return 1;
}

stock GetName(playerid)
{
	new name[MAX_PLAYER_NAME];
 	GetPlayerName(playerid,name,sizeof(name));
	return name;
}


function CheckUCP(playerid, nameucp[])
{
	new count = cache_num_rows(), datez, line[248], tstr[64], lstr[128];
	if(count)
	{
		datez = 0;
 		line = "";
 		format(line, sizeof(line), ">> List <<\n\n", nameucp);
 		for(new i = 0; i != count; i++)
		{
			// Get the name  ache and append it to the dialog content
			cache_get_value_index(i, 0, lstr);
			strcat(line, lstr);
			datez ++;

			if(datez == 5)
				strcat(line, "\n"), datez = 0;
			else
				strcat(line, "\n");
		}

		tstr = "UCP: {ff0000}", strcat(tstr, nameucp);
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, tstr, line, "Close", "");
	}
	else
 	{
		Error(playerid, "UCP %s tidak di temukan", nameucp);
	}
	return 1;
}

GetPlayerNameEx(playerid)
{
	new
		name[MAX_PLAYER_NAME];

	GetPlayerName(playerid, name, sizeof(name));
	return name;
}

IsPlayerOnline(const name[], &id = INVALID_PLAYER_ID)
{
	foreach(new i : Player)
	{
	    if(!strcmp(GetPlayerNameEx(i), name))
	    {
	        id = i;
	        return 1;
		}
	}

	id = INVALID_PLAYER_ID;
	return 0;
}

function TollGate_Load() 
{
	new rows = cache_num_rows();

	for (new i = 0; i < rows; i ++) 
	{
		cache_get_value_int(i, "ID", TollGate[i][tID]);
		cache_get_value_int(i, "Model", TollGate[i][tModel]);
		TollGate[i][tStatus] = 0;
		cache_get_value_float(i, "PosX", TollGate[i][tPos][0]);
		cache_get_value_float(i, "PosY", TollGate[i][tPos][1]);
		cache_get_value_float(i, "PosZ", TollGate[i][tPos][2]);
		cache_get_value_float(i, "RotX", TollGate[i][tPos][3]);
		cache_get_value_float(i, "RotY", TollGate[i][tPos][4]);
		cache_get_value_float(i, "RotZ", TollGate[i][tPos][5]);
		cache_get_value_float(i, "MoveX", TollGate[i][tMove][0]);
		cache_get_value_float(i, "MoveY", TollGate[i][tMove][1]);
		cache_get_value_float(i, "MoveZ", TollGate[i][tMove][2]);
		cache_get_value_float(i, "MoveRotX", TollGate[i][tMove][3]);
		cache_get_value_float(i, "MoveRotY", TollGate[i][tMove][4]);
		cache_get_value_float(i, "MoveRotZ", TollGate[i][tMove][5]);

		Iter_Add(Tolls, i);

		TollGate_Refresh(i);
	}
	printf("[Database: Loaded] toll gate data (%d count)", rows);
	return 1;
}

TollGate_Create(modelid, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz) 
{
	new id = INVALID_ITERATOR_SLOT;

	if ((id = Iter_Free(Tolls)) != INVALID_ITERATOR_SLOT) 
	{
		Iter_Add(Tolls, id);
		
		TollGate[id][tModel] = modelid;
		TollGate[id][tStatus] = 0;
		TollGate[id][tPos][0] = x;
		TollGate[id][tPos][1] = y;
		TollGate[id][tPos][2] = z;
		TollGate[id][tPos][3] = rx;
		TollGate[id][tPos][4] = ry;
		TollGate[id][tPos][5] = rz;
		TollGate[id][tMove][0] = x;
		TollGate[id][tMove][1] = y;
		TollGate[id][tMove][2] = z;
		TollGate[id][tMove][3] = rx;
		TollGate[id][tMove][4] = ry;
		TollGate[id][tMove][5] = rz;
		new cQuery[2248];
		format(cQuery, sizeof(cQuery), "INSERT INTO `tollgate` (`Model`) VALUES ('%d')", modelid);
		mysql_tquery(g_SQL, cQuery, "OnTollGateCreated", "d", id);
		return id;
	}
	return INVALID_ITERATOR_SLOT;
}

function OnTollGateCreated(id) 
{
	if (Iter_Contains(Tolls, id)) 
	{
		TollGate[id][tID] = cache_insert_id();

		TollGate_Refresh(id);
		TollGate_Save(id);
		return 1;
	}
	return 0;
}

TollGate_Save(id) 
{
	new query[650];

	format(query,sizeof(query),"UPDATE `tollgate` SET `Model` = '%d', `PosX` = '%f', `PosY` = '%f', `PosZ` = '%f', `RotX` = '%f', `RotY` = '%f', `RotZ` = '%f', `MoveX` = '%f', `MoveY` = '%f', `MoveZ` = '%f', `MoveRotX` = '%f', `MoveRotY` = '%f', `MoveRotZ` = '%f' WHERE `ID` = '%d'",
	TollGate[id][tModel],
	TollGate[id][tPos][0],
	TollGate[id][tPos][1],
	TollGate[id][tPos][2],
	TollGate[id][tPos][3],
	TollGate[id][tPos][4],
	TollGate[id][tPos][5],
	TollGate[id][tMove][0],
	TollGate[id][tMove][1],
	TollGate[id][tMove][2],
	TollGate[id][tMove][3],
	TollGate[id][tMove][4],
	TollGate[id][tMove][5],
	TollGate[id][tID]
	);
	return mysql_tquery(g_SQL, query);
}

TollGate_Delete(id) 
{
	if (Iter_Contains(Tolls, id)) 
	{
		Iter_Remove(Tolls, id);
		new cQuery[2248];
		format(cQuery, sizeof(cQuery), "DELETE FROM `tollgate` WHERE `ID` = '%d'", TollGate[id][tID]);
		mysql_tquery(g_SQL, cQuery);
		if (IsValidDynamicObject(TollGate[id][tObj]))
		DestroyDynamicObject(TollGate[id][tObj]);

		TollGate[id][tID] = 0;
		TollGate[id][tObj] = INVALID_STREAMER_ID;
		return 1;
	}
	return 0;
}

TollGate_Refresh(id) 
{
	if(!IsValidDynamicObject(TollGate[id][tObj])) TollGate[id][tObj] = CreateDynamicObject(TollGate[id][tModel], PosArrTollGate{id});

	TollGate_Sync(id);
	TollGate[id][tStatus] = 0;
	return 1;
}

TollGate_Sync(id) 
{
	Streamer_SetIntData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_MODEL_ID,TollGate[id][tModel]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_X,TollGate[id][tPos][0]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_Y,TollGate[id][tPos][1]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_Z,TollGate[id][tPos][2]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_R_X,TollGate[id][tPos][3]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_R_Y,TollGate[id][tPos][4]);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT,TollGate[id][tObj],E_STREAMER_R_Z,TollGate[id][tPos][5]);
	return 1;
}

TollGate_Nearest(playerid) 
{
  	new id = -1, Float: playerdist, Float: tempdist = 9999.0;
	
	foreach (new i : Tolls)
	{
		playerdist = GetPlayerDistanceFromPoint(playerid, TollGate[i][tPos][0], TollGate[i][tPos][1], TollGate[i][tPos][2]);
		if(playerdist > 10.0) continue;
		if(playerdist <= tempdist) 
		{
			tempdist = playerdist;
			id = i;
		}
	}
  	return id;
}

RotateDynamicObject(objectid, Float:rotX, Float:rotY, Float:rotZ, Float:Speed12)
{
	new Float:X, Float:Y, Float:Z;
	new Float:SpeedConverted = floatmul(Speed12, 0.01);
	GetDynamicObjectPos(objectid, X, Y, Z);
	SetDynamicObjectPos(objectid, X, Y, floatadd(Z, 0.01));
	MoveDynamicObject(objectid, X, Y, Z, SpeedConverted, rotX, rotY, rotZ);
	return 1;
}

TollGate_Operate(playerid, id) 
{
	if(TollGate[id][tStatus] == 0) 
	{
		TollGate[id][tStatus] = 1;

		if(TollGate[id][tModel] == 968) 
		{
			TollGate_Timer[id] = 1;

			RotateDynamicObject(TollGate[id][tObj], TollGate[id][tMove][3], TollGate[id][tMove][4], TollGate[id][tMove][5], 1);

			SetTimerEx("TollGate_Closed", 5000, false, "d", id);

			if (pData[playerid][pPayToll] > 0) 
			{
				pData[playerid][pPayToll] -= 1;
				SendClientMessageEx(playerid,ARWIN,"TOLL: {FFFFFF}Used {00FFFF}1 toll card point {FFFFFF}to pay toll access.");
			} 
			else 
			{
				GivePlayerMoneyEx(playerid, -50);
				SendClientMessageEx(playerid,ARWIN,"TOLL: "WHITE_E"Kamu telah membayar Toll "GREEN_E"$0.50");
			}
		} 
		else 
		{
			MoveDynamicObject(TollGate[id][tObj], MoveArrTollGate{id});

			TollGate_Timer[id] = 1;

			SetTimerEx("TollGate_Closed", 5000, false, "d", id);

			if (pData[playerid][pPayToll] > 0) 
			{
				pData[playerid][pPayToll] -= 1;
				SendClientMessageEx(playerid,ARWIN,"TOLL: {FFFFFF}Used {00FFFF}1 toll card point {FFFFFF}to pay toll access.");
			} 
			else 
			{
				GivePlayerMoneyEx(playerid, -50);
				SendClientMessageEx(playerid,ARWIN,"TOLL: "WHITE_E"Kamu telah membayar Toll "GREEN_E"$0.50");
			}
		}
	} 
	else 
	{
		if(TollGate_Timer[id])
		{
			Error(playerid, "Please wait untill the gate is closed!");
		}
	}
	return 1;
}

function TollGate_Closed(id) 
{
	if (TollGate[id][tModel] == 968) 
	{
		TollGate[id][tStatus] = 0;
		RotateDynamicObject(TollGate[id][tObj], TollGate[id][tPos][3], TollGate[id][tPos][4], TollGate[id][tPos][5], 1.0);
		TollGate_Timer[id] = 0;
	} 
	else 
	{
		TollGate[id][tStatus] = 0;
		MoveDynamicObject(TollGate[id][tObj], TollGate[id][tPos][0], TollGate[id][tPos][1], TollGate[id][tPos][2], 3.0, TollGate[id][tPos][3], TollGate[id][tPos][4], TollGate[id][tPos][5]);
		TollGate_Timer[id] = 0;
	}
	return 1;
}

TollGate_SetObjectPos(id, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz) 
{
	if (Iter_Contains(Tolls, id)) 
	{
		TollGate[id][tPos][0] = x;
		TollGate[id][tPos][1] = y;
		TollGate[id][tPos][2] = z;
		TollGate[id][tPos][3] = rx;
		TollGate[id][tPos][4] = ry;
		TollGate[id][tPos][5] = rz;
		return 1;
	}
	return 0;
}

TollGate_SetObjectMove(id, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz) 
{
	if (Iter_Contains(Tolls, id)) 
	{
		TollGate[id][tMove][0] = x;
		TollGate[id][tMove][1] = y;
		TollGate[id][tMove][2] = z;
		TollGate[id][tMove][3] = rx;
		TollGate[id][tMove][4] = ry;
		TollGate[id][tMove][5] = rz;
		return 1;
	}
	return 0;
}

function EnterExitTimer(playerid)
{
	TogglePlayerControllable(playerid, 1);
	return 1;
}

function CameraLogin(playerid)
{
	switch(random(6))
	{
	    case 0:
	    {
			InterpolateCameraPos(playerid, 1400.400878, -1737.014526, 92.646148, 1771.815063, -1741.581420, 70.703231, 9000);
			InterpolateCameraLookAt(playerid, 1405.239013, -1736.679199, 91.429573, 1775.731933, -1739.247680, 68.650878, 9000);
	    }
	    case 1:
	    {
			InterpolateCameraPos(playerid, 2067.357421, -1914.845458, 77.126457, 2162.559814, -1563.017700, 63.680793, 7000);
			InterpolateCameraLookAt(playerid, 2068.106201, -1909.954223, 76.408630, 2162.281738, -1558.047241, 63.214595, 7000);
	    }
	    case 2:
	    {
			InterpolateCameraPos(playerid, 1840.053344, -1733.400756, 60.931621, 1963.133422, -1763.364624, 77.835762, 7000);
			InterpolateCameraLookAt(playerid, 1844.712890, -1733.955444, 59.204956, 1967.605834, -1763.862426, 75.656295, 7000);
	    }
	    case 3:
	    {
			InterpolateCameraPos(playerid, 1406.090942, -890.649230, 95.371109, 1543.376586, -897.526977, 104.968841, 7000);
			InterpolateCameraLookAt(playerid, 1406.484863, -885.718322, 94.642463, 1546.230346, -901.473266, 103.836219, 7000);
	    }
	    case 4:
	    {
			InterpolateCameraPos(playerid, 1766.647705, -1799.999511, 83.710655, 1555.844116, -1599.263793, 101.893363, 9000);
			InterpolateCameraLookAt(playerid, 1762.219238, -1797.717407, 83.286163, 1552.842041, -1601.462524, 98.553779, 9000);
	    }
	    case 5:
	    {
			InterpolateCameraPos(playerid, 1109.423706, -956.851989, 89.084526, 1323.938842, -903.115905, 113.600677, 9000);
			InterpolateCameraLookAt(playerid, 1104.463378, -957.352600, 88.703643, 1327.557739, -899.820861, 112.577796, 9000);
	    }
	}
	return 1;
}

//-----[ Button System ]-----	
function SAGSLobbyDoorClose()
{
	MoveDynamicObject(SAGSLobbyDoor[0], -2689.33, 807.425, 1499.95, 3);
	MoveDynamicObject(SAGSLobbyDoor[1], -2067.72, 2694.67, 1499.96, 3);
	MoveDynamicObject(SAGSLobbyDoor[2], -2062.2, 2693.16, 1499.98, 3);
	MoveDynamicObject(SAGSLobbyDoor[3], -2062.22, 2704.74, 1499.96, 3);
	return 1;
}

function SAMCLobbyDoorClose()
{
	MoveDynamicObject(SAMCLobbyDoor[0], -1786.8, -1997.48, 1499.77, 3);
	MoveDynamicObject(SAMCLobbyDoor[1], -1771.77, -1995.14, 1499.77, 3);
	MoveDynamicObject(SAMCLobbyDoor[2], -1757.91, -1997.48, 1499.76, 3);
	return 1;
}
