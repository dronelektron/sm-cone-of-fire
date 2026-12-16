static int g_weaponIndex[MAX_ENTITIES] = {WeaponIndex_INVALID, ...};

int Entity_WeaponIndex_Get(int entity) {
    return g_weaponIndex[entity];
}

void Entity_WeaponIndex_Set(int entity, int index) {
    g_weaponIndex[entity] = index;
}
