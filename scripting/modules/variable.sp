static ConVar g_maxPlayerSpeed;
static ConVar g_globalAccuracy;
static ConVar g_customAccuracy[WeaponIndex];

void Variable_Create() {
    g_maxPlayerSpeed = CreateConVar("sm_cof_max_player_speed", "45", "Max player speed");
    g_globalAccuracy = CreateConVar("sm_cof_accuracy_global", "-1", "Global weapon accuracy");
    g_globalAccuracy.AddChangeHook(OnAccuracy);

    CreateWeaponConVar(WeaponIndex_garand, "sm_cof_accuracy_garand", "weapon_garand accuracy");
    CreateWeaponConVar(WeaponIndex_thompson, "sm_cof_accuracy_thompson", "weapon_thompson accuracy");
    CreateWeaponConVar(WeaponIndex_bar, "sm_cof_accuracy_bar", "weapon_bar accuracy");
    CreateWeaponConVar(WeaponIndex_spring, "sm_cof_accuracy_spring", "weapon_spring accuracy");
    CreateWeaponConVar(WeaponIndex_30cal, "sm_cof_accuracy_30cal", "weapon_30cal accuracy");
    CreateWeaponConVar(WeaponIndex_colt, "sm_cof_accuracy_colt", "weapon_colt accuracy");
    CreateWeaponConVar(WeaponIndex_m1carbine, "sm_cof_accuracy_m1carbine", "weapon_m1carbine accuracy");
    CreateWeaponConVar(WeaponIndex_k98, "sm_cof_accuracy_k98", "weapon_k98 accuracy");
    CreateWeaponConVar(WeaponIndex_mp40, "sm_cof_accuracy_mp40", "weapon_mp40 accuracy");
    CreateWeaponConVar(WeaponIndex_mp44, "sm_cof_accuracy_mp44", "weapon_mp44 accuracy");
    CreateWeaponConVar(WeaponIndex_k98_scoped, "sm_cof_accuracy_k98_scoped", "weapon_k98_scoped accuracy");
    CreateWeaponConVar(WeaponIndex_mg42, "sm_cof_accuracy_mg42", "weapon_mg42 accuracy");
    CreateWeaponConVar(WeaponIndex_p38, "sm_cof_accuracy_p38", "weapon_p38 accuracy");
    CreateWeaponConVar(WeaponIndex_c96, "sm_cof_accuracy_c96", "weapon_c96 accuracy");
}

static void CreateWeaponConVar(int index, const char[] name, const char[] description) {
    g_customAccuracy[index] = CreateConVar(name, "-1", description);
    g_customAccuracy[index].AddChangeHook(OnAccuracy);
}

float Variable_MaxPlayerSpeed() {
    return g_maxPlayerSpeed.FloatValue;
}

float Variable_GlobalAccuracy() {
    return g_globalAccuracy.FloatValue;
}

float Variable_CustomAccuracy(int index) {
    return g_customAccuracy[index].FloatValue;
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
