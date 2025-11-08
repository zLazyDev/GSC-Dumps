// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

init()
{
    common_scripts\utility::flag_init( "ca_blockout" );
    common_scripts\utility::flag_set( "ca_blockout" );
    setdvar( "bcs_enable", 0 );
    delete_enemy();
    delete_multiple_trigger();
    delete_battlechatter_trigger();
    delete_flood_spawner_trigger();
    delete_camper_spawner_trigger();
    delete_truckjunk();
    delete_color_volumes();
}

delete_enemy()
{
    var_0 = getspawnerteamarray( "axis" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = getaiarray( "axis" );
    var_5 = var_4;

    for ( var_7 = getnextarraykey( var_5 ); isdefined( var_7 ); var_7 = getfirstarraykey( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];
        var_6 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_multiple_trigger()
{
    var_0 = getentarray( "trigger_multiple", "code_classname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( var_0[var_1].classname == "trigger_multiple_visionset" )
            continue;

        if ( isdefined( var_0[var_1].targetname ) && var_0[var_1].targetname == "trigger_fog" )
            continue;

        if ( isdefined( var_0[var_1].script_noteworthy ) && var_0[var_1].script_noteworthy == "skip_blockout_delete" )
            continue;

        var_0[var_1] delete();
    }
}

delete_battlechatter_trigger()
{
    var_0 = [];
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_radius", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_disk", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_multiple", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_lookat", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_once", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_use", "code_classname" ) );
    var_0 = common_scripts\utility::array_combine( var_0, getentarray( "trigger_damage", "code_classname" ) );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( isdefined( var_0[var_1].script_bctrigger ) )
            var_0[var_1] delete();

        if ( isdefined( var_0[var_1].script_hint ) )
            var_0[var_1] delete();
    }
}

delete_flood_spawner_trigger()
{
    var_0 = getentarray( "flood_spawner", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_camper_spawner_trigger()
{
    var_0 = getentarray( "camper_spawner", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_fog_trigger()
{
    var_0 = getentarray( "trigger_fog", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_script_vehicle()
{
    var_0 = getentarray( "script_vehicle", "code_classname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_truckjunk()
{
    var_0 = getentarray( "truckjunk", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_animated_model()
{
    var_0 = getentarray( "animated_model", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_interactive_tv()
{
    var_0 = getentarray( "interactive_tv", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_explodable_barrel()
{
    var_0 = getentarray( "explodable_barrel", "targetname" );
    var_1 = var_0;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 delete();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

delete_color_volumes()
{
    var_0 = getallnodes();
    var_1 = [];
    var_1 = common_scripts\utility::array_combine( var_1, getentarray( "trigger_multiple", "classname" ) );
    var_1 = common_scripts\utility::array_combine( var_1, getentarray( "trigger_radius", "classname" ) );
    var_1 = common_scripts\utility::array_combine( var_1, getentarray( "trigger_once", "classname" ) );
    var_2 = getentarray( "info_volume", "classname" );

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( isdefined( var_0[var_3].script_color_allies ) || isdefined( var_0[var_3].script_color_axis ) )
            var_0[var_3] disconnectnode();
    }

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( isdefined( var_1[var_3].script_color_allies ) || isdefined( var_1[var_3].script_color_axis ) )
            var_1[var_3] delete();
    }

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        if ( isdefined( var_2[var_3].script_color_allies ) || isdefined( var_2[var_3].script_color_axis ) )
            var_2[var_3] delete();
    }
}
