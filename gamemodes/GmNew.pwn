/*
				GTA:Flaretta Roleplay Project
			[=======================================]
			[ Scripter: Jemmy				        ]
			[ Base Gamemode : GTA:Flaretta Roleplay     ]
			[ Made To Server : GTA:Flaretta Roleplay	]
			[=======================================]
												*/

// This file is part of the Enterable Journey project.
#include <a_samp>
#undef MAX_PLAYERS
#define MAX_PLAYERS	100
#include <crashdetect>
#include <gvar>
#include <a_mysql>
#include <a_actor>
#include <a_zones>
#include <progress2>
#include <Pawn.CMD>
#include <selection>
#include <FiTimestamp>
#define ENABLE_3D_TRYG_YSI_SUPPORT
#include <streamer>
#include <3DTryg>
#include <EVF2>
#include <YSI\y_timers>
#include <YSI\y_ini>
#include <sscanf2>
#include <yom_buttons>
#include <garageblock>
#include <compat>
#include <profiler>
#include <EasyDialog>
#include <nex-ac>
#include <PreviewModelDialog>
#include <strlib>
#define DCMD_PREFIX '!'
#include <discord-connector>
#include <discord-cmd>
#include <progress2>
//#include <Hunting>
#include <textdraw-streamer>
#include <callbacks>
#include <eSelectionv2>
#define IsValidTimer
//-----[ Server Modular ]-----
main()
{
	SetTimer("onlineTimer", 1000, true);
}

//Header
#include "Modules/Header/DATABASE.pwn"
#include "Modules/Header/DEFINE.pwn"
#include "Modules/Header/VARIABLE.pwn"
#include "Modules/Header/ENUM.pwn"
#include "Modules/Header/STOCK.pwn"
#include "Modules/Custom/EXTRA.pwn"
#include "Modules/Header/MAPPINGARP.pwn"

//System
#include "Modules/System/COLOR.pwn"
#include "Modules/System/TEXTDRAW.pwn"
#include "Modules/System/ANIMS.pwn"
#include "Modules/System/SERVER.pwn"
#include "Modules/System/DOOR.pwn"
#include "Modules/System/SALARY.pwn"
#include "Modules/System/ATM.pwn"
#include "Modules/System/LEVELUP.pwn"
#include "Modules/System/ACCENT.pwn"
#include "Modules/System/DAMAGELOGS.pwn"
#include "Modules/System/LEMARI.pwn"
//#include "Modules/System/PLAYERLABEL.pwn"
#include "Modules/System/CAMERASPEC.pwn"
#include "Modules/System/AllTextures.pwn"
#include "Modules/System/ProggresBar.pwn"

//Feature
#include "Modules/Feature/UCP.pwn"
#include "Modules/Feature/INVOICE.pwn"
#include "Modules/Feature/WEAPON_ATTH.pwn"
#include "Modules/Feature/FAMILY.pwn"
#include "Modules/Feature/GAS_STATION.pwn"
#include "Modules/Feature/TOYS.pwn"
#include "Modules/Feature/SCHEMATIC.pwn"
#include "Modules/Feature/ARMS_DEALER.pwn"
#include "Modules/Feature/DMV.pwn"
#include "Modules/Feature/TAGS.pwn"
#include "Modules/Feature/BASKET.pwn"
#include "Modules/Feature/ROBACTOR.pwn"
#include "Modules/Feature/ROBBANK.pwn"
#include "Modules/Feature/GYM.pwn"
#include "Modules/Feature/Elevator.pwn"
#include "Modules/Feature/Suite.pwn"
//#include "Modules/Feature/phone.pwn"
#include "Modules/Feature/Flat.pwn"
#include "Modules/Feature/FurnStore.pwn"
#include "Modules/Feature/spectator.pwn"
// #include "Modules/Feature/LOADMAP.pwn" Beta Tester

//Players
#include "Modules/Players/REPORT.pwn"
#include "Modules/Players/ASK.pwn"
#include "Modules/Players/HELMET.pwn"
#include "Modules/Players/VOUCHER.pwn"
#include "Modules/Players/CONTACT.pwn"

//Vehicle
#include "Modules/Vehicle/private_vehicle.pwn"
#include "Modules/Vehicle/vehicle_storage.pwn"

#include "Modules/Feature/GARKOT.pwn"

//Property Players
#include "Modules/Property/business.pwn"
#include "Modules/Property/house.pwn"
#include "Modules/Property/dealership.pwn"
#include "Modules/Property/WORKSHOP.pwn"

//Dynamic System
#include "Modules/Dynamic/DYNAMIC_LOCKER.pwn"
#include "Modules/Dynamic/SPEEDCAM.pwn"
#include "Modules/Dynamic/Dynamic_Rusun/rusun_functions.pwn"
#include "Modules/Dynamic/Baju/SistemClothes"
#include "Modules/Dynamic/ACTOR.pwn"
#include "Modules/Dynamic/GATE.pwn"
#include "Modules/Dynamic/VENDING.pwn"

//Player Jobs
#include "Modules/Player_Jobs/JOB_PRODUCTION.pwn"
#include "Modules/Player_Jobs/JOB_FORKLIFT.pwn"
#include "Modules/Player_Jobs/JOB_SMUGGLER.pwn"
#include "Modules/Player_Jobs/JOB_TRUCKER.pwn"
#include "Modules/Custom/HAULING.pwn"
#include "Modules/Custom/DRUGS.pwn"
#include "Modules/Player_Jobs/JOB_BAGGAGE.pwn"
#include "Modules/Player_Jobs/JOB_LUMBER.pwn"
#include "Modules/Player_Jobs/JOB_FARMER.pwn"
#include "Modules/Player_Jobs/JOB_MINER.pwn"
#include "Modules/Player_Jobs/JOB_COWMILK.pwn"
#include "Modules/Player_Jobs/JOB_MOWER.pwn"
#include "Modules/Player_Jobs/JOB_TAXI.pwn"
#include "Modules/Player_Jobs/JOB_MECH.pwn"
#include "Modules/Player_Jobs/JOB_FISH.pwn"
#include "Modules/Player_Jobs/JOB_BUS.pwn"
#include "Modules/Player_Jobs/CRATETRUCK.pwn"
//#include "Modules/Player_Jobs/JOB_PIZZA.pwn"
//#include "Modules/Player_Jobs/JOB_TRAIN.pwn"
#include "Modules/Player_Jobs/JOB_SWEEPER.pwn"
#include "Modules/Player_Jobs/JOB_DELIVERYMAN.pwn"
#include "Modules/Player_Jobs/JOB_HUNT.pwn"

//Commands
#include "Modules/Commands/FACTION.pwn"
#include "Modules/Commands/DISCORD.pwn"
#include "Modules/Commands/PLAYER.pwn"
#include "Modules/Commands/ADMIN.pwn"
#include "Modules/Commands/DEVELOPER.pwn"

//Faction Feature
#include "Modules/Faction/SAPD_TASER.pwn"
#include "Modules/Faction/SAPD_SPIKE.pwn"
#include "Modules/Faction/FACTION_VEHICLE.pwn"
#include "Modules/Faction/MDC.pwn"
#include "Modules/Faction/CRIMERECORD.pwn"
#include "Modules/Faction/ROADBLOCK.pwn"

//Command Alias
#include "Modules/Commands/ALIAS\ALIAS_PRIVATE_VEHICLE.pwn"
#include "Modules/Commands/ALIAS\ALIAS_PLAYER.pwn"
#include "Modules/Commands/ALIAS\ALIAS_BISNIS.pwn"
#include "Modules/Commands/ALIAS\ALIAS_ADMIN.pwn"
#include "Modules/Commands/ALIAS\ALIAS_HOUSE.pwn"

//Servers Needs
#include "Modules/System/DIALOG.pwn"
#include "Modules/System/MAPPING.pwn"
#include "Modules/System/EVENT.pwn"
#include "Modules/System/FUNCTION.pwn"
#include "Modules/System/NATIVE.pwn"
#include "Modules/System/MONEYHUD.pwn"
#include "Modules/System/WEAPONDROP.pwn"
#include "Modules/System/TASK.pwn"
#include "Modules/System/KLIKTD.pwn"

#include "Modules/System/Selection.pwn"
#include "Modules/System/Editing.pwn"
#include "Modules/System/phonecmd.pwn"

//Modshop
#include "Modules/Modshop/MODSHOP.pwn"
#include "Modules/Modshop/modshopgarage.pwn"

#include "Modules/Feature/flatmarjun.pwn"
#include "Modules/Feature/ROBACTORIMED.pwn"


