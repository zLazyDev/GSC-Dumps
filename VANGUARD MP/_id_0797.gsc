
_id_8251()
{
    setdvarifuninitialized( "#x3c5bd7686c75cbbe6", 256 );
    setdvarifuninitialized( "#x38a2495b4769b72b1", 0 );
    setdvarifuninitialized( "#x38a1144d8ebd5138c", ( 0, 0, 0 ) );
    setdvarifuninitialized( "#x3dac8fd271ef51b3a", 2 );
    setdvarifuninitialized( "#x3759b6a99b69252f", 1 );
    setdvarifuninitialized( "#x392cf538796e52a4a", 1 );
    setdvarifuninitialized( "#x3403246ee4bdb3828", 0.5 );
    setdvarifuninitialized( "#x31b5e3000ec3193fe", 0.0 );
    setdvarifuninitialized( "#x32b8380135cc239ae", 0.0 );
    setdvarifuninitialized( "#x31709bc0f7a3c89c0", 5000.0 );
    setdvarifuninitialized( "#x3d607333c2655cfc6", 10.0 );
    setdvarifuninitialized( "#x329190c0062aed76c", 2.0 );
    setdvarifuninitialized( "#x3adbdb597f505e393", 10000.0 );
    setdvarifuninitialized( "#x364116cd57f987b05", 7500.0 );
    setdvarifuninitialized( "#x3180751c0ce9d2d0d", -2.0 );
    setdvarifuninitialized( "#x34430ca9834ddd360", 1 );
    setdvarifuninitialized( "#x318bc14d0bd64d21b", 0.6 );
    level._id_AE25 = getdvarint( "#x36ec82504aa532492", 1 );
    level._id_AE26 = getdvarint( "#x3f874994c5db94a27", 1 );
    level._id_AE2E = 1;
    level._id_0F53 = [];

    if ( !isdefined( level._id_4DAE ) )
        level._id_4DAE = 1;

    if ( !isdefined( level._id_5F50 ) )
        level._id_5F50 = ::_id_5F51;

    if ( !isdefined( level._id_AE30 ) )
        level._id_AE30 = ::_id_AE31;

    if ( !isdefined( level._id_AE29 ) )
        level._id_AE29 = ::_id_AE2A;

    if ( !isdefined( level._id_AE3B ) )
        level._id_AE3B = ::_id_916B;

    if ( !isdefined( level._id_AE38 ) )
        level._id_AE38 = ::_id_A5BD;

    if ( !isdefined( level._id_AE36 ) )
        level._id_AE36 = ::_id_AE37;

    level._id_DDD6 = spawnstruct();
    level._id_DDD6._id_EA1C = getdvarint( "#x392cf538796e52a4a", 1 );
    level._id_DDD6._id_10FDF = getdvarfloat( "#x3d607333c2655cfc6", 0.0 );
    level._id_DDD6._id_10FE0 = getdvarfloat( "#x329190c0062aed76c", 0.0 );
    level._id_DDD6._id_10FE1 = getdvarfloat( "#x3adbdb597f505e393", 0.0 );
    level._id_DDD6._id_10FDE = getdvarfloat( "#x364116cd57f987b05", 0.0 );
    level._id_DDD6._id_11008 = getdvarfloat( "#x3403246ee4bdb3828", 0.0 );
    level._id_DDD6._id_11012 = getdvarfloat( "#x31b5e3000ec3193fe", 0.0 );
    level._id_DDD6._id_110F3 = getdvarfloat( "#x32b8380135cc239ae", 0.0 );
    level._id_DDD6._id_1100D = getdvarfloat( "#x31709bc0f7a3c89c0", 0.0 );
    level._id_DDD6._id_596B = getdvarfloat( "#x3180751c0ce9d2d0d", 0.0 );
}

initplayerparachutesettings( var_0 )
{
    while ( !level._id_AE2E )
        waitframe;

    if ( !isdefined( var_0 ) )
        var_0 = self;

    if ( istrue( level._id_AE25 ) )
        var_0 _meth_876B();
    else
        var_0 _meth_876C();

    if ( istrue( level._id_AE26 ) )
        var_0 _meth_8769();
    else
        var_0 _meth_876A();
}

