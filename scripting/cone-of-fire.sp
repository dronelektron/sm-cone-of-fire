#include <sourcemod>

#include "modules/weapon.sp"

public Plugin myinfo = {
    name = "Cone of fire",
    author = "Dron-elektron",
    description = "Allows you to change the cone of fire",
    version = "0.1.0",
    url = "https://github.com/dronelektron/sm-cone-of-fire"
};

public void OnPluginStart() {
    Weapon_Create();
}
