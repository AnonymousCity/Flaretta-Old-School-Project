// Server Define
#define TEXT_GAMEMODE	"GTA:Flaretta By Jemmy"
#define TEXT_WEBURL		"https://discord.gg/B3q7yH262R"
#define TEXT_LANGUAGE	"English/Indonesia"
#define SERVER_NAME     "GTA:Flaretta Roleplay"

// how many seconds until it kicks the player for taking too long to login
#define		SECONDS_TO_LOGIN 	60

// default spawn point: Las Venturas (The High Roller)
#define 	DEFAULT_POS_X 		1744.3411
#define 	DEFAULT_POS_Y 		-1862.8655
#define 	DEFAULT_POS_Z 		13.3983
#define 	DEFAULT_POS_A 		270.0000

//Android Client Check
// #define IsPlayerAndroid(%0)                 GetPVarInt(%0, "NotAndroid") == 0

#define Loop(%0,%1,%2) for(new %0 = %2; %0 < %1; %0++)

// Message
#define function%0(%1) forward %0(%1); public %0(%1)
#define SendCustomMessage(%0,%1,%2)     SendClientMessageEx(%0, ARWIN, %1": "WHITE_E""%2)
#define Servers(%1,%2) SendClientMessageEx(%1, ARWIN, "SERVER: "WHITE_E""%2)
#define Info(%1,%2) SendClientMessageEx(%1, ARWIN, "INFO: "WHITE_E""%2)
#define Vehicle(%1,%2) SendClientMessageEx(%1, ARWIN, "VEHICLE: "WHITE_E""%2)
#define Usage(%1,%2) SendClientMessageEx(%1, ARWIN , "USAGE: "WHITEP_E""%2)
#define Names(%1,%2) SendClientMessage(%1, COLOR_GREY, "NAMES: "WHITE_E""%2)
#define Error(%1,%2) SendClientMessageEx(%1, COLOR_GREY, "ERROR: "%2)
#define AdminCMD(%1,%2) SendClientMessageEx(%1, COLOR_RED , "AdmCmd: "WHITEP_E""%2)
#define Gps(%1,%2) SendClientMessageEx(%1, COLOR_GREY3, ""COLOR_GPS"GPS: "WHITE_E""%2)
#define Motd(%1,%2) SendClientMessageEx(%1, ARWIN, "MOTD: "WHITE_E""%2)
#define PermissionError(%0) SendClientMessageEx(%0, COLOR_RED, "ERROR: "WHITE_E"Kamu tidak memiliki akses untuk melakukan command ini!")
#define SCM SendClientMessageEx
#define SM(%0,%1) \
    SendClientMessageEx(%0, COLOR_YELLOW, "(i)"WHITE_E" "%1)

