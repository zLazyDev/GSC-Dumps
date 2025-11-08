
_id_21FD()
{
    _id_0362::_id_0908( _func_00E0( "com_wall_fan_blade_rotate_slow", "targetname" ), ::_id_1879, "veryslow" );
    _id_0362::_id_0908( _func_00E0( "com_wall_fan_blade_rotate", "targetname" ), ::_id_1879, "slow" );
    _id_0362::_id_0908( _func_00E0( "com_wall_fan_blade_rotate_fast", "targetname" ), ::_id_1879, "fast" );
    var_0 = [];
    var_0["trigger_multiple_dyn_metal_detector"] = ::_id_2882;
    var_0["trigger_multiple_dyn_creaky_board"] = ::_id_10A7;
    var_0["trigger_multiple_dyn_photo_copier"] = ::_id_2D7D;
    var_0["trigger_multiple_dyn_copier_no_light"] = ::_id_2D81;
    var_0["trigger_radius_motion_light"] = ::_id_2999;
    var_0["trigger_radius_dyn_motion_dlight"] = ::_id_2CBD;
    var_0["trigger_multiple_dog_bark"] = ::_id_14D0;
    var_0["trigger_radius_bird_startle"] = ::_id_0B0D;
    var_0["trigger_multiple_dyn_motion_light"] = ::_id_2999;
    var_0["trigger_multiple_dyn_door"] = ::_id_3ECA;
    _id_2E4D();
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = _func_00E0( var_4, "classname" );
        _id_0362::_id_0908( var_3, ::_id_3F1B );
        _id_0362::_id_0908( var_3, var_2 );
    }

    __asm_var_clear( 3 )
    _id_0362::_id_0908( _func_00E0( "vending_machine", "targetname" ), ::_id_4279 );
    _id_0362::_id_0908( _func_00E0( "toggle", "targetname" ), ::_id_4148 );
    level thread _id_2C54();
    var_5 = _func_00DF( "civilian_jet_origin", "targetname" );

    if ( _func_0012( var_5 ) )
        var_5 thread _id_0EE0();

    thread _id_2310();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connecting", var_0 );
        var_0 thread _id_29C6();
    }
}

