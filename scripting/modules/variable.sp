static ConVar g_maxPlayerSpeed;
static ConVar g_globalAccuracy;

void Variable_Create() {
    g_maxPlayerSpeed = CreateConVar("sm_cof_max_player_speed", "45", "Max player speed");
    g_globalAccuracy = CreateConVar("sm_cof_accuracy_global", "-1", "Global weapon accuracy");
    g_globalAccuracy.AddChangeHook(OnAccuracy);
}

float Variable_MaxPlayerSpeed() {
    return g_maxPlayerSpeed.FloatValue;
}

float Variable_GlobalAccuracy() {
    return g_globalAccuracy.FloatValue;
}

static void OnAccuracy(ConVar variable, const char[] oldValue, const char[] newValue) {
    float accuracy = StringToFloat(newValue);

    if (FloatCompare(accuracy, ACCURACY_DEFAULT) == 0) {
        return;
    }

    if (accuracy < ACCURACY_MIN || accuracy > ACCURACY_MAX) {
        variable.FloatValue = ACCURACY_DEFAULT;
    }
}