public OnFilterScriptInit()
{
	// Load the mapping for the modshop garage
	CreateObject(19354, -363.32071, -1495.16931, 515.54346,   0.00000, 90.00000, 0.00000);
	CreateObject(19354, -363.32071, -1491.96143, 515.54352,   0.00000, 90.00000, 0.00000);
	CreateObject(19354, -359.88071, -1495.16931, 515.54352,   0.00000, 90.00000, 0.18000);
	CreateObject(19354, -359.88071, -1491.96143, 515.54352,   0.00000, 90.00000, 0.18000);
	CreateObject(19354, -359.88071, -1498.37695, 515.54352,   0.00000, 90.00000, 0.18000);
	CreateObject(19354, -363.30127, -1498.37732, 515.54352,   0.00000, 90.00000, 0.18000);
	CreateObject(19353, -364.97937, -1491.95923, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -364.97940, -1495.15576, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -364.97940, -1498.34802, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -363.28708, -1499.85925, 517.22638,   0.00000, 0.00000, 90.00000);
	CreateObject(19353, -360.08200, -1499.85925, 517.22638,   0.00000, 0.00000, 90.00000);
	CreateObject(19353, -358.38437, -1498.34290, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -358.38440, -1495.13867, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -358.38440, -1491.93530, 517.22638,   0.00000, 0.00000, 0.00000);
	CreateObject(19353, -360.05481, -1490.42883, 517.22638,   0.00000, 0.00000, 90.00000);
	CreateObject(19353, -363.26331, -1490.42883, 517.22638,   0.00000, 0.00000, 89.52000);
	CreateObject(19353, -366.43570, -1490.42883, 517.22638,   0.00000, 0.00000, 89.52000);
	CreateObject(19357, -363.18289, -1498.18420, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(19357, -359.69479, -1498.18359, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(19357, -363.18500, -1494.99048, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(19357, -359.68829, -1494.99622, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(19357, -359.68549, -1491.79407, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(19357, -363.19281, -1491.77710, 518.98297,   0.00000, 90.00000, 0.00000);
	CreateObject(2844, -360.21317, -1499.40344, 515.62482,   0.00000, 0.00000, 0.00000);
	CreateObject(2846, -359.57269, -1498.80835, 515.61792,   0.00000, 0.00000, 0.00000);
	CreateObject(2372, -358.61765, -1499.28564, 515.59485,   0.00000, 0.00000, 0.00000);
	CreateObject(2394, -358.81400, -1498.70361, 516.30261,   0.00000, 0.00000, 90.00000);
	CreateObject(1742, -364.92191, -1498.74048, 515.61078,   0.00000, 0.00000, 90.00000);
	CreateObject(1755, -360.01999, -1492.61450, 515.55048,   0.00000, 0.00000, -40.00000);
	CreateObject(1756, -358.96365, -1494.05823, 515.64764,   0.00000, 0.00000, -90.00000);
	CreateObject(1823, -360.20941, -1496.04004, 515.59833,   0.00000, 0.00000, 90.00000);
	CreateObject(2298, -361.81750, -1495.81787, 515.74573,   0.00000, 0.00000, 180.00000);
	CreateObject(2296, -364.50320, -1495.87695, 515.63037,   0.00000, 0.00000, 90.00000);
	CreateObject(1823, -360.20764, -1494.87805, 515.59833,   0.00000, 0.00000, 90.00000);
	CreateObject(1742, -364.92181, -1497.32202, 515.61078,   0.00000, 0.00000, 90.00000);
	CreateObject(2204, -364.35019, -1490.57275, 515.62958,   0.00000, 0.00000, 0.00000);
	CreateObject(1208, -361.54620, -1490.82910, 515.63062,   0.00000, 0.00000, 180.00000);
	CreateObject(2524, -361.43451, -1491.05200, 515.60944,   0.00000, 0.00000, 0.00000);
	return 1;
}

#define DEATH_WAIT 300 // detik sebelum bisa /death

new Text:DeathRed, bool:DeathRedMade;

stock ShowDeathRed(playerid)
{
	if(!DeathRedMade)
	{
		DeathRed = TextDrawCreate(320.0, -10.0, "_");
		TextDrawAlignment(DeathRed, 2);
		TextDrawLetterSize(DeathRed, 0.0, 52.0);
		TextDrawTextSize(DeathRed, 0.0, 660.0);
		TextDrawUseBox(DeathRed, 1);
		TextDrawBoxColor(DeathRed, 0x90000055); // 55 = transparansi
		DeathRedMade = true;
	}
	TextDrawShowForPlayer(playerid, DeathRed);
	return 1;
}

public OnGameModeInit()
{
	InitCrateSystem();
	new MySQLOpt: option_id = mysql_init_options();

	mysql_set_option(option_id, AUTO_RECONNECT, true);

	g_SQL = mysql_connect(MYSQL_HOST, MYSQL_USER, MYSQL_PASSWORD, MYSQL_DATABASE, option_id);
	Extra_CreateTable();
	if (g_SQL == MYSQL_INVALID_HANDLE || mysql_errno(g_SQL) != 0)
	{
		print("MySQL connection failed. Server is shutting down.");
		SendRconCommand("exit");
		return 1;
	}
	print("MySQL connection is successful.");

	mysql_tquery(g_SQL, "SELECT * FROM `server`", "LoadServer");
	mysql_tquery(g_SQL, "SELECT * FROM `doors`", "LoadDoors");
	mysql_tquery(g_SQL, "SELECT * FROM `familys`", "LoadFamilys");
	mysql_tquery(g_SQL, "SELECT * FROM `houses`", "LoadHouses");
	mysql_tquery(g_SQL, "SELECT * FROM `bisnis`", "LoadBisnis");
	mysql_tquery(g_SQL, "SELECT * FROM `lockers`", "LoadLockers");
	mysql_tquery(g_SQL, "SELECT * FROM `gstations`", "LoadGStations");
	mysql_tquery(g_SQL, "SELECT * FROM `atms`", "LoadATM");
	mysql_tquery(g_SQL, "SELECT * FROM `gates`", "LoadGates");
	mysql_tquery(g_SQL, "SELECT * FROM `vouchers`", "LoadVouchers");
	mysql_tquery(g_SQL, "SELECT * FROM `trees`", "LoadTrees");
	mysql_tquery(g_SQL, "SELECT * FROM `ores`", "LoadOres");
	mysql_tquery(g_SQL, "SELECT * FROM `plants`", "LoadPlants");
	mysql_tquery(g_SQL, "SELECT * FROM `workshop`", "LoadWorkshop");
	mysql_tquery(g_SQL, "SELECT * FROM `speedcameras`", "LoadSpeedCam");
	mysql_tquery(g_SQL, "SELECT * FROM `vending`", "LoadVending");
	mysql_tquery(g_SQL, "SELECT * FROM `actors`", "LoadActor");
	//mysql_tquery(g_SQL, "SELECT * FROM `maps`", "Maps_Load");
	mysql_tquery(g_SQL, "SELECT * FROM `lemari`", "LoadLemari", "");
	mysql_tquery(g_SQL, "SELECT * FROM `tollgate`", "TollGate_Load", "");
	mysql_tquery(g_SQL, "SELECT * FROM `dealership`", "LoadDealer");
	mysql_tquery(g_SQL, "SELECT * FROM `parks`", "LoadPark");
	mysql_tquery(g_SQL, "SELECT * FROM `deer_data`", "LoadDeer");
	mysql_tquery(g_SQL, "SELECT * FROM `flat_marjun`", "LoadFlatMarjun");
	mysql_tquery(g_SQL, "SELECT * FROM `tags` ORDER BY `tagId` ASC LIMIT "#MAX_DYNAMIC_TAGS";", "Tags_Load", "");
	mysql_tquery(g_SQL, "SELECT * FROM `suiteroom`", "SuiteRoom_Loaded");
	mysql_tquery(g_SQL, "SELECT * FROM `furnstore` ORDER BY `id` ASC", "FurnStore_Load");
	mysql_tquery(g_SQL, "SELECT * FROM `furnobject` ORDER BY `id` ASC", "FurnObject_Load");
	mysql_tquery(g_SQL, "SELECT * FROM `flat`", "Flat_Load");
  	mysql_tquery(g_SQL, "SELECT * FROM `flatroom`", "FlatRoom_Load");
	mysql_tquery(g_SQL, "SELECT * FROM `dynamic_rusun`", "Rusun_Load");

	ShowNameTags(1);

	EnableTirePopping(0);

	CreateTextDraw();
	CreateServerPoint();
	CreateJoinLumberPoint();
	CreateJoinTaxiPoint();
	CreateJoinMechPoint();
	CreateJoinMinerPoint();
	CreateJoinProductionPoint();
	CreateJoinTruckPoint();
	CreateJoinCow();
	CreateArmsPoint();
	Drug_CreatePoints();
	CreateJoinFarmerPoint();
	CreateJoinSmugglerPoint();
	CreateJoinBaggagePoint();
	AddFurnStoreObject();
	MappingFlat();
	LoadMappingModshopGarage();
	LoadRobActor();

	LoadMap();
	MappingArpLoad();
	LoadTazerSAPD();
	LoadGym();
	LoadGYMObject();

	new gm[32];
	format(gm, sizeof(gm), "%s", TEXT_GAMEMODE);
	SetGameModeText(gm);
	format(gm, sizeof(gm), "weburl %s", TEXT_WEBURL);
	SendRconCommand(gm);
	format(gm, sizeof(gm), "language %s", TEXT_LANGUAGE);
	SendRconCommand(gm);
	SendRconCommand("mapname San Andreas");
	ManualVehicleEngineAndLights();
	EnableStuntBonusForAll(0);
	AllowInteriorWeapons(1);
	DisableInteriorEnterExits();
	LimitPlayerMarkerRadius(15.0);
	SetNameTagDrawDistance(20.0);
	ShowPlayerMarkers(PLAYER_MARKERS_MODE_OFF);
	SetWorldTime(WorldTime);
	SetWeather(WorldWeather);
	new hour;
	gettime(hour);
	SetWorldTime(hour);
	BlockGarages(.text="NO ENTER");

	new strings[150];
	CreateDynamicPickup(1239, 23, 1496.4080, -1792.4500, 10156.8564, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[City Hall]\n{FFFFFF}/newidcard - create new ID Card\n/newage - Change Birthday\n/sellproperty - Sell you property");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, 1496.4080, -1792.4500, 10156.8564, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // ID Card

	CreateDynamicPickup(1239, 23, -2490.7915,793.5560,35.2206, -1, 6, -1, 50);
	format(strings, sizeof(strings), "[Veh Insurance]\n{FFFFFF}/buyinsu - buy insurance\n/claimpv - claim insurance\n/sellpv - sell vehicle");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, -2490.7915,793.5560,35.2206, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Veh insurance

	CreateDynamicPickup(1239, 23, 1294.1837, -1267.9083, 20.6199, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Sparepart Shop]\n{FFFFFF}/buysparepart\n");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, 1294.1837, -1267.9083, 20.6199, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Veh insurance

	CreateDynamicPickup(1239, 23, 691.7288,-583.5789,16.3359, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[JOB BUILDER]\n{ffffff}Jadilah Pekerja Builder disini\n{7fffd4}/getjob /accept job");
	CreateDynamic3DTextLabel(strings, COLOR_YELLOW, 691.7288,-583.5789,16.3359, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);

    // Modshop Point
	CreateDynamicPickup(1239, 23, 265.0004,29.4925,2.4419, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Modshop Point]\nUse: {FFFF00}/myov\n{FFFFFF}Show Menu Modshop Vehicle");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 265.0004,29.4925,2.4419, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Modshop 1
	//
	format(strings, sizeof(strings), "Press {FFFF00}'H'");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 252.9403,27.8999,2.4548+1.0, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // press garage key

	format(strings, sizeof(strings), "Press {FFFF00}'H'");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 252.9403,21.3702,2.4548+1.0, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // press garage key

	CreateDynamicPickup(1239, 23, 1594.3499, -1629.6509, 13.4358, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Unimpound]\n{FFFFFF}/unimpound - to unimpound vehicle");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, 1594.3499, -1629.6509, 13.4358, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // unimpound

	CreateDynamicPickup(1239, 23, -2578.5625, -1383.2179, 1500.7570, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[License]\n{FFFFFF}/newdrivelicmotor - buat SIM motor\n/renewdrivelicmotor - perpanjang SIM motor");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, -2578.5625, -1383.2179, 1500.7570, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Driving Lic

	CreateDynamicPickup(1239, 23, 1490.2843,1305.6542,1093.296, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[License]\n{FFFFFF}/newdrivelic - create new license car");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, 1490.2843,1305.6542,1093.296, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Driving Lic

	CreateDynamicPickup(1239, 23, 101.9294, 1064.6431, -48.9141, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Plate]\n{FFFFFF}/buyplate - create new plate");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, 101.9294, 1064.6431, -48.9141, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Plate Kota LS

	CreateDynamicPickup(1239, 23, 1689.9171,-1916.9016,13.5441,  -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Claim Starterpack]\n{FFFFFF}/claimsp");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, 1689.9171,-1916.9016,13.5441, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // tags

	CreateDynamicPickup(1239, 23, 85.0160, 1070.5106, -48.9141, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Ticket]\n{FFFFFF}/payticket - to pay ticket");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, 85.0160, 1070.5106, -48.9141, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Ticket Kota Dilimore

	CreateDynamicPickup(1239, 23, -1466.4567, 2600.2031, 19.6310, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Plate]\n{FFFFFF}/buyplate - create new plate");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, -1466.4567, 2600.2031, 19.6310, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Plate Kota Dilimore

	CreateDynamicPickup(1239, 23, -1469.6188, 2600.2039, 19.6310, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Ticket]\n{FFFFFF}/payticket - to pay ticket");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, -1469.6188, 2600.2039, 19.6310, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Ticket Kota Ls

	//BORAX
	Create3DTextLabel("$5.00 / Gram\n{FFFFFF}/prosesborax", COLOR_BLUE, -383.1362, -1040.1832, 58.9145, 10, 0);

	CreateDynamicPickup(1239, 23, 59.6879, 1067.4708, -50.9141, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Arrest Point]\n{FFFFFF}/arrest - arrest wanted player");
	CreateDynamic3DTextLabel(strings, COLOR_BLUE, 59.6879, 1067.4708, -50.9141, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // arrest

	CreateDynamicPickup(1239, 23, 1142.38, -1330.74, 13.62, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Hospital]\n{FFFFFF}/dropinjured");
	CreateDynamic3DTextLabel(strings, COLOR_PINK, 1142.38, -1330.74, 13.62, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // hospital

	CreateDynamicPickup(1239, 23, -2667.4021, 802.2328, 1500.9688, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[BANK]\n{FFFFFF}/newrek - create new rekening");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, -2667.4021, 802.2328, 1500.9688, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // bank

	CreateDynamicPickup(1239, 23, -2679.9041, 806.8085, 1500.9688, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[BANK]\n{FFFFFF}/bank - access rekening");
	CreateDynamic3DTextLabel(strings, COLOR_LBLUE, -2679.9041, 806.8085, 1500.9688, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // bank

	CreateDynamicPickup(1239, 23, -192.3483, 1338.7361, 1500.9823, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[IKLAN]\n{FFFFFF}/ads - public ads");
	CreateDynamic3DTextLabel(strings, COLOR_ORANGE2, -192.3483, 1338.7361, 1500.9823, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // iklan

	CreateDynamicPickup(1241, 23, -1775.2911, -1994.0675, 1500.7853, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[MYRICOUS PRODUCTION]\n{FFFFFF}/mix");
	CreateDynamic3DTextLabel(strings, COLOR_ORANGE2, -1775.2911, -1994.0675, 1500.7853, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // racik obat

	CreateDynamicPickup(1239, 23, -427.3773, -392.3799, 16.5802, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[Exchange Money]\n{FFFFFF}/washmoney");
	CreateDynamic3DTextLabel(strings, COLOR_ORANGE2, -427.3773, -392.3799, 16.5802, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // pencucian uang haram

	CreateDynamicPickup(1239, 23, 313.0279, 1147.0638, 8.5859, -1, -1, -1, 50);
	format(strings, sizeof(strings), "[ Milk Production ]\n{FFFFFF}/dairy");
	CreateDynamic3DTextLabel(strings, COLOR_ORANGE2, 313.0279, 1147.0638, 8.5859, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // racik obat

	CreateDynamicPickup(1239, 23, 1646.6549, -1649.3608, 0.6324, -1, -1, -1, 50);
	format(strings, sizeof(strings), "Police Departement\nUse command {FFFF00}'/spawn'{ffffff} - for spawn vehicle Faction.\n{3BBD44}'/despawn'{ffffff} - for despawn this vehicle.");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 1646.6549, -1649.3608, 0.6324, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // pencucian uang haram

	CreateDynamicPickup(1239, 23, 1405.6246, -1774.1731, 13.5469, -1, -1, -1, 50);
	format(strings, sizeof(strings), "Govermant\nUse command {FFFF00}'/spawn'{ffffff} - for spawn vehicle Faction.\n{3BBD44}'/despawn'{ffffff} - for despawn this vehicle.");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 1405.6246, -1774.1731, 13.5469, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // pencucian uang haram

	CreateDynamicPickup(1239, 23, 1136.4114, -1311.9768, 13.5808, -1, -1, -1, 50);
	format(strings, sizeof(strings), "San Andreas Medical Departement\nUse command {FFFF00}'/spawn'{ffffff} - for spawn vehicle Faction.\n{3BBD44}'/despawn'{ffffff} - for despawn this vehicle.");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 1136.4114, -1311.9768, 13.5808, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // pencucian uang haram

	CreateDynamicPickup(1239, 23, 736.1498, -1338.3966, 13.8414, -1, -1, -1, 50);
	format(strings, sizeof(strings), "Goverment Service\nUse command {FFFF00}'/spawn'{ffffff} - for spawn vehicle Faction.\n{3BBD44}'/despawn'{ffffff} - for despawn this vehicle.");
	CreateDynamic3DTextLabel(strings, COLOR_WHITE, 736.1498, -1338.3966, 13.8414, 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // pencucian uang haram

	//Crate Component
	CreateDynamicPickup(1271, 23, 324.4113,905.0868,21.5862, -1);
	format(strings, sizeof(strings), "== [Component crate] ==\n"WHITE_E"Use "YELLOW_E"'/getcrate' "WHITE_E"to pickup crate");
	CreateDynamic3DTextLabel(strings, COLOR_ARWIN, 324.4113,905.0868,21.5862, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Plate

	//Crate unload Component
	CreateDynamicPickup(1271, 23, 797.7953,-616.8799,16.3359, -1);
	format(strings, sizeof(strings), "== [Component crate] ==\n"WHITE_E"Use "YELLOW_E"'/unloadcrate' "WHITE_E"to unload crate");
	CreateDynamic3DTextLabel(strings, COLOR_ARWIN, 797.7953,-616.8799,16.3359, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Plate

	//Crate UnLoad Component
	CreateDynamicPickup(1271, 23, 797.7953,-616.8799,16.3359, -1);
	format(strings, sizeof(strings), "{00FFFF}Component Dropoff\n"WHITE_E"Use "YELLOW_E"'/unloadcrate' "WHITE_E"to unload crate");
	CreateDynamic3DTextLabel(strings, COLOR_ARWIN, 797.7953,-616.8799,16.3359, 3.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); // Plate

	SAGSLobbyBtn[0] = CreateButton(-2688.83, 808.989, 1501.67, 180.0000);//Bank
	SAGSLobbyBtn[1] = CreateButton(-2691.719238, 807.353333, 1501.422241, 0.000000); //Bank
	SAGSLobbyBtn[2] = CreateButton(-2067.57, 2692.6, 1501.75, 90.0000);
	SAGSLobbyBtn[3] = CreateButton(-2067.81, 2692.64, 1501.64, -90.0000);
	SAGSLobbyBtn[4] = CreateButton(-2062.34, 2695.24, 1501.72, -90.0000);
	SAGSLobbyBtn[5] = CreateButton(-2062.09, 2695.21, 1501.7, 90.0000);
	SAGSLobbyBtn[6] = CreateButton(-2062.33, 2706.59, 1501.71, -90.0000);
	SAGSLobbyBtn[7] = CreateButton(-2062.08, 2706.69, 1501.73, 90.0000);
	SAGSLobbyDoor[0] = CreateDynamicObject(1569, -2689.33, 807.425, 1499.95, 0.000000, 0.000000, -179.877, -1, -1, -1, 300.00, 300.00);//Bank
	SAGSLobbyDoor[1] = CreateDynamicObject(1569, -2067.72, 2694.67, 1499.96, 0.000000, 0.000000, -89.6241, -1, -1, -1, 300.00, 300.00);
	SAGSLobbyDoor[2] = CreateDynamicObject(1569, -2062.2, 2693.16, 1499.98, 0.000000, 0.000000, 89.9741, -1, -1, -1, 300.00, 300.00);
	SAGSLobbyDoor[3] = CreateDynamicObject(1569, -2062.22, 2704.74, 1499.96, 0.000000, 0.000000, 90.2693, -1, -1, -1, 300.00, 300.00);

	SAMCLobbyBtn[0] = CreateButton(-1786.67, -1999.45, 1501.55, 90.0000);
	SAMCLobbyBtn[1] = CreateButton(-1786.89, -1999.48, 1501.56, -90.0000);
	SAMCLobbyBtn[2] = CreateButton(-1773.67, -1994.98, 1501.57, 180.0000);
	SAMCLobbyBtn[3] = CreateButton(-1773.71, -1995.25, 1501.56, 0.0000);
	SAMCLobbyBtn[4] = CreateButton(-1758.02, -1999.46, 1501.56, -90.0000);
	SAMCLobbyBtn[5] = CreateButton(-1757.81, -1999.46, 1501.57, 90.0000);
	SAMCLobbyDoor[0] = CreateDynamicObject(1569, -1786.8, -1997.48, 1499.77, 0.000000, 0.000000, -90.4041, -1, -1, -1, 300.00, 300.00);
	SAMCLobbyDoor[1] = CreateDynamicObject(1569, -1771.77, -1995.14, 1499.77, 0.000000, 0.000000, -179.415, -1, -1, -1, 300.00, 300.00);
	SAMCLobbyDoor[2] = CreateDynamicObject(1569, -1757.91, -1997.48, 1499.76, 0.000000, 0.000000, -91.6195, -1, -1, -1, 300.00, 300.00);

	GrenzoneRS = GangZoneCreate(1176, -1390.5, 1266, -1285.5);
	GrenzoneSana = GangZoneCreate(621, -1392.5, 793, -1321.5);
	GrenzoneSapd = GangZoneCreate(1426, -1750.5, 1541, -1582.5);
	GrenzoneInsu = GangZoneCreate(1751, -1728.5, 1813, -1609.5);
	GrenzoneSwep = GangZoneCreate(1188, -1849.5, 1293, -1714.5);
	GrenzoneAir = GangZoneCreate(1575, -2320.5, 1807, -2246.5);
	GrenzoneSt = GangZoneCreate(1688, -1944.5, 1819, -1842.5);

	//-----[ Sidejob Vehicle ]-----
	AddBusVehicle();
	AddForVehicle();
	AddMowerVehicle();
	//-----[ Rob Actor ]-----
	Loadrobactor();
	//-----[ Job Vehicle ]-----
	AddBaggageVehicle();
	//-----[ DMV ]-----
	AddDmvVehicle();

	LoadPointHunt();

	for (new i; i < sizeof(ColorList); i++)
	{
    	format(color_string, sizeof(color_string), "%s{%06x}%03d %s", color_string, ColorList[i] >>> 8, i, ((i+1) % 16 == 0) ? ("\n") : (""));
    }
    for (new i; i < sizeof(FontNames); i++)
	{
        format(object_font, sizeof(object_font), "%s%s\n", object_font, FontNames[i]);
    }
	printf("[Objects]: %d Loaded.", CountDynamicObjects());
	return 1;
}

public OnGameModeExit()
{
	new count = 0, count1 = 0;
	foreach(new gsid : GStation)
	{
		if(Iter_Contains(GStation, gsid))
		{
			count++;
			GStation_Save(gsid);
		}
	}
	printf("[Gas Station]: %d Saved.", count);

	foreach(new pid : Plants)
	{
		if(Iter_Contains(Plants, pid))
		{
			count1++;
			Plant_Save(pid);
		}
	}
	printf("[Farmer Plants]: %d Saved.", count1);
	for (new i = 0, j = GetPlayerPoolSize(); i <= j; i++)
	{
		if (IsPlayerConnected(i))
		{
			OnPlayerDisconnect(i, 1);
		}
	}
	UnloadTazerSAPD();
	//Audio_DestroyTCPServer();
	mysql_close(g_SQL);
	return 1;
}

//modshop
forward splits(const strsrc[], strdest[][], delimiter);
public splits(const strsrc[], strdest[][], delimiter)
{
	new i, li;
	new aNum;
	new len;
	while(i <= strlen(strsrc)){
		if(strsrc[i]==delimiter || i==strlen(strsrc)){
			len = strmid(strdest[aNum], strsrc, li, i, 128);
			strdest[aNum][len] = 0;
			li = i+1;
			aNum++;
		}
		i++;
	}
	return 1;
}

public OnPlayerPressButton(playerid, buttonid)
{
	if(buttonid == SAGSLobbyBtn[0] || buttonid == SAGSLobbyBtn[1])
	{
	    if(pData[playerid][pFaction] == 2)
	    {
	        MoveDynamicObject(SAGSLobbyDoor[0], -2687.77, 807.428, 1499.95, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAGSLobbyDoorClose", 5000, 0);
	    }
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAGSLobbyBtn[2] || buttonid == SAGSLobbyBtn[3])
	{
	    if(pData[playerid][pFaction] == 2)
	    {
	        MoveDynamicObject(SAGSLobbyDoor[1], -2067.73, 2696.24, 1499.96, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAGSLobbyDoorClose", 5000, 0);
	    }
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAGSLobbyBtn[4] || buttonid == SAGSLobbyBtn[5])
	{
	    if(pData[playerid][pFaction] == 2)
	    {
	        MoveDynamicObject(SAGSLobbyDoor[2], -2062.2, 2691.63, 1499.98, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAGSLobbyDoorClose", 5000, 0);
	    }
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAGSLobbyBtn[6] || buttonid == SAGSLobbyBtn[7])
	{
	    if(pData[playerid][pFaction] == 2)
	    {
	        MoveDynamicObject(SAGSLobbyDoor[3], -2062.21, 2703.22, 1499.96, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAGSLobbyDoorClose", 5000, 0);
	    }
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAMCLobbyBtn[0] || buttonid == SAMCLobbyBtn[1])
	{
		if(pData[playerid][pFaction] == 3)
		{
			MoveDynamicObject(SAMCLobbyDoor[0], -1786.79, -1995.97, 1499.77, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAMCLobbyDoorClose", 5000, 0);
		}
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAMCLobbyBtn[2] || buttonid == SAMCLobbyBtn[3])
	{
		if(pData[playerid][pFaction] == 3)
		{
			MoveDynamicObject(SAMCLobbyDoor[1], -1770.25, -1995.13, 1499.77, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAMCLobbyDoorClose", 5000, 0);
		}
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	if(buttonid == SAMCLobbyBtn[4] || buttonid == SAMCLobbyBtn[5])
	{
		if(pData[playerid][pFaction] == 3)
		{
			MoveDynamicObject(SAMCLobbyDoor[2], -1757.87, -1995.95, 1499.76, 3, -1000.0, -1000.0, -1000.0);
			SetTimer("SAMCLobbyDoorClose", 5000, 0);
		}
		else
	    {
	        Error(playerid, "Acces Danied.");
			return 1;
		}
	}
	return 1;
}

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    return 1;
}

stock RegisterVehicle(playerid, vehicleid)
{
    vJInfo[vehicleid][Owned] = 1, vJInfo[vehicleid][Locked] = 0;
    pJInfo[playerid][jpID] = vehicleid;
    vJInfo[vehicleid][jvID] = vehicleid;

    new string[98];
    format(string, sizeof(string), "[INFO] You're now the owner of Journey ID '%d'", pJInfo[playerid][jpID]);
    SendClientMessage(playerid, COLOR_WHITE, string);
}

stock anticarjacking(playerid)
{
	pData[playerid][pFreeze] = 0;
	TogglePlayerControllable(playerid, 1);
	SetPlayerInterior(playerid, 0);
	SetPlayerVirtualWorld(playerid, 0);
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	SetPVarInt(playerid, "LastVehicleID", vehicleid);
	if(ispassenger == 0 && GetVehicleDriver(vehicleid) != INVALID_PLAYER_ID)
	{
        new Float: x, Float: y, Float: z;

		GetPlayerPos(playerid, x, y, z);
		SetPlayerPos(playerid, x, y, z + 2.0);
		PlayerPlaySound(playerid, 1130, 0.0, 0.0, 0.0);
		new String[1280];
		format(String, sizeof String, "~r~DILARANG CJ..!!", GetVehicleName(vehicleid));
		GameTextForPlayer(playerid, String, 4000, 5);
		TogglePlayerControllable(playerid, 1);
		SetPlayerInterior(playerid, 0);
		SetPlayerVirtualWorld(playerid, 0);
		if(IsPlayerInAnyVehicle(playerid))
		{
			RemovePlayerFromVehicle(playerid);
		}
		SetTimerEx("anticarjacking", 3000, false, "d", playerid);
		return 0;
	}
	pData[playerid][pLastCar] = vehicleid;
	new engine, lights, alarm, doors, bonnet, boot, objective;

	if(!ispassenger)
	{
		foreach(new vehid : FVehicle)
		{
			if(FactionVehicle[vehid][fVehicle] == vehicleid )
			{
				if(FactionVehicle[vehid][fVehicleFaction] != pData[playerid][pFaction] && !pData[playerid][pCuffed])
				{
					new Float:x, Float:y, Float:z;
					GetPlayerPos(playerid, x, y, z);
					SetPlayerPos(playerid, x, y, z);
					Error(playerid, "You're not member of this faction!");
					return 1;
				}
			}
		}
		if(IsABaggageVeh(vehicleid))
		{
			if(pData[playerid][pJob] != 10 && pData[playerid][pJob2] != 10)
			{
				RemovePlayerFromVehicle(playerid);
				new Float:slx, Float:sly, Float:slz;
				GetPlayerPos(playerid, slx, sly, slz);
				SetPlayerPos(playerid, slx, sly, slz);
                Error(playerid, "Kamu tidak bekerja sebagai Baggage Airport");
			}
		}
		if(IsACourierVeh(vehicleid) && CourierJob[playerid])
		{
			GetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, objective);
			SetVehicleParamsEx(vehicleid, engine, lights, alarm, doors, bonnet, boot, 0); // ONLY the engine param was changed to VEHICLE_PARAMS_ON (1)
			for(new i = 0; i < 2; i++)
			{
				TextDrawShowForPlayer(playerid, PlayerCrateTD);
				PlayerTextDrawShow(playerid, PlayerCrate[playerid][i]);
			}
			new String2[212];
			format(String2,sizeof(String2),"Deliveries~n~%d/10", CourierCount[playerid]);
			PlayerTextDrawSetString(playerid, PlayerCrate[playerid][1], String2);
			return 1;
		}
	}
	return 1;
}

public OnPlayerText(playerid, text[])
{
	if (text[0] == '\0') return 0; // Periksa apakah string kosong
	if(!gAfkCode[playerid]) gIdleTime[playerid] = 0;

	new str[256]; // Pastikan buffer cukup besar
	format(str, sizeof(str), "[CHAT] %s: %s", GetRPName(playerid), text);

	LogServer("Chat", str); // Log ke file
	printf("%s", str);      // Tampilkan ke konsol

	if(pData[playerid][pSpawned] == 0 && pData[playerid][IsLoggedIn] == false)
	{
	    Error(playerid, "You must be spawned or logged in to use chat.");
	    return 0;
	}

	if(pData[playerid][pInjured] != 0)
	{
		Error(playerid, "Tidak Dapat Menggunakan Saat Ini Gunakan /l.");
		return 0;
	}

	//-----[ Auto RP ]-----
	if(!strcmp(text, "rpgun", true) || !strcmp(text, "gunrp", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s lepaskan senjatanya dari sabuk dan siap untuk menembak kapan saja.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpcrash", true) || !strcmp(text, "crashrp", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s kaget setelah kecelakaan.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpfish", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memancing dengan kedua tangannya.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpfall", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s jatuh dan merasakan sakit.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpmad", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s merasa kesal dan ingin mengeluarkan amarah.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rprob", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s menggeledah sesuatu dan siap untuk merampok.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpcj", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s mencuri kendaraan seseorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpwar", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s berperang dengan sesorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpdie", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s pingsan dan tidak sadarkan diri.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpfixmeka", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memperbaiki mesin kendaraan.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpcheckmeka", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memeriksa kondisi kendaraan.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpfight", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s ribut dan memukul seseorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpcry", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s sedang bersedih dan menangis.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rprun", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s berlari dan kabur.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpfear", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s merasa ketakutan.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpdropgun", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s meletakkan senjata kebawah.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rptakegun", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s mengamnbil senjata.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpgivegun", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memberikan kendaraan kepada seseorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpshy", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s merasa malu.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpnusuk", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s menusuk dan membunuh seseorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpharvest", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memanen tanaman.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rplockhouse", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s sedang mengunci rumah.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rplockcar", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s sedang mengunci kendaraan.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpnodong", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s memulai menodong seseorang.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpeat", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s makan makanan yang ia beli.", ReturnName(playerid));
		return 0;
	}
	if(!strcmp(text, "rpdrink", true))
	{
		SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s meminum minuman yang ia beli.", ReturnName(playerid));
		return 0;
	}
	if(text[0] == '@')
	{
		if(pData[playerid][pSMS] != 0)
		{
			if(pData[playerid][pPhoneCredit] < 1)
			{
				Error(playerid, "Anda tidak memiliki Credit!");
				return 0;
			}
			if(pData[playerid][pInjured] != 0)
			{
				Error(playerid, "Tidak dapat melakukan saat ini.");
				return 0;
			}
			new tmp[512];
			foreach(new ii : Player)
			{
				if(text[1] == ' ')
				{
			 		format(tmp, sizeof(tmp), "%s", text[2]);
				}
				else
				{
				    format(tmp, sizeof(tmp), "%s", text[1]);
				}
				if(pData[ii][pPhone] == pData[playerid][pSMS])
				{
					if(ii == INVALID_PLAYER_ID || !IsPlayerConnected(ii))
					{
						Error(playerid, "Nomor ini tidak aktif!");
						return 0;
					}
					SendClientMessageEx(playerid, COLOR_YELLOW, "[SMS to %d]"WHITE_E" %s", pData[playerid][pSMS], tmp);
					SendClientMessageEx(ii, COLOR_YELLOW, "[SMS from %d]"WHITE_E" %s", pData[playerid][pPhone], tmp);
					PlayerPlaySound(ii, 6003, 0,0,0);
					pData[ii][pSMS] = pData[playerid][pPhone];

					pData[playerid][pPhoneCredit] -= 1;
					return 0;
				}
			}
		}
	}
	if(pData[playerid][pCall] != INVALID_PLAYER_ID)
	{
		// Anti-Caps
		if(GetPVarType(playerid, "Caps"))
			UpperToLower(text);
		new lstr[1024];
		format(lstr, sizeof(lstr), "[CellPhone] %s says: %s", ReturnName(playerid), text);
		ProxDetector(10, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
		SetPlayerChatBubble(playerid, text, COLOR_WHITE, 10.0, 3000);
		SendClientMessageEx(pData[playerid][pCall], COLOR_YELLOW, "[CELLPHONE] "WHITE_E"%s.", text);
		return 0;
	}
	else
	{
		// Anti-Caps
		if(GetPVarType(playerid, "Caps"))
			UpperToLower(text);
		new lstr[1024];
		if(pData[playerid][pAdminDuty] == 0 && pData[playerid][pAccent] == 0)
		{
			format(lstr, sizeof(lstr), "%s says: %s", ReturnName(playerid), text);
			ProxDetector(25, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
			SetPlayerChatBubble(playerid, text, COLOR_WHITE, 10.0, 3000);
		}
		else if(pData[playerid][pAdminDuty] == 1)
		{
			format(lstr, sizeof(lstr), ""RED_E"%s "WHITE_E": (( %s ))", pData[playerid][pAdminname], text);
			ProxDetector(40, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
		}
		else if(pData[playerid][pAccent] > 0)
		{
			format(lstr, sizeof(lstr), "%s says: (%s accent) %s", ReturnName(playerid), GetAccentName(playerid), text);
			ProxDetector(25, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
		}
		else if(IsPlayerInRangeOfPoint(playerid, 50, 2184.32, -1023.32, 1018.68))
		{
			if(pData[playerid][pAdmin] < 1)
			{
				format(lstr, sizeof(lstr), "[OOC ZONE] %s: (( %s ))", ReturnName(playerid), text);
				ProxDetector(40, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
			}
			else if(pData[playerid][pAdmin] > 1 || pData[playerid][pHelper] > 1)
			{
				format(lstr, sizeof(lstr), "[OOC ZONE] %s: %s", pData[playerid][pAdminname], text);
				ProxDetector(40, playerid, lstr, 0xE6E6E6E6, 0xC8C8C8C8, 0xAAAAAAAA, 0x8C8C8C8C, 0x6E6E6E6E);
			}
		}
		return 0;
	}
}

public OnPlayerCommandPerformed(playerid, cmd[], params[], result, flags)
{
    if (result == -1)
    {
        SendClientMessageEx(playerid, COLOR_GREY, "ERROR:""Command! doesn't exists, use '/help'");
        return 0;
    }
    return 1;
}

public OnPlayerCommandReceived(playerid, cmd[], params[], flags)
{
	if(!gAfkCode[playerid]) gIdleTime[playerid] = 0;
	return 1;
}

public OnPlayerConnect(playerid)
{
	Extra_Reset(playerid);
	new PlayerIP[16];
	g_MysqlRaceCheck[playerid]++;
	IsAtEvent[playerid] = 0;
	takingselfie[playerid] = 0;
	pData[playerid][pDriveLicApp] = 0;
	pData[playerid][pJetpack] = 0;
	pData[playerid][pLastUpdate] = 0;
	pData[playerid][pArmorTime] = 0;
	pData[playerid][pMarkTemp] = 0;
	//Anim
	pData[playerid][pLoopAnim] = 0;
	//Rob
	pData[playerid][pLastChop] = 0;
	//Pengganti IsValidTimer
	pData[playerid][pProductingStatus] = 0;
	pData[playerid][pCookingStatus] = 0;
	pData[playerid][pStatusMilking] = 0;
	pData[playerid][pStatusDairy] = 0;
	pData[playerid][pMechanicStatus] = 0;
	pData[playerid][pActivityStatus] = 0;
	pData[playerid][pArmsDealerStatus] = 0;
	pData[playerid][pForklifterLoadStatus] = 0;
	pData[playerid][pForklifterUnLoadStatus] = 0;
	pData[playerid][pFillStatus] = 0;

	ResetVariables(playerid);
	RemoveMappingGreenland(playerid);
	RemoveMappingArp(playerid);
	RemoveMappingModshopGarage(playerid);
	CreatePlayerTextDraws(playerid);
	LoadTdSpec(playerid);

	SetPlayerMapIcon(playerid, 12, -77.3555,-1136.6737,1.0781, 51 , 0, MAPICON_LOCAL); // ICON TRUCKER

	GetPlayerName(playerid, pData[playerid][pUCP], MAX_PLAYER_NAME);
	GetPlayerIp(playerid, PlayerIP, sizeof(PlayerIP));
	pData[playerid][pIP] = PlayerIP;
	pData[playerid][pID] = playerid;
	InterpolateCameraPos(playerid, 1429.946655, -1597.120483, 41, 2098.130615, -1775.991210, 41.111639, 50000);
	InterpolateCameraLookAt(playerid, 247.605590, -1841.989990, 39.802570, 817.645996, -1645.395751, 29.292520, 15000);

	SetTimerEx("SafeLogin", 1000, 0, "i", playerid);

	//Prose Load Data
	new query[103];
	mysql_format(g_SQL, query, sizeof query, "SELECT * FROM `playerucp` WHERE `ucp` = '%e' LIMIT 1", pData[playerid][pUCP]);
	mysql_pquery(g_SQL, query, "OnPlayerDataLoaded", "dd", playerid, g_MysqlRaceCheck[playerid]);

	SetPlayerColor(playerid, COLOR_WHITE);


	pData[playerid][activitybar] = CreatePlayerProgressBar(playerid, 273.500000, 157.333541, 88.000000, 8.000000, 5930683, 100, 0);

	//HBE textdraw Modern
	/*pData[playerid][damagebar] = CreatePlayerProgressBar(playerid, 569.000000, 320.000000, 70.500000, 5.500000, -2016478465, 1000.0, 0);
	pData[playerid][fuelbar] = CreatePlayerProgressBar(playerid, 569.000000, 309.000000, 70.500000, 5.500000, -2016478465, 1000.0, 0);

	pData[playerid][hungrybar] = CreatePlayerProgressBar(playerid, 578.000000, 363.000000, 62.000000, 10.000000, -2686721, 100.0, 0);
	pData[playerid][energybar] = CreatePlayerProgressBar(playerid, 578.000000, 386.000000, 62.000000, 10.000000, -2686721, 100.0, 0);
	pData[playerid][bladdybar] = CreatePlayerProgressBar(playerid, 578.000000, 407.000000, 62.000000, 10.000000, -2686721, 100.0, 0);*/

    // Progges Mancing
    ProgrestMancing[playerid] = CreatePlayerProgressBar(playerid, 175.000000, 361.000000, 100.000000, 10.000000, 852308735, 100.000000, BAR_DIRECTION_RIGHT);

	// Hbe Simple v2
	pData[playerid][HungerHUDBAR] = CreatePlayerProgressBar(playerid, 566.000000, 389.000000, 58.000000, 2.000000, 16711935, 100.000000, 0);
	pData[playerid][ThirstHUDBAR] = CreatePlayerProgressBar(playerid, 566.000000, 410.000000, 58.000000, 2.000000, 16711935, 100.000000, 0);
	pData[playerid][PissHUDBAR] = CreatePlayerProgressBar(playerid, 566.000000, 430.000000, 58.000000, 2.000000, 16711935, 100.000000, 0);
	pData[playerid][FueelHud] = CreatePlayerProgressBar(playerid, 514.000000, 379.000000, 63.500000, 3.500000, 9109759, 100.000000, 0);

	//HBE textdraw Simple
	pData[playerid][spdamagebar] = CreatePlayerProgressBar(playerid, 544.000000, 432.000000, 90.500000, 4.000000, -1, 1000.0, 0);
	pData[playerid][spfuelbar] = CreatePlayerProgressBar(playerid, 544.000000, 423.000000, 90.500000, 4.000000, -1, 1000.0, 0);

	pData[playerid][sphungrybar] = CreatePlayerProgressBar(playerid, 57.000000, 274.000000, 53.500000, 5.500000, -1, 100.0, 0);
	pData[playerid][spenergybar] = CreatePlayerProgressBar(playerid, 57.000000, 288.000000, 53.500000, 5.500000, -1, 100.0, 0);
	pData[playerid][spbladdybar] = CreatePlayerProgressBar(playerid, 57.000000, 302.000000, 53.500000, 5.500000, -1, 100.0, 0);

	pData[playerid][pInjuredLabel] = CreateDynamic3DTextLabel("", COLOR_ORANGE, 0.0, 0.0, -0.3, 10, .attachedplayer = playerid, .testlos = 1);

    if(pData[playerid][pHead] < 0) return pData[playerid][pHead] = 20;

    if(pData[playerid][pPerut] < 0) return pData[playerid][pPerut] = 20;

    if(pData[playerid][pRFoot] < 0) return pData[playerid][pRFoot] = 20;

    if(pData[playerid][pLFoot] < 0) return pData[playerid][pLFoot] = 20;

    if(pData[playerid][pLHand] < 0) return pData[playerid][pLHand] = 20;

    if(pData[playerid][pRHand] < 0) return pData[playerid][pRHand] = 20;

	// Greenzone
	GangZoneShowForPlayer(playerid, GrenzoneSt, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneAir, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneInsu, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneRS, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneSana, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneSapd, 0x00FF0080);
	GangZoneShowForPlayer(playerid, GrenzoneSwep, 0x00FF0080);
	return 1;
}

/*forward AutoSaveStats(playerid);
public AutoSaveStats(playerid)
{
	UpdatePlayerData(playerid);
}*/

public OnPlayerDisconnect(playerid, reason)
{
	Extra_Save(playerid);
	Extra_Reset(playerid);
	Job_Release(playerid);
    if (playerid < 0 || playerid >= MAX_PLAYERS) return 1;

    // Set ulang nama dan status
    SetPlayerName(playerid, pData[playerid][pUCP]);
	UpdatePlayerData(playerid);
    WeaponTick[playerid] = 0;
    EditingWeapon[playerid] = 0;

    // Reset status produksi
    pData[playerid][pProductingStatus]       = 0;
    pData[playerid][pCookingStatus]          = 0;
    pData[playerid][pStatusMilking]          = 0;
    pData[playerid][pStatusDairy]            = 0;
    pData[playerid][pMechanicStatus]         = 0;
    pData[playerid][pActivityStatus]         = 0;
    pData[playerid][pArmsDealerStatus]       = 0;
    pData[playerid][pForklifterLoadStatus]   = 0;
    pData[playerid][pForklifterUnLoadStatus] = 0;
    pData[playerid][pFillStatus]             = 0;

    Delete3DTextLabel(gPlayerLabel[playerid]);
    Delete3DTextLabel(TaxiLabel[playerid]);
    DestroyDynamic3DTextLabel(pData[playerid][pInjuredLabel]);

    pData[playerid][pDriveLicApp] = 0;
    pData[playerid][pSpawnList]   = 0;
    takingselfie[playerid]        = 0;

    // Lepas dari kendaraan jika masih berada
    if (IsPlayerInAnyVehicle(playerid))
    {
        RemovePlayerFromVehicle(playerid);
    }

    // Hapus baggage dan destroy trailer jika ada
    for (new i = 0; i < 10; i++)
    {
        if (MyBaggage[playerid][i])
        {
            MyBaggage[playerid][i] = false;
            DialogBaggage[i]       = false;

            if (IsValidVehicle(pData[playerid][pTrailerBaggage]))
            {
                DestroyVehicle(pData[playerid][pTrailerBaggage]);
                pData[playerid][pTrailerBaggage] = INVALID_VEHICLE_ID;
            }
        }
    }

    g_MysqlRaceCheck[playerid]++;

    RemovePlayerVehicle(playerid);
    Report_Clear(playerid);
    Ask_Clear(playerid);
    Player_ResetMining(playerid);
    Player_ResetCutting(playerid);
    Player_RemoveLumber(playerid);
    Player_ResetHarvest(playerid);
    Player_ResetDamageLog(playerid);
    KillTazerTimer(playerid);

    if (IsValidVehicle(pData[playerid][pTrailer]))
    {
        DestroyVehicle(pData[playerid][pTrailer]);
    }
    pData[playerid][pTrailer] = INVALID_VEHICLE_ID;

    // Proses event tim jika berlaku
    if (IsAtEvent[playerid])
    {
        if (EventStarted)
        {
            if (GetPlayerTeam(playerid) == 1) RedTeam--;
            else if (GetPlayerTeam(playerid) == 2) BlueTeam--;

            foreach (new ii : Player)
            {
                if (!IsPlayerConnected(ii)) continue;

                if (GetPlayerTeam(ii) != GetPlayerTeam(playerid))
                {
                    GivePlayerMoneyEx(ii, EventPrize);
                    Servers(ii, "Selamat, Tim Anda memenangkan Event, hadiah %s per orang", FormatMoney(EventPrize));
                }
                else
                {
                    Servers(ii, "Tim Anda kalah, coba lagi nanti.");
                }

                SetPlayerPos(ii, pData[ii][pPosX], pData[ii][pPosY], pData[ii][pPosZ]);
                pData[ii][pHospital] = 0;
                ClearAnimations(ii);
            }
        }

        SetPlayerTeam(playerid, 0);
        IsAtEvent[playerid]         = 0;
        pData[playerid][pInjured]   = 0;
        pData[playerid][pSpawned]   = 1;
        UpdateDynamic3DTextLabelText(pData[playerid][pInjuredLabel], COLOR_ORANGE, "");
    }

    // Bersihkan dynamic labels / objects lainnya
    if (IsValidDynamic3DTextLabel(pData[playerid][pAdoTag]))
    {
        DestroyDynamic3DTextLabel(pData[playerid][pAdoTag]);
    }
    if (IsValidDynamic3DTextLabel(pData[playerid][pBTag]))
    {
        DestroyDynamic3DTextLabel(pData[playerid][pBTag]);
    }
    if (IsValidDynamicObject(pData[playerid][pFlare]))
    {
        DestroyDynamicObject(pData[playerid][pFlare]);
        pData[playerid][pFlare] = INVALID_OBJECT_ID;
    }
    if (pData[playerid][pMaskOn])
    {
        DestroyDynamic3DTextLabel(pData[playerid][pMaskLabel]);
        pData[playerid][pMaskOn] = 0;
    }

    pData[playerid][pAdoActive] = false;

    // Kill login timer jika masih aktif
    if (pData[playerid][LoginTimer])
    {
        KillTimer(pData[playerid][LoginTimer]);
        pData[playerid][LoginTimer] = 0;
    }

    // Tandai player tidak login
    pData[playerid][IsLoggedIn] = false;

    // Simpan posisi akhir
    new Float:x, Float:y, Float:z;
    GetPlayerPos(playerid, x, y, z);

    SedangHauling[playerid] = 0;

    // Jika hauling aktif, hapus trailer hauling
    if (playerid >= 0 && playerid < MAX_PLAYERS)
    {
        for (new i = 0; i < 10; i++)
        {
            if (DialogSaya[playerid][i])
            {
                if (IsASweeperVeh(GetPlayerVehicleID(playerid)))
                {
                    DialogSweeper[i] = false;
                    SetVehicleToRespawn(GetPlayerVehicleID(playerid));
                }

                DialogSaya[playerid][i]  = false;
                DialogHauling[i]         = false;
                DestroyVehicle(TrailerHauling[playerid]);
                TrailerHauling[playerid] = INVALID_VEHICLE_ID;
            }
        }
    }

    // Hapus courier vehicle apabila ada
    if (IsACourierVeh(GetPlayerVehicleID(playerid)) && CourierJob[playerid])
    {
        SetVehicleToRespawn(GetPlayerVehicleID(playerid));
    }

    // Informasikan ke pemain di sekitar
    foreach (new ii : Player)
    {
        if (!IsPlayerConnected(ii)) continue;

        if (IsPlayerInRangeOfPoint(ii, 40.0, x, y, z))
        {
            switch (reason)
            {
                case 0: SendClientMessageEx(ii, ARWIN, "SERVER: %s disconnected (FC/Crash/Timeout)", pData[playerid][pName]);
                case 1: SendClientMessageEx(ii, ARWIN, "SERVER: %s disconnected (Quit)", pData[playerid][pName]);
                case 2: SendClientMessageEx(ii, ARWIN, "SERVER: %s disconnected (Kick/Ban)", pData[playerid][pName]);
            }
        }
    }

    // Lakukan logging kendaraan faction
    foreach (new fvehicle : FVehicle)
    {
        if (FactionVehicle[fvehicle][fVehicle] == GetPlayerVehicleID(playerid))
        {
            GetVehicleHealth(FactionVehicle[fvehicle][fVehicle], FactionVehicle[fvehicle][fVehicleHealth]);
            FactionVehicle[fvehicle][fVehicleFuel] = GetVehicleFuel(FactionVehicle[fvehicle][fVehicle]);
            GetVehiclePos(
                FactionVehicle[fvehicle][fVehicle],
                FactionVehicle[fvehicle][fVehiclePos][0],
                FactionVehicle[fvehicle][fVehiclePos][1],
                FactionVehicle[fvehicle][fVehiclePos][2]
            );
            GetVehicleZAngle(FactionVehicle[fvehicle][fVehicle], FactionVehicle[fvehicle][fVehiclePos][3]);
        }
    }
    return 1;
}

public OnPlayerSpawn(playerid)
{
	SetPlayerInterior(playerid, pData[playerid][pInt]);
	SetPlayerVirtualWorld(playerid, pData[playerid][pWorld]);
	SetPlayerPos(playerid, pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ]);
	SetPlayerFacingAngle(playerid, pData[playerid][pPosA]);
	SetCameraBehindPlayer(playerid);
	TogglePlayerControllable(playerid, 0);
	SetPlayerSpawn(playerid);
	LoadAnims(playerid);

	SetPlayerSkillLevel(playerid, WEAPON_COLT45, 1);
	SetPlayerSkillLevel(playerid, WEAPON_SILENCED, 1);
	SetPlayerSkillLevel(playerid, WEAPON_DEAGLE, 1);
	SetPlayerSkillLevel(playerid, WEAPON_SHOTGUN, 1);
	SetPlayerSkillLevel(playerid, WEAPON_SAWEDOFF, 1);
	SetPlayerSkillLevel(playerid, WEAPON_SHOTGSPA, 1);
	SetPlayerSkillLevel(playerid, WEAPON_UZI, 1);
	SetPlayerSkillLevel(playerid, WEAPON_MP5, 1);
	SetPlayerSkillLevel(playerid, WEAPON_AK47, 1);
	SetPlayerSkillLevel(playerid, WEAPON_M4, 1);
	SetPlayerSkillLevel(playerid, WEAPON_TEC9, 1);
	SetPlayerSkillLevel(playerid, WEAPON_RIFLE, 1);
	SetPlayerSkillLevel(playerid, WEAPON_SNIPER, 1);
	SetPlayerFightingStyle(playerid, pData[playerid][pFightStyle]);
	return 1;
}

SetPlayerSpawn(playerid)
{
	if(IsPlayerConnected(playerid))
	{
		if(pData[playerid][pGender] == 0)
		{
			TogglePlayerControllable(playerid,0);
			SetPlayerHealth(playerid, 100.0);
			SetPlayerArmour(playerid, 0.0);
			SetPlayerPos(playerid, 1716.1129, -1880.0715, -10.0);
			SetPlayerCameraPos(playerid,1429.946655, -1597.120483, 41);
			SetPlayerCameraLookAt(playerid,247.605590, -1841.989990, 39.802570);
			SetPlayerVirtualWorld(playerid, 0);
			Dialog_Show(playerid, DialogAge, DIALOG_STYLE_INPUT, "Tanggal Lahir", "Masukan tanggal lahir\n(Tgl/Bulan/Tahun)\nMisal : 15/04/1998", "Enter", "Batal");
		}
		else
		{
			if(pData[playerid][pCallRingtone] == 0) {
				pData[playerid][pCallRingtone] = 20600; //default
			}
			SetPlayerColor(playerid, COLOR_WHITE);
			if(pData[playerid][pHBEMode] == 1) //TextDraw San Andreas
			{
				ShowPlayerProgressBar(playerid, pData[playerid][sphungrybar]);
				ShowPlayerProgressBar(playerid, pData[playerid][spenergybar]);
				ShowPlayerProgressBar(playerid, pData[playerid][spbladdybar]);
				TextDrawShowForPlayer(playerid, HBEElevenPride[0]);
				TextDrawShowForPlayer(playerid, HBEElevenPride[1]);
				TextDrawShowForPlayer(playerid, HBEElevenPride[2]);
				TextDrawShowForPlayer(playerid, HBEElevenPride[3]);
				TextDrawShowForPlayer(playerid, HBEElevenPride[4]);
			}
			if(pData[playerid][pHBEMode] == 2)
			{
				TextDrawShowForPlayer(playerid, GeorgeTD[0]);
				TextDrawShowForPlayer(playerid, GeorgeTD[1]);
				TextDrawShowForPlayer(playerid, GeorgeTD[2]);
				PlayerTextDrawShow(playerid, LaparS[playerid]);
				PlayerTextDrawShow(playerid, Hausx[playerid]);
				PlayerTextDrawShow(playerid, Pejuhx[playerid]);
			}

			if(pData[playerid][pHBEMode] == 3) //laiks loeanar
			{
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][0]);
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][1]);
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][2]);
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][3]);
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][4]);
				PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][5]);
				PlayerTextDrawShow(playerid, HUNGERTEXT[playerid]);
				PlayerTextDrawShow(playerid, THIRSTTEXT[playerid]);
				PlayerTextDrawShow(playerid, NGUYUHTEXT[playerid]);
			}

            // Hud Compas
			/*PlayerTextDrawShow(playerid, Hud_Compas[playerid][0]);
			PlayerTextDrawShow(playerid, Hud_Compas[playerid][1]);
			PlayerTextDrawShow(playerid, Hud_Compas[playerid][2]);*/

            // Td Name Server
			PlayerTextDrawShow(playerid, PlayerTD[playerid][0]);
			PlayerTextDrawShow(playerid, PlayerTD[playerid][1]);
			PlayerTextDrawShow(playerid, PlayerTD[playerid][2]);
			PlayerTextDrawShow(playerid, PlayerTD[playerid][3]);
			PlayerTextDrawShow(playerid, PlayerTD[playerid][4]);

			//compas
			PlayerTextDrawShow(playerid, Compas[playerid][0]);
			PlayerTextDrawShow(playerid, Compas[playerid][1]);
			PlayerTextDrawShow(playerid, Compas[playerid][2]);
			PlayerTextDrawShow(playerid, Compas[playerid][3]);
			PlayerTextDrawShow(playerid, Compas[playerid][4]);

            // LoginTD Laiks Lunar
			PlayerTextDrawHide(playerid, LoginTD[playerid][0]);
			PlayerTextDrawHide(playerid, LoginTD[playerid][1]);
			PlayerTextDrawHide(playerid, LoginTD[playerid][2]);
			PlayerTextDrawHide(playerid, LoginTD[playerid][3]);

			SetPlayerStreamerSettings(playerid);
			SetPlayerSkin(playerid, pData[playerid][pSkin]);
			StopAudioStreamForPlayer(playerid);
			if(pData[playerid][pOnDuty] >= 1)
			{
				SetPlayerSkin(playerid, pData[playerid][pFacSkin]);
				SetFactionColor(playerid);
			}
			if(pData[playerid][pAdminDuty] > 0)
			{
				SetPlayerColor(playerid, COLOR_RED);
			}

			SetTimerEx("SpawnTimer", 6000, false, "i", playerid);

			if(pData[playerid][pNotifSpawn] == 1)
			{
				pData[playerid][pNotifSpawn] = 0;
			}
		}
	}
}

function SpawnNotif(playerid)
{
	if(pData[playerid][pInsidejob] == 0) {
		ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "Welcome Back To {FF1313}GTA:Flaretta!", "{FFCD07}Dear : {FFFFFF}Happy Roleplay and Please Follow the Rules!\n\n{FFFFFF}Enjoy your roleplay without getting carried away into an OOC atmosphere!\n\n{FFFFFF}Selamat Bermain Di Server {FF1313}GTA:Flaretta Roleplay SA-MP", "Close", "");
	}
	return 1;
}

function SpawnTimer(playerid)
{
	if(pData[playerid][pInsidejob] == 1) { // bus
		new string[250];

		format(string, sizeof(string), "Apakah kamu ingin di teleportkan kembali ke Terminal Bus?\nAnda Crash/Timeout saat bekerja Sidejob Bus\n"YELLOW_E"[ Teleport Me ]"WHITE_E" untuk di teleport-kan\n"YELLOW_E"[ Close ]"WHITE_E" Untuk membatalkan");
		ShowPlayerDialog(playerid, DIALOG_LAST_BUS, DIALOG_STYLE_MSGBOX, "Last Sidejob {FFFF00}BUS", string, "Teleport Me", "Close");
	}
	if(pData[playerid][pInsidejob] == 3) { // mower
		new string[250];

		format(string, sizeof(string), "Apakah kamu ingin di teleportkan kembali ke tempat Mower?\nAnda Crash/Timeout saat bekerja Sidejob Mower\n"YELLOW_E"[ Teleport Me ]"WHITE_E" untuk di teleport-kan\n"YELLOW_E"[ Close ]"WHITE_E" Untuk membatalkan");
		ShowPlayerDialog(playerid, DIALOG_LAST_MOWER, DIALOG_STYLE_MSGBOX, "Last Sidejob {FFFF00}MOWER", string, "Teleport Me", "Close");
	}
	if(pData[playerid][pInsidejob] == 4) { // forklift
		new string[250];

		format(string, sizeof(string), "Apakah kamu ingin di teleportkan kembali ke tempat Forklift?\nAnda Crash/Timeout saat bekerja Sidejob Forklift\n"YELLOW_E"[ Teleport Me ]"WHITE_E" untuk di teleport-kan\n"YELLOW_E"[ Close ]"WHITE_E" Untuk membatalkan");
		ShowPlayerDialog(playerid, DIALOG_LAST_FORKLIFT, DIALOG_STYLE_MSGBOX, "Last Sidejob {FFFF00}FORKLIFT", string, "Teleport Me", "Close");
	}
	if(pData[playerid][pInsidejob] == 5) { // delivery
		new string[250];

		format(string, sizeof(string), "Apakah kamu ingin di teleportkan kembali ke tempat Delivery?\nAnda Crash/Timeout saat bekerja Sidejob Delivery\n"YELLOW_E"[ Teleport Me ]"WHITE_E" untuk di teleport-kan\n"YELLOW_E"[ Close ]"WHITE_E" Untuk membatalkan");
		ShowPlayerDialog(playerid, DIALOG_LAST_DELIVER, DIALOG_STYLE_MSGBOX, "Last Sidejob {FFFF00}DELIVERY", string, "Teleport Me", "Close");
	}
	if(pData[playerid][pInsidejob] == 6) { // sweeper
		new string[250];

		format(string, sizeof(string), "Apakah kamu ingin di teleportkan kembali ke tempat Sweeper?\nAnda Crash/Timeout saat bekerja Sidejob Sweeper\n"YELLOW_E"[ Teleport Me ]"WHITE_E" untuk di teleport-kan\n"YELLOW_E"[ Close ]"WHITE_E" Untuk membatalkan");
		ShowPlayerDialog(playerid, DIALOG_LAST_SWEEPER, DIALOG_STYLE_MSGBOX, "Last Sidejob {FFFF00}SWEEPER", string, "Teleport Me", "Close");
	}
	ResetPlayerMoney(playerid);
	GivePlayerMoney(playerid, pData[playerid][pMoney]);
	SetPlayerScore(playerid, pData[playerid][pLevel]);
	SetPlayerHealth(playerid, pData[playerid][pHealth]);
	SetPlayerArmour(playerid, pData[playerid][pArmour]);

	TextDrawShowForPlayer(playerid, DollarCents);

	pData[playerid][pSpawned] = 1;
	TogglePlayerControllable(playerid, 1);
	SetCameraBehindPlayer(playerid);
	AttachPlayerToys(playerid);
	SetWeapons(playerid);
	if(pData[playerid][pJail] > 0)
	{
		JailPlayer(playerid);
	}
	if(pData[playerid][pArrestTime] > 0)
	{
		SetPlayerArrest(playerid, pData[playerid][pArrest]);
	}
	return 1;
}

public OnPlayerRequestClass(playerid, classid)
{
    #if defined DEBUG_MODE
        printf("[Callback: OnPlayerRequestClass]: Player ID: %d, Class ID: %d", playerid, classid);
    #endif

    if(IsPlayerNPC(playerid))
        return 1;

	if(!pData[playerid][IsLoggedIn])
	{
		SetPlayerHealth(playerid,100.0);
    	SetPlayerPos(playerid, 1761.7881,-1938.6140,13.5815);
		SetPlayerVirtualWorld(playerid, (playerid+1));
		SetTimerEx("SafeLogin", 500, false, "d", playerid);
    }
    return 1;
}

public OnPlayerRequestSpawn(playerid)
{
    #if defined DEBUG_MODE
        printf("[Callback: OnPlayerRequestSpawn]: Player ID: %d", playerid);
    #endif

    KickEx(playerid);
    return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
	Job_Release(playerid);
	DeletePVar(playerid, "UsingSprunk");
	SetPVarInt(playerid, "GiveUptime", -1);
	pData[playerid][pSpawned] = 0;
	Player_ResetCutting(playerid);
	Player_RemoveLumber(playerid);
	Player_ResetMining(playerid);
	Player_ResetHarvest(playerid);

	pData[playerid][CarryProduct] = 0;
	pData[playerid][pProductingStatus] = 0;
	pData[playerid][pCookingStatus] = 0;
	pData[playerid][pStatusMilking] = 0;
	pData[playerid][pStatusDairy] = 0;
	pData[playerid][pMechanicStatus] = 0;
	pData[playerid][pActivityStatus] = 0;
	pData[playerid][pArmsDealerStatus] = 0;
	pData[playerid][pForklifterLoadStatus] = 0;
	pData[playerid][pForklifterUnLoadStatus] = 0;
	pData[playerid][pFillStatus] = 0;
	pData[playerid][pArmour] = 0;

	KillTimer(pData[playerid][pActivity]);
	KillTimer(pData[playerid][pMechanic]);
	KillTimer(pData[playerid][pProducting]);
	KillTimer(pData[playerid][pCooking]);
	HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
	PlayerTextDrawHide(playerid, ActiveTD[playerid]);
	pData[playerid][pMechVeh] = INVALID_VEHICLE_ID;
	pData[playerid][pActivityTime] = 0;

	pData[playerid][pMechDuty] = 0;
	pData[playerid][pTaxiDuty] = 0;
	Delete3DTextLabel(gPlayerLabel[playerid]);
	Delete3DTextLabel(TaxiLabel[playerid]);
	pData[playerid][pMission] = -1;

	pData[playerid][pSideJob] = 0;
	SedangHauling[playerid] = 0;
	DisablePlayerCheckpoint(playerid);
	DisablePlayerRaceCheckpoint(playerid);
	SetPlayerColor(playerid, COLOR_WHITE);
	RemovePlayerAttachedObject(playerid, 9);
	GetPlayerPos(playerid, pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ]);

    if(IsAtEvent[playerid] == 1)
    {
    	SetPlayerPos(playerid, 1474.65, -1736.36, 13.38);
    	SetPlayerVirtualWorld(playerid, 0);
    	SetPlayerInterior(playerid, 0);
    	ClearAnimations(playerid);
    	ResetPlayerWeaponsEx(playerid);
		for(new i = 0; i < MAX_WEAPONS; i++)
		{
			WeaponLegalStatus[playerid][i] = false;
		}
       	SetPlayerColor(playerid, COLOR_WHITE);
    	if(GetPlayerTeam(playerid) == 1)
    	{
    		Servers(playerid, "Anda sudah terkalahkan");
    		RedTeam -= 1;
    	}
    	else if(GetPlayerTeam(playerid) == 2)
    	{
    		Servers(playerid, "Anda sudah terkalahkan");
    		BlueTeam -= 1;
    	}
    	if(BlueTeam == 0)
    	{
    		foreach(new ii : Player)
    		{
    			if(GetPlayerTeam(ii) == 1)
    			{
    				GivePlayerMoneyEx(ii, EventPrize);
    				Servers(ii, "Selamat, Tim Anda berhasil memenangkan Event dan Mendapatkan Hadiah %s per orang", FormatMoney(EventPrize));
    				pData[playerid][pHospital] = 0;
    				ClearAnimations(ii);
    				BlueTeam = 0;
    			}
    			else if(GetPlayerTeam(ii) == 2)
    			{
    				Servers(ii, "Maaf, Tim anda sudah terkalahkan, Harap Coba Lagi lain waktu");
    				pData[playerid][pHospital] = 0;
    				ClearAnimations(ii);
    				BlueTeam = 0;
    			}
    		}
    	}
    	if(RedTeam == 0)
    	{
    		foreach(new ii : Player)
    		{
    			if(GetPlayerTeam(ii) == 2)
    			{
    				GivePlayerMoneyEx(ii, EventPrize);
    				Servers(ii, "Selamat, Tim Anda berhasil memenangkan Event dan Mendapatkan Hadiah %s per orang", FormatMoney(EventPrize));
    				pData[playerid][pHospital] = 0;
    				ClearAnimations(ii);
    				BlueTeam = 0;
    			}
    			else if(GetPlayerTeam(ii) == 1)
    			{
    				Servers(ii, "Maaf, Tim anda sudah terkalahkan, Harap Coba Lagi lain waktu");
    				pData[playerid][pHospital] = 0;
    				ClearAnimations(ii);
    				RedTeam = 0;
    			}
    		}
    	}
    	SetPlayerTeam(playerid, 0);
    	IsAtEvent[playerid] = 0;
    	pData[playerid][pInjured] = 0;
    	pData[playerid][pSpawned] = 1;
		UpdateDynamic3DTextLabelText(pData[playerid][pInjuredLabel], COLOR_ORANGE, "");
    }
    if(IsAtEvent[playerid] == 0)
    {
    	new asakit = RandomEx(0, 5);
    	new bsakit = RandomEx(0, 9);
    	new csakit = RandomEx(0, 7);
    	new dsakit = RandomEx(0, 6);
    	pData[playerid][pLFoot] -= dsakit;
    	pData[playerid][pLHand] -= bsakit;
    	pData[playerid][pRFoot] -= csakit;
    	pData[playerid][pRHand] -= dsakit;
    	pData[playerid][pHead] -= asakit;
    }
	return 1;
}

public OnPlayerEditAttachedObject(playerid, response, index, modelid, boneid, Float:fOffsetX, Float:fOffsetY, Float:fOffsetZ, Float:fRotX, Float:fRotY, Float:fRotZ,Float:fScaleX, Float:fScaleY, Float:fScaleZ)
{
	new weaponid = EditingWeapon[playerid];
    if(weaponid)
    {
        if(response == 1)
        {
            new enum_index = weaponid - 22, weaponname[18], string[340];

            GetWeaponName(weaponid, weaponname, sizeof(weaponname));

            WeaponSettings[playerid][enum_index][Position][0] = fOffsetX;
            WeaponSettings[playerid][enum_index][Position][1] = fOffsetY;
            WeaponSettings[playerid][enum_index][Position][2] = fOffsetZ;
            WeaponSettings[playerid][enum_index][Position][3] = fRotX;
            WeaponSettings[playerid][enum_index][Position][4] = fRotY;
            WeaponSettings[playerid][enum_index][Position][5] = fRotZ;

            RemovePlayerAttachedObject(playerid, GetWeaponObjectSlot(weaponid));
            SetPlayerAttachedObject(playerid, GetWeaponObjectSlot(weaponid), GetWeaponModel(weaponid), WeaponSettings[playerid][enum_index][Bone], fOffsetX, fOffsetY, fOffsetZ, fRotX, fRotY, fRotZ, 1.0, 1.0, 1.0);

            Servers(playerid, "You have successfully adjusted the position of your %s.", weaponname);

            mysql_format(g_SQL, string, sizeof(string), "INSERT INTO weaponsettings (Owner, WeaponID, PosX, PosY, PosZ, RotX, RotY, RotZ) VALUES ('%d', %d, %.3f, %.3f, %.3f, %.3f, %.3f, %.3f) ON DUPLICATE KEY UPDATE PosX = VALUES(PosX), PosY = VALUES(PosY), PosZ = VALUES(PosZ), RotX = VALUES(RotX), RotY = VALUES(RotY), RotZ = VALUES(RotZ)", pData[playerid][pID], weaponid, fOffsetX, fOffsetY, fOffsetZ, fRotX, fRotY, fRotZ);
            mysql_tquery(g_SQL, string);
        }
		else if(response == 0)
		{
			new enum_index = weaponid - 22;
			SetPlayerAttachedObject(playerid, GetWeaponObjectSlot(weaponid), GetWeaponModel(weaponid), WeaponSettings[playerid][enum_index][Bone], fOffsetX, fOffsetY, fOffsetZ, fRotX, fRotY, fRotZ, 1.0, 1.0, 1.0);
		}
        EditingWeapon[playerid] = 0;
		return 1;
    }
	else
	{
		if(response == 1)
		{
			InfoTD_MSG(playerid, 4000, "~g~~h~Toy Position Updated~y~!");

			pToys[playerid][index][toy_x] = fOffsetX;
			pToys[playerid][index][toy_y] = fOffsetY;
			pToys[playerid][index][toy_z] = fOffsetZ;
			pToys[playerid][index][toy_rx] = fRotX;
			pToys[playerid][index][toy_ry] = fRotY;
			pToys[playerid][index][toy_rz] = fRotZ;
			pToys[playerid][index][toy_sx] = fScaleX;
			pToys[playerid][index][toy_sy] = fScaleY;
			pToys[playerid][index][toy_sz] = fScaleZ;

			MySQL_SavePlayerToys(playerid);
		}
		else if(response == 0)
		{
			InfoTD_MSG(playerid, 4000, "~r~~h~Selection Cancelled~y~!");

			SetPlayerAttachedObject(playerid,
				index,
				modelid,
				boneid,
				pToys[playerid][index][toy_x],
				pToys[playerid][index][toy_y],
				pToys[playerid][index][toy_z],
				pToys[playerid][index][toy_rx],
				pToys[playerid][index][toy_ry],
				pToys[playerid][index][toy_rz],
				pToys[playerid][index][toy_sx],
				pToys[playerid][index][toy_sy],
				pToys[playerid][index][toy_sz]);
		}
		SetPVarInt(playerid, "UpdatedToy", 1);
		TogglePlayerControllable(playerid, true);
	}
	return 1;
}

public OnPlayerEditDynamicObject(playerid, STREAMER_TAG_OBJECT: objectid, response, Float:x, Float:y, Float:z, Float:rx, Float:ry, Float:rz)
{
	if(pData[playerid][pEditFlatMarjun] != -1)
	{
		if(response == EDIT_RESPONSE_FINAL)
		{
			new id = pData[playerid][pEditFlatMarjun];
			MarjunData[id][MarjunX] = x;
			MarjunData[id][MarjunY] = y;
			MarjunData[id][MarjunZ] = z;
			MarjunData[id][MarjunQuantity] = 0;

			marjun_refresh(id);
			Marjun_Save(id);
			pData[playerid][pEditFlatMarjun] = -1;
			MarjunData[id][MarjunTimer] = SetTimerEx("Marjun_UpdateStatus", 30000, false, "i", id);
			Info(playerid, "Posisition marijuana Update");
		}
		if(response == EDIT_RESPONSE_CANCEL)
		{
      		new slot = pData[playerid][pEditFlatMarjun];
			marjun_refresh(slot);
			pData[playerid][pEditFlatMarjun] = -1;
			Info(playerid, "Posisition marijuana cancel");
		}
	}
	if(pData[playerid][pEditFurniture] != -1 && pData[playerid][pEditFurnFlat] != -1)
	{
		if(response == EDIT_RESPONSE_FINAL)
		{
			new flatid = pData[playerid][pEditFurnFlat],
      		slot = pData[playerid][pEditFurniture];
			if (flatid != -1 && (FlatRoom_IsOwner(playerid, flatid) || FlatRoom_IsBuilder(playerid, flatid)))
			{
				if (!IsPointInDynamicArea(FlatRoom[flatid][flatRoomArea], x, y, z))
					return Error(playerid, "You can't place furniture outside the flat area"), CancelEdit(playerid), FlatFurniture_Refresh(slot, flatid);
				FlatFurniture[flatid][slot][furnPos][0] = x;
				FlatFurniture[flatid][slot][furnPos][1] = y;
				FlatFurniture[flatid][slot][furnPos][2] = z;
				FlatFurniture[flatid][slot][furnRot][0] = rx;
				FlatFurniture[flatid][slot][furnRot][1] = ry;
				FlatFurniture[flatid][slot][furnRot][2] = rz;

				SetDynamicObjectPos(objectid,x,y,z);
				SetDynamicObjectRot(objectid,rx,ry,rz);
				FlatFurniture_Refresh(slot, flatid);
				FlatFurniture_Save(slot, flatid);

				SendCustomMessage(playerid, "FURNITURE", "You have edited the position of item \"%s"WHITE_E"\".", FlatFurniture[flatid][slot][furnName]);

				pData[playerid][pEditFurniture] = -1;
			}
			return 1;
		}
		if(response == EDIT_RESPONSE_CANCEL)
		{
			new flatid = pData[playerid][pEditFurnFlat],
      		slot = pData[playerid][pEditFurniture];
			FlatFurniture_Refresh(slot, flatid);
			pData[playerid][pEditFurniture] = -1;
			return 1;
		}
		return 1;
	}
	if(editFurnPosition[playerid] != -1)
	{
		new id = ManageFurnObject[playerid];
		if(response == EDIT_RESPONSE_CANCEL)
		{
			if(editFurnPosition[playerid] != -1)
			{
				FurnObject_Refresh(id);
				editFurnPosition[playerid] = -1;
				Info(playerid, "Cancel to moving furniture");
				Streamer_Update(playerid);
			}
		}
		if(response == EDIT_RESPONSE_FINAL)
		{
			FurnStore[id][furnPos][0] = x;
			FurnStore[id][furnPos][1] = y;
			FurnStore[id][furnPos][2] = z;
			FurnStore[id][furnRot][0] = rx;
			FurnStore[id][furnRot][1] = ry;
			FurnStore[id][furnRot][2] = rz;

			FurnObject_Refresh(id);
			FurnObject_Save(id);

			editFurnPosition[playerid] = -1;
			Streamer_Update(playerid);
			Info(playerid, "Succesfully moving furniture");
		}
	}
	if (GetPVarInt(playerid, "editTollGateID") != -1)
	{
		if(response == EDIT_RESPONSE_FINAL)
		{
			new mode = GetPVarInt(playerid, "editTollGateMode");
			if (mode == 0)
			{
				new id = GetPVarInt(playerid, "editTollGateID");
				TollGate_SetObjectPos(id, x, y, z, rx, ry, rz);

				TollGate_Refresh(id);
				TollGate_Save(id);
				SendCustomMessage(playerid, "TOLLGATE", "You've sucessfully editing toll gate position!");
				SetPVarInt(playerid, "editTollGateID", -1);
				SetPVarInt(playerid, "editTollGateMode", -1);
				/*return 1;*/
			}
			else if (mode == 1)
			{
				new id = GetPVarInt(playerid, "editTollGateID");
				TollGate_SetObjectMove(id, x, y, z, rx, ry, rz);

				TollGate_Refresh(id);
				TollGate_Save(id);
				SendCustomMessage(playerid, "TOLLGATE", "You've successfully editing toll gate move!");
				SetPVarInt(playerid, "editTollGateID", -1);
				SetPVarInt(playerid, "editTollGateMode", -1);
				/*return 1;*/
			}
		}
		if(response == EDIT_RESPONSE_CANCEL)
		{
			if (GetPVarInt(playerid, "editTollGateID") != -1)
			{
				new mode = GetPVarInt(playerid, "editTollGateMode");
				if(mode == 0 || mode == 1)
				{
					new id = GetPVarInt(playerid, "editTollGateID");
					TollGate_Refresh(id);

					SetPVarInt(playerid, "editTollGateID", -1);
					SetPVarInt(playerid, "editTollGateMode", -1);

					SendCustomMessage(playerid, "TOLLGATE", "You've canceled editing toll gate.");
					/*return 1;*/
				}
			}
		}
	}
	if(response == EDIT_RESPONSE_FINAL)
	{
		if(Player_EditingObject[playerid] > 0)
        {
            new
                vehicleid = Player_EditVehicleObject[playerid],
                vehid = GetPlayerVehicleID(playerid),
                slot = Player_EditVehicleObjectSlot[playerid],
                Float:vx,
                Float:vy,
                Float:vz,
                Float:va,
                Float:real_x,
                Float:real_y,
                Float:real_z;

            GetVehiclePos(vehid, vx, vy, vz);
            GetVehicleZAngle(vehid, va); // Coba lagi

            real_x = x - vx;
            real_y = y - vy;
            real_z = z - vz;

            new Float:v_size[3];
            GetVehicleModelInfo(pvData[vehicleid][cModel], VEHICLE_MODEL_INFO_SIZE, v_size[0], v_size[1], v_size[2]);
            if(	(real_x >= v_size[0] || -v_size[0] >= real_x) ||
                (real_y >= v_size[1] || -v_size[1] >= real_y) ||
                (real_z >= v_size[2] || -v_size[2] >= real_z))
            {
                SendClientMessageEx(playerid, COLOR_ARWIN,"MODSHOP: "WHITE_E"Posisi object terlal jauh dari body kendaraan.");
                ResetEditing(playerid);
				Streamer_Update(playerid);
                return 1;
            }
			new Float:vpos[3];
			GetVehiclePos(vehid, vpos[0], vpos[1], vpos[2]);

			VehicleObjects[vehicleid][slot][vehObjectPosX] = x - vpos[0];
			VehicleObjects[vehicleid][slot][vehObjectPosY] = y - vpos[1];
			VehicleObjects[vehicleid][slot][vehObjectPosZ] = z - vpos[2];
			VehicleObjects[vehicleid][slot][vehObjectPosRX] = rx;
			VehicleObjects[vehicleid][slot][vehObjectPosRY] = ry;
			VehicleObjects[vehicleid][slot][vehObjectPosRZ] = rz;

			Vehicle_ObjectUpdate(vehicleid, slot);
			Vehicle_ObjectSave(vehicleid, slot);
			Streamer_Update(playerid);
            if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_BODY)
            {
                Dialog_Show(playerid, VACCSE, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nChange Color\nRemove Modification\nSave", "Select", "Back");
            }
            else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_TEXT)
            {
                Dialog_Show(playerid, VACCSE1, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nText Name\nText Size\nText Font\nText Color\nRemove Modification\nSave", "Select", "Back");
            }
            else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_LIGHT)
            {
                Dialog_Show(playerid, VACCSE2, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nRemove Modification\nSave", "Select", "Back");
            }
			else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_PLATE)
            {
                Dialog_Show(playerid, VACCSE3, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nRemove Modification\nSave", "Select", "Back");
            }
			else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_NEON)
            {
                Dialog_Show(playerid, VACCSE4, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nRemove Modification\nSave", "Select", "Back");
            }
			return 1;
		}
	}
	if(response == EDIT_RESPONSE_CANCEL)
	{
		if(Player_EditingObject[playerid] > 0)
		{
			new
                vehicleid = Player_EditVehicleObject[playerid],
                slot = Player_EditVehicleObjectSlot[playerid];
			if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_BODY)
            {
                Dialog_Show(playerid, VACCSE, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nChange Color\nRemove Modification\nSave", "Select", "Back");
            }
            else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_TEXT)
            {
                Dialog_Show(playerid, VACCSE1, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nText Name\nText Size\nText Font\nText Color\nRemove Modification\nSave", "Select", "Back");
            }
            else if(VehicleObjects[vehicleid][slot][vehObjectType] == OBJECT_TYPE_LIGHT)
            {
                Dialog_Show(playerid, VACCSE2, DIALOG_STYLE_LIST, "Edit Component", "Position\nPosition (Manual)\nRemove Modification\nSave", "Select", "Back");
            }
			Streamer_Update(playerid);
			SendCustomMessage(playerid, "MODSHOP", "You've been canceled editing modification.");
			return 1;
		}
	}
	if(pData[playerid][EditingVending] != -1 && Iter_Contains(Vendings, pData[playerid][EditingVending]))
	{
		if(response == EDIT_RESPONSE_FINAL)
	    {
	        new venid = pData[playerid][EditingVending];
	        VendingData[venid][vendingX] = x;
	        VendingData[venid][vendingY] = y;
	        VendingData[venid][vendingZ] = z;
	        VendingData[venid][vendingRX] = rx;
	        VendingData[venid][vendingRY] = ry;
	        VendingData[venid][vendingRZ] = rz;

	        SetDynamicObjectPos(objectid, VendingData[venid][vendingX], VendingData[venid][vendingY], VendingData[venid][vendingZ]);
	        SetDynamicObjectRot(objectid, VendingData[venid][vendingRX], VendingData[venid][vendingRY], VendingData[venid][vendingRZ]);

			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, VendingData[venid][vendingText], E_STREAMER_X, VendingData[venid][vendingX]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, VendingData[venid][vendingText], E_STREAMER_Y, VendingData[venid][vendingY]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, VendingData[venid][vendingText], E_STREAMER_Z, VendingData[venid][vendingZ] + 0.3);

		    Vending_Save(venid);
			//UpdatePlayerStreamer(playerid);
	        pData[playerid][EditingVending] = -1;
	    }

	    if(response == EDIT_RESPONSE_CANCEL)
	    {
	        new venid = pData[playerid][EditingVending];
	        SetDynamicObjectPos(objectid, VendingData[venid][vendingX], VendingData[venid][vendingY], VendingData[venid][vendingZ]);
	        SetDynamicObjectRot(objectid, VendingData[venid][vendingRX], VendingData[venid][vendingRY], VendingData[venid][vendingRZ]);
	    	pData[playerid][EditingVending] = -1;
			//UpdatePlayerStreamer(playerid);
	    }
	}
	if(pData[playerid][EditingTreeID] != -1 && Iter_Contains(Trees, pData[playerid][EditingTreeID]))
	{
	    if(response == EDIT_RESPONSE_FINAL)
	    {
	        new etid = pData[playerid][EditingTreeID];
	        TreeData[etid][treeX] = x;
	        TreeData[etid][treeY] = y;
	        TreeData[etid][treeZ] = z;
	        TreeData[etid][treeRX] = rx;
	        TreeData[etid][treeRY] = ry;
	        TreeData[etid][treeRZ] = rz;

	        SetDynamicObjectPos(objectid, TreeData[etid][treeX], TreeData[etid][treeY], TreeData[etid][treeZ]);
	        SetDynamicObjectRot(objectid, TreeData[etid][treeRX], TreeData[etid][treeRY], TreeData[etid][treeRZ]);

			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TreeData[etid][treeLabel], E_STREAMER_X, TreeData[etid][treeX]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TreeData[etid][treeLabel], E_STREAMER_Y, TreeData[etid][treeY]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, TreeData[etid][treeLabel], E_STREAMER_Z, TreeData[etid][treeZ] + 1.5);

		    Tree_Save(etid);
	        pData[playerid][EditingTreeID] = -1;
	    }

	    if(response == EDIT_RESPONSE_CANCEL)
	    {
	        new etid = pData[playerid][EditingTreeID];
	        SetDynamicObjectPos(objectid, TreeData[etid][treeX], TreeData[etid][treeY], TreeData[etid][treeZ]);
	        SetDynamicObjectRot(objectid, TreeData[etid][treeRX], TreeData[etid][treeRY], TreeData[etid][treeRZ]);
	        pData[playerid][EditingTreeID] = -1;
	    }
	}
	if(pData[playerid][EditingOreID] != -1 && Iter_Contains(Ores, pData[playerid][EditingOreID]))
	{
	    if(response == EDIT_RESPONSE_FINAL)
	    {
	        new etid = pData[playerid][EditingOreID];
	        OreData[etid][oreX] = x;
	        OreData[etid][oreY] = y;
	        OreData[etid][oreZ] = z;
	        OreData[etid][oreRX] = rx;
	        OreData[etid][oreRY] = ry;
	        OreData[etid][oreRZ] = rz;

	        SetDynamicObjectPos(objectid, OreData[etid][oreX], OreData[etid][oreY], OreData[etid][oreZ]);
	        SetDynamicObjectRot(objectid, OreData[etid][oreRX], OreData[etid][oreRY], OreData[etid][oreRZ]);

			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, OreData[etid][oreLabel], E_STREAMER_X, OreData[etid][oreX]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, OreData[etid][oreLabel], E_STREAMER_Y, OreData[etid][oreY]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, OreData[etid][oreLabel], E_STREAMER_Z, OreData[etid][oreZ] + 1.5);

		    Ore_Save(etid);
	        pData[playerid][EditingOreID] = -1;
	    }

	    if(response == EDIT_RESPONSE_CANCEL)
	    {
	        new etid = pData[playerid][EditingOreID];
	        SetDynamicObjectPos(objectid, OreData[etid][oreX], OreData[etid][oreY], OreData[etid][oreZ]);
	        SetDynamicObjectRot(objectid, OreData[etid][oreRX], OreData[etid][oreRY], OreData[etid][oreRZ]);
	        pData[playerid][EditingOreID] = -1;
	    }
	}
	if(pData[playerid][EditingATMID] != -1 && Iter_Contains(ATMS, pData[playerid][EditingATMID]))
	{
		if(response == EDIT_RESPONSE_FINAL)
	    {
	        new etid = pData[playerid][EditingATMID];
	        AtmData[etid][atmX] = x;
	        AtmData[etid][atmY] = y;
	        AtmData[etid][atmZ] = z;
	        AtmData[etid][atmRX] = rx;
	        AtmData[etid][atmRY] = ry;
	        AtmData[etid][atmRZ] = rz;

	        SetDynamicObjectPos(objectid, AtmData[etid][atmX], AtmData[etid][atmY], AtmData[etid][atmZ]);
	        SetDynamicObjectRot(objectid, AtmData[etid][atmRX], AtmData[etid][atmRY], AtmData[etid][atmRZ]);

			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, AtmData[etid][atmLabel], E_STREAMER_X, AtmData[etid][atmX]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, AtmData[etid][atmLabel], E_STREAMER_Y, AtmData[etid][atmY]);
			Streamer_SetFloatData(STREAMER_TYPE_3D_TEXT_LABEL, AtmData[etid][atmLabel], E_STREAMER_Z, AtmData[etid][atmZ] + 0.3);

		    Atm_Save(etid);
	        pData[playerid][EditingATMID] = -1;
	    }

	    if(response == EDIT_RESPONSE_CANCEL)
	    {
	        new etid = pData[playerid][EditingATMID];
	        SetDynamicObjectPos(objectid, AtmData[etid][atmX], AtmData[etid][atmY], AtmData[etid][atmZ]);
	        SetDynamicObjectRot(objectid, AtmData[etid][atmRX], AtmData[etid][atmRY], AtmData[etid][atmRZ]);
	        pData[playerid][EditingATMID] = -1;
	    }
	}
	if(pData[playerid][gEditID] != -1 && Iter_Contains(Gates, pData[playerid][gEditID]))
	{
		new id = pData[playerid][gEditID];
		if(response == EDIT_RESPONSE_UPDATE)
		{
			SetDynamicObjectPos(objectid, x, y, z);
			SetDynamicObjectRot(objectid, rx, ry, rz);
		}
		else if(response == EDIT_RESPONSE_CANCEL)
		{
			SetDynamicObjectPos(objectid, gPosX[playerid], gPosY[playerid], gPosZ[playerid]);
			SetDynamicObjectRot(objectid, gRotX[playerid], gRotY[playerid], gRotZ[playerid]);
			gPosX[playerid] = 0; gPosY[playerid] = 0; gPosZ[playerid] = 0;
			gRotX[playerid] = 0; gRotY[playerid] = 0; gRotZ[playerid] = 0;
			Servers(playerid, " You have canceled editing gate ID %d.", id);
			Gate_Save(id);
		}
		else if(response == EDIT_RESPONSE_FINAL)
		{
			SetDynamicObjectPos(objectid, x, y, z);
			SetDynamicObjectRot(objectid, rx, ry, rz);
			if(pData[playerid][gEdit] == 1)
			{
				gData[id][gCX] = x;
				gData[id][gCY] = y;
				gData[id][gCZ] = z;
				gData[id][gCRX] = rx;
				gData[id][gCRY] = ry;
				gData[id][gCRZ] = rz;
				if(IsValidDynamic3DTextLabel(gData[id][gText])) DestroyDynamic3DTextLabel(gData[id][gText]);
				new str[64];
				format(str, sizeof(str), "Gate ID: %d", id);
				gData[id][gText] = CreateDynamic3DTextLabel(str, COLOR_WHITE, gData[id][gCX], gData[id][gCY], gData[id][gCZ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1, -1, 10.0);

				pData[playerid][gEditID] = -1;
				pData[playerid][gEdit] = 0;
				Servers(playerid, " You have finished editing gate ID %d's closing position.", id);
				gData[id][gStatus] = 0;
				Gate_Save(id);
			}
			else if(pData[playerid][gEdit] == 2)
			{
				gData[id][gOX] = x;
				gData[id][gOY] = y;
				gData[id][gOZ] = z;
				gData[id][gORX] = rx;
				gData[id][gORY] = ry;
				gData[id][gORZ] = rz;

				pData[playerid][gEditID] = -1;
				pData[playerid][gEdit] = 0;
				Servers(playerid, " You have finished editing gate ID %d's opening position.", id);

				gData[id][gStatus] = 1;
				Gate_Save(id);
			}
		}
	}
	new String[10000];
    new idx = gymEditID[playerid];
	if(response == EDIT_RESPONSE_UPDATE)
	{
	    SetDynamicObjectPos(objectid, x, y, z);
		SetDynamicObjectRot(objectid, rx, ry, rz);
	}
	else if(response == EDIT_RESPONSE_CANCEL)
	{
	    if(gymEditID[playerid] != 0)
	    {
		    SetDynamicObjectPos(objectid, gymObjectPos[playerid][0], gymObjectPos[playerid][1], gymObjectPos[playerid][2]);
			SetDynamicObjectRot(objectid, gymObjectRot[playerid][0], gymObjectRot[playerid][1], gymObjectRot[playerid][2]);
			gymObjectPos[playerid][0] = 0; gymObjectPos[playerid][1] = 0; gymObjectPos[playerid][2] = 0;
			gymObjectRot[playerid][0] = 0; gymObjectRot[playerid][1] = 0; gymObjectRot[playerid][2] = 0;
			gymEdit[playerid] = 0;
			gymEditID[playerid] = 0;
		}
	}
	else if(response == EDIT_RESPONSE_FINAL)
	{
		SetDynamicObjectPos(objectid, x, y, z);
		SetDynamicObjectRot(objectid, rx, ry, rz);
		if(gymEdit[playerid] == 1)
		{
		    GYMInfo[idx][GYMOBJPos][0] = x;
	        GYMInfo[idx][GYMOBJPos][1] = y;
	        GYMInfo[idx][GYMOBJPos][2] = z;
	        GYMInfo[idx][GYMOBJPos][3] = rx;
	        GYMInfo[idx][GYMOBJPos][4] = ry;
	        GYMInfo[idx][GYMOBJPos][5] = rz;
	        GYMInfo[idx][GYMvw] = GetPlayerVirtualWorld(playerid);
        	GYMInfo[idx][GYMint] = GetPlayerInterior(playerid);
	        DestroyDynamic3DTextLabel(GYMInfo[idx][GYMOBJText]);
   			format(String, 128, "[ID:%d]\n{00FF00}Available\n%d/1000", idx, GYMInfo[idx][GYMOBJCondition]);
			GYMInfo[idx][GYMOBJText] = CreateDynamic3DTextLabel(String, COLOR_YELLOW, GYMInfo[idx][GYMOBJPos][0], GYMInfo[idx][GYMOBJPos][1], GYMInfo[idx][GYMOBJPos][2], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, GYMInfo[idx][GYMvw], GYMInfo[idx][GYMint], -1, 10.0);
			SaveGYMObject();
		    gymEdit[playerid] = 0;
		    gymEditID[playerid] = 0;
		}
	}
	return 1;
}

public OnPlayerEnterDynamicCP(playerid, checkpointid)
{
	foreach(new flatid : Flat) if(checkpointid == FlatData[flatid][flatCPInt]) if(checkpointid == FlatData[flatid][flatCPExt]) GameTextForPlayer(playerid, "~w~PRESS ~r~ENTER~w~ OR ~r~F~n~~w~TO ENTER/EXIT", 3000, 4);
	foreach(new houseid : Houses)
	{
		if(checkpointid == hData[houseid][hCP])
		{
			GameTextForPlayer(playerid, "~w~PRESS ~r~ENTER~w~ OR ~r~F~n~~w~TO ENTER/EXIT", 3000, 4);
			if(CourierJob[playerid] == true && CourierCrate[playerid] == 2 && IsPlayerInRangeOfPoint(playerid, 2.0, hData[houseid][hExtposX], hData[houseid][hExtposY], hData[houseid][hExtposZ]))
			{
				for(new id = 0; id < 11; id++)
				{
					if(CourierID[playerid][id] == houseid)
					{
						RemovePlayerAttachedObject(playerid, 9);
						CourierStatus[playerid][id] = true;
						CourierID[playerid][id] = -1;
						RemovePlayerMapIcon(playerid, 50+id);
						ApplyAnimation(playerid,"BOMBER","BOM_Plant",4.0,0 ,0,0,0,0,1);
						CourierCount[playerid]++;
						CourierCrate[playerid] = 0;
						SendClientMessageEx(playerid, COLOR_ARWIN, "COURIER: {ffffff}Delivered {3BBD44}%d {ffffff}out of {ffff00}10", CourierCount[playerid]);
						SetPlayerSpecialAction(playerid,SPECIAL_ACTION_NONE);
						if(CourierCount[playerid] == 10)
						{
							SendClientMessageEx(playerid, COLOR_ARWIN, "COURIER: {3BBD44}Delivered all crates, {ffffff}Please return the delivery vehicle back to the warehouse!");
							SendClientMessageEx(playerid, COLOR_ARWIN, "COURIER: {ffffff}You've delivered 10 packages, please return the delivery vehicle now!");
							SetGpsCheckpoint(playerid, 1804.8649, -2034.4100, 13.5263, 5.0);
							for(new i; i < 11; i++) RemovePlayerMapIcon(playerid, 50+id);
						}
					}
				}
			}
		}
	}
	if(checkpointid == pData[playerid][LoadingPoint])
	{
	    if(GetPVarInt(playerid, "LoadingCooldown") > gettime()) return 1;
		new vehicleid = GetPVarInt(playerid, "LastVehicleID"), type[64], carid = -1;
		if(pData[playerid][CarryingLog] == 0)
		{
			type = "Metal";
		}
		else if(pData[playerid][CarryingLog] == 1)
		{
			type = "Coal";
		}
		else
		{
			type = "Unknown";
		}
		if(Vehicle_LogCount(vehicleid) >= LOG_LIMIT) return Error(playerid, "You can't load any more ores to this vehicle.");
		if((carid = Vehicle_Nearest2(playerid)) != -1)
		{
			if(pData[playerid][CarryingLog] == 0)
			{
				pvData[carid][cMetal] += 1;
			}
			else if(pData[playerid][CarryingLog] == 1)
			{
				pvData[carid][cCoal] += 1;
			}
		}
		LogStorage[vehicleid][ pData[playerid][CarryingLog] ]++;
		Info(playerid, "MINING: Loaded %s.", type);
		ApplyAnimation(playerid, "CARRY", "putdwn05", 4.1, 0, 1, 1, 0, 0, 1);
		Player_RemoveLog(playerid);
		return 1;
	}
	if(checkpointid == ShowRoomCP)
	{
		ShowPlayerDialog(playerid, DIALOG_BUYPVCP, DIALOG_STYLE_LIST, "{7fffd4}GTA:Flaretta Showroom", "Motorcycle\nMobil\nKendaraan Unik\nKendaraan Job", "Select", "Cancel");
	}
	if(checkpointid == ShowRoomCPRent)
	{
		new str[1024];
		format(str, sizeof(str), "Kendaraan\tHarga\n"WHITE_E"%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days\n%s\t"LG_E"$5.00 / one days",
		GetVehicleModelName(414),
		GetVehicleModelName(455),
		GetVehicleModelName(456),
		GetVehicleModelName(498),
		GetVehicleModelName(499),
		GetVehicleModelName(609),
		GetVehicleModelName(478),
		GetVehicleModelName(422),
		GetVehicleModelName(543),
		GetVehicleModelName(554),
		GetVehicleModelName(525),
		GetVehicleModelName(438),
		GetVehicleModelName(420)
		);

		ShowPlayerDialog(playerid, DIALOG_RENT_JOBCARS, DIALOG_STYLE_TABLIST_HEADERS, "Rent Job Cars", str, "Rent", "Close");
	}
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
	if(Job_OnCheckpoint(playerid)) return 1;
	// Checkpoint GPS/penanda lokasi: selalu hilang saat sampai
	if(gGpsCP[playerid] && IsPlayerInRangeOfPoint(playerid, gGpsPos[playerid][3] + 3.0, gGpsPos[playerid][0], gGpsPos[playerid][1], gGpsPos[playerid][2]))
	{
		gGpsCP[playerid] = false;
		DisablePlayerRaceCheckpoint(playerid);
		pData[playerid][pGpsActive] = 0;
		pData[playerid][pTrackCar] = 0;
		pData[playerid][pTrackHouse] = 0;
		pData[playerid][pTrackVending] = 0;
		pData[playerid][pTrackBisnis] = 0;
		pData[playerid][pWaypoint] = 0;
		for(new i = 0; i < 7; i++) PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][i]);
		PlayerTextDrawHide(playerid, lokasigps[playerid]);
		PlayerTextDrawHide(playerid, valuegps[playerid]);
		Info(playerid, "Anda telah sampai di lokasi tujuan.");
		return 1;
	}
	if (pData[playerid][pStatusTrailer] && pCheckpointSet[playerid] && pData[playerid][pHauling] > -1)
	{
		DisablePlayerRaceCheckpoint(playerid);
		Info(playerid, "Gunakan /gps > My Mission > My Mission (trucker)");
		pCheckpointSet[playerid] = false;
	}
	if(InRace[playerid] && RaceIndex[playerid] != -1)
	{
		RaceIndex[playerid]++;
		if(RaceIndex[playerid] < 9)
		{
			SetPlayerRaceCheckpoint(playerid, 0, RacePos[RaceWith[playerid]][RaceIndex[playerid]][0], RacePos[RaceWith[playerid]][RaceIndex[playerid]][1], RacePos[RaceWith[playerid]][RaceIndex[playerid]][2], RacePos[RaceWith[playerid]][RaceIndex[playerid]+1][0], RacePos[RaceWith[playerid]][RaceIndex[playerid]+1][1], RacePos[RaceWith[playerid]][RaceIndex[playerid]+1][2], 5.0);
		}
		else
		{
			for(new i = 0; i < MAX_ROUTE; i++)
			{
				RacePos[playerid][i][0] = 0;
				RacePos[playerid][i][1] = 0;
				RacePos[playerid][i][2] = 0;
			}
			InRace[playerid] = false;
			RaceIndex[playerid] = -1;
			RaceWith[playerid] = INVALID_PLAYER_ID;
			DisablePlayerRaceCheckpoint(playerid);
			GameTextForPlayer(playerid, "Balapan Finish!", 3000, 5);
		}
		return 1;
	}
	if(KerjaSweeper[playerid])
	{
		if(IsPlayerInAnyVehicle(playerid))
		{
			if(SweeperSteps[playerid][0])
			{
				if(SweeperRute[SweeperSteps[playerid][0]][sweeper_rute] == 0 && SweeperRute[SweeperSteps[playerid][0]][sweeper_finish] == 0)
				{
					PlayerPlaySound(playerid, 1056, 0, 0, 0);
					SweeperSteps[playerid][0]++;
					switch(SweeperRute[SweeperSteps[playerid][0]][sweeper_finish])
					{
						case 0: SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][0]][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]][sweeper_posz], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posz], 5);
						case 1: SetPlayerRaceCheckpoint(playerid, 1, SweeperRute[SweeperSteps[playerid][0]][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]][sweeper_posz], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][0]+1][sweeper_posz], 5);
					}
					return 1;
				}
				else if(SweeperRute[SweeperSteps[playerid][0]][sweeper_rute] == 0 && SweeperRute[SweeperSteps[playerid][0]][sweeper_finish] == 1)
				{
					DialogSweeper[0] = false; // Dialog 0 telah di pilih
					DialogSaya[playerid][0] = false;
					AddPlayerSalary(playerid, "Sidejob(Sweeper)", 1200);
					SendClientMessageEx(playerid, COLOR_ARWIN, "SIDEJOB: "GREEN_E"$12.00 "WHITE_E"upah sweeper masuk salary, cek /mysalary");
					pData[playerid][pSweeperTime] = 600;
					KerjaSweeper[playerid] = 0;
					DisablePlayerRaceCheckpoint(playerid);
					SweeperSteps[playerid][0] = 0;
					pData[playerid][pInsidejob] = 0;
					SetVehicleToRespawn(GetPlayerVehicleID(playerid));
				}
			}
			if(SweeperSteps[playerid][1])
			{
				if(SweeperRute[SweeperSteps[playerid][1]][sweeper_rute] == 1 && SweeperRute[SweeperSteps[playerid][1]][sweeper_finish] == 0)
				{
					PlayerPlaySound(playerid, 1056, 0, 0, 0);
					SweeperSteps[playerid][1]++;
					switch(SweeperRute[SweeperSteps[playerid][1]][sweeper_finish])
					{
						case 0: SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][1]][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]][sweeper_posz], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posz], 5);
						case 1: SetPlayerRaceCheckpoint(playerid, 1, SweeperRute[SweeperSteps[playerid][1]][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]][sweeper_posz], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][1]+1][sweeper_posz], 5);
					}
					return 1;
				}
				else if(SweeperRute[SweeperSteps[playerid][1]][sweeper_rute] == 1 && SweeperRute[SweeperSteps[playerid][1]][sweeper_finish] == 1)
				{
					DialogSweeper[1] = false; // Dialog 0 telah di pilih
					DialogSaya[playerid][1] = false;
					AddPlayerSalary(playerid, "Sidejob(Sweeper)", 1200);
					SendClientMessageEx(playerid, COLOR_ARWIN, "SIDEJOB: "GREEN_E"$12.00 "WHITE_E"upah sweeper masuk salary, cek /mysalary");
					pData[playerid][pSweeperTime] = 600;
					KerjaSweeper[playerid] = 0;
					DisablePlayerRaceCheckpoint(playerid);
					pData[playerid][pInsidejob] = 0;
					SweeperSteps[playerid][1] = 0;
					SetVehicleToRespawn(GetPlayerVehicleID(playerid));
				}
			}
			if(SweeperSteps[playerid][2])
			{
				if(SweeperRute[SweeperSteps[playerid][2]][sweeper_rute] == 2 && SweeperRute[SweeperSteps[playerid][2]][sweeper_finish] == 0)
				{
					PlayerPlaySound(playerid, 1056, 0, 0, 0);
					SweeperSteps[playerid][2]++;
					switch(SweeperRute[SweeperSteps[playerid][2]][sweeper_finish])
					{
						case 0: SetPlayerRaceCheckpoint(playerid, 0, SweeperRute[SweeperSteps[playerid][2]][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]][sweeper_posz], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]+1][sweeper_posz], 5);
						case 1: SetPlayerRaceCheckpoint(playerid, 1, SweeperRute[SweeperSteps[playerid][2]][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]][sweeper_posz], SweeperRute[SweeperSteps[playerid][2]][sweeper_posx], SweeperRute[SweeperSteps[playerid][2]][sweeper_posy], SweeperRute[SweeperSteps[playerid][2]][sweeper_posz], 5);
					}
					return 1;
				}
				else if(SweeperRute[SweeperSteps[playerid][2]][sweeper_rute] == 2 && SweeperRute[SweeperSteps[playerid][2]][sweeper_finish] == 1)
				{
					DialogSweeper[2] = false; // Dialog 0 telah di pilih
					DialogSaya[playerid][2] = false;
					AddPlayerSalary(playerid, "Sidejob(Sweeper)", 1200);
					SendClientMessageEx(playerid, COLOR_ARWIN, "SIDEJOB: "GREEN_E"$12.00 "WHITE_E"upah sweeper masuk salary, cek /mysalary");
					pData[playerid][pSweeperTime] = 600;
					KerjaSweeper[playerid] = 0;
					DisablePlayerRaceCheckpoint(playerid);
					pData[playerid][pInsidejob] = 0;
					SweeperSteps[playerid][2] = 0;
					SetVehicleToRespawn(GetPlayerVehicleID(playerid));
				}
			}
		}
	}
	if(SedangHauling[playerid] > 0)
	{
		if(SedangHauling[playerid] == 1)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(-2471.2942, 783.0248, 35.1719));
			SedangHauling[playerid] = 2;
			SetPlayerRaceCheckpoint(playerid, 1, -2471.2942, 783.0248, 35.1719, -2471.2942, 783.0248, 35.1719, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 2)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Ocean Dock Export Delivered Cargo", 3000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[0] = false;
				DialogSaya[playerid][0] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 3)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(-576.2687, 2569.0842, 53.5156));
			SedangHauling[playerid] = 4;
			SetPlayerRaceCheckpoint(playerid, 1, -576.2687, 2569.0842, 53.5156, 576.2687, 2569.0842, 53.5156, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 4)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Ocean Dock Imports Delivered cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[1] = false;
				DialogSaya[playerid][1] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 5)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(1424.8624, 2333.4939, 10.8203));
			SedangHauling[playerid] = 6;
			SetPlayerRaceCheckpoint(playerid, 1, 1424.8624, 2333.4939, 10.8203, 1424.8624, 2333.4939, 10.8203, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 6)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Angel Pine Import Delivered cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[2] = false;
				DialogSaya[playerid][2] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		if(SedangHauling[playerid] == 7)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(1198.7153, 165.4331, 20.5056));
			SedangHauling[playerid] = 8;
			SetPlayerRaceCheckpoint(playerid, 1, 1198.7153, 165.4331, 20.5056, 1198.7153, 165.4331, 20.5056, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 8)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Angel Pine Export Delivered cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[3] = false;
				DialogSaya[playerid][3] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 9)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(1201.5385, 171.6184, 20.5035));
			SedangHauling[playerid] = 10;
			SetPlayerRaceCheckpoint(playerid, 1, 1201.5385, 171.6184, 20.5035, 1201.5385, 171.6184, 20.5035, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 10)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Chilliad Deport Delivered Cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[4] = false;
				DialogSaya[playerid][4] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 11)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(2786.8313, -2417.9558, 13.6339));
			SedangHauling[playerid] = 12;
			SetPlayerRaceCheckpoint(playerid, 1, 2786.8313, -2417.9558, 13.6339, 2786.8313, -2417.9558, 13.6339, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 12)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Chilliad Deport Delivered Cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[5] = false;
				DialogSaya[playerid][5] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 13)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(1613.7815, 2236.2046, 10.3787));
			SedangHauling[playerid] = 14;
			SetPlayerRaceCheckpoint(playerid, 1, 1613.7815, 2236.2046, 10.3787, 1613.7815, 2236.2046, 10.3787, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 14)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Easter Import Delivered Cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[6] = false;
				DialogSaya[playerid][6] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 15)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(2415.7803, -2470.1309, 13.6300));
			SedangHauling[playerid] = 16;
			SetPlayerRaceCheckpoint(playerid, 1, 2415.7803, -2470.1309, 13.6300, 2415.7803, -2470.1309, 13.6300, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 16)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Bluebbery Export Delivered Cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[7] = false;
				DialogSaya[playerid][7] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 17)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(-980.1684, -713.3505, 32.0078));
			SedangHauling[playerid] = 18;
			SetPlayerRaceCheckpoint(playerid, 1, -980.1684, -713.3505, 32.0078, -980.1684, -713.3505, 32.0078, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 18)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Last Venturas Deport Delivered Cargo", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[8] = false;
				DialogSaya[playerid][8] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
		else if(SedangHauling[playerid] == 19)
		{
			DisablePlayerRaceCheckpoint(playerid);
			SendCustomMessage(playerid, "TRUCKING","Attach the trailer to your vehicle to order Location "YELLOW_E"%s", GetLocation(-2226.1292, -2315.1055, 30.6045));
			SedangHauling[playerid] = 20;
			SetPlayerRaceCheckpoint(playerid, 1, -2226.1292, -2315.1055, 30.6045, -2226.1292, -2315.1055, 30.6045, 10.0);
			return 1;
		}
		else if(SedangHauling[playerid] == 20)
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SedangHauling[playerid] = 0;
				AddPlayerSalary(playerid, "Last Venturas Fuel Gas", 30000);
				pData[playerid][pDelaytruck] += 1800;
				new rand = randomex(5, 10);
				pData[playerid][pSkillsTruck] += rand;
				DialogHauling[9] = false;
				DialogSaya[playerid][9] = false;
				DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
				SendClientMessageEx(playerid, COLOR_ARWIN, "SALARY: "WHITE_E"Your salary statement has been update, please check command "YELLOW_E"'/salary'");
				return 1;
			}
		}
	}
	switch(pData[playerid][pCheckPoint])
	{
		case CHECKPOINT_BAGGAGE:
		{
			if(pData[playerid][pBaggage] > 0)
			{
				if(pData[playerid][pBaggage] == 1)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 2;
					SetPlayerRaceCheckpoint(playerid, 1, 1524.4792, -2435.2844, 13.2118, 1524.4792, -2435.2844, 13.2118, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 2)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 3;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2087.7998, -2392.8328, 13.2083, 2087.7998, -2392.8328, 13.2083, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 2087.7998, -2392.8328, 13.2083, 179.9115, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 3)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 4;
					SetPlayerRaceCheckpoint(playerid, 1, 1605.2043, -2435.4360, 13.2153, 1605.2043, -2435.4360, 13.2153, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 4)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 5;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2006.6425, -2340.5103, 13.2045, 2006.6425, -2340.5103, 13.2045, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 2006.6425, -2340.5103, 13.2045, 90.0068, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 5)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 6;
					SetPlayerRaceCheckpoint(playerid, 1, 1684.9463, -2435.2239, 13.2137, 1684.9463, -2435.2239, 13.2137, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 6)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 7;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2006.4136, -2273.7458, 13.2012, 2006.4136, -2273.7458, 13.2012, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 2006.4136, -2273.7458, 13.2012, 92.4049, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 7)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 8;
					SetPlayerRaceCheckpoint(playerid, 1, 1765.8700, -2435.1189, 13.2090, 1765.8700, -2435.1189, 13.2090, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 8)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 9;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2056.9043, -2392.0959, 13.2038, 2056.9043, -2392.0959, 13.2038, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 2056.9043, -2392.0959, 13.2038, 179.4666, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 9)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 10;
					SetPlayerRaceCheckpoint(playerid, 1, 1524.1018, -2435.0664, 13.2139, 1524.1018, -2435.0664, 13.2139, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 10)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 11;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint terakhir di GPSmu, Untuk mendapatkan gajimu!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2099.8982, -2200.7234, 13.2042, 2099.8982, -2200.7234, 13.2042, 5.0);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 11)
				{
					new vehicleid = GetPlayerVehicleID(playerid);
					DisablePlayerRaceCheckpoint(playerid);
					pData[playerid][pBaggage] = 0;
					pData[playerid][pDelayBaggage] += 1200;
					pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
					DialogBaggage[0] = false;
					MyBaggage[playerid][0] = false;
					AddPlayerSalary(playerid, "Job(Baggage)", 4000);
					Info(playerid, "Job(Baggage) telah masuk ke pending salary anda!");
					RemovePlayerFromVehicle(playerid);
					SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					return 1;
				}
				//RUTE BAGGGAGE 2
				else if(pData[playerid][pBaggage] == 12)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 13;
					SetPlayerRaceCheckpoint(playerid, 1, 1891.7626, -2638.8113, 13.2074, 1891.7626, -2638.8113, 13.2074, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 13)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 14;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2007.5886, -2406.7236, 13.2065, 2007.5886, -2406.7236, 13.2065, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 2007.5886, -2406.7236, 13.2065, 85.9836, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 14)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 15;
					SetPlayerRaceCheckpoint(playerid, 1, 1822.6267, -2637.9224, 13.2049, 1822.6267, -2637.9224, 13.2049, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 15)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 16;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2007.2054, -2358.0920, 13.2030, 2007.2054, -2358.0920, 13.2030, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 2007.2054, -2358.0920, 13.2030, 89.7154, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 16)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 17;
					SetPlayerRaceCheckpoint(playerid, 1, 1617.9980, -2638.5725, 13.2034, 1617.9980, -2638.5725, 13.2034, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 17)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 18;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 1874.9221, -2348.8616, 13.2039, 1874.9221, -2348.8616, 13.2039, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 1874.9221, -2348.8616, 13.2039, 274.8172, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 18)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 19;
					SetPlayerRaceCheckpoint(playerid, 1, 1681.0703, -2638.5410, 13.2045, 1681.0703, -2638.5410, 13.2045, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 19)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 20;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 1424.8074, -2415.5378, 13.2094, 1424.8074, -2415.5378, 13.2094, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 1424.8074, -2415.5378, 13.2094, 268.7459, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 20)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 21;
					SetPlayerRaceCheckpoint(playerid, 1, 1755.4872, -2639.1306, 13.2014, 1755.4872, -2639.1306, 13.2014, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 21)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 22;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint terakhir di GPSmu, Untuk mendapatkan gajimu!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2110.0212, -2211.1377, 13.2008, 2110.0212, -2211.1377, 13.2008, 5.0);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 22)
				{
					new vehicleid = GetPlayerVehicleID(playerid);
					DisablePlayerRaceCheckpoint(playerid);
					pData[playerid][pBaggage] = 0;
					pData[playerid][pDelayBaggage] += 1200;
					pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
					DialogBaggage[1] = false;
					MyBaggage[playerid][1] = false;
					AddPlayerSalary(playerid, "Job(Baggage)", 4000);
					Info(playerid, "Job(Baggage) telah masuk ke pending salary anda!");
					RemovePlayerFromVehicle(playerid);
					SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					return 1;
				}
				//RUTE BAGGAGE 3
				else if(pData[playerid][pBaggage] == 23)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 24;
					SetPlayerRaceCheckpoint(playerid, 1, 1509.5022, -2431.4277, 13.2163, 1509.5022, -2431.4277, 13.2163, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 24)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 25;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 1913.4680, -2678.1877, 13.2135, 1913.4680, -2678.1877, 13.2135, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 1913.4680, -2678.1877, 13.2135, 358.3546, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 25)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 26;
					SetPlayerRaceCheckpoint(playerid, 1, 1591.0934, -2432.3208, 13.2094, 1591.0934, -2432.3208, 13.2094, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 26)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 27;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 1593.1262, -2685.6423, 13.2016, 1593.1262, -2685.6423, 13.2016, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 1593.1262, -2685.6423, 13.2016, 359.1027, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 27)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 28;
					SetPlayerRaceCheckpoint(playerid, 1, 1751.1523, -2432.6274, 13.2132, 1751.1523, -2432.6274, 13.2132, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 28)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 29;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 1706.6799, -2686.6472, 13.2031, 1706.6799, -2686.6472, 13.2031, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(607, 1706.6799, -2686.6472, 13.2031, 358.5210, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 29)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 30;
					SetPlayerRaceCheckpoint(playerid, 1, 1892.2029, -2344.9568, 13.2069, 1892.2029, -2344.9568, 13.2069, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 30)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 31;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint selanjutnya di GPSmu, Untuk mengambil muatan!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2160.3184, -2390.0625, 13.2055, 2160.3184, -2390.0625, 13.2055, 5.0);
						pData[playerid][pTrailerBaggage] = CreateVehicle(606, 2160.3184, -2390.0625, 13.2055, 157.5291, 1, 1, -1);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 31)
				{
					DisablePlayerRaceCheckpoint(playerid);
					SendClientMessageEx(playerid, COLOR_LBLUE,"[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mengirim muatan!.");
					pData[playerid][pBaggage] = 32;
					SetPlayerRaceCheckpoint(playerid, 1, 1891.8900, -2261.1121, 13.2071, 1891.8900, -2261.1121, 13.2071, 5.0);
					return 1;
				}
				else if(pData[playerid][pBaggage] == 32)
				{
					if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBaggage] = 33;
						DestroyVehicle(GetVehicleTrailer(GetPlayerVehicleID(playerid)));
						SendClientMessageEx(playerid, COLOR_LBLUE, "[BAGGAGE]: {FFFFFF}Pergi ke checkpoint di GPSmu, Untuk mendapatkan gajimu!.");
						SetPlayerRaceCheckpoint(playerid, 1, 2087.1458, -2192.2161, 13.2047, 2087.1458, -2192.2161, 13.2047, 5.0);
						return 1;
					}
				}
				else if(pData[playerid][pBaggage] == 33)
				{
					new vehicleid = GetPlayerVehicleID(playerid);
					DisablePlayerRaceCheckpoint(playerid);
					pData[playerid][pBaggage] = 0;
					pData[playerid][pDelayBaggage] += 1200;
					pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
					DialogBaggage[2] = false;
					MyBaggage[playerid][2] = false;
					AddPlayerSalary(playerid, "Job(Baggage)", 4000);
					Info(playerid, "Job(Baggage) telah masuk ke pending salary anda!");
					RemovePlayerFromVehicle(playerid);
					SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					return 1;
				}
			}
		}
		case CHECKPOINT_DRIVELIC:
		{
			if(pData[playerid][pInDriveLic] == DMV_MOTOR)
			{
				if(pData[playerid][pDriveLicApp] == 1)
				{
					pData[playerid][pDriveLicApp] = 2;
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint2, dmvpoint2, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 2)
				{
					pData[playerid][pDriveLicApp] = 3;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint3, dmvpoint3, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 3)
				{
					pData[playerid][pDriveLicApp] = 4;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint4, dmvpoint4, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 4)
				{
					pData[playerid][pDriveLicApp] = 5;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint5, dmvpoint5, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 5)
				{
					pData[playerid][pDriveLicApp] = 6;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint6, dmvpoint6, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 6)
				{
					pData[playerid][pDriveLicApp] = 7;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint7, dmvpoint7, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 7)
				{
					pData[playerid][pDriveLicApp] = 8;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint8, dmvpoint8, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 8)
				{
					pData[playerid][pDriveLicApp] = 9;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint9, dmvpoint9, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 9)
				{
					pData[playerid][pDriveLicApp] = 10;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint10, dmvpoint10, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 10)
				{
					pData[playerid][pDriveLicApp] = 11;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint11, dmvpoint11, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 11)
				{
					pData[playerid][pDriveLicApp] = 12;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint12, dmvpoint12, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 12)
				{
					pData[playerid][pDriveLicApp] = 13;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint13, dmvpoint13, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 13)
				{
					pData[playerid][pDriveLicApp] = 14;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint14, dmvpoint14, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 14)
				{
					pData[playerid][pDriveLicApp] = 15;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint15, dmvpoint15, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 15)
				{
					pData[playerid][pDriveLicApp] = 16;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmvpoint16, dmvpoint16, 1.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 16)
				{
					new vehicleid = GetPlayerVehicleID(playerid);
					pData[playerid][pDriveLicApp] = 0;
					pData[playerid][pInDriveLic] = 0;
					pData[playerid][pInDriveLic] = 0;
					pData[playerid][pDriveLicApp] = 0;
					pData[playerid][pDriveLic] = DMV_MOTOR;
					pData[playerid][pDriveLicTime] = gettime() + (30 * 86400);
					pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
					DisablePlayerRaceCheckpoint(playerid);
					GivePlayerMoneyEx(playerid, -700);
					Server_AddMoney(700);
					Info(playerid, "Selamat kamu telah berhasil membuat SIM");
					RemovePlayerFromVehicle(playerid);
					SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					return 1;
				}
			}
			if(pData[playerid][pInDriveLic] == DMV_MOBIL)
			{
				if(pData[playerid][pDriveLicApp] == 1)
				{
					pData[playerid][pDriveLicApp] = 2;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint2, dmv_mobilpoint2, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 2)
				{
					pData[playerid][pDriveLicApp] = 3;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint3, dmv_mobilpoint3, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 3)
				{
					pData[playerid][pDriveLicApp] = 4;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint4, dmv_mobilpoint4, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 4)
				{
					pData[playerid][pDriveLicApp] = 5;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint5, dmv_mobilpoint5, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 5)
				{
					pData[playerid][pDriveLicApp] = 6;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint6, dmv_mobilpoint6, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 6)
				{
					pData[playerid][pDriveLicApp] = 7;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint7, dmv_mobilpoint7, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 7)
				{
					pData[playerid][pDriveLicApp] = 8;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint8, dmv_mobilpoint8, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 8)
				{
					pData[playerid][pDriveLicApp] = 9;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint9, dmv_mobilpoint9, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 9)
				{
					pData[playerid][pDriveLicApp] = 10;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint10, dmv_mobilpoint10, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 10)
				{
					pData[playerid][pDriveLicApp] = 11;
					DisablePlayerRaceCheckpoint(playerid);
					SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint11, dmv_mobilpoint11, 5.0);
					return 1;
				}
				else if(pData[playerid][pDriveLicApp] == 11)
				{
					new vehicleid = GetPlayerVehicleID(playerid);
					pData[playerid][pDriveLicApp] = 0;
					pData[playerid][pInDriveLic] = 0;
					pData[playerid][pDriveLicMobil] = DMV_MOBIL;
					pData[playerid][pDriveLicCarTime] = gettime() + (30 * 86400);
					pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
					DisablePlayerRaceCheckpoint(playerid);
					GivePlayerMoneyEx(playerid, -200);
					Server_AddMoney(700);
					Info(playerid, "Selamat kamu telah berhasil membuat SIM");
					RemovePlayerFromVehicle(playerid);
					SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					return 1;
				}

			}
		}
		case CHECKPOINT_BUS:
		{
			if(pData[playerid][pSideJob] == 2)
			{
				new vehicleid = GetPlayerVehicleID(playerid);
				if(GetVehicleModel(vehicleid) == 431)
				{
					if(pData[playerid][pBus] == 1)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 2;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint2, buspoint2, 5.0);
					}
					else if(pData[playerid][pBus] == 2)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 3;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint3, buspoint3, 5.0);
					}
					else if(pData[playerid][pBus] == 3)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 4;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint4, buspoint4, 5.0);
					}
					else if(pData[playerid][pBus] == 4)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 5;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint5, buspoint5, 5.0);
					}
					else if(pData[playerid][pBus] == 5)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 6;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint6, buspoint6, 5.0);
					}
					else if(pData[playerid][pBus] == 6)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 7;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint7, buspoint7, 5.0);
					}
					else if(pData[playerid][pBus] == 7)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 8;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint8, buspoint8, 5.0);
					}
					else if(pData[playerid][pBus] == 8)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 9;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint9, buspoint9, 5.0);
					}
					else if(pData[playerid][pBus] == 9)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 10;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint10, buspoint10, 5.0);
					}
					else if(pData[playerid][pBus] == 10)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 11;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint11, buspoint11, 5.0);
					}
					else if(pData[playerid][pBus] == 11)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 12;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint12, buspoint12, 5.0);
					}
					else if(pData[playerid][pBus] == 12)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 13;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint13, buspoint13, 5.0);
					}
					else if(pData[playerid][pBus] == 13)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 14;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint14, buspoint14, 5.0);
					}
					else if(pData[playerid][pBus] == 14)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 15;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint15, buspoint15, 5.0);
					}
					else if(pData[playerid][pBus] == 15)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 16;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint16, buspoint16, 5.0);
					}
					else if(pData[playerid][pBus] == 16)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 17;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint17, buspoint17, 5.0);
					}
					else if(pData[playerid][pBus] == 17)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 18;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint18, buspoint18, 5.0);
					}
					else if(pData[playerid][pBus] == 18)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 19;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint19, buspoint19, 5.0);
					}
					else if(pData[playerid][pBus] == 19)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 20;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint20, buspoint20, 5.0);
					}
					else if(pData[playerid][pBus] == 20)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 21;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint21, buspoint21, 5.0);
					}
					else if(pData[playerid][pBus] == 21)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 22;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint22, buspoint22, 5.0);
					}
					else if(pData[playerid][pBus] == 22)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 23;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint23, buspoint23, 5.0);
					}
					else if(pData[playerid][pBus] == 23)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 24;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint24, buspoint24, 5.0);
					}
					else if(pData[playerid][pBus] == 24)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 25;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint25, buspoint25, 5.0);
					}
					else if(pData[playerid][pBus] == 25)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 26;
						SetPlayerRaceCheckpoint(playerid, 2, buspoint26, buspoint26, 5.0);
					}
					else if(pData[playerid][pBus] == 26)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 27;
						SetPlayerRaceCheckpoint(playerid, 1, buspoint27, buspoint27, 5.0);
					}
					else if(pData[playerid][pBus] == 27)
					{
						pData[playerid][pBus] = 0;
						pData[playerid][pSideJob] = 0;
						pData[playerid][pInsidejob] = 0;
						pData[playerid][pBusTime] = 900;
						pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
						DisablePlayerRaceCheckpoint(playerid);
						AddPlayerSalary(playerid, "Sidejob(Bus)", 3000);
						Info(playerid, "Sidejob(Bus) telah masuk ke pending salary anda!");
						RemovePlayerFromVehicle(playerid);
						SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					}
					else if(pData[playerid][pBus] == 28)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 29;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus3, cpbus3, 5.0);
					}
					else if(pData[playerid][pBus] == 29)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 30;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus4, cpbus4, 5.0);
					}
					else if(pData[playerid][pBus] == 30)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 31;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus5, cpbus5, 5.0);
					}
					else if(pData[playerid][pBus] == 31)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 32;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus6, cpbus6, 5.0);
					}
					else if(pData[playerid][pBus] == 32)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 33;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus7, cpbus7, 5.0);
					}
					else if(pData[playerid][pBus] == 33)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 34;
						SetPlayerRaceCheckpoint(playerid, 2, cpbus8, cpbus8, 5.0);
					}
					else if(pData[playerid][pBus] == 34)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pBus] = 35;
						SetPlayerRaceCheckpoint(playerid, 1, cpbus9, cpbus9, 5.0);
					}
					else if(pData[playerid][pBus] == 35)
					{
						pData[playerid][pBus] = 0;
						pData[playerid][pSideJob] = 0;
						pData[playerid][pInsidejob] = 0;
						pData[playerid][pBusTime] = 900;
						pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
						DisablePlayerRaceCheckpoint(playerid);
						AddPlayerSalary(playerid, "Sidejob(Bus)", 4000);
						Info(playerid, "Sidejob(Bus) telah masuk ke pending salary anda!");
						RemovePlayerFromVehicle(playerid);
						SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					}
				}
			}
		}
		case CHECKPOINT_FORKLIFTER:
		{
			if(pData[playerid][pSideJob] == 3)
			{
				new vehicleid = GetPlayerVehicleID(playerid);
				if(GetVehicleModel(vehicleid) == 530)
				{
					if(pData[playerid][pForklifter] == 1)
					{
						pData[playerid][pForklifter] = 2;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterLoadStatus] = 1;
						pData[playerid][pForklifterLoad] = SetTimerEx("ForklifterLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 2)
					{
						pData[playerid][pForklifter] = 3;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterUnLoadStatus] = 1;
						pData[playerid][pForklifterUnLoad] = SetTimerEx("ForklifterUnLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Unloaded...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 3)
					{
						pData[playerid][pForklifter] = 4;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterLoadStatus] = 1;
						pData[playerid][pForklifterLoad] = SetTimerEx("ForklifterLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 4)
					{
						pData[playerid][pForklifter] = 5;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterUnLoadStatus] = 1;
						pData[playerid][pForklifterUnLoad] = SetTimerEx("ForklifterUnLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Unloaded...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 5)
					{
						pData[playerid][pForklifter] = 6;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterLoadStatus] = 1;
						pData[playerid][pForklifterLoad] = SetTimerEx("ForklifterLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 6)
					{
						pData[playerid][pForklifter] = 7;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterUnLoadStatus] = 1;
						pData[playerid][pForklifterUnLoad] = SetTimerEx("ForklifterUnLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Unloaded...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 7)
					{
						pData[playerid][pForklifter] = 8;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterLoadStatus] = 1;
						pData[playerid][pForklifterLoad] = SetTimerEx("ForklifterLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 8)
					{
						pData[playerid][pForklifter] = 9;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterUnLoadStatus] = 1;
						pData[playerid][pForklifterUnLoad] = SetTimerEx("ForklifterUnLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Unloaded...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 9)
					{
						pData[playerid][pForklifter] = 10;
						TogglePlayerControllable(playerid, 0);
						pData[playerid][pForklifterLoadStatus] = 1;
						pData[playerid][pForklifterLoad] = SetTimerEx("ForklifterLoadBox", 1000, true, "i", playerid);
						PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Loading...");
						PlayerTextDrawShow(playerid, ActiveTD[playerid]);
						ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);
					}
					else if(pData[playerid][pForklifter] == 10)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pForklifter] = 11;
						DestroyDynamicObject(VehicleObject[vehicleid]);
						VehicleObject[vehicleid] = INVALID_OBJECT_ID;
						SetPlayerRaceCheckpoint(playerid, 1, forpoint3, forpoint3, 4.0);
					}
					else if(pData[playerid][pForklifter] == 11)
					{
						pData[playerid][pSideJob] = 0;
						pData[playerid][pInsidejob] = 0;
						pData[playerid][pForklifter] = 0;
						pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
						pData[playerid][pForklifterTime] = 1800;
						DisablePlayerRaceCheckpoint(playerid);
						AddPlayerSalary(playerid, "Sidejob(Forklift)", 2500);
						Info(playerid, "Sidejob(Forklift) telah masuk ke pending salary anda!");
						RemovePlayerFromVehicle(playerid);
						SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
						return 1;
					}
				}
			}
		}
		case CHECKPOINT_MOWER:
		{
			if(pData[playerid][pSideJob] == 4)
			{
				new vehicleid = GetPlayerVehicleID(playerid);
				if(GetVehicleModel(vehicleid) == 572)
				{
					if(pData[playerid][pMower] == 1)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 2;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint2, mowerpoint2, 5.0);
					}
					else if(pData[playerid][pMower] == 2)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 3;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint3, mowerpoint3, 5.0);
					}
					else if(pData[playerid][pMower] == 3)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 4;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint4, mowerpoint4, 5.0);
					}
					else if(pData[playerid][pMower] == 4)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 5;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint5, mowerpoint5, 5.0);
					}
					else if(pData[playerid][pMower] == 5)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 6;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint6, mowerpoint6, 5.0);
					}
					else if(pData[playerid][pMower] == 6)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 7;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint7, mowerpoint7, 5.0);
					}
					else if(pData[playerid][pMower] == 7)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 8;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint8, mowerpoint8, 5.0);
					}
					else if(pData[playerid][pMower] == 8)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 9;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint9, mowerpoint9, 5.0);
					}
					else if(pData[playerid][pMower] == 9)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 10;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint10, mowerpoint10, 5.0);
					}
					else if(pData[playerid][pMower] == 10)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 11;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint11, mowerpoint11, 5.0);
					}
					else if(pData[playerid][pMower] == 11)
					{
						DisablePlayerRaceCheckpoint(playerid);
						pData[playerid][pMower] = 12;
						SetPlayerRaceCheckpoint(playerid, 2, mowerpoint12, mowerpoint12, 5.0);
					}
					else if(pData[playerid][pMower] == 12)
					{
						pData[playerid][pSideJob] = 0;
						pData[playerid][pMower] = 0;
						pData[playerid][pInsidejob] = 0;
						pData[playerid][pMowerTime] += 600;
						pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
						DisablePlayerRaceCheckpoint(playerid);
						AddPlayerSalary(playerid, "Sidejob(Mower)", 1500);
						Info(playerid, "Sidejob(Mower) telah masuk ke pending salary anda!");
						RemovePlayerFromVehicle(playerid);
						SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
					}
				}
			}
		}
		case CHECKPOINT_MISC:
		{
			pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
			DisablePlayerRaceCheckpoint(playerid);
		}
	}
	if(pData[playerid][pGpsActive] == 1)
	{
		pData[playerid][pGpsActive] = 0;
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(pData[playerid][pTrackCar] == 1)
	{
		Info(playerid, "Anda telah berhasil menemukan kendaraan anda!");
		pData[playerid][pTrackCar] = 0;
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(pData[playerid][pTrackHouse] == 1)
	{
		Info(playerid, "Anda telah berhasil menemukan rumah anda!");
		pData[playerid][pTrackHouse] = 0;
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(pData[playerid][pTrackVending] == 1)
	{
		Info(playerid, "Anda telah berhasil menemukan mesin vending anda!");
		pData[playerid][pTrackVending] = 0;
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(pData[playerid][pTrackBisnis] == 1)
	{
		Info(playerid, "Anda telah berhasil menemukan bisnis!");
		pData[playerid][pTrackBisnis] = 0;
		DisablePlayerRaceCheckpoint(playerid);
	}
	if(pData[playerid][pMission] > -1)
	{
		DisablePlayerRaceCheckpoint(playerid);
		Info(playerid, "/buy , /gps(My Mission) , /storeproduct.");
	}
	/*if(pData[playerid][pHauling] > -1)
	{
		if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
		{
			DisablePlayerRaceCheckpoint(playerid);
			Info(playerid, "'/storegas' untuk menyetor GasOilnya!");
		}
		else
		{
			if(IsPlayerInRangeOfPoint(playerid, 10.0, 335.66, 861.02, 21.01))
			{
				DisablePlayerRaceCheckpoint(playerid);
				SetPlayerCheckpoint(playerid, 336.70, 895.54, 20.40, 5.5);
				Info(playerid, "Silahkan ambil trailer dan menuju ke checkpoint untuk membeli GasOil!");
			}
			else
			{
				Error(playerid, "Kamu tidak membawa Trailer Gasnya, Silahkan ambil kembali trailernnya!");
			}
		}
	}*/
	return 1;
}

public OnPlayerEnterCheckpoint(playerid)
{
	// Pastikan checkpoint aktif hilang saat player memasukinya.
	// Jika job memiliki tujuan berikutnya, SetPlayerCheckpoint di bawah
	// akan memasang checkpoint baru.
	DisablePlayerCheckpoint(playerid);
	if(pData[playerid][pWaypoint])
	{
		pData[playerid][pWaypoint] = 0;

		DisablePlayerCheckpoint(playerid);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][0]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][1]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][2]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][3]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][4]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][5]);
		PlayerTextDrawHide(playerid, Lenzgpssystem[playerid][6]);
		PlayerTextDrawHide(playerid, lokasigps[playerid]);
		PlayerTextDrawHide(playerid, valuegps[playerid]);
	}
	new vehicleid = GetPlayerVehicleID(playerid);
	if(pData[playerid][pHauling] > -1)
	{
		if(IsPlayerInRangeOfPoint(playerid, 5.5, 336.70, 895.54, 20.40))
		{
			DisablePlayerCheckpoint(playerid);
			Info(playerid, "/buy, /gps(My Hauling), /storegas.");
		}
	}
	if(pData[playerid][CarryingLog] != -1)
	{
		if(GetPVarInt(playerid, "LoadingCooldown") > gettime()) return 1;
		new vehicleidnya = GetPVarInt(playerid, "LastVehicleID"), type[64], carid = -1;
		if(pData[playerid][CarryingLog] == 0)
		{
			type = "Metal";
		}
		else if(pData[playerid][CarryingLog] == 1)
		{
			type = "Coal";
		}
		else
		{
			type = "Unknown";
		}
		if(Vehicle_LogCount(vehicleidnya) >= LOG_LIMIT) return Error(playerid, "You can't load any more ores to this vehicle.");
		if((carid = Vehicle_Nearest2(playerid)) != -1)
		{
			if(pData[playerid][CarryingLog] == 0)
			{
				pvData[carid][cMetal] += 1;
			}
			else if(pData[playerid][CarryingLog] == 1)
			{
				pvData[carid][cCoal] += 1;
			}
		}
		LogStorage[vehicleidnya][ pData[playerid][CarryingLog] ]++;
		Info(playerid, "MINING: Loaded %s.", type);
		ApplyAnimation(playerid, "CARRY", "putdwn05", 4.1, 0, 1, 1, 0, 0, 1);
		Player_RemoveLog(playerid);
		DisablePlayerCheckpoint(playerid);
		return 1;
	}
	if(pData[playerid][pFindEms] != INVALID_PLAYER_ID)
	{
		pData[playerid][pFindEms] = INVALID_PLAYER_ID;
		DisablePlayerCheckpoint(playerid);
	}
	if(pData[playerid][pSideJob] == 2)
	{
		if(GetVehicleModel(vehicleid) == 431)
		{
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint1))
			{
				SetPlayerCheckpoint(playerid, buspoint2, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint2))
			{
				SetPlayerCheckpoint(playerid, buspoint3, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint3))
			{
				SetPlayerCheckpoint(playerid, buspoint4, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint4))
			{
				SetPlayerCheckpoint(playerid, buspoint5, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint5))
			{
				SetPlayerCheckpoint(playerid, buspoint6, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint6))
			{
				SetPlayerCheckpoint(playerid, buspoint7, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint7))
			{
				SetPlayerCheckpoint(playerid, buspoint8, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint8))
			{
				SetPlayerCheckpoint(playerid, buspoint9, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint9))
			{
				SetPlayerCheckpoint(playerid, buspoint10, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint10))
			{
				SetPlayerCheckpoint(playerid, buspoint11, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint11))
			{
				SetPlayerCheckpoint(playerid, buspoint12, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint12))
			{
				SetPlayerCheckpoint(playerid, buspoint13, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint13))
			{
				SetPlayerCheckpoint(playerid, buspoint14, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint14))
			{
				SetPlayerCheckpoint(playerid, buspoint15, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint15))
			{
				SetPlayerCheckpoint(playerid, buspoint16, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint16))
			{
				SetPlayerCheckpoint(playerid, buspoint17, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint17))
			{
				SetPlayerCheckpoint(playerid, buspoint18, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint18))
			{
				SetPlayerCheckpoint(playerid, buspoint19, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint19))
			{
				SetPlayerCheckpoint(playerid, buspoint20, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint20))
			{
				SetPlayerCheckpoint(playerid, buspoint21, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint21))
			{
				SetPlayerCheckpoint(playerid, buspoint22, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint22))
			{
				SetPlayerCheckpoint(playerid, buspoint23, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint23))
			{
				SetPlayerCheckpoint(playerid, buspoint24, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint24))
			{
				SetPlayerCheckpoint(playerid, buspoint25, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint25))
			{
				SetPlayerCheckpoint(playerid, buspoint26, 7.0);
			}
			if (IsPlayerInRangeOfPoint(playerid, 7.0,buspoint26))
			{
				SetPlayerCheckpoint(playerid, buspoint27, 7.0);
			}
			if(IsPlayerInRangeOfPoint(playerid, 7.0,buspoint27))
			{
				pData[playerid][pSideJob] = 0;
				pData[playerid][pInsidejob] = 0;
				pData[playerid][pBusTime] = 900;
				DisablePlayerCheckpoint(playerid);
				AddPlayerSalary(playerid, "Sidejob(Bus)", 2000);
				Info(playerid, "Sidejob(Bus) telah masuk ke pending salary anda!");
				RemovePlayerFromVehicle(playerid);
				SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
			}
		}

	}
	return 1;
}

