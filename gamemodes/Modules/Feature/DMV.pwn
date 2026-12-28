#include <YSI\y_hooks>

//========[ DMV ]===========
#define dmvpoint1   1262.4489, -1800.8004, 13.4130
#define dmvpoint2   1262.4303, -1803.6614, 13.4103
#define dmvpoint3   1263.4196, -1806.7014, 13.4056
#define dmvpoint4   1268.3950, -1806.6731, 13.3971
#define dmvpoint5   1271.5977, -1806.6750, 13.3917
#define dmvpoint6   1273.7460, -1806.6461, 13.3880
#define dmvpoint7   1273.4259, -1808.6425, 13.3866
#define dmvpoint8   1270.1686, -1808.6700, 13.3922
#define dmvpoint9   1268.2581, -1808.6848, 13.3954
#define dmvpoint10  1264.0579, -1808.7153, 13.4026
#define dmvpoint11  1263.2173, -1810.7521, 13.4020
#define dmvpoint12  1268.4009, -1810.7542, 13.3932
#define dmvpoint13  1273.9728, -1810.8201, 13.3826
#define dmvpoint14  1276.5745, -1806.9031, 13.3835
#define dmvpoint15  1276.6259, -1803.1237, 13.3865
#define dmvpoint16  1276.6563, -1799.0089, 13.3905

#define dmv_mobilpoint1   2016.6686, -1929.8794, 13.1538
#define dmv_mobilpoint2   1838.9573, -1930.4949, 13.2007
#define dmv_mobilpoint3   1766.1115, -1822.3604, 13.2002
#define dmv_mobilpoint4   1641.6093, -1729.6578, 13.2009
#define dmv_mobilpoint5   1431.6963, -1648.9756, 13.1967
#define dmv_mobilpoint6   1600.3162, -1595.3844, 13.2809
#define dmv_mobilpoint7   1845.4076, -1556.2655, 13.1508
#define dmv_mobilpoint8   2005.6715, -1526.2715, 3.2457
#define dmv_mobilpoint9   2079.2603, -1658.3865, 13.2081
#define dmv_mobilpoint10  2079.2976, -1808.6200, 13.2023
#define dmv_mobilpoint11  2069.4094, -1919.2617, 13.3618

new DmvVeh[8];

enum
{
	DIALOG_DRIVELICLIST,
	DIALOG_SHOWDRIVELIC,
	DIALOG_SHOWDRIVELIC_INPUT1,
	DIALOG_SHOWDRIVELIC_INPUT2
};

AddDmvVehicle()
{
	DmvVeh[0] = AddStaticVehicleEx(462, 1264.9735, -1795.2067,13.4142, 180.0974, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[1] = AddStaticVehicleEx(462, 1267.8143, -1795.6429, 13.4089, 178.3604, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[2] = AddStaticVehicleEx(462, 1270.6952, -1795.9464, 13.4037, 179.8493, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[3] = AddStaticVehicleEx(462, 1272.9828, -1796.2821, 13.3995, 176.8710, 1, 1, VEHICLE_RESPAWN);

	DmvVeh[4] = AddStaticVehicleEx(602, 2052.7083, -1904.0043, 13.3536, 179.3548, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[5] = AddStaticVehicleEx(602, 2056.0083, -1903.9602, 13.3530, 178.6753, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[6] = AddStaticVehicleEx(602, 2059.1909, -1904.1512, 13.3532, 179.2641, 1, 1, VEHICLE_RESPAWN);
	DmvVeh[7] = AddStaticVehicleEx(602, 2062.4348, -1903.9548, 13.3536, 179.3495, 1, 1, VEHICLE_RESPAWN);
}

IsADmvVeh(carid)
{
	for(new v = 0; v < sizeof(DmvVeh); v++) {
	    if(carid == DmvVeh[v]) return 1;
	}
	return 0;
}

CMD:newdrivelicmotor(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, -2578.5625, -1383.2179, 1500.7570)) return Error(playerid, "Anda tidak berada di dekat Point Pembuatan Drive License!");
	if(GetPlayerMoney(playerid) < 200) return Error(playerid, "Anda butuh $2.00 untuk membuat Driving License.");

	Info(playerid, "Silahkan keluar ruangan ini dan masuki salah satu faggio untuk mengikuti tes mengemudi");
	pData[playerid][pInDriveLic] = DMV_MOTOR;
	pData[playerid][pDriveLicApp] = 0;
	pData[playerid][pCheckPoint] = CHECKPOINT_DRIVELIC;
	return 1;
}

CMD:renewdrivelicmotor(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, -2578.5625, -1383.2179, 1500.7570)) return Error(playerid, "Anda tidak berada di dekat Point Pembuatan Drive License!");
	if(pData[playerid][pDriveLic] != DMV_MOTOR) return Error(playerid, "SIM motor tidak ada atau sudah habis, gunakan /newdrivelicmotor.");
	if(pData[playerid][pDriveLicTime] > gettime() + (7 * 86400)) return Error(playerid, "SIM motor hanya bisa diperpanjang jika sisa masa berlaku kurang dari 7 hari.");
	if(pData[playerid][pMoney] < 700) return Error(playerid, "Anda butuh $7.00 untuk memperpanjang SIM motor.");

	GivePlayerMoneyEx(playerid, -700);
	Server_AddMoney(700);
	pData[playerid][pDriveLicTime] += (30 * 86400);
	Info(playerid, "SIM motor berhasil diperpanjang 30 hari.");
	return 1;
}

CMD:newdrivelic(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.0, 1490.2843,1305.6542,1093.296)) return Error(playerid, "Anda tidak berada di dekat Point Pembuatan Drive License!");
	if(GetPlayerMoney(playerid) < 200) return Error(playerid, "Anda butuh $2.00 untuk membuat Driving License.");

	if(pData[playerid][pDriveLicMobil] == DMV_MOBIL) return Error(playerid, "Anda sudah memiliki Driving License!");
	Info(playerid, "Silahkan keluar ruangan ini dan masuki salah satu Mobil untuk mengikuti tes mengemudi");
	pData[playerid][pInDriveLic] = DMV_MOBIL;
	pData[playerid][pCheckPoint] = CHECKPOINT_DRIVELIC;
	return 1;
}

