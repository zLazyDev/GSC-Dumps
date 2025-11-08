
_id_21FD()
{
    level._id_27A8["smoke"] = _func_007D( "fx/smoke/smoke_grenade_11sec_mp" );
    level._id_27A8["tracer"] = _func_007D( "fx/misc/tracer_incoming" );
    level._id_27A8["explosion"] = _func_007D( "fx/explosions/building_explosion_huge_gulag" );
    level._id_27AC["mortar"] = ::_id_1516;
    level._id_27AC["smoke"] = ::_id_156D;
    level._id_27AC["airstrike"] = ::_id_14A0;
    level._id_27AC["pavelow"] = ::_id_1561;
    level._id_27AC["heli_insertion"] = ::_id_14FF;
    level._id_27AC["osprey_insertion"] = ::_id_155E;
    level._id_27AD = 0;
    level thread _id_2C54();
}

_id_2C54()
{
    if ( level._id_2F96 > 0 )
    {
        for (;;)
            level waittill( "connected", var_0 );
    }
}

_id_2C5C()
{
    self endon( "disconnect" );
    level endon( "matchevent_started" );
    self waittill( "spawned_player" );

    if ( _func_0012( level._id_07C5 ) && !level._id_07C5._id_1610 && level._id_2F96 > 0 && self._id_0278 == "allies" )
    {
        self _meth_8014( level._id_07C5 );
        level._id_07C5._id_26A1[level._id_07C5._id_26A1.size] = self;
    }
    else if ( _func_0012( level._id_07C5 ) && !level._id_07C5._id_1610 && level._id_2F96 > 0 && self._id_0278 == "axis" )
    {
        self _meth_8014( level._id_0A29 );
        level._id_0A29._id_26A1[level._id_0A29._id_26A1.size] = self;
    }
}

_id_1D31()
{
    if ( _func_0012( level._id_2797 ) )
        return level._id_2797;

    var_0 = _func_00E1( "mp_tdm_spawn_allies_start" );
    var_1 = _func_00E1( "mp_tdm_spawn_axis_start" );

    if ( _func_0012( var_0 ) && _func_0012( var_0[0] ) && _func_0012( var_1 ) && _func_0012( var_1[0] ) )
    {
        var_2 = _func_0055( var_0[0]._id_01A8, var_1[0]._id_01A8 ) / 2;
        var_3 = _func_0060( var_0[0]._id_01A8 - var_1[0]._id_01A8 );
        var_3 = _func_005F( var_3 );
        return var_0[0]._id_01A8 + var_3 * var_2;
    }

    return ( 0, 0, 0 );
}

_id_1DFB()
{
    var_0 = _func_00E1( "mp_tdm_spawn_allies_start" );
    var_1 = _func_00E1( "mp_tdm_spawn_axis_start" );

    if ( _func_0012( var_0 ) && _func_0012( var_0[0] ) && _func_0012( var_1 ) && _func_0012( var_1[0] ) )
    {
        var_2 = [];
        var_2["axis"] = var_1;
        var_2["allies"] = var_0;
        return var_2;
    }
    else
        return undefined;
}

_id_14FF( var_0, var_1, var_2 )
{
    var_3 = 1200;
    var_4 = 1200;
    var_5 = 1000;

    if ( !_func_0012( var_0 ) )
        var_0 = "both";

    if ( var_0 == "axis" )
        thread _id_22E3( var_1 );
    else if ( var_0 == "allies" )
        thread _id_22E2( var_2 );
    else
    {
        thread _id_22E2( var_2 );
        thread _id_22E3( var_1 );
    }
}