forward JobForklift(playerid);
public JobForklift(playerid)
{
	TogglePlayerControllable(playerid, 1);
	GameTextForPlayer(playerid, "~w~SELESAI!", 5000, 3);
}
forward TimeBorax(playerid);
public TimeBorax(playerid)
{
	TogglePlayerControllable(playerid, 1);
	ClearAnimations(playerid);
	pData[playerid][pBorax] += 1;
	GameTextForPlayer(playerid,"~b~+1 Gram~w~Borax", 3000, 0);
	return 1;
}
forward TimeBorax1(playerid);
public TimeBorax1(playerid)
{
	TogglePlayerControllable(playerid, 1);
	ClearAnimations(playerid);
	if(pData[playerid][pMarijuana] >= MAX_ILEGAL) return Error(playerid, "Maksimal marijuana %d.", MAX_ILEGAL);
	pData[playerid][pBorax] -= 1;
	pData[playerid][pMarijuana] += 1;
	GivePlayerMoneyEx(playerid, -500);
	GameTextForPlayer(playerid,"~r~-$ ~w~5.00", 3000, 0);
	SendClientMessage(playerid, COLOR_BLUE, "1 Gram Borax Dibayar 5.000");
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(PRESSED(KEY_YES))
	{
		if(pData[playerid][pFamily] == -1)
		return Error(playerid, "Anda bukan anggota family");
		if(IsPlayerInRangeOfPoint(playerid, 2.0, -385.907196, -1148.421752, 68.400215))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -389.015380, -1146.934570, 68.395034))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -394.316650, -1146.747192, 68.396064))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -394.779449, -1152.953613, 68.47364))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -389.776153, -1151.483642, 68.477157))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -384.898223, -1153.914794, 68.517623))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -392.799346, -1139.480957, 68.181159))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		else if(IsPlayerInRangeOfPoint(playerid, 2.0, -384.863433, -1139.250122, 68.413986))
		{
			TogglePlayerControllable(playerid, 0);
			SetTimerEx("TimeBorax", 10000, false, "d", playerid);
			ApplyAnimation(playerid, "ROB_BANK", "CAT_Safe_Rob", 4.0, 1, 0, 0, 0, 0, 1);
			SendClientMessage(playerid, COLOR_BLUE, "Proses Mengumpulkan Borax");
		}
		if(pData[playerid][pBorax] > 0){
			if(IsPlayerInRangeOfPoint(playerid, 2.0, -383.1362, -1040.1832, 58.9145))
			{
				TogglePlayerControllable(playerid, 0);
				SetTimerEx("TimeBorax1", 10000, false, "d", playerid);
				ApplyAnimation(playerid,"INT_HOUSE","wash_up",4.0, 1, 0, 0, 0, 0,1);
				GameTextForPlayer(playerid,"~b~Proses Borax...", 10000, 0);
			}
		}
		else{
			Error(playerid, "Kamu Belum Punya Borax 1 pun");
		}
	}
	if(PRESSED(KEY_WALK) && GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
	{
		foreach(new i : Parks)
		{
			if(IsPlayerInRangeOfPoint(playerid, 4.0, ppData[i][parkX], ppData[i][parkY], ppData[i][parkZ]))
			{
				return callcmd::pickupveh(playerid);
			}
		}
	}
	if(PRESSED(KEY_CROUCH))
	{
		foreach(new i : Parks)
		{
			if(IsPlayerInRangeOfPoint(playerid, 4.0, ppData[i][parkX], ppData[i][parkY], ppData[i][parkZ]))
			{
				return callcmd::parkveh(playerid);
			}
		}
	}
	if((newkeys & KEY_FIRE))
	{
		//anti boren by jejeb
		if(GetPlayerWeapon(playerid) == 22)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 22);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 23)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 23);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 25)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 25);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 26)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 26);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 27)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 27);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 28)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 28);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 29)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 29);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 32)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 32);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 33)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 33);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 34)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 34);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 35)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 35);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 36)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 36);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 37)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 37);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 38)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 38);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 39)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 39);
	    	}
		}
		if(GetPlayerWeapon(playerid) == 40)
		{
			if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 40);
	    	}
		}
	    if(GetPlayerWeapon(playerid) == 24)
	    {
	    	if(pData[playerid][pCS] == 0 || pData[playerid][pLevel] < 3)
	    	{
	    		SendClientMessage(playerid, -1, "{FF0000}[System] {FFFF00}Anda tidak memiliki {FF0000}Character Story/Level kurang dari 3{FFFF00}, Dan senjata anda Telah Di Reset otomatis");
	    		ResetWeapon(playerid, 24);
	    	}
		}
	}
    if(newkeys & KEY_HANDBRAKE)
    {
        if(IsPlayerInRangeOfPoint(playerid, 4.0, 2351.1699, -1263.3860, 22.5091))
        {
            if(AdaYangSedangRob != 1)
            {
                new weaponid = GetPlayerWeapon(playerid);
                if(weaponid == 24 || weaponid == 25) //harus de ama sg yg bisa rob
                {
                    if(TimeRob > 0) return Servers(playerid, "Kamu Tidak Bisa Rob Bussines Karena Anda Sedang Cooldown Selama "YELLOW_E"%d Menit", TimeRob / 60);
                    AdaYangSedangRob = 1;
                    SendFactionMessage(1, COLOR_LB, "[ALARM]: "YELLOW_E"Electronic "LB_E"business alarm triggered, business is under robbery");

                    foreach(new i : Player)
                    {
                        if(pData[i][pAdmin] > 0)
                        {
                            SendClientMessageEx(playerid, COLOR_LIGHTRED, "[ROB ACTOR] "LRED_E"Player "YELLOW_E"%s(%d) "LRED_E"telah merampok Electronic", pData[playerid][pName], playerid);
                        }
                    }

                    rpactor = CreateDynamic3DTextLabel("* Checking the cashier's money with the help of both hands", COLOR_PURPLE, 2351.1699, -1263.3860, 22.5091+1.3, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //nama actor
                    ApplyActorAnimation(actoridrob, "SHOP", "SHP_ROB_HANDSUP", 4.0, 0, 0, 0, 1, 0);
                    SetTimerEx("ActorGiveCash", 12000, false, "dd", playerid, actoridrob);
                }
            }
        }
	}
	if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && (newkeys & KEY_NO))
	{
	    if(pData[playerid][CarryingLumber])
		{
			Player_DropLumber(playerid);
		}
		else if(pData[playerid][CarryingBox])
		{
			Player_DropBox(playerid);
		}
		else if(pData[playerid][CarryingLog] == 0)
		{
			Player_DropLog(playerid, pData[playerid][CarryingLog]);
			Info(playerid, "You dropping metal ore.");
			DisablePlayerCheckpoint(playerid);
		}
		else if(pData[playerid][CarryingLog] == 1)
		{
			Player_DropLog(playerid, pData[playerid][CarryingLog]);
			Info(playerid, "You dropping coal ore.");
			DisablePlayerCheckpoint(playerid);
		}
	}
	if((newkeys & KEY_SECONDARY_ATTACK))
	{
		foreach(new vid : Vendings)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.8, VendingData[vid][vendingX], VendingData[vid][vendingY], VendingData[vid][vendingZ]) && strcmp(VendingData[vid][vendingOwner], "-"))
			{
				if(vid <= -1)
					return 0;

				new
					string[300];

				format(string, sizeof(string), "PotaBee\t%s\nCheetos\t%s\nSprunk\t%s\nCofee\t%s\n",
				FormatMoney(VendingData[vid][vendingItemPrice][0]),
				FormatMoney(VendingData[vid][vendingItemPrice][1]),
				FormatMoney(VendingData[vid][vendingItemPrice][2]),
			    FormatMoney(VendingData[vid][vendingItemPrice][3]));

				ShowPlayerDialog(playerid, DIALOG_VENDING_BUYPROD, DIALOG_STYLE_LIST, VendingData[vid][vendingName], string, "Buy", "Cancel");
				ApplyAnimation(playerid, "VENDING", "VEND_USE", 10.0, 0, 0, 0, 0, 0, 1);
				SetTimerEx("VendingNgentot", 2000, false, "i", playerid);
			}
		}
	}
	if((newkeys & KEY_SECONDARY_ATTACK))
    {
		foreach(new flatid : Flat) {
			if(IsPlayerInDynamicCP(playerid, FlatData[flatid][flatCPExt])) {
				if (FlatData[flatid][flatIntPos][0] == 0.0 && FlatData[flatid][flatIntPos][1] == 0.0 && FlatData[flatid][flatIntPos][2] == 0.0)
					return Error(playerid, "Flat is not initialized");

				SetPlayerPos(playerid, FlatData[flatid][flatIntPos][0],FlatData[flatid][flatIntPos][1],FlatData[flatid][flatIntPos][2]);
				SetPlayerVirtualWorld(playerid, FlatData[flatid][flatIntWorld]);
				SetPlayerInterior(playerid, FlatData[flatid][flatIntInterior]);
				SetPlayerWeather(playerid, 1);
				pData[playerid][pInFlat] = flatid;
			}
			if(IsPlayerInDynamicCP(playerid, FlatData[flatid][flatCPInt])) {
				SetPlayerPos(playerid, FlatData[flatid][flatPos][0],FlatData[flatid][flatPos][1],FlatData[flatid][flatPos][2]);
				SetPlayerWeather(playerid, WorldWeather);
				SetPlayerVirtualWorld(playerid, FlatData[flatid][flatWorld]);
				SetPlayerInterior(playerid, FlatData[flatid][flatInterior]);
				pData[playerid][pInFlat] = -1;
			}
		}
		foreach(new did : Doors)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.8, dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ]))
			{
				if(dData[did][dIntposX] == 0.0 && dData[did][dIntposY] == 0.0 && dData[did][dIntposZ] == 0.0)
					return Error(playerid, "Interior entrance masih kosong, atau tidak memiliki interior.");

				if(dData[did][dLocked])
					return Error(playerid, "This entrance is locked at the moment.");

				if(dData[did][dFaction] > 0)
				{
					if(dData[did][dFaction] != pData[playerid][pFaction])
						return Error(playerid, "This door only for faction.");
				}
				if(dData[did][dFamily] > 0)
				{
					if(dData[did][dFamily] != pData[playerid][pFamily])
						return Error(playerid, "This door only for family.");
				}

				if(dData[did][dVip] > pData[playerid][pVip])
					return Error(playerid, "Your VIP level not enough to enter this door.");

				if(dData[did][dAdmin] > pData[playerid][pAdmin])
					return Error(playerid, "Your admin level not enough to enter this door.");

				if(strlen(dData[did][dPass]))
				{
					new params[256];
					if(sscanf(params, "s[256]", params)) return Usage(playerid, "/enter [password]");
					if(strcmp(params, dData[did][dPass])) return Error(playerid, "Invalid door password.");

					if(dData[did][dCustom])
					{
						SetPlayerPositionEx(playerid, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA], 3000);
					}
					else
					{
						SetPlayerPositionEx(playerid, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA], 3000);
					}
					pData[playerid][pInDoor] = did;
					SetPlayerInterior(playerid, dData[did][dIntint]);
					SetPlayerVirtualWorld(playerid, dData[did][dIntvw]);
					SetCameraBehindPlayer(playerid);
					SetPlayerWeather(playerid, 0);
				}
				else
				{
					if(dData[did][dCustom])
					{
						SetPlayerPositionEx(playerid, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA], 3000);
					}
					else
					{
						SetPlayerPositionEx(playerid, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA], 3000);
					}
					pData[playerid][pInDoor] = did;
					SetPlayerInterior(playerid, dData[did][dIntint]);
					SetPlayerVirtualWorld(playerid, dData[did][dIntvw]);
					SetCameraBehindPlayer(playerid);
					SetPlayerWeather(playerid, 0);
				}
			}
			if(IsPlayerInRangeOfPoint(playerid, 2.8, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ]))
			{
				if(dData[did][dFaction] > 0)
				{
					if(dData[did][dFaction] != pData[playerid][pFaction])
						return Error(playerid, "This door only for faction.");
				}

				if(dData[did][dCustom])
				{
					SetPlayerPositionEx(playerid, dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ], dData[did][dExtposA], 3000);
				}
				else
				{
					SetPlayerPositionEx(playerid, dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ], dData[did][dExtposA], 3000);
				}
				pData[playerid][pInDoor] = -1;
				SetPlayerInterior(playerid, dData[did][dExtint]);
				SetPlayerVirtualWorld(playerid, dData[did][dExtvw]);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, WorldWeather);
			}
        }
		//Bisnis
		foreach(new bid : Bisnis)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.8, bData[bid][bExtposX], bData[bid][bExtposY], bData[bid][bExtposZ]))
			{
				if(bData[bid][bIntposX] == 0.0 && bData[bid][bIntposY] == 0.0 && bData[bid][bIntposZ] == 0.0)
					return Error(playerid, "Interior bisnis masih kosong, atau tidak memiliki interior.");

				if(bData[bid][bLocked])
					return Error(playerid, "This bisnis is locked!");

				pData[playerid][pInBiz] = bid;
				SetPlayerPositionEx(playerid, bData[bid][bIntposX], bData[bid][bIntposY], bData[bid][bIntposZ], bData[bid][bIntposA], 3000);

				SetPlayerInterior(playerid, bData[bid][bInt]);
				SetPlayerVirtualWorld(playerid, bid);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, 0);
				PlayStream(playerid, bData[bid][bStream], bData[bid][bIntposX], bData[bid][bIntposY], bData[bid][bIntposZ], 30.0, 1);
			}
        }
		new inbisnisid = pData[playerid][pInBiz];
		if(pData[playerid][pInBiz] != -1 && IsPlayerInRangeOfPoint(playerid, 2.8, bData[inbisnisid][bIntposX], bData[inbisnisid][bIntposY], bData[inbisnisid][bIntposZ]))
		{
			pData[playerid][pInBiz] = -1;
			SetPlayerPositionEx(playerid, bData[inbisnisid][bExtposX], bData[inbisnisid][bExtposY], bData[inbisnisid][bExtposZ], bData[inbisnisid][bExtposA], 3000);

			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			SetCameraBehindPlayer(playerid);
			SetPlayerWeather(playerid, WorldWeather);
			StopStream(playerid);
		}
		//Houses
		foreach(new hid : Houses)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.5, hData[hid][hExtposX], hData[hid][hExtposY], hData[hid][hExtposZ]))
			{
				if(hData[hid][hIntposX] == 0.0 && hData[hid][hIntposY] == 0.0 && hData[hid][hIntposZ] == 0.0)
					return Error(playerid, "Interior house masih kosong, atau tidak memiliki interior.");

				if(hData[hid][hLocked])
					return Error(playerid, "This house is locked!");

				pData[playerid][pInHouse] = hid;
				SetPlayerPositionEx(playerid, hData[hid][hIntposX], hData[hid][hIntposY], hData[hid][hIntposZ], hData[hid][hIntposA], 3000);

				SetPlayerInterior(playerid, hData[hid][hInt]);
				SetPlayerVirtualWorld(playerid, hid);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, 0);
			}
        }
		new inhouseid = pData[playerid][pInHouse];
		if(pData[playerid][pInHouse] != -1 && IsPlayerInRangeOfPoint(playerid, 2.8, hData[inhouseid][hIntposX], hData[inhouseid][hIntposY], hData[inhouseid][hIntposZ]))
		{
			pData[playerid][pInHouse] = -1;
			SetPlayerPositionEx(playerid, hData[inhouseid][hExtposX], hData[inhouseid][hExtposY], hData[inhouseid][hExtposZ], hData[inhouseid][hExtposA], 3000);

			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			SetCameraBehindPlayer(playerid);
			SetPlayerWeather(playerid, WorldWeather);
		}
		//Family
		foreach(new fid : FAMILYS)
		{
			if(IsPlayerInRangeOfPoint(playerid, 2.8, fData[fid][fExtposX], fData[fid][fExtposY], fData[fid][fExtposZ]))
			{
				if(fData[fid][fIntposX] == 0.0 && fData[fid][fIntposY] == 0.0 && fData[fid][fIntposZ] == 0.0)
					return Error(playerid, "Interior masih kosong, atau tidak memiliki interior.");

				if(pData[playerid][pFaction] == 0)
					if(pData[playerid][pFamily] == -1)
						return Error(playerid, "You dont have registered for this door!");

				pData[playerid][pInFamily] = fid;
				SetPlayerPositionEx(playerid, fData[fid][fIntposX], fData[fid][fIntposY], fData[fid][fIntposZ], fData[fid][fIntposA], 3000);

				SetPlayerInterior(playerid, fData[fid][fInt]);
				SetPlayerVirtualWorld(playerid, fid);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, 0);
			}
			new difamily = pData[playerid][pInFamily];
			if(pData[playerid][pInFamily] != -1 && IsPlayerInRangeOfPoint(playerid, 2.8, fData[difamily][fIntposX], fData[difamily][fIntposY], fData[difamily][fIntposZ]))
			{
				pData[playerid][pInFamily] = -1;
				SetPlayerPositionEx(playerid, fData[difamily][fExtposX], fData[difamily][fExtposY], fData[difamily][fExtposZ], fData[difamily][fExtposA], 3000);

				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
				SetCameraBehindPlayer(playerid);
				SetPlayerWeather(playerid, WorldWeather);
			}
        }
	}
	//SAPD Taser/Tazer
	if(newkeys & KEY_FIRE && TaserData[playerid][TaserEnabled] && GetPlayerWeapon(playerid) == 0 && !IsPlayerInAnyVehicle(playerid) && TaserData[playerid][TaserCharged])
	{
  		TaserData[playerid][TaserCharged] = false;

	    new Float: x, Float: y, Float: z, Float: health;
     	GetPlayerPos(playerid, x, y, z);
	    PlayerPlaySound(playerid, 6003, 0.0, 0.0, 0.0);
	    ApplyAnimation(playerid, "KNIFE", "KNIFE_3", 4.1, 0, 1, 1, 0, 0, 1);
		pData[playerid][pActivityTime] = 0;
	    TaserData[playerid][ChargeTimer] = SetTimerEx("ChargeUp", 1000, true, "i", playerid);
		PlayerTextDrawSetString(playerid, ActiveTD[playerid], "Recharge...");
		PlayerTextDrawShow(playerid, ActiveTD[playerid]);
		ShowPlayerProgressBar(playerid, pData[playerid][activitybar]);

	    for(new i, maxp = GetPlayerPoolSize(); i <= maxp; ++i)
		{
	        if(!IsPlayerConnected(i)) continue;
          	if(playerid == i) continue;
          	if(TaserData[i][TaserCountdown] != 0) continue;
          	if(IsPlayerInAnyVehicle(i)) continue;
			if(GetPlayerDistanceFromPoint(i, x, y, z) > 2.0) continue;
			ClearAnimations(i, 1);
			TogglePlayerControllable(i, false);
   			ApplyAnimation(i, "CRACK", "crckdeth2", 4.1, 0, 0, 0, 1, 0, 1);
			PlayerPlaySound(i, 6003, 0.0, 0.0, 0.0);

			GetPlayerHealth(i, health);
			TaserData[i][TaserCountdown] = TASER_BASETIME + floatround((100 - health) / 12);
   			Info(i, "You got tased for %d secounds!", TaserData[i][TaserCountdown]);
			TaserData[i][GetupTimer] = SetTimerEx("TaserGetUp", 1000, true, "i", i);
			break;
	    }
	}
	//-----[ Vehicle ]-----
	if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER  && IsPlayerInAnyVehicle(playerid))
	{
		if((newkeys & KEY_YES ))
		{
			if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
			{
				return callcmd::engine(playerid, "");
			}
		}
		if((newkeys & KEY_NO ))
		{
			if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
			{
				return callcmd::light(playerid, "");
			}
		}
		if(newkeys & KEY_SUBMISSION)
		{
			if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
			{
				return callcmd::lock(playerid, "");
			}
		}
	}
	if((GetPlayerState(playerid) == PLAYER_STATE_DRIVER) && (newkeys & KEY_CROUCH))
	{
		new id = -1;

		if ((id = TollGate_Nearest(playerid)) != -1)
		{
			TollGate_Operate(playerid, id);
		}
	}
	if(GetPVarInt(playerid, "UsingSprunk"))
	{
		if(pData[playerid][pEnergy] >= 100 )
		{
  			Info(playerid, " Kamu terlalu banyak minum.");
	   	}
	   	else
	   	{
	   		pData[playerid][pBladder] += 1;
		    pData[playerid][pEnergy] += 5;
		}
	}
	// STREAMER MASK SYSTEM
	if(PRESSED( KEY_WALK ))
	{
		if(IsPlayerInAnyVehicle(playerid))
		{
			if(pData[playerid][pAdmin] < 2)
			{
				new vehicleid = GetPlayerVehicleID(playerid);
				if(GetEngineStatus(vehicleid))
				{
					if(GetVehicleSpeed(vehicleid) <= 40)
					{
						new playerState = GetPlayerState(playerid);
						if(playerState == PLAYER_STATE_DRIVER)
						{
							SendClientMessageToAllEx(COLOR_RED, "[ANTICHEAT]: "GREY2_E"%s have been auto kicked for vehicle engine hack!", pData[playerid][pName]);
							KickEx(playerid);
						}
					}
				}
			}
		}
	}
	if(PRESSED( KEY_YES ))
	{
		if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER && IsPlayerInAnyVehicle(playerid))
		{
			foreach(new did : Doors)
			{
				if(IsPlayerInRangeOfPoint(playerid, 2.8, dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ]))
				{
					if(dData[did][dGarage] == 1)
					{
						if(dData[did][dIntposX] == 0.0 && dData[did][dIntposY] == 0.0 && dData[did][dIntposZ] == 0.0)
							return Error(playerid, "Interior entrance masih kosong, atau tidak memiliki interior.");

						if(dData[did][dLocked])
							return Error(playerid, "This entrance is locked at the moment.");

						if(dData[did][dFaction] > 0)
						{
							if(dData[did][dFaction] != pData[playerid][pFaction])
								return Error(playerid, "This door only for faction.");
						}
						if(dData[did][dFamily] > 0)
						{
							if(dData[did][dFamily] != pData[playerid][pFamily])
								return Error(playerid, "This door only for family.");
						}

						if(dData[did][dVip] > pData[playerid][pVip])
							return Error(playerid, "Your VIP level not enough to enter this door.");

						if(dData[did][dAdmin] > pData[playerid][pAdmin])
							return Error(playerid, "Your admin level not enough to enter this door.");

						if(strlen(dData[did][dPass]))
						{
							new params[256];
							if(sscanf(params, "s[256]", params)) return Usage(playerid, "/enter [password]");
							if(strcmp(params, dData[did][dPass])) return Error(playerid, "Invalid door password.");

							if(dData[did][dCustom])
							{
								SetVehiclePositionEx(playerid, GetPlayerVehicleID(playerid), dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA]);
							}
							else
							{
								SetVehiclePosition(playerid, GetPlayerVehicleID(playerid), dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA]);
							}
							pData[playerid][pInDoor] = did;
							SetPlayerInterior(playerid, dData[did][dIntint]);
							SetPlayerVirtualWorld(playerid, dData[did][dIntvw]);
							SetCameraBehindPlayer(playerid);
							SetPlayerWeather(playerid, 0);
						}
						else
						{
							if(dData[did][dCustom])
							{
								SetVehiclePositionEx(playerid, GetPlayerVehicleID(playerid), dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA]);
							}
							else
							{
								SetVehiclePosition(playerid, GetPlayerVehicleID(playerid), dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ], dData[did][dIntposA]);
							}
							pData[playerid][pInDoor] = did;
							SetPlayerInterior(playerid, dData[did][dIntint]);
							SetPlayerVirtualWorld(playerid, dData[did][dIntvw]);
							SetCameraBehindPlayer(playerid);
							SetPlayerWeather(playerid, 0);
						}
					}
				}
				if(IsPlayerInRangeOfPoint(playerid, 2.8, dData[did][dIntposX], dData[did][dIntposY], dData[did][dIntposZ]))
				{
					if(dData[did][dGarage] == 1)
					{
						if(dData[did][dFaction] > 0)
						{
							if(dData[did][dFaction] != pData[playerid][pFaction])
								return Error(playerid, "This door only for faction.");
						}

						if(dData[did][dCustom])
						{
							SetVehiclePositionEx(playerid, GetPlayerVehicleID(playerid), dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ], dData[did][dExtposA]);
						}
						else
						{
							SetVehiclePosition(playerid, GetPlayerVehicleID(playerid), dData[did][dExtposX], dData[did][dExtposY], dData[did][dExtposZ], dData[did][dExtposA]);
						}
						pData[playerid][pInDoor] = -1;
						SetPlayerInterior(playerid, dData[did][dExtint]);
						SetPlayerVirtualWorld(playerid, dData[did][dExtvw]);
						SetCameraBehindPlayer(playerid);
						SetPlayerWeather(playerid, WorldWeather);
					}
				}
			}
		}
	}
	//if(IsKeyJustDown(KEY_CTRL_BACK,newkeys,oldkeys))
	if(PRESSED( KEY_CTRL_BACK ))
	{
		if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT && pData[playerid][pCuffed] == 0)
		{
			if(pData[playerid][pLoopAnim])
	    	{
	        	pData[playerid][pLoopAnim] = 0;

				ClearAnimations(playerid, 1);
				StopLoopingAnim(playerid);
				SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		    	ApplyAnimation(playerid, "CARRY", "crry_prtial", 4.0, 0, 0, 0, 0, 0, 1);
		    	TextDrawHideForPlayer(playerid, AnimationTD[0]);
				TextDrawHideForPlayer(playerid, AnimationTD[1]);
			}

		}
    }
	if(IsKeyJustDown(KEY_SECONDARY_ATTACK, newkeys, oldkeys))
	{
		if(GetPVarInt(playerid, "UsingSprunk"))
		{
			DeletePVar(playerid, "UsingSprunk");
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
		}
	}
	if(takingselfie[playerid] == 1)
	{
		if(PRESSED(KEY_ANALOG_RIGHT))
		{
			GetPlayerPos(playerid,lX[playerid],lY[playerid],lZ[playerid]);
			static Float: n1X, Float: n1Y;
		    if(Degree[playerid] >= 360) Degree[playerid] = 0;
		    Degree[playerid] += Speed;
		    n1X = lX[playerid] + Radius * floatcos(Degree[playerid], degrees);
		    n1Y = lY[playerid] + Radius * floatsin(Degree[playerid], degrees);
		    SetPlayerCameraPos(playerid, n1X, n1Y, lZ[playerid] + Height);
		    SetPlayerCameraLookAt(playerid, lX[playerid], lY[playerid], lZ[playerid]+1);
		    SetPlayerFacingAngle(playerid, Degree[playerid] - 90.0);
		}
		if(PRESSED(KEY_ANALOG_LEFT))
		{
		    GetPlayerPos(playerid,lX[playerid],lY[playerid],lZ[playerid]);
			static Float: n1X, Float: n1Y;
		    if(Degree[playerid] >= 360) Degree[playerid] = 0;
		    Degree[playerid] -= Speed;
		    n1X = lX[playerid] + Radius * floatcos(Degree[playerid], degrees);
		    n1Y = lY[playerid] + Radius * floatsin(Degree[playerid], degrees);
		    SetPlayerCameraPos(playerid, n1X, n1Y, lZ[playerid] + Height);
		    SetPlayerCameraLookAt(playerid, lX[playerid], lY[playerid], lZ[playerid]+1);
		    SetPlayerFacingAngle(playerid, Degree[playerid] - 90.0);
		}
	}
	return 1;
}

