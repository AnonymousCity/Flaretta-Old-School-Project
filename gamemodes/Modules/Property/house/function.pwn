Player_OwnsHouse(playerid, houseid)
{
	return (hData[houseid][hOwnerID] == pData[playerid][pID]) || (hData[houseid][hOwnerID2] == pData[playerid][pID]) || (!strcmp(hData[houseid][hOwner], pData[playerid][pName], true));
}

Player_HouseCount(playerid)
{
	#if LIMIT_PER_PLAYER != 0
    new count;
	foreach(new i : Houses)
	{
		if(Player_OwnsHouse(playerid, i)) count++;
	}

	return count;
	#else
	return 0;
	#endif
}

HouseReset(houseid)
{
	format(hData[houseid][hOwner], MAX_PLAYER_NAME, "-");
	hData[houseid][hOwnerID] = 0;
	hData[houseid][hOwnerID2] = 0;
	hData[houseid][hLocked] = 1;
    hData[houseid][hMoney] = 0;
    hData[houseid][hRedMoney] = 0;
	hData[houseid][hSnack] = 0;
	hData[houseid][hSprunk] = 0;
	hData[houseid][hMedicine] = 0;
	hData[houseid][hMedkit] = 0;
	hData[houseid][hBandage] = 0;
	hData[houseid][hSeed] = 0;
	hData[houseid][hMaterial] = 0;
	hData[houseid][hMarijuana] = 0;
	hData[houseid][hComponent] = 0;
	hData[houseid][hWeapon] = 0;
	hData[houseid][hAmmo] = 0;
	hData[houseid][hVisit] = 0;
	House_Type(houseid);
	
	for (new i = 0; i < 10; i ++)
    {
        hData[houseid][hWeapon][i] = 0;

		hData[houseid][hAmmo][i] = 0;
    }
}
	
/*GetHouseOwnerID(houseid)
{
	foreach(new i : Player)
	{
		if(!strcmp(hData[houseid][hOwner], pData[i][pName], true)) return i;
	}
	return INVALID_PLAYER_ID;
}*/

House_WeaponStorage(playerid, houseid)
{
    if(houseid == -1)
        return 0;

    static
        string[320];

    string[0] = 0;

    for (new i = 0; i < 5; i ++)
    {
        if(!hData[houseid][hWeapon][i])
            format(string, sizeof(string), "%sEmpty Slot\n", string);

        else
            format(string, sizeof(string), "%s%s (Ammo: %d)\n", string, ReturnWeaponName(hData[houseid][hWeapon][i]), hData[houseid][hAmmo][i]);
    }
    ShowPlayerDialog(playerid, HOUSE_WEAPONS, DIALOG_STYLE_LIST, "Weapon Storage", string, "Select", "Cancel");
    return 1;
}

House_OpenStorage(playerid, houseid)
{
    if(houseid == -1)
        return 0;

    new
        items[1],
        string[10 * 32];

    for (new i = 0; i < 5; i ++) if(hData[houseid][hWeapon][i]) 
	{
        items[0]++;
    }
    if(!Player_OwnsHouse(playerid, houseid))
        format(string, sizeof(string), "Weapon Storage (%d/5)", items[0]);

    else
        format(string, sizeof(string), "Weapon Storage (%d/5)\nMoney Safe\nFood & Drink\nDrugs\nOther\nShare Keys", items[0]);

    ShowPlayerDialog(playerid, HOUSE_STORAGE, DIALOG_STYLE_LIST, "House Storage", string, "Select", "Cancel");
    return 1;
}

GetOwnedHouses(playerid)
{
	new tmpcount;
	foreach(new hid : Houses)
	{
	    if(!strcmp(hData[hid][hOwner], pData[playerid][pName], true) || (hData[hid][hOwnerID] == pData[playerid][pID]) || (hData[hid][hOwnerID2] == pData[playerid][pID]))
	    {
     		tmpcount++;
		}
	}
	return tmpcount;
}
ReturnPlayerHousesID(playerid, hslot)
{
	new tmpcount;
	if(hslot < 1 && hslot > LIMIT_PER_PLAYER) return -1;
	foreach(new hid : Houses)
	{
	    if(!strcmp(pData[playerid][pName], hData[hid][hOwner], true) || (hData[hid][hOwnerID] == pData[playerid][pID]) || (hData[hid][hOwnerID2] == pData[playerid][pID]))
	    {
     		tmpcount++;
       		if(tmpcount == hslot)
       		{
        		return hid;
  			}
	    }
	}
	return -1;
}

