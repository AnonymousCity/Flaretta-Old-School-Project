// Cocaine & Heroine. Koordinat di bawah adalah contoh, sesuaikan dengan map.
#define LAB_X       -227.00
#define LAB_Y        2710.00
#define LAB_Z        62.98
#define BUYER_X      874.52    // blackmarket yang sama dengan /sellmarijuana
#define BUYER_Y     -15.98
#define BUYER_Z      63.19

#define MAX_DRUG        MAX_ILEGAL
#define WEED_PER_COCAINE   5
#define COCAINE_PER_HEROIN 3
#define PRICE_COCAINE   500    // $5.00 per gram
#define PRICE_HEROIN    1750   // $17.50 per gram

new gUseCool[MAX_PLAYERS];

Drug_CreatePoints()
{
	Drug_Point("[Drug Lab]\n{ffffff}/processdrug", LAB_X, LAB_Y, LAB_Z);
	return 1;
}

Drug_Point(const text[], Float:x, Float:y, Float:z)
{
	CreateDynamicPickup(1239, 23, x, y, z, -1, -1, -1, 50);
	CreateDynamic3DTextLabel(text, COLOR_GREY, x, y, z, 8.0);
	return 1;
}

CMD:processdrug(playerid, params[])
{
	if(pData[playerid][pFaction] == 1) return Error(playerid, "Polisi tidak bisa melakukan ini.");
	if(!gExtraLoaded[playerid]) return Error(playerid, "Data belum dimuat.");
	if(!IsPlayerInRangeOfPoint(playerid, 4.0, LAB_X, LAB_Y, LAB_Z)) return Error(playerid, "Anda tidak berada di drug lab.");

	if(!strcmp(params, "cocaine", true) && !isnull(params))
	{
		if(pData[playerid][pMarijuana] < WEED_PER_COCAINE) return Error(playerid, "Butuh %d marijuana.", WEED_PER_COCAINE);
		if(gExtra[playerid][exCocaine] >= MAX_DRUG) return Error(playerid, "Cocaine penuh.");
		pData[playerid][pMarijuana] -= WEED_PER_COCAINE;
		gExtra[playerid][exCocaine]++;
	}
	else if(!strcmp(params, "heroine", true) && !isnull(params))
	{
		if(gExtra[playerid][exCocaine] < COCAINE_PER_HEROIN) return Error(playerid, "Butuh %d cocaine.", COCAINE_PER_HEROIN);
		if(gExtra[playerid][exHeroin] >= MAX_DRUG) return Error(playerid, "Heroine penuh.");
		gExtra[playerid][exCocaine] -= COCAINE_PER_HEROIN;
		gExtra[playerid][exHeroin]++;
	}
	else return Usage(playerid, "/processdrug [cocaine/heroine]");

	Extra_Save(playerid);
	Info(playerid, "Proses %s berhasil.", params);
	return 1;
}

CMD:usedrug(playerid, params[])
{
	if(pData[playerid][pInjured]) return Error(playerid, "Anda sedang pingsan.");
	if(gettime() < gUseCool[playerid]) return Error(playerid, "Over dose! Tunggu sebentar.");

	new E_EXTRA:drug, Float:bonus;
	if(!strcmp(params, "cocaine", true) && !isnull(params)) drug = exCocaine, bonus = 50.0;
	else if(!strcmp(params, "heroine", true) && !isnull(params)) drug = exHeroin, bonus = 100.0;
	else return Usage(playerid, "/usedrug [cocaine/heroine]");
	if(gExtra[playerid][drug] < 1) return Error(playerid, "Anda tidak punya %s.", params);

	new Float:armour;
	GetPlayerArmour(playerid, armour);
	if(armour >= 100.0) return Error(playerid, "Over dose!");
	armour = (armour + bonus > 100.0) ? 100.0 : armour + bonus;

	gExtra[playerid][drug]--;
	SetPlayerArmourEx(playerid, armour);
	pData[playerid][pArmour] = armour;
	SetPlayerDrunkLevel(playerid, 5000);
	gUseCool[playerid] = gettime() + 30;
	ApplyAnimation(playerid, "SMOKING", "M_smkstnd_loop", 2.1, 0, 0, 0, 0, 0);
	Extra_Save(playerid);
	return 1;
}