public OnPlayerStateChange(playerid, newstate, oldstate)
{
	new vehicleid = GetPlayerVehicleID(playerid);
	if(newstate == PLAYER_STATE_DRIVER && newstate != PLAYER_STATE_PASSENGER)
	{
		foreach(new pv : PVehicles)
		{
			if(vehicleid == pvData[pv][cVeh])
			{
				if(pvData[pv][cCrateComponent] > 0)
				{
					TextDrawShowForPlayer(playerid, PlayerCrateTD);
					PlayerTextDrawShow(playerid, PlayerCrate[playerid][0]);
					PlayerTextDrawShow(playerid, PlayerCrate[playerid][1]);
					new String2[212];
					format(String2,sizeof(String2),"Crate (Component)~n~%d units", pvData[pv][cCrateComponent]);
					PlayerTextDrawSetString(playerid, PlayerCrate[playerid][1], String2);
				}
			}
		}
	}
	if(newstate == PLAYER_STATE_WASTED && pData[playerid][pJail] < 1)
    {
		if(pData[playerid][pInjured] == 0)
        {
            pData[playerid][pInjured] = 1;
            SetPlayerHealthEx(playerid, 99999);

            pData[playerid][pInt] = GetPlayerInterior(playerid);
            pData[playerid][pWorld] = GetPlayerVirtualWorld(playerid);

            GetPlayerPos(playerid, pData[playerid][pPosX], pData[playerid][pPosY], pData[playerid][pPosZ]);
            GetPlayerFacingAngle(playerid, pData[playerid][pPosA]);
            if(!IsAtEvent[playerid]) DropPlayerWeapons(playerid);
        }
        else
        {
            pData[playerid][pHospital] = 1;
        }
	}
	//Spec Player
	if(newstate == PLAYER_STATE_ONFOOT)
	{
		if(pData[playerid][playerSpectated] != 0)
		{
			foreach(new ii : Player)
			{
				if(pData[ii][pSpec] == playerid)
				{
					PlayerSpectatePlayer(ii, playerid);
					Servers(ii, ,"%s(%i) is now on foot.", pData[playerid][pName], playerid);
				}
			}
		}
	}
	if(newstate == PLAYER_STATE_DRIVER || newstate == PLAYER_STATE_PASSENGER)
    {
		pData[playerid][pMarkTemp] = vehicleid;
		if(pData[playerid][pInjured] == 1)
        {
            //RemoveFromVehicle(playerid);
			RemovePlayerFromVehicle(playerid);
            SetPlayerHealthEx(playerid, 99999);
        }
		foreach (new ii : Player) if(pData[ii][pSpec] == playerid)
		{
            PlayerSpectateVehicle(ii, GetPlayerVehicleID(playerid));
        }
	}
	if(oldstate == PLAYER_STATE_PASSENGER)
	{
		//TextDrawHideForPlayer(playerid, TDEditor_TD[11]);
		TextDrawHideForPlayer(playerid, DPvehfare[playerid]);
	}
	if(oldstate == PLAYER_STATE_DRIVER || oldstate == PLAYER_STATE_PASSENGER)
	{
		for(new i = 0; i < 2; i++)
		{
			TextDrawHideForPlayer(playerid, PlayerCrateTD);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][i]);
		}
	}
	if(oldstate == PLAYER_STATE_DRIVER)
    {
		if(GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_CARRY || GetPlayerSpecialAction(playerid) == SPECIAL_ACTION_CUFFED)
            return RemovePlayerFromVehicle(playerid);/*RemoveFromVehicle(playerid);*/

		TextDrawHideForPlayer(playerid, DPvehfare[playerid]);

		TextDrawHideForPlayer(playerid, HBEElevenPride[5]);
		TextDrawHideForPlayer(playerid, HBEElevenPride[6]);
		PlayerTextDrawHide(playerid, SpeedYoi[playerid]);
		PlayerTextDrawHide(playerid, EngineTDx[playerid]);

		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][6]);
		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][7]);
		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][8]);
		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][9]);
		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][10]);
		PlayerTextDrawHide(playerid, HbeSimpleHUD2[playerid][11]);
		PlayerTextDrawHide(playerid, VEHHPCUY[playerid]);
		PlayerTextDrawHide(playerid, SpeedometerProt[playerid]);
		PlayerTextDrawHide(playerid, LuckNarProtVehModels[playerid]);
		HidePlayerProgressBar(playerid, pData[playerid][FueelHud]);

		TextDrawHideForPlayer(playerid, TextMphX);
		TextDrawHideForPlayer(playerid, FuelTextgz);
		TextDrawHideForPlayer(playerid, HealthTexs);
		PlayerTextDrawHide(playerid, SpeedTexxd[playerid]);
		PlayerTextDrawHide(playerid, FuelVehx[playerid]);
		PlayerTextDrawHide(playerid, HealthVex[playerid]);

		for(new i = 0; i < 2; i++)
		{
			TextDrawHideForPlayer(playerid, PlayerCrateTD);
			PlayerTextDrawHide(playerid, PlayerCrate[playerid][i]);
		}
		if(pData[playerid][pTaxiDuty] == 1)
		{
			pData[playerid][pTaxiDuty] = 0;
			Delete3DTextLabel(TaxiLabel[playerid]);
			SetPlayerColor(playerid, COLOR_WHITE);
			Servers(playerid, "You are no longer on taxi duty!");
		}
		if(pData[playerid][pFare] == 1)
		{
			KillTimer(pData[playerid][pFareTimer]);
			Info(playerid, "Anda telah menonaktifkan taxi fare pada total: {00FF00}%s", FormatMoney(pData[playerid][pTotalFare]));
			pData[playerid][pFare] = 0;
			pData[playerid][pTotalFare] = 0;
		}
		if(pData[playerid][pIsStealing] == 1)
		{
			pData[playerid][pIsStealing] = 0;
			pData[playerid][pLastChopTime] = 0;
			Info(playerid, "Kamu gagal mencuri kendaraan ini, di karenakan kamu keluar kendaraan saat proses pencurian!");
			KillTimer(MalingKendaraan);

		}
		if(CourierJob[playerid])
		{
			TimerCourier[playerid] = 61;
			SendCustomMessage(playerid, "COURIER", "Silahkan ke trunk untuk mengambil paket lalu antarkan kerumah!");
			new Float:x1, Float:y1, Float:z1;
			GetVehiclePartPos(pData[playerid][pLastCar], VEHICLE_PART_TRUNK, x1, y1, z1);
			SetPlayerRaceCheckpoint(playerid, 1, x1, y1, z1, x1, y1, z1, 1);
			CourierCrate[playerid] = 1;
			SetVehicleParamsForPlayer(pData[playerid][pLastCar],playerid,1,0);
			return 1;
		}

		HidePlayerProgressBar(playerid, pData[playerid][fuelbar]);
        HidePlayerProgressBar(playerid, pData[playerid][damagebar]);

        HidePlayerProgressBar(playerid, pData[playerid][spfuelbar]);
        HidePlayerProgressBar(playerid, pData[playerid][spdamagebar]);
	}
	else if(newstate == PLAYER_STATE_DRIVER)
    {
		foreach(new pv : PVehicles)
		{
			if(pvData[pv][cCrateComponent] > 0)
			{
				TextDrawShowForPlayer(playerid, PlayerCrateTD);
				PlayerTextDrawShow(playerid, PlayerCrate[playerid][0]);
				PlayerTextDrawShow(playerid, PlayerCrate[playerid][1]);
				new String2[212];
				format(String2,sizeof(String2),"Crate (Component)~n~%d units", pvData[pv][cCrateComponent]);
				PlayerTextDrawSetString(playerid, PlayerCrate[playerid][1], String2);
			}
			if(vehicleid == pvData[pv][cVeh])
			{
				if(IsABike(vehicleid) || GetVehicleModel(vehicleid) == 424)
				{
					if(pvData[pv][cLocked] == 1)
					{
						RemovePlayerFromVehicle(playerid);
						Error(playerid, "This bike is locked by owner.");
						return 1;
					}
				}
			}
		}
		if(IsACourierVeh(GetPlayerVehicleID(playerid)) && !CourierJob[playerid]) Dialog_Show(playerid, CourierSidejob, DIALOG_STYLE_MSGBOX, "{ffffff}Sidejob: Courier", "Are you ready to start working sidejob as a Courier?", "Start", "Cancel");
		if(IsABusVeh(vehicleid))
		{
			ShowPlayerDialog(playerid, DIALOG_BUS, DIALOG_STYLE_MSGBOX, "Side Job - Bus", "Anda akan bekerja sebagai pengangkut penumpang bus?", "Start Job", "Close");
		}
		if(IsAForVeh(vehicleid))
		{
			ShowPlayerDialog(playerid, DIALOG_FORKLIFT, DIALOG_STYLE_MSGBOX, "Side Job - Forklift", "Anda akan bekerja sebagai pemuat barang dengan Forklift?", "Start Job", "Close");
		}
		if(IsAMowerVeh(vehicleid))
		{
			ShowPlayerDialog(playerid, DIALOG_MOWER, DIALOG_STYLE_MSGBOX, "Side Job - Mower", "Anda akan bekerja sebagai Mower?", "Start Job", "Close");
		}
		if(IsABaggageVeh(vehicleid))
		{
			if(pData[playerid][pJob] != 10 && pData[playerid][pJob2] != 10)
			{
				RemovePlayerFromVehicle(playerid);
                Error(playerid, "Kamu tidak bekerja sebagai Baggage Airport");
			}
		}
		if(IsADmvVeh(vehicleid))
        {
            if(pData[playerid][pInDriveLic] <= 0)
            {
                RemovePlayerFromVehicle(playerid);
                Error(playerid, "Kamu tidak sedang mengikuti Tes Mengemudi");
			}
			else if(pData[playerid][pInDriveLic] == DMV_MOTOR)
			{
				Info(playerid, "Silahkan ikuti Checkpoint yang ada di GPS kendaraan ini ini.");
				pData[playerid][pDriveLicApp] = 1;
				SetPlayerRaceCheckpoint(playerid, 1, dmvpoint1, dmvpoint1, 1.0);
			}
			else if(pData[playerid][pInDriveLic] == DMV_MOBIL)
			{
				Info(playerid, "Silahkan ikuti Checkpoint yang ada di GPS kendaraan ini ini.");
				pData[playerid][pDriveLicApp] = 1;
				SetPlayerRaceCheckpoint(playerid, 1, dmv_mobilpoint1, dmv_mobilpoint1, 5.0);
			}
		}
		if(!IsEngineVehicle(vehicleid))
        {
            SwitchVehicleEngine(vehicleid, true);
        }
 		if(IsEngineVehicle(vehicleid))
        {
            if(IsATruck(vehicleid))
            {
                if(pData[playerid][pDriveLicTruck] <= 0)
                {
                    Info(playerid, "You don't have a {FF0000}Truck License{FFFFFF}, be careful.");
                }
            }
            else if(IsABike(vehicleid))
            {
                if(pData[playerid][pDriveLic] <= 0)
                {
                    Info(playerid, "You don't have a {FF0000}Motorcycle License{FFFFFF}, be careful.");
                }
            }
            else
            {
                if(pData[playerid][pDriveLicMobil] <= 0)
                {
                    Info(playerid, "You don't have a {FF0000}Driving License{FFFFFF}, be careful.");
                }
            }
        }
		if(pData[playerid][pHBEMode] == 1)
		{
			TextDrawShowForPlayer(playerid, HBEElevenPride[5]);
			TextDrawShowForPlayer(playerid, HBEElevenPride[6]);
			PlayerTextDrawShow(playerid, SpeedYoi[playerid]);
			PlayerTextDrawShow(playerid, EngineTDx[playerid]);
			ShowPlayerProgressBar(playerid, pData[playerid][spfuelbar]);
			ShowPlayerProgressBar(playerid, pData[playerid][spdamagebar]);
		}
		if(pData[playerid][pHBEMode] == 2)
		{
			TextDrawShowForPlayer(playerid, TextMphX);
			TextDrawShowForPlayer(playerid, FuelTextgz);
			TextDrawShowForPlayer(playerid, HealthTexs);
			PlayerTextDrawShow(playerid, SpeedTexxd[playerid]);
			PlayerTextDrawShow(playerid, FuelVehx[playerid]);
			PlayerTextDrawShow(playerid, HealthVex[playerid]);
		}
		else if(pData[playerid][pHBEMode] == 3)
		{
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][6]);
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][7]);
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][8]);
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][9]);
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][10]);
			PlayerTextDrawShow(playerid, HbeSimpleHUD2[playerid][11]);
			PlayerTextDrawShow(playerid, VEHHPCUY[playerid]);
			PlayerTextDrawShow(playerid, SpeedometerProt[playerid]);
			PlayerTextDrawShow(playerid, LuckNarProtVehModels[playerid]);
			ShowPlayerProgressBar(playerid, pData[playerid][FueelHud]);
		}
		new Float:health;
        GetVehicleHealth(GetPlayerVehicleID(playerid), health);
        VehicleHealthSecurityData[GetPlayerVehicleID(playerid)] = health;
        VehicleHealthSecurity[GetPlayerVehicleID(playerid)] = true;

		if(pData[playerid][playerSpectated] != 0)
  		{
			foreach(new ii : Player)
			{
    			if(pData[ii][pSpec] == playerid)
			    {
        			PlayerSpectateVehicle(ii, vehicleid);
				    Servers(ii, "%s(%i) is now driving a %s(%d).", pData[playerid][pName], playerid, GetVehicleModelName(GetVehicleModel(vehicleid)), vehicleid);
				}
			}
		}
		SetPVarInt(playerid, "LastVehicleID", vehicleid);
	}
	return 1;
}