_id_E6AD( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( scripts\mp\utility\_game::isarmsracegametype() && getdvarint( "#x34430ca9834ddd360", 0 ) )
        thread parachuteenforcecuttoopentime();

    if ( getdvarint( "#x3759b6a99b69252f", 0 ) )
    {
        thread _id_5F4F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
        return;
    }

    self endon( "death_or_disconnect" );
    thread _id_AE2F();
    self _meth_86B3();

    if ( !isdefined( var_5 ) )
        var_5 = 1;

    if ( !istrue( level._id_AE2E ) )
        _id_8251();

    initplayerparachutesettings();

    if ( !isdefined( level._id_4DAE ) )
        level._id_4DAE = 1;

    if ( !isdefined( level._id_5F50 ) )
        level._id_5F50 = ::_id_5F51;

    if ( !isdefined( level._id_AE30 ) )
        level._id_AE30 = ::_id_AE31;

    if ( !isdefined( level._id_AE29 ) )
        level._id_AE29 = ::_id_AE2A;

    if ( !isdefined( level._id_AE3B ) )
        level._id_AE3B = ::_id_916B;

    if ( !isdefined( level._id_AE38 ) )
        level._id_AE38 = ::_id_A5BD;

    if ( !isdefined( var_0 ) )
        var_0 = 4.0;

    if ( var_5 )
        self [[ level._id_AE3B ]]();

    self [[ level._id_5F50 ]]();

    if ( _id_8970() )
        self setclientomnvar( "ui_br_altimeter_state", 1 );

    if ( !isdefined( var_2 ) )
        self _meth_824A( "open_parachute", "+gostand" );

    self _meth_8697( 1 );

    if ( isdefined( var_3 ) )
        self _meth_83A7( var_3 );

    self _meth_86AF();

    if ( getdvarint( "#x3dac8fd271ef51b3a", 1 ) != 2 )
        self _meth_86B4( 1 );

    if ( level.gametype == "br" && ( !istrue( var_4 ) || getdvar( "#x3f59526763711edc4", "" ) == "dmz" ) && getdvarint( "#x35dc1f061ec8591ce", 1 ) )
        thread _id_7E72( getdvarint( "#x3b12ee941f695b238", 1 ) == 1 && getdvar( "#x3f59526763711edc4", "" ) == "dmz" );

    if ( level.gametype == "base" && ( !istrue( var_4 ) || getdvar( "#x3f59526763711edc4", "" ) == "dmz" ) && getdvarint( "#x35dc1f061ec8591ce", 1 ) )
        thread _id_7E72( getdvarint( "#x3b12ee941f695b238", 1 ) == 1 && getdvar( "#x3f59526763711edc4", "" ) == "dmz" );

    if ( !istrue( var_1 ) )
        waittill_parachute_deploy_trigger( var_0, var_6 );

    thread _id_BE1A( var_2, var_1 );
}

waittill_parachute_deploy_trigger( var_0, var_1 )
{
    if ( isdefined( var_0 ) && var_0 > 0 && isdefined( var_1 ) )
    {
        thread monitorplayerheightfromground( var_1 );
        scripts\engine\_utility::_id_108A7( var_0, "distance_from_ground_reached" );
    }
    else if ( isdefined( var_0 ) && var_0 > 0 && !isdefined( var_1 ) )
        scripts\engine\_utility::_id_108A7( var_0, "open_parachute" );
    else if ( isdefined( var_1 ) )
    {
        thread monitorplayerheightfromground( var_1 );
        self waittill( "distance_from_ground_reached" );
    }
}

monitorplayerheightfromground( var_0, var_1 )
{
    self endon( "death" );
    var_2 = _func_02C8( [ "physicscontents_glass", "physicscontents_playerclip", "physicscontents_playernosight", "physicscontents_vehicle", "physicscontents_vehicleclip", "physicscontents_water" ] );
    var_3 = [];

    while ( var_3.size == 0 )
    {
        var_3 = _func_02C0( self.origin, self.origin + ( 0, 0, 0 - var_0 ), var_2, undefined, 0, "physicsquery_closest" );

        if ( isdefined( var_1 ) )
        {
            wait(var_1);
            continue;
        }

        wait 0.1;
    }

    self notify( "distance_from_ground_reached", var_0 );
}

_id_7E72( var_0 )
{
    var_1 = self;
    level endon( "game_ended" );
    var_1 endon( "disconnect" );
    var_1 = self;
    wait 1.0;
    var_1 setscriptablepartstate( "skydiveVfx", "enabled", 0 );
    var_1 _meth_86B9( 1 );
    wait 2.0;

    while ( isalive( var_1 ) && !var_1 _meth_86B8() )
        wait 0.25;

    if ( var_0 )
    {
        while ( isalive( var_1 ) && !var_1 _meth_81D7() )
            wait 0.25;
    }

    var_1 setscriptablepartstate( "skydiveVfx", "default", 0 );
    var_1 _meth_86B9( 0 );
}

