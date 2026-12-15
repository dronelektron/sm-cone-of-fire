static DynamicHook g_weaponAccuracy;

void Detour_Create() {
    GameData gameData = new GameData(GAME_DATA);

    if (gameData == null) {
        SetFailState("Failed to load '%s' game data", GAME_DATA);
    }

    WeaponAccuracy_Create(gameData);

    delete gameData;
}

static void WeaponAccuracy_Create(GameData gameData) {
    int offset = gameData.GetOffset(OFFSET_WEAPON_ACCURACY);

    if (offset == INVALID_OFFSET) {
        SetFailState("Failed to get '%s' offset", OFFSET_WEAPON_ACCURACY);
    }

    g_weaponAccuracy = new DynamicHook(offset, HookType_Entity, ReturnType_Float, ThisPointer_CBaseEntity);
    g_weaponAccuracy.AddParam(HookParamType_Float); // player speed
}

void Detour_WeaponAccuracy_Enable(int entity) {
    g_weaponAccuracy.HookEntity(Hook_Post, entity, OnWeaponAccuracy);
}

static MRESReturn OnWeaponAccuracy(int entity, DHookReturn result, DHookParam params) {
    float playerSpeed = params.Get(1);

    if (playerSpeed > Variable_MaxPlayerSpeed()) {
        return MRES_Ignored;
    }

    float accuracy = GetCustomAccuracy(entity);

    if (FloatCompare(accuracy, ACCURACY_DEFAULT) == 0) {
        accuracy = Variable_GlobalAccuracy();
    }

    if (FloatCompare(accuracy, ACCURACY_DEFAULT) == 0) {
        return MRES_Ignored;
    }

    result.Value = accuracy;

    return MRES_Supercede;
}

static float GetCustomAccuracy(int entity) {
    char classname[PLATFORM_MAX_PATH];

    GetEntityClassname(entity, classname, sizeof(classname));

    int index = Weapon_GetIndex(classname);

    return Variable_CustomAccuracy(index);
}
