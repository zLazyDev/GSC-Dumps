
cargo_truck_susp_init()
{
    var_0 = _id_09DD::_id_100C1( "cargo_truck_susp", 1 );
    var_0._id_4841 = ::cargo_truck_susp_explode;
    cargo_truck_susp_initoccupancy();
    cargo_truck_susp_initinteract();
    cargo_truck_susp_initomnvars();
    cargo_truck_susp_initdamage();
    cargo_truck_susp_initcollision();
    cargo_truck_susp_initfx();

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck_susp", "init" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck_susp", "init" ) ]]();

    cargo_truck_susp_initspawning();
    cargo_truck_susp_initlate();
}

cargo_truck_susp_initlate()
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck_susp", "initLate" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck_susp", "initLate" ) ]]();
}

cargo_truck_susp_initoccupancy()
{
    var_0 = _id_09E3::_id_101A3( "cargo_truck_susp", 1 );
    var_0._id_54D6 = ::cargo_truck_susp_enterend;
    var_0._id_5790 = _id_09E3::_id_10185;
    var_0._id_577B = ::cargo_truck_susp_exitend;
    var_0._id_C725 = _id_09E3::_id_10194();
    var_0._id_577C["front"] = 110;
    var_0._id_577C["back"] = 135;
    var_0._id_577C["left"] = 48;
    var_0._id_577C["right"] = 48;
    var_0._id_577C["top"] = 100;
    var_0._id_577C["bottom"] = 0;
    var_1 = "front";
    var_0._id_5788[var_1] = ( 140, 0, 115 );
    var_0._id_5778[var_1] = "front";
    var_1 = "front_right";
    var_0._id_5788[var_1] = ( 65, 23, 115 );
    var_0._id_5778[var_1] = "right";
    var_1 = "front_left";
    var_0._id_5788[var_1] = ( 65, 23, 115 );
    var_0._id_5778[var_1] = "left";
    var_1 = "back_left";
    var_0._id_5788[var_1] = ( -152, 36, 115 );
    var_0._id_5778[var_1] = "back";
    var_1 = "side_left";
    var_0._id_5788[var_1] = ( -109, 36, 115 );
    var_0._id_5778[var_1] = "left";
    var_2 = [ "driver", "passenger" ];
    var_3 = "driver";
    var_4 = _id_09E3::_id_101A2( "cargo_truck_susp", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ "front_left", "side_left", "back_left", "front_right", "front" ];
    var_4._id_C725 = _id_09E3::_id_10194();
    var_4._id_18F2 = "tag_seat_0";
    var_4._id_AAC6 = "ping_vehicle_driver";
    var_3 = "passenger";
    var_4 = _id_09E3::_id_101A2( "cargo_truck_susp", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ "front_right", "front", "front_left", "side_left", "back_left" ];
    var_4._id_C725 = _id_09E3::_id_10191();
    var_4._id_18F2 = "tag_seat_1";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_AAC6 = "ping_vehicle_rider";
}

cargo_truck_susp_initinteract()
{
    var_0 = _id_09E1::_id_100EF( "cargo_truck_susp", 1 );
    var_0._id_CFC0["single"] = [ "driver", "passenger" ];
}

cargo_truck_susp_initomnvars()
{
    var_0 = _id_09CA::_id_10373( "cargo_truck_susp", 1 );
    var_0._id_7C8C = 4;
    var_0._id_CFC3["driver"] = 0;
    var_0._id_CFC3["passenger"] = 1;
}

cargo_truck_susp_initdamage()
{
    _id_09DF::_id_10069( "cargo_truck_susp", 2300 );
    var_0 = _id_09DF::_id_10041( "cargo_truck_susp" );
    var_0.class = "heavy";
    _id_09DF::_id_1002C( "cargo_truck_susp" );
    _id_09DF::_id_10073( "cargo_truck_susp", 12 );
    _id_09DF::_id_1006E( "cargo_truck_susp", ::cargo_truck_susp_deathcallback );
    _id_09DF::_id_10076( "cargo_truck_mp", 5 );
}

cargo_truck_susp_initcollision()
{

}

cargo_truck_susp_initfx()
{
    level._id_0BCC["cargo_truck_susp_explode"] = _func_013A( "vfx/iw8_br/island/veh/vfx_br3_ct_death_exp.vfx" );
}

