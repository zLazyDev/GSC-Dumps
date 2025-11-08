
_id_21FD()
{
    if ( !_func_0012( level._id_2DBB ) )
        level._id_2DBB = [];

    if ( !_func_0012( level._id_2DB8 ) )
        level._id_2DB8 = [];

    level._id_189F = _func_007D( "fx/explosions/aerial_explosion_harrier" );
    level._id_1A6F = _func_007D( "fx/fire/jet_afterburner" );
    level._id_1A70 = _func_007D( "fx/smoke/jet_contrail" );
    level.fx_airstrike_wingtip_light_green = _func_007D( "fx/misc/aircraft_light_wingtip_green" );
    level.fx_airstrike_wingtip_light_red = _func_007D( "fx/misc/aircraft_light_wingtip_red" );
}

_id_1CC6( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = var_0 + var_1 * ( -1 * var_2 );
    var_9 = var_0 + var_1 * var_2;

    if ( var_3 )
    {
        var_8 *= ( 1, 1, 0 );
        var_9 *= ( 1, 1, 0 );
    }

    var_8 += ( 0, 0, var_4 );
    var_9 += ( 0, 0, var_4 );
    var_10 = _func_0058( var_8 - var_9 );
    var_11 = var_10 / var_5;
    var_10 = _func_0047( 0.5 * var_10 + var_6 );
    var_12 = var_10 / var_5;
    var_13["startPoint"] = var_8;
    var_13["endPoint"] = var_9;
    var_13["attackTime"] = var_12;
    var_13["flyTime"] = var_11;
    return var_13;
}

_id_14CA( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = _id_2DBC( var_0, var_1, var_3, var_7, var_8 );
    var_9 endon( "death" );
    var_10 = 150;
    var_11 = var_4 + ( ( _func_003C( 2 ) - 1 ) * var_10, ( _func_003C( 2 ) - 1 ) * var_10, 0 );
    var_9 _id_2DBA( var_11, var_6, var_5, var_8 );
    var_9 _id_2DB7();
}

_id_2DBC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( var_1 ) )
        return;

    var_5 = 100;
    var_6 = var_2 + ( ( _func_003C( 2 ) - 1 ) * var_5, ( _func_003C( 2 ) - 1 ) * var_5, 0 );
    var_7 = level._id_2DB8[var_4];
    var_8 = undefined;

    if ( _func_0012( var_7._id_0FDA ) )
        var_8 = _func_00E2( var_1, "script_model", var_6, var_7._id_0FDA, var_7._id_0FD9 );
    else
    {
        var_8 = _func_002D( "script_model", var_6 );
        var_8._id_01A8 = var_6;
    }

    var_8._id_01AB = var_1;
    var_8 _meth_802C( var_7._id_2937[var_1._id_0278] );
    var_8._id_002F = _func_0060( var_3 );
    var_8._id_266D = var_0;
    var_8 thread _id_1F87();
    _id_3B95( var_8 );
    var_8 thread _id_2F2F();
    var_8 _meth_82DE( var_7._id_21C9 );
    return var_8;
}

_id_2DBA( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_2DB8[var_3];
    self _meth_8165( var_0, var_1, 0, 0 );

    if ( _func_0012( var_4._id_2C05 ) )
        self thread [[ var_4._id_2C05 ]]( var_0, var_1, var_2, self._id_01AB, var_3 );

    wait( var_2 - 0.75 );

    if ( _func_0012( var_4._id_2CBA ) )
    {
        self _meth_8026();
        self _meth_82DE( var_4._id_2CBA );
    }

    if ( _func_0012( var_4._id_2CB9 ) )
    {

    }

    wait( var_1 - var_2 );

    if ( _func_0012( var_4._id_2C3D ) )
        thread [[ var_4._id_2C3D ]]( self._id_01AB, self, var_3 );
}

_id_2DB7()
{
    _id_3C16( self );
    self notify( "delete" );
    self _meth_802B();
}

_id_1F8B( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        if ( var_0 _id_0454::_id_23C6() )
        {
            self notify( "death" );
            return;
        }

        level waittill( "emp_update" );
    }
}

_id_1F87()
{
    level endon( "game_ended" );
    self endon( "delete" );
    self waittill( "death" );
    var_0 = _func_0066( self._id_002F ) * 200;
    _func_007E( level._id_189F, self._id_01A8, var_0 );
    _id_3C16( self );
    self _meth_802B();
}

_id_2F2F()
{
    self endon( "death" );
    wait 0.5;
    _func_007F( level._id_1A6F, self, "tag_engine_right" );
    wait 0.5;
    _func_007F( level._id_1A6F, self, "tag_engine_left" );
    wait 0.5;
    _func_007F( level._id_1A70, self, "tag_right_wingtip" );
    wait 0.5;
    _func_007F( level._id_1A70, self, "tag_left_wingtip" );
    wait 0.5;
    _func_007F( level.fx_airstrike_wingtip_light_red, self, "tag_right_wingtip" );
    wait 0.5;
    _func_007F( level.fx_airstrike_wingtip_light_green, self, "tag_left_wingtip" );
}

_id_1D98()
{
    var_0 = _func_00DF( "airstrikeheight", "targetname" );

    if ( _func_0012( var_0 ) )
        return var_0._id_01A8[2];
    else
    {
        var_1 = 950;

        if ( _func_0012( level._id_075D ) )
            var_1 *= level._id_075D;

        return var_1;
    }
}

_id_1CBD( var_0 )
{
    var_1 = 850;
    var_2 = 1500;
    var_3 = var_1 / var_0;
    var_4 = var_3 * var_2;
    return var_4;
}

_id_3B95( var_0 )
{
    var_1 = var_0 _meth_807B();
    level._id_2DBB[var_1] = var_0;
}

_id_3C16( var_0 )
{
    var_1 = var_0 _meth_807B();
    level._id_2DBB[var_1] = undefined;
}

_id_3567( var_0, var_1, var_2 )
{
    var_3 = level._id_2798 / 6.46875;

    if ( level._id_3AB2 )
        var_3 *= 1.5;

    var_4 = level._id_2DB8[var_1];

    if ( _func_0012( var_4.selectlocationvo ) )
        self _meth_812A( game["voice"][self._id_0278] + var_4.selectlocationvo );

    _id_0454::_id_04F3( var_1, "map_artillery_selector", var_4.choosedirection, var_3 );
    self endon( "stop_location_selection" );
    self waittill( "confirm_location", var_5, var_6 );

    if ( !var_4.choosedirection )
        var_6 = _func_003B( 360 );

    self _meth_814C( 0, 0.3 );

    if ( _func_0012( var_4.inboundvo ) )
        self _meth_812A( game["voice"][self._id_0278] + var_4.inboundvo );

    _id_044A::_id_26FD( var_1, var_5 );
    self thread [[ var_2 ]]( var_0, var_5, var_6, var_1 );
    return 1;
}
