
_id_79FD()
{
    var_0 = _id_09DD::_id_100C1( "hoopty", 1 );
    var_0._id_4841 = ::_id_79FB;
    _id_7A02();
    _id_7A00();
    _id_7A03();
    _id_79FE();
    _id_79FF();

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hoopty", "init" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hoopty", "init" ) ]]();

    _id_7A04();
    _id_7A01();
}

_id_7A01()
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hoopty", "initLate" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hoopty", "initLate" ) ]]();
}

_id_7A02()
{
    var_0 = _id_09E3::_id_101A3( "hoopty", 1 );
    var_0._id_54D6 = ::_id_79F7;
    var_0._id_5790 = _id_09E3::_id_10185;
    var_0._id_577B = ::_id_79F9;
    var_0._id_C725 = _id_09E3::_id_10191();
    var_0._id_577C["front"] = 95;
    var_0._id_577C["back"] = 115;
    var_0._id_577C["left"] = 38;
    var_0._id_577C["right"] = 38;
    var_0._id_577C["top"] = 73;
    var_0._id_577C["bottom"] = 0;
    var_1 = "front";
    var_0._id_5788[var_1] = ( 90, 0, 54 );
    var_0._id_5778[var_1] = "front";
    var_1 = "front_right";
    var_0._id_5788[var_1] = ( 17, -19, 54 );
    var_0._id_5778[var_1] = "right";
    var_1 = "back_left";
    var_0._id_5788[var_1] = ( -84, 19, 54 );
    var_0._id_5778[var_1] = "back";
    var_1 = "back_right";
    var_0._id_5788[var_1] = ( -84, -19, 54 );
    var_0._id_5778[var_1] = "back";
    var_2 = [ "driver", "front_right_rear", "back_right_rear", "back_left_rear", "front_left_rear" ];
    var_3 = "driver";
    var_4 = _id_09E3::_id_101A2( "hoopty", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ var_3, "back_left_rear", "back_left", "front_right", "front" ];
    var_0._id_5788[var_3] = ( 17, 19, 54 );
    var_0._id_5778[var_3] = "left";
    var_4._id_C725 = _id_09E3::_id_10194();
    var_4._id_430F = 0.5;
    var_4._id_18F2 = "tag_seat_0";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_E354 = 10;
    var_3 = "front_left_rear";
    var_4 = _id_09E3::_id_101A2( "hoopty", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ var_3, "back_left_rear", "back_left", "front_right_rear", "front" ];
    var_0._id_5788[var_3] = ( -42, 19, 54 );
    var_0._id_5778[var_3] = "left";
    var_4._id_18F2 = "tag_seat_2";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_AAC6 = "ping_vehicle_driver";
    var_3 = "front_right_rear";
    var_4 = _id_09E3::_id_101A2( "hoopty", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ var_3, "back_right_rear", "back_right", "front_left_rear", "front" ];
    var_0._id_5788[var_3] = ( -84, -19, 54 );
    var_0._id_5778[var_3] = "right";
    var_4._id_18F2 = "tag_seat_4";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_AAC6 = "ping_vehicle_rider";
    var_3 = "back_left_rear";
    var_4 = _id_09E3::_id_101A2( "hoopty", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ var_3, "driver", "back_left", "back_right_rear", "front" ];
    var_0._id_5788[var_3] = ( -84, 19, 54 );
    var_0._id_5778[var_3] = "left";
    var_4._id_18F2 = "tag_seat_3";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_AAC6 = "ping_vehicle_rider";
    var_3 = "back_right_rear";
    var_4 = _id_09E3::_id_101A2( "hoopty", var_3, 1 );
    var_4._id_CFC5 = _id_09E3::_id_1018A( var_3, var_2 );
    var_4._id_5780 = [ var_3, "front_right", "back_right", "back_left_rear", "front" ];
    var_0._id_5788[var_3] = ( -84, -19, 54 );
    var_0._id_5778[var_3] = "right";
    var_4._id_18F2 = "tag_seat_5";
    var_4._id_5795 = _id_09E3::_id_1015F( var_4._id_18F2 );
    var_4._id_AAC6 = "ping_vehicle_rider";
}

_id_7A00()
{
    var_0 = _id_09E1::_id_100EF( "hoopty", 1 );
    var_0._id_CFC0["driver"] = [ "driver" ];
    var_0._id_CFC0["front_left_rear"] = [ "front_left_rear" ];
    var_0._id_CFC0["front_right_rear"] = [ "front_right_rear" ];
    var_0._id_CFC0["back_left_rear"] = [ "back_left_rear" ];
    var_0._id_CFC0["back_right_rear"] = [ "back_right_rear" ];
}