cargo_truck_susp_create( var_0, var_1 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_0._id_02CF = "veh_s4_mil_lnd_truck_opapa40_wz";
    var_0._id_0481 = "cargo_truck_susp";
    var_0._id_04DE = "cargo_truck_susp";
    var_2 = _id_09E5::_id_0D81( var_0, var_1 );

    if ( !isdefined( var_2 ) )
        return undefined;

    _id_09DD::_id_10026( var_2, "cargo_truck_susp", var_0 );
    var_2._id_A91E = makeweapon( "cargo_truck_mp" );
    _id_09DE::_id_10018( var_2 );
    _id_09DD::_id_10028( var_2, var_0 );
    thread _id_09DD::_id_102E2( var_2, undefined, _id_09DD::_id_100AA );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck_susp", "create" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck_susp", "create" ) ]]( var_2 );

    return var_2;
}

cargo_truck_susp_explode( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        var_0 = spawnstruct();
        var_0._id_7E93 = self;
        var_0._id_A91E = "cargo_truck_mp";
        var_0._id_9CD6 = "MOD_EXPLOSIVE";
    }

    _id_09DF::_id_10060( var_0 );
    _id_09E3::_id_101C5( self, var_0 );
    _id_09DF::_id_10030( undefined, undefined, 1 );
    thread cargo_truck_susp_deletenextframe();

    if ( !istrue( level._id_EBC3 ) )
    {
        var_2 = self _meth_817B( "tag_origin" );
        var_3 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_0073 ), var_0._id_0073, self );
        self _meth_8287( var_2, 256, 140, 70, var_3, "MOD_EXPLOSIVE", "cargo_truck_mp" );
        _func_019A( scripts\engine\_utility::_id_6A5F( "cargo_truck_susp_explode" ), var_2, anglestoforward( self.angles ), _func_0010( self.angles ) );
        playsoundatpos( var_2, "car_explode" );
        earthquake( 0.4, 800, var_2, 0.7 );
        _func_01A0( "grenade_rumble", var_2 );
        _func_0194( var_2, 500, 200, 1 );
    }
}

cargo_truck_susp_deletenextframe()
{
    _id_09DD::_id_1008F( self );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck_susp", "delete" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck_susp", "delete" ) ]]( self );

    waitframe;
    _id_09DD::_id_10090( self );
}

cargo_truck_susp_deathcallback( var_0 )
{
    thread cargo_truck_susp_explode( var_0 );
    return 1;
}

cargo_truck_susp_enterend( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        cargo_truck_susp_enterendinternal( var_0, var_1, var_2, var_3, var_4 );
}

cargo_truck_susp_enterendinternal( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_1 == "driver" )
    {
        var_0 _meth_835F( var_3 );
        var_0 _meth_8312( var_3 );
        var_3 _meth_8094( var_0 );
    }

    var_3 thread _id_09E3::_id_1015E( var_0, var_1, var_2 );
    _id_09CA::_id_10393( var_0, var_2, var_1, var_3 );
}

cargo_truck_susp_exitend( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        cargo_truck_susp_exitendinternal( var_0, var_1, var_2, var_3, var_4 );
}

cargo_truck_susp_exitendinternal( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_1 == "driver" )
    {
        var_0 _meth_835F( undefined );
        var_0 _meth_8312( undefined );

        if ( !istrue( var_4._id_B695 ) )
            var_3 _meth_8095();
    }

    if ( !istrue( var_4._id_B695 ) )
    {
        var_3 _id_09E3::_id_10202();
        var_5 = _id_09E3::_id_101D2( var_3, var_2, var_4 );

        if ( !var_5 )
        {
            if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "vehicle_occupancy", "handleSuicideFromVehicles" ) )
                [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "vehicle_occupancy", "handleSuicideFromVehicles" ) ]]( var_3 );
            else
                var_3 _meth_83FD();
        }
    }

    _id_09CA::_id_10394( var_0, var_1, var_2, var_3 );
}

cargo_truck_susp_initspawning()
{
    var_0 = _id_09E4::_id_10276( "cargo_truck_susp", 1 );
    var_0._id_9C7B = 2;
    var_0._id_BD27 = 75;
    var_0._id_6D5D = ::cargo_truck_susp_getspawnstructscallback;
    var_0._id_E274 = scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck_susp", "spawnCallback" );
    var_0._id_3923 = 185;
    var_0._id_391F = 138;
    var_0._id_3921 = 185;
}

cargo_truck_susp_getspawnstructscallback()
{
    var_0 = scripts\engine\_utility::_id_6D9A( "cargotrucksusp_spawn", "targetname" );

    if ( var_0.size > 0 )
    {
        var_0 = _id_09E4::_id_1028A( var_0, 1 );

        if ( var_0.size > 1 )
            var_0 = scripts\engine\_utility::_id_1BBC( var_0 );
    }

    return var_0;
}
