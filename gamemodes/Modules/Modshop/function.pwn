/*
===========================================================
    Vehicle Accesories Script, Author : Revelt
===========================================================*/

// Function ini untuk save object kendaraan ke database dan menyimpan SQL id ke dalam vehObjectID!
forward Vehicle_ObjectDB(vehid, slot);
public Vehicle_ObjectDB(vehid, slot)
{
	if(VehicleObjects[vehid][slot][vehObjectExists] == false)
		return 0;

	VehicleObjects[vehid][slot][vehObjectID] = cache_insert_id();
	Vehicle_ObjectSave(vehid, slot);
	return 1;
}
LoadVehicleObject(vehid)
{
    new tstr[512];
    mysql_format(g_SQL, tstr, sizeof(tstr), "SELECT * FROM vehicle_object WHERE vehicle='%d'", pvData[vehid][cID]);
    mysql_tquery(g_SQL, tstr, "Vehicle_ObjectLoaded", "i", vehid);
}

function Vehicle_ObjectLoaded(vehid)
{
    if (cache_num_rows())
    {
        for (new slot = 0; slot < cache_num_rows(); slot++)
        {
            VehicleObjects[vehid][slot][vehObjectExists] = true;

            cache_get_value_name(slot, "text", VehicleObjects[vehid][slot][vehObjectText], 32);
            cache_get_value_name(slot, "font", VehicleObjects[vehid][slot][vehObjectFont], 32);			

            cache_get_value_name_int(slot, "id", VehicleObjects[vehid][slot][vehObjectID]);
            cache_get_value_name_int(slot, "vehicle", VehicleObjects[vehid][slot][vehObjectVehicleIndex]);
            cache_get_value_name_int(slot, "type", VehicleObjects[vehid][slot][vehObjectType]);
            cache_get_value_name_int(slot, "model", VehicleObjects[vehid][slot][vehObjectModel]);
            cache_get_value_name_int(slot, "color", VehicleObjects[vehid][slot][vehObjectColor]);

            cache_get_value_name_int(slot, "fontcolor", VehicleObjects[vehid][slot][vehObjectFontColor]);
            cache_get_value_name_int(slot, "fontsize", VehicleObjects[vehid][slot][vehObjectFontSize]);

            cache_get_value_name_float(slot, "x", VehicleObjects[vehid][slot][vehObjectPosX]);
            cache_get_value_name_float(slot, "y", VehicleObjects[vehid][slot][vehObjectPosY]);
            cache_get_value_name_float(slot, "z", VehicleObjects[vehid][slot][vehObjectPosZ]);

            cache_get_value_name_float(slot, "rx", VehicleObjects[vehid][slot][vehObjectPosRX]);
            cache_get_value_name_float(slot, "ry", VehicleObjects[vehid][slot][vehObjectPosRY]);
            cache_get_value_name_float(slot, "rz", VehicleObjects[vehid][slot][vehObjectPosRZ]);

            Vehicle_AttachObject(vehid, slot);

            printf("[vehicle_object] Success loaded from %s(%d)", GetVehicleName(pvData[vehid][cVeh]), pvData[vehid][cVeh]);
        }
    }
    return 1;
}


// Function untuk ngesave object ke dalam database dari variabel penampung!
Vehicle_ObjectSave(vehid, slot)
{
	if(VehicleObjects[vehid][slot][vehObjectExists])
    {
        new query[1024];

        format(query, sizeof(query), "UPDATE `vehicle_object` SET `model`='%d', `color`='%d',`type`='%d', `x`='%f',`y`='%f',`z`='%f', `rx`='%f',`ry`='%f',`rz`='%f'",
            VehicleObjects[vehid][slot][vehObjectModel],
            VehicleObjects[vehid][slot][vehObjectColor],
            VehicleObjects[vehid][slot][vehObjectType],
            VehicleObjects[vehid][slot][vehObjectPosX], 
            VehicleObjects[vehid][slot][vehObjectPosY], 
            VehicleObjects[vehid][slot][vehObjectPosZ], 
            VehicleObjects[vehid][slot][vehObjectPosRX],
            VehicleObjects[vehid][slot][vehObjectPosRY], 
            VehicleObjects[vehid][slot][vehObjectPosRZ]
        );

        format(query, sizeof(query), "%s, `text`='%s',`font`='%s', `fontsize`='%d',`fontcolor`='%d' WHERE `id`='%d' AND `vehicle` = '%d'",
            query, 
            VehicleObjects[vehid][slot][vehObjectText], 
            VehicleObjects[vehid][slot][vehObjectFont], 
            VehicleObjects[vehid][slot][vehObjectFontSize], 
            VehicleObjects[vehid][slot][vehObjectFontColor], 
            VehicleObjects[vehid][slot][vehObjectID],
			VehicleObjects[vehid][slot][vehObjectVehicleIndex]
        );
        mysql_tquery(g_SQL, query);
    }
	return 1;
}