_id_C876( var_0, var_1 )
{
    var_2 = undefined;

    if ( var_0 )
    {
        self._id_C887 = var_1;
        var_2 = "tag_weapon_right";
    }
    else
    {
        self._id_C888 = var_1;
        var_2 = "tag_shield_back";
    }

    self _meth_8021( var_1, var_2 );
    self._id_75A5 = _id_C87E();
}

_id_C87B()
{
    return "weapon_wm_riotshield";
}

_id_C87E()
{
    var_0 = 0;
    var_1 = self _meth_8196();

    foreach ( var_3 in var_1 )
    {
        if ( _id_8A0A( var_3 ) )
        {
            var_0 = 1;
            break;
        }
    }

    return var_0;
}

_id_8A0A( var_0 )
{
    if ( isweapon( var_0 ) && _func_0373( var_0 ) )
        return 0;

    if ( _func_0120( var_0 ) && var_0 == "none" )
        return 0;

    return _func_027D( var_0 ) == "riotshield";
}

_id_8970()
{
    return isdefined( level.gametype ) && ( level.gametype == "br" || level.gametype == "arm" || level.gametype == "base" || level.gametype == "war" || level.gametype == "cp_survival" || level.gametype == "trial" );
}

_id_693D()
{
    if ( isdefined( level._id_2A73 ) && isdefined( level._id_2A73._id_2E15 ) )
        return level._id_2A73._id_2E15;

    return 24000;
}

_id_693C()
{
    if ( isdefined( level._id_2E27 ) )
        return level._id_2E27;

    return 24000;
}

_id_693F()
{
    if ( isdefined( level._id_2A73 ) && isdefined( level._id_2A73._id_2E1B ) )
        return level._id_2A73._id_2E1B;

    return 650;
}

_id_E82E( var_0 )
{
    var_1 = spawn( "script_model", self.origin );
    var_1.angles = self.angles;
    var_1 setmodel( "viewhands_base_iw8" );
    var_1 _meth_81A5();
    self _meth_826C( var_1, "tag_player" );
    _id_E82F( var_1, var_0 );
    var_1 delete();
}

_id_E82F( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );
    self endon( "freefall_complete" );
    self endon( "parachute_complete" );
    self notify( "steerFalling()" );
    self endon( "steerFalling()" );
    var_2 = 13.8;
    var_3 = 0.0001;
    var_4 = -1350.0;
    var_5 = 1400.0;
    var_6 = 1600.0;
    var_7 = -100.0;

    if ( level.gametype == "arm" )
    {
        var_4 = -1750.0;
        var_5 = 400.0;
        var_6 = 400.0;
    }

    if ( isdefined( var_1 ) )
    {
        var_5 *= var_1;
        var_6 *= var_1;
    }

    var_8 = level._id_5F3A * var_3;
    var_0._id_10399 = ( 0, 0, var_7 );
    waitframe;
    var_9 = getdvarint( "#x33c01342f08fa6256" );
    var_10 = ( 0, 0, 0 );

    for (;;)
    {
        var_11 = self _meth_8166();
        var_12 = var_11[0];
        var_13 = var_11[1];
        var_14 = self _meth_816B( 1 );
        var_15 = anglestoforward( var_14 ) * var_12;
        var_16 = _func_000F( var_14 ) * var_13;
        var_17 = var_16 + var_15;
        var_18 = vectornormalize( var_17 ) * var_6;
        var_10 += vectornormalize( var_18 - var_10 ) * level._id_5F3A * var_5;
        var_10 -= var_10 * _func_0131( var_10 ) * var_8;
        var_19 = var_0._id_10399[2] - var_2 * 39.37 * level._id_5F3A;
        var_19 = max( var_4, var_19 );
        var_20 = ( 0, 0, var_19 );
        var_0._id_10399 = var_20 + var_10;
        var_0.origin += level._id_5F3A * var_0._id_10399;
        var_21 = _func_0217( var_0._id_10399[0] * var_0._id_10399[0] + var_0._id_10399[1] * var_0._id_10399[1] );
        var_22 = _id_103A3( var_0._id_10399[2] * -1 );
        var_23 = _id_103A3( var_21 );
        var_24 = _func_0149( 1, ( self.origin[2] - _id_693F() ) / ( _id_693D() - _id_693F() ) );

        if ( _id_8970() )
        {
            self setclientomnvar( "ui_br_altimeter_height", var_24 );
            self setclientomnvar( "ui_br_altimeter_vertical_speed", int( var_22 ) );
            self setclientomnvar( "ui_br_altimeter_horizontal_speed", int( var_23 ) );
        }

        waitframe;
    }
}

