CreateJoinTruckPoint()
{
	//JOBS
	new strings[128];
	CreateDynamicPickup(1239, 23, -77.38, -1136.52, 1.07, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[TRUCKER JOBS]\n{ffffff}Jadilah Pekerja Trucker disini\n{7fffd4}/getjob /accept job");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, -77.38, -1136.52, 1.07, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // truck
}

Player_GiveBox(playerid)
{
	if(!IsPlayerConnected(playerid)) return 0;
	pData[playerid][CarryingBox] = true;
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_CARRY);
	SetPlayerAttachedObject(playerid, 9, 1271, 1, 0.002953, 0.469660, -0.009797, 269.851104, 34.443557, 0.000000, 0.804894, 1.000000, 0.822361 );
	Info(playerid, "Masukkan Ke Mobil /cargo load untuk memasukkan ke mobil");
	return 1;
}

Player_RemoveBox(playerid)
{
	if(!IsPlayerConnected(playerid) && !pData[playerid][CarryingBox]) return 0;
	ApplyAnimation(playerid, "CARRY", "putdwn05", 4.1, 0, 1, 1, 0, 0, 1);
	RemovePlayerAttachedObject(playerid, 9);
	SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
	pData[playerid][CarryingBox] = false;
	return 1;
}

Player_DropBox(playerid, death_drop = 0)
{
	if(!IsPlayerConnected(playerid) && !pData[playerid][CarryingBox]) return 0;
	new id = Iter_Free(Boxs);
	if(id != -1)
	{
		new Float: x, Float: y, Float: z, Float: a, label[128];
		GetPlayerPos(playerid, x, y, z);
		GetPlayerFacingAngle(playerid, a);
		GetPlayerName(playerid, BoxData[id][boxDroppedBy], MAX_PLAYER_NAME);

		if(!death_drop)
		{
			x += (1.0 * floatsin(-a, degrees));
			y += (1.0 * floatcos(-a, degrees));

			ApplyAnimation(playerid, "CARRY", "putdwn05", 4.1, 0, 1, 1, 0, 0, 1);
		}

		BoxData[id][boxSeconds] = BOX_LIFETIME;
		BoxData[id][boxObjID] = CreateDynamicObject(1271, x, y, z - 0.4, 0.0, 0.0, a);

		format(label, sizeof(label), "Box (%d)\n"WHITE_E"Dropped By "GREEN_E"%s\n"WHITE_E"%s\nUse /cargo pickup.", id, BoxData[id][boxDroppedBy], ConvertToMinutes(BOX_LIFETIME));
		BoxData[id][boxLabel] = CreateDynamic3DTextLabel(label, COLOR_GREEN, x, y, z - 0.2, 5.0, .testlos = 1);

		BoxData[id][boxTimer] = SetTimerEx("RemoveBox", 1000, true, "i", id);
		Iter_Add(Boxs, id);
	}

	Player_RemoveBox(playerid);
	return 1;
}

Vehicle_BoxCount(vehicleid)
{
	//if(!IsValidVehicle(vehicleid)) return -1;
	new count = 0;
	for(new i; i < 2; i++) count += BoxStorage[vehicleid][i];
	return count;
}

GetClosestBox(playerid, Float: range = 3.0)
{
	new id = -1, Float: dist = range, Float: tempdist, Float: pos[3];
	foreach(new i : Boxs)
	{
		GetDynamicObjectPos(BoxData[i][boxObjID], pos[0], pos[1], pos[2]);
		tempdist = GetPlayerDistanceFromPoint(playerid, pos[0], pos[1], pos[2]);

		if(tempdist > range) continue;
		if(tempdist <= dist)
		{
			dist = tempdist;
			id = i;
		}
	}

	return id;
}

//Mission
GetRestockBisnis()
{
	new tmpcount;
	foreach(new id : Bisnis)
	{
		if(bData[id][bRestock] == 1)
		{
			tmpcount++;
		}
	}
	return tmpcount;
}

ReturnRestockBisnisID(slot)
{
	new tmpcount;
	if(slot < 1 && slot > MAX_BISNIS) return -1;
	foreach(new id : Bisnis)
	{
		if(bData[id][bRestock] == 1)
		{
			tmpcount++;
			if(tmpcount == slot)
			{
				return id;
			}
		}
	}
	return -1;
}

//Hauling
GetRestockGStation()
{
	new tmpcount;
	foreach(new id : GStation)
	{
		if(gsData[id][gsStock] < 7000)
		{
			tmpcount++;
		}
	}
	return tmpcount;
}