public OnPlayerEnterDynamicArea(playerid, areaid)
{
    foreach(new i : Player)
	{
	    if(GetPVarType(i, "BBArea"))
	    {
	        if(areaid == GetPVarInt(i, "BBArea"))
	        {
	            new station[256];
	            GetPVarString(i, "BBStation", station, sizeof(station));
	            if(!isnull(station))
				{
					PlayStream(playerid, station, GetPVarFloat(i, "BBX"), GetPVarFloat(i, "BBY"), GetPVarFloat(i, "BBZ"), 30.0, 1);
				 	Servers(playerid, "You Enter The Boombox Area");
	            }
				return 1;
	        }
	    }
	}
	return 1;
}

public OnPlayerLeaveDynamicArea(playerid, areaid)
{
    foreach(new i : Player)
	{
	    if(GetPVarType(i, "BBArea"))
	    {
	        if(areaid == GetPVarInt(i, "BBArea"))
	        {
	            StopStream(playerid);
	            Servers(playerid, "You Has Been Leave Boombox Area");
				return 1;
	        }
	    }
	}
	return 1;
}

public OnPlayerWeaponShot(playerid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
	switch(weaponid){ case 0..18, 39..54: return 1;} //invalid weapons
	if(!(1 <= weaponid <= 46)) return 1;

	new slot = g_aWeaponSlots[weaponid];
	new bool:owned = (pData[playerid][pGuns][slot] == weaponid && 22 <= weaponid <= 34);

	// senjata kosong: tembakan dibatalkan, senjata tetap ada
	if(owned && pData[playerid][pAmmo][slot] <= 0)
	{
		GivePlayerWeapon(playerid, weaponid, 1);
		SetPlayerAmmo(playerid, weaponid, 1);
		SetPlayerArmedWeapon(playerid, 0);
		GameTextForPlayer(playerid, "~r~Ammo habis!~n~~w~/weap clipammo", 2000, 3);
		return 0;
	}
	if((gSurplus[playerid] >> slot) & 1 && random(100) < 3)
	{
		SetPlayerArmedWeapon(playerid, 0);
		GameTextForPlayer(playerid, "~r~Senjata macet!", 2000, 3);
	}
	if(owned && --pData[playerid][pAmmo][slot] <= 0)
	{
		pData[playerid][pAmmo][slot] = 0;
		GivePlayerWeapon(playerid, weaponid, 1);
		SetPlayerAmmo(playerid, weaponid, 1);
	}
	return 1;
}

