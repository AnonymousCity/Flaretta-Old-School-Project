#include <YSI\y_hooks>

#define MAX_REMOVE_BUILDING         10000
#define MAX_BUILDING                10000

#define MATERIAL_TYPE_NONE			0
#define MATERIAL_TYPE_TEXTURE		1
#define MATERIAL_TYPE_MESSAGE		2

#define OBJECT_SELECT_EDITOR		1
#define OBJECT_SELECT_DELETE		2
#define OBJECT_SELECT_PAINT			3
#define OBJECT_SELECT_CLEAN			4

#define MAX_EDITING_OBJECT			500
#define MAX_OBJECT_MATERIAL_SLOT	10
#define SEARCH_DATA_SIZE (44763)

#define Looping(%0,%1) for(new %0 = 0; %0 < %1; %0++) 
#define IsNull(%1) ((!(%1[0])) || (((%1[0]) == '\1') && (!(%1[1]))))    // IsNull macro 			by 	Y_Less

new const WinFonts[15][20] = {
  {"Arial"},
  {"Calibri"},
  {"Comic Sans MS"},
  {"Georgia"},
  {"Times New Roman"},
  {"Consolas"},
  {"Constantia"},
  {"Corbel"},
  {"Courier New"},
  {"Impact"},
  {"Lucida Console"},
  {"Palatino Linotype"},
  {"Tahoma"},
  {"Trebuchet MS"},
  {"Verdana"}
};

// Removebuilding information enum
enum REMOVEINFO
{
	rModel,
	Float:rX,
	Float:rY,
	Float:rZ,
	Float:rRange
}
// Removebuilding array

enum e_map {
  eID,
  eName[64],
  eLoadedBy[MAX_PLAYER_NAME],
  eInt,
  eVw
};
new MapData[MAX_MAP][e_map],
  Iterator:Maps<MAX_MAP>;

// Removebuilding information enum
enum removedata
{
	rModel,
  rName[52],
	Float:rX,
	Float:rY,
	Float:rZ,
	Float:rRange,
}
// Removebuilding array
new RemoveObj[MAX_REMOVE_BUILDING][removedata],
    Iterator:RemoveBuild<MAX_REMOVE_BUILDING>;
new Iterator:DynObject<MAX_BUILDING>;
new STREAMER_TAG_OBJECT:DynObj[MAX_BUILDING];
new DynObjName[MAX_BUILDING][52];
new DynObMats[MAX_BUILDING][10];
new STREAMER_TAG_3D_TEXT_LABEL:GTAObjectText[SEARCH_DATA_SIZE];
new RemoveData[MAX_REMOVE_BUILDING][REMOVEINFO];
new Iterator:DynamicObjects<MAX_EDITING_OBJECT>;
new STREAMER_TAG_OBJECT:DynamicObject[MAX_EDITING_OBJECT];
new ObjectEditor[MAX_EDITING_OBJECT];
new DynamicObjectMaterial[MAX_EDITING_OBJECT][MAX_OBJECT_MATERIAL_SLOT];
new DynamicObjectPriority[MAX_EDITING_OBJECT];
new SelectObjectType[MAX_PLAYERS];


function Maps_Load() {
    new rows = cache_num_rows();
    for (new i = 0; i < rows; i ++) {
        Iter_Add(Maps, i);
        cache_get_value_int(i, "ID", MapData[i][eID]);
        cache_get_value(i, "Name", MapData[i][eName], 64);
        cache_get_value(i, "LoadBy", MapData[i][eLoadedBy], 52);
        cache_get_value_int(i, "Int", MapData[i][eInt]);
        cache_get_value_int(i, "Vw", MapData[i][eVw]);
        Map_Load(-1, MapData[i][eName], MapData[i][eInt], MapData[i][eVw]);
    }
    return 1;
}

function OnMapCreated(id) {
    MapData[id][eID] = cache_insert_id();
    ImportMap_Save(id);
    return 1;
}

ImportMap_Save(id)
{
    new query[2024];
    format(query, sizeof(query), "UPDATE `maps` SET `Name`='%s', `LoadBy`='%s', `Int`='%d', `Vw`='%d' WHERE `ID`='%d'",
    MapData[id][eName], MapData[id][eLoadedBy], MapData[id][eInt], MapData[id][eVw], MapData[id][eID]);
    mysql_tquery(g_SQL, query);
    return 1;
}

