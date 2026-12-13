static ConVar g_accuracy;
static ConVar g_maxPlayerSpeed;

void Variable_Create() {
    g_accuracy = CreateConVar("sm_cof_accuracy", "-1", "Weapon accuracy");
    g_maxPlayerSpeed = CreateConVar("sm_cof_max_player_speed", "45", "Max player speed");
}

float Variable_Accuracy() {
    return g_accuracy.FloatValue;
}

float Variable_MaxPlayerSpeed() {
    return g_maxPlayerSpeed.FloatValue;
}
