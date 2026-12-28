
public OnCustomSelectionResponse(playerid, extraid, modelid, response)
{
    if(response)
    {
        switch(extraid)
        {
            case MODEL_SELECTION_FURNITURE:
            {
                new id = FurnObject_Add(playerid, modelid, ManageFurnStore[playerid]);

                if(id == cellmin)
                    return Error(playerid, "Furniture object untuk furniture store ini sudah mencapai batas maksimal.");

                ManageFurnObject[playerid] = id;
                Dialog_Show(playerid, ManageFurnObject, DIALOG_STYLE_LIST, "Manage Object", "Produce\nMove\nSet Name\nSet Price\nTexture\nDelete", "Select", "Close");

                Servers(playerid, "Object baru telah di buat, silahkan untuk memposisikan object dengan benar Menyalah gunakan akan mendapat sanksi berupa BANNED 3 hari.", 5000);
            }
        }
    }
    return 1;
}