#define PRESSED(%0) \
    (((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))


#define Looping(%0,%1) for(new %0 = 1; %0 < %1; %0++)

//Converter
#define minplus(%1) \
        (((%1) < 0) ? (-(%1)) : ((%1)))

// AntiCaps
#define UpperToLower(%1) for( new ToLowerChar; ToLowerChar < strlen( %1 ); ToLowerChar ++ ) if ( %1[ ToLowerChar ]> 64 && %1[ ToLowerChar ] < 91 ) %1[ ToLowerChar ] += 32

// Banneds
const BAN_MASK = (-1 << (32 - (/*this is the CIDR ip detection range [def: 26]*/26)));

#define STRUCTURE_SELECT_EDITOR         1
#define STRUCTURE_SELECT_DELETE	        2
#define STRUCTURE_SELECT_RETEXTURE	    3
#define STRUCTURE_SELECT_COPY		    4

#define FURNITURE_SELECT_MOVE						1
#define FURNITURE_SELECT_DESTROY				2
#define FURNITURE_SELECT_STORE					3

#define MAX_OWN_COMMERCIAL          (1)
#define MAX_OWN_RESIDENTIAL         (1)

#define MAX_TOLL 50
#define PosArrTollGate{%0} TollGate[%0][tPos][0], TollGate[%0][tPos][1], TollGate[%0][tPos][2], TollGate[%0][tPos][3], TollGate[%0][tPos][4], TollGate[%0][tPos][5]
#define MoveArrTollGate{%0} TollGate[%0][tMove][0], TollGate[%0][tMove][1], TollGate[%0][tMove][2], 3.0, TollGate[%0][tMove][3], TollGate[%0][tMove][4], TollGate[%0][tMove][5]

#define TOLL_ROAD_BUMPER_Z_OFFSET (-0.1)

#define LIGHT_TOGGLE_DELAY 500
#define KeyPressed(%0) (((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))
#define KeyRelease(%0) (((newkeys & (%0)) != (%0)) && ((oldkeys & (%0)) == (%0)))

#define LIMIT_PER_PLAYER 3

//Family System
#define MAX_FAMILY 20

//---------[ Define Faction ]-----
#define SAPD	1		//locker 1573.26, -1652.93, -40.59
#define	SAGS	2		// 1464.10, -1790.31, 2349.68
#define SAMD	3		// -1100.25, 1980.02, -58.91
#define SANEW	4		// 256.14, 1776.99, 701.08
//---------[ JOB ]---------//
#define BOX_INDEX            9 // Index Box Barang

//-----[ Lumber Object Vehicle ]-----	
#define MAX_BOX 50
#define BOX_LIFETIME 100
#define BOX_LIMIT 5

//-----[ Lumber Object Vehicle ]-----	
#define MAX_LUMBERS 50
#define LUMBER_LIFETIME 100
#define LUMBER_LIMIT 10

//Faction 
#define MAX_DYNAMIC_BARRICADES	100
#define MODEL_SELECTION_Barricade     0

//-----[ Ores Miner ]-----	
#define LOG_LIFETIME 100
#define LOG_LIMIT 10
#define MAX_LOG 100

//Lemari
#define MAX_LEMARIS 500

// LoadMap
#define MAX_MAP (500)
#define RGBAToInt(%0,%1,%2,%3)          ((16777216 * (%0)) + (65536 * (%1)) + (256 * (%2)) + (%3))
#define Loop1(%0,%1)                     for(new %0; %0 != %1; %0++)
#define MAX_MATERIALS              	 		(16)

//biliard
#define OBJ_SLOT_POOL 0
#define MAX_POOL 50

//flat type
#define FLAT_HIGH_INTERIOR (32)
#define FLAT_MEDIUM_INTERIOR (33)
#define FLAT_LOW_INTERIOR (34)

//-----[ eSelection Define ]-----	
#define 	SPAWN_SKIN_MALE 		1
#define 	SPAWN_SKIN_FEMALE 		2
#define 	SHOP_SKIN_MALE 			3
#define 	SHOP_SKIN_FEMALE 		4
#define 	VIP_SKIN_MALE 			5
#define 	VIP_SKIN_FEMALE 		6
#define 	SAPD_SKIN_MALE 			7
#define 	SAPD_SKIN_FEMALE 		8
#define 	SAPD_SKIN_WAR 			9
#define 	SAGS_SKIN_MALE 			10
#define 	SAGS_SKIN_FEMALE 		11
#define 	SAMD_SKIN_MALE 			12
#define 	SAMD_SKIN_FEMALE 		13
#define 	SANA_SKIN_MALE 			14
#define 	SANA_SKIN_FEMALE 		15
#define 	TOYS_MODEL 				16
#define 	VIPTOYS_MODEL 			17
#define MODEL_SELECTION_SAPDVEHICLE     18
#define MODEL_SELECTION_SAMDVEHICLE     19
#define MODEL_SELECTION_SAGSVEHICLE     20
#define MODEL_SELECTION_SANAVEHICLE     21

//-----[ Faction Vehicle ]-----	
#define VEHICLE_RESPAWN 7200

#define DMV_MOTOR   1
#define DMV_MOBIL   2
#define Truck_Dmv   3
// Modshop
#define MODEL_SELECTION_Transfender     25
#define MODEL_SELECTION_Waa     26
#define MODEL_SELECTION_Loco    27
#define OBJECT_TYPE_BODY 1
#define OBJECT_TYPE_TEXT 2
#define OBJECT_TYPE_LIGHT 3
#define OBJECT_TYPE_PLATE 4
#define OBJECT_TYPE_NEON 5
#define MAX_VEHICLE_OBJECT 10

#define MAX_GREENZONE (14)
#define MAX_ROUTE 9 + 1 //Yang ke 10 finish

#define GetVehicleBoot(%0,%1,%2,%3)				GetVehicleOffset((%0),VEHICLE_OFFSET_BOOT,(%1),(%2),(%3))

#define MAX_PRIVATE_VEHICLE 1000
#define MAX_PLAYER_VEHICLE 3
#define MAX_BISNIS 500
#define MAX_HOUSES	500
#define Loop(%0,%1,%2) for(new %0 = %2; %0 < %1; %0++)
#define MAX_DEALERSHIP 16
#define 	MAX_WEAPON_SLOT		13

#define CONVERT_TIME_TO_SECONDS 	1
#define CONVERT_TIME_TO_MINUTES 	2
#define CONVERT_TIME_TO_HOURS 		3
#define CONVERT_TIME_TO_DAYS 		4
#define CONVERT_TIME_TO_MONTHS 		5
#define CONVERT_TIME_TO_YEARS 		6