static ConVar g_accuracy;
static ConVar g_maxPlayerSpeed;

void Variable_Create() {
    g_accuracy = CreateConVar("sm_cof_accuracy", "-1", "Weapon accuracy");
    g_accuracy.AddChangeHook(OnAccuracy);
    g_maxPlayerSpeed = CreateConVar("sm_cof_max_player_speed", "45", "Max player speed");
}

float Variable_Accuracy() {
    return g_accuracy.FloatValue;
}

float Variable_MaxPlayerSpeed() {
    return g_maxPlayerSpeed.FloatValue;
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