House_Save(houseid)
{
	new cQuery[1536];
	format(cQuery, sizeof(cQuery), "UPDATE houses SET owner='%s', ownerid='%d', address='%s', price='%d', type='%d', locked='%d', money='%d', ownerid2='%d'",
	hData[houseid][hOwner],
	hData[houseid][hOwnerID],
	hData[houseid][hAddress],
	hData[houseid][hPrice],
	hData[houseid][hType],
	hData[houseid][hLocked],
	hData[houseid][hMoney],
	hData[houseid][hOwnerID2]
	);
	
	for (new i = 0; i < 10; i ++) 
	{
        format(cQuery, sizeof(cQuery), "%s, houseWeapon%d='%d', houseAmmo%d='%d'", cQuery, i + 1, hData[houseid][hWeapon][i], i + 1, hData[houseid][hAmmo][i]);
    }
	
	format(cQuery, sizeof(cQuery), "%s, houseint='%d', extposx='%f', extposy='%f', extposz='%f', extposa='%f', intposx='%f', intposy='%f', intposz='%f', intposa='%f', visit='%d', redmoney='%d', snack='%d', sprunk='%d', medicine='%d', medkit='%d', bandage='%d', seed='%d', material='%d', marijuana='%d', component='%d' WHERE ID='%d'",

        cQuery,
        hData[houseid][hInt],
        hData[houseid][hExtposX],
        hData[houseid][hExtposY],
		hData[houseid][hExtposZ],
		hData[houseid][hExtposA],
		hData[houseid][hIntposX],
		hData[houseid][hIntposY],
		hData[houseid][hIntposZ],
		hData[houseid][hIntposA],
		hData[houseid][hVisit],
		hData[houseid][hRedMoney],
		hData[houseid][hSnack],
		hData[houseid][hSprunk],
		hData[houseid][hMedicine],
		hData[houseid][hMedkit],
		hData[houseid][hBandage],
		hData[houseid][hSeed],
		hData[houseid][hMaterial],
		hData[houseid][hMarijuana],
		hData[houseid][hComponent],
        houseid
    );
	return mysql_tquery(g_SQL, cQuery);
}

