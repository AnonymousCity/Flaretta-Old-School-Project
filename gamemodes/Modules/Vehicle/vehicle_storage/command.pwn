CMD:vstorage(playerid, params[])
{
	if(IsPlayerInAnyVehicle(playerid)) 
		return Error(playerid, "You must exit from the vehicle.");

	new x = GetNearestVehicleToPlayer(playerid, 3.5, false);

	static
   	carid = -1;

   	if((carid = Vehicle_Nearest(playerid)) != -1)
   	{
		if(IsAVehicleStorage(x))
		{
			if(Vehicle_IsOwner(playerid, carid) || pData[playerid][pFaction] == 1)
			{
				foreach(new i: PVehicles)
				if(x == pvData[i][cVeh])
				{
					new vehid = pvData[i][cVeh];

					if(pvData[vehid][LoadedStorage] == false)
					{
						new cQuery[600];

						mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `vstorage` WHERE `owner`='%d'", pvData[i][cID]);
						mysql_tquery(g_SQL, cQuery, "CheckVehicleStorageStatus", "iii", playerid, vehid, i);
					}
					else
					{
						new cQuery[600];

						mysql_format(g_SQL, cQuery, sizeof(cQuery), "SELECT * FROM `vstorage` WHERE `owner`='%d'", pvData[i][cID]);
						mysql_tquery(g_SQL, cQuery, "CheckVehicleStorageStatus", "iii", playerid, vehid, i);
					}
				}
			}
			else Error(playerid, "Kendaraan ini bukan milik anda!");
		}	
		else Error(playerid, "Kendaraan tidak mempunyai penyimpanan/ bagasi!");
   	}
   	else Error(playerid, "Kamu tidak berada didekat Kendaraan apapun.");
	return 1;
}