ReturnRestockGStationID(slot)
{
	new tmpcount;
	if(slot < 1 && slot > MAX_GSTATION) return -1;
	foreach(new id : GStation)
	{
		if(gsData[id][gsStock] < 7000)
		{
			tmpcount++;
			if(tmpcount == slot)
			{
				return id;
			}
		}
	}
	return -1;
}
/*
//Dealership Hauling
GetRestockDealer()
{
	new tmpcount;
	foreach(new id : Dealer)
	{
	    if(DealerData[id][dealerRestock] == 1)
	    {
     		tmpcount++;
		}
	}
	return tmpcount;
}

ReturnRestockDealerID(slot)
{
	new tmpcount;
	if(slot < 1 && slot > MAX_DEALERSHIP) return -1;
	foreach(new id : Dealer)
	{
	    if(DealerData[id][dealerRestock] == 1)
	    {
     		tmpcount++;
       		if(tmpcount == slot)
       		{
        		return id;
  			}
	    }
	}
	return -1;
}*/


//Vending Restock
GetRestockVending()
{
	new tmpcount;
	foreach(new id : Vendings)
	{
		if(VendingData[id][vendingRestock] == 1)
		{
			tmpcount++;
		}
	}
	return tmpcount;
}

ReturnRestockVendingID(slot)
{
	new tmpcount;
	if(slot < 1 && slot > MAX_VENDING) return -1;
	foreach(new id : Bisnis)
	{
		if(VendingData[id][vendingRestock] == 1)
		{
			tmpcount++;
			if(tmpcount == slot)
			{
				return id;
			}
		}
	}
	return -1;
}
/*
CMD:dealermission(playerid)
{
    if(pData[playerid][pLevel] < 5)
			return Error(playerid, "You must level 5 to use this!");
	if(pData[playerid][pJob] != 3 && pData[playerid][pJob2] != 3) 
		return Error(playerid, "You are not trucker job.");

	if(IsPlayerConnected(playerid))
	{
	    if(pData[playerid][pJobTime] > 0)
		{
	    	Error(playerid, "Anda harus menunggu "GREY2_E"%d "WHITE_E"detik lagi.", pData[playerid][pJobTime]);
	    	return 1;
		}
		if(GetRestockDealer() <= 0) return Error(playerid, "Dealership Mission sedang kosong.");
		new id, count = GetRestockDealer(), dealermission[128], type[32], lstr[512];

		strcat(dealermission,"No\tDealerID\tDealerType\tDealerName\n",sizeof(dealermission));
		Loop(itt, (count + 1), 1)
		{
			id = ReturnRestockDealerID(itt);
			if(DealerData[id][dealerType] == 1)
			{
				type= "Motorcycle";
			}
			else if(DealerData[id][dealerType] == 2)
			{
				type= "Cars";
			}
			else if(DealerData[id][dealerType] == 3)
			{
				type= "Unique Cars";
			}
			else if(DealerData[id][dealerType] == 4)
			{
				type= "Job Cars";
			}
			else if(DealerData[id][dealerType] == 5)
			{
				type= "Truck";
			}
			else
			{
				type= "Unknow";
			}
			if(itt == count)
			{
				format(lstr,sizeof(lstr), "%d\t%d\t%s\t%s\n", itt, id, type, DealerData[id][dealerName]);
			}
			else format(lstr,sizeof(lstr), "%d\t%d\t%s\t%s\n", itt, id, type, DealerData[id][dealerName]);
			strcat(dealermission,lstr,sizeof(dealermission));
		}
		ShowPlayerDialog(playerid, DIALOG_DEALER_RESTOCK, DIALOG_STYLE_TABLIST_HEADERS,"Dealer Mission",dealermission,"Start","Cancel");
	}
	return 1;
}*/
/*
CMD:storeveh(playerid, params[])
{
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "You are not trucker job.");
	if(IsPlayerConnected(playerid))
	{
		new bid = pData[playerid][pDealerMission], vehicleid = GetPlayerVehicleID(playerid);
		if(bid == -1) return Error(playerid, "You dont have dealermission.");
		if(IsPlayerInRangeOfPoint(playerid, 10.0, DealerData[bid][dealerPointX], DealerData[bid][dealerPointY], DealerData[bid][dealerPointZ]))
		{
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER && !IsATruck(vehicleid)) return Error(playerid, "Anda harus mengendarai truck.");
			DealerData[bid][dealerMoney] -= 150000;
			Info(playerid, "Anda merestock dealerhsip"WHITE_E"dan diberi imbalan uang "GREEN_E"$10.00");
			AddPlayerSalary(playerid, "Trucker(Restock Dealer)", 1000);
			Server_AddMoney(1000);
			pData[playerid][pDealerMission] = -1;
			DealerData[bid][dealerStock] += 50;
			pData[playerid][pJobTime] += 3600;
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
			pData[playerid][pTrailer] = INVALID_VEHICLE_ID;
		}
		else return Error(playerid, "Anda harus berada didekat dengan point dealership.");
	}
	return 1;
}*/
CMD:mission(playerid, params[])
{
	if(pData[playerid][pDelaytruck] > 0)
		return Error(playerid, "Anda harus menunggu "GREY2_E"%d "WHITE_E"Menit lagi.", pData[playerid][pDelaytruck] / 60);

	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "You are not trucker job.");
	if(IsPlayerConnected(playerid))
	{
		new string[400];
		string =  "List Delivery\tVehicle Used\n";
		format(string, sizeof(string), "%sRestock Business\tMule, Yankee, Benson, Boxville\n", string);
		format(string, sizeof(string), "%sFuel Cargo\tRoadtrain, Linerunner, Petrol\n", string);
		ShowPlayerDialog(playerid, DIALOG_MENU_TRUCKER, DIALOG_STYLE_TABLIST_HEADERS, "Menu Trucker", string, "Select","Cancel");
	}
	return 1;
}

