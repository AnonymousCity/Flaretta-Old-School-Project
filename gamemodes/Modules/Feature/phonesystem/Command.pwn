/*CMD:phone(playerid, params[])
{
	if(pData[playerid][pPhone] == 0) return Error(playerid, "Anda tidak memiliki Ponsel!");
	ShowPlayerDialog(playerid, DIALOG_TOGGLEPHONE, DIALOG_STYLE_LIST, "Setting", "Phone On\nPhone Off", "Select", "Back");
	return 1;
}*/

CMD:phone(playerid, params[])
{
    if(pData[playerid][pInPhone] == 1) return Error(playerid, "Ponsel anda sudah menyala");
	if(pData[playerid][pPhone] == 0) return Error(playerid, "Anda tidak memiliki Ponsel!");
	Phone_TextdrawPlay(playerid);
	return 1;
}