CMD:showdrivelic(playerid, params[])
{
	if(pData[playerid][pDriveLic] == 0 || pData[playerid][pDriveLicMobil] == 0)
		return Error(playerid, "Anda tidak mempunyai Drive License!");

	ShowPlayerDialog(playerid, DIALOG_SHOWDRIVELIC, DIALOG_STYLE_LIST, "Exotisct - Show Drive License", "Show License Car\nShow License Motorcyle", "Confirm", "Close");
	return 1;
}

CMD:drivelic(playerid, params[])
{
	new infotext[156];
	format(infotext, sizeof(infotext), "License\tTime\n\
	Motorcyle\t{FFFF00}%s\nCar\t{FFFF00}%s", ReturnTimelapse(gettime(), pData[playerid][pDriveLicTime]), ReturnTimelapse(gettime(), pData[playerid][pDriveLicCarTime]));

	ShowPlayerDialog(playerid, DIALOG_DRIVELICLIST, DIALOG_STYLE_TABLIST_HEADERS, "Exotisct - Drive License", infotext, "Confirm", "Close");
	return 1;
}

hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid == DIALOG_SHOWDRIVELIC_INPUT1)
	{
		if(response)
		{
			new sext[40], otherid = strval(inputtext);
			if(pData[playerid][pGender] == 1) { sext = "Male"; } else { sext = "Female"; }
			SendNearbyMessage(otherid, 20.0, COLOR_GREEN, "[Drive-Lic-Motorcyle] "GREY3_E"Name: %s | Gender: %s | Brithday: %s | Expire: %s.", pData[playerid][pName], sext, pData[playerid][pAge], ReturnTimelapse(gettime(), pData[playerid][pDriveLicCarTime]));
			Info(playerid, "Anda berhasil memperlihatkan Drive License Car anda ke %s", pData[otherid][pName]);
		}
	}
	if(dialogid == DIALOG_SHOWDRIVELIC_INPUT2)
	{
		if(response)
		{
			new sext[40], otherid = strval(inputtext);
			if(pData[playerid][pGender] == 1) { sext = "Male"; } else { sext = "Female"; }
			SendNearbyMessage(otherid, 20.0, COLOR_GREEN, "[Drive-Lic-Motorcyle] "GREY3_E"Name: %s | Gender: %s | Brithday: %s | Expire: %s.", pData[playerid][pName], sext, pData[playerid][pAge], ReturnTimelapse(gettime(), pData[playerid][pDriveLicTime]));
			Info(playerid, "Anda berhasil memperlihatkan Drive License Motorcyle anda ke %s", pData[otherid][pName]);
		}
	}
	if(dialogid == DIALOG_SHOWDRIVELIC)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0:
				{
					if(pData[playerid][pDriveLicMobil] != DMV_MOBIL) return Error(playerid, "Anda tidak memiliki Driving License Car!");
					ShowPlayerDialog(playerid, DIALOG_SHOWDRIVELIC_INPUT1, DIALOG_STYLE_INPUT, "Exotisct - Show Drive License", "Masukkan ID player yang ingin anda Kasih Lihat\nType: {FFFF00}License Car.", "Confirm", "Close");
				}
				case 1:
				{
					if(pData[playerid][pDriveLic] != DMV_MOTOR) return Error(playerid, "Anda tidak memiliki Driving License Motorcyle!");
					ShowPlayerDialog(playerid, DIALOG_SHOWDRIVELIC_INPUT2, DIALOG_STYLE_INPUT, "Exotisct - Show Drive License", "Masukkan ID player yang ingin anda Kasih Lihat\nType: {FFFF00}License Motorcyle", "Confirm", "Close");
				}
			}
		}
	}
	if(dialogid == DIALOG_DRIVELICLIST)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0:
				{
					if(pData[playerid][pDriveLic] != DMV_MOTOR) return Error(playerid, "Anda tidak memiliki Driving License Motorcyle!");
					new sext[40];
					if(pData[playerid][pGender] == 1) { sext = "Male"; } else { sext = "Female"; }
					SendNearbyMessage(playerid, 20.0, COLOR_GREEN, "[Drive-Lic-Motorcyle] "GREY3_E"Name: %s | Gender: %s | Brithday: %s | Expire: %s.", pData[playerid][pName], sext, pData[playerid][pAge], ReturnTimelapse(gettime(), pData[playerid][pDriveLicTime]));
				}
				case 1:
				{
					if(pData[playerid][pDriveLicMobil] != DMV_MOBIL) return Error(playerid, "Anda tidak memiliki Driving License Car!");
					new sext[40];
					if(pData[playerid][pGender] == 1) { sext = "Male"; } else { sext = "Female"; }
					SendNearbyMessage(playerid, 20.0, COLOR_GREEN, "[Drive-Lic-Car] "GREY3_E"Name: %s | Gender: %s | Brithday: %s | Expire: %s.", pData[playerid][pName], sext, pData[playerid][pAge], ReturnTimelapse(gettime(), pData[playerid][pDriveLicCarTime]));
				}
			}
		}
	}
	return 1;
}