CMD:givedrug(playerid, params[])
{
	new otherid, type[12], amount;
	if(sscanf(params, "us[12]d", otherid, type, amount)) return Usage(playerid, "/givedrug [id] [cocaine/heroine] [jumlah]");
	if(otherid == playerid || !IsPlayerConnected(otherid) || !NearPlayer(playerid, otherid, 4.0)) return Error(playerid, "Player tidak dekat.");
	if(!gExtraLoaded[playerid] || !gExtraLoaded[otherid]) return Error(playerid, "Data belum dimuat.");
	if(amount < 1 || amount > MAX_DRUG) return Error(playerid, "Jumlah tidak valid.");

	if(!strcmp(type, "cocaine", true))
	{
		if(gExtra[playerid][exCocaine] < amount || gExtra[otherid][exCocaine] + amount > MAX_DRUG) return Error(playerid, "Jumlah tidak cukup atau penerima penuh.");
		gExtra[playerid][exCocaine] -= amount;
		gExtra[otherid][exCocaine] += amount;
	}
	else if(!strcmp(type, "heroine", true))
	{
		if(gExtra[playerid][exHeroin] < amount || gExtra[otherid][exHeroin] + amount > MAX_DRUG) return Error(playerid, "Jumlah tidak cukup atau penerima penuh.");
		gExtra[playerid][exHeroin] -= amount;
		gExtra[otherid][exHeroin] += amount;
	}
	else return Usage(playerid, "/givedrug [id] [cocaine/heroine] [jumlah]");

	Extra_Save(playerid);
	Extra_Save(otherid);
	Info(playerid, "Anda memberi %d %s ke %s.", amount, type, ReturnName(otherid));
	Info(otherid, "%s memberi anda %d %s.", ReturnName(playerid), amount, type);
	return 1;
}

CMD:selldrug(playerid, params[])
{
	if(!IsPlayerInRangeOfPoint(playerid, 3.5, BUYER_X, BUYER_Y, BUYER_Z)) return Error(playerid, "Anda harus di black market.");
	new pay = gExtra[playerid][exCocaine] * PRICE_COCAINE + gExtra[playerid][exHeroin] * PRICE_HEROIN;
	if(!pay) return Error(playerid, "Tidak ada yang bisa dijual.");
	gExtra[playerid][exCocaine] = 0;
	gExtra[playerid][exHeroin] = 0;
	Extra_Save(playerid);
	GivePlayerMoneyEx(playerid, pay);
	Info(playerid, "Anda menjual drug seharga %s.", FormatMoney(pay));
	return 1;
}

CMD:mydrugs(playerid, params[])
{
	Info(playerid, "Marijuana: %d | Cocaine: %d | Heroine: %d", pData[playerid][pMarijuana], gExtra[playerid][exCocaine], gExtra[playerid][exHeroin]);
	return 1;
}

CMD:takedrug(playerid, params[])
{
	if(pData[playerid][pFaction] != 1) return Error(playerid, "Kamu harus menjadi sapd officer.");
	new otherid;
	if(sscanf(params, "u", otherid)) return Usage(playerid, "/takedrug [id]");
	if(!IsPlayerConnected(otherid) || !NearPlayer(playerid, otherid, 4.0)) return Error(playerid, "Player tidak dekat.");
	gExtra[otherid][exCoca] = gExtra[otherid][exCocaine] = 0;
	gExtra[otherid][exOpium] = gExtra[otherid][exHeroin] = 0;
	Extra_Save(otherid);
	Info(playerid, "Anda menyita semua drug milik %s.", ReturnName(otherid));
	Info(otherid, "Officer %s menyita semua drug anda.", ReturnName(playerid));
	return 1;
}