// Function untuk menambahkan object untuk vehicle id tersebut
// Model = Object modelnya || Type = 1 / 2, 1 Itu Object, 2 Itu Text
Vehicle_ObjectAddObjects(playerid, vehid, model, type)
{
    if(Iter_Contains(PVehicles, vehid)) // Jika vehicle id nya tidak sama dengan yang ada di iterator PVehicles, dia akan return 0
	{
        new query_string[255];
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        { 
            if(VehicleObjects[vehid][slot][vehObjectExists] == false)
            {
                VehicleObjects[vehid][slot][vehObjectExists] = true;

                VehicleObjects[vehid][slot][vehObjectType] = type;
                VehicleObjects[vehid][slot][vehObjectVehicleIndex] = pvData[vehid][cID];
                VehicleObjects[vehid][slot][vehObjectModel] = model;		

                VehicleObjects[vehid][slot][vehObjectColor] = 0;

                VehicleObjects[vehid][slot][vehObjectPosX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;

                VehicleObjects[vehid][slot][vehObjectPosRX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;

                if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_TEXT) //
                {
                    format(VehicleObjects[vehid][slot][vehObjectText], 128, "TEXT");
                    format(VehicleObjects[vehid][slot][vehObjectFont], 24, "Arial");
                    VehicleObjects[vehid][slot][vehObjectFontColor] = 1;
                    VehicleObjects[vehid][slot][vehObjectFontSize] = 24; 
                }

                Dialog_Show(playerid, DIALOG_MODSHOPMOVE, DIALOG_STYLE_LIST, "Modshop", "Position\nPosition (Manual)", "Select", "Close");
                GivePlayerMoneyEx(playerid, -500);
                Streamer_Update(playerid);
                SendClientMessageEx(playerid, ARWIN, "MODSHOP: {ffffff}You've purchased {ffff00}%s {ffffff}for {00ff00}$5.00", GetVehObjectNameByModel(VehicleObjects[vehid][slot][vehObjectModel]));
                format(query_string, sizeof(query_string), "INSERT INTO `vehicle_object` (`vehicle`) VALUES ('%d')", pvData[vehid][cID]);
                mysql_tquery(g_SQL, query_string, "Vehicle_ObjectDB", "dd", vehid, slot);
                return 1;
            }
        }
	}
	return 0;
}

Vehicle_TextAdd(playerid, vehid, model, type)
{
    if(Iter_Contains(PVehicles, vehid)) // Jika vehicle id nya tidak sama dengan yang ada di iterator PVehicles, dia akan return 0
	{
        new query_string[255];
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        { 
            if(VehicleObjects[vehid][slot][vehObjectExists] == false)
            {
                VehicleObjects[vehid][slot][vehObjectExists] = true;

                VehicleObjects[vehid][slot][vehObjectType] = type;
                VehicleObjects[vehid][slot][vehObjectVehicleIndex] = pvData[vehid][cID];
                VehicleObjects[vehid][slot][vehObjectModel] = model;		

                VehicleObjects[vehid][slot][vehObjectColor] = 0;

                VehicleObjects[vehid][slot][vehObjectPosX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;

                VehicleObjects[vehid][slot][vehObjectPosRX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;

                if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_TEXT) //
                {
                    format(VehicleObjects[vehid][slot][vehObjectText], 128, "TEXT");
                    format(VehicleObjects[vehid][slot][vehObjectFont], 24, "Arial");
                    VehicleObjects[vehid][slot][vehObjectFontColor] = 1;
                    VehicleObjects[vehid][slot][vehObjectFontSize] = 24; 
                }

                Dialog_Show(playerid, VACCSE1, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nText Name\nText Size\nText Font\nText Color\nRemove Modification", "Select", "Back");
                GivePlayerMoneyEx(playerid, -500);
                SendClientMessageEx(playerid, ARWIN, "MODSHOP: {ffffff}You've purchased {ffff00}Sticker {ffffff}for {00ff00}$5.00");
                format(query_string, sizeof(query_string), "INSERT INTO `vehicle_object` (`vehicle`) VALUES ('%d')", pvData[vehid][cID]);
                mysql_tquery(g_SQL, query_string, "Vehicle_ObjectDB", "dd", vehid, slot);
                return 1;
            }
        }
	}
	return 0;
}

Vehicle_SpotLightAdd(playerid, vehid, model, type)
{
    if(Iter_Contains(PVehicles, vehid)) // Jika vehicle id nya tidak sama dengan yang ada di iterator PVehicles, dia akan return 0
	{
        new query_string[255];
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        { 
            if(VehicleObjects[vehid][slot][vehObjectExists] == false)
            {
                if(GetPlayerMoney(playerid) < 5000)
	  			    return Error(playerid, "Untuk membeli vehicle toys kamu harus mempunyai uang $5.00");
                VehicleObjects[vehid][slot][vehObjectExists] = true;

                VehicleObjects[vehid][slot][vehObjectType] = type;
                VehicleObjects[vehid][slot][vehObjectVehicleIndex] = pvData[vehid][cID];
                VehicleObjects[vehid][slot][vehObjectModel] = model;		

                VehicleObjects[vehid][slot][vehObjectColor] = 0;

                VehicleObjects[vehid][slot][vehObjectPosX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;

                VehicleObjects[vehid][slot][vehObjectPosRX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;

                Dialog_Show(playerid, DIALOG_SPOTLIGHT, DIALOG_STYLE_LIST, "Modshop", "Position\nPosition (Manual)\nLight Color", "Select", "Close");
                GivePlayerMoneyEx(playerid, -500);
                SendClientMessageEx(playerid, ARWIN, "MODSHOP: {ffffff}You've purchased {ffff00}SpotLight {ffffff}for {00ff00}$5.00");
                format(query_string, sizeof(query_string), "INSERT INTO `vehicle_object` (`vehicle`) VALUES ('%d')", pvData[vehid][cID]);
                mysql_tquery(g_SQL, query_string, "Vehicle_ObjectDB", "dd", vehid, slot);
                return 1;
            }
        }
	}
	return 0;
}

Vehicle_PlateAdd(playerid, vehid, model, type)
{
    if(Iter_Contains(PVehicles, vehid)) // Jika vehicle id nya tidak sama dengan yang ada di iterator PVehicles, dia akan return 0
	{
        new query_string[255];
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        { 
            if(VehicleObjects[vehid][slot][vehObjectExists] == false)
            {
                if(GetPlayerMoney(playerid) < 5000)
	  			    return Error(playerid, "Untuk membeli vehicle toys kamu harus mempunyai uang $5.00");
                VehicleObjects[vehid][slot][vehObjectExists] = true;

                VehicleObjects[vehid][slot][vehObjectType] = type;
                VehicleObjects[vehid][slot][vehObjectVehicleIndex] = pvData[vehid][cID];
                VehicleObjects[vehid][slot][vehObjectModel] = model;		

                VehicleObjects[vehid][slot][vehObjectColor] = 0;

                VehicleObjects[vehid][slot][vehObjectPosX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;

                VehicleObjects[vehid][slot][vehObjectPosRX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;

                Dialog_Show(playerid, VACCSE3, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nRemove Modification\nSave", "Select", "Back");
                GivePlayerMoneyEx(playerid, -500);
                SendClientMessageEx(playerid, ARWIN, "MODSHOP: {ffffff}You've purchased {ffff00}Plate {ffffff}for {00ff00}$5.00");
                format(query_string, sizeof(query_string), "INSERT INTO `vehicle_object` (`vehicle`) VALUES ('%d')", pvData[vehid][cID]);
                mysql_tquery(g_SQL, query_string, "Vehicle_ObjectDB", "dd", vehid, slot);
                return 1;
            }
        }
	}
	return 0;
}

Vehicle_NeonAdd(playerid, vehid, model, type)
{
    if(Iter_Contains(PVehicles, vehid)) // Jika vehicle id nya tidak sama dengan yang ada di iterator PVehicles, dia akan return 0
	{
        new query_string[255];
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        { 
            if(VehicleObjects[vehid][slot][vehObjectExists] == false)
            {
                if(GetPlayerMoney(playerid) < 5000)
	  			    return Error(playerid, "Untuk membeli vehicle toys kamu harus mempunyai uang $5.00");
                VehicleObjects[vehid][slot][vehObjectExists] = true;

                VehicleObjects[vehid][slot][vehObjectType] = type;
                VehicleObjects[vehid][slot][vehObjectVehicleIndex] = pvData[vehid][cID];
                VehicleObjects[vehid][slot][vehObjectModel] = model;		

                VehicleObjects[vehid][slot][vehObjectColor] = 0;

                VehicleObjects[vehid][slot][vehObjectPosX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;

                VehicleObjects[vehid][slot][vehObjectPosRX] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRY] = 0.0;
                VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;

                Dialog_Show(playerid, NeonTube, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nNeon Color", "Select", "Back");
                GivePlayerMoneyEx(playerid, -500);
                SendClientMessageEx(playerid, ARWIN, "MODSHOP: {ffffff}You've purchased {ffff00}Plate {ffffff}for {00ff00}$5.00");
                format(query_string, sizeof(query_string), "INSERT INTO `vehicle_object` (`vehicle`) VALUES ('%d')", pvData[vehid][cID]);
                mysql_tquery(g_SQL, query_string, "Vehicle_ObjectDB", "dd", vehid, slot);
                return 1;
            }
        }
	}
	return 0;
}

// Function untuk attach vehicle object ke kendaraan yang sudah ada di server!
Vehicle_AttachObject(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        new
            model       = VehicleObjects[vehid][slot][vehObjectModel],
            Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
            Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
            Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
            Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
            Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
            Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
            Float:vposx,
            Float:vposy,
            Float:vposz
        ;

        if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
            DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

        VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;

        GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);

        VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(model, vposx, vposy, vposz, rx, ry, rz);

        Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 25);
        Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 25);

        if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_BODY)
        {
            Vehicle_ObjectColorSync(vehid, slot);
        }
        else if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_TEXT)
        {
            Vehicle_ObjectTextSync(vehid, slot);
        }
        else if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_LIGHT)
        {
            Vehicle_SpotLightDelete(vehid, slot);
        }
        else if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_PLATE)
        {
            Vehicle_PlateAttach(vehid, slot);
        }
        else if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_NEON)
        {
            Vehicle_NeonTubeDelete(vehid, slot);
        }
        AttachDynamicObjectToVehicle(VehicleObjects[vehid][slot][vehObject], pvData[vehid][cVeh], x, y, z, rx, ry, rz);
        Vehicle_ObjectUpdate(vehid, slot);
        return 1;
    }
    return 0;
}