_id_103A3( var_0 )
{
    var_1 = var_0 * 0.05682;
    return var_1;
}

_id_E834( var_0 )
{
    var_1 = spawn( "script_model", self.origin );
    var_1.angles = self.angles;
    var_1 setmodel( "viewhands_base_iw8" );
    var_1 _meth_81A5();
    self _meth_826C( var_1, "tag_player" );
    _id_E835( var_1, var_0 );
    var_1 delete();
}

_id_E835( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );
    self endon( "freefall_complete" );
    self endon( "parachute_landed" );
    self notify( "steerFalling()" );
    self endon( "steerFalling()" );
    var_2 = 100.0;
    var_3 = -200.0;
    var_4 = 600.0;
    var_5 = 240.0;
    var_6 = 120.0;
    var_7 = 60.0;
    var_8 = 48;
    var_9 = 35.0;
    var_10 = 700.0;
    var_11 = 100.0;
    var_12 = 600.0;
    var_13 = 300.0;
    var_14 = 100.0;
    var_15 = -150.0;

    if ( level.gametype == "arm" )
        var_15 = -200.0;

    if ( isdefined( var_1 ) )
    {
        var_2 *= var_1;
        var_3 *= var_1;
        var_4 *= var_1;
        var_5 *= var_1;
        var_6 *= var_1;
        var_7 *= var_1;
        var_10 *= var_1;
        var_12 *= var_1;
        var_13 *= var_1;
        var_14 *= var_1;
    }

    var_16 = 100.0;
    var_17 = 0;
    var_18 = 0;
    var_0._id_10399 = ( 0, 0, 0 );

    for (;;)
    {
        var_19 = self _meth_8166();
        var_20 = var_19[0];
        var_21 = var_19[1];
        var_22 = self _meth_816B( 1 );
        var_23 = anglestoforward( var_22 );
        var_24 = _func_000F( var_22 );
        var_25 = scripts\engine\_utility::_id_F082( var_20 > 0, var_5, var_6 );
        var_16 += var_20 * var_25 * level._id_5F3A;
        var_16 += var_7 * level._id_5F3A * scripts\engine\_utility::_id_DD3F( var_2 - var_16 );
        var_16 = clamp( var_16, var_3, var_4 );
        var_26 = -1 * var_20 * var_9;
        var_17 += scripts\engine\_utility::_id_DD3F( var_26 - var_17 ) * var_8 * level._id_5F3A;
        var_27 = _func_01C5( var_24, var_23, var_17 );
        var_28 = var_16 * var_27;
        var_29 = var_23 * var_14 + ( 0, 0, var_15 );
        var_18 += var_12 * level._id_5F3A * var_21;
        var_18 -= var_13 * level._id_5F3A * scripts\engine\_utility::_id_DD3F( var_18 );
        var_18 = clamp( var_18, -1 * var_10, var_10 );
        var_30 = var_18 * var_24;
        var_31 = var_11 * abs( var_21 );
        var_30 += ( 0, 0, -1 * var_31 );
        var_0._id_10399 = var_28 + var_30 + var_29;
        var_0.origin += var_0._id_10399 * level._id_5F3A;
        var_32 = _func_0217( var_0._id_10399[0] * var_0._id_10399[0] + var_0._id_10399[1] * var_0._id_10399[1] );
        var_33 = max( 0, _id_103A3( var_0._id_10399[2] * -1 ) );
        var_34 = max( 0, _id_103A3( var_32 ) );
        var_35 = _func_0149( 1, ( self.origin[2] - _id_693F() ) / ( _id_693D() - _id_693F() ) );

        if ( _id_8970() )
        {
            self setclientomnvar( "ui_br_altimeter_height", var_35 );
            self setclientomnvar( "ui_br_altimeter_vertical_speed", int( var_33 ) );
            self setclientomnvar( "ui_br_altimeter_horizontal_speed", int( var_34 ) );
        }

        waitframe;
    }
}

_id_8A3B()
{
    return isdefined( self._id_5A0F ) && ( self._id_5A0F == 5 || self._id_5A0F == 6 );
}

