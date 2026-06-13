#using scripts\codescripts\struct;

#using scripts\shared\array_shared;
#using scripts\shared\callbacks_shared;
#using scripts\shared\clientfield_shared;
#using scripts\shared\compass;
#using scripts\shared\exploder_shared;
#using scripts\shared\flag_shared;
#using scripts\shared\laststand_shared;
#using scripts\shared\math_shared;
#using scripts\shared\scene_shared;
#using scripts\shared\util_shared;

#insert scripts\shared\shared.gsh;
#insert scripts\shared\version.gsh;

#insert scripts\zm\_zm_utility.gsh;

#using scripts\zm\_load;
#using scripts\zm\_zm;
#using scripts\zm\_zm_audio;
#using scripts\zm\_zm_powerups;
#using scripts\zm\_zm_utility;
#using scripts\zm\_zm_weapons;
#using scripts\zm\_zm_zonemgr;
#using scripts\zm\_zm_perks;

#using scripts\shared\ai\zombie_utility;

//Perks
#using scripts\zm\_zm_pack_a_punch;
#using scripts\zm\_zm_pack_a_punch_util;
#using scripts\zm\_zm_perk_additionalprimaryweapon;
#using scripts\zm\_zm_perk_doubletap2;
#using scripts\zm\_zm_perk_deadshot;
#using scripts\zm\_zm_perk_juggernaut;
#using scripts\zm\_zm_perk_quick_revive;
#using scripts\zm\_zm_perk_sleight_of_hand;
#using scripts\zm\_zm_perk_staminup;

//Powerups
#using scripts\zm\_zm_powerup_double_points;
#using scripts\zm\_zm_powerup_carpenter;
#using scripts\zm\_zm_powerup_fire_sale;
#using scripts\zm\_zm_powerup_free_perk;
#using scripts\zm\_zm_powerup_full_ammo;
#using scripts\zm\_zm_powerup_insta_kill;
#using scripts\zm\_zm_powerup_nuke;
//#using scripts\zm\_zm_powerup_weapon_minigun;

//Traps
#using scripts\zm\_zm_trap_electric;

#using scripts\zm\zm_usermap;

//*****************************************************************************
// MAIN
//*****************************************************************************

function main()
{
	//Prebuild parameters
	level.dog_rounds_allowed = false;
	level.randomize_perk_machine_location = true;

	zm_usermap::main();
	
	level.random_pandora_box_start = true;
	
	//Setup the levels Zombie Zone Volumes
	level.zones = [];
	level.zone_manager_init_func =&usermap_test_zone_init;
	init_zones[0] = "start_zone";
	init_zones[1] = "zone1b";
	init_zones[2] = "zone1c";
	init_zones[3] = "zone1d";

	level thread zm_zonemgr::manage_zones( init_zones );
	
	//Customs
	//level.giveCustomCharacters = &giveCustomCharacters;
	level._zombie_custom_add_weapons =&custom_add_weapons;

	//Fix Voxes
	//level thread add_zm_vox();
	level.pathdist_type = PATHDIST_ORIGINAL;
	
	//Custom spawn weapon
	//level.start_weapon = (getWeapon("pistol_fiveseven"));

	//Spare change under perk machine
	level zm_perks::spare_change();
	
	//Set lightstate to 0 on load
	//level util::set_lighting_state( 0 );
	//thread power_lights();
}

function usermap_test_zone_init()
{
	//Buyable doors & zone relation
	zm_zonemgr::add_adjacent_zone("start_zone", "zone1b");
	zm_zonemgr::add_adjacent_zone("start_zone", "zone1c");
	zm_zonemgr::add_adjacent_zone("start_zone", "zone1d");
	zm_zonemgr::add_adjacent_zone("zone1b", "zone2", "d1b2");
	zm_zonemgr::add_adjacent_zone("zone1c", "zone2b", "d1c2b");
	zm_zonemgr::add_adjacent_zone("zone2b", "zone2c");
	zm_zonemgr::add_adjacent_zone("zone2", "zone2d");
	zm_zonemgr::add_adjacent_zone("zone2", "zone3", "d23");
	zm_zonemgr::add_adjacent_zone("zone3", "zone3b");
	zm_zonemgr::add_adjacent_zone("zone3", "zone3c");
	zm_zonemgr::add_adjacent_zone("zone2c", "zone3d", "d2c3d");
	zm_zonemgr::add_adjacent_zone("zone3d", "zone3e");
	zm_zonemgr::add_adjacent_zone("zone3b", "zone4", "d3b4");
	zm_zonemgr::add_adjacent_zone("zone4", "zone4b");
	zm_zonemgr::add_adjacent_zone("zone4", "zone5");
	zm_zonemgr::add_adjacent_zone("zone1c", "zone5", "d1c5");
	zm_zonemgr::add_adjacent_zone("zone3c", "zone6", "d3c6");
	zm_zonemgr::add_adjacent_zone("zone6", "zone6b");
	zm_zonemgr::add_adjacent_zone("zone6", "zone6c");
	zm_zonemgr::add_adjacent_zone("zone3e", "zone6", "d3e6");
	
	//Power doors
	zm_zonemgr::add_adjacent_zone("start_zone", "zone4", "d14");
	zm_zonemgr::add_adjacent_zone("zone1d", "zone4b", "d1d4b");
	zm_zonemgr::add_adjacent_zone("zone2c", "zone6", "d2c6");
	zm_zonemgr::add_adjacent_zone("zone2", "zone2b", "d22b");
	
	//other
	level flag::init( "always_on" );
	level flag::set( "always_on" );
}	

function custom_add_weapons()
{
	zm_weapons::load_weapon_spec_from_table("gamedata/weapons/zm/zm_levelcommon_weapons.csv", 1);
}

