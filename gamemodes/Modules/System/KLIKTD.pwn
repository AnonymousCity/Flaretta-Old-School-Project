//buat textdraw playerid
public OnClickDynamicPlayerTextDraw(playerid, PlayerText:textid)
{
    if(textid == Model_Fish[playerid])
	{
		new isi = randomex(1, 20); // system random progrest
		MoveFish(playerid, isi);
	    new Float: progrest = GetPlayerProgressBarValue(playerid, ProgrestMancing[playerid]);	    
	    if (progrest >= 99.9)
	    {
            PlayerPlaySound(playerid, 1084, 0.0, 0.0, 0.0);
	        ClearAnimations(playerid, 1);
	        FishTime(playerid);
	        SetPlayerProgressBarValue(playerid, ProgrestMancing[playerid], 0.0);
	        for(new i = 0; i < 4; i++)
		    {
		        PlayerTextDrawDestroy(playerid, TDFish[playerid][i]);
		    }
	        PlayerTextDrawDestroy(playerid, Model_Fish[playerid]);
	    	if(IsValidPlayerProgressBar(playerid, ProgrestMancing[playerid])) 
	    	{
			    DestroyPlayerProgressBar(playerid, ProgrestMancing[playerid]);
			}
			CancelSelectTextDraw(playerid);
	        return 1;
	    }
        else {
            PlayerPlaySound(playerid, 1083, 0.0, 0.0, 0.0);
        }
	}
    if(textid == TDFish[playerid][2]) // tombol cancel
	{
	    for(new i = 0; i < 4; i++)
	    {
	        PlayerTextDrawDestroy(playerid, TDFish[playerid][i]);
	    }
	    pData[playerid][pInFish] = 0;
        PlayerPlaySound(playerid, 1055, 0.0, 0.0, 0.0);
	    RemovePlayerAttachedObject(playerid, 9);
	    TogglePlayerControllable(playerid, 1);
        PlayerTextDrawDestroy(playerid, Model_Fish[playerid]);
    	if(IsValidPlayerProgressBar(playerid, ProgrestMancing[playerid])) 
    	{
		    DestroyPlayerProgressBar(playerid, ProgrestMancing[playerid]);
		}
		CancelSelectTextDraw(playerid);
		return 1;
	}
    return 1;
}


//buat textdraw global/yg tidak memiliki [playerid]
public OnClickDynamicTextDraw(playerid, Text:textid)
{
    return 1;
}