
_id_ECD2()
{
    var_0 = _id_09DD::_id_100C1( "tac_rover", 1 );
    var_0._id_4841 = ::_id_ECD0;
    _id_ECD7();
    _id_ECD5();
    _id_ECD8();
    _id_ECD3();
    _id_ECD4();

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "tac_rover", "init" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "tac_rover", "init" ) ]]();

    _id_ECD9();
    _id_ECD6();
}

_id_ECD6()
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "tac_rover", "initLate" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "tac_rover", "initLate" ) ]]();
}

_id_ECD7()
{
    var_0 = _id_09E3::_id_101A3( "tac_rover", 1 );
    var_0._id_54D6 = ::_id_ECCC;
    var_0._id_5790 = _id_09E3::_id_10185;
    var_0._id_577B = ::_id_ECCE;
    var_0._id_C725 = _id_09E3::_id_10191();
    var_0._id_577C["front"] = 85;
    var_0._id_577C["back"] = 82;
    var_0._id_577C["left"] = 34;
    var_0._id_577C["right"] = 34;
    var_0._id_577C["top"] = 82;
    var_0._id_577C["bottom"] = 0;
    var_0._id_5788["front"] = ( 58, 0, 55 );
    var_0._id_5778["front"] = "front";
    var_0._id_5788["back"] = ( -65, 0, 65 );
    var_0._id_5778["back"] = "back";
    var_1 = [];
    var_1[var_1.size] = "driver";
    var_1[var_1.size] = "fr_passenger";
    var_1[var_1.size] = "br_passenger";
    var_1[var_1.size] = "bl_passenger";
    var_2 = "driver";
    var_3 = _id_09E3::_id_101A2( "tac_rover", var_2, 1 );
    var_3._id_CFC5 = _id_09E3::_id_1018A( var_2, var_1 );
    var_3._id_C725 = _id_09E3::_id_10194();
    var_3._id_18F2 = "tag_seat_0";
    var_3._id_5795 = _id_09E3::_id_1015F( var_3._id_18F2 );
    var_3._id_5780 = [ var_2, "bl_passenger", "back", "fr_passenger", "front" ];
    var_0._id_5788[var_2] = ( 10, 13, 48 );
    var_0._id_5778[var_2] = "left";
    var_3._id_E354 = 10;
    var_3._id_AAC6 = "ping_vehicle_driver";
    var_2 = "fr_passenger";
    var_3 = _id_09E3::_id_101A2( "tac_rover", var_2, 1 );
    var_3._id_CFC5 = _id_09E3::_id_1018A( var_2, var_1 );
    var_3._id_5780 = [ var_2, "br_passenger", "back", "driver", "front" ];
    var_0._id_5788[var_2] = ( 10, -13, 48 );
    var_0._id_5778[var_2] = "right";
    var_3._id_103D2["top"] = 27;
    var_3._id_103D2["bottom"] = 42;
    var_3._id_103D2["left"] = 105;
    var_3._id_103D2["right"] = 111;
    var_3._id_18F2 = "tag_seat_1";
    var_3._id_5795 = _id_09E3::_id_1015F( var_3._id_18F2 );
    var_3._id_7917 = 1;
    var_3._id_AAC6 = "ping_vehicle_rider";
    var_2 = "bl_passenger";
    var_3 = _id_09E3::_id_101A2( "tac_rover", var_2, 1 );
    var_3._id_CFC5 = _id_09E3::_id_1018A( var_2, var_1 );
    var_3._id_5780 = [ var_2, "driver", "back", "br_passenger", "front" ];
    var_0._id_5788[var_2] = ( -25, 13, 55 );
    var_0._id_5778[var_2] = "left";
    var_3._id_103D2["top"] = 27;
    var_3._id_103D2["bottom"] = 42;
    var_3._id_103D2["left"] = 122;
    var_3._id_103D2["right"] = 101;
    var_3._id_18F2 = "tag_seat_2";
    var_3._id_5795 = _id_09E3::_id_1015F( var_3._id_18F2 );
    var_3._id_7917 = 1;
    var_3._id_AAC6 = "ping_vehicle_rider";
    var_2 = "br_passenger";
    var_3 = _id_09E3::_id_101A2( "tac_rover", var_2, 1 );
    var_3._id_CFC5 = _id_09E3::_id_1018A( var_2, var_1 );
    var_3._id_5780 = [ var_2, "fr_passenger", "back", "bl_passenger", "front" ];
    var_0._id_5788[var_2] = ( -25, -13, 55 );
    var_0._id_5778[var_2] = "right";
    var_3._id_103D2["top"] = 27;
    var_3._id_103D2["bottom"] = 42;
    var_3._id_103D2["left"] = 101;
    var_3._id_103D2["right"] = 122;
    var_3._id_18F2 = "tag_seat_3";
    var_3._id_5795 = _id_09E3::_id_1015F( var_3._id_18F2 );
    var_3._id_7917 = 1;
    var_3._id_AAC6 = "ping_vehicle_rider";
}

