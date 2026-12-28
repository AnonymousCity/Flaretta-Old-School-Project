new actoridrob;
new AdaYangSedangRob, TimeRob;
new Text3D:rpactor,
    Text3D:rpactor2
;

Loadrobactor()
{
    CreateDynamic3DTextLabel("Mabuhay Darapathi", COLOR_WHITE, 2351.1699, -1263.3860, 22.5091+1.0, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //nama actor
    actoridrob = CreateActor(60, 2351.1699, -1263.3860, 22.5091, 91.7652);
}

function ActorClearAnimation(actorid)
{
    ClearActorAnimations(actorid);
    resetRPactor(rpactor2);
    TimeRob = 3600;
    AdaYangSedangRob = 0;
}

function ActorGiveCash(playerid, actorid)
{
    ApplyActorAnimation(actorid, "SHOP", "SHP_ROB_GIVECASH", 4.0, 0, 0, 0, 1, 0);
    SetTimerEx("ActorClearAnimation", 16000, false, "d", actorid);
    PlayerPlaySound(playerid, 1150, 0.0, 0.0, 0.0);
    resetRPactor(rpactor);
    new rand = randomex(1000, 1500);
    GivePlayerMoneyEx(playerid, rand);
    Info(playerid, "You get the proceeds from the robbery");
    rpactor2 = CreateDynamic3DTextLabel("* Take the money from the cashier, then give it to him", COLOR_PURPLE, 2351.1699, -1263.3860, 22.5091+1.3, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1); //nama actor
    return 1;
}

resetRPactor(Text3D:namalabel)
{
    DestroyDynamic3DTextLabel(namalabel);
}

task WakuRobActor[1000]()
{
    if(TimeRob > 0)
    {
        TimeRob--;
    } 
}