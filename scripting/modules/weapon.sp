static StringMap g_weapons;

void Weapon_Create() {
    g_weapons = new StringMap();
    g_weapons.SetValue("weapon_garand", WeaponIndex_garand);
    g_weapons.SetValue("weapon_thompson", WeaponIndex_thompson);
    g_weapons.SetValue("weapon_bar", WeaponIndex_bar);
    g_weapons.SetValue("weapon_spring", WeaponIndex_spring);
    g_weapons.SetValue("weapon_30cal", WeaponIndex_30cal);
    g_weapons.SetValue("weapon_colt", WeaponIndex_colt);
    g_weapons.SetValue("weapon_m1carbine", WeaponIndex_m1carbine);
    g_weapons.SetValue("weapon_k98", WeaponIndex_k98);
    g_weapons.SetValue("weapon_mp40", WeaponIndex_mp40);
    g_weapons.SetValue("weapon_mp44", WeaponIndex_mp44);
    g_weapons.SetValue("weapon_k98_scoped", WeaponIndex_k98_scoped);
    g_weapons.SetValue("weapon_mg42", WeaponIndex_mg42);
    g_weapons.SetValue("weapon_p38", WeaponIndex_p38);
    g_weapons.SetValue("weapon_c96", WeaponIndex_c96);
}

bool Weapon_IsGun(const char[] classname) {
    return g_weapons.ContainsKey(classname);
}

int Weapon_GetIndex(const char[] classname) {
    int index = WeaponIndex_INVALID;

    g_weapons.GetValue(classname, index);

    return index;
}