CMD:storeproduct(playerid, params[])
{
	if(pData[playerid][pJob] != 4 && pData[playerid][pJob2] != 4) return Error(playerid, "You are not trucker job.");
	if(IsPlayerConnected(playerid))
	{
		new bid = pData[playerid][pMission], vehicleid = GetPlayerVehicleID(playerid), carid = -1, total, Float:percent, pay, convert;
		if(bid == -1) return Error(playerid, "You dont have mission.");
		if(IsPlayerInRangeOfPoint(playerid, 4.8, bData[bid][bExtposX], bData[bid][bExtposY], bData[bid][bExtposZ]))
		{
			if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER && !IsATruck(vehicleid)) return Error(playerid, "Anda harus mengendarai truck.");
			if(VehProduct[vehicleid] < 1) return Error(playerid, "Product is empty in this vehicle.");
			total = VehProduct[vehicleid] * ProductPrice;
			percent = (total / 100) * 80;
			convert = floatround(percent, floatround_floor);
			pay = total + convert;
			bData[bid][bProd] += VehProduct[vehicleid];
			bData[bid][bMoney] -= pay;
			Info(playerid, "Anda menjual "RED_E"%d "WHITE_E"product dengan seharga "GREEN_E"%s", VehProduct[vehicleid], FormatMoney(pay));
			AddPlayerSalary(playerid, "Trucker (Product)", pay);
			if((carid = Vehicle_Nearest(playerid)) != -1)
			{
				pvData[carid][cProduct] = 0;
				Info(playerid, "Anda mendapatkan uang 80 percent dari hasil stock product anda.");
			}
			VehProduct[vehicleid] = 0;
			pData[playerid][pMission] = -1;
		}
		else return Error(playerid, "Anda harus berada didekat dengan bisnis mission anda.");
	}
	return 1;
}
CMD:storegas(playerid, params[])
{
	return Info(playerid, "Restock gas station sekarang memakai /cargo (Fuel Cargo).");
}
function RemoveBox(tid)
{
	if(!Iter_Count(Boxs, tid)) return 1;

	if(BoxData[tid][boxSeconds] > 1)
	{
		BoxData[tid][boxSeconds]--;

		new label[128];
		format(label, sizeof(label), "Box (%d)\n"WHITE_E"Dropped By "GREEN_E"%s\n"WHITE_E"%s\nUse /cargo pickup.", tid, BoxData[tid][boxDroppedBy], ConvertToMinutes(BoxData[tid][boxSeconds]));
		UpdateDynamic3DTextLabelText(BoxData[tid][boxLabel], COLOR_GREEN, label);
	}
	else if(BoxData[tid][boxSeconds] == 1)
	{
		KillTimer(BoxData[tid][boxTimer]);
		DestroyDynamicObject(BoxData[tid][boxObjID]);
		DestroyDynamic3DTextLabel(BoxData[tid][boxLabel]);

		BoxData[tid][boxTimer] = -1;
		BoxData[tid][boxObjID] = -1;
		BoxData[tid][boxLabel] = Text3D: -1;

		Iter_Remove(Boxs, tid);
	}

	return 1;
}