_id_525C( var_0, var_1 )
{
    self endon( "death_or_disconnect" );

    if ( isdefined( self ) )
    {
        if ( _id_8A3B() )
            return;

        if ( !( isdefined( var_0 ) || isdefined( var_1 ) ) )
            self _meth_86B1( 1 );

        if ( !( scripts\mp\utility\_game::isarmsracegametype() && istrue( self.waitingforcuttoopentime ) ) )
            self _meth_86B2( 1 );
        else
            self.renablebasejumpaftercuttoopentime = 1;
    }
}

_id_BE1A( var_0, var_1, var_2 )
{
    self endon( "death_or_disconnect" );
    thread _id_525C( 0 );
    self waittill( "skydive_deployparachute" );
    self _meth_86B1( 0 );
    self notify( "freefall_complete" );

    if ( _id_8970() )
        self setclientomnvar( "ui_br_altimeter_state", 2 );

    if ( !istrue( level._id_4DAE ) )
        self [[ level._id_AE30 ]]();

    thread _id_E708();
}

_id_AE2B( var_0 )
{
    self endon( "death_or_disconnect" );
    self endon( "parachute_complete" );
    var_0 endon( "death" );
    var_0 _meth_82F0( 1 );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = undefined;
    var_13 = undefined;
    var_0._id_DA6D = 0;

    for (;;)
    {
        var_0 waittill( "damage", var_1, var_2, var_3, var_14, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 );

        if ( isdefined( var_4 ) )
        {
            if ( scripts\engine\_utility::_id_8794( var_4 ) )
                var_0._id_DA6D++;
        }
    }
}

_id_E708()
{
    self endon( "death_or_disconnect" );

    if ( getdvarint( "#x3dac8fd271ef51b3a", 1 ) == 1 )
        self _meth_86B4( 0 );

    self waittill( "skydive_end" );
    self._id_7D26 = gettime() + 5000;

    if ( istrue( self._id_46E2 ) )
        self._id_46E2 = 0;

    waitframe;
    self [[ level._id_AE38 ]]();

    if ( istrue( level._id_4DAE ) )
        self [[ level._id_AE29 ]]();

    self notify( "parachute_landed" );
    self _meth_86B4( 0 );
    self notify( "parachute_complete" );
    self _meth_8697( 0 );

    if ( _id_8970() )
        self setclientomnvar( "ui_br_altimeter_state", 0 );

    if ( _id_8970() )
    {
        if ( isdefined( level._id_AAED ) )
            self [[ level._id_AAED ]]( self );
    }
}

_id_AE2F()
{
    self endon( "parachute_complete" );
    self waittill( "death" );

    if ( _id_8970() )
        self setclientomnvar( "ui_br_altimeter_state", 0 );
}

_id_5F51()
{
    self _meth_80B0();
}

_id_AE31()
{

}

_id_AE2A()
{
    self _meth_80E3();

    if ( !scripts\common\utility::_id_861B() && !istrue( self._id_88DF ) )
        scripts\common\utility::_id_154F( 1 );

    if ( isdefined( level._id_9FF1 ) )
        self [[ level._id_9FF1 ]]();

    self._id_8CA7 = undefined;
}

_id_68E8()
{
    return 0.25;
}

_id_E331()
{
    self _meth_8696( "camera_custom_orbit_0_noremote" );
}

_id_C4F8()
{
    self _meth_8695();
}

_id_916B()
{

}

_id_A5BD()
{

}

_id_EDDD()
{
    if ( isdefined( self._id_BCE1 ) )
    {
        self._id_BCE0 = self _meth_818E( self._id_BCE1 );
        self._id_BCE2 = self _meth_818F( self._id_BCE1 );
    }

    if ( isdefined( self._id_CFEB ) )
    {
        self._id_CFEA = self _meth_818E( self._id_CFEB );
        self._id_CFEC = self _meth_818F( self._id_CFEB );
    }

    var_0 = makeweapon( "iw8_fists_mp" );
    var_1 = makeweapon( "none" );
    self._id_10DA9 = self._id_034D;

    for ( var_2 = 0; var_2 < self._id_10DA9.size; var_2++ )
    {
        var_3 = self._id_10DA9[var_2];

        if ( isdefined( var_3 ) && !_func_0372( var_0, var_3 ) && !_func_0372( var_1, var_3 ) )
            self _meth_8402( var_3 );
    }

    self _meth_8664();

    if ( !self _meth_81A4( var_0 ) )
        _id_09C3::_id_0C14( var_0, undefined, undefined, 1 );

    _id_09C3::_id_4D41( var_0, 1 );
}

