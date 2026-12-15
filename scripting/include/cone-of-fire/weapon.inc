#if defined _cone_of_fire_weapon_included
 #endinput
#endif
#define _cone_of_fire_weapon_included

#define ACCURACY_MIN 0.0
#define ACCURACY_MAX 1.0
#define ACCURACY_DEFAULT -1.0

enum WeaponIndex {
    WeaponIndex_garand,
    WeaponIndex_thompson,
    WeaponIndex_bar,
    WeaponIndex_spring,
    WeaponIndex_30cal,
    WeaponIndex_colt,
    WeaponIndex_m1carbine,
    WeaponIndex_k98,
    WeaponIndex_mp40,
    WeaponIndex_mp44,
    WeaponIndex_k98_scoped,
    WeaponIndex_mg42,
    WeaponIndex_p38,
    WeaponIndex_c96
};

#define WeaponIndex_INVALID -1
