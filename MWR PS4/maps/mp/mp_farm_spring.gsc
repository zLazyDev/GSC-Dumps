// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

main()
{
    maps\mp\mp_farm_spring_precache::main();
    maps\mp\mp_farm_spring_fx::main();
    maps\createart\mp_farm_spring_art::main();
    maps\mp\_load::main();
    maps\mp\_water::init();
    maps\mp\_compass::setupminimap( "compass_map_mp_farm_spring" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    game["allies_soldiertype"] = "woodland";
    game["axis_soldiertype"] = "woodland";
    setdvar( "compassmaxrange", "2000" );
    maps\mp\_fx_trigger::main();
    level replace_turrets();
    level.dd_flip_respawns = 1;
}

replace_turrets()
{
    var_0 = getentarray( "misc_turret", "classname" );
    var_1 = var_0;

    for ( var_6 = getnextarraykey( var_1 ); isdefined( var_6 ); var_6 = getfirstarraykey( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];
        var_3 = var_2.origin;
        var_4 = var_2.angles;
        var_2 delete();
        var_5 = spawnturret( "misc_turret", var_3, "saw_bipod_stand_mp", 0 );
        var_5 setmodel( "weapon_saw_MG_setup" );
        var_5.angles = var_4;
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}