_id_ECD5()
{
    var_0 = _id_09E1::_id_100EF( "tac_rover", 1 );
    var_0._id_CFC0["single"] = [ "driver", "fr_passenger", "bl_passenger", "br_passenger" ];
}

_id_ECD8()
{
    var_0 = _id_09CA::_id_10373( "tac_rover", 1 );
    var_0._id_7C8C = 3;
    var_0._id_CFC3["driver"] = 0;
    var_0._id_CFC3["fr_passenger"] = 1;
    var_0._id_CFC3["bl_passenger"] = 2;
    var_0._id_CFC3["br_passenger"] = 3;
}

_id_ECD3()
{
    _id_09DF::_id_10069( "tac_rover", 750 );
    var_0 = _id_09DF::_id_10041( "tac_rover" );
    var_0.class = "light";
    _id_09DF::_id_1002C( "tac_rover" );
    _id_09DF::_id_10073( "tac_rover", 5 );
    _id_09DF::_id_1006E( "tac_rover", ::_id_ECCA );
}

_id_ECD4()
{
    level._id_0BCC["tac_rover_explode"] = _func_013A( "vfx/iw8_mp/vehicle/vfx_tromeo_mp_death_exp.vfx" );
}

_id_ECC9( var_0, var_1 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_0._id_02CF = "veh8_mil_lnd_tromeo_physics_mp";
    var_0._id_0481 = "tac_rover";
    var_0._id_04DE = "tromeo_physics_mp";
    var_2 = _id_09E5::_id_0D81( var_0, var_1 );

    if ( !isdefined( var_2 ) )
        return undefined;

    _id_09DD::_id_10026( var_2, "tac_rover", var_0 );
    var_2._id_A91E = makeweapon( "tac_rover_mp" );
    _id_09DE::_id_10018( var_2 );
    _id_09DD::_id_10028( var_2, var_0 );
    thread _id_09DD::_id_102E2( var_2, undefined, _id_09DD::_id_100AA );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "tac_rover", "create" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "tac_rover", "create" ) ]]( var_2 );

    return var_2;
}

_id_ECD0( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        var_0 = spawnstruct();
        var_0._id_7E93 = self;
        var_0._id_A91E = "tac_rover_mp";
        var_0._id_9CD6 = "MOD_EXPLOSIVE";
    }

    _id_09DF::_id_10060( var_0 );
    _id_09E3::_id_101C5( self, var_0 );
    _id_09DF::_id_10030( undefined, undefined, 1 );
    thread _id_ECCB();

    if ( !istrue( level._id_EBC3 ) )
    {
        var_2 = self _meth_817B( "tag_origin" );
        var_3 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_0073 ), var_0._id_0073, self );
        self _meth_8287( var_2, 256, 140, 70, var_3, "MOD_EXPLOSIVE", "tac_rover_mp" );
        _func_019A( scripts\engine\_utility::_id_6A5F( "tac_rover_explode" ), var_2, anglestoforward( self.angles ), _func_0010( self.angles ) );
        playsoundatpos( var_2, "car_explode" );
        earthquake( 0.4, 800, var_2, 0.7 );
        _func_01A0( "grenade_rumble", var_2 );
        _func_0194( var_2, 500, 200, 1 );
    }
}

_id_ECCB()
{
    _id_09DD::_id_1008F( self );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "tac_rover", "delete" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "tac_rover", "delete" ) ]]( self );

    waitframe;
    _id_09DD::_id_10090( self );
}

_id_ECCA( var_0 )
{
    thread _id_ECD0( var_0 );
    return 1;
}

_id_ECCC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_ECCD( var_0, var_1, var_2, var_3, var_4 );
}

_id_ECCD( var_0, var_1, var_2, var_3, var_4 )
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

_id_ECCE( var_0, var_1, var_2, var_3, var_4 )
{
    if ( istrue( var_4._id_EACB ) )
        _id_ECCF( var_0, var_1, var_2, var_3, var_4 );
}

_id_ECCF( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_1 == "driver" )
    {
        var_0 _meth_835F( undefined );
        var_0 _meth_8312( undefined );
    }

    if ( !istrue( var_4._id_B695 ) )
    {
        if ( var_1 == "driver" )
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

_id_ECD9()
{
    var_0 = _id_09E4::_id_10276( "tac_rover", 1 );
    var_0._id_9C7B = 2;
    var_0._id_BD27 = 75;
    var_0._id_6D5D = ::_id_ECD1;
    var_0._id_E274 = scripts\cp_mp\utility\script_utility::getsharedfunc( "tac_rover", "spawnCallback" );
    var_0._id_3923 = 120;
    var_0._id_391F = 82;
    var_0._id_3921 = 120;
}

_id_ECD1()
{
    var_0 = scripts\engine\_utility::_id_6D9A( "tacrover_spawn", "targetname" );

    if ( var_0.size > 0 )
    {
        var_0 = _id_09E4::_id_1028A( var_0, 1 );

        if ( var_0.size > 1 )
            var_0 = scripts\engine\_utility::_id_1BBC( var_0 );
    }

    return var_0;
}