Vehicle_PlateAttach(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_PLATE)
        {
            new
                model       = VehicleObjects[vehid][slot][vehObjectModel],
                Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
                Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
                Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
                Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
                Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
                Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
                Float:vposx,
                Float:vposy,
                Float:vposz
            ;
            if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
            DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

            VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;

            GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);

            VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(model, vposx, vposy, vposz, rx, ry, rz);
            SetDynamicObjectMaterialText(VehicleObjects[vehid][slot][vehObject], 0, sprintf(""PURPLE_E2"%s", pvData[vehid][cPlate]), 80, "Arial", 40, 1, -65536, -1, 1);
            Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 25);
            Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 25);

            AttachDynamicObjectToVehicle(VehicleObjects[vehid][slot][vehObject], pvData[vehid][cVeh], x, y, z, rx, ry, rz);
            Vehicle_ObjectUpdate(vehid, slot);
        }
    }
    return 1;
}

Vehicle_SpotLightDelete(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_LIGHT)
        {
            switch(GetLightStatus(vehid))
            {
                case false:
                {
                    if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
                        DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);
                }
                case true:
                {
                    new
                        model       = VehicleObjects[vehid][slot][vehObjectModel],
                        Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
                        Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
                        Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
                        Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
                        Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
                        Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
                        Float:vposx,
                        Float:vposy,
                        Float:vposz
                    ;
                    if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
                    DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

                    VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;

                    GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);

                    VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(model, vposx, vposy, vposz, rx, ry, rz);

                    Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 25);
                    Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 25);

                    AttachDynamicObjectToVehicle(VehicleObjects[vehid][slot][vehObject], pvData[vehid][cVeh], x, y, z, rx, ry, rz);
                    Vehicle_ObjectUpdate(vehid, slot);
                }
            }
        }
    }
    return 1;
}

