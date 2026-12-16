#include <sourcemod>
#include <dhooks>

#include "cone-of-fire/detour"
#include "cone-of-fire/entity"
#include "cone-of-fire/weapon"

#include "modules/detour.sp"
#include "modules/entity.sp"
#include "modules/variable.sp"
#include "modules/weapon.sp"

public Plugin myinfo = {
    name = "Cone of fire",
    author = "Dron-elektron",
    description = "Allows you to change the cone of fire",
    version = "0.2.1",
    url = "https://github.com/dronelektron/sm-cone-of-fire"
};

public void OnPluginStart() {
    Detour_Create();
    Variable_Create();
    Weapon_Create();
    AutoExecConfig(_, "cone-of-fire");
}

public void OnEntityCreated(int entity, char[] classname) {
    int index = Weapon_GetIndex(classname);

    if (index == WeaponIndex_INVALID) {
        return;
    }

    Entity_WeaponIndex_Set(entity, index);
    Detour_WeaponAccuracy_Enable(entity);
}

public void OnEntityDestroyed(int entity) {
    Entity_WeaponIndex_Set(entity, WeaponIndex_INVALID);
}
