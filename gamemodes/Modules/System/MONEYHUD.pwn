#include <YSI\\y_hooks>

new PlayerText:MoneyHudTD[MAX_PLAYERS];

hook OnPlayerConnect(playerid)
{
	MoneyHudTD[playerid] = CreatePlayerTextDraw(playerid, 583.0, 72.0, "_");
	PlayerTextDrawAlignment(playerid, MoneyHudTD[playerid], 3);
	PlayerTextDrawFont(playerid, MoneyHudTD[playerid], 3);
	PlayerTextDrawLetterSize(playerid, MoneyHudTD[playerid], 0.35, 1.4);
	PlayerTextDrawColor(playerid, MoneyHudTD[playerid], 0x2E8B57FF);
	PlayerTextDrawSetOutline(playerid, MoneyHudTD[playerid], 1);
	return 1;
}

task UpdateMoneyHud[1000]()
{
	foreach(new i : Player)
	{
		if(pData[i][pID] < 1) continue;
		PlayerTextDrawSetString(i, MoneyHudTD[i], FormatMoney(pData[i][pMoney]));
		PlayerTextDrawShow(i, MoneyHudTD[i]);
	}
}