Vehicle_NeonTubeDelete(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_NEON)
        {
            switch(GetLightStatus(vehid))
            {
                case false:
                {
                    if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
                        DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);
                }
                case true:
                {
                    new
                        model       = VehicleObjects[vehid][slot][vehObjectModel],
                        Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
                        Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
                        Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
                        Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
                        Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
                        Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
                        Float:vposx,
                        Float:vposy,
                        Float:vposz
                    ;
                    if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
                    DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

                    VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;

                    GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);

                    VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(model, vposx, vposy, vposz, rx, ry, rz);

                    Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 25);
                    Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 25);

                    AttachDynamicObjectToVehicle(VehicleObjects[vehid][slot][vehObject], pvData[vehid][cVeh], x, y, z, rx, ry, rz);
                    Vehicle_ObjectUpdate(vehid, slot);
                }
            }
        }
    }
    return 1;
}

// Function Untuk sync object color yang ada di kendaraan, ketika mengubah warna object!
Vehicle_ObjectColorSync(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        SetDynamicObjectMaterial(VehicleObjects[vehid][slot][vehObject], 0, VehicleObjects[vehid][slot][vehObjectModel], "none", "none", RGBAToARGB(ColorList[VehicleObjects[vehid][slot][vehObjectColor]]));
        return 1;
    }
    return 0;
}