House_Type(houseid)
{
	if(hData[houseid][hType] == 1)
	{
	    switch(random(3))
		{
			/*case 0:
			{
				hData[houseid][hIntposX] = 845.89;
				hData[houseid][hIntposY] = -2048.00;
				hData[houseid][hIntposZ] = 1476.91;
				hData[houseid][hIntposA] = 92.60;
				hData[houseid][hInt] = 1;
			}
			case 1:
			{
				hData[houseid][hIntposX] = 337.61;
				hData[houseid][hIntposY] = 1854.10;
				hData[houseid][hIntposZ] = 1002.08;
				hData[houseid][hIntposA] = 265.14;
				hData[houseid][hInt] = 1;
			}
			case 2:
			{
				hData[houseid][hIntposX] = 338.29;
				hData[houseid][hIntposY] = 1794.87;
				hData[houseid][hIntposZ] = 1002.17;
				hData[houseid][hIntposA] = 269.09;
				hData[houseid][hInt] = 1;
			}*/
			case 0:
			{
				hData[houseid][hIntposX] = -2169.9414;
				hData[houseid][hIntposY] = -2135.5444;
				hData[houseid][hIntposZ] = 1501.1005;
				hData[houseid][hIntposA] = 355.0665;
				hData[houseid][hInt] = 1;
			}
			case 1:
			{
				hData[houseid][hIntposX] = -1562.0221;
				hData[houseid][hIntposY] = -253.1878;
				hData[houseid][hIntposZ] = 1501.0166;
				hData[houseid][hIntposA] = 99.1287;
				hData[houseid][hInt] = 1;
			}
			case 2:
			{
				hData[houseid][hIntposX] = 2206.9346;
				hData[houseid][hIntposY] = -402.6815;
				hData[houseid][hIntposZ] = 1502.0081;
				hData[houseid][hIntposA] = 187.1214;
				hData[houseid][hInt] = 1;
			}
			/*case 3:
			{
				hData[houseid][hIntposX] = 260.82;
				hData[houseid][hIntposY] = 1237.48;
				hData[houseid][hIntposZ] = 1084.25;
				hData[houseid][hIntposA] = 9.24;
				hData[houseid][hInt] = 9;
			}
			case 4:
			{
				hData[houseid][hIntposX] = 22.90;
				hData[houseid][hIntposY] = 1403.32;
				hData[houseid][hIntposZ] = 1084.43;
				hData[houseid][hIntposA] = 0.24;
				hData[houseid][hInt] = 5;
			}
			case 5:
			{
				hData[houseid][hIntposX] = 226.17;
				hData[houseid][hIntposY] = 1239.99;
				hData[houseid][hIntposZ] = 1082.14;
				hData[houseid][hIntposA] = 84.87;
				hData[houseid][hInt] = 2;
			}*/
		}
	}
	if(hData[houseid][hType] == 2)
	{
	    switch(random(5))
		{
			/*case 0:
			{
				hData[houseid][hIntposX] = 736.03;
				hData[houseid][hIntposY] = 1672.08;
				hData[houseid][hIntposZ] = 501.08;
				hData[houseid][hIntposA] = 356.23;
				hData[houseid][hInt] = 1;
			}
			case 1:
			{
				hData[houseid][hIntposX] = 338.78;
				hData[houseid][hIntposY] = 1734.95;
				hData[houseid][hIntposZ] = 1002.08;
				hData[houseid][hIntposA] = 268.46;
				hData[houseid][hInt] = 1;
			}
			case 2:
			{
				hData[houseid][hIntposX] = 351.59;
				hData[houseid][hIntposY] = 1669.31;
				hData[houseid][hIntposZ] = 1002.17;
				hData[houseid][hIntposA] = 176.03;
				hData[houseid][hInt] = 1;
			}*/
			case 0:
			{
				hData[houseid][hIntposX] = -1412.7211;
				hData[houseid][hIntposY] = -232.9857;
				hData[houseid][hIntposZ] = 1501.0168;
				hData[houseid][hIntposA] = 4.4778;
				hData[houseid][hInt] = 1;
			}
			case 1:
			{
				hData[houseid][hIntposX] = 2180.8127;
				hData[houseid][hIntposY] = -567.4024;
				hData[houseid][hIntposZ] = 1502.0050;
				hData[houseid][hIntposA] = 179.2413;
				hData[houseid][hInt] = 1;
			}
			case 2:
			{
				hData[houseid][hIntposX] = 2195.6079;
				hData[houseid][hIntposY] = -738.6234;
				hData[houseid][hIntposZ] = 1502.0032;
				hData[houseid][hIntposA] = 90.5592;
				hData[houseid][hInt] = 1;
			}
			case 3:
			{
				hData[houseid][hIntposX] = -1498.7766;
				hData[houseid][hIntposY] = -1824.8872;
				hData[houseid][hIntposZ] = 1501.0964;
				hData[houseid][hIntposA] = 95.5258;
				hData[houseid][hInt] = 1;
			}
			case 4:
			{
				hData[houseid][hIntposX] = -675.0117;
				hData[houseid][hIntposY] = -2166.2661;
				hData[houseid][hIntposZ] = 1501.0964;
				hData[houseid][hIntposA] = 183.5265;
				hData[houseid][hInt] = 1;
			}
		}
	}
	if(hData[houseid][hType] == 3)
	{

		hData[houseid][hIntposX] = -840.1138;
		hData[houseid][hIntposY] = 1482.4603;
		hData[houseid][hIntposZ] = 5001.0845;
		hData[houseid][hIntposA] = 356.0191;
		hData[houseid][hInt] = 90;
	}
	if(hData[houseid][hType] == 4)
	{
	    switch(random(2))
		{
			case 0:
			{
				hData[houseid][hIntposX] = 266.49;
				hData[houseid][hIntposY] = 305.02;
				hData[houseid][hIntposZ] = 999.14;
				hData[houseid][hIntposA] = 272.65;
				hData[houseid][hInt] = 2;
			}
			case 1:
			{
				hData[houseid][hIntposX] = 266.49;
				hData[houseid][hIntposY] = 305.02;
				hData[houseid][hIntposZ] = 999.14;
				hData[houseid][hIntposA] = 272.65;
				hData[houseid][hInt] = 2;
			}
		}
	}	

	new query[374];
	mysql_format(g_SQL, query, sizeof(query), "UPDATE houses SET intposx='%f', intposy='%f', intposz='%f', intposa='%f', houseint='%d' WHERE ID='%d'", hData[houseid][hIntposX], hData[houseid][hIntposY], hData[houseid][hIntposZ], hData[houseid][hIntposA], hData[houseid][hInt], houseid);
	mysql_tquery(g_SQL, query);
}