_id_2E4D()
{
    if ( _id_0362::_id_2447() )
    {
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            var_1._id_3E3C = [];
            var_1 thread _id_29C6();
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_070B()
{
    self._id_3E3C = [];
    thread _id_29C6();
}

_id_0EE0()
{
    level endon( "game_ended" );
    _id_24B6();
    level waittill( "prematch_over" );

    for (;;)
    {
        thread _id_24BA();
        self waittill( "start_flyby" );
        thread _id_24B4();
        self waittill( "flyby_done" );
        _id_24B9();
    }
}

_id_24B6()
{
    self._id_24B7 = _func_00E0( self._id_0275, "targetname" );
    self._id_24B5 = _func_00DF( "civilian_jet_flyto", "targetname" );
    self._id_1746 = _func_00E0( "engine_fx", "targetname" );
    self._id_196D = _func_00E0( "flash_fx", "targetname" );
    self._id_24AE = _func_007D( "fx/fire/jet_afterburner" );
    self._id_24B1 = _func_007D( "fx/misc/aircraft_light_wingtip_red" );
    self._id_24B0 = _func_007D( "fx/misc/aircraft_light_wingtip_green" );
    self._id_24AF = _func_007D( "fx/misc/aircraft_light_red_blink" );
    level._id_0EE4 = undefined;
    var_0 = _func_005F( self._id_01A8 - self._id_24B5._id_01A8 ) * 20000;
    self._id_24B5._id_01A8 -= var_0;
    self._id_01A8 += var_0;
    var_1 = self._id_24B7;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2._id_01A8 += var_0;
        var_2._id_2BDB = var_2._id_01A8;
        var_2 _meth_82E8();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = self._id_1746;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        var_5._id_01A8 += var_0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_7 = self._id_196D;

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];
        var_8._id_01A8 += var_0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_10 = self._id_01A8;
    var_11 = self._id_24B5._id_01A8;
    self._id_24B3 = var_11 - var_10;
    var_12 = 2000;
    var_13 = _func_0047( _func_0055( var_10, var_11 ) );
    self._id_24B2 = var_13 / var_12;
}

_id_24B9()
{
    var_0 = self._id_24B7;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1._id_01A8 = var_1._id_2BDB;
        var_1 _meth_82E8();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_24BA()
{
    level endon( "game_ended" );
    var_0 = _id_1E34();
    var_1 = _func_0049( 10, var_0 );
    var_1 = _func_0048( var_1, 100 );

    if ( _func_001C( "jet_flyby_timer" ) != "" )
        level._id_0EE5 = 5 + _func_001D( "jet_flyby_timer" );
    else
        level._id_0EE5 = ( 0.25 + _func_003E( 0.3, 0.7 ) ) * 60 * var_1;

    wait( level._id_0EE5 );

    while ( _func_0012( level._id_075E ) || _func_0012( level._id_05DB ) || _func_0012( level._id_0ECD ) || _func_0012( level._id_316A ) )
        wait 0.05;

    self notify( "start_flyby" );
    level._id_0EE4 = 1;
    self waittill( "flyby_done" );
    level._id_0EE4 = undefined;
}

_id_1E34()
{
    if ( _id_0362::_id_2447() )
        return 10.0;

    if ( _func_0012( game["status"] ) && game["status"] == "overtime" )
        return 1.0;
    else
        return _id_1E54( "timelimit" );
}

_id_1E54( var_0 )
{
    var_0 = "scr_" + level._id_1AD1 + "_" + var_0;

    if ( _func_0012( level._id_2CD3 ) && _func_0012( level._id_2CD3[var_0] ) )
        return level._id_2CD3[var_0];

    return level._id_4407[var_0]._id_41BA;
}

_id_24B4()
{
    var_0 = self._id_24B7;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 _meth_82E7();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_3 = [];
    var_4 = [];
    var_5 = self._id_1746;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];
        var_7 = _func_002D( "script_model", var_6._id_01A8 );
        var_7 _meth_802C( "tag_origin" );
        var_7._id_002F = var_6._id_002F;
        var_3[var_3.size] = var_7;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_9 = self._id_196D;

    for ( var_12 = _func_00B7( var_9 ); _func_0012( var_12 ); var_12 = _func_00B8( var_9, var_12 ) )
    {
        var_10 = var_9[var_12];
        var_11 = _func_002D( "script_model", var_10._id_01A8 );
        var_11 _meth_802C( "tag_origin" );
        var_11._id_0067 = var_10._id_01F4;
        var_11._id_002F = var_10._id_002F;
        var_4[var_4.size] = var_11;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    thread _id_24B8( self._id_24B7[0], level._id_2797 );
    wait 0.05;
    var_13 = var_3;

    for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
    {
        var_7 = var_13[var_14];
        _func_007F( self._id_24AE, var_7, "tag_origin" );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_15 = var_4;

    for ( var_16 = _func_00B7( var_15 ); _func_0012( var_16 ); var_16 = _func_00B8( var_15, var_16 ) )
    {
        var_11 = var_15[var_16];

        if ( _func_0012( var_11._id_0067 ) && var_11._id_0067 == "blink" )
        {
            _func_007F( self._id_24AF, var_11, "tag_origin" );
            continue;
        }

        if ( _func_0012( var_11._id_0067 ) && var_11._id_0067 == "red" )
        {
            _func_007F( self._id_24B1, var_11, "tag_origin" );
            continue;
        }

        _func_007F( self._id_24B0, var_11, "tag_origin" );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_17 = self._id_24B7;

    for ( var_18 = _func_00B7( var_17 ); _func_0012( var_18 ); var_18 = _func_00B8( var_17, var_18 ) )
    {
        var_1 = var_17[var_18];
        var_1 _meth_8165( var_1._id_01A8 + self._id_24B3, self._id_24B2 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_19 = var_3;

    for ( var_20 = _func_00B7( var_19 ); _func_0012( var_20 ); var_20 = _func_00B8( var_19, var_20 ) )
    {
        var_7 = var_19[var_20];
        var_7 _meth_8165( var_7._id_01A8 + self._id_24B3, self._id_24B2 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_21 = var_4;

    for ( var_22 = _func_00B7( var_21 ); _func_0012( var_22 ); var_22 = _func_00B8( var_21, var_22 ) )
    {
        var_11 = var_21[var_22];
        var_11 _meth_8165( var_11._id_01A8 + self._id_24B3, self._id_24B2 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    wait( self._id_24B2 + 1 );
    var_23 = var_3;

    for ( var_24 = _func_00B7( var_23 ); _func_0012( var_24 ); var_24 = _func_00B8( var_23, var_24 ) )
    {
        var_7 = var_23[var_24];
        var_7 _meth_802B();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_25 = var_4;

    for ( var_26 = _func_00B7( var_25 ); _func_0012( var_26 ); var_26 = _func_00B8( var_25, var_26 ) )
    {
        var_11 = var_25[var_26];
        var_11 _meth_802B();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    self notify( "flyby_done" );
}

_id_24B8( var_0, var_1 )
{
    var_0 thread _id_2F36( "veh_mig29_dist_loop" );

    while ( !_id_3D6C( var_0, var_1 ) )
        wait 0.05;

    var_0 thread _id_2F36( "veh_mig29_close_loop" );

    while ( _id_3D6D( var_0, var_1 ) )
        wait 0.05;

    wait 0.5;
    var_0 thread _id_2F35( "veh_mig29_sonic_boom" );

    while ( _id_3D6C( var_0, var_1 ) )
        wait 0.05;

    var_0 notify( "stop soundveh_mig29_close_loop" );
    self waittill( "flyby_done" );
    var_0 notify( "stop soundveh_mig29_dist_loop" );
}

_id_2F35( var_0, var_1, var_2 )
{
    var_3 = _func_002D( "script_origin", ( 0, 0, 1 ) );
    var_3 _meth_82E8();

    if ( !_func_0012( var_1 ) )
        var_1 = self._id_01A8;

    var_3._id_01A8 = var_1;

    if ( _func_0012( var_2 ) && var_2 )
        var_3 _meth_82DD( var_0 );
    else
        var_3 _meth_82D3( var_0 );

    wait 10.0;
    var_3 _meth_802B();
}

_id_2F36( var_0, var_1 )
{
    var_2 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_2 _meth_82E8();
    var_2 endon( "death" );
    thread _id_0362::_id_1311( var_2 );

    if ( _func_0012( var_1 ) )
    {
        var_2._id_01A8 = self._id_01A8 + var_1;
        var_2._id_002F = self._id_002F;
        var_2 _meth_800F( self );
    }
    else
    {
        var_2._id_01A8 = self._id_01A8;
        var_2._id_002F = self._id_002F;
        var_2 _meth_800F( self );
    }

    var_2 _meth_82DE( var_0 );
    self waittill( "stop sound" + var_0 );
    var_2 _meth_8026( var_0 );
    var_2 _meth_802B();
}

_id_3D6D( var_0, var_1 )
{
    var_2 = _func_0066( _id_0362::_id_1986( var_0._id_002F ) );
    var_3 = _func_005F( _id_0362::_id_1987( var_1 ) - var_0._id_01A8 );
    var_4 = _func_005D( var_2, var_3 );

    if ( var_4 > 0 )
        return 1;
    else
        return 0;
}

_id_3D6C( var_0, var_1 )
{
    var_2 = _id_3D6D( var_0, var_1 );

    if ( var_2 )
        var_3 = 1;
    else
        var_3 = -1;

    var_4 = _id_0362::_id_1987( var_0._id_01A8 );
    var_5 = var_4 + _func_0066( _id_0362::_id_1986( var_0._id_002F ) ) * ( var_3 * 100000 );
    var_6 = _func_0054( var_4, var_5, var_1 );
    var_7 = _func_0055( var_4, var_6 );

    if ( var_7 < 3000 )
        return 1;
    else
        return 0;
}

_id_4279()
{
    level endon( "game_ended" );
    self endon( "death" );
    self _meth_803D( "HINT_ACTIVATE" );
    self._id_42D3 = _func_00DF( self._id_0275, "targetname" );
    var_0 = _func_00DF( self._id_42D3._id_0275, "targetname" );
    var_1 = _func_00DF( var_0._id_0275, "targetname" );
    var_2 = _func_00DF( var_1._id_0275, "targetname" );
    self._id_42D1 = var_2._id_01A8;
    var_3 = _func_00DF( var_2._id_0275, "targetname" );
    self._id_42D2 = var_3._id_01A8;

    if ( _func_0012( var_3._id_0275 ) )
        self._id_42D0 = _func_00DF( var_3._id_0275, "targetname" )._id_01A8;

    self._id_42D3 _meth_8177( 1 );
    self._id_42D4 = self._id_42D3._id_0182;
    self._id_42CF = self._id_42D3._id_01F4;
    self._id_42D5 = var_0._id_0182;
    self._id_42D7 = var_0._id_01A8;
    self._id_42D6 = var_0._id_002F;
    self._id_42D9 = var_1._id_01A8;
    self._id_42D8 = var_1._id_002F;
    _func_0074( self._id_42CF );
    var_0 _meth_802B();
    var_1 _meth_802B();
    var_2 _meth_802B();
    var_3 _meth_802B();
    self._id_397F = [];
    self._id_3982 = 12;
    self._id_3983 = undefined;
    self._id_211F = 400;
    thread _id_427A( self._id_42D3 );
    self _meth_82DE( "vending_machine_hum" );

    for (;;)
    {
        self waittill( "trigger", var_4 );
        self _meth_82D3( "vending_machine_button_press" );

        if ( !self._id_3982 )
            continue;

        if ( _func_0012( self._id_3983 ) )
            _id_3981();

        _id_3980( _id_3A0D() );
        wait 0.05;
    }
}

_id_427A( var_0 )
{
    level endon( "game_ended" );
    var_1 = "mod_grenade mod_projectile mod_explosive mod_grenade_splash mod_projectile_splash splash";
    var_2 = _func_007D( "fx/explosions/tv_explosion" );

    for (;;)
    {
        var_3 = undefined;
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_0 waittill( "damage", var_3, var_4, var_5, var_6, var_7 );

        if ( _func_0012( var_7 ) )
        {
            if ( _func_006C( var_1, _func_006F( var_7 ) ) )
                var_3 *= 3;

            self._id_211F -= var_3;

            if ( self._id_211F > 0 )
                continue;

            self notify( "death" );
            self._id_01A8 += ( 0, 0, 10000 );

            if ( !_func_0012( self._id_42D0 ) )
                var_8 = self._id_42D3._id_01A8 + ( 37, -31, 52 );
            else
                var_8 = self._id_42D0;

            _func_007E( var_2, var_8 );
            self._id_42D3 _meth_802C( self._id_42CF );

            while ( self._id_3982 > 0 )
            {
                if ( _func_0012( self._id_3983 ) )
                    _id_3981();

                _id_3980( _id_3A0D() );
                wait 0.05;
            }

            self _meth_8026( "vending_machine_hum" );
            return;
        }
    }
}

_id_3A0D()
{
    var_0 = _func_002D( "script_model", self._id_42D7 );
    var_0 _meth_802C( self._id_42D5 );
    var_0._id_01A8 = self._id_42D7;
    var_0._id_002F = self._id_42D6;
    return var_0;
}

_id_3980( var_0 )
{
    var_0 _meth_8165( self._id_42D9, 0.2 );
    var_0 _meth_82D3( "vending_machine_soda_drop" );
    wait 0.2;
    self._id_3983 = var_0;
    self._id_3982--;
}

_id_3981()
{
    self endon( "death" );

    if ( _func_0012( self._id_3983._id_165D ) && self._id_3983._id_165D == 1 )
        return;

    var_0 = 1;
    var_1 = var_0 * -999;
    var_2 = _func_0045( 40000 );
    var_3 = ( _func_0045( var_2 / 2 ), _func_0045( var_2 / 2 ), 0 ) - ( _func_003B( var_2 ), _func_003B( var_2 ), 0 );
    var_4 = _func_005F( self._id_42D2 - self._id_42D1 + var_3 );
    var_5 = var_4 * _func_003E( var_1, var_0 );
    self._id_3983 _meth_8179( self._id_42D1, var_5 );
    self._id_3983._id_165D = 1;
}

_id_1A02()
{
    level endon( "game_ended" );
    var_0 = "briefcase_bomb_mp";
    _func_0076( var_0 );

    for (;;)
    {
        self waittill( "trigger_enter", var_1 );

        if ( !var_1 _meth_80F6( var_0 ) )
        {
            var_1 _meth_82D3( "freefall_death" );
            var_1 _meth_80F0( var_0 );
            var_1 _meth_812D( var_0, 0 );
            var_1 _meth_812C( var_0, 0 );
            var_1 _meth_80F7( var_0 );
        }
    }
}

_id_2882()
{
    level endon( "game_ended" );
    var_0 = _func_00DF( self._id_0275, "targetname" );
    var_0 _meth_807D();
    var_1 = _func_00DF( var_0._id_0275, "targetname" );
    var_2 = _func_00DF( var_1._id_0275, "targetname" );
    var_3 = _func_00DF( var_2._id_0275, "targetname" );
    var_4 = _func_00DF( var_3._id_0275, "targetname" );
    var_5 = [];
    var_6 = _func_0048( var_1._id_01A8[0], var_2._id_01A8[0] );
    var_5[0] = var_6;
    var_7 = _func_0049( var_1._id_01A8[0], var_2._id_01A8[0] );
    var_5[1] = var_7;
    var_8 = _func_0048( var_1._id_01A8[1], var_2._id_01A8[1] );
    var_5[2] = var_8;
    var_9 = _func_0049( var_1._id_01A8[1], var_2._id_01A8[1] );
    var_5[3] = var_9;
    var_10 = _func_0048( var_1._id_01A8[2], var_2._id_01A8[2] );
    var_5[4] = var_10;
    var_11 = _func_0049( var_1._id_01A8[2], var_2._id_01A8[2] );
    var_5[5] = var_11;
    var_1 _meth_802B();
    var_2 _meth_802B();

    if ( !_id_0362::_id_2447() )
        self._id_076D = 7;
    else
        self._id_076D = 2;

    self._id_076E = 0;
    self._id_076C = 0;
    self._id_3E1A = 0;
    thread _id_2883( var_0 );
    thread _id_2884();
    thread _id_2885( var_5, "weapon_claymore", "weapon_c4" );
    var_12 = ( var_3._id_01A8[0], var_3._id_01A8[1], var_11 );
    var_13 = ( var_4._id_01A8[0], var_4._id_01A8[1], var_11 );
    var_14 = _func_007D( "fx/props/metal_detector_light" );

    for (;;)
    {
        _id_0362::_id_435E( "dmg_triggered", "touch_triggered", "weapon_triggered" );
        thread _id_2F34( "alarm_metal_detector", var_14, var_12, var_13 );
    }
}

_id_2F34( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );

    if ( !self._id_076E )
    {
        self._id_076E = 1;
        thread _id_08AA();

        if ( !self._id_076C )
            self _meth_82D3( var_0 );

        _func_007E( var_1, var_2 );
        _func_007E( var_1, var_3 );
        wait( self._id_076D );
        self._id_076E = 0;
    }
}

_id_08AA()
{
    level endon( "game_ended" );

    if ( !self._id_3E1A )
        return;

    var_0 = self._id_076D + 0.15;

    if ( self._id_3E1A )
        self._id_3E1A--;
    else
        self._id_076C = 1;

    var_1 = _func_0020();
    var_2 = 7;

    if ( _id_0362::_id_2447() )
        var_2 = 2;

    _id_4363( "dmg_triggered", "touch_triggered", "weapon_triggered", var_2 + 2 );
    var_3 = _func_0020() - var_1;

    if ( var_3 > var_2 * 1000 + 1150 )
    {
        self._id_076C = 0;
        self._id_3E1A = 0;
    }
}

_id_4363( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );
    self endon( var_0 );
    self endon( var_1 );
    self endon( var_2 );
    wait( var_3 );
}

_id_2885( var_0, var_1, var_2 )
{
    level endon( "game_ended" );

    for (;;)
    {
        _id_43A1();
        var_3 = _func_00E0( "grenade", "classname" );
        var_4 = var_3;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( _func_0012( var_5._id_0182 ) && ( var_5._id_0182 == var_1 || var_5._id_0182 == var_2 ) )
            {
                if ( _id_23E7( var_5, var_0 ) )
                    thread _id_4478( var_5, var_0 );
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_43A1()
{
    level endon( "game_ended" );
    self endon( "dmg_triggered" );
    self waittill( "touch_triggered" );
}

_id_4478( var_0, var_1 )
{
    var_0 endon( "death" );

    while ( _id_23E7( var_0, var_1 ) )
    {
        self notify( "weapon_triggered" );
        wait( self._id_076D );
    }
}

_id_23E7( var_0, var_1 )
{
    var_2 = var_1[0];
    var_3 = var_1[1];
    var_4 = var_1[2];
    var_5 = var_1[3];
    var_6 = var_1[4];
    var_7 = var_1[5];
    var_8 = var_0._id_01A8[0];
    var_9 = var_0._id_01A8[1];
    var_10 = var_0._id_01A8[2];

    if ( _id_23E8( var_8, var_2, var_3 ) )
    {
        if ( _id_23E8( var_9, var_4, var_5 ) )
        {
            if ( _id_23E8( var_10, var_6, var_7 ) )
                return 1;
        }
    }

    return 0;
}

_id_23E8( var_0, var_1, var_2 )
{
    if ( var_0 > var_1 && var_0 < var_2 )
        return 1;

    return 0;
}

_id_2883( var_0 )
{
    level endon( "game_ended" );

    for (;;)
    {
        var_0 waittill( "damage", var_1, var_2, var_3, var_4, var_5 );

        if ( _func_0012( var_5 ) && _id_076F( var_5 ) )
            self notify( "dmg_triggered" );
    }
}

_id_2884()
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "trigger_enter" );

        while ( _id_08B0( self ) )
        {
            self notify( "touch_triggered" );
            wait( self._id_076D );
        }
    }
}

_id_076F( var_0 )
{
    var_1 = "mod_melee melee mod_grenade mod_projectile mod_explosive mod_impact";
    var_2 = _func_0070( var_1, " " );
    var_3 = var_2;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_006F( var_4 ) == _func_006F( var_0 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_10A7()
{
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "trigger_enter", var_0 );
        var_0 thread _id_1491( self );
    }
}

_id_1491( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    self _meth_82D3( "step_walk_plr_woodcreak_on" );

    for (;;)
    {
        self waittill( "trigger_leave", var_1 );

        if ( var_0 != var_1 )
            continue;

        self _meth_82D3( "step_walk_plr_woodcreak_off" );
        return;
    }
}

_id_2999()
{
    level endon( "game_ended" );
    self._id_29F0 = 1;
    self._id_268A = 0;
    var_0 = _func_00E0( self._id_0275, "targetname" );
    _id_0362::_id_2AD9( [ "com_two_light_fixture_off", "com_two_light_fixture_on" ], ::_func_0074 );
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_2._id_2683 = [];
        var_3 = _func_00DF( var_2._id_0275, "targetname" );

        if ( !_func_0012( var_3._id_0275 ) )
            continue;

        var_2._id_2683 = _func_00E0( var_3._id_0275, "targetname" );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    for (;;)
    {
        self waittill( "trigger_enter" );

        while ( _id_08B0( self ) )
        {
            var_5 = 0;
            var_6 = self._id_3E3B;

            for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
            {
                var_7 = var_6[var_8];

                if ( _func_0012( var_7._id_148B ) && var_7._id_148B > 5.0 )
                    var_5 = 1;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_5 )
            {
                if ( !self._id_268A )
                {
                    self._id_268A = 1;
                    var_0[0] _meth_82D3( "switch_auto_lights_on" );
                    var_9 = var_0;

                    for ( var_13 = _func_00B7( var_9 ); _func_0012( var_13 ); var_13 = _func_00B8( var_9, var_13 ) )
                    {
                        var_2 = var_9[var_13];
                        var_2 _meth_808B( 1.0 );

                        if ( _func_0012( var_2._id_2683 ) )
                        {
                            var_10 = var_2._id_2683;

                            for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
                            {
                                var_11 = var_10[var_12];
                                var_11 _meth_802C( "com_two_light_fixture_on" );
                            }

                            __asm_var_clear( 2 )
                            __asm_var_clear( 0 )
                        }
                    }

                    __asm_var_clear( 1 )
                    __asm_var_clear( 0 )
                }

                thread _id_299A( var_0, 10.0 );
            }

            wait 0.05;
        }
    }
}

_id_299A( var_0, var_1 )
{
    self notify( "motion_light_timeout" );
    self endon( "motion_light_timeout" );
    wait( var_1 );
    var_2 = var_0;

    for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
    {
        var_3 = var_2[var_7];
        var_3 _meth_808B( 0 );

        if ( _func_0012( var_3._id_2683 ) )
        {
            var_4 = var_3._id_2683;

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];
                var_5 _meth_802C( "com_two_light_fixture_off" );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_0[0] _meth_82D3( "switch_auto_lights_off" );
    self._id_268A = 0;
}

_id_2CBD()
{
    if ( !_func_0012( level._id_2CBF ) )
        level._id_2CBF = _func_007D( "fx/misc/outdoor_motion_light" );

    level endon( "game_ended" );
    self._id_29F0 = 1;
    self._id_268A = 0;
    var_0 = _func_00DF( self._id_0275, "targetname" );
    var_1 = _func_00E0( var_0._id_0275, "targetname" );
    _id_0362::_id_2AD9( [ "com_two_light_fixture_off", "com_two_light_fixture_on" ], ::_func_0074 );

    for (;;)
    {
        self waittill( "trigger_enter" );

        while ( _id_08B0( self ) )
        {
            var_2 = 0;
            var_3 = self._id_3E3B;

            for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            {
                var_4 = var_3[var_5];

                if ( _func_0012( var_4._id_148B ) && var_4._id_148B > 5.0 )
                    var_2 = 1;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_2 )
            {
                if ( !self._id_268A )
                {
                    self._id_268A = 1;
                    var_0 _meth_82D3( "switch_auto_lights_on" );
                    var_0 _meth_802C( "com_two_light_fixture_on" );
                    var_6 = var_1;

                    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
                    {
                        var_7 = var_6[var_8];
                        var_7._id_267A = _func_002D( "script_model", var_7._id_01A8 );
                        var_7._id_267A _meth_802C( "tag_origin" );
                        _func_007F( level._id_2CBF, var_7._id_267A, "tag_origin" );
                    }

                    __asm_var_clear( 2 )
                    __asm_var_clear( 0 )
                }

                thread _id_2CBE( var_0, var_1, 10.0 );
            }

            wait 0.05;
        }
    }
}

_id_2CBE( var_0, var_1, var_2 )
{
    self notify( "motion_light_timeout" );
    self endon( "motion_light_timeout" );
    wait( var_2 );
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_4._id_267A _meth_802B();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_0 _meth_82D3( "switch_auto_lights_off" );
    var_0 _meth_802C( "com_two_light_fixture_off" );
    self._id_268A = 0;
}

_id_14D0()
{
    level endon( "game_ended" );
    self._id_29F0 = 1;
    var_0 = _func_00DF( self._id_0275, "targetname" );

    for (;;)
    {
        self waittill( "trigger_enter", var_1 );

        while ( _id_08B0( self ) )
        {
            var_2 = 0;
            var_3 = self._id_3E3B;

            for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            {
                var_4 = var_3[var_5];

                if ( _func_0012( var_4._id_148B ) && var_4._id_148B > var_2 )
                    var_2 = var_4._id_148B;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_2 > 6.0 )
            {
                var_0 _meth_82D3( "dyn_anml_dog_bark" );
                wait( _func_003E( 16 / var_2, 16 / var_2 + _func_003C( 1.0 ) ) );
                continue;
            }

            wait 0.05;
        }
    }
}

_id_3ECA()
{
    var_0 = _func_00DF( self._id_0275, "targetname" );
    self._id_1554 = var_0;
    self._id_1552 = _id_1E4E( _func_005F( self _meth_82CE() - var_0 _meth_82CE() ) );
    var_0._id_0AA0 = var_0._id_002F[1];
    var_1 = 1.0;

    for (;;)
    {
        self waittill( "trigger_enter", var_2 );
        var_0 thread _id_155D( var_1, _id_1CAC( var_2 ) );

        if ( _id_08B0( self ) )
            self waittill( "trigger_empty" );

        wait 3.0;

        if ( _id_08B0( self ) )
            self waittill( "trigger_empty" );

        var_0 thread _id_1553( var_1 );
    }
}

_id_155D( var_0, var_1 )
{
    if ( var_1 )
        self _meth_816C( ( 0, self._id_0AA0 + 90, 1 ), var_0, 0.1, 0.75 );
    else
        self _meth_816C( ( 0, self._id_0AA0 - 90, 1 ), var_0, 0.1, 0.75 );

    self _meth_82D3( "door_generic_house_open" );
    wait( var_0 + 0.05 );
}

_id_1553( var_0 )
{
    self _meth_816C( ( 0, self._id_0AA0, 1 ), var_0 );
    self _meth_82D3( "door_generic_house_close" );
    wait( var_0 + 0.05 );
}

_id_1CAC( var_0 )
{
    return _func_005D( self._id_1552, _func_005F( var_0._id_01A8 - self._id_1554 _meth_82CE() ) ) > 0;
}

_id_1E4E( var_0 )
{
    return ( var_0[1], 0 - var_0[0], var_0[2] );
}

_id_4148()
{
    if ( self._id_0061 != "trigger_use_touch" )
        return;

    var_0 = _func_00E0( self._id_0275, "targetname" );
    self._id_268A = 1;
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 _meth_808B( 1.5 * self._id_268A );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        self waittill( "trigger" );
        self._id_268A = !self._id_268A;

        if ( self._id_268A )
        {
            var_4 = var_0;

            for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
            {
                var_2 = var_4[var_5];
                var_2 _meth_808B( 1.5 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            self _meth_82D3( "switch_auto_lights_on" );
            continue;
        }

        var_6 = var_0;

        for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
        {
            var_2 = var_6[var_7];
            var_2 _meth_808B( 0 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        self _meth_82D3( "switch_auto_lights_off" );
    }
}

_id_0B0D()
{

}

_id_2D7F( var_0 )
{
    self._id_101C = _id_1BCE( var_0 );
    var_1 = _func_00DF( self._id_101C._id_0275, "targetname" );
    var_2 = _func_00DF( var_1._id_0275, "targetname" );
    var_2._id_2309 = var_2 _meth_808A();
    var_2 _meth_808B( 0 );
    var_0._id_1020 = var_1;
    var_0._id_3B4F = var_1._id_01A8;
    var_0._id_014D = var_2;
    var_3 = self._id_101C._id_002F + ( 0, 90, 0 );
    var_4 = _func_0066( var_3 );
    var_0._id_16D7 = var_0._id_3B4F + var_4 * 30;
}

_id_1BCE( var_0 )
{
    if ( !_func_0012( var_0._id_0275 ) )
    {
        var_1 = _func_00E0( "destructible_toy", "targetname" );
        var_2 = var_1[0];
        var_3 = var_1;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( _func_0012( var_4._id_13C0 ) && var_4._id_13C0 == "toy_copier" )
            {
                if ( _func_0055( var_0._id_01A8, var_2._id_01A8 ) > _func_0055( var_0._id_01A8, var_4._id_01A8 ) )
                    var_2 = var_4;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        var_2 = _func_00DF( var_0._id_0275, "targetname" );
        var_2 _meth_8177( 1 );
    }

    return var_2;
}

_id_436B()
{
    self._id_101C endon( "FX_State_Change0" );
    self._id_101C endon( "death" );
    self waittill( "trigger_enter" );
}

_id_2D7D()
{
    level endon( "game_ended" );
    _id_2D7F( self );
    self._id_101C endon( "FX_State_Change0" );
    thread _id_2D82();

    for (;;)
    {
        _id_436B();
        self _meth_82D3( "mach_copier_run" );

        if ( _func_0012( self._id_1020 ) )
        {
            _id_3212( self );
            thread _id_2D7E();
            thread _id_2D80();
        }

        wait 3;
    }
}

_id_2D81()
{
    level endon( "game_ended" );
    self endon( "death" );

    if ( _id_0362::_id_1C0E() == "hamburg" )
        return;

    self._id_101C = _id_1BCE( self );
    self._id_101C endon( "FX_State_Change0" );

    for (;;)
    {
        _id_436B();
        self _meth_82D3( "mach_copier_run" );
        wait 3;
    }
}

_id_3212( var_0 )
{
    var_0._id_1020 _meth_8165( var_0._id_3B4F, 0.2 );
    var_0._id_014D _meth_808B( 0 );
}

_id_2D7E()
{
    self._id_101C notify( "bar_goes" );
    self._id_101C endon( "bar_goes" );
    self._id_101C endon( "FX_State_Change0" );
    self._id_101C endon( "death" );
    var_0 = self._id_1020;
    wait 2.0;
    var_0 _meth_8165( self._id_16D7, 1.6 );
    wait 1.8;
    var_0 _meth_8165( self._id_3B4F, 1.6 );
    wait 1.6;
    var_1 = self._id_014D;
    var_2 = 0.2;
    var_3 = var_2 / 0.05;

    for ( var_4 = 0; var_4 < var_3; var_4++ )
    {
        var_5 = var_4 * 0.05;
        var_5 /= var_2;
        var_5 = 1 - var_5 * var_1._id_2309;

        if ( var_5 > 0 )
            var_1 _meth_808B( var_5 );

        wait 0.05;
    }
}

_id_2D80()
{
    self._id_101C notify( "light_on" );
    self._id_101C endon( "light_on" );
    self._id_101C endon( "FX_State_Change0" );
    self._id_101C endon( "death" );
    var_0 = self._id_014D;
    var_1 = 0.2;
    var_2 = var_1 / 0.05;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = var_3 * 0.05;
        var_4 /= var_1;
        var_0 _meth_808B( var_4 * var_0._id_2309 );
        wait 0.05;
    }

    _id_2D83( var_0 );
}

_id_2D82()
{
    self._id_101C waittill( "FX_State_Change0" );
    self._id_101C endon( "death" );
    _id_3212( self );
}

_id_2D83( var_0 )
{
    var_0 _meth_808B( 1 );
    wait 0.05;
    var_0 _meth_808B( 0 );
    wait 0.1;
    var_0 _meth_808B( 1 );
    wait 0.05;
    var_0 _meth_808B( 0 );
    wait 0.1;
    var_0 _meth_808B( 1 );
}

_id_1879( var_0 )
{
    var_1 = 0;
    var_2 = 20000;
    var_3 = 1.0;

    if ( _func_0012( self._id_0217 ) )
        var_3 = self._id_0217;

    if ( var_0 == "slow" )
    {
        if ( _func_0012( self._id_01F4 ) && self._id_01F4 == "lockedspeed" )
            var_1 = 180;
        else
            var_1 = _func_003E( 100 * var_3, 360 * var_3 );
    }
    else if ( var_0 == "fast" )
        var_1 = _func_003E( 720 * var_3, 1000 * var_3 );
    else if ( var_0 == "veryslow" )
        var_1 = _func_003E( 1 * var_3, 2 * var_3 );
    else
    {

    }

    if ( _func_0012( self._id_01F4 ) && self._id_01F4 == "lockedspeed" )
        wait 0;
    else
        wait( _func_003E( 0, 1 ) );

    var_4 = self._id_002F;
    var_5 = _func_0065( self._id_002F ) * 100;
    var_5 = _func_005F( var_5 );

    for (;;)
    {
        var_6 = _func_0047( _func_005D( var_5, ( 1, 0, 0 ) ) );
        var_7 = _func_0047( _func_005D( var_5, ( 0, 1, 0 ) ) );
        var_8 = _func_0047( _func_005D( var_5, ( 0, 0, 1 ) ) );

        if ( var_6 > 0.9 )
            self _meth_8174( ( var_1, 0, 0 ), var_2 );
        else if ( var_7 > 0.9 )
            self _meth_8174( ( var_1, 0, 0 ), var_2 );
        else if ( var_8 > 0.9 )
            self _meth_8174( ( 0, var_1, 0 ), var_2 );
        else
            self _meth_8174( ( 0, var_1, 0 ), var_2 );

        wait( var_2 );
    }
}

_id_3F1B( var_0, var_1 )
{
    level endon( "game_ended" );
    self._id_1775 = self _meth_807B();

    for (;;)
    {
        self waittill( "trigger", var_2 );

        if ( !_func_00F1( var_2 ) && !_func_0012( var_2._id_18ED ) )
            continue;

        if ( !_func_00E5( var_2 ) )
            continue;

        if ( !_func_0012( var_2._id_3E3C[self._id_1775] ) )
            var_2 thread _id_2EFB( self, var_0, var_1 );
    }
}

_id_2EFB( var_0, var_1, var_2 )
{
    if ( !_func_00F1( self ) )
        self endon( "death" );

    if ( !_id_0362::_id_2447() )
        var_3 = self._id_1F28;
    else
        var_3 = "player" + _func_0020();

    var_0._id_3E3B[var_3] = self;

    if ( _func_0012( var_0._id_29F0 ) )
        self._id_29F1++;

    var_0 notify( "trigger_enter", self );
    self notify( "trigger_enter", var_0 );

    if ( _func_0012( var_1 ) )
        self thread [[ var_1 ]]( var_0 );

    self._id_3E3C[var_0._id_1775] = var_0;

    while ( _func_00E5( self ) && self _meth_8024( var_0 ) && ( _id_0362::_id_2447() || !level._id_1ABD ) )
        wait 0.05;

    if ( _func_0012( self ) )
    {
        self._id_3E3C[var_0._id_1775] = undefined;

        if ( _func_0012( var_0._id_29F0 ) )
            self._id_29F1--;

        self notify( "trigger_leave", var_0 );

        if ( _func_0012( var_2 ) )
            self thread [[ var_2 ]]( var_0 );
    }

    if ( !_id_0362::_id_2447() && level._id_1ABD )
        return;

    var_0._id_3E3B[var_3] = undefined;
    var_0 notify( "trigger_leave", self );

    if ( !_id_08B0( var_0 ) )
        var_0 notify( "trigger_empty" );
}

_id_29C6()
{
    if ( _func_0012( level._id_1460 ) )
        return;

    self endon( "disconnect" );

    if ( !_func_00F1( self ) )
        self endon( "death" );

    self._id_29F1 = 0;
    self._id_148B = 0;

    for (;;)
    {
        self waittill( "trigger_enter" );
        var_0 = self._id_01A8;

        while ( self._id_29F1 )
        {
            self._id_148B = _func_0055( var_0, self._id_01A8 );
            var_0 = self._id_01A8;
            wait 0.05;
        }

        self._id_148B = 0;
    }
}

_id_08B0( var_0 )
{
    return var_0._id_3E3B.size;
}

_id_2EFA( var_0, var_1 )
{
    return _func_0012( var_0._id_3E3C[var_1._id_1775] );
}

_id_2310()
{
    var_0 = _func_00E0( "interactive_tv", "targetname" );

    if ( var_0.size )
    {
        _id_0362::_id_2AD9( [ "com_tv2_d", "com_tv1_d", "com_tv1", "com_tv2", "com_tv1_testpattern", "com_tv2_testpattern" ], ::_func_0074 );
        level._id_0CD2["tv_explode"] = _func_007D( "fx/explosions/tv_explosion" );
    }

    level._id_4004 = _func_00E0( "interactive_tv_light", "targetname" );
    _id_0362::_id_0908( _func_00E0( "interactive_tv", "targetname" ), ::_id_4005 );
}

_id_4005()
{
    self _meth_8177( 1 );
    self._id_121A = undefined;
    self._id_2BB7 = undefined;
    self._id_121A = "com_tv2_d";
    self._id_2BB7 = "com_tv2";
    self._id_2C4D = "com_tv2_testpattern";

    if ( _func_006C( self._id_0182, "1" ) )
    {
        self._id_2BB7 = "com_tv1";
        self._id_2C4D = "com_tv1_testpattern";
    }

    if ( _func_0012( self._id_0275 ) )
    {
        if ( _func_0012( level._id_1436 ) )
        {
            var_0 = _func_00DF( self._id_0275, "targetname" );

            if ( _func_0012( var_0 ) )
                var_0 _meth_802B();
        }
        else
        {
            self._id_4181 = _func_00DF( self._id_0275, "targetname" );
            self._id_4181 _meth_8069();
            self._id_4181 _meth_803D( "HINT_NOICON" );
        }
    }

    var_1 = _id_0362::_id_1B04( self._id_01A8, level._id_4004, undefined, undefined, 64 );

    if ( var_1.size )
    {
        self._id_26AB = var_1[0];
        level._id_4004 = _id_0362::_id_08F4( level._id_4004, self._id_26AB );
        self._id_26AC = self._id_26AB _meth_808A();
    }

    thread _id_4003();

    if ( _func_0012( self._id_4181 ) )
        thread _id_4006();
}

_id_4006()
{
    self._id_4181 endon( "death" );

    for (;;)
    {
        wait 0.2;
        self._id_4181 waittill( "trigger" );
        self notify( "off" );

        if ( self._id_0182 == self._id_2BB7 )
        {
            self _meth_802C( self._id_2C4D );

            if ( _func_0012( self._id_26AB ) )
                self._id_26AB _meth_808B( self._id_26AC );

            continue;
        }

        self _meth_802C( self._id_2BB7 );

        if ( _func_0012( self._id_26AB ) )
            self._id_26AB _meth_808B( 0 );
    }
}

_id_4003()
{
    self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );
    self notify( "off" );

    if ( _func_0012( self._id_4181 ) )
        self._id_4181 notify( "death" );

    self _meth_802C( self._id_121A );

    if ( _func_0012( self._id_26AB ) )
        self._id_26AB _meth_808B( 0 );

    _func_007F( level._id_0CD2["tv_explode"], self, "tag_fx" );
    self _meth_82D3( "tv_shot_burst" );

    if ( _func_0012( self._id_4181 ) )
        self._id_4181 _meth_802B();
}
