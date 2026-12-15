# Cone of fire

Allows you to change the cone of fire

### Supported Games

* Day of Defeat: Source

### Requirements

* [SourceMod](https://www.sourcemod.net) 1.12 or later

### Installation

* Download latest [release](https://github.com/dronelektron/sm-cone-of-fire/releases)
* Extract `gamedata` and `plugins` folders to `addons/sourcemod` folder of your server

### Console Variables

* `sm_cof_max_player_speed` - Max player speed [default: "45"]
* `sm_cof_accuracy_global` - Global weapon accuracy [default: "-1"]
* `sm_cof_accuracy_garand` - weapon_garand accuracy [default: "-1"]
* `sm_cof_accuracy_thompson` - weapon_thompson accuracy [default: "-1"]
* `sm_cof_accuracy_bar` - weapon_bar accuracy [default: "-1"]
* `sm_cof_accuracy_spring` - weapon_spring accuracy [default: "-1"]
* `sm_cof_accuracy_30cal` - weapon_30cal accuracy [default: "-1"]
* `sm_cof_accuracy_colt` - weapon_colt accuracy [default: "-1"]
* `sm_cof_accuracy_m1carbine` - weapon_m1carbine accuracy [default: "-1"]
* `sm_cof_accuracy_k98` - weapon_k98 accuracy [default: "-1"]
* `sm_cof_accuracy_mp40` - weapon_mp40 accuracy [default: "-1"]
* `sm_cof_accuracy_mp44` - weapon_mp44 accuracy [default: "-1"]
* `sm_cof_accuracy_k98_scoped` - weapon_k98_scoped accuracy [default: "-1"]
* `sm_cof_accuracy_mg42` - weapon_mg42 accuracy [default: "-1"]
* `sm_cof_accuracy_p38` - weapon_p38 accuracy [default: "-1"]
* `sm_cof_accuracy_c96` - weapon_c96 accuracy [default: "-1"]

### Weapon Accuracy

* `-1` - use global or game value
* ` 0` - min value (best)
* ` 1` - max value (worst)

##### Examples

* `sm_cof_accuracy_global -1` and `sm_cof_accuracy_colt -1` gives `-1`
* `sm_cof_accuracy_global -1` and `sm_cof_accuracy_colt 0.05` gives `0.05`
* `sm_cof_accuracy_global 0.02` and `sm_cof_accuracy_colt -1` gives `0.02`
* `sm_cof_accuracy_global 0.02` and `sm_cof_accuracy_colt 0.05` gives `0.05`

### Weapon List

* `garand`
* `thompson`
* `bar`
* `spring`
* `30cal`
* `colt`
* `m1carbine`
* `k98`
* `mp40`
* `mp44`
* `k98_scoped`
* `mg42`
* `p38`
* `c96`
