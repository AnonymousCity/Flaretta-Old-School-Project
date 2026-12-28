#include <YSI\y_hooks>
#define STATUS_NYALA    1
#define STATUS_MATI     0

new actorrob;
new Text3D:actoraction;
new staturob;

#define AIM_DISTANCE 10.0
#define AIM_ACCURACY 0.98 

LoadRobActor()
{
    actorrob = CreateActor(60, 2410.9392,-1387.4252,24.5317,91.4750);
    CreateDynamic3DTextLabel("Mamang Budi", COLOR_WHITE, 2410.9392,-1387.4252,24.5317 + 1.0, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1);
}

function ChangeStatus()
{
    staturob = STATUS_MATI;
    return 1;
}

function RobActorEnd(playerid, actorid)
{
    ClearActorAnimations(actorid);
    DestroyDynamic3DTextLabel(actoraction);
    SetTimer("ChangeStatus", 1200000, false);
    return 1;
}

function ActoranimGivecash(playerid, actorid)
{
    if(IsValidDynamic3DTextLabel(actoraction))
        DestroyDynamic3DTextLabel(actoraction);

    ApplyActorAnimation(actorid, "SHOP", "SHP_ROB_GIVECASH", 4.0, 0, 0, 0, 1, 0);
    SetTimerEx("RobActorEnd", 25000, false, "dd", playerid, actorid);
    PlayerPlaySound(playerid, 1150, 0.0, 0.0, 0.0);
    new rand = randomex(100000, 150000);
    GivePlayerMoney(playerid, rand);

    new string[15];
    format(string, sizeof(string), "~g~+%s", FormatMoney(rand));
    InfoTD_MSG(playerid, 4000, string);
    Info(playerid, "You get the proceeds from the robbery");
    actoraction = CreateDynamic3DTextLabel("* Take the money from the cashier, then give it to him", COLOR_BLUE, 2410.9392,-1387.4252,24.5317+1.3, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //nama actor
    return 1;
}

hook OnPlayerUpdate(playerid)
{
    if(GetPlayerTargetActor(playerid) == actorrob && staturob == STATUS_MATI)
    {
        staturob = STATUS_NYALA;
        ApplyActorAnimation(actorrob, "SHOP", "SHP_ROB_HANDSUP", 4.0, 0, 0, 0, 1, 0);
        Info(playerid, "Anda menargetkan aim ke Mamang Budi");
        SendFactionMessage(1, COLOR_LB, "[ALARM]: "YELLOW_E"Electronic "LB_E"business alarm triggered, business is under robbery");

        foreach(new i : Player)
        {
            if(pData[i][pAdmin] > 0)
            {
                SendClientMessageEx(playerid, COLOR_LIGHTRED, "[LOGS ROBBERY] "LRED_E"Player "YELLOW_E"%s(%d) "LRED_E"telah merampok Electronic", pData[playerid][pName], playerid);
            }
        }

        actoraction = CreateDynamic3DTextLabel("* Checking the cashier's money with the help of both hands", COLOR_BLUE, 2410.9392,-1387.4252,24.5317+1.3, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //nama actor
        SetTimerEx("ActoranimGivecash", 20000, false, "dd", playerid, actorrob);
    }
    return 1;
}