// Function Untuk sync object color yang ada di kendaraan, ketika mengubah warna object!
Vehicle_LightColorSync(vehid, slot, id, playerid)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        new
            Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
            Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
            Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
            Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
            Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
            Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
            Float:vposx,
            Float:vposy,
            Float:vposz
        ;
        VehicleObjects[vehid][slot][vehObjectModel] = id;
        if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
            DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);


        GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);
        VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;
        VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(VehicleObjects[vehid][slot][vehObjectModel], vposx+x, vposy+y, vposz+z, rx, ry, rz);   
        
        Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 15);
        Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[vehid][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 15);
        //Vehicle_ObjectSave(vehid, slot); // Setelah warna di ubah pastikan selalu di save!
        Dialog_Show(playerid, DIALOG_SPOTLIGHT, DIALOG_STYLE_LIST, "Modshop", "Position\nPosition (Manual)\nLight Color\nSave", "Select", "Close");
	    return 1;
    }
    return 0;
}

Vehicle_NeonColorSync(vehid, slot, id, playerid)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        VehicleObjects[vehid][slot][vehObjectModel] = id;
        Vehicle_ObjectUpdate(vehid, slot);
        Dialog_Show(playerid, NeonTube, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nNeon Color", "Select", "Back");
	    return 1;
    }
    return 0;
}