_id_C716()
{
    self _meth_8402( self._id_10DA9[0] );
    self _meth_8664();

    if ( isdefined( self._id_BCE1 ) )
    {
        _id_09C3::_id_0C14( self._id_BCE1, undefined, undefined, 0 );

        if ( isdefined( self._id_BCE0 ) )
        {
            self setweaponammoclip( self._id_BCE1, self._id_BCE0 );
            self _meth_83B6( self._id_BCE1, self._id_BCE2 );
        }
    }

    if ( isdefined( self._id_CFEB ) )
    {
        _id_09C3::_id_0C14( self._id_CFEB, undefined, undefined, 1 );

        if ( isdefined( self._id_BCE0 ) )
        {
            self setweaponammoclip( self._id_CFEB, self._id_CFEA );
            self _meth_83B6( self._id_CFEB, self._id_CFEC );
        }
    }

    self._id_10DA9 = self _meth_8196();

    if ( isdefined( self._id_10DA9[0] ) )
        _id_09C3::_id_4D41( self._id_10DA9[0] );

    if ( isdefined( self._id_10DA9 ) && isdefined( self._id_10DA9[0] ) )
        self._id_BCE1 = self._id_10DA9[0];

    if ( isdefined( self._id_10DA9 ) && isdefined( self._id_10DA9[1] ) )
        self._id_CFEB = self._id_10DA9[1];
}

_id_B81E()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( scripts\common\utility::_id_87D4() )
        self endon( "death" );

    var_0 = getdvarfloat( "#x3c5bd7686c75cbbe6", 256 );
    var_1 = 0;
    self._id_C16B = 1;

    for (;;)
    {
        if ( istrue( self._id_C16B ) && !self _meth_81D7() && _id_E07D() && !self _meth_86B5() && !self _meth_81CB() && !istrue( self._id_32E8 ) )
        {
            var_2 = 0;

            switch ( getdvarint( "#x38a2495b4769b72b1", 0 ) )
            {
                case 0:
                    if ( var_1 == 0 && self _meth_81F7() )
                        var_2 = 1;

                    break;
                case 1:
                    if ( self _meth_81F7() && var_1 + 500 < gettime() )
                        var_2 = 1;

                    break;
                case 2:
                    if ( !isdefined( self._id_4E9F ) )
                        thread _id_10B09();

                    if ( istrue( self._id_4E9F ) )
                        var_2 = 1;

                    break;
                default:
                    break;
            }

            if ( var_2 || level.gametype == "base" )
            {
                var_3 = scripts\common\utility::_id_71D4( self.origin );
                var_4 = self.origin[2] - var_3[2];

                if ( var_4 > var_0 )
                {
                    self notify( "skydive_deployparachute" );
                    self _meth_86B0();

                    if ( level.gametype == "base" )
                    {
                        self._id_AE39 = 0;
                        self._id_C16B = 0;
                    }
                }
            }
        }

        if ( isdefined( self ) && _id_E07D() )
        {
            if ( !self _meth_81F7() )
                var_1 = 0;
            else if ( var_1 == 0 )
                var_1 = gettime();
        }
        else
            var_1 = 0;

        waitframe;
    }
}

_id_10B09()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self._id_4E9F = 0;

    for (;;)
    {
        if ( self _meth_81F7() )
        {
            var_0 = gettime();
            var_1 = 0;
            waitframe;

            for (;;)
            {
                if ( !self _meth_81F7() )
                {
                    if ( gettime() < var_0 + 500 && !self _meth_81D7() )
                        var_1 = gettime();

                    break;
                }

                if ( gettime() > var_0 + 500 )
                    break;

                waitframe;
            }

            if ( var_1 == 0 )
                continue;

            waitframe;

            for (;;)
            {
                if ( self _meth_81F7() )
                {
                    if ( gettime() < var_1 + 500 && !self _meth_81D7() )
                    {
                        self._id_4E9F = 1;
                        waitframe;
                        self._id_4E9F = 0;
                    }

                    break;
                }

                if ( gettime() > var_1 + 500 )
                    break;

                waitframe;
            }
        }

        waitframe;
    }
}

_id_AE37()
{
    var_0 = self;

    if ( level.gametype == "br" )
    {
        if ( isdefined( var_0._id_5A0F ) && ( var_0._id_5A0F == 1 || var_0._id_5A0F == 2 ) )
        {
            var_0 _id_5A0A();
            var_0._id_5A0F = 3;
        }
    }
    else if ( level.gametype == "cp_survival" )
    {
        var_0 setclientomnvar( "ui_br_altimeter_state", 0 );
        var_0 _id_5A0A( 1 );
    }
}

