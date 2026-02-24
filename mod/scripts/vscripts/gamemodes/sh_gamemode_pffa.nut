global function pffa_init // Matches your mod.json callback

global const string GAMEMODE_PFFA = "pffa"

void function pffa_init()
{
    AddCallback_OnCustomGamemodesInit( CreateGamemodePFFA )
}

void function CreateGamemodePFFA()
{
    GameMode_Create( GAMEMODE_PFFA )
    GameMode_SetName( GAMEMODE_PFFA, "#GAMEMODE_PFFA" )
    GameMode_SetDesc( GAMEMODE_PFFA, "#PL_pffa_desc" )
    GameMode_SetGameModeAnnouncement( GAMEMODE_PFFA, "FreeForAllAnnouncement" ) // Standard FFA intro
    GameMode_SetDefaultTimeLimits( GAMEMODE_PFFA, 10, 0.0 )

    // FFA Scoreboard Setup (Individual scores, not teams)
    GameMode_AddScoreboardColumnData( GAMEMODE_PFFA, "#SCOREBOARD_SCORE", PGS_ASSAULT_SCORE, 2 )
    GameMode_AddScoreboardColumnData( GAMEMODE_PFFA, "#SCOREBOARD_PILOT_KILLS", PGS_PILOT_KILLS, 2 )

    AddPrivateMatchMode( GAMEMODE_PFFA )

    // --- THE "PILOT ONLY" ENGINE SETTINGS ---
    GameMode_SetDefaultScoreLimits( GAMEMODE_PFFA, 25, 0 )

    // This tells the engine to disable the Titan Meter
    GameMode_AddCustomPilotNumberSetting( GAMEMODE_PFFA, "titan_availability", 0 )

#if SERVER
    // Points to the init function in your _gamemode_pffa.nut
    GameMode_AddServerInit( GAMEMODE_PFFA, PilotFFA_ServerInit )
    GameMode_SetPilotSpawnpointsRatingFunc( GAMEMODE_PFFA, RateSpawnpoints_Generic )
    // We don't technically need Titan spawns, but keeping it prevents errors
    GameMode_SetTitanSpawnpointsRatingFunc( GAMEMODE_PFFA, RateSpawnpoints_Generic )
#elseif CLIENT
    // Points to the init function in your cl_gamemode_pffa.nut
    GameMode_AddClientInit( GAMEMODE_PFFA, PilotFFA_ClientInit )
#endif

#if !UI
    // In FFA, we compare individual player scores
    GameMode_SetScoreCompareFunc( GAMEMODE_PFFA, CompareAssaultScore )
#endif
}