stock GivePlayerHealth(playerid,Float:Health)
{
	new Float:health; GetPlayerHealth(playerid,health);
	SetPlayerHealth(playerid,health+Health);
}

public OnVehicleDamageStatusUpdate(vehicleid, playerid)
{
    return 1;
}

// Ammo surplus (khusus family): damage +15%
SurplusBonusDamage(playerid, issuerid, Float:amount, weaponid)
{
	if(issuerid == INVALID_PLAYER_ID || IsAtEvent[playerid] || pData[playerid][pInjured]) return 0;
	if(weaponid < 22 || weaponid > 34 || pData[issuerid][pFamily] == -1) return 0;
	if(!(gSurplus[issuerid] & (1 << g_aWeaponSlots[weaponid]))) return 0;

	// damage asli belum tersinkron ke server, jadi kurangi 115% sekaligus
	new Float:health, Float:armour, Float:total = amount * 1.15;
	GetPlayerHealth(playerid, health);
	GetPlayerArmour(playerid, armour);
	if(armour > 0.0)
	{
		new Float:absorbed = (total < armour) ? total : armour;
		SetPlayerArmourEx(playerid, armour - absorbed);
		total -= absorbed;
	}
	if(total > 0.0) SetPlayerHealth(playerid, (health > total) ? health - total : 0.0);
	return 1;
}