_id_FCE8()
{
    var_0 = self;
    var_1 = var_0 _meth_818A();
    var_2 = clamp( var_0.origin[2], 0, level._id_DDD6._id_10FE1 ) / level._id_DDD6._id_10FE1;
    var_3 = level._id_DDD6._id_10FE0 + ( level._id_DDD6._id_10FDF - level._id_DDD6._id_10FE0 ) * var_2;
    var_4 = var_1 * ( 1, 1, 0 );
    var_5 = _func_0131( var_4 );
    var_6 = var_4 * var_3;
    var_7 = var_5 * var_3;

    if ( var_7 > level._id_DDD6._id_10FDE )
        var_6 *= level._id_DDD6._id_10FDE / var_7;

    var_8 = 0;
    var_8 -= var_0.origin[2] * level._id_DDD6._id_11008;
    var_8 += level._id_DDD6._id_11012;
    var_8 += var_1[2] * level._id_DDD6._id_110F3;
    var_8 = clamp( var_8, -1 * level._id_DDD6._id_1100D, 0 );
    var_9 = 1;

    if ( var_5 < level._id_DDD6._id_596B * var_1[2] )
        var_9 = 2;

    var_0 _meth_86A2( var_0.origin + ( var_6[0], var_6[1], var_8 ), 0, var_9 );
}

_id_5F4F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self notify( "freeFallFromPlaneStateMachine" );
    self endon( "freeFallFromPlaneStateMachine" );
    var_7 = self;
    var_7._id_5A0F = 1;
    var_7._id_5A09 = istrue( var_4 );
    var_7._id_5A0B = 0;
    var_7 _id_5A08( var_0, var_1, var_2, var_3, var_5, var_6 );
    var_7 _id_5A0E();
    var_8 = gettime();

    for (;;)
    {
        if ( var_7 _meth_86B5() || var_8 + 2000 < gettime() || var_7 _id_8A3B() )
            break;

        waitframe;
    }

    for (;;)
    {
        if ( level._id_DDD6._id_EA1C && var_7._id_5A0B < gettime() )
        {
            var_7 _id_FCE8();
            var_7._id_5A0B = gettime() + 500;
        }

        if ( var_7 isinfreefall() && var_7._id_5A0F != 1 )
        {
            var_7 _id_5A0E();
            var_7._id_5A0F = 1;
        }

        if ( var_7 isparachuting() && var_7._id_5A0F != 2 )
        {
            var_7 _id_5A0D();
            var_7._id_5A0F = 2;
        }

        if ( !var_7 _meth_86B5() && var_7._id_5A0F != 3 && var_7._id_5A0F != 4 && var_7._id_5A0F != 6 || var_7._id_5A0F == 5 )
        {
            var_7 _id_5A0A();

            if ( var_7._id_5A0F != 5 )
                var_7._id_5A0F = 3;
            else
                var_7._id_5A0F = 6;
        }

        var_9 = istrue( var_7._id_82C6 );
        var_10 = var_7 _meth_81D7() && ( var_7._id_5A0F == 3 || var_7 _id_8A3B() );
        var_11 = var_7 _meth_81D8();

        if ( var_9 || var_10 || var_11 )
        {
            var_7 _id_5A0C();
            var_7._id_5A0F = undefined;
            var_7._id_5A09 = undefined;
            var_7._id_5A0B = undefined;

            if ( var_11 )
                var_7 _meth_86B3();

            return;
        }

        waitframe;
    }
}

_id_5A08( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self _meth_86B3();

    if ( !istrue( level._id_AE2E ) )
        _id_8251();

    initplayerparachutesettings();

    if ( !isdefined( var_0 ) )
        var_0 = 4.0;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( var_4 && ( !isdefined( level.gametype ) || level.gametype != "br" ) )
        self [[ level._id_AE3B ]]();

    self [[ level._id_5F50 ]]();

    if ( !isdefined( var_2 ) )
        self _meth_824A( "open_parachute", "+gostand" );

    self _meth_8697( 1 );

    if ( isdefined( var_3 ) )
        self _meth_83A7( var_3 );

    self _meth_86AF();

    if ( istrue( var_1 ) )
        thread _id_525C( 0 );
    else
        thread _id_525C( var_0, var_5 );

    if ( getdvarint( "#x3dac8fd271ef51b3a", 1 ) != 2 )
        self _meth_86B4( 1 );

    if ( isdefined( level.gametype ) && level.gametype == "br" && ( !istrue( self._id_5A09 ) || getdvar( "#x3f59526763711edc4", "" ) == "dmz" ) )
        thread _id_7E72( getdvarint( "#x3b12ee941f695b238", 1 ) == 1 && getdvar( "#x3f59526763711edc4", "" ) == "dmz" );

    if ( isdefined( level.gametype ) && level.gametype == "base" && ( !istrue( self._id_5A09 ) || getdvar( "#x3f59526763711edc4", "" ) == "dmz" ) )
        thread _id_7E72( getdvarint( "#x3b12ee941f695b238", 1 ) == 1 && getdvar( "#x3f59526763711edc4", "" ) == "dmz" );

    self [[ level._id_AE38 ]]();
}

