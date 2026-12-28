CMD:myov(playerid, params[])
{

    if(!IsPlayerInAnyVehicle(playerid))
        return Error(playerid, "You need to be driver to use this command.");

    if(pData[playerid][pJob] == 2 || pData[playerid][pJob2] == 2)
    {
        if(pData[playerid][pSkillsMech] < 500)
            return Error(playerid, "Skills mechanic anda harus Level 2");

        new 
            vid = GetPlayerVehicleID(playerid),
            string[1024],
            count;

        foreach(new vehid : PVehicles)
        {
            if(IsPlayerInRangeOfPoint(playerid, 5.0, 265.0004,29.4925,2.4419))
	        {
                if(vid == pvData[vehid][cVeh]) 
                { 
                if(pvData[vehid][cOwner] == pData[playerid][pID])
                {
                    if(GetEngineStatus(GetPlayerVehicleID(playerid)))
                        return Error(playerid, "Turn off vehicle engine first.");

                    format(string,sizeof(string),"Slot\tMod Type\tModel\n");
                    if(pData[playerid][pVip] > 1)
                    {
                        for (new i = 0; i < MAX_VEHICLE_OBJECT; i++)
                        {
                            if(VehicleObjects[vehid][i][vehObjectExists])
                            {
                                if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_BODY)
                                {
                                    format(string,sizeof(string),"%s%d\t"GREEN_E"Mod\t"WHITE_E"%s\n", string, i, GetVehObjectNameByModel(VehicleObjects[vehid][i][vehObjectModel]));
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_TEXT)
                                {
                                    format(string,sizeof(string),"%s%d\t"GREEN_E"Sticker\t"WHITE_E"%s\n", string, i, VehicleObjects[vehid][i][vehObjectText]);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_LIGHT)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Light\t"WHITE_E"Spot Light\n", string, i);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_PLATE)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Plate\t"WHITE_E"(number plate)\n", string, i);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_NEON)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Light\t"WHITE_E"Neon Tube\n", string, i);
                                }
                            }
                            else
                            {
                                format(string, sizeof(string), "%s-\tMod\n", string);
                            }
                            if (count < MAX_VEHICLE_OBJECT)
                            {
                                ListedVehObject[playerid][count] = i;
                                count = count + 1;
                            }
                        }
                    }
                    else
                    {
                        for (new i = 0; i < 3; i ++)
                        {
                            if(VehicleObjects[vehid][i][vehObjectExists])
                            {
                                if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_BODY)
                                {
                                    format(string,sizeof(string),"%s%d\t"GREEN_E"Mod\t"WHITE_E"%s\n", string, i, GetVehObjectNameByModel(VehicleObjects[vehid][i][vehObjectModel]));
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_TEXT)
                                {
                                    format(string,sizeof(string),"%s%d\t"GREEN_E"Sticker\t"WHITE_E"%s\n", string, i, VehicleObjects[vehid][i][vehObjectText]);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_LIGHT)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Light\t"WHITE_E"Spot Light\n", string, i);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_PLATE)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Plate\t"WHITE_E"(number plate)\n", string, i);
                                }
                                else if(VehicleObjects[vehid][i][vehObjectType] == OBJECT_TYPE_NEON)
                                {
                                    format(string,sizeof(string),"%s%d\t"YELLOW_E"Light\t"WHITE_E"Neon Tube\n", string, i);
                                }
                            }
                            else
                            {
                                format(string, sizeof(string), "%s-\tMod\n", string);
                            }
                            if (count < MAX_VEHICLE_OBJECT)
                            {
                                ListedVehObject[playerid][count] = i;
                                count = count + 1;
                            }
                        }
                    }

                    if(!count) 
                    {
                        Error(playerid, "You don't have vehicle toys installed!");
                    }
                    else 
                    {
                        Player_EditVehicleObject[playerid] = vehid;
                        Dialog_Show(playerid, EditingVehObject, DIALOG_STYLE_TABLIST_HEADERS, "Modshop List", string, "Select","Exit");
                    }
                    }
                    else return Error(playerid, "This isn't owned by you");
                }
            }
            else
			{
			    Error(playerid, "You're not in a modshop.");
			    return 1;
			}
        }
    } 
    else
        Error(playerid, "Kamu bukan mechanic");
    return 1;
}