public OnPlayerTakeDamage(playerid, issuerid, Float:amount, weaponid, bodypart)
{
	if(IsAtEvent[playerid] == 0)
	{
		new sakit = RandomEx(1, 4);
		new asakit = RandomEx(1, 5);
		new bsakit = RandomEx(1, 7);
		new csakit = RandomEx(1, 4);
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 9)
		{
			pData[playerid][pHead] -= 20;
		}
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 3)
		{
			pData[playerid][pPerut] -= sakit;
		}
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 6)
		{
			pData[playerid][pRHand] -= bsakit;
		}
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 5)
		{
			pData[playerid][pLHand] -= asakit;
		}
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 8)
		{
			pData[playerid][pRFoot] -= csakit;
		}
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 7)
		{
			pData[playerid][pLFoot] -= bsakit;
		}
	}
	else if(IsAtEvent[playerid] == 1)
	{
		if(issuerid != INVALID_PLAYER_ID && GetPlayerWeapon(issuerid) && bodypart == 9)
		{
			GivePlayerHealth(playerid, -90);
			SendClientMessageEx(issuerid, -1,"{7fffd4}[ TDM ]{ffffff} Headshot!");
		}
	}
	SurplusBonusDamage(playerid, issuerid, amount, weaponid);
	//PlayerLabelHit(playerid);
	CreateDamageLog(playerid, Float:amount, weaponid, bodypart);
    return 1;
}

public OnPlayerGiveDamage(playerid, damagedid, Float:amount, weaponid, bodypart)
{
	new Float:health,
		Float:armour;

	GetPlayerHealth(damagedid, health);
	GetPlayerArmour(damagedid, armour);
    if(weaponid == 9 && pData[playerid][pAdmin] < 1)
    {
	    if(pData[playerid][pChainshaw] < 3)
	    {
		    pData[playerid][pChainshaw]++;
		    SetPlayerHealth(damagedid, health);
		    SetPlayerArmour(damagedid, armour);
			Info(playerid, "Anda terdeteksi abuse chainsaw peringatan ke 3 akan terkena Kick!");
			amount = 0.0;
		}
		else
		{
		    SendClientMessageToAllEx(COLOR_LIGHTRED, "BotCmd: %s has been kicked from the server, reason: Abusing Chainsaw!", GetName(playerid));
			KickEx(playerid);
		}
	}
	else if(weaponid == 0 && pData[playerid][pAdmin] < 1)// Weapon ID 0 usually represents unarmed (tangan kosong)
    {
		if(pData[playerid][pLevel] < 3)
	    if(pData[damagedid][pHandHits] < 5) // Anti hit jeb 5x
	    {
		    pData[damagedid][pHandHits]++;
		    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "Anti hit", "Kamu masih level rendah tidak bisa memukul Sembarangan\nPerigatan ke 5 Anda akan di kick Oleh Bot", "Okey", "");
		    SetPlayerHealth(damagedid, health);
		    SetPlayerArmour(damagedid, armour);
		    amount = 0.0;
	    }
	    else
	    {
		    SendClientMessageToAllEx(COLOR_LIGHTRED, "BotCmd: %s has been kicked from the server, reason: Dibawah Level 3, Memukul Player lain lebih dari 5x!", GetName(playerid));
		    KickEx(playerid);
	    }
    }
	return 1;
}

public OnPlayerUpdate(playerid)
{
	SurplusHud(playerid);
	new Float:rz;
	new p_PreviousDirection[4];

	static stringlokasi[500], stro[500];
	if (pData[playerid][pWaypoint])
	{
		format(stringlokasi, sizeof(stringlokasi), "%s", pData[playerid][pLocation]);
		PlayerTextDrawSetString(playerid, lokasigps[playerid], stringlokasi);
		format(stro, sizeof(stro), "(%.2f meters)", GetPlayerDistanceFromPoint(playerid, pData[playerid][pWaypointPos][0], pData[playerid][pWaypointPos][1], pData[playerid][pWaypointPos][2]));
		PlayerTextDrawSetString(playerid, valuegps[playerid], stro);
	}

	/*strcpy(p_PreviousDirection, p_TextJembutekekeke[playerid], 4);

	if (IsPlayerInAnyVehicle(playerid))
	{
		GetVehicleZAngle(GetPlayerVehicleID(playerid), rz);
	}
	else
	{
		GetPlayerFacingAngle(playerid, rz);
	}

	if (rz >= 348.75 || rz < 11.25)
	{
		strcpy(p_TextJembutekekeke[playerid], "N", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "North", 16);
	}
	else if (rz >= 258.75 && rz < 281.25)
	{
		strcpy(p_TextJembutekekeke[playerid], "E", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "East", 16);
	}
	else if (rz >= 210.0 && rz < 249.0)
	{
		strcpy(p_TextJembutekekeke[playerid], "SE", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "Southeast", 16);
	}
	else if (rz >= 168.75 && rz < 191.25)
	{
		strcpy(p_TextJembutekekeke[playerid], "S", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "South", 16);
	}
	else if (rz >= 110.0 && rz < 159.0)
	{
		strcpy(p_TextJembutekekeke[playerid], "SW", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "Southwest", 16);
	}
	else if (rz >= 78.75 && rz < 101.25)
	{
		strcpy(p_TextJembutekekeke[playerid], "W", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "West", 16);
	}
	else if (rz >= 20 && rz < 69.0)
	{
		strcpy(p_TextJembutekekeke[playerid], "NW", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "Northwest", 16);
	}
	else if (rz >= 291.0 && rz < 339)
	{
		strcpy(p_TextJembutekekeke[playerid], "NE", 4);
		strcpy(p_TextJembutekekekeLong[playerid], "Northeast", 16);
	}

	if (strcmp(p_PreviousDirection, p_TextJembutekekeke[playerid]) != 0)
	{
		PlayerTextDrawSetString(playerid, Hud_Compas[playerid][0], p_TextJembutekekeke[playerid]);
		PlayerTextDrawSetString(playerid, Hud_Compas[playerid][1], p_TextJembutekekekeLong[playerid]);
	}

	new szAngle[8];
	format(szAngle, sizeof(szAngle), "%.1f", rz);
	PlayerTextDrawSetString(playerid, Hud_Compas[playerid][2], szAngle);
	if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER || GetPlayerState(playerid) == PLAYER_STATE_PASSENGER)*/
    {
        new weaponid = GetPlayerWeapon(playerid);

        // Blokir Desert Eagle (ID: 24) untuk drive-by
        if(weaponid == 24)
        {
            ClearAnimations(playerid); // Hentikan animasi drive-by
            Info(playerid, "Senjata ini tidak bisa digunakan untuk drive-by!");
            return 0; // Blokir tindakan
        }
    }
	p_tick[playerid]++;
	//SAPD Tazer/Taser
	UpdateTazer(playerid);

	//SAPD Road Spike
	CheckPlayerInSpike(playerid);

	//SpeedCam
	static id;
	new vehicled = Vehicle_Nearest2(playerid), query[326];
	if ((id = SpeedCam_Nearest(playerid)) != -1 && GetPlayerSpeedCam(playerid) > CamData[id][CamLimit] && GetPlayerState(playerid) == PLAYER_STATE_DRIVER && pvData[vehicled][cOwner] == pData[playerid][pID] && GetEngineStatus(vehicled) && !pData[playerid][pSpeedTime])
	{
	    if (!IsACruiser(vehicled) && !IsABoat(vehicled) && !IsAPlane(vehicled) && !IsAHelicopter(vehicled) && !IsFactionVeh(vehicled))
	    {
	 		new price = 20 + floatround(GetPlayerSpeedCam(playerid) - CamData[id][CamLimit]);
			new str[500];
	   		format(str, sizeof(str), "Kecepatan (%.0f/%.0f mph)", GetPlayerSpeedCam(playerid), CamData[id][CamLimit]);
	        SetTimerEx("HidePlayerBox", 500, false, "dd", playerid, _:ShowPlayerBox(playerid, 0xFFFFFF66));
    		format(str, sizeof(str), "{ff0000}SPEEDCAM: {ffffff}Kamu telah melebihi kecepatan dan mendapatkan denda sebesar {3BBD44}%s", FormatMoney(price));
     		SendClientMessageEx(playerid, -1, str);
			pvData[vehicled][cTicket] += price;

			mysql_format(g_SQL, query, sizeof(query), "UPDATE vehicle SET ticket = '%d' WHERE id = '%d'", pvData[vehicled][cTicket], pvData[vehicled][cID]);
			mysql_tquery(g_SQL, query);
			pData[playerid][pSpeedTime] = 5;
		}
	}
	return 1;
}

task VehicleUpdate[40000]()
{
	for (new i = 1; i != MAX_VEHICLES; i ++) if(IsEngineVehicle(i) && GetEngineStatus(i))
    {
        if(GetVehicleFuel(i) > 0)
        {
			new fuel = GetVehicleFuel(i);
            SetVehicleFuel(i, fuel - 15);

            if(GetVehicleFuel(i) >= 1 && GetVehicleFuel(i) <= 200)
            {
               Info(GetVehicleDriver(i), "Kendaraan ingin habis bensin, Harap pergi ke ( Gas Station )");
            }
        }
        if(GetVehicleFuel(i) <= 0)
        {
            SetVehicleFuel(i, 0);
            SwitchVehicleEngine(i, false);
        }
    }
	foreach(new ii : PVehicles)
	{
		if(IsValidVehicle(pvData[ii][cVeh]))
		{
			if(pvData[ii][cPlateTime] != 0 && pvData[ii][cPlateTime] <= gettime())
			{
				format(pvData[ii][cPlate], 32, "-");
				SetVehicleNumberPlate(pvData[ii][cVeh], pvData[ii][cPlate]);
				pvData[ii][cPlateTime] = 0;
			}
			if(pvData[ii][cRent] != 0 && pvData[ii][cRent] <= gettime())
			{
				pvData[ii][cRent] = 0;
				new query[128], xuery[128];
				mysql_format(g_SQL, query, sizeof(query), "DELETE FROM vehicle WHERE id = '%d'", pvData[ii][cID]);
				mysql_tquery(g_SQL, query);

				mysql_format(g_SQL, xuery, sizeof(xuery), "DELETE FROM vstorage WHERE owner = '%d'", pvData[ii][cID]);
				mysql_tquery(g_SQL, xuery);
				if(IsValidVehicle(pvData[ii][cVeh])) DestroyVehicle(pvData[ii][cVeh]);
				pvData[ii][cVeh] = INVALID_VEHICLE_ID;
				Iter_SafeRemove(PVehicles, ii, ii);
			}
		}
		if(pvData[ii][cClaimTime] != 0 && pvData[ii][cClaimTime] <= gettime())
		{
			pvData[ii][cClaimTime] = 0;
		}
	}
}

public OnVehicleSirenStateChange(playerid, vehicleid, newstate)
{
    if(newstate)
	{
		return callcmd::elm(playerid);
	}
	else
	{
		return callcmd::elm(playerid);
	}
}

public OnVehicleSpawn(vehicleid)
{
	new S3MP4K[212];
	foreach(new ii : PVehicles)
	{
		if(vehicleid == pvData[ii][cVeh] && pvData[ii][cRent] == 0)
		{
			if(pvData[ii][cInsu] > 0)
    		{
				pvData[ii][cInsu]--;
				pvData[ii][cClaim] = 1;
				pvData[ii][cClaimTime] = gettime() + (1 * 60);
				foreach(new pid : Player)
				{
					if(pvData[ii][cOwner] == pData[pid][pID])
					{
						format(S3MP4K, sizeof(S3MP4K), "INSURANCE: "WHITE_E"Your %s has been destroyed and will be respawned at Insurance Agency with "YELLOW_E"'/claimpv'", GetVehicleName(vehicleid));
						SendClientMessageEx(pid, ARWIN, S3MP4K);
					}
				}
				if(IsValidVehicle(pvData[ii][cVeh]))
					DestroyVehicle(pvData[ii][cVeh]);

				pvData[ii][cVeh] = 0;
				Vehicle_ObjectDestroy(ii);
			}
			else
			{
				foreach(new pid : Player) if (pvData[ii][cOwner] == pData[pid][pID])
        		{
					new query[128];
					mysql_format(g_SQL, query, sizeof(query), "DELETE FROM vehicle WHERE id = '%d'", pvData[pid][cID]);
					mysql_tquery(g_SQL, query);
					if(IsValidVehicle(pvData[ii][cVeh]))
						DestroyVehicle(pvData[ii][cVeh]);
            		Info(pid, "Kendaraan anda hancur dan tidak memiliki insuransi.");
					Iter_SafeRemove(PVehicles, ii, ii);
					Vehicle_ObjectDestroy(ii);
				}
			}
		}
	}
	//System Vehicle Admin
	if(AdminVehicle{vehicleid})
	{
	    DestroyVehicle(vehicleid);
	    AdminVehicle{vehicleid} = false;
	}
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	if(pvData[vehicleid][vELM] == false)
	{
		pvData[vehicleid][vEmergencyLights] = 0;
		ToggleVehicleLights(vehicleid, 0);
		pvData[vehicleid][vLights] = 0;
	}
    return 1;
}

ptask PlayerVehicleUpdate[200](playerid)
{
	new vehicleid = GetPlayerVehicleID(playerid);
	if(IsValidVehicle(vehicleid))
	{
		if(!GetEngineStatus(vehicleid) && IsEngineVehicle(vehicleid))
		{
			SwitchVehicleEngine(vehicleid, false);
		}
		if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			new Float:fHealth;
			GetVehicleHealth(vehicleid, fHealth);
			if(IsValidVehicle(vehicleid) && fHealth <= 350.0)
			{
				SetValidVehicleHealth(vehicleid, 300.0);
				SwitchVehicleEngine(vehicleid, false);
				InfoTD_MSG(playerid, 2500, "~r~Totalled");
			}
		}
		if(IsPlayerInAnyVehicle(playerid) && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
		{
			if(pData[playerid][pHBEMode] == 1)
			{
				new Float:fDamage, fFuel;
				new tstr[64];

				GetVehicleHealth(vehicleid, fDamage);

				if(fDamage <= 350.0) fDamage = 0.0;
				else if(fDamage > 1000.0) fDamage = 1000.0;

				SetPlayerProgressBarValue(playerid, pData[playerid][spdamagebar], fDamage);

				fFuel = GetVehicleFuel(vehicleid);

				if(fFuel < 0) fFuel = 0;
				else if(fFuel > 1000) fFuel = 1000;

				SetPlayerProgressBarValue(playerid, pData[playerid][spfuelbar], fFuel);

				if(!GetEngineStatus(vehicleid))
				{
					PlayerTextDrawSetString(playerid, EngineTDx[playerid], "~r~OFF");
				}
				else
				{
					PlayerTextDrawSetString(playerid, EngineTDx[playerid], "~g~ON");
				}

				format(tstr, sizeof(tstr), "%03.0f", GetVehicleSpeed(vehicleid) / 1);
				PlayerTextDrawSetString(playerid, SpeedYoi[playerid], tstr);
			}
			if(pData[playerid][pHBEMode] == 2)
			{
				new Float:fDamage, fFuel;
				new fuelstr[64], damagestr[62], speedstr[62], vehh[20], veh[20];

				GetVehicleHealth(vehicleid, fDamage);

				if(fDamage <= 350.0) fDamage = 0.0;
				else if(fDamage > 1000.0) fDamage = 1000.0;

				if(fDamage <= 600) vehh = "~r~";
				else if(fDamage <= 1000) vehh = "~g~";
				else if(fDamage <= 800) vehh = "~y~";

				fFuel = GetVehicleFuel(vehicleid);

				if(fFuel < 0) fFuel = 0;
				else if(fFuel > 1000) fFuel = 1000;

				if(fFuel <= 1000) veh = "~g~";
				else if(fFuel <= 700) veh = "~y~";
				else if(fFuel <= 450) veh = "~r~";

				format(speedstr, sizeof(speedstr), "%03.0f", GetVehicleSpeed(vehicleid) / 2);
				PlayerTextDrawSetString(playerid, SpeedTexxd[playerid], speedstr);

				format(fuelstr, sizeof(fuelstr), "%s%d", veh, fFuel / 10);
				PlayerTextDrawSetString(playerid, FuelVehx[playerid], fuelstr);

				format(damagestr, sizeof(damagestr), "%s%.0f", veh, fDamage / 10);
				PlayerTextDrawSetString(playerid, HealthVex[playerid], damagestr);
			}
			else if(pData[playerid][pHBEMode] == 3)
			{
				new Float:fDamage, fFuel, color1, color2;
				new tstr[64];

				GetVehicleColor(vehicleid, color1, color2);

				GetVehicleHealth(vehicleid, fDamage);

				if(fDamage <= 350.0) fDamage = 0.0;
				else if(fDamage > 1000.0) fDamage = 1000.0;

				fFuel = GetVehicleFuel(vehicleid);

				if(fFuel < 0) fFuel = 0;
				else if(fFuel > 1000) fFuel = 1000;

				SetPlayerProgressBarValue(playerid, pData[playerid][FueelHud], fFuel);

				format(tstr, sizeof(tstr), "%.0f", fDamage);
				PlayerTextDrawSetString(playerid, VEHHPCUY[playerid], tstr);

				format(tstr, sizeof(tstr), "%.0f_Mph", GetVehicleSpeed(vehicleid));
				PlayerTextDrawSetString(playerid, SpeedometerProt[playerid], tstr);

				if(GetVehicleModel(vehicleid) != GetPVarInt(playerid, "veh_model"))
				{
					PlayerTextDrawSetPreviewModel(playerid, LuckNarProtVehModels[playerid], GetVehicleModel(vehicleid));
					PlayerTextDrawSetPreviewVehCol(playerid, LuckNarProtVehModels[playerid], color1, color2);
					PlayerTextDrawShow(playerid, LuckNarProtVehModels[playerid]);
					SetPVarInt(playerid, "veh_model", GetVehicleModel(vehicleid));
				}
			}
		}
	}
}

