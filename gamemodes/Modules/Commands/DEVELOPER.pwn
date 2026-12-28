// Deklarasi variabel global
new Text: countdownText;
new Text: countdownText2;
new arii = 50;

// Forward deklarasi untuk fungsi otomatis
forward UpdateCountdown(playerid);
public UpdateCountdown(playerid)
{
    if (arii > 0)
    {
        new string[128];
        format(string, sizeof(string), "RESTARING", arii);
        format(string, sizeof(string), "%d SECONDS", arii);
        TextDrawSetString(countdownText2, string);
        TextDrawShowForAll(countdownText2);
        TextDrawShowForAll(countdownText);
        arii--;

        SetTimerEx("UpdateCountdown", 1000, false, "i", playerid);
    }
    else
    {
        TextDrawHideForAll(countdownText);
        TextDrawHideForAll(countdownText2);
        TextDrawDestroy(countdownText);
        TextDrawDestroy(countdownText2);
        arii = 50; // Reset count for future use

        // Kick all players except the admin
        foreach (new pid : Player)
        {
            if (pid != playerid)
            {
                UpdateWeapons(pid);
                UpdatePlayerData(pid);
                GameTextForPlayer(pid, "Sorry, the server will be under restart and your data has been saved.", 3000, 5);
                KickEx(pid);
            }
        }

        // Lock the server
        SendRconCommand("hostname GTA:Flaretta Lock [Restart]");
        SendRconCommand("password restartservereleven"); // Replace 'yourpassword' with your actual server password
    }

    return 1;
}

CMD:restartserver(playerid, params[])
{
    if (pData[playerid][pAdmin] < 6)
    {
        return PermissionError(playerid);
    }

    // Initialize the TextDraw here if it wasn't initialized before
    countdownText = TextDrawCreate(292.000, 3.000, "RESTARING");
    TextDrawLetterSize(countdownText, 0.289, 1.600);
    TextDrawAlignment(countdownText, 1);
    TextDrawColor(countdownText, -1);
    TextDrawSetShadow(countdownText, 0);
    TextDrawSetOutline(countdownText, 1);
    TextDrawBackgroundColor(countdownText, 150);
    TextDrawFont(countdownText, 1);
    TextDrawSetProportional(countdownText, 1);

    countdownText2 = TextDrawCreate(287.000, 16.000, "50 SECONDS");
    TextDrawLetterSize(countdownText2, 0.300, 1.299);
    TextDrawAlignment(countdownText2, 1);
    TextDrawColor(countdownText2, -1);
    TextDrawSetShadow(countdownText2, 1);
    TextDrawSetOutline(countdownText2, 1);
    TextDrawBackgroundColor(countdownText2, 150);
    TextDrawFont(countdownText2, 1);
    TextDrawSetProportional(countdownText2, 1);

    SendClientMessageEx(playerid, COLOR_ARWIN, "SERVER: Server Akan Restaring Tolong Himbauan Untuk /saveme");

    // Start the countdown using SetTimerEx to pass the 'playerid' to 'UpdateCountdown'
    SetTimerEx("UpdateCountdown", 1000, false, "i", playerid);
    return 1;
}