Map_Load(playerid, name[], int, vw) {
    new string[212],dir[64],tmp[32],templastid[32],lastSlot,loaded,model,Float:pos[3],Float:rot[3],loadremove;
    format(dir,sizeof(dir),"input/objects/samp/%s.pwn",name);
    if(fexist(dir))
    {
        new File:hFile = fopen(dir,io_read);
        while(fread(hFile,string,sizeof(string)))
        {
            strtrim(string);
            new type;
            if(strfind(string, "CreateObject(", true) != -1) type = 1;
            else if(strfind(string, "CreateDynamicObject(", true) != -1) type = 1;
            else if(strfind(string, "SetObjectMaterial(", true) != -1) type = 3;
            else if(strfind(string, "SetDynamicObjectMaterial(", true) != -1) type = 3;
            else if(strfind(string, "SetObjectMaterialText(", true) != -1) type = 4;
            else if(strfind(string, "SetDynamicObjectMaterialText(", true) != -1) type = 5;
            else if(strfind(string, "RemoveBuildingForPlayer(", true) != -1) type = 6;
            else continue;

            new assignment = strfind(string, "="); 
            if(assignment != -1) {
                strmid(templastid, string, 0, assignment);
                strtrim(templastid);
            }

            strmid(string, string, strfind(string, "(") + 1, strfind(string, ");"), sizeof(string));

            if (type == 1) {
                if(!sscanf(string,"p<,>dffffff",model,pos[0],pos[1],pos[2],rot[0],rot[1],rot[2])) {
                    new slot = lastSlot = Iter_Free(DynObject);
                    if(slot == cellmin) break;
                    Iter_Add(DynObject,slot);
                    DynObj[slot] = CreateDynamicObject(model,pos[0],pos[1],pos[2],rot[0],rot[1],rot[2],vw,int);
                    format(DynObjName[slot], 52, name);
                    loaded++;
                }
            }
            else if (type == 3) {
                strreplace(string, "\"", "");
                new index,txdname[32],texture[32],color;
                if (!sscanf(string,"p<,>s[32]iis[32]s[32]i",tmp,index,model,txdname,texture,color)) {
                    if(!strcmp(tmp, templastid)) {
                        if(10 > index >= 0)
                        {
                            SetDynamicObjectMaterial(DynObj[lastSlot],index,model,txdname,texture,color);
                            DynObMats[lastSlot][index] = 1;
                        }
                    }
                }
            }
            else if (type == 4) {
                strreplace(string, "\"", "");
                new text[128],index,resolution,font[32],fontsize,bold,fontcolor,backcolor,alignment;
                if (!sscanf(string, "p<,>s[32]s[128]iis[32]iiiii",tmp,text,index,resolution,font,fontsize,bold,fontcolor,backcolor,alignment)) {
                    if (!strcmp(tmp, templastid)) {
                        if(10 > index >= 0)
                        {
                            SetDynamicObjectMaterialText(DynObj[lastSlot],index,text,resolution,font,fontsize,bold,fontcolor,backcolor,alignment);
                            DynObMats[lastSlot][index] = 2;
                        }
                    }
                }
            }
            else if (type == 5) {
                strreplace(string, "\"", "");
                new index,text[128],resolution,font[32],fontsize,bold,fontcolor,color,alignment;
                if(!sscanf(string,"p<,>s[32]is[128]is[32]iiiii",tmp,index,text,resolution,font,fontsize,bold,fontcolor,color,alignment)) {
                    if(!strcmp(tmp, templastid)) {
                        if(10 > index >= 0)
                        {
                            SetDynamicObjectMaterialText(DynObj[lastSlot],index,text,resolution,font,fontsize,bold,fontcolor,color,alignment);
                            DynObMats[lastSlot][index] = 2;
                        }
                    }
                }
            }
            else if (type == 6) {
                if(sscanf(string, "p<,>s[16]ifff", tmp, model,pos[0],pos[1],pos[2]))
                continue;
                new slotremove = INVALID_ITERATOR_SLOT;

                if ((slotremove = Iter_Free(RemoveBuild)) != INVALID_ITERATOR_SLOT) {
                    Iter_Add(RemoveBuild, slotremove);

                    format(RemoveObj[slotremove][rName], 52, name);
                    RemoveObj[slotremove][rModel] = model;
                    RemoveObj[slotremove][rX] = pos[0];
                    RemoveObj[slotremove][rY] = pos[1];
                    RemoveObj[slotremove][rZ] = pos[2];

                    foreach(new player : Player) RemoveBuildingForPlayer(player, RemoveObj[slotremove][rModel], RemoveObj[slotremove][rX], RemoveObj[slotremove][rY], RemoveObj[slotremove][rZ], 0.250);
                }
                if(slotremove == cellmin) break;
                loadremove++;
            }
        }
        fclose(hFile);
    }

    if(loadremove) SendClientMessageEx(playerid, COLOR_ARWIN, "OBJECT: "YELLOW_E"%d Remove "WHITE_E"loaded from file '"GREEN_E"%s"WHITE_E"'",loadremove,dir);
    format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"loaded from file '"GREEN_E"%s"WHITE_E"'",loaded,dir);
    SendClientMessageEx(playerid,COLOR_ARWIN,string);
    return 1;
}

MoveDynamicObjectEx(objectid,Float:x,Float:y,Float:z,Float:speed)
{
  if(IsDynamicObjectMoving(objectid)) StopDynamicObject(objectid);
  return MoveDynamicObject(objectid,x,y,z,speed);
}

// Add a remove building
AddRemoveBuilding(model, Float:x, Float:y, Float:z, Float:range)
{
    for(new i = 0; i < MAX_REMOVE_BUILDING; i++)
    {
        if(RemoveData[i][rModel] == 0)
        {
            RemoveData[i][rModel] = model;
            RemoveData[i][rX] = x;
            RemoveData[i][rY] = y;
            RemoveData[i][rZ] = z;
            RemoveData[i][rRange] = range;
            foreach(new j : Player) RemoveBuildingForPlayer(j, model, x, y, z, range);
            return 1;
        }
    }
    return 0;
}

SSCANF:objectmenu(string[])
{
    if(!strcmp(string,"create",true)) return 1;
    else if(!strcmp(string,"add",true)) return 1;
    else if(!strcmp(string,"delete",true)) return 2;
    else if(!strcmp(string,"destroy",true)) return 2;
    else if(!strcmp(string,"remove",true)) return 2;
    else if(!strcmp(string,"clear",true)) return 3;
    else if(!strcmp(string,"reset",true)) return 3;
    else if(!strcmp(string,"copy",true)) return 4;
    else if(!strcmp(string,"duplicate",true)) return 4;
    else if(!strcmp(string,"move",true)) return 5;
    else if(!strcmp(string,"rot",true)) return 6;
    else if(!strcmp(string,"rotate",true)) return 6;
    else if(!strcmp(string,"select",true)) return 7;
    else if(!strcmp(string,"control",true)) return 7;
    else if(!strcmp(string,"tele",true)) return 10;
    else if(!strcmp(string,"goto",true)) return 10;
    else if(!strcmp(string,"mgethere",true)) return 11;
    else if(!strcmp(string,"mmove",true)) return 12;
    else if(!strcmp(string,"export",true)) return 13;
    else if(!strcmp(string,"model",true)) return 14;
    else if(!strcmp(string,"attach",true)) return 15;
    else if(!strcmp(string,"gethere",true)) return 16;
    else if(!strcmp(string,"material",true)) return 18;
    else if(!strcmp(string,"import",true)) return 19;
    else if(!strcmp(string,"textprop",true)) return 20;
    else if(!strcmp(string,"resetmaterial",true)) return 21;
    else if(!strcmp(string,"clearmaterial",true)) return 21;
    else if(!strcmp(string,"deletemode",true)) return 22;
    else if(!strcmp(string,"rdelete",true)) return 23;
    else if(!strcmp(string,"rremove",true)) return 23;
    else if(!strcmp(string,"rdestroy",true)) return 23;
    else if(!strcmp(string,"paintbrush",true)) return 24;
    else if(!strcmp(string,"cleanbrush",true)) return 25;
    else if(!strcmp(string,"setpriority",true)) return 26;
    else if(!strcmp(string,"priority",true)) return 26;
    return 0;
}

SSCANF:colour(string[])
{
  new color = 0;
  new red,green,blue,alpha;
  if(!sscanf(string,"dddD(255)",red,green,blue,alpha))
  {
    color = RGBAToInt(red,green,blue,alpha);
  }
  return color;
}

