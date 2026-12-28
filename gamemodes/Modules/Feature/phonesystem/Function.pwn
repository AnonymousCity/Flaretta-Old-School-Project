#include <YSI\y_hooks>
#define PHONE_FIRST_MENU_INDEX   11 
#define PHONE_MENU_COUNT         4

#define PHONE_MENU_RINGTONE     2 
#define PHONE_TEXT_RINGTONE     4
#define PHONE_CALL_RINGTONE     3

#define PHONE_CALL_MENU     3
#define PHONE_SMS_MENU      4
#define PHONE_BOOK_MENU     2

#define RINGTON_1   1
#define RINGTON_2   2
#define RINGTON_3   3
#define RINGTON_4   4

UpdatePhoneMenuHighlight(playerid)
{
    for (new i = 0; i < PHONE_MENU_COUNT; i++)
    {
        new PlayerText:td = PhoneMenu[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneSettingHighlights(playerid)
{
    for (new i = 0; i < PHONE_MENU_COUNT; i++)
    {
        new PlayerText:td = SettingPhone[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneRingtoneMenuHiglight(playerid)
{
    for (new i = 0; i < PHONE_MENU_RINGTONE; i++)
    {
        new PlayerText:td = MenuRingtone[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}


UpdatePhoneRingtoneTextHiglight(playerid)
{
    for (new i = 0; i < PHONE_TEXT_RINGTONE; i++)
    {
        new PlayerText:td = TextRingtone[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneRingtoneCallHiglight(playerid)
{
    for (new i = 0; i < PHONE_CALL_RINGTONE; i++)
    {
        new PlayerText:td = CallRingtone[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneCallMenuHiglight(playerid)
{
    for (new i = 0; i < PHONE_CALL_MENU; i++)
    {
        new PlayerText:td = CallMenu[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneSmsMenuHighlight(playerid)
{
    for (new i = 0; i < PHONE_SMS_MENU; i++)
    {
        new PlayerText:td = SmsMenu[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}

UpdatePhoneBookMenuHighligt(playerid)
{
    for (new i = 0; i < PHONE_BOOK_MENU; i++)
    {
        new PlayerText:td = PhoneBookMenu[playerid][PHONE_FIRST_MENU_INDEX + i];

        if(i == SelectedSlot[playerid]) {
            PlayerTextDrawColor(playerid, td, 0x808080FF);
        }
        else
        {
            PlayerTextDrawColor(playerid, td, 0xFFFFFFFF);
        }

        PlayerTextDrawShow(playerid, td); // refresh
    }
}


Phone_TextdrawMenu(playerid)
{
    PhonePlay[playerid] = 0;
    for (new i = 0; i < 27; i++) PlayerTextDrawShow(playerid, PhoneMenu[playerid][i]);
    Phone_HidePlay(playerid);
    UpdatePhoneMenuHighlight(playerid);
}

Phone_HideMenu(playerid)
{
    for (new i = 0; i < 27; i++) PlayerTextDrawHide(playerid, PhoneMenu[playerid][i]);
}

Phone_TextdrawPlay(playerid)
{
    SelectedSlot[playerid] = 0;
    PhonePlay[playerid] = 1;
    pData[playerid][pInPhone] = 1;
    for (new i = 0; i < 22; i++) PlayerTextDrawShow(playerid, PhoneTD[playerid][i]);
    SelectTextDraw(playerid, 0x808080FF);
}

Phone_HidePlay(playerid)
{
    SelectedSlot[playerid] = 0;
    PhonePlay[playerid] = 0;
    for (new i = 0; i < 22; i++) PlayerTextDrawHide(playerid, PhoneTD[playerid][i]);
}

Phone_TextdrawSetting(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawShow(playerid, SettingPhone[playerid][i]);
    UpdatePhoneSettingHighlights(playerid);
    Phone_HideMenu(playerid);
}

Phone_HideSettings(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawHide(playerid, SettingPhone[playerid][i]);
}

Phone_TextdrawRingtone(playerid)
{
    for (new i = 0; i < 24; i++) PlayerTextDrawShow(playerid, MenuRingtone[playerid][i]);
    UpdatePhoneRingtoneMenuHiglight(playerid);
    Phone_HideSettings(playerid);
}

Phone_HideMenuRingtone(playerid)
{
    for (new i = 0; i < 24; i++) PlayerTextDrawHide(playerid, MenuRingtone[playerid][i]);
}

Phone_TextdrawTextRingtone(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawShow(playerid, TextRingtone[playerid][i]);
    UpdatePhoneRingtoneTextHiglight(playerid);
    Phone_HideMenuRingtone(playerid);
}

Phone_HideTextRingtone(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawHide(playerid, TextRingtone[playerid][i]);
    pData[playerid][pSelectRingtone] = 0;
}

Phone_TextdrawCallRingtone(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawShow(playerid, CallRingtone[playerid][i]);
    UpdatePhoneRingtoneCallHiglight(playerid);
    Phone_HideMenuRingtone(playerid);
}

Phone_HideCallRingtone(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawHide(playerid, CallRingtone[playerid][i]);
    pData[playerid][pSelectRingtone] = 0;
}

Phone_TextdrawCallMenu(playerid)
{
    for (new i = 0; i < 25; i++) PlayerTextDrawShow(playerid, CallMenu[playerid][i]);
    UpdatePhoneCallMenuHiglight(playerid);
    Phone_HideMenu(playerid);
}

Phone_HideCallMenu(playerid)
{
    for (new i = 0; i < 25; i++) PlayerTextDrawHide(playerid, CallMenu[playerid][i]);
}

Phone_TextdrawSmsMenu(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawShow(playerid, SmsMenu[playerid][i]);
    UpdatePhoneSmsMenuHighlight(playerid);
    Phone_HideMenu(playerid);
}

Phone_HideSmsMenu(playerid)
{
    for (new i = 0; i < 26; i++) PlayerTextDrawHide(playerid, SmsMenu[playerid][i]);
}

Phone_TextdrawBookMenu(playerid)
{
    for (new i = 0; i < 24; i++) PlayerTextDrawShow(playerid, PhoneBookMenu[playerid][i]);
    UpdatePhoneBookMenuHighligt(playerid);
    Phone_HideMenu(playerid);
}

Phone_HideBookMenu(playerid)
{
    for (new i = 0; i < 24; i++) PlayerTextDrawHide(playerid, PhoneBookMenu[playerid][i]);
}

Phone_Seeyou(playerid)
{
    for (new i = 0; i < 19; i++) PlayerTextDrawShow(playerid, PhoneSeeyou[playerid][i]);
    Phone_HideBookMenu(playerid);
    Phone_HideSmsMenu(playerid);
    Phone_HideCallMenu(playerid);
    Phone_HideCallRingtone(playerid);
    Phone_HideTextRingtone(playerid);
    Phone_HideMenuRingtone(playerid);
    Phone_HideSettings(playerid);
    Phone_HidePlay(playerid);
    Phone_HideMenu(playerid); 
}
Phone_Hideseeyou(playerid)
{
    for (new i = 0; i < 19; i++) PlayerTextDrawHide(playerid, PhoneSeeyou[playerid][i]);
}

Phone_Loading(playerid)
{
    for (new i = 0; i < 19; i++) PlayerTextDrawShow(playerid, PhoneLoading[playerid][i]);
}

Phone_HideLoading(playerid)
{
    for (new i = 0; i < 19; i++) PlayerTextDrawHide(playerid, PhoneLoading[playerid][i]);
}

function Phone_TimerOff(playerid)
{
    Phone_Hideseeyou(playerid);
    Phone_Loading(playerid);
    SetTimerEx("Phone_Off", 3000, false, "d", playerid);
}

function Phone_Off(playerid)
{
    Phone_HideLoading(playerid); // phone mati
    CancelSelectTextDraw(playerid);
    pData[playerid][pInPhone] = 0;
    pData[playerid][pSelectRingtone] = 0;
}
hook OnClickDynamicPlayerTD(playerid, PlayerText:textid)
{
    if(textid == PhoneTD[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == PhoneTD[playerid][15])
    {
        Phone_TextdrawMenu(playerid);
    }
    // ------------- MENU PHONE
    if(textid == PhoneMenu[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == PhoneMenu[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_MENU_COUNT - 1;
        UpdatePhoneMenuHighlight(playerid);
    }
    if(textid == PhoneMenu[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_MENU_COUNT)
            SelectedSlot[playerid] = 0;
        UpdatePhoneMenuHighlight(playerid);
    }
    if (textid == PhoneMenu[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneActionMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == PhoneMenu[playerid][15])
    {
        PhoneActionMenu(playerid, SelectedSlot[playerid]);
    }
    for (new i = 0; i < PHONE_MENU_COUNT; i++)
    {
        if (textid == PhoneMenu[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneMenuHighlight(playerid);
            PhoneActionMenu(playerid, i);
            break;
        }
    }


    // --------- SETTING SELECT
    if(textid == SettingPhone[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == SettingPhone[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_MENU_COUNT - 1;
        UpdatePhoneSettingHighlights(playerid);
    }
    if(textid == SettingPhone[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_MENU_COUNT)
            SelectedSlot[playerid] = 0;
        UpdatePhoneSettingHighlights(playerid);
    }
    if (textid == SettingPhone[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneActionSetting(playerid, SelectedSlot[playerid]);
    }
    if (textid == SettingPhone[playerid][15])
    {
        PhoneActionSetting(playerid, SelectedSlot[playerid]);
    }
    if (textid == SettingPhone[playerid][16])
    {
        Phone_HideSettings(playerid);
        Phone_TextdrawMenu(playerid);
    }
    for (new i = 0; i < PHONE_MENU_COUNT; i++)
    {
        if (textid == SettingPhone[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneSettingHighlights(playerid);
            PhoneActionSetting(playerid, i);
            break;
        }
    }

    // --------- RINGTONE
    if(textid == MenuRingtone[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == MenuRingtone[playerid][16]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_MENU_RINGTONE - 1;
        UpdatePhoneRingtoneMenuHiglight(playerid);
    }
    if(textid == MenuRingtone[playerid][18]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_MENU_RINGTONE)
            SelectedSlot[playerid] = 0;
        UpdatePhoneRingtoneMenuHiglight(playerid);
    }
    if (textid == MenuRingtone[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneActionRingtone_Menu(playerid, SelectedSlot[playerid]);
    }
    if (textid == MenuRingtone[playerid][14])
    {
        PhoneActionRingtone_Menu(playerid, SelectedSlot[playerid]);
    }
    if (textid == MenuRingtone[playerid][15])
    {
        Phone_HideMenuRingtone(playerid);
        Phone_TextdrawSetting(playerid);
    }
    for (new i = 0; i < PHONE_MENU_RINGTONE; i++)
    {
        if (textid == MenuRingtone[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneRingtoneMenuHiglight(playerid);
            PhoneActionRingtone_Menu(playerid, i);
            break;
        }
    }

    // --------- TEXT RINGTONE
    if(textid == TextRingtone[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == TextRingtone[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_TEXT_RINGTONE - 1;
        UpdatePhoneRingtoneTextHiglight(playerid);
        PhoneActionRingtone_Text(playerid, SelectedSlot[playerid]);
    }
    if(textid == TextRingtone[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_TEXT_RINGTONE)
            SelectedSlot[playerid] = 0;
        UpdatePhoneRingtoneTextHiglight(playerid);
        PhoneActionRingtone_Text(playerid, SelectedSlot[playerid]);
    }
    if (textid == TextRingtone[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneActionRingtone_Text(playerid, SelectedSlot[playerid]);
    }
    if (textid == TextRingtone[playerid][15])
    {
        ShowPlayerDialog(playerid, DIALOG_TEXTRINGTONE, DIALOG_STYLE_MSGBOX, "Confirm", "Would you like to use this ringtone?", "Confirm", "Close");
    }
    if (textid == TextRingtone[playerid][16])
    {
        Phone_HideTextRingtone(playerid);
        Phone_TextdrawRingtone(playerid);
    }
    for (new i = 0; i < PHONE_TEXT_RINGTONE; i++)
    {
        if (textid == TextRingtone[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneRingtoneTextHiglight(playerid);
            PhoneActionRingtone_Text(playerid, i);
            break;
        }
    }
    // --------- CALL RINGTONE
    if(textid == CallRingtone[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == CallRingtone[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_CALL_RINGTONE - 1;
        UpdatePhoneRingtoneCallHiglight(playerid);
        PhoneActionRingtone_Call(playerid, SelectedSlot[playerid]);
    }
    if(textid == CallRingtone[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_CALL_RINGTONE)
            SelectedSlot[playerid] = 0;
        UpdatePhoneRingtoneCallHiglight(playerid);
        PhoneActionRingtone_Call(playerid, SelectedSlot[playerid]);
    }
    if (textid == CallRingtone[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneActionRingtone_Call(playerid, SelectedSlot[playerid]);
    }
    if (textid == CallRingtone[playerid][15])
    {
        ShowPlayerDialog(playerid, DIALOG_RINGTONE, DIALOG_STYLE_MSGBOX, "Confirm", "Would you like to use this ringtone?", "Confirm", "Close");
    }
    if (textid == CallRingtone[playerid][16])
    {
        Phone_HideCallRingtone(playerid);
        Phone_TextdrawRingtone(playerid);
    }
    for (new i = 0; i < PHONE_CALL_RINGTONE; i++)
    {
        if (textid == CallRingtone[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneRingtoneCallHiglight(playerid);
            PhoneActionRingtone_Call(playerid, i);
            break;
        }
    }

    // --------- CALL MENU
    if(textid == CallMenu[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == CallMenu[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_CALL_MENU - 1;
        UpdatePhoneCallMenuHiglight(playerid);
    }
    if(textid == CallMenu[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_CALL_MENU)
            SelectedSlot[playerid] = 0;
        UpdatePhoneCallMenuHiglight(playerid);
    }
    if (textid == CallMenu[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneAction_CallMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == CallMenu[playerid][15])
    {
        PhoneAction_CallMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == CallMenu[playerid][16])
    {
        Phone_HideCallMenu(playerid);
        Phone_TextdrawMenu(playerid);
    }
    for (new i = 0; i < PHONE_CALL_MENU; i++)
    {
        if (textid == CallMenu[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneCallMenuHiglight(playerid);
            PhoneAction_CallMenu(playerid, i);
            break;
        }
    }

    // --------- SMS MENU
    if(textid == SmsMenu[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == SmsMenu[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_SMS_MENU - 1;
        UpdatePhoneSmsMenuHighlight(playerid);
    }
    if(textid == SmsMenu[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_SMS_MENU)
            SelectedSlot[playerid] = 0;
        UpdatePhoneSmsMenuHighlight(playerid);
    }
    if (textid == SmsMenu[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneAction_SmsMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == SmsMenu[playerid][15])
    {
        PhoneAction_SmsMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == SmsMenu[playerid][16])
    {
        Phone_HideSmsMenu(playerid);
        Phone_TextdrawMenu(playerid);
    }
    for (new i = 0; i < PHONE_SMS_MENU; i++)
    {
        if (textid == SmsMenu[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneSmsMenuHighlight(playerid);
            PhoneAction_SmsMenu(playerid, i);
            break;
        }
    }

    // --------- PHONEBOOK MENU
    if(textid == PhoneBookMenu[playerid][9])
    {
        ShowPlayerDialog(playerid, DIALOG_PHONE_SEEYOU, DIALOG_STYLE_MSGBOX, "Are you sure?", "Are you sure you want to turn your phone OFF?", "Yes", "No");
    }
    if(textid == PhoneBookMenu[playerid][17]) //button up
    {
        if (--SelectedSlot[playerid] < 0)
            SelectedSlot[playerid] = PHONE_BOOK_MENU - 1;
        UpdatePhoneBookMenuHighligt(playerid);
    }
    if(textid == PhoneBookMenu[playerid][19]) //button down
    {
        if (++SelectedSlot[playerid] >= PHONE_BOOK_MENU)
            SelectedSlot[playerid] = 0;
        UpdatePhoneBookMenuHighligt(playerid);
    }
    if (textid == PhoneBookMenu[playerid][PHONE_FIRST_MENU_INDEX + SelectedSlot[playerid]])
    {
        PhoneAction_BookMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == PhoneBookMenu[playerid][15])
    {
        PhoneAction_BookMenu(playerid, SelectedSlot[playerid]);
    }
    if (textid == PhoneBookMenu[playerid][16])
    {
        Phone_HideBookMenu(playerid);
        Phone_TextdrawMenu(playerid);
    }
    for (new i = 0; i < PHONE_BOOK_MENU; i++)
    {
        if (textid == PhoneBookMenu[playerid][PHONE_FIRST_MENU_INDEX + i])
        {
            SelectedSlot[playerid] = i;
            UpdatePhoneBookMenuHighligt(playerid);
            PhoneAction_BookMenu(playerid, i);
            break;
        }
    }
    return 1;
}

PhoneAction_BookMenu(playerid, slot)
{
    switch(slot)
    {
        case 0:
        {
            ShowPlayerDialog(playerid, DIALOG_PHONE_ADDCONTACTNEW, DIALOG_STYLE_INPUT, "New Contact", "Please enter the name of the contact below:", "Submit", "Back");
        }
        case 1:
        {
            ShowContacts(playerid);
        }
    }
}

PhoneAction_SmsMenu(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
			ShowContacts(playerid);
        }
        case 1:
        {
            ShowPlayerDialog(playerid, DIALOG_PHONE_SENDSMS, DIALOG_STYLE_INPUT, "Send Text Message", "Please enter the number that you wish to send a text message to:", "Dial", "Back");
        }
        case 2: Error(playerid, "Masih Dalam perkembangan");
        case 3: Error(playerid, "Masih Dalam perkembangan");
    }
}

PhoneAction_CallMenu(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
           ShowPlayerDialog(playerid, DIALOG_PHONE_ADDCONTACTNEW, DIALOG_STYLE_INPUT, "New Contact", "Please enter the name of the contact below:", "Submit", "Back");
        }
        case 1:
        {
            ShowPlayerDialog(playerid, DIALOG_PHONE_DIALUMBER, DIALOG_STYLE_INPUT, "Inser a number", "Insert number you want to call.", "Confirm", "Close");
        }
        case 2:
        {
            ShowHistoryCall(playerid);
        }
    }
}

PhoneActionRingtone_Call(playerid, slot)
{
    switch (slot)
    {
        case 0: 
        {
            PlayerPlaySound(playerid, 20600, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_1;
        }
        case 1:
        {
            PlayerPlaySound(playerid, 23000, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_2;
        }
        case 2:
        {
            PlayerPlaySound(playerid, 20804, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_3;
        }
    }
}

PhoneActionRingtone_Text(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
            PlayerPlaySound(playerid, 1055, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_1;
        }
        case 1:
        {
            PlayerPlaySound(playerid, 1054, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_2;
        }
        case 2:
        {
            PlayerPlaySound(playerid, 1085, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_3;
        }
        case 3:
        {
            PlayerPlaySound(playerid, 1084, 0,0,0);
            pData[playerid][pSelectRingtone] = RINGTON_4;
        }
    }
}

PhoneActionRingtone_Menu(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
            Phone_TextdrawCallRingtone(playerid);
        }
        case 1:
        {
            Phone_TextdrawTextRingtone(playerid);
        }
    }
}
PhoneActionSetting(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
            Phone_TextdrawRingtone(playerid);
        }
        case 1:
        {
            switch(pData[playerid][pAirplaneMode])
            {
                case 0:
                {
                    PlayerTextDrawSetString(playerid, SettingPhone[playerid][23], "Disable airplane mode");
                    pData[playerid][pAirplaneMode] = 1;
                }
                case 1:
                {
                    PlayerTextDrawSetString(playerid, SettingPhone[playerid][23], "Enable airplane mode");
                    pData[playerid][pAirplaneMode] = 0;
                }
            }
        }
        case 2:
        {
            switch(pData[playerid][pSilentmode])
            {
                case 0:
                {
                    PlayerTextDrawSetString(playerid, SettingPhone[playerid][24], "Disable silent mode");
                    pData[playerid][pSilentmode] = 1;
                }
                case 1:
                {
                    PlayerTextDrawSetString(playerid, SettingPhone[playerid][24], "Enable silent mode");
                    pData[playerid][pSilentmode] = 0;
                }
            }
        }
        case 3:
        {
            new string[128];
            format(string, sizeof(string), "Phone Number: %d\nPhone Credits: %d", pData[playerid][pPhone], pData[playerid][pPhoneCredit]);
            ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "Phone Info", string, "Close", "");
        }
    }
}

PhoneActionMenu(playerid, slot)
{
    switch (slot)
    {
        case 0:
        {
            Phone_TextdrawBookMenu(playerid);
        }
        case 1:
        {
            Phone_TextdrawSmsMenu(playerid);
        }
        case 2:
        {
            Phone_TextdrawCallMenu(playerid);
        }
        case 3:
        {
            Phone_TextdrawSetting(playerid);
        }
    }
}

ptask phoneclocktimer[1000](playerid)
{
    new stringphone_jam[64], stringphone_tanggal[64];
    new hours, minutes, seconds;
    new days, months, years;

    gettime(hours, minutes, seconds);
    getdate(years, months, days);

    new MonthName[12][] =
    {
        "January", "February", "March", "April", "May", "June",
        "July",	"August", "September", "October", "November", "December"
    };

    format(stringphone_jam, sizeof stringphone_jam, "%02d:%02d", hours, minutes);
    PlayerTextDrawSetString(playerid, PhoneTD[playerid][11], stringphone_jam);

    format(stringphone_tanggal, sizeof stringphone_tanggal, "%02d %s %04d", days, MonthName[months - 1], years);
    PlayerTextDrawSetString(playerid, PhoneTD[playerid][12], stringphone_tanggal);
}
