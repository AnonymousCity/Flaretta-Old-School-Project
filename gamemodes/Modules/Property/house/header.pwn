enum houseinfo
{
	hOwner[MAX_PLAYER_NAME],
	hOwnerID,
	hOwnerID2,
	hAddress[128],
	hPrice,
	hType,
	hLocked,
	hMoney,
	hWeapon[10],
	hAmmo[10],
	hRedMoney,//---
	hSnack,
	hSprunk,
	hMedicine,
	hMedkit,
	hBandage,
	hSeed,
	hMaterial,
	hMarijuana,
	hComponent, //---
	hInt,
	Float:hExtposX,
	Float:hExtposY,
	Float:hExtposZ,
	Float:hExtposA,
	Float:hIntposX,
	Float:hIntposY,
	Float:hIntposZ,
	Float:hIntposA,
	hVisit,
	//Not Saved
	hPickup,
	hPickup2,
	hCP,
	Text3D:hLabel,
	housePacket
};

new hData[MAX_HOUSES][houseinfo],
	Iterator: Houses<MAX_HOUSES>;
	