ptask PlayerUpdate[999](playerid)
{
	if(pData[playerid][pSpec] != -1)
	{
		new
			targetid = pData[playerid][pSpec];

		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][1], sprintf("~g~%s_(%d)", ReturnName(targetid), targetid));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][2], sprintf("Cash: ~y~_%s", FormatMoney(pData[targetid][pMoney])));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][3], sprintf("HP:~y~_%d.0", GetHealth(targetid)));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][4], sprintf("AM:~y~_%d.0", GetArmor(targetid)));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][5], sprintf("Int:~y~_%d_~w~WID:~y~_%d", GetPlayerInterior(targetid), GetPlayerVirtualWorld(targetid)));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][6], sprintf("Hungry:~y~_%d%%_~w~Haus:~y~_%d%%", pData[targetid][pHunger], pData[targetid][pEnergy]));
		PlayerTextDrawSetString(playerid, SpectatorInfoTD[playerid][7], sprintf("FPS:~y~_%d_~w~Ping:~y~_%dms", GetPlayerFPS(targetid), GetPlayerPing(targetid)));
	}
	if (pData[playerid][pHauling] > -1)
	{
		new vehicleid = GetPlayerVehicleID(playerid);
		if (IsAHaulTruck(vehicleid))
		{
			if(IsTrailerAttachedToVehicle(GetPlayerVehicleID(playerid)))
			{
				if (!pCheckpointSet[playerid] && !pData[playerid][pStatusTrailer])
				{
					SetGpsCheckpoint(playerid, 258.8071, 1409.5618, 10.5124, 5.5);
					Info(playerid, "Checkpoint telah dipasang! Beli gas oil terlebih dahulu.");

					pCheckpointSet[playerid] = true;
					pData[playerid][pStatusTrailer] = true;
				}
			}
		}
	}

	//Anti-Cheat Vehicle health hack
	if(pData[playerid][pAdmin] < 2)
	{
		for(new v, j = GetVehiclePoolSize(); v <= j; v++) if(GetVehicleModel(v))
		{
			new Float:health;
			GetVehicleHealth(v, health);
			if( (health > VehicleHealthSecurityData[v]) && VehicleHealthSecurity[v] == false)
			{
				if(GetPlayerVehicleID(playerid) == v)
				{
					new playerState = GetPlayerState(playerid);
					if(playerState == PLAYER_STATE_DRIVER)
					{
						SetValidVehicleHealth(v, VehicleHealthSecurityData[v]);
						SendClientMessageToAllEx(COLOR_RED, "ANTICHEAT: "GREY2_E"%s have been auto kicked for vehicle health hack!", pData[playerid][pName]);
						KickEx(playerid);
					}
				}
			}
			if(VehicleHealthSecurity[v] == true)
			{
				VehicleHealthSecurity[v] = false;
			}
			VehicleHealthSecurityData[v] = health;
		}
	}
	//vending update
	PlayerVendingUpdate(playerid);
	//Anti-Money Hack
	if(GetPlayerMoney(playerid) > pData[playerid][pMoney])
	{
		ResetPlayerMoney(playerid);
		GivePlayerMoney(playerid, pData[playerid][pMoney]);
		//SendAdminMessage(COLOR_RED, "Possible money hacks detected on %s(%i). Check on this player. "LG_E"($%d).", pData[playerid][pName], playerid, GetPlayerMoney(playerid) - pData[playerid][pMoney]);
	}
	//Anti Armour Hacks
	new Float:A;
	GetPlayerArmour(playerid, A);
	if(pData[playerid][pAdmin] < 2)
	{
		if(A > 98)
		{
			SetPlayerArmourEx(playerid, 0);
			SendClientMessageToAllEx(COLOR_RED, "ANTICHEAT: "GREY2_E"%s(%i) has been auto kicked for armour hacks!", pData[playerid][pName], playerid);
			KickEx(playerid);
		}
	}
	//Weapon Atth
	if(NetStats_GetConnectedTime(playerid) - WeaponTick[playerid] >= 250)
	{
		static weaponid, ammo, objectslot, count, index;

		for (new i = 2; i <= 7; i++) //Loop only through the slots that may contain the wearable weapons
		{
			GetPlayerWeaponData(playerid, i, weaponid, ammo);
			index = weaponid - 22;

			if (weaponid && ammo && !WeaponSettings[playerid][index][Hidden] && IsWeaponWearable(weaponid) && EditingWeapon[playerid] != weaponid)
			{
				objectslot = GetWeaponObjectSlot(weaponid);

				if (GetPlayerWeapon(playerid) != weaponid)
					SetPlayerAttachedObject(playerid, objectslot, GetWeaponModel(weaponid), WeaponSettings[playerid][index][Bone], WeaponSettings[playerid][index][Position][0], WeaponSettings[playerid][index][Position][1], WeaponSettings[playerid][index][Position][2], WeaponSettings[playerid][index][Position][3], WeaponSettings[playerid][index][Position][4], WeaponSettings[playerid][index][Position][5], 1.0, 1.0, 1.0);

				else if (IsPlayerAttachedObjectSlotUsed(playerid, objectslot)) RemovePlayerAttachedObject(playerid, objectslot);
			}
		}
		for (new i = 4; i <= 8; i++) if (IsPlayerAttachedObjectSlotUsed(playerid, i))
		{
			count = 0;

			for (new j = 22; j <= 38; j++) if (PlayerHasWeapon(playerid, j) && GetWeaponObjectSlot(j) == i)
				count++;

			if(!count) RemovePlayerAttachedObject(playerid, i);
		}
		WeaponTick[playerid] = NetStats_GetConnectedTime(playerid);
	}

	if(pData[playerid][pJail] <= 0)
	{
		if(pData[playerid][pHunger] > 100)
		{
			pData[playerid][pHunger] = 100;
		}
		if(pData[playerid][pHunger] < 0)
		{
			pData[playerid][pHunger] = 0;
		}
		if(pData[playerid][pEnergy] > 100)
		{
			pData[playerid][pEnergy] = 100;
		}
		if(pData[playerid][pEnergy] < 0)
		{
			pData[playerid][pEnergy] = 0;
		}
		if(pData[playerid][pBladder] > 100)
		{
			pData[playerid][pBladder] = 100;
		}
		if(pData[playerid][pBladder] < 0)
		{
			pData[playerid][pBladder] = 0;
		}
		/*if(pData[playerid][pHealth] > 100)
		{
			SetPlayerHealthEx(playerid, 100);
		}*/
	}

	if(pData[playerid][pHBEMode] == 1 && pData[playerid][IsLoggedIn] == true)
	{
		SetPlayerProgressBarValue(playerid, pData[playerid][sphungrybar], pData[playerid][pHunger]);
		SetPlayerProgressBarValue(playerid, pData[playerid][spenergybar], pData[playerid][pEnergy]);
		SetPlayerProgressBarValue(playerid, pData[playerid][spbladdybar], pData[playerid][pBladder]);
	}
	if(pData[playerid][pHBEMode] == 2)
	{
		new hunger[62], drink[62], bladder[62], vehh[20], veh[20];
		if(pData[playerid][pHunger] <= 100) veh = "~g~";
		else if(pData[playerid][pHunger] <= 70) veh = "~y~";
		else if(pData[playerid][pHunger] <= 45) veh = "~r~";

		if(pData[playerid][pEnergy] <= 100) vehh = "~g~";
		else if(pData[playerid][pEnergy] <= 70) vehh = "~y~";
		else if(pData[playerid][pEnergy] <= 45) vehh = "~r~";

		format(hunger, sizeof(hunger), "%s%.0f", hunger, pData[playerid][pHunger]);
		PlayerTextDrawSetString(playerid, LaparS[playerid], sprintf("%d", pData[playerid][pHunger]));

		format(drink, sizeof(drink), "%s%.0f", vehh, pData[playerid][pEnergy]);
		PlayerTextDrawSetString(playerid, Hausx[playerid], sprintf("%d", pData[playerid][pEnergy]));

		format(bladder, sizeof(bladder), "%s%.0f", vehh, pData[playerid][pBladder]);
		PlayerTextDrawSetString(playerid, Pejuhx[playerid], sprintf("%d", pData[playerid][pBladder]));
	}
	else if(pData[playerid][pHBEMode] == 3 && pData[playerid][IsLoggedIn] == true)
	{
		new tstr[100];
	    format(tstr, 250, "%d", pData[playerid][pHunger]);
	    PlayerTextDrawSetString(playerid, HUNGERTEXT[playerid], tstr);
	    PlayerTextDrawShow(playerid, HUNGERTEXT[playerid]);
		SetPlayerProgressBarValue(playerid, pData[playerid][HungerHUDBAR], pData[playerid][pHunger]);

	    format(tstr, 250, "%d", pData[playerid][pEnergy]);
	    PlayerTextDrawSetString(playerid, THIRSTTEXT[playerid], tstr);
	    PlayerTextDrawShow(playerid, THIRSTTEXT[playerid]);
		SetPlayerProgressBarValue(playerid, pData[playerid][ThirstHUDBAR], pData[playerid][pHunger]);

	    format(tstr, 250, "%d", pData[playerid][pBladder]);
	    PlayerTextDrawSetString(playerid, NGUYUHTEXT[playerid], tstr);
	    PlayerTextDrawShow(playerid, NGUYUHTEXT[playerid]);
		SetPlayerProgressBarValue(playerid, pData[playerid][PissHUDBAR], pData[playerid][pHunger]);
	}

	if(pData[playerid][pHospital] == 1)
    {
		if(pData[playerid][pInjured] == 1)
		{
			SetPlayerPosition(playerid, -2028.32, -92.87, 1067.43, 275.78, 1);

			SetPlayerInterior(playerid, 1);
			SetPlayerVirtualWorld(playerid, playerid + 100);

			SetPlayerCameraPos(playerid, -2024.67, -93.13, 1066.78);
			SetPlayerCameraLookAt(playerid, -2028.32, -92.87, 1067.43);
			TogglePlayerControllable(playerid, 0);
			pData[playerid][pInjured] = 0;
			UpdateDynamic3DTextLabelText(pData[playerid][pInjuredLabel], COLOR_ORANGE, "");
			if(pData[playerid][pWeaponLic] != 1)
			{
				ResetPlayerWeaponsEx(playerid);
				for(new i = 0; i < MAX_WEAPONS; i++)
				{
					WeaponLegalStatus[playerid][i] = false;
				}
			}
		}
		pData[playerid][pHospitalTime]++;
		new mstr[64];
		format(mstr, sizeof(mstr), "~n~~n~~n~~w~Recovering... %d", 15 - pData[playerid][pHospitalTime]);
		InfoTD_MSG(playerid, 1000, mstr);

		ApplyAnimation(playerid, "CRACK", "crckdeth2", 4.0, 1, 0, 0, 0, 0);
		ApplyAnimation(playerid, "CRACK", "crckdeth2", 4.0, 1, 0, 0, 0, 0);
        if(pData[playerid][pHospitalTime] >= 15)
        {
            pData[playerid][pHospitalTime] = 0;
            pData[playerid][pHospital] = 0;
			pData[playerid][pHunger] = 50;
			pData[playerid][pEnergy] = 50;
			pData[playerid][pBladder] = 50;
			SetPlayerHealthEx(playerid, 50);
			pData[playerid][pSick] = 0;
			GivePlayerMoneyEx(playerid, -150);
			SetPlayerHealthEx(playerid, 50);

            for (new i; i < 20; i++)
            {
                SendClientMessageEx(playerid, -1, "");
            }

			SendClientMessageEx(playerid, COLOR_GREY, "--------------------------------------------------------------------------------------------------------");
            SendClientMessageEx(playerid, COLOR_WHITE, "Kamu telah keluar dari rumah sakit, kamu membayar $1.50 kerumah sakit.");
            SendClientMessageEx(playerid, COLOR_GREY, "--------------------------------------------------------------------------------------------------------");

			SetPlayerPosition(playerid, 1182.8778, -1324.2023, 13.5784, 269.8747);

            TogglePlayerControllable(playerid, 1);
            SetCameraBehindPlayer(playerid);

            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerInterior(playerid, 0);
			ClearAnimations(playerid);
			TogglePlayerControllable(playerid, true);
			pData[playerid][pSpawned] = 1;
			SetPVarInt(playerid, "GiveUptime", -1);
		}
    }
	if(pData[playerid][pInjured] == 0 || pData[playerid][pHospital] == 1)
	{
		if(DeathRedMade) TextDrawHideForPlayer(playerid, DeathRed);
		if(pData[playerid][pInjured] == 0) DeletePVar(playerid, "DeathAt");
	}
	if(pData[playerid][pInjured] == 1 && pData[playerid][pHospital] != 1)
    {
		new mstr[64], string[30];
        format(mstr, sizeof(mstr), "/death for spawn to hospital");
		InfoTD_MSG(playerid, 1000, mstr);
		format(string, sizeof(string), "(( This Player Is Injured ))");
		UpdateDynamic3DTextLabelText(pData[playerid][pInjuredLabel], COLOR_ORANGE, string);

		ShowDeathRed(playerid);

		new deathat = GetPVarInt(playerid, "DeathAt");
		if(deathat == 0)
		{
			deathat = gettime() + DEATH_WAIT;
			SetPVarInt(playerid, "DeathAt", deathat);
			SetPVarInt(playerid, "DeathTold", 0);
		}
		new left = deathat - gettime();
		if(left > 0)
		{
			format(mstr, sizeof(mstr), "/death dalam %02d:%02d", left / 60, left % 60);
			InfoTD_MSG(playerid, 1000, mstr);
		}
		else if(!GetPVarInt(playerid, "DeathTold"))
		{
			Info(playerid, "Now you can spawn, type '/death' for spawn to hospital.");
			SetPVarInt(playerid, "DeathTold", 1);
		}

		TogglePlayerControllable(playerid, false);
        ApplyAnimation(playerid, "WUZI","CS_Dead_Guy", 4.1, 0, 1, 1, 1, 1, 1);
        SetPlayerHealthEx(playerid, 99999);
    }
	if(pData[playerid][pInjured] == 0 && pData[playerid][pGender] != 0) //Pengurangan Data
	{
		if(++ pData[playerid][pHungerTime] >= 150)
        {
            if(pData[playerid][pHunger] > 0)
            {
                pData[playerid][pHunger]--;
            }
            else if(pData[playerid][pHunger] <= 0)
            {
                //SetPlayerHealth(playerid, health - 10);
          		//SetPlayerDrunkLevel(playerid, 8000);
          		pData[playerid][pSick] = 1;
            }
            pData[playerid][pHungerTime] = 0;
        }
        if(++ pData[playerid][pEnergyTime] >= 120)
        {
            if(pData[playerid][pEnergy] > 0)
            {
                pData[playerid][pEnergy]--;
            }
            else if(pData[playerid][pEnergy] <= 0)
            {
                //SetPlayerHealth(playerid, health - 10);
          		//SetPlayerDrunkLevel(playerid, 8000);
          		pData[playerid][pSick] = 1;
            }
            pData[playerid][pEnergyTime] = 0;
        }
		if(++ pData[playerid][pBladderTime] >= 100)
        {
            if(pData[playerid][pBladder] > 0)
            {
                pData[playerid][pBladder]--;
            }
            else if(pData[playerid][pBladder] <= 0)
            {
                //SetPlayerHealth(playerid, health - 10);
          		//SetPlayerDrunkLevel(playerid, 8000);
          		pData[playerid][pSick] = 1;
            }
            pData[playerid][pBladderTime] = 0;
        }
		if(pData[playerid][pSick] == 1)
		{
			if(++ pData[playerid][pSickTime] >= 200)
			{
				if(pData[playerid][pSick] >= 1)
				{
					new Float:hp;
					GetPlayerHealth(playerid, hp);
					SetPlayerDrunkLevel(playerid, 8000);
					ApplyAnimation(playerid,"CRACK","crckdeth2",4.1,0,1,1,1,1,1);
					Info(playerid, "Sepertinya anda sakit, segeralah pergi ke dokter.");
					SetPlayerHealth(playerid, hp - 3);
					pData[playerid][pSickTime] = 0;
				}
			}
		}
	}
	if (pData[playerid][pSpeedTime] > 0)
	{
	    pData[playerid][pSpeedTime]--;
	}
	if(pData[playerid][pLastChopTime] > 0)
    {
		pData[playerid][pLastChopTime]--;
		new mstr[64];
        format(mstr, sizeof(mstr), "Waktu Pencurian ~r~%d ~w~detik", pData[playerid][pLastChopTime]);
        InfoTD_MSG(playerid, 1000, mstr);
	}
	//Jail Player
	if(pData[playerid][pJail] > 0)
	{
		if(pData[playerid][pJailTime] > 0)
		{
			pData[playerid][pJailTime]--;
			new mstr[128];
			format(mstr, sizeof(mstr), "~b~~h~You will be unjail in ~w~%d ~b~~h~seconds.", pData[playerid][pJailTime]);
			InfoTD_MSG(playerid, 1000, mstr);
		}
		else
		{
			pData[playerid][pJail] = 0;
			pData[playerid][pJailTime] = 0;
			//SpawnPlayer(playerid);
			SetPlayerPositionEx(playerid, 1482.0356,-1724.5726,13.5469,750, 2000);
			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			SendClientMessageToAllEx(COLOR_RED, "Server: "GREY2_E" %s(%d) have been un-jailed by the server. (times up)", pData[playerid][pName], playerid);
		}
	}
	//Arreset Player
	if(pData[playerid][pArrest] > 0)
	{
		if(pData[playerid][pArrestTime] > 0)
		{
			pData[playerid][pArrestTime]--;
			new mstr[128];
			format(mstr, sizeof(mstr), "~b~~h~You will be released in ~w~%d ~b~~h~seconds.", pData[playerid][pArrestTime]);
			InfoTD_MSG(playerid, 1000, mstr);
		}
		else
		{
			pData[playerid][pArrest] = 0;
			pData[playerid][pArrestTime] = 0;
			//SpawnPlayer(playerid);
			SetPlayerPositionEx(playerid, 1526.69, -1678.05, 5.89, 267.76, 2000);
			SetPlayerInterior(playerid, 0);
			SetPlayerVirtualWorld(playerid, 0);
			SetPlayerSpecialAction(playerid, SPECIAL_ACTION_NONE);
			Info(playerid, "You have been auto release. (times up)");
		}
	}
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	if(pData[playerid][pSideJob] == 2)
	{
		vehicleid = GetPlayerVehicleID(playerid);
		if(GetVehicleModel(vehicleid) == 431)
		{
			DisablePlayerCheckpoint(playerid);
			DisablePlayerRaceCheckpoint(playerid);
			Info(playerid, "Anda Dengan Sengaja Keluar Dari Bus, Anda Harus "RED_E"MULAI DARI AWAL.");
			pData[playerid][pBus] = 0;
			pData[playerid][pSideJob] = 0;
			pData[playerid][pInsidejob] = 0;
			pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
			SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
		}
	}
	if(pData[playerid][pSideJob] == 3)
	{
		vehicleid = GetPlayerVehicleID(playerid);
		if(GetVehicleModel(vehicleid) == 530)
		{
			DisablePlayerCheckpoint(playerid);
			DisablePlayerRaceCheckpoint(playerid);
			Info(playerid, "Anda Dengan Sengaja Keluar Dari Forklift, Anda Harus "RED_E"MULAI DARI AWAL.");
			pData[playerid][pSideJob] = 0;
			pData[playerid][pInsidejob] = 0;
			pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
			SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
		}
	}
	if(pData[playerid][pSideJob] == 4)
	{
		vehicleid = GetPlayerVehicleID(playerid);
		if(GetVehicleModel(vehicleid) == 572)
		{
			DisablePlayerCheckpoint(playerid);
			DisablePlayerRaceCheckpoint(playerid);
			Info(playerid, "Anda Dengan Sengaja Keluar Dari Mower, Anda Harus "RED_E"MULAI DARI AWAL.");
			pData[playerid][pSideJob] = 0;
			pData[playerid][pInsidejob] = 0;
			pData[playerid][pCheckPoint] = CHECKPOINT_NONE;
			SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
		}
	}
	if(IsASweeperVeh(GetPlayerVehicleID(playerid)))
	{
		pData[playerid][pInsidejob] = 0;
		SetVehicleToRespawn(GetPlayerVehicleID(playerid));
	}
    if(pData[playerid][pDriveLicApp] > 0)
	{
		// new vehicleid = GetPlayerVehicleID(playerid);
		if(GetVehicleModel(vehicleid) == 602)
		{
		    DisablePlayerCheckpoint(playerid);
			DisablePlayerRaceCheckpoint(playerid);
		    Info(playerid, "Anda Dengan Sengaja Keluar Dari Mobil Latihan, Anda Telah "RED_E"DIDISKUALIFIKASI.");
		    RemovePlayerFromVehicle(playerid);
		    pData[playerid][pDriveLicApp] = 0;
		    SetTimerEx("RespawnPV", 3000, false, "d", vehicleid);
		}
	}
	foreach(new fvehicle : FVehicle)
	{
		if(FactionVehicle[fvehicle][fVehicle] == vehicleid)
		{
			GetVehicleHealth(FactionVehicle[fvehicle][fVehicle], FactionVehicle[fvehicle][fVehicleHealth]);
			FactionVehicle[fvehicle][fVehicleFuel] = GetVehicleFuel(FactionVehicle[fvehicle][fVehicle]);
			GetVehiclePos(FactionVehicle[fvehicle][fVehicle], FactionVehicle[fvehicle][fVehiclePos][0], FactionVehicle[fvehicle][fVehiclePos][1], FactionVehicle[fvehicle][fVehiclePos][2]);
			GetVehicleZAngle(FactionVehicle[fvehicle][fVehicle],FactionVehicle[fvehicle][fVehiclePos][3]);
		}
		return 1;
	}
	pData[playerid][pMarkTemp] = 0;
	return 1;
}

public OnPlayerClickMap(playerid, Float:fX, Float:fY, Float:fZ)
{
	Waypoint_Set(playerid, GetLocation(fX, fY, fZ), fX, fY, fZ);
    if(pData[playerid][pAdminDuty] > 0)
    {
        new vehicleid = GetPlayerVehicleID(playerid);
        if(vehicleid > 0 && GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
        {
            SetVehiclePos(vehicleid, fX, fY, fZ+10);
        }
        else
        {
            SetPlayerPosFindZ(playerid, fX, fY, 999.0);
            SetPlayerVirtualWorld(playerid, 0);
            SetPlayerInterior(playerid, 0);
        }
        Info(playerid, "You've been teleported to "YELLOW_E"%s", GetLocation(fX, fY, fZ));
    }
	foreach (new i : Player)
	{
		if(pData[i][pMarkTemp] == pData[playerid][pMarkTemp] && pData[playerid][pMarkTemp] != 0 && pData[i][pMarkTemp] != 0)
		{
			SetPlayerCheckpoint(i, fX, fY, fZ, 3.0);
			Info(i, "Waypoint Sharing, Lihat pada map.");
		}
    }
    return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	if(pData[playerid][IsLoggedIn] == true)
	{
		pData[playerid][pInt] = newinteriorid;
		if(newinteriorid != 0)
		{
			SetPlayerWeather(playerid, 0);
		}
		else
		{
			SetPlayerWeather(playerid, WorldWeather);
			SetPlayerStreamerSettings(playerid);
		}
	}
	foreach(new i : Player)
	{
		if(pData[i][pSpec] > 0 && pData[i][pSpec] == playerid)
		{
			SetPlayerInterior(i, GetPlayerInterior(playerid));
			SetPlayerVirtualWorld(i, GetPlayerVirtualWorld(playerid));
			PlayerSpectatePlayer(i, playerid);
			if(IsPlayerInAnyVehicle(playerid))
				PlayerSpectateVehicle(i, GetPlayerVirtualWorld(playerid));
			else
			PlayerSpectatePlayer(i, playerid);
		}
	}
	return 1;
}

public OnPlayerSelectDynamicObject(playerid, STREAMER_TAG_OBJECT:objectid, modelid, Float:x, Float:y, Float:z)
{
	if (pData[playerid][pEditFurnFlat] != -1) {
		new flatid = pData[playerid][pEditFurnFlat];

		foreach (new slot : FlatFurnitures[flatid]) if (objectid == FlatFurniture[flatid][slot][furnObject]) {
		switch (SelectFurnitureType[playerid]) {
			case FURNITURE_SELECT_MOVE: {
			pData[playerid][pEditFurniture] = slot;
			pData[playerid][pEditFurnFlat] = flatid;

			EditDynamicObject(playerid, FlatFurniture[flatid][slot][furnObject]);
			SendCustomMessage(playerid, "FURNITURE", "You are now editing the position of \"%s"WHITE_E"\".", FlatFurniture[flatid][slot][furnName]);
			break;
			}
			case FURNITURE_SELECT_DESTROY: {
			SendCustomMessage(playerid, "FURNITURE", "You have destroyed furniture \"%s"WHITE_E"\".", FlatFurniture[flatid][slot][furnName]);
			FlatFurniture_Delete(slot, flatid);

			CancelEdit(playerid);
			pData[playerid][pEditFurniture] = -1;
			pData[playerid][pEditFurnFlat] = -1;
			break;
			}
			case FURNITURE_SELECT_STORE: {
			if (FlatFurniture[flatid][slot][furnUnused])
				return Error(playerid, "This furniture already stored."), CancelEdit(playerid);

			FlatFurniture[flatid][slot][furnUnused] = 1;
			FlatFurniture_Refresh(slot, flatid);
			FlatFurniture_Save(slot, flatid);
			SendCustomMessage(playerid, "FURNITURE", "You have stored furniture \"%s"WHITE_E"\" into your flat.", FlatFurniture[flatid][slot][furnName]);
			break;
			}
		}
		}
	}
	return 1;
}

public OnPlayerSelectionMenuResponse(playerid, extraid, response, listitem, modelid)
{
	switch(extraid)
	{
	    case MODEL_SELECTION_Barricade:
	    {
	        if(response)
	        {
                static
				Float:fX,Float:fY,Float:fZ;

                new index;
                if((index = Barricade_Create(playerid, 2, modelid, "-")) != -1)
                {
                    SendFactionMessage(pData[playerid][pFaction], COLOR_RADIO, "[SAPD Radio] %s(%d) %s: has dropped a roadblock at %s. ((ID %d))", GetFactionRank(playerid), pData[playerid][pFactionRank], ReturnName(playerid), GetLocation(fX, fY, fZ), index);
                    pData[playerid][pEditRoadblock] = index;
                    EditDynamicObject(playerid, BarricadeData[index][cadeObject]);
                }
                else
                {
                    Error(playerid, "Roadblock sudah mencapai batas maksimal ("#MAX_DYNAMIC_ROADBLOCK" roadblock).");
                }
			}
	    }
		case MODEL_SELECTION_Loco:
	    {
	        if(response)
	        {
                new
                price = 5000,
                vehicleid
                ;

                if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
                    return Error(playerid, "You need to be inside vehicle as driver");

                vehicleid = Player_EditVehicleObject[playerid];

                if(vehicleid == -1)
                    return 0;

                Vehicle_ObjectAddObjects(playerid, vehicleid, modelid, OBJECT_TYPE_BODY);

                SendClientMessageEx(playerid, ARWIN,"MODSHOP: "WHITE_E"You have purchased a {00FFFF}%s "WHITE_E"for "GREEN_E"%s.", GetVehObjectNameByModel(modelid), FormatMoney(price));
            }
        }
		case MODEL_SELECTION_Waa:
	    {
	        if(response)
	        {
                new
                price = 5000,
                vehicleid
                ;

                if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
                    return Error(playerid, "You need to be inside vehicle as driver");

                vehicleid = Player_EditVehicleObject[playerid];

                if(vehicleid == -1)
                    return 0;

                Vehicle_ObjectAddObjects(playerid, vehicleid, modelid, OBJECT_TYPE_BODY);

                SendClientMessageEx(playerid, ARWIN,"MODSHOP: "WHITE_E"You have purchased a {00FFFF}%s "WHITE_E"for "GREEN_E"%s.", GetVehObjectNameByModel(modelid), FormatMoney(price));
            }
        }
		case MODEL_SELECTION_Transfender:
	    {
	        if(response)
	        {
                new
                price = 5000,
                vehicleid
                ;

                if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER)
                    return Error(playerid, "You need to be inside vehicle as driver");

                vehicleid = Player_EditVehicleObject[playerid];

                if(vehicleid == -1)
                    return 0;

                Vehicle_ObjectAddObjects(playerid, vehicleid, modelid, OBJECT_TYPE_BODY);

                SendClientMessageEx(playerid, ARWIN,"MODSHOP: "WHITE_E"You have purchased a {00FFFF}%s "WHITE_E"for "GREEN_E"%s.", GetVehObjectNameByModel(modelid), FormatMoney(price));
            }
        }
		case MODEL_SELECTION_SANAVEHICLE:
        {
            if(response)
	        {
                SetPVarInt(playerid, "FactionModelVehicle", modelid);

                Dialog_Show(playerid, SpawnVehiclePD, DIALOG_STYLE_INPUT, "Vehicle Faction", "Input Color: contoh 1 1", "Select", "Cancel");
            }
        }
		case MODEL_SELECTION_SAMDVEHICLE:
        {
            if(response)
	        {
                SetPVarInt(playerid, "FactionModelVehicle", modelid);

                Dialog_Show(playerid, SpawnVehiclePD, DIALOG_STYLE_INPUT, "Vehicle Faction", "Input Color: contoh 1 1", "Select", "Cancel");
            }
        }
        case MODEL_SELECTION_SAGSVEHICLE:
        {
            if(response)
	        {
                SetPVarInt(playerid, "FactionModelVehicle", modelid);

                Dialog_Show(playerid, SpawnVehiclePD, DIALOG_STYLE_INPUT, "Vehicle Faction", "Input Color: contoh 1 1", "Select", "Cancel");
            }
        }
        case MODEL_SELECTION_SAPDVEHICLE:
        {
            if(response)
	        {
                SetPVarInt(playerid, "FactionModelVehicle", modelid);

                Dialog_Show(playerid, SpawnVehiclePD, DIALOG_STYLE_INPUT, "Vehicle Faction", "Input Color: contoh 1 1", "Select", "Cancel");
            }
        }
		case SPAWN_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pSkin] = modelid;
				SetSpawnInfo(playerid, 0, pData[playerid][pSkin], 1691.6810, -1929.9141, 13.5472, 1.7582, 0, 0, 0, 0, 0, 0);
				SetPlayerSkin(playerid, pData[playerid][pSkin]);
				SetPlayerPositionEx(playerid, 1691.6810, -1929.9141, 13.5472, 1.7582, 2000);
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
				UpdatePlayerData(playerid);
				SetTimerEx("SpawnTimer", 4000, false, "i", playerid);

				SendClientMessageEx(playerid, ARWIN, "SERVER: "YELLOW_E"%s {ffffff}Selamat bermain di GTA:Flaretta, jangan lupa baca peraturan!", pData[playerid][pName]);
				SendClientMessageEx(playerid, ARWIN, "SERVER: {ffffff}Anda warga baru? gunakan /claims untuk mengambil benefitnya!");
				SendClientMessageEx(playerid, COLOR_PINK, "You've arrived at Unity Station with money in hand $150.00 & $50.00 in the BANK!");
			}
		}
		case SPAWN_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pSkin] = modelid;
				SetSpawnInfo(playerid, 0, pData[playerid][pSkin], 1691.6810, -1929.9141, 13.5472, 1.7582, 0, 0, 0, 0, 0, 0);
				SetPlayerSkin(playerid, pData[playerid][pSkin]);
				SetPlayerPositionEx(playerid, 1691.6810, -1929.9141, 13.5472, 1.7582, 2000);
				SetPlayerInterior(playerid, 0);
				SetPlayerVirtualWorld(playerid, 0);
				UpdatePlayerData(playerid);
				SetTimerEx("SpawnTimer", 4000, false, "i", playerid);

				SendClientMessageEx(playerid, ARWIN, "SERVER: "YELLOW_E"%s {ffffff}Selamat bermain di GTA:Flaretta, jangan lupa baca peraturan!", pData[playerid][pName]);
				SendClientMessageEx(playerid, ARWIN, "SERVER: {ffffff}Anda warga baru? gunakan /claims untuk mengambil benefitnya!");
				SendClientMessageEx(playerid, COLOR_PINK, "You've arrived at Unity Station with money in hand $150.00 & $50.00 in the BANK!");
			}
		}
		case SHOP_SKIN_MALE:
	    {
	        if(response)
	        {
                new bizid = pData[playerid][pInBiz], price;
                price = bData[bizid][bP][0];
                // pData[playerid][pSkin] = modelid;
                // SetPlayerSkin(playerid, modelid);
                if(pData[playerid][PurchasedClothing] == false) MySQL_CreatePlayerBaju(playerid);
                bajuData[playerid][baju_model][pData[playerid][clothingSelected]] = modelid;
                GivePlayerMoneyEx(playerid, -price);

                bData[bizid][bProd]--;
				SetPlayerSkin(playerid, modelid);
                bData[bizid][bMoney] += Server_Percent(price);
                Server_AddPercent(price);
                Bisnis_Save(bizid);
                SendClientMessageEx(playerid, COLOR_ARWIN, "SHOP: {ffffff}You've purchased {ffff00}Skin {ffffff}for {00ff00}%s",FormatMoney(price));
			}
			else
				return Servers(playerid, "Canceled buy skin");
		}
		case SHOP_SKIN_FEMALE:
	    {
			if(response)
			{
                new bizid = pData[playerid][pInBiz], price;
                price = bData[bizid][bP][0];
                // pData[playerid][pSkin] = modelid;
                // SetPlayerSkin(playerid, modelid);
                if(pData[playerid][PurchasedClothing] == false) MySQL_CreatePlayerBaju(playerid);
                bajuData[playerid][baju_model][pData[playerid][clothingSelected]] = modelid;
				SetPlayerSkin(playerid, modelid);
                GivePlayerMoneyEx(playerid, -price);

                bData[bizid][bProd]--;
                bData[bizid][bMoney] += Server_Percent(price);
                Server_AddPercent(price);
                Bisnis_Save(bizid);
                SendClientMessageEx(playerid, COLOR_ARWIN, "SHOP: {ffffff}You've purchased {ffff00}Skin {ffffff}for {00ff00}%s",FormatMoney(price));
			}
			else
				return Servers(playerid, "Canceled buy skin");
		}
		case VIP_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s telah mengganti skin ID %d.", ReturnName(playerid), modelid);
				Info(playerid, "Anda telah mengganti skin menjadi ID %d", modelid);
			}
			else
				return Servers(playerid, "Canceled buy skin");
		}
		case VIP_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s telah mengganti skin ID %d.", ReturnName(playerid), modelid);
				Info(playerid, "Anda telah mengganti skin menjadi ID %d", modelid);
			}
			else
				return Servers(playerid, "Canceled buy skin");
		}
		case SAPD_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAPD_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAPD_SKIN_WAR:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAGS_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAGS_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAMD_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SAMD_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SANA_SKIN_MALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case SANA_SKIN_FEMALE:
		{
			if(response)
			{
				pData[playerid][pFacSkin] = modelid;
				SetPlayerSkin(playerid, modelid);
				Servers(playerid, "Anda telah mengganti faction skin menjadi ID %d", modelid);
			}
		}
		case TOYS_MODEL:
		{
			if(response)
			{
				new bizid = pData[playerid][pInBiz], price;
				price = bData[bizid][bP][1];

				GivePlayerMoneyEx(playerid, -price);
				if(pData[playerid][PurchasedToy] == false) MySQL_CreatePlayerToy(playerid);
				pToys[playerid][pData[playerid][toySelected]][toy_model] = modelid;
				pToys[playerid][pData[playerid][toySelected]][toy_status] = 1;
				new finstring[750];
				strcat(finstring, ""dot"Spine\n"dot"Head\n"dot"Left upper arm\n"dot"Right upper arm\n"dot"Left hand\n"dot"Right hand\n"dot"Left thigh\n"dot"Right tigh\n"dot"Left foot\n"dot"Right foot");
				strcat(finstring, "\n"dot"Right calf\n"dot"Left calf\n"dot"Left forearm\n"dot"Right forearm\n"dot"Left clavicle\n"dot"Right clavicle\n"dot"Neck\n"dot"Jaw");
				ShowPlayerDialog(playerid, DIALOG_TOYPOSISIBUY, DIALOG_STYLE_LIST, ""WHITE_E"Select Bone", finstring, "Select", "Cancel");

				SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s telah membeli object ID %d seharga %s.", ReturnName(playerid), modelid, FormatMoney(price));
				bData[bizid][bProd]--;
				bData[bizid][bMoney] += Server_Percent(price);
				Server_AddPercent(price);

				new query[128];
				mysql_format(g_SQL, query, sizeof(query), "UPDATE bisnis SET prod='%d', money='%d' WHERE ID='%d'", bData[bizid][bProd], bData[bizid][bMoney], bizid);
				mysql_tquery(g_SQL, query);
			}
			else
			return Servers(playerid, "Canceled buy toys");
		}
		case VIPTOYS_MODEL:
		{
			if(response)
			{
				if(pData[playerid][PurchasedToy] == false) MySQL_CreatePlayerToy(playerid);
				pToys[playerid][pData[playerid][toySelected]][toy_model] = modelid;
				pToys[playerid][pData[playerid][toySelected]][toy_status] = 1;
				new finstring[750];
				strcat(finstring, ""dot"Spine\n"dot"Head\n"dot"Left upper arm\n"dot"Right upper arm\n"dot"Left hand\n"dot"Right hand\n"dot"Left thigh\n"dot"Right tigh\n"dot"Left foot\n"dot"Right foot");
				strcat(finstring, "\n"dot"Right calf\n"dot"Left calf\n"dot"Left forearm\n"dot"Right forearm\n"dot"Left clavicle\n"dot"Right clavicle\n"dot"Neck\n"dot"Jaw");
				ShowPlayerDialog(playerid, DIALOG_TOYPOSISIBUY, DIALOG_STYLE_LIST, ""WHITE_E"Select Bone", finstring, "Select", "Cancel");

				SendNearbyMessage(playerid, 30.0, COLOR_PURPLE, "** %s telah mengambil object ID %d dilocker.", ReturnName(playerid), modelid);
			}
			else
				return Servers(playerid, "Canceled toys");
		}
	}
	return 1;
}


function FitnessTime(playerid)
{
    if(!IsValidTimer(pData[playerid][pActivity])) return 0;
	{
		if(pData[playerid][pActivityTime] >= 100)
		{
			InfoTD_MSG(playerid, 4000, "Done!");
			KillTimer(pData[playerid][pActivity]);
			pData[playerid][pActivityTime] = 0;
			HidePlayerProgressBar(playerid, pData[playerid][activitybar]);
			PlayerTextDrawHide(playerid, ActiveTD[playerid]);
			pData[playerid][pEnergy] -= 3;
			pData[playerid][pBladder] += 2;
    		new asakit = RandomEx(0, 3);
    		new bsakit = RandomEx(0, 3);
    		pData[playerid][pRHand] += bsakit;
    		pData[playerid][pHead] += asakit;
            //InfoMsg(playerid, "Stress Anda Berkurang 8 Persen.");
            SendClientMessage(playerid, COLOR_YELLOW, "[GYM] Stress berkurang, dan Berhasil meningkatkan Kondisi Tubuh");
			//UpFitStats(playerid, playerid);
			ClearAnimations(playerid);
			return 1;
		}
		else if(pData[playerid][pActivityTime] < 100)
		{
			pData[playerid][pActivityTime] += 5;
			SetPlayerProgressBarValue(playerid, pData[playerid][activitybar], pData[playerid][pActivityTime]);
		}
	}
	return 1;
}

GetStructureNameByModel(model) {
    new name[32];

    for (new i = 0; i < sizeof(g_aHouseStructure); i ++) if (g_aHouseStructure[i][e_StructureModel] == model) {
        strcat(name, g_aHouseStructure[i][e_StructureName]);
        break;
    }
    return name;
}

public OnPlayerGiveDamageActor(playerid, damaged_actorid, Float:amount, weaponid, bodypart)
{
    new string[128];
    new attackerName[MAX_PLAYER_NAME];
    new weaponName[24];

    GetPlayerName(playerid, attackerName, sizeof (attackerName));
    GetWeaponName(weaponid, weaponName, sizeof (weaponName));

    format(string, sizeof(string), "%s has made %.0f damage to actor id %d, weapon: %s", attackerName, amount, damaged_actorid, weaponName);
    SendClientMessageToAll(0xFFFFFFFF, string);
    return 1;
}