CMD:map(playerid, params[])
{
    static
        type[24],
        string[128],
        str[52],
        int, vw;

    if(pData[playerid][pAdmin] < 6) return PermissionError(playerid);
    if(sscanf(params, "s[24]S()[128]", type, string)) return Usage(playerid, "/map [import/unload]");
    if(!strcmp(type, "import", true))
    {
        if(sscanf(string, "s[52]dd", str, int, vw)) return Usage(playerid, "/map [import] [name map] [int] [vw]");
        new id = Iter_Free(Maps);
        format(MapData[id][eName], 52, str);
        MapData[id][eInt] = int; 
        MapData[id][eVw] = vw;
        Map_Load(playerid, str, int, vw);
        new query[512];
        mysql_format(g_SQL, query, sizeof(query), "INSERT INTO `maps` (`Name`, `LoadBy`, `Int`, `Vw`) VALUES ('%s', '%s', '%d', '%d')", str, pData[playerid][pAdminname], int, vw);
        mysql_tquery(g_SQL, query, "OnMapCreated", "d", id);
    }
    if(!strcmp(type, "unload", true))
    {
        if(sscanf(string, "s[52]", str)) return Usage(playerid, "/map [unload] [name map]");
        foreach(new map : Maps) if(strfind(MapData[map][eName], str, true) == -1) return 1;
        new query[128];
        mysql_format(g_SQL, query, sizeof(query), "DELETE FROM maps WHERE Name = '%s'", str);
        mysql_tquery(g_SQL, query);
        SendClientMessageEx(playerid, COLOR_ARWIN, "MAP: "YELLOW_E"You have removed the '"GREEN_E"%s"WHITE_E"'", str);
        foreach(new objid : DynObject) {
          if(strfind(DynObjName[objid], str, true) != -1) 
          {
            DestroyDynamicObject(DynObj[objid]);
            DynObj[objid] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
            //Iter_Remove(DynObject, objid);
          }
        }
        foreach(new removeid : RemoveBuild) {
          if(strfind(RemoveObj[removeid][rName], str, true) != -1) {
            CreateDynamicObject(RemoveObj[removeid][rModel], RemoveObj[removeid][rX], RemoveObj[removeid][rY], RemoveObj[removeid][rZ],0.0,0.0,0.0, 0,0);
            //Iter_Remove(RemoveBuild, removeid);
          }
        }
    }
    return 1;
}

CMD:showgtaobjects(playerid, params[]) {
  foreach(new player : Player) if(pData[player][pAdmin] > 3) {
    new index, name[52];
    AO_RESULT = db_query(AO_DB, "SELECT * FROM `buildings`");
    do
    {
      index = db_get_field_int(AO_RESULT, 0);
      db_get_field(AO_RESULT, 3, name, sizeof name[]);
      
      GTAObjectText[index] = CreateDynamic3DTextLabel(
      sprintf(""AQUA_E"[OBJECTS]\n"WHITE_E"SLOT: "YELLOW_E"[%i]\n"WHITE_E"ModelID: "YELLOW_E"[%i]", index, db_get_field_int(AO_RESULT, 1)), 
      -1, 
      db_get_field_float(AO_RESULT, 4), db_get_field_float(AO_RESULT, 5), db_get_field_float(AO_RESULT, 6) + db_get_field_float(AO_RESULT, 10), 5, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, 0, 0, player, 5
    );
    }
    while(db_next_row(AO_RESULT));
  }
  return 1;
}

CMD:hidegtaobjects(playerid, params[]) 
{
  for(new i = 0; i < SEARCH_DATA_SIZE; i++) 
  {
    DestroyDynamic3DTextLabel(GTAObjectText[i]);
    GTAObjectText[i] = STREAMER_TAG_3D_TEXT_LABEL:INVALID_STREAMER_ID;
  }
  return 1;
}

CMD:rbuild(playerid, params[]) {
  new model;
  if(sscanf(params,"d",model)) return Usage(playerid, "/rbuild [slot]");
  {
    if(model < 0 || model >= SEARCH_DATA_SIZE) return Error(playerid, "Slot must be between 0 and %i", SEARCH_DATA_SIZE-1);
    AO_RESULT = db_query(AO_DB, sprintf("SELECT * FROM `buildings` WHERE `ID` = %i", model));
    
    AddRemoveBuilding(db_get_field_int(AO_RESULT, 1), db_get_field_float(AO_RESULT, 4), db_get_field_float(AO_RESULT, 5), db_get_field_float(AO_RESULT, 6), 0.25);
    if(db_get_field_int(AO_RESULT, 2) != INVALID_OBJECT_ID)
      AddRemoveBuilding(db_get_field_int(AO_RESULT, 2), db_get_field_float(AO_RESULT, 4), db_get_field_float(AO_RESULT, 5), db_get_field_float(AO_RESULT, 6), 0.25);

    UpdateDynamic3DTextLabelText(GTAObjectText[model], -1, sprintf(""AQUA_E"[OBJECTS]\n"WHITE_E"SLOT: "YELLOW_E"[%i]\n"WHITE_E"ModelID: "YELLOW_E"[%i]\n"RED_E"REMOVED", model, db_get_field_int(AO_RESULT, 1)));
  }
  return 1;
}

CMD:swapbuild(playerid, params[]) {
  new model;
  if(sscanf(params,"d",model)) return Usage(playerid, "/swapbuild [slot]");
  {
    if(model < 0 || model >= SEARCH_DATA_SIZE) return Error(playerid, "Slot must be between 0 and %i", SEARCH_DATA_SIZE-1);
    AO_RESULT = db_query(AO_DB, sprintf("SELECT * FROM `buildings` WHERE `ID` = %i", model));
    
    for(new i = 0; i < MAX_REMOVE_BUILDING; i++) {
      if(RemoveData[i][rModel] == 0 && RemoveData[i][rX] == db_get_field_float(AO_RESULT, 4)) {
        CreateDynamicObject(RemoveData[i][rModel], RemoveData[i][rX], RemoveData[i][rY], RemoveData[i][rZ],0.0,0.0,0.0, 0,0);
        RemoveData[i][rModel] = 0;
        RemoveData[i][rX] = RemoveData[i][rY] = RemoveData[i][rZ] = 0;
      }
    }
    UpdateDynamic3DTextLabelText(GTAObjectText[model], -1, sprintf(""AQUA_E"[OBJECTS]\n"WHITE_E"SLOT: "YELLOW_E"[%i]\n"WHITE_E"ModelID: "YELLOW_E"[%i]\n", model, db_get_field_int(AO_RESULT, 1)));
  }
  return 1;
}

