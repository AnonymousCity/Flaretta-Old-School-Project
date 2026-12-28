#include <YSI\y_hooks>


enum
{
    DIALOG_PHONE_TEKS
};

CMD:phone(playerid, params[])
{
	if(pData[playerid][pPhone] == 0) return Error(playerid, "Anda tidak memiliki Ponsel!");
	
	new str[512], info[512];
	format(str, sizeof(str), "GPS\nCall Number\nMessage Number\nMy Contact\nPhone Status");
	strcat(info, str);

	ShowPlayerDialog(playerid, DIALOG_PHONE_TEKS, DIALOG_STYLE_LIST, "Phone", info, "Select", "Close");
	return 1;
}

CMD:callteks(playerid)
{
    if(pData[playerid][pPhoneStatus] == 0) 
	{
		return Error(playerid, "Handphone anda sedang dimatikan");
	}	
	ShowPlayerDialog(playerid, DIALOG_PHONE_DIALUMBER, DIALOG_STYLE_INPUT, "Dial Number", "Please enter the number that you wish to dial below:", "Dial", "Back");
    return 1;
}

CMD:smsteks(playerid)
{
    if(pData[playerid][pPhoneStatus] == 0) 
	{
		return Error(playerid, "Handphone anda sedang dimatikan");
	}
	ShowPlayerDialog(playerid, DIALOG_PHONE_SENDSMS, DIALOG_STYLE_INPUT, "Send Text Message", "Please enter the number that you wish to send a text message to:", "Dial", "Back");
    return 1;
}

CMD:gpsteks(playerid)
{
    if(pData[playerid][pPhoneStatus] == 0) 
	{
		return Error(playerid, "Handphone anda sedang dimatikan");
	}
	ShowPlayerDialog(playerid, DIALOG_GPS, DIALOG_STYLE_LIST, "{BABABA}Exotisct {FFFFFF}- GPS Menu", "Disable GPS\nGeneral Location\nPublic Location\nJobs\nShowroom\nMy Proprties\nMy Mission", "Select", "Close");
    return 1;
}

CMD:contactteks(playerid)
{
   ShowContacts(playerid);
   return 1;
}
CMD:togphone(playerid)
{
    ShowPlayerDialog(playerid, DIALOG_TOGGLEPHONE, DIALOG_STYLE_LIST, "Setting", "Phone On\nPhone Off", "Select", "Back");
    return 1;
}
hook OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
    if(dialogid == DIALOG_PHONE_TEKS)
	{
		if(response)
		{
			switch(listitem)
			{
				case 0:
				{
					return callcmd::gpsteks(playerid);
				}
				case 1:
				{
					return callcmd::callteks(playerid);
				}
				case 2:
				{
					return callcmd::smsteks(playerid);
				}
				case 3:
				{
					return callcmd::contactteks(playerid);
				}
				case 4:
				{
					return callcmd::togphone(playerid);
				}
			}
		}
	}
    return 1;
}