// Function untuk sync text yang ada di kendaraan ketika mengubah text!
Vehicle_ObjectTextSync(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        SetDynamicObjectMaterialText(VehicleObjects[vehid][slot][vehObject], 0, ReplaceString(VehicleObjects[vehid][slot][vehObjectText]), 130, VehicleObjects[vehid][slot][vehObjectFont], VehicleObjects[vehid][slot][vehObjectFontSize], 1, RGBAToARGB(ColorList[VehicleObjects[vehid][slot][vehObjectFontColor]]), 0, OBJECT_MATERIAL_TEXT_ALIGN_CENTER);
        return 1;
    }
    return 0;
}

Vehicle_PlateSync(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        SetDynamicObjectMaterialText(VehicleObjects[vehid][slot][vehObject], 0, sprintf(""PURPLE_E2"%s", pvData[vehid][cPlate]), 80, "Arial", 40, 1, -65536, -1, 1);
        return 1;
    }
    return 0;
}

// Function ini berguna untuk update posisi object ke dalam variabel setelah di edit menggunakan
// ..- Callback OnPlayerEditDynamicObject!
Vehicle_ObjectUpdate(id, slot, sync = 1)
{    
	if(!IsValidVehicle(pvData[id][cVeh])) return 0;
    new
        model       = VehicleObjects[id][slot][vehObjectModel],
        Float:x     = VehicleObjects[id][slot][vehObjectPosX],
        Float:y     = VehicleObjects[id][slot][vehObjectPosY],
        Float:z     = VehicleObjects[id][slot][vehObjectPosZ],
        Float:rx    = VehicleObjects[id][slot][vehObjectPosRX],
        Float:ry    = VehicleObjects[id][slot][vehObjectPosRY],
        Float:rz    = VehicleObjects[id][slot][vehObjectPosRZ];
	if (sync) {
		if (IsValidDynamicObject(VehicleObjects[id][slot][vehObject])) DestroyDynamicObject(VehicleObjects[id][slot][vehObject]);
		VehicleObjects[id][slot][vehObject] = CreateDynamicObject(model, x, y, z, rx, ry, rz);
	}
    if(VehicleObjects[id][slot][vehObjectType] == OBJECT_TYPE_BODY) Vehicle_ObjectColorSync(id, slot);
    else if(VehicleObjects[id][slot][vehObjectType] == OBJECT_TYPE_TEXT) Vehicle_ObjectTextSync(id, slot);
    else if(VehicleObjects[id][slot][vehObjectType] == OBJECT_TYPE_LIGHT) Vehicle_SpotLightDelete(id, slot);
    else if(VehicleObjects[id][slot][vehObjectType] == OBJECT_TYPE_PLATE) Vehicle_PlateSync(id, slot);
    else if(VehicleObjects[id][slot][vehObjectType] == OBJECT_TYPE_NEON) Vehicle_NeonTubeDelete(id, slot);

	Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[id][slot][vehObject], E_STREAMER_DRAW_DISTANCE, 25);
	Streamer_SetFloatData(STREAMER_TYPE_OBJECT, VehicleObjects[id][slot][vehObject], E_STREAMER_STREAM_DISTANCE, 25);

	if (sync) AttachDynamicObjectToVehicle(VehicleObjects[id][slot][vehObject], pvData[id][cVeh], x, y, z, rx, ry, rz);
	return 1;
}

// Function ini berguna untuk menghapus object pada kendaraan, berdasarkan slot!
Vehicle_ObjectDelete(vehid, slot)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        new query_string[255];
        if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject])) DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);
        VehicleObjects[vehid][slot ][vehObject] = INVALID_OBJECT_ID;
        VehicleObjects[vehid][slot][vehObjectModel] = 0;
        VehicleObjects[vehid][slot][vehObjectExists] = false;
        VehicleObjects[vehid][slot][vehObjectColor] = 0;
        VehicleObjects[vehid][slot][vehObjectPosX] = VehicleObjects[vehid][slot][vehObjectPosY] = VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;
        VehicleObjects[vehid][slot][vehObjectPosRX] = VehicleObjects[vehid][slot][vehObjectPosRY] = VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;
        format(query_string, sizeof(query_string), "DELETE FROM `vehicle_object` WHERE `id` = '%d'", VehicleObjects[vehid][slot][vehObjectID]);
        mysql_tquery(g_SQL, query_string);
        return 1;
    }
    return 0;
}

