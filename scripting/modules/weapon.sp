static StringMap g_weapons;

void Weapon_Create() {
    g_weapons = new StringMap();
    g_weapons.SetValue("weapon_garand", 0);
    g_weapons.SetValue("weapon_thompson", 0);
    g_weapons.SetValue("weapon_bar", 0);
    g_weapons.SetValue("weapon_spring", 0);
    g_weapons.SetValue("weapon_30cal", 0);
    g_weapons.SetValue("weapon_colt", 0);
    g_weapons.SetValue("weapon_m1carbine", 0);
    g_weapons.SetValue("weapon_k98", 0);
    g_weapons.SetValue("weapon_mp40", 0);
    g_weapons.SetValue("weapon_mp44", 0);
    g_weapons.SetValue("weapon_k98_scoped", 0);
    g_weapons.SetValue("weapon_mg42", 0);
    g_weapons.SetValue("weapon_p38", 0);
    g_weapons.SetValue("weapon_c96", 0);
}

bool Weapon_IsGun(const char[] classname) {
    return g_weapons.ContainsKey(classname);
}