_id_7A03()
{
    var_0 = _id_09CA::_id_10373( "hoopty", 1 );
    var_0._id_7C8C = 9;
    var_0._id_CFC3["driver"] = 0;
    var_0._id_CFC3["front_right"] = 1;
    var_0._id_CFC3["front_left_rear"] = 2;
    var_0._id_CFC3["front_right_rear"] = 3;
    var_0._id_CFC3["back_left_rear"] = 4;
    var_0._id_CFC3["back_right_rear"] = 5;
}

_id_79FE()
{
    _id_09DF::_id_10069( "hoopty", 1000 );
    var_0 = _id_09DF::_id_10041( "hoopty" );
    var_0.class = "medium_light";
    _id_09DF::_id_1002C( "hoopty" );
    _id_09DF::_id_10073( "hoopty", 6 );
    _id_09DF::_id_1006E( "hoopty", ::_id_79F5 );
    _id_09DF::_id_10076( "hoopty_mp", 3 );
}

_id_79FF()
{
    level._id_0BCC["hoopty_explode"] = _func_013A( "vfx/iw8/veh/scriptables/vfx_veh_explosion_sedan.vfx" );
}

_id_79F4( var_0, var_1 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_0._id_02CF = "veh8_mil_lnd_pindia_1seat_red_physics_mp";
    var_0._id_0481 = "hoopty";
    var_0._id_04DE = "pindia_physics_mp";
    var_2 = _id_09E5::_id_0D81( var_0, var_1 );

    if ( !isdefined( var_2 ) )
        return undefined;

    _id_09DD::_id_10026( var_2, "hoopty", var_0 );
    var_2._id_A91E = makeweapon( "hoopty_mp" );
    _id_09DE::_id_10018( var_2 );
    _id_09DD::_id_10028( var_2, var_0 );
    thread _id_09DD::_id_102E2( var_2, undefined, _id_09DD::_id_100AA );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hoopty", "create" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hoopty", "create" ) ]]( var_2 );

    return var_2;
}

_id_79FB( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        var_0 = spawnstruct();
        var_0._id_7E93 = self;
        var_0._id_A91E = "hoopty_mp";
        var_0._id_9CD6 = "MOD_EXPLOSIVE";
    }

    _id_09DF::_id_10060( var_0 );
    _id_09E3::_id_101C5( self, var_0 );
    _id_09DF::_id_10030( undefined, undefined, 1 );
    thread _id_79F6();

    if ( !istrue( level._id_EBC3 ) )
    {
        var_2 = self _meth_817B( "tag_origin" );
        var_3 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_0073 ), var_0._id_0073, self );
        self _meth_8287( var_2, 256, 140, 70, var_3, "MOD_EXPLOSIVE", "hoopty_mp" );
        _func_019A( scripts\engine\_utility::_id_6A5F( "hoopty_explode" ), var_2, anglestoforward( self.angles ), _func_0010( self.angles ) );
        playsoundatpos( var_2, "car_explode" );
        earthquake( 0.4, 800, var_2, 0.7 );
        _func_01A0( "grenade_rumble", var_2 );
        _func_0194( var_2, 500, 200, 1 );
    }
}

_id_79F6()
{
    _id_09DD::_id_1008F( self );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hoopty", "delete" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hoopty", "delete" ) ]]( self );

    waitframe;
    _id_09DD::_id_10090( self );
}

_id_79F5( var_0 )
{
    thread _id_79FB( var_0 );
    return 1;
}

_id_79F7( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_79F8( var_0, var_1, var_2, var_3, var_4 );
}

_id_79F8( var_0, var_1, var_2, var_3, var_4 )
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

_id_79F9( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_79FA( var_0, var_1, var_2, var_3, var_4 );
}

_id_79FA( var_0, var_1, var_2, var_3, var_4 )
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

_id_7A04()
{
    var_0 = _id_09E4::_id_10276( "hoopty", 1 );
    var_0._id_9C7B = 30;
    var_0._id_BD27 = 50;
    var_0._id_6D5D = ::_id_79FC;
    var_0._id_E274 = scripts\cp_mp\utility\script_utility::getsharedfunc( "hoopty", "spawnCallback" );
    var_0._id_3923 = 118;
    var_0._id_391F = 70;
    var_0._id_3921 = 118;
}

_id_79FC()
{
    var_0 = scripts\engine\_utility::_id_6D9A( "hoopty_spawn", "targetname" );

    if ( var_0.size > 0 )
    {
        var_0 = _id_09E4::_id_1028A( var_0, 1 );

        if ( var_0.size > 1 )
            var_0 = scripts\engine\_utility::_id_1BBC( var_0 );
    }

    return var_0;
}