// Function ini berguna untuk menghapus object pada kendaraan secara keseluruhan!
Vehicle_ObjectDestroy(vehid)
{
    if(Iter_Contains(PVehicles, vehid))
	{
        for(new slot = 0; slot < MAX_VEHICLE_OBJECT; slot++)
        {
            //Jika objectnya valid, maka object akan di hapus!
            if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
                DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

            VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;

            VehicleObjects[vehid][slot][vehObjectModel] = 0;
            VehicleObjects[vehid][slot][vehObjectExists] = false;

            VehicleObjects[vehid][slot][vehObjectColor] = 1;

            VehicleObjects[vehid][slot][vehObjectPosX] = VehicleObjects[vehid][slot][vehObjectPosY] = VehicleObjects[vehid][slot][vehObjectPosZ] = 0.0;
            VehicleObjects[vehid][slot][vehObjectPosRX] = VehicleObjects[vehid][slot][vehObjectPosRY] = VehicleObjects[vehid][slot][vehObjectPosRZ] = 0.0;
        }
        return 1;
    }
    return 0;
}

// Function ini berguna dan akan terpanggil ketika kita "ingin" meng-edit kordinat dari object kita ke kendaraan.
Vehicle_ObjectEdit(playerid, vehid, slot, bool:text = false)
{
    new
        Float:x     = VehicleObjects[vehid][slot][vehObjectPosX],
        Float:y     = VehicleObjects[vehid][slot][vehObjectPosY],
        Float:z     = VehicleObjects[vehid][slot][vehObjectPosZ],
        Float:rx    = VehicleObjects[vehid][slot][vehObjectPosRX],
        Float:ry    = VehicleObjects[vehid][slot][vehObjectPosRY],
        Float:rz    = VehicleObjects[vehid][slot][vehObjectPosRZ],
        Float:vposx,
        Float:vposy,
        Float:vposz
    ;
    if(IsValidDynamicObject(VehicleObjects[vehid][slot][vehObject]))
        DestroyDynamicObject(VehicleObjects[vehid][slot][vehObject]);

    GetVehiclePos(pvData[vehid][cVeh], vposx, vposy, vposz);
    VehicleObjects[vehid][slot][vehObject] = INVALID_OBJECT_ID;
    VehicleObjects[vehid][slot][vehObject] = CreateDynamicObject(VehicleObjects[vehid][slot][vehObjectModel], vposx+x, vposy+y, vposz+z, rx, ry, rz);   

    Player_EditVehicleObject[playerid] = vehid;
    Player_EditVehicleObjectSlot[playerid] = slot;
    Player_EditingObject[playerid] = 1;
    if(text)  Vehicle_ObjectTextSync(vehid, slot);
    if(VehicleObjects[vehid][slot][vehObjectType] == OBJECT_TYPE_PLATE) Vehicle_PlateSync(vehid, slot);
    Streamer_Update(playerid);
    EditDynamicObject(playerid, VehicleObjects[vehid][slot][vehObject]);
    return 1;
}

// Function ini akan terpanggil ketika cancel editing object
ResetEditing(playerid)
{
    if(Player_EditingObject[playerid])
    {
        if(Player_EditVehicleObject[playerid] != -1 && Player_EditVehicleObjectSlot[playerid] != -1){
            Vehicle_AttachObject(Player_EditVehicleObject[playerid], Player_EditVehicleObjectSlot[playerid]);
            Vehicle_ObjectUpdate(Player_EditVehicleObject[playerid], Player_EditVehicleObjectSlot[playerid]);
            
            Player_EditVehicleObject[playerid] = -1;
            Player_EditVehicleObjectSlot[playerid] = -1;
        }
    }
    Player_EditingObject[playerid] = 0;
    return 1;
}

GetVehObjectNameByModel(model)
{
    new
        name[32];

    for (new i = 0; i < sizeof(VehObject); i ++) 
    if(VehObject[i][Model] == model) 
    {
        strcat(name, VehObject[i][Name]);
        break;
    }
    return name;
}