House_Refresh(houseid)
{
    if(houseid != -1)
    {
        if(IsValidDynamic3DTextLabel(hData[houseid][hLabel]))
            DestroyDynamic3DTextLabel(hData[houseid][hLabel]);

        if(IsValidDynamicPickup(hData[houseid][hPickup]))
            DestroyDynamicPickup(hData[houseid][hPickup]);

		if(IsValidDynamicPickup(hData[houseid][hPickup2]))
            DestroyDynamicPickup(hData[houseid][hPickup2]);
			
		if(IsValidDynamicCP(hData[houseid][hCP]))
            DestroyDynamicCP(hData[houseid][hCP]);

        static
        string[255];
		
		new type[128];
		if(hData[houseid][hType] == 1)
		{
			type= "Small";
		}
		else if(hData[houseid][hType] == 2)
		{
			type= "Medium";
		}
		else if(hData[houseid][hType] == 3)
		{
			type= "Large";
		}
		else if(hData[houseid][hType] == 4)
		{
			type= "Very Small";
		}
		else
		{
			type= "Unknown";
		}

        if(strcmp(hData[houseid][hOwner], "-") || hData[houseid][hOwnerID] != 0)
		{
			format(string, sizeof(string), "[ID: %d]\n{FFFFFF}House Location {FFFF00}%s\n{FFFFFF}House Type {FFFF00}%s\n"WHITE_E"Owned by %s\nPress '{FF0000}ENTER{FFFFFF}' to enter", houseid, GetLocation(hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]), type, hData[houseid][hOwner]);
			hData[houseid][hPickup] = CreateDynamicPickup(19522, 23, hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]+0.2, 0, 0, _, 50.0);
			hData[houseid][hPickup2] = CreateDynamicPickup(19130, 23, hData[houseid][hIntposX], hData[houseid][hIntposY], hData[houseid][hIntposZ]+0.2, houseid, hData[houseid][hInt], _, 50.0);
		}
        else
        {
            format(string, sizeof(string), "[ID: %d]\n{00FF00}This house for sell\n{FFFFFF}House Location: {FFFF00}%s\n{FFFFFF}House Type: {FFFF00}%s\n{FFFFFF}House Price: {FFFF00}%s\n"WHITE_E"Type /buy to purchase", houseid, GetLocation(hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]), type, FormatMoney(hData[houseid][hPrice]));
            hData[houseid][hPickup] = CreateDynamicPickup(19524, 23, hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]+0.2, 0, 0, _, 50.0);
			hData[houseid][hPickup2] = CreateDynamicPickup(19130, 23, hData[houseid][hIntposX], hData[houseid][hIntposY], hData[houseid][hIntposZ]+0.2, houseid, hData[houseid][hInt], _, 50.0);
		}
		hData[houseid][hCP] = CreateDynamicCP(hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ], 2.0, -1, -1, -1, 5.0);
        hData[houseid][hLabel] = CreateDynamic3DTextLabel(string, COLOR_GREEN, hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]+0.5, 5.5, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0);
    }
    return 1;
}

