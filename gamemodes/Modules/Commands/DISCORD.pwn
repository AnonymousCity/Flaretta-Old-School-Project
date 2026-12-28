// Ganti nomor id ini sesuai dengan id didiscord kamu
#define CHANNEL_REGISTER "1585222991472631953"
#define GUILD_ID "1585222989677338746" 
#define ROLE_ID "1585222989836849195"


forward DCC_DM(str[]);
public DCC_DM(str[])
{
    new DCC_Channel:PM;
	PM = DCC_GetCreatedPrivateChannel();
	DCC_SendChannelMessage(PM, str);
	return 1;
}

forward DCC_DM_EMBED(str[], pin, id[]);
public DCC_DM_EMBED(str[], pin, id[])
{
    new DCC_Channel:PM, query[200];
	PM = DCC_GetCreatedPrivateChannel();

	new DCC_Embed:embed = DCC_CreateEmbed(.title="GTA:Flaretta RolePlay", .image_url="https://cdn.discordapp.com/attachments/1585222991472631957/1586043516893798431/file_00000000aa8c9211ba57b6cab922d271.png?ex=6b2fdda1&is=6b2e8c21&hm=37efdb82e15fac80815a5c73fe35a096c25c57c20b97ef0b5e7e5872eeb03daf&");
	new str1[100], str2[100];

	format(str1, sizeof str1, "```\nHalo!\nUCP kamu berhasil terverifikasi,\nGunakan PIN dibawah ini untuk login ke Game```");
	DCC_SetEmbedDescription(embed, str1);
	format(str1, sizeof str1, "UCP");
	format(str2, sizeof str2, "\n```%s```", str);
	DCC_AddEmbedField(embed, str1, str2, bool:1);
	format(str1, sizeof str1, "PIN");
	format(str2, sizeof str2, "\n```%d```", pin);
	DCC_AddEmbedField(embed, str1, str2, bool:1);

	DCC_SendChannelEmbedMessage(PM, embed);

	mysql_format(g_SQL, query, sizeof query, "INSERT INTO `playerucp` (`ucp`, `verifycode`, `DiscordID`) VALUES ('%e', '%d', '%e')", str, pin, id);
	mysql_tquery(g_SQL, query);
	return 1;
}

forward CheckDiscordUCP(DiscordID[], Nama_UCP[]);
public CheckDiscordUCP(DiscordID[], Nama_UCP[])
{
	new rows = cache_num_rows();
	new DCC_Channel:channel_register = DCC_FindChannelById(CHANNEL_REGISTER);
	new DCC_Role: WARGA, DCC_Guild: guild, DCC_User: user, dc[100];
	new verifycode = RandomEx(111111, 988888);
	if(rows > 0)
	{
        return DCC_SendChannelMessage(channel_register, "**[INFO]:** Nama UCP account tersebut sudah terdaftar");
	}
	else 
	{
		guild = DCC_FindGuildById(GUILD_ID); //1585222989677338746
		WARGA = DCC_FindRoleById(ROLE_ID); //1585222989836849195
		user = DCC_FindUserById(DiscordID);
		DCC_SetGuildMemberNickname(guild, user, Nama_UCP);
		DCC_AddGuildMemberRole(guild, user, WARGA);

		format(dc, sizeof(dc),  "**[UCP]:** __%s__ is now Verified .", Nama_UCP);
		DCC_SendChannelMessage(channel_register, dc);
		DCC_CreatePrivateChannel(user, "DCC_DM_EMBED", "sds", Nama_UCP, verifycode, DiscordID);
	}
	return 1;
}

forward CheckDiscordID(DiscordID[], Nama_UCP[]);
public CheckDiscordID(DiscordID[], Nama_UCP[])
{
	new rows = cache_num_rows(), ucp[20], dc[100];
	new DCC_Channel:channel_register = DCC_FindChannelById(CHANNEL_REGISTER);
	if(rows > 0)
	{
		cache_get_value_name(0, "ucp", ucp);

		format(dc, sizeof(dc),  "**[INFO]:** Kamu sudah mendaftar UCP sebelumnya dengan nama **%s**", ucp);
		return DCC_SendChannelMessage(channel_register, dc);
	}
	else 
	{
		new characterQuery[178];
		mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `playerucp` WHERE `ucp` = '%s'", Nama_UCP);
		mysql_tquery(g_SQL, characterQuery, "CheckDiscordUCP", "ss", DiscordID, Nama_UCP);
	}
	return 1;
}

DCMD:register(user, channel, params[])
{
	new id[21];
    if(channel != DCC_FindChannelById(CHANNEL_REGISTER)) //1585222991472631953
		return 1;
    if(isnull(params)) 
		return DCC_SendChannelMessage(channel, "**[USAGE]:** __!register__ [UCP NAME]");
		
		// Jika mau menggunakan ini, silahkan tempel semua IsValidNameUCP file bernama "Sistems_Native.pwn". Taruh paling bawah
		// Jika tidak paham, biarkan saja. Pilihan ada di kamu
	/*if(!IsValidNameUCP(params))
		return DCC_SendChannelMessage(channel, "**Gunakan nama UCP bukan nama IC!**");
IsValidNameUCP(const name[])
{
	new len = strlen(name);

	for(new ch = 0; ch != len; ch++)
	{
		switch(name[ch])
		{
			case 'A' .. 'Z', 'a' .. 'z', '0' .. '9': continue;
			default: return false;
		}
	}
	return true;
}*/
	
	DCC_GetUserId(user, id, sizeof id);

	new characterQuery[178];
	mysql_format(g_SQL, characterQuery, sizeof(characterQuery), "SELECT * FROM `playerucp` WHERE `DiscordID` = '%s'", id);
	mysql_tquery(g_SQL, characterQuery, "CheckDiscordID", "ss", id, params);
	return 1;
}


































/*DCMD:players(user, channel, params[])
{
	foreach(new i : Player)
	{
		new DCC_Embed:embed = DCC_CreateEmbed(.title = "GTA:Flaretta Roleplay");
		new str1[100], str2[100], name[MAX_PLAYER_NAME+1];
		GetPlayerName(i, name, sizeof(name));

		format(str1, sizeof str1, "**🔴 IP Address**");
		format(str2, sizeof str2, "\n103.155.224.173:7709");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**📍 Website**");
		format(str2, sizeof str2, "\nGTA:Flarettarp.dcs");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**👦 Players**");
		format(str2, sizeof str2, "\n%d Online", pemainic);
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "**📁 Gamemode**");
		format(str2, sizeof str2, "\nFRP By Jemmy");
		DCC_AddEmbedField(embed, str1, str2, false);
		format(str1, sizeof str1, "__[ID]\tName\tLevel\tPing__\n");
		format(str2, sizeof str2, "**%i\t%s\t%i\t%i**\n", i, name, GetPlayerScore(i), GetPlayerPing(i));
		DCC_AddEmbedField(embed, str1, str2, false);

		DCC_SendChannelEmbedMessage(channel, embed);
		return 1;
	}
	return 1;
}*/