_id_22E2( var_0 )
{
    var_1 = _id_1DFB();
    var_2 = 1200;
    var_3 = 1200;
    var_4 = 1000;

    if ( !_func_0012( var_0 ) )
        var_0 = var_1["allies"][0];

    var_5 = _func_0066( var_1["allies"][0]._id_002F ) * 300;
    var_6 = _func_0064( var_1["allies"][0]._id_002F ) * var_2;
    var_7 = _func_0065( var_1["allies"][0]._id_002F ) * 3200;
    var_8 = _func_0065( var_1["allies"][0]._id_002F ) * -3200;
    var_9 = var_1["allies"][0]._id_01A8 + var_5 + var_6 + var_7;
    var_10 = var_1["allies"][0]._id_01A8 + var_5 + var_6 + var_8;
    var_11 = _func_00E4( self, var_9, var_1["allies"][0]._id_002F, "pavelow_mp", "vehicle_pavelow" );
    level._id_07C5 = var_11;
    level._id_07C5._id_26A1 = [];
    level._id_07C5._id_1610 = 0;
    var_11 _meth_8187( 50, 15 );
    var_11 _meth_81A4( var_1["allies"][0]._id_01A8 + ( 0, 0, var_3 / 2 ), 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8196( 0, 1, 1 );
    var_11 _meth_81A4( var_1["allies"][0]._id_01A8 + ( 0, 0, var_3 / 6 ), 1 );
    var_11 waittill( "goal" );
    level._id_07C5._id_1610 = 1;
    var_12 = level._id_07C5._id_26A1;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];
        var_13 _meth_8011();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    wait 2;
    var_11 _meth_8196( 60, 40, 40, 0.3 );
    var_11 _meth_81A4( var_1["allies"][0]._id_01A8 + ( 0, 0, var_3 ), 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8187( 80, 60 );
    var_11 _meth_81A4( var_9 + ( 0, 0, var_4 ) + var_7 * 2, 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8187( 120, 120 );
    var_11 _meth_81A4( var_9 + ( 0, 0, var_4 ) + var_7 * 2 + var_5 * -20, 1 );
    var_11 waittill( "goal" );
    var_11 _meth_802B();
}

_id_22E3( var_0 )
{
    var_1 = _id_1DFB();
    var_2 = 1200;
    var_3 = 1200;
    var_4 = 1000;
    var_5 = _func_0066( var_1["axis"][0]._id_002F ) * 300;
    var_6 = _func_0064( var_1["axis"][0]._id_002F ) * var_2;
    var_7 = _func_0065( var_1["axis"][0]._id_002F ) * 3200;
    var_8 = _func_0065( var_1["axis"][0]._id_002F ) * -3200;
    var_9 = var_1["axis"][0]._id_01A8 + var_5 + var_6 + var_7;
    var_10 = var_1["axis"][0]._id_01A8 + var_5 + var_6 + var_8;
    var_11 = _func_00E4( self, var_9, var_1["axis"][0]._id_002F, "pavelow_mp", "vehicle_pavelow" );
    level._id_0A29 = var_11;
    level._id_0A29._id_26A1 = [];
    level._id_0A29._id_1610 = 0;
    var_11 _meth_8187( 50, 15 );
    var_11 _meth_81A4( var_1["axis"][0]._id_01A8 + ( 0, 0, var_3 / 2 ), 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8196( 0, 1, 1 );
    var_11 _meth_81A4( var_1["axis"][0]._id_01A8 + ( 0, 0, var_3 / 6 ), 1 );
    var_11 waittill( "goal" );
    level._id_0A29._id_1610 = 1;
    var_12 = level._id_0A29._id_26A1;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];
        var_13 _meth_8011();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    wait 2;
    var_11 _meth_8196( 60, 40, 40, 0.3 );
    var_11 _meth_81A4( var_1["axis"][0]._id_01A8 + ( 0, 0, var_3 ), 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8187( 80, 60 );
    var_11 _meth_81A4( var_9 + ( 0, 0, var_4 ) + var_7 * 2, 1 );
    var_11 waittill( "goal" );
    var_11 _meth_8187( 120, 120 );
    var_11 _meth_81A4( var_9 + ( 0, 0, var_4 ) + var_7 * 2 + var_5 * -20, 1 );
    var_11 waittill( "goal" );
    var_11 _meth_802B();
}

_id_1516()
{
    var_0 = _id_1D31();
    var_1 = 1;

    for ( var_2 = 0; var_2 < 5; var_2++ )
    {
        var_3 = var_0 + ( _func_003D( 100, 600 ) * var_1, _func_003D( 100, 600 ) * var_1, 0 );
        var_4 = _func_0030( var_3 + ( 0, 0, 500 ), var_3 - ( 0, 0, 500 ), 0 );

        if ( _func_0012( var_4["position"] ) )
        {
            _func_007E( level._id_27A8["tracer"], var_3 );
            thread _id_0454::_id_2F38( "fast_artillery_round", var_3 );
            wait( _func_003E( 0.5, 1.5 ) );
            _func_007E( level._id_27A8["explosion"], var_3 );
            _func_00AA( "grenade_rumble", var_3 );
            _func_008F( 1.0, 0.6, var_3, 2000 );
            thread _id_0454::_id_2F38( "exp_suitcase_bomb_main", var_3 );
            _func_0086( var_3 + ( 0, 0, 30 ), 250, 125, 2 );
            var_1 *= -1;
        }
    }
}

_id_156D()
{
    var_0 = _id_1D31();
    var_1 = 1;

    for ( var_2 = 0; var_2 < 3; var_2++ )
    {
        var_3 = var_0 + ( _func_003D( 100, 600 ) * var_1, _func_003D( 100, 600 ) * var_1, 0 );
        _func_007E( level._id_27A8["smoke"], var_3 );
        var_1 *= -1;
        wait 2;
    }
}

_id_14A0()
{
    level endon( "game_ended" );
    var_0 = 1;
    var_1 = _id_1D31();

    for ( var_2 = 0; var_2 < 3; var_2++ )
    {
        var_3 = var_1 + ( _func_003D( 100, 600 ) * var_0, _func_003D( 100, 600 ) * var_0, 0 );
        var_4 = _func_0030( var_3 + ( 0, 0, 500 ), var_3 - ( 0, 0, 500 ), 0 );

        if ( _func_0012( var_4["position"] ) )
        {
            thread _id_14A1( var_4["position"] );
            var_0 *= -1;
            wait( _func_003D( 2, 4 ) );
        }
    }
}

_id_14A1( var_0 )
{
    var_1 = _func_003B( level._id_3A73.size - 1 );
    var_2 = level._id_3A73[var_1]._id_01A8 * ( 1, 1, 0 );
    var_3 = 8000;
    var_4 = 8000;
    var_5 = _func_00DF( "airstrikeheight", "targetname" );
    var_6 = ( 0, 0, var_5._id_01A8[2] + _func_003D( -100, 600 ) );
    var_7 = _func_0066( ( 0, _func_003B( 45 ), 0 ) );
    var_8 = var_2 + var_6 + var_7 * var_3 * -1;
    var_9 = var_2 + var_6 + var_7 * var_4;
    var_10 = var_8 + ( _func_003D( 400, 500 ), _func_003D( 400, 500 ), _func_003D( 200, 300 ) );
    var_11 = var_9 + ( _func_003D( 400, 500 ), _func_003D( 400, 500 ), _func_003D( 200, 300 ) );
    var_12 = _func_00E2( self, "script_model", var_8 );
    var_13 = _func_00E2( self, "script_model", var_10 );

    if ( _id_0362::_id_0F7C() )
    {
        var_12 _meth_802C( "vehicle_av8b_harrier_jet_mp" );
        var_13 _meth_802C( "vehicle_av8b_harrier_jet_mp" );
    }
    else
    {
        var_12 _meth_802C( "vehicle_av8b_harrier_jet_opfor_mp" );
        var_13 _meth_802C( "vehicle_av8b_harrier_jet_opfor_mp" );
    }

    var_12._id_002F = _func_0060( var_9 - var_8 );
    var_12 _meth_82DE( "veh_mig29_dist_loop" );
    var_12 thread _id_2F2F();
    var_13._id_002F = _func_0060( var_9 - var_10 );
    var_13 _meth_82DE( "veh_mig29_dist_loop" );
    var_13 thread _id_2F2F();
    var_14 = _func_0055( var_8, var_9 );
    var_12 _meth_8165( var_9 * 2, var_14 / 2000, 0, 0 );
    wait( _func_003E( 0.25, 0.5 ) );
    var_13 _meth_8165( var_11 * 2, var_14 / 2000, 0, 0 );
    wait( var_14 / 2000 );
    var_12 _meth_802B();
    var_13 _meth_802B();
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
}

_id_1561()
{
    var_0 = _id_1D31();
    var_1 = _func_0030( var_0 + ( 0, 0, 500 ), var_0 - ( 0, 0, 500 ), 0 );

    if ( _func_0012( var_1["position"] ) )
    {
        if ( _id_0362::_id_0F7C() )
            var_2 = "vehicle_pavelow";
        else
            var_2 = "vehicle_pavelow_opfor";

        var_3 = _func_00E4( self, var_1["position"] + ( 0, 0, 1000 ), ( 0, 0, 0 ), "pavelow_mp", var_2 );

        if ( !_func_0012( var_3 ) )
            return;

        var_3._id_0278 = self._id_01BC["team"];
        var_3._id_208B = level._id_208C[var_2];
        var_3 thread [[ level._id_267B[level._id_208C[var_2]] ]]();
        var_3._id_44F7 = ( 0, 0, var_3 _meth_806E( "tag_origin" )[2] - var_3 _meth_806E( "tag_ground" )[2] );
        wait 1;
        _func_007F( level._id_0ECE["damage"]["on_fire"], var_3, "tag_engine_left" );
        var_3 thread _id_04AE::_id_2022();
    }
}

_id_155E()
{
    var_0 = _id_1DFB();

    if ( _func_0012( var_0 ) )
    {
        var_1 = 200;
        var_2 = 200;
        var_3 = 1000;
        var_4 = _func_0066( var_0["allies"][0]._id_002F ) * 300;
        var_5 = _func_0064( var_0["allies"][0]._id_002F ) * var_1;
        var_6 = var_0["allies"][0]._id_01A8 + var_4 + var_5;
        var_7 = _func_00E4( self, var_6, var_0["allies"][0]._id_002F, "osprey_minigun_mp", "vehicle_v22_osprey_body_mp" );
        var_8 = _func_0066( var_0["axis"][0]._id_002F ) * 300;
        var_9 = _func_0064( var_0["axis"][0]._id_002F ) * var_1;
        var_10 = var_0["axis"][0]._id_01A8 + var_8 + var_9;
        var_11 = _func_00E4( self, var_10, var_0["axis"][0]._id_002F, "osprey_minigun_mp", "vehicle_v22_osprey_body_mp" );
        var_7 thread _id_04AC::_id_0755();
        var_11 thread _id_04AC::_id_0755();
        var_7 thread _id_04AC::_id_0752();
        var_11 thread _id_04AC::_id_0752();
        var_7 _meth_8187( 20, 10 );
        var_7 _meth_8196( 3, 3, 3, 0.3 );
        var_7 _meth_81A4( var_6 + ( 0, 0, var_2 ), 1 );
        var_11 _meth_8187( 20, 10 );
        var_11 _meth_8196( 3, 3, 3, 0.3 );
        var_11 _meth_81A4( var_10 + ( 0, 0, var_2 ), 1 );
        var_7 waittill( "goal" );
        var_7 thread _id_04AC::_id_0753();
        var_11 thread _id_04AC::_id_0753();
        wait 2;
        var_7 _meth_8187( 80, 60 );
        var_7 _meth_8196( 30, 15, 15, 0.3 );
        var_7 _meth_81A4( var_6 + ( 0, 0, var_3 ), 1 );
        var_11 _meth_8187( 80, 60 );
        var_11 _meth_8196( 30, 15, 15, 0.3 );
        var_11 _meth_81A4( var_10 + ( 0, 0, var_3 ), 1 );
        var_7 waittill( "goal" );
        var_7 thread _id_04AC::_id_0754();
        var_11 thread _id_04AC::_id_0754();
        var_7 _meth_8187( 120, 120 );
        var_7 _meth_8196( 100, 100, 40, 0.3 );
        var_7 _meth_81A4( var_6 + ( 0, 0, var_3 ) + var_4 * -20, 1 );
        var_11 _meth_8187( 120, 120 );
        var_11 _meth_8196( 100, 100, 40, 0.3 );
        var_11 _meth_81A4( var_10 + ( 0, 0, var_3 ) + var_8 * -20, 1 );
        var_7 waittill( "goal" );
        var_7 _meth_802B();
        var_11 _meth_802B();
    }
}