CMD:object(playerid,params[])
{
  new string[256],item,subparam[96];
  sscanf(params,"K<objectmenu>(0)S()[96]",item,subparam);
  switch(item)
  {
    case 1:
    {
      if(!IsNull(subparam))
      {
        new model = strval(subparam);
        new slot = Iter_Free(DynamicObjects);
        if(slot != cellmin)
        {
          new Float:cPos[3];
          GetPlayerPos(playerid,cPos[0],cPos[1],cPos[2]);
          DynamicObject[slot] = CreateDynamicObject(model,cPos[0]+2,cPos[1]+2,cPos[2],0.0,0.0,0.0, GetPlayerVirtualWorld(playerid), GetPlayerInterior(playerid));
          DynamicObjectPriority[slot] = 0;
          ObjectEditor[slot] = INVALID_PLAYER_ID;
          Iter_Add(DynamicObjects,slot);
          Streamer_Update(playerid);
          format(string,144,"OBJECT: "WHITE_E"Object created with "YELLOW_E"ID %d"WHITE_E", total objects: "GREEN_E"%d",slot,Iter_Count(DynamicObjects));
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Full slot!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object create [object model id]");
    }
    case 2:
    {
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          Iter_Remove(DynamicObjects,slot);
          DestroyDynamicObject(DynamicObject[slot]);
          DynamicObject[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
          
          Looping(i,MAX_OBJECT_MATERIAL_SLOT)
          {
            DynamicObjectMaterial[slot][i] = MATERIAL_TYPE_NONE;
          }
          format(string,144,"OBJECT: "WHITE_E"Object with "YELLOW_E"ID %d "WHITE_E"has been deleted, total objects: "GREEN_E"%d",slot,Iter_Count(DynamicObjects));
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid objectid!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object delete [object id]");
    }
    case 3:
    {
      if((!IsNull(subparam)) && (!strcmp(subparam,"confirm",true)))
      {
        for(new i = 0; i < MAX_REMOVE_BUILDING; i++)
        {
          if(RemoveData[i][rModel] != 0)
          {
            CreateDynamicObject(RemoveData[i][rModel], RemoveData[i][rX], RemoveData[i][rY], RemoveData[i][rZ],0.0,0.0,0.0, 0,0);
            RemoveData[i][rModel] = 0;
            RemoveData[i][rX] = RemoveData[i][rY] = RemoveData[i][rZ] = 0;
          }
        }
        foreach(new slot : DynamicObjects)
        {
          DestroyDynamicObject(DynamicObject[slot]);
          DynamicObject[slot] =  STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
          Looping(i,MAX_OBJECT_MATERIAL_SLOT)
          {
            DynamicObjectMaterial[slot][i] = MATERIAL_TYPE_NONE;
          }
        }
        format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"have been cleared",Iter_Count(DynamicObjects));
        Iter_Clear(DynamicObjects);
        SendClientMessageEx(playerid,COLOR_ARWIN,string);
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"WARNING: Are you sure you want to clear all the objects ? (/object clear confirm)");
    }
    case 4:
    {
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          new slot2 = Iter_Free(DynamicObjects);
          if(slot2 != cellmin)
          {
            new model,Float:cPos[3],Float:cRot[3];
            model = Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_X,cRot[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Y,cRot[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Z,cRot[2]);
            DynamicObject[slot2] = CreateDynamicObject(model,cPos[0],cPos[1],cPos[2],cRot[0],cRot[1],cRot[2]);
            DynamicObjectPriority[slot2] = 0;
            Iter_Add(DynamicObjects,slot2);
            Looping(index,MAX_OBJECT_MATERIAL_SLOT)
            {
              if(DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_TEXTURE)
              {
                new modelid,txdname[32],texturename[32],color;
                GetDynamicObjectMaterial(DynamicObject[slot],index,modelid,txdname,texturename,color);
                SetDynamicObjectMaterial(DynamicObject[slot2],index,modelid,txdname,texturename,color);
                DynamicObjectMaterial[slot2][index] = MATERIAL_TYPE_TEXTURE;
              }
              else if(DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_MESSAGE)
              {
                new text[128],resolution,font[20],size,bold,fcolor,bcolor,alignment;
                GetDynamicObjectMaterialText(DynamicObject[slot],index,text,resolution,font,size,bold,fcolor,bcolor,alignment);
                SetDynamicObjectMaterialText(DynamicObject[slot2],index,text,resolution,font,size,bold,fcolor,bcolor,alignment);
                DynamicObjectMaterial[slot2][index] = MATERIAL_TYPE_MESSAGE;
              }
            }
            ObjectEditor[slot2] = INVALID_PLAYER_ID;
            Streamer_Update(playerid);
            format(string,144,"OBJECT: "WHITE_E"Duplicated object with "YELLOW_E"ID %d "WHITE_E" to "YELLOW_E"ID %d"WHITE_E", total objects: "GREEN_E"%d",slot,slot2,Iter_Count(DynamicObjects));
            SendClientMessageEx(playerid,COLOR_ARWIN,string);
          }
          else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Full slot!");
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid objectid!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object copy [object id]");
    }
    case 6:
    {
      new slot,Float:cRot[3];
      if(!sscanf(subparam,"dfff",slot,cRot[0],cRot[1],cRot[2]))
      {
        if(Iter_Contains(DynamicObjects,slot))
        {
          SetDynamicObjectRot(DynamicObject[slot],cRot[0],cRot[1],cRot[2]);
        }
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object rotate [object id] [rotation X] [rotation Y] [rotation Z]");
    }
    case 7:
    {
      if(GetPVarType(playerid,"EditingObject") > 0) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: You must first release your current object!");
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          if(ObjectEditor[slot] != INVALID_PLAYER_ID)
          {
            new editor = ObjectEditor[slot];
            if(GetPVarType(editor,"EditingObject") == slot)
            {
              format(string,sizeof(string),"ERROR: %s is currently editing this object!",ReturnPlayerName(editor));
              return SendClientMessageEx(playerid,COLOR_ARWIN,string);
            }
          }
          format(string,sizeof(string),"OBJECT: "WHITE_E"Selected object "YELLOW_E"id %d",slot);
          ObjectEditor[slot] = playerid;
          SetPVarInt(playerid,"EditingObject",slot);
          EditDynamicObject(playerid,DynamicObject[slot]);
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid object id!");
      }
      else 
      {
        SendClientMessageEx(playerid,COLOR_ARWIN,"EDITOR: "YELLOW_E"Shoot at object to select it!");
        SelectObjectType[playerid] = OBJECT_SELECT_EDITOR;
      }
    }
    case 10:
    {
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          new Float:cPos[3];
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
          SetPlayerPos(playerid,cPos[0],cPos[1],cPos[2]);
          format(string,144,"OBJECT: "WHITE_E"Teleported to object "YELLOW_E"id %d",slot);
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
      }
    }
    case 11:
    {
      if((!IsNull(subparam)) && (!strcmp(subparam,"confirm",true)))
      {
        new Float:myPos[3],Float:Pos1[3],Float:Pos2[3],Float:newPos[3];
        GetPlayerPos(playerid,myPos[0],myPos[1],myPos[2]);
        foreach(new slot : DynamicObjects)
        {
          if(slot == 0)
          {
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,Pos1[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,Pos1[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,Pos1[2]);
            SetDynamicObjectPos(DynamicObject[slot],myPos[0],myPos[1],myPos[2]);
          }
          else
          {
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,Pos2[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,Pos2[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,Pos2[2]);
            newPos[0] = (myPos[0]+(Pos2[0]-Pos1[0]));
            newPos[1] = (myPos[1]+(Pos2[1]-Pos1[1]));
            newPos[2] = (myPos[2]+(Pos2[2]-Pos1[2]));
            SetDynamicObjectPos(DynamicObject[slot],newPos[0],newPos[1],newPos[2]);
          }
        }
        format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"has been teleported to your location!",Iter_Count(DynamicObjects));
        SendClientMessageEx(playerid,COLOR_ARWIN,string);
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"WARNING: Are you sure you want to teleport all the objects to your location ? (/object mgethere confirm)");
    }
    case 12:
    {
      new direction,Float:amount,Float:speed;
      if(!sscanf(subparam,"cfF(5.0)",direction,amount,speed))
      {
        if(floatround(speed) <= 0) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Speed cannot go below 1!");
        foreach(new slot : DynamicObjects)
        {
          new Float:cPos[3];
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
          switch(direction)
          {
            case 'N','n': cPos[1] += amount;
            case 'S','s': cPos[1] -= amount;
            case 'E','e': cPos[0] += amount;
            case 'W','w': cPos[0] -= amount;
            case 'U','u': cPos[2] += amount;
            case 'D','d': cPos[2] -= amount;
            default: return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid direction!");
          }
          MoveDynamicObjectEx(DynamicObject[slot],cPos[0],cPos[1],cPos[2],speed);
        }
        format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"have been moved",Iter_Count(DynamicObjects));
        SendClientMessageEx(playerid,COLOR_ARWIN,string);
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object mmove [directoion (N/S/E/W/U(p)/D(own))] [amount] [opt:speed = 5.0]");
    }
    case 13:
    {
      if(!IsNull(subparam))
      {
        new name[64];
        format(name,sizeof(name),"input/objects/samp/%s.pwn",subparam);
        if(Iter_Count(DynamicObjects) != 0)
        {
          new File:hFile = fopen(name,io_write);
          new model,Float:cPos[3],Float:cRot[3], bool:writeobject, mobjects;
          for(new i = 0; i < MAX_REMOVE_BUILDING; i++)
          {
            if(RemoveData[i][rModel] != 0)
            {
              format(string, sizeof(string), "RemoveBuildingForPlayer(playerid, %i, %.3f, %.3f, %.3f, %.3f);\r\n", RemoveData[i][rModel], RemoveData[i][rX], RemoveData[i][rY], RemoveData[i][rZ], RemoveData[i][rRange]);
              fwrite(hFile,string);
            }
          }
          fwrite(hFile,"\r\n//Objects////////////////////////////////////////////////////////////////////////////////////////////////////////\r\n");

          // Temp object for setting materials
          format(string,sizeof(string),"new tmpobjid;\r\n");
          fwrite(hFile,string);
          foreach(new slot : DynamicObjects)
          {
            model = Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_X,cRot[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Y,cRot[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Z,cRot[2]);
            Looping(index,MAX_OBJECT_MATERIAL_SLOT)
            {
              new modelid,txdname[32],texturename[32],color;
              GetDynamicObjectMaterial(DynamicObject[slot],index,modelid,txdname,texturename,color);
              if(modelid != 0 || color != 0 || DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_MESSAGE)
              {
                writeobject = true;
                break;
              }
            }
            if(writeobject) {
              mobjects++;
              format(string,sizeof(string),"tmpobjid = CreateDynamicObject(%i,%f,%f,%f,%f,%f,%f, -1, -1, -1, 200.00, 200.00);\r\n",model,cPos[0],cPos[1],cPos[2],cRot[0],cRot[1],cRot[2]);
              fwrite(hFile,string);
              Looping(index,MAX_OBJECT_MATERIAL_SLOT)
              {
                if(DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_TEXTURE)
                {
                  new modelid,txdname[32],texturename[32],color;
                  GetDynamicObjectMaterial(DynamicObject[slot],index,modelid,txdname,texturename,color);
                  if(modelid != 0) {
                    format(string,sizeof(string),"SetDynamicObjectMaterial(tmpobjid, %i, %i, %c%s%c, %c%s%c, %i);\r\n", index, modelid, 34, txdname, 34, 34,texturename, 34, color);
                    fwrite(hFile,string);
                  }
                  else {
                    format(string,sizeof(string),"SetDynamicObjectMaterial(tmpobjid, %i, -1, %c%s%c, %c%s%c, %i);\r\n", index, 34, "none", 34, 34,"none", 34, color);
                    fwrite(hFile,string);
                  }
                }
                if(DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_MESSAGE)
                {
                  new text[128],resolution,font[20],size,bold,fcolor,bcolor,alignment;
                  GetDynamicObjectMaterialText(DynamicObject[slot],index,text,resolution,font,size,bold,fcolor,bcolor,alignment);
                  format(string,sizeof(string),"SetDynamicObjectMaterialText(tmpobjid, %i, %c%s%c, %i, %c%s%c, %i, %i, %i, %i, %i);\r\n",
                    index, 
                    34, text, 34,
                    resolution,
                    34, font, 34,
                    size,
                    bold,
                    fcolor,
                    bcolor,
                    alignment
                  );
                  fwrite(hFile,string);
                }
              }
            }
          }
          if(mobjects)
          {
            fwrite(hFile, "/////////////////////////////////////////////////////////////////////////////////////////////////////////////////\r\n");
            fwrite(hFile, "/////////////////////////////////////////////////////////////////////////////////////////////////////////////////\r\n");
            fwrite(hFile, "/////////////////////////////////////////////////////////////////////////////////////////////////////////////////\r\n");
          }
          foreach(new slot : DynamicObjects)
          {
            model = Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_X,cRot[0]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Y,cRot[1]);
            Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Z,cRot[2]);
            Looping(index,MAX_OBJECT_MATERIAL_SLOT)
            {
              new modelid,txdname[32],texturename[32],color;
              GetDynamicObjectMaterial(DynamicObject[slot],index,modelid,txdname,texturename,color);
              if(modelid != 0 || color != 0 || DynamicObjectMaterial[slot][index] == MATERIAL_TYPE_MESSAGE)
              {
                writeobject = false;
                break;
              }
            }
            if(writeobject) {
              format(string,sizeof(string),"tmpobjid = CreateDynamicObject(%i,%f,%f,%f,%f,%f,%f, -1, -1, -1, 200.00, 200.00);\r\n",model,cPos[0],cPos[1],cPos[2],cRot[0],cRot[1],cRot[2]);
              fwrite(hFile,string);
            }
          }
          fclose(hFile);
          format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"saved to file "GREEN_E"%s",Iter_Count(DynamicObjects),name);
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
      }
    }
    case 14:
    {
      new slot,newmodel;
      if(!sscanf(subparam,"dd",slot,newmodel))
      {
        if(Iter_Contains(DynamicObjects,slot))
        {
          Streamer_SetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID,newmodel);
          Streamer_Update(playerid);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid object slot!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object model [object id] [object model]");
    }
    case 15:
    {
      new slot,vid,Float:offsetx,Float:offsety,Float:offsetz,Float:rotX,Float:rotY,Float:rotZ;
      if(!sscanf(subparam,"ddF(0.0)F(0.0)F(0.0)F(0.0)F(0.0)F(0.0)",slot,vid,offsetx,offsety,offsetz,rotX,rotY,rotZ))
      {
        if(Iter_Contains(DynamicObjects,slot))
        {
          if(GetVehicleModel(vid) > 0)
          {
            AttachDynamicObjectToVehicle(DynamicObject[slot],vid,offsetx,offsety,offsetz,rotX,rotY,rotZ);
          }
          else
          {
            Streamer_SetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_ATTACHED_VEHICLE,INVALID_VEHICLE_ID);
          }
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid object slot!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object attach [object id] [offset X] [offset Y] [offset Z] [rotation X] [rotation Y] [rotation Z]");
    }
    case 16:
    {
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          new Float:cPos[3];
          GetPlayerPos(playerid,cPos[0],cPos[1],cPos[2]);
          SetDynamicObjectPos(DynamicObject[slot],cPos[0],cPos[1],cPos[2]);
          format(string,144,"OBJECT: Teleported object id %d to your location!",slot);
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
      }
    }
    case 18:
    {
      new slot,index,model,txdname[32],texture[32],color[4];
      if(!sscanf(subparam,"ddds[32]s[32]D(0)D(0)D(0)D(0)",slot,index,model,txdname,texture,color[0],color[1],color[2],color[3]))
      {
        if((index >= MAX_OBJECT_MATERIAL_SLOT) || (index < 0)) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: index cannot go below 0 or over 9!");
        if(Iter_Contains(DynamicObjects,slot))
        {
          if(model == 0)
          {
            model = Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID);
          }
          SetDynamicObjectMaterial(DynamicObject[slot],index,model,txdname,texture,RGBAToInt(color[0],color[1],color[2],color[3]));
          DynamicObjectMaterial[slot][index] = MATERIAL_TYPE_TEXTURE;
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid object slot!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object material [object id] [index] [model] [txdname] [texture] [opt: alpha] [opt: red]  [opt: green]  [opt: blue]");
    }
    case 19:
    {
      new name[32],confirm[10], dir[64],tmp[32],templastid[32],lastSlot,loaded,model,Float:pos[3],Float:rot[3];
      if(!sscanf(subparam,"s[32]S()[10]",name,confirm))
      {   
        if(IsNull(confirm)) return SendClientMessageEx(playerid,COLOR_ARWIN,"WARNING: Are you sure you wanto to import this map ? (/object import [name] confirm)");
        if(Iter_Count(DynamicObjects) == 0)
        {
          format(dir,sizeof(dir),"input/objects/samp/%s.pwn",name);
          if(fexist(dir))
          {
            new File:hFile = fopen(dir,io_read);
            while(fread(hFile,string,sizeof(string)))
            {
              strtrim(string);

              new type;
              if(strfind(string, "CreateObject(", true) != -1) type = 1;
              else if(strfind(string, "CreateDynamicObject(", true) != -1) type = 1;
              else if(strfind(string, "SetObjectMaterial(", true) != -1) type = 3;
              else if(strfind(string, "SetDynamicObjectMaterial(", true) != -1) type = 3;
              else if(strfind(string, "SetObjectMaterialText(", true) != -1) type = 4;
              else if(strfind(string, "SetDynamicObjectMaterialText(", true) != -1) type = 5;
              else continue;
              
              new assignment = strfind(string, "="); 
              if(assignment != -1) {
                strmid(templastid, string, 0, assignment);
                strtrim(templastid);
              }
              
              strmid(string, string, strfind(string, "(") + 1, strfind(string, ");"), sizeof(string));

              if (type == 1) {
                if(!sscanf(string,"p<,>dffffff",model,pos[0],pos[1],pos[2],rot[0],rot[1],rot[2])) {
                  new slot = lastSlot = Iter_Free(DynamicObjects);
                  if(slot == cellmin) break;
                  Iter_Add(DynamicObjects,slot);
                  DynamicObject[slot] = CreateDynamicObject(model,pos[0],pos[1],pos[2],rot[0],rot[1],rot[2]);
                  ObjectEditor[slot] = INVALID_PLAYER_ID;
                  loaded++;
                }
              }
              if (type == 3) {
                
                strreplace(string, "\"", "");
                new index,txdname[32],texture[32],color;
                if (!sscanf(string,"p<,>s[32]iis[32]s[32]i",tmp,index,model,txdname,texture,color)) {
                  if(!strcmp(tmp, templastid)) {
                    if(MAX_OBJECT_MATERIAL_SLOT > index >= 0)
                    {
                      SetDynamicObjectMaterial(DynamicObject[lastSlot],index,model,txdname,texture,color);
                      DynamicObjectMaterial[lastSlot][index] = MATERIAL_TYPE_TEXTURE;
                    }
                  }
                }
              }
              if (type == 4) {
                strreplace(string, "\"", "");
                new text[128],index,resolution,font[32],fontsize,bold,fontcolor,backcolor,alignment;
                if (!sscanf(string, "p<,>s[32]s[128]iis[32]iiiii",tmp,text,index,resolution,font,fontsize,bold,fontcolor,backcolor,alignment)) {
                  if (!strcmp(tmp, templastid)) {
                    if(MAX_OBJECT_MATERIAL_SLOT > index >= 0)
                    {
                      SetDynamicObjectMaterialText(DynamicObject[lastSlot],index,text,resolution,font,fontsize,bold,fontcolor,backcolor,alignment);
                      DynamicObjectMaterial[lastSlot][index] = MATERIAL_TYPE_MESSAGE;
                    }
                  }
                }
              }
              if (type == 5) {
                strreplace(string, "\"", "");
                new index,text[128],resolution,font[32],fontsize,bold,fontcolor,color,alignment;
                if(!sscanf(string,"p<,>s[32]is[128]is[32]iiiii",tmp,index,text,resolution,font,fontsize,bold,fontcolor,color,alignment)) {
                  if(!strcmp(tmp, templastid)) {
                    if(MAX_OBJECT_MATERIAL_SLOT > index >= 0)
                    {
                      SetDynamicObjectMaterialText(DynamicObject[lastSlot],index,text,resolution,font,fontsize,bold,fontcolor,color,alignment);
                      DynamicObjectMaterial[lastSlot][index] = MATERIAL_TYPE_MESSAGE;
                    }
                  }
                }
              }
            }
            fclose(hFile);
          }
          format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"loaded from file '"GREEN_E"%s"WHITE_E"'",loaded,dir);
          SendClientMessageEx(playerid,COLOR_ARWIN,string);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: You must first clear your current map!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object import [name] [confirm]");
    }
    case 20:
    {
      new slot,index;
      if(!sscanf(subparam,"dD(0)",slot,index))
      {
        if((index >= MAX_OBJECT_MATERIAL_SLOT) || (index < 0)) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: index cannot go below 0 or over 9!");
        if(Iter_Contains(DynamicObjects,slot))
        {
          if(DynamicObjectMaterial[slot][index] != MATERIAL_TYPE_MESSAGE)
          {
            SetDynamicObjectMaterialText(DynamicObject[slot],index,"Text Here",OBJECT_MATERIAL_SIZE_256x128,"Arial",24,1,0xFFFFFFFF,0xFF000000);
            DynamicObjectMaterial[slot][index] = MATERIAL_TYPE_MESSAGE;
          }
          SetPVarInt(playerid,"EditingObject",slot);
          SetPVarInt(playerid,"EditingIndex",index);
          Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid object slot!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object textprop [object id] [index]");
    }
    case 21:
    {
      if(!IsNull(subparam))
      {
        new slot = strval(subparam);
        if(Iter_Contains(DynamicObjects,slot))
        {
          new model,Float:cPos[3],Float:cRot[3];
          model = Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_X,cPos[0]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Y,cPos[1]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_Z,cPos[2]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_X,cRot[0]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Y,cRot[1]);
          Streamer_GetFloatData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_R_Z,cRot[2]);

          DestroyDynamicObject(DynamicObject[slot]);
          DynamicObject[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;

          Looping(index,MAX_OBJECT_MATERIAL_SLOT)
          {
            DynamicObjectMaterial[slot][index] = MATERIAL_TYPE_NONE;
          }
          DynamicObject[slot] = CreateDynamicObject(model,cPos[0],cPos[1],cPos[2],cRot[0],cRot[1],cRot[2]);
          Streamer_Update(playerid);
        }
        else SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Invalid objectid!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object resetmaterial [object id]");
    }
    case 22:
    {
      SelectObjectType[playerid] = OBJECT_SELECT_DELETE;
      SendClientMessageEx(playerid,COLOR_ARWIN,"OBJECT: "YELLOW_E"Click an object to delete it!");
      SelectObject(playerid);
    }
    case 23:
    {
      new Float:radius;
      if(!sscanf(subparam,"f",radius))
      {
        new Float:cPos[3];
        new count = 0;
        radius = floatabs(radius);
        foreach(new slot : DynamicObjects)
        {
          GetDynamicObjectPos(DynamicObject[slot],cPos[0],cPos[1],cPos[2]);
          if(IsPlayerInRangeOfPoint(playerid,radius,cPos[0],cPos[1],cPos[2]))
          {
            new next;
            DestroyDynamicObject(DynamicObject[slot]);
            DynamicObject[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
            Looping(i,MAX_OBJECT_MATERIAL_SLOT)
            {
              DynamicObjectMaterial[slot][i] = MATERIAL_TYPE_NONE;
            }
            Iter_SafeRemove(DynamicObjects,slot,next);
            slot = next;
            count++;
          }
        }
        format(string,144,"OBJECT: "YELLOW_E"%d objects "WHITE_E"has been deleted, total objects: "GREEN_E"%d",count,Iter_Count(DynamicObjects));
        SendClientMessageEx(playerid,COLOR_ARWIN,string);
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object rdelete [radius]");
    }
    case 24:
    {
      new index,model,txdname[32],texture[32],color[4];
      if(!sscanf(subparam,"dds[32]s[32]D(0)D(0)D(0)D(0)",index,model,txdname,texture,color[0],color[1],color[2],color[3]))
      {
        if((index >= MAX_OBJECT_MATERIAL_SLOT) || (index < 0)) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: index cannot go below 0 or over 9!");
        format(string,sizeof(string),"%d|%d|%s|%s|%d",index,model,txdname,texture,RGBAToInt(color[0],color[1],color[2],color[3]));
        SetPVarString(playerid,"PaintParam",string);
        SelectObjectType[playerid] = OBJECT_SELECT_PAINT;
        SendClientMessageEx(playerid,COLOR_ARWIN,"EDITOR: "YELLOW_E"Shoot at object to paint it!");
      }
      else SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object paintbrush [index] [model] [txdname] [texture] [opt: alpha] [opt: red]  [opt: green]  [opt: blue]");
    }
    case 25:
    {
      SelectObjectType[playerid] = OBJECT_SELECT_CLEAN;
      SendClientMessageEx(playerid,COLOR_ARWIN,"EDITOR: "YELLOW_E"Shoot at object to clean it!");
    }
    case 26:
    {
      new slot,priority;
      if(sscanf(params,"dd",slot,priority)) return SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object priority [slot] [priority]");
      if(Iter_Contains(DynamicObjects,slot))
      {
        if(priority > 5 || priority < 0) return SendClientMessageEx(playerid,COLOR_ARWIN,"ERROR: Priority cannot go over 5 or below 0!");
        format(string,144,"OBJECT: "WHITE_E"Object "YELLOW_E"slot %d "WHITE_E"priority is set to "GREEN_E"%d "WHITE_E"from "RED_E"%d",slot,priority,DynamicObjectPriority[slot]);
        DynamicObjectPriority[slot] = priority;
        SendClientMessageEx(playerid,COLOR_ARWIN,string);
      }
    }
    default:
    {
      SendClientMessageEx(playerid,COLOR_ARWIN,"SYNTAX: /object [option]");
      SendClientMessageEx(playerid,COLOR_ARWIN,"OPTIONS: create, remove, clear, copy, move, rotate, select, tele, mgethere, mmove");
      SendClientMessageEx(playerid,COLOR_ARWIN,"OPTIONS: export, model, attach, gethere, material, import, textprop, resetmaterial, deletemode, rdelete");
      SendClientMessageEx(playerid,COLOR_ARWIN,"OPTIONS: paintbrush, cleanbrush, priority");
    }
  }
  return 1;
}


Dialog:Obj_TextMenu(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    switch(listitem)
    {
      case 0:
      {
        Dialog_Show(playerid,Obj_TextSetMessage,DIALOG_STYLE_INPUT,"Material Text: Set Text","Input text: (max length = 255 characters)","Set","Back");
        return 1;
      }
      case 1:
      {
        Dialog_Show(playerid,Obj_TextSetResolution,DIALOG_STYLE_LIST,"Material Text: Set Resolution","32x32\n64x32\n64x64\n128x32\n128x64\n128x128\n256x32\n256x64\n256x128\n256x256\n512x64\n512x128\n512x256\n512x512","Set","Back");
        return 1;
      }
      case 2:
      {
        new fonts[256];
        Looping(i,sizeof(WinFonts))
        {
          strcat(fonts,WinFonts[i],sizeof(fonts));
          strcat(fonts,"\n",sizeof(fonts));
        }
        strcat(fonts,"Custom",sizeof(fonts));
        Dialog_Show(playerid,Obj_TextSetFont,DIALOG_STYLE_LIST,"Material Text: Set Font",fonts,"Set","Back");
        return 1;
      }
      case 3:
      {
        Dialog_Show(playerid,Obj_TextSetFontSize,DIALOG_STYLE_INPUT,"Material Text: Set Font Size","Input font size: (1-255)","Set","Back");
        return 1;
      }
      case 4:
      {
        new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
        new slot = GetPVarInt(playerid,"EditingObject"),
        index = GetPVarInt(playerid,"EditingIndex");
        GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
        SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,((bold == 1) ? 0 : 1),fcolor,bcolor,alignment);
        Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
        return 1;
      }
      case 5:
      {
        Dialog_Show(playerid,Obj_TextSetFontColor,DIALOG_STYLE_INPUT,"Material Text: Set Font Color","Input color in RGBA format: (ex 255 0 0 255 = yellow)","Set","Back");
        return 1;
      }
      case 6:
      {
        Dialog_Show(playerid,Obj_TextSetColor,DIALOG_STYLE_INPUT,"Material Text: Set Background Color","Input color in RGBA format: (ex 255 0 0 255 = yellow)","Set","Back");
        return 1;
      }
      case 7:
      {
        Dialog_Show(playerid,Obj_TextSetAlignment,DIALOG_STYLE_LIST,"Material Text: Set Alignment","Left\nCenter\nRight","Set","Back");
        return 1;
      }
      case 8:
      {
        new Float:cPos[3],Float:cRot[3],
          slot = GetPVarInt(playerid,"EditingObject"),
          index = GetPVarInt(playerid,"EditingIndex");
        GetDynamicObjectPos(DynamicObject[slot],cPos[0],cPos[1],cPos[2]);
        GetDynamicObjectRot(DynamicObject[slot],cRot[0],cRot[1],cRot[2]);
        new temp = CreateDynamicObject(Streamer_GetIntData(STREAMER_TYPE_OBJECT,DynamicObject[slot],E_STREAMER_MODEL_ID),cPos[0],cPos[1],cPos[2],cRot[0],cRot[1],cRot[2]);
        DynamicObjectMaterial[slot][index] = 0;
        Looping(i,MAX_OBJECT_MATERIAL_SLOT)
        {
          if(DynamicObjectMaterial[slot][i] == MATERIAL_TYPE_TEXTURE)
          {
            new modelid,txdname[32],texturename[32],color;
            GetDynamicObjectMaterial(DynamicObject[slot],i,modelid,txdname,texturename,color);
            SetDynamicObjectMaterial(temp,i,modelid,txdname,texturename,color);
          }
          else if(DynamicObjectMaterial[slot][i] == MATERIAL_TYPE_MESSAGE)
          {
            new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
            GetDynamicObjectMaterialText(DynamicObject[slot],i,text,size,font,fsize,bold,fcolor,bcolor,alignment);
            SetDynamicObjectMaterialText(temp,i,text,size,font,fsize,bold,fcolor,bcolor,alignment);
          }
        }
        DestroyDynamicObject(DynamicObject[slot]);
        DynamicObject[slot] = temp;
        Streamer_Update(playerid,STREAMER_TYPE_OBJECT);
      }
    }
  }
  DeletePVar(playerid,"EditingObject");
  DeletePVar(playerid,"EditingIndex");
  return 1;
}

Dialog:Obj_TextSetMessage(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
    new slot = GetPVarInt(playerid,"EditingObject"),
    index = GetPVarInt(playerid,"EditingIndex");
    GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    SetDynamicObjectMaterialText(DynamicObject[slot],index,((IsNull(inputtext)) ? (text) : (inputtext)),size,font,fsize,bold,fcolor,bcolor,alignment);
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetResolution(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
    new slot = GetPVarInt(playerid,"EditingObject"),
    index = GetPVarInt(playerid,"EditingIndex");
    GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    size = ((listitem+1)*10);
    SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetFont(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    if(listitem < sizeof(WinFonts))
    {
      new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
      new slot = GetPVarInt(playerid,"EditingObject"),
      index = GetPVarInt(playerid,"EditingIndex");
      GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
      SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,WinFonts[listitem],fsize,bold,fcolor,bcolor,alignment);
      Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
    }
    else Dialog_Show(playerid,Obj_TextSetCustomFont,DIALOG_STYLE_INPUT,"Material Text: Set Custom Font","Input font name:","Input","Back");
  }
  return 1;
}

Dialog:Obj_TextSetCustomFont(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
    new slot = GetPVarInt(playerid,"EditingObject"),
    index = GetPVarInt(playerid,"EditingIndex");
    GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,((IsNull(inputtext)) ? (text) : (inputtext)),fsize,bold,fcolor,bcolor,alignment);
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetFontSize(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
    new slot = GetPVarInt(playerid,"EditingObject"),
    index = GetPVarInt(playerid,"EditingIndex");
    GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,strval(inputtext),bold,fcolor,bcolor,alignment);
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetFontColor(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new alpha,red,green,blue;
    if(!sscanf(inputtext,"dddD(255)",red,green,blue,alpha))
    {
      new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
      new slot = GetPVarInt(playerid,"EditingObject"),
      index = GetPVarInt(playerid,"EditingIndex");
      GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
      fcolor = RGBAToInt(alpha,red,green,blue);
      SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    }
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetColor(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new alpha,red,green,blue;
    if(!sscanf(inputtext,"dddD(255)",red,green,blue,alpha))
    {
      new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
      new slot = GetPVarInt(playerid,"EditingObject"),
      index = GetPVarInt(playerid,"EditingIndex");
      GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
      bcolor = RGBAToInt(alpha,red,green,blue);
      SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    }
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

Dialog:Obj_TextSetAlignment(playerid, response, listitem, inputtext[])
{
  if(response)
  {
    new text[256],size,font[32],fsize,bold,fcolor,bcolor,alignment;
    new slot = GetPVarInt(playerid,"EditingObject"),
    index = GetPVarInt(playerid,"EditingIndex");
    GetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,alignment);
    SetDynamicObjectMaterialText(DynamicObject[slot],index,text,size,font,fsize,bold,fcolor,bcolor,listitem);
  }
  Dialog_Show(playerid,Obj_TextMenu,DIALOG_STYLE_LIST,"Material Text","Text\nResolution\nFont\nFont Size\nToggle Bold\nFont Color\nBackground Color\nText Alignment\nReset","Select","Close");
  return 1;
}

hook OnPlayerConnect(playerid)
{
  foreach(new slotremove : RemoveBuild) if(RemoveObj[slotremove][rModel]) RemoveBuildingForPlayer(playerid, RemoveObj[slotremove][rModel], RemoveObj[slotremove][rX], RemoveObj[slotremove][rY], RemoveObj[slotremove][rZ], 0.250);
  return 1;
}

hook OnGameModeExit()
{
  foreach(new slot : DynamicObjects)
  {
      DestroyDynamicObject(DynamicObject[slot]);
      DynamicObject[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
  }
  Iter_Clear(DynamicObjects);
  foreach(new slot : DynObject)
  {
      DestroyDynamicObject(DynObj[slot]);
      DynObj[slot] = STREAMER_TAG_OBJECT:INVALID_STREAMER_ID;
      format(DynObjName[slot], 52, "");
  }
  Iter_Clear(DynObject);
  foreach(new remoid : RemoveBuild) format(RemoveObj[remoid][rName], 52, "");
  Iter_Clear(RemoveBuild);
}

hook OnPlayerDisconnect(playerid, reason)
{
  if(GetPVarType(playerid,"EditingObject") > 0)
  {
    new slot = GetPVarInt(playerid,"EditingObject");
    DeletePVar(playerid,"EditingObject");
    ObjectEditor[slot] = INVALID_PLAYER_ID;
  } 
  return 1;
}
