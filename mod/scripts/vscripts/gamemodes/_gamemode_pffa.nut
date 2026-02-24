global function PilotFFA_ServerInit // Changed name to match our pffa theme

void function PilotFFA_ServerInit()
{
    // 1. Disable Titans
    // This is the most important line for a Pilot-only mode
    Riff_ForceSetTitanAvailability( eTitanAvailability.Never )

    // 2. Disable Titan Earn Meter UI
    // This helps hide the Titan meter on the player's HUD
    SetServerVar( "isTitanUsageScoreOnly", 1 )

    // 3. Optional: Add a callback if you want to do something when players spawn
    // For a standard FFA, you might not even need a Spawn callback!
    // AddCallback_OnPlayerRespawned( OnPlayerRespawned )
}

// If you want to keep the "No ground pickups" from the wiki template:
/*
void function OnPlayerRespawned( entity player )
{
    SetWeaponDropsEnabled( false )
}
*/