function LoadHouses()
{
    static
        str[128],
		hid;
		
	new rows = cache_num_rows(), owner[128], address[128];
 	if(rows)
  	{
		for(new i; i < rows; i++)
		{
			cache_get_value_name_int(i, "ID", hid);
			cache_get_value_name(i, "owner", owner);
			format(hData[hid][hOwner], 128, owner);
			cache_get_value_name_int(i, "ownerid", hData[hid][hOwnerID]);
			cache_get_value_name_int(i, "ownerid2", hData[hid][hOwnerID2]);
			cache_get_value_name(i, "address", address);
			format(hData[hid][hAddress], 128, address);
			cache_get_value_name_int(i, "price", hData[hid][hPrice]);
			cache_get_value_name_int(i, "type", hData[hid][hType]);
			cache_get_value_name_float(i, "extposx", hData[hid][hExtposX]);
			cache_get_value_name_float(i, "extposy", hData[hid][hExtposY]);
			cache_get_value_name_float(i, "extposz", hData[hid][hExtposZ]);
			cache_get_value_name_float(i, "extposa", hData[hid][hExtposA]);
			cache_get_value_name_float(i, "intposx", hData[hid][hIntposX]);
			cache_get_value_name_float(i, "intposy", hData[hid][hIntposY]);
			cache_get_value_name_float(i, "intposz", hData[hid][hIntposZ]);
			cache_get_value_name_float(i, "intposa", hData[hid][hIntposA]);
			cache_get_value_name_int(i, "houseint", hData[hid][hInt]);
			cache_get_value_name_int(i, "money", hData[hid][hMoney]);
			cache_get_value_name_int(i, "locked", hData[hid][hLocked]);
			cache_get_value_name_int(i, "visit", hData[hid][hVisit]);
			cache_get_value_name_int(i, "redmoney", hData[hid][hRedMoney]);
			cache_get_value_name_int(i, "snack", hData[hid][hSnack]);
			cache_get_value_name_int(i, "sprunk", hData[hid][hSprunk]);
			cache_get_value_name_int(i, "medicine", hData[hid][hMedicine]);
			cache_get_value_name_int(i, "medkit", hData[hid][hMedkit]);
			cache_get_value_name_int(i, "bandage", hData[hid][hBandage]);
			cache_get_value_name_int(i, "seed", hData[hid][hSeed]);
			cache_get_value_name_int(i, "material", hData[hid][hMaterial]);
			cache_get_value_name_int(i, "marijuana", hData[hid][hMarijuana]);
			cache_get_value_name_int(i, "component", hData[hid][hComponent]);

			for (new j = 0; j < 10; j ++)
			{
				format(str, 24, "houseWeapon%d", j + 1);
				cache_get_value_name_int(i, str, hData[hid][hWeapon][j]);

				format(str, 24, "houseAmmo%d", j + 1);
				cache_get_value_name_int(i, str, hData[hid][hAmmo][j]);
			}
			House_Refresh(hid);
			hData[hid][housePacket] = 0;
			Iter_Add(Houses, hid);
		}
		printf("[Houses]: %d Loaded.", rows);
	}
}

GetHouseStorage(houseid, item)
{
	static const StorageLimit[][] = {
	   //Snack  Sprunk  Medicine  Medkit  Bandage  Seed  Material  Component  Marijuana
	    {30,    30,     25,  	  5,  	  10,  	   250,  250,  	   250, 	 100},// Small
		{50,    50,     35,  	  15,  	  25,  	   300,  300,  	   300, 	 200},// Medium
		{75,    75,     50,  	  30,  	  50,  	   450,  450,  	   450, 	 300},// Large
		{20,    20,     15,  	  3,  	  5,  	   150,  150,  	   150, 	 50}// Very Small
	};

	return StorageLimit[hData[houseid][hType] - 1][item];
}