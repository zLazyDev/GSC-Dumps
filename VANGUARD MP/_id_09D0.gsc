
_id_3283()
{
    var_0 = _id_09DD::_id_100C1( "cargo_truck", 1 );
    var_0._id_4841 = ::_id_3281;
    _id_3288();
    _id_3286();
    _id_3289();
    _id_3284();
    _id_3285();

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck", "init" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck", "init" ) ]]();

    _id_328A();
    _id_3287();
}

_id_3287()
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck", "initLate" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck", "initLate" ) ]]();
}

_id_3288()
{
    var_0 = _id_09E3::_id_101A3( "cargo_truck", 1 );
    var_0._id_54D6 = ::_id_327D;
    var_0._id_5790 = _id_09E3::_id_10185;
    var_0._id_577B = ::_id_327F;
    var_0._id_C725 = _id_09E3::_id_10194();
    var_0._id_577C["front"] = 175;
    var_0._id_577C["back"] = 180;
    var_0._id_577C["left"] = 68;
    var_0._id_577C["right"] = 68;
    var_0._id_577C["top"] = 138;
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
    var_2 = "driver";
    var_3 = _id_09E3::_id_101A2( "cargo_truck", var_2, 1 );
    var_3._id_5780 = [ "front_left", "side_left", "back_left", "front_right", "front" ];
    var_3._id_18F2 = "tag_seat_0";
    var_3._id_AAC6 = "ping_vehicle_driver";
}

_id_3286()
{
    var_0 = _id_09E1::_id_100EF( "cargo_truck", 1 );
    var_0._id_CFC0["single"] = [ "driver" ];
}

_id_3289()
{
    var_0 = _id_09CA::_id_10373( "cargo_truck", 1 );
    var_0._id_7C8C = 8;
    var_0._id_CFC3["driver"] = 0;
}

_id_3284()
{
    _id_09DF::_id_10069( "cargo_truck", 1800 );
    var_0 = _id_09DF::_id_10041( "cargo_truck" );
    var_0.class = "heavy";
    _id_09DF::_id_1002C( "cargo_truck" );
    _id_09DF::_id_10073( "cargo_truck", 20 );
    _id_09DF::_id_1006E( "cargo_truck", ::_id_327B );
    _id_09DF::_id_10076( "cargo_truck_mp", 5 );
}

_id_3285()
{
    level._id_0BCC["cargo_truck_explode"] = _func_013A( "vfx/iw8_mp/vehicle/vfx_cargotr_mp_death_exp.vfx" );
}

_id_327A( var_0, var_1 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_0._id_02CF = "veh8_mil_lnd_mkilo23_physics_mp";
    var_0._id_0481 = "cargo_truck";
    var_0._id_04DE = "mkilo_physics_mp";
    var_2 = _id_09E5::_id_0D81( var_0, var_1 );

    if ( !isdefined( var_2 ) )
        return undefined;

    _id_09DD::_id_10026( var_2, "cargo_truck", var_0 );
    var_2._id_A91E = makeweapon( "cargo_truck_mp" );
    _id_09DE::_id_10018( var_2 );
    _id_09DD::_id_10028( var_2, var_0 );
    thread _id_09DD::_id_102E2( var_2, undefined, _id_09DD::_id_100AA );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck", "create" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck", "create" ) ]]( var_2 );

    return var_2;
}

_id_3281( var_0, var_1 )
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
    thread _id_327C();

    if ( !istrue( level._id_EBC3 ) )
    {
        var_2 = self _meth_817B( "tag_origin" );
        var_3 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_0073 ), var_0._id_0073, self );
        self _meth_8287( var_2, 256, 140, 70, var_3, "MOD_EXPLOSIVE", "cargo_truck_mp" );
        _func_019A( scripts\engine\_utility::_id_6A5F( "cargo_truck_explode" ), var_2, anglestoforward( self.angles ), _func_0010( self.angles ) );
        playsoundatpos( var_2, "car_explode" );
        earthquake( 0.4, 800, var_2, 0.7 );
        _func_01A0( "grenade_rumble", var_2 );
        _func_0194( var_2, 500, 200, 1 );
    }
}

_id_327C()
{
    _id_09DD::_id_1008F( self );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "cargo_truck", "delete" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck", "delete" ) ]]( self );

    waitframe;
    _id_09DD::_id_10090( self );
}

_id_327B( var_0 )
{
    thread _id_3281( var_0 );
    return 1;
}

_id_327D( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_327E( var_0, var_1, var_2, var_3, var_4 );
}

_id_327E( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 _meth_835F( var_3 );
    var_0 _meth_8312( var_3 );
    var_3 _meth_8094( var_0 );
    var_3 thread _id_09E3::_id_1015E( var_0, var_1, var_2 );
    _id_09CA::_id_10393( var_0, var_2, var_1, var_3 );
}

_id_327F( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_3280( var_0, var_1, var_2, var_3, var_4 );
}

_id_3280( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 _meth_835F( undefined );
    var_0 _meth_8312( undefined );

    if ( !istrue( var_4._id_B695 ) )
    {
        var_3 _meth_8095();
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

_id_328A()
{
    var_0 = _id_09E4::_id_10276( "cargo_truck", 1 );
    var_0._id_9C7B = 2;
    var_0._id_BD27 = 75;
    var_0._id_6D5D = ::_id_3282;
    var_0._id_E274 = scripts\cp_mp\utility\script_utility::getsharedfunc( "cargo_truck", "spawnCallback" );
    var_0._id_3923 = 185;
    var_0._id_391F = 138;
    var_0._id_3921 = 185;
}

_id_3282()
{
    var_0 = scripts\engine\_utility::_id_6D9A( "cargotruck_spawn", "targetname" );

    if ( var_0.size > 0 )
    {
        var_0 = _id_09E4::_id_1028A( var_0, 1 );

        if ( var_0.size > 1 )
            var_0 = scripts\engine\_utility::_id_1BBC( var_0 );
    }

    return var_0;
}
