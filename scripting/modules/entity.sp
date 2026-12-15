static int g_weaponIndex[MAX_ENTITIES] = {WeaponIndex_INVALID, ...};

void Entity_ResetWeaponIndex(int entity) {
    g_weaponIndex[entity] = WeaponIndex_INVALID;
}

int Entity_GetWeaponIndex(int entity) {
    if (g_weaponIndex[entity] == WeaponIndex_INVALID) {
        char classname[PLATFORM_MAX_PATH];

        GetEntityClassname(entity, classname, sizeof(classname));

        g_weaponIndex[entity] = Weapon_GetIndex(classname);
    }

    return g_weaponIndex[entity];
}