_id_5A0E()
{
    if ( _id_8970() )
    {
        self setclientomnvar( "ui_br_altimeter_state", 1 );
        level._id_0F53[self _meth_8199()] = self;
    }

    if ( !self._id_5A09 )
    {
        var_0 = "enabled";

        if ( isdefined( self._id_AC3D ) && isdefined( self._id_AC3D._id_2BD2 ) )
            var_0 += self._id_AC3D._id_2BD2;
    }
}

_id_5A0D()
{
    self notify( "freefall_complete" );

    if ( isdefined( self._id_8C94 ) && self._id_8C94 == 1 )
    {
        var_0 = game["music"]["br_plane_jump_parachute"].size - 1;
        var_1 = randomint( var_0 );
        self _meth_84A8( game["music"]["br_plane_jump_parachute"][var_1] );
        self._id_8C94 = 0;
    }

    level._id_0F53[self _meth_8199()] = self;

    if ( _id_8970() )
        self setclientomnvar( "ui_br_altimeter_state", 2 );

    if ( !istrue( level._id_4DAE ) )
        self [[ level._id_AE30 ]]();
}

_id_5A0A( var_0 )
{
    self._id_7D26 = gettime() + 5000;

    if ( istrue( self._id_46E2 ) )
        self._id_46E2 = 0;

    if ( istrue( level._id_4DAE ) )
        self [[ level._id_AE29 ]]();

    self notify( "parachute_landed" );
    self _meth_86B4( 0 );

    if ( !_id_8A3B() )
    {
        if ( !( scripts\mp\utility\_game::isarmsracegametype() && istrue( self.waitingforcuttoopentime ) ) )
            self _meth_86B2( 1 );
        else
            self.renablebasejumpaftercuttoopentime = 1;
    }

    if ( istrue( self._id_C710 ) )
    {
        _id_C876( self._id_C710 == 1, _id_C87B() );
        self._id_C710 = undefined;
    }

    level._id_0F53[self _meth_8199()] = undefined;
    self notify( "parachute_complete" );
    self _meth_8697( 0 );
}

_id_5A0C()
{
    if ( getdvarint( "#x392cf538796e52a4a", 0 ) )
        self _meth_86A3();

    if ( _id_8970() )
    {
        level._id_0F53[self _meth_8199()] = undefined;
        self setclientomnvar( "ui_br_altimeter_state", 0 );
        thread _id_B872();

        if ( isdefined( level._id_AAED ) )
            self [[ level._id_AAED ]]( self );
    }
}

_id_B872()
{
    wait 0.3;

    if ( isalive( self ) )
        return;
}

_id_AE27()
{
    var_0 = self;
    var_0 _meth_86B3();

    if ( isdefined( var_0._id_AE18 ) )
        var_0._id_AE18 delete();
}

_id_E07D()
{
    return isalive( self ) && !isdefined( self._id_59E0 ) && !istrue( self._id_46C3 );
}

parachuteenforcecuttoopentime()
{
    self endon( "death_or_disconnect" );
    self.waitingforcuttoopentime = 0;
    self.renablebasejumpaftercuttoopentime = 0;

    for (;;)
    {
        if ( self isparachuting() )
        {
            if ( !self.waitingforcuttoopentime )
            {
                self.waitingforcuttoopentime = 1;
                self _meth_86B1( 0 );
                self _meth_86B2( 0 );
            }
        }
        else if ( self.waitingforcuttoopentime )
        {
            var_0 = getdvarfloat( "#x318bc14d0bd64d21b", 0.6 );
            wait(var_0);
            self _meth_86B1( 1 );

            if ( self.renablebasejumpaftercuttoopentime )
                self _meth_86B2( 1 );

            self.waitingforcuttoopentime = 0;
        }

        waitframe;
    }
}
