
#define MAX_HISTORY_CALL 15

enum HistoryData
{
    h_ID,                   // ID dari database (opsional)
    h_nomor,   // Nomor hp
    h_Receiver[MAX_PLAYER_NAME], // Nama penerima
    h_CallTime[32]              // Waktu panggilan (format DATETIME)
};

new CallHistory[MAX_PLAYERS][MAX_HISTORY_CALL][HistoryData];

ShowHistoryCall(playerid)
{
    new string[128 * MAX_HISTORY_CALL + 64];
    format(string, sizeof string, "Receiver\tNomor\tDate\n");

    new count = 0;
    for (new i = 0; i < MAX_HISTORY_CALL; i++)
    {
        if (CallHistory[playerid][i][h_ID] == 0) continue;

        format(string, sizeof string, "%s%s\t%d\t%s\n",
            string,
            CallHistory[playerid][i][h_Receiver],
            CallHistory[playerid][i][h_nomor],
            CallHistory[playerid][i][h_CallTime]);
        
        count++;
    }

    if (count == 0)
    {
        ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_MSGBOX, "History Call", "Tidak ada riwayat panggilan ditemukan.", "OK", "");
        return 0;
    }

    ShowPlayerDialog(playerid, DIALOG_UNUSED, DIALOG_STYLE_TABLIST_HEADERS, "History Call", string, "Close", "");
    return 1;
}



forward OnHistoryCallAdded(playerid);
public OnHistoryCallAdded(playerid)
{
    new q[256];
    mysql_format(g_SQL, q, sizeof q,
        "SELECT id, nomorhp, receiver, call_time \
         FROM historycall \
         WHERE nomorhp = %d \
         ORDER BY id DESC \
         LIMIT %d",
         pData[playerid][pPhone],     // INT → %d, tanpa tanda petik
         MAX_HISTORY_CALL);

    mysql_tquery(g_SQL, q, "LoadHistoryData", "d", playerid);
}


function LoadHistoryData(playerid)
{
    new count = cache_num_rows();
    new rname[55], datetime[55];

    if (count)
    {
        for (new i = 0; i < count && i < MAX_HISTORY_CALL; i++)
        {
            cache_get_value_name_int(i, "id", CallHistory[playerid][i][h_ID]);
            cache_get_value_name_int(i, "nomorhp", CallHistory[playerid][i][h_nomor]);

            cache_get_value_name(i, "receiver", rname);
            format(CallHistory[playerid][i][h_Receiver], MAX_PLAYER_NAME, "%s", rname);

            cache_get_value_name(i, "call_time", datetime);
            format(CallHistory[playerid][i][h_CallTime], 32, "%s", datetime);
        }
    }
}
