
_id_21FD()
{
    _func_007B( "map_artillery_selector" );
    level._id_2C3A = _func_007D( "fx/fire/fire_smoke_trail_L" );
    level._id_075C = _func_007D( "fx/explosions/clusterbomb" );
    level._id_0760 = _func_007D( "fx/explosions/clusterbomb_no_fount" );
    level._id_075B = _func_007D( "fx/explosions/clusterbomb_exp_direct_runner" );
    level._id_2997 = _func_007D( "fx/explosions/clusterbomb_exp_direct_runner_stealth" );
    level._id_0B6C = _func_007D( "fx/explosions/wall_explosion_pm_a" );
    level._id_0741 = _func_007D( "fx/explosions/airburst" );
    level._id_1FBE = [];
    level._id_1FB8 = _func_007D( "fx/fire/jet_afterburner_harrier_damaged" );
    level._id_1FB6 = _func_007D( "fx/explosions/aerial_explosion_harrier" );
    level._id_1FB5 = _func_007D( "fx/fire/jet_afterburner_harrier" );
    level._id_1A6F = _func_007D( "fx/fire/jet_afterburner" );
    level._id_1A70 = _func_007D( "fx/smoke/jet_contrail" );
    level._id_1226["stealth_airstrike"] = 900;
    level._id_1227["stealth_airstrike"] = 750;
    level._id_1225["stealth_airstrike"] = 1;
    level._id_1228["stealth_airstrike"] = 6.0;
    level._id_1226["airstrike"] = 550;
    level._id_1227["airstrike"] = 300;
    level._id_1225["airstrike"] = 1.5;
    level._id_1228["airstrike"] = 6.0;
    level._id_1226["precision_airstrike"] = 550;
    level._id_1227["precision_airstrike"] = 300;
    level._id_1225["precision_airstrike"] = 2.0;
    level._id_1228["precision_airstrike"] = 6.0;
    level._id_1226["harrier_airstrike"] = 550;
    level._id_1227["harrier_airstrike"] = 300;
    level._id_1225["harrier_airstrike"] = 1.5;
    level._id_1228["harrier_airstrike"] = 6.0;
    level._id_0926 = [];
    level._id_252A["airstrike"] = ::_id_3F4E;
    level._id_252A["precision_airstrike"] = ::_id_3F4E;
    level._id_252A["super_airstrike"] = ::_id_3F4E;
    level._id_252A["harrier_airstrike"] = ::_id_3F4E;
    level._id_252A["stealth_airstrike"] = ::_id_3F4E;
    level._id_2DBB = [];
}

_id_3F4E( var_0, var_1 )
{
    switch ( var_1 )
    {
        case "precision_airstrike":
            break;
        case "stealth_airstrike":
            break;
        case "harrier_airstrike":
            if ( _func_0012( level._id_1FB7 ) || level._id_1FBE.size > 1 )
            {
                self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
                return 0;
            }

            break;
        case "super_airstrike":
            break;
    }

    var_2 = _id_3567( var_0, var_1 );

    if ( !_func_0012( var_2 ) || !var_2 )
        return 0;

    return 1;
}

_id_14A0( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( var_5 == "harrier_airstrike" )
        level._id_1FB7 = 1;

    if ( _func_0012( level._id_075E ) )
    {
        while ( _func_0012( level._id_075E ) )
            level waittill( "begin_airstrike" );

        level._id_075E = 1;
        wait 2.0;
    }

    if ( !_func_0012( var_3 ) )
    {
        if ( var_5 == "harrier_airstrike" )
            level._id_1FB7 = undefined;

        return;
    }

    level._id_075E = 1;
    var_6 = _func_0030( var_1, var_1 + ( 0, 0, -1000000.0 ), 0, undefined );
    var_7 = var_6["position"];
    var_8 = _func_00E3();
    var_8._id_01A8 = var_7;
    var_8._id_00E3 = _func_0066( ( 0, var_2, 0 ) );
    var_8._id_3C23 = var_5;
    var_8._id_0278 = var_4;
    level._id_0926[level._id_0926.size] = var_8;
    _id_0D9E( var_0, var_3, var_7, var_2, var_5 );
    wait 1.0;
    level._id_075E = undefined;
    var_3 notify( "begin_airstrike" );
    level notify( "begin_airstrike" );
    wait 7.5;
    var_9 = 0;
    var_10 = [];

    for ( var_11 = 0; var_11 < level._id_0926.size; var_11++ )
    {
        if ( !var_9 && level._id_0926[var_11]._id_01A8 == var_7 )
        {
            var_9 = 1;
            continue;
        }

        var_10[var_10.size] = level._id_0926[var_11];
    }

    level._id_0926 = var_10;
}

_id_0F47( var_0 )
{
    wait 2.0;
    level._id_075E = undefined;
}

_id_1C3B( var_0 )
{
    var_1 = 0;

    for ( var_2 = 0; var_2 < level._id_0926.size; var_2++ )
    {
        var_3 = level._id_0926[var_2]._id_01A8;
        var_4 = level._id_0926[var_2]._id_00E3;
        var_5 = level._id_0926[var_2]._id_3C23;
        var_1 += _id_1DDE( var_0, var_3, var_4, var_5 );
    }

    return var_1;
}

_id_1DDE( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1 + level._id_1225[var_3] * level._id_1226[var_3] * var_2;
    var_5 = var_0 - var_4;
    var_5 = ( var_5[0], var_5[1], 0 );
    var_6 = _func_005D( var_5, var_2 ) * var_2;
    var_7 = var_5 - var_6;
    var_8 = var_7 + var_6 / level._id_1228[var_3];
    var_9 = _func_005A( var_8 );

    if ( var_9 > level._id_1226[var_3] * level._id_1226[var_3] )
        return 0;

    if ( var_9 < level._id_1227[var_3] * level._id_1227[var_3] )
        return 1;

    var_10 = _func_004E( var_9 );
    var_11 = ( var_10 - level._id_1227[var_3] ) / ( level._id_1226[var_3] - level._id_1227[var_3] );
    return 1 - var_11;
}

_id_2F51( var_0, var_1, var_2, var_3 )
{
    return _func_0056( var_0, var_1 ) <= level._id_1226[var_3] * 1.25;
}

_id_2741( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _id_0497::_id_1C95( var_0, var_1, 1 );
    _func_008E( var_0, var_1, var_2, var_3 );

    for ( var_8 = 0; var_8 < var_7.size; var_8++ )
    {
        if ( var_7[var_8]._id_00BA == self )
            continue;

        var_9 = _func_0055( var_0, var_7[var_8]._id_120C );

        if ( var_7[var_8]._id_2426 || _func_0012( var_7[var_8]._id_243C ) && var_7[var_8]._id_243C )
        {
            var_10 = !_func_0031( var_7[var_8]._id_00BA._id_01A8, var_7[var_8]._id_00BA._id_01A8 + ( 0, 0, 130 ), 0, undefined );

            if ( var_10 )
            {
                var_10 = !_func_0031( var_7[var_8]._id_00BA._id_01A8 + ( 0, 0, 130 ), var_0 + ( 0, 0, 114 ), 0, undefined );

                if ( var_10 )
                {
                    var_9 *= 4;

                    if ( var_9 > var_1 )
                        continue;
                }
            }
        }

        var_7[var_8]._id_0086 = _func_0045( var_2 + ( var_3 - var_2 ) * var_9 / var_1 );
        var_7[var_8]._id_2F63 = var_0;
        var_7[var_8]._id_121C = var_4;
        var_7[var_8]._id_165B = var_5;
        level._id_0757[level._id_0758] = var_7[var_8];
        level._id_0758++;
    }

    thread _id_075A( var_6 );
}

_id_075A( var_0 )
{
    self notify( "airstrikeDamageEntsThread" );
    self endon( "airstrikeDamageEntsThread" );

    while ( level._id_0759 < level._id_0758 )
    {
        if ( !_func_0012( level._id_0757[level._id_0759] ) )
        {

        }
        else
        {
            var_1 = level._id_0757[level._id_0759];

            if ( !_func_0012( var_1._id_00BA ) )
            {

            }
            else if ( !var_1._id_2426 || _func_00E5( var_1._id_00BA ) )
            {
                var_1 _id_0497::_id_120F( var_1._id_165B, var_1._id_121C, var_1._id_0086, "MOD_PROJECTILE_SPLASH", var_0, var_1._id_2F63, _func_005F( var_1._id_120C - var_1._id_2F63 ) );
                level._id_0757[level._id_0759] = undefined;

                if ( var_1._id_2426 )
                    wait 0.05;
            }
            else
                level._id_0757[level._id_0759] = undefined;
        }

        level._id_0759++;
    }
}

_id_3090( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = level._id_2EEE;
    var_6 = level._id_2EEE;

    for ( var_11 = _func_00B7( var_6 ); _func_0012( var_11 ); var_11 = _func_00B8( var_6, var_11 ) )
    {
        var_7 = var_6[var_11];

        if ( !_func_00E5( var_7 ) )
            continue;

        if ( var_7._id_0278 == var_4 || var_7._id_0278 == "spectator" )
            continue;

        var_8 = var_7._id_01A8 + ( 0, 0, 32 );
        var_9 = _func_0055( var_0, var_8 );

        if ( var_9 > var_1 )
            continue;

        var_10 = _func_0045( var_2 + ( var_3 - var_2 ) * var_9 / var_1 );
        var_7 thread _id_0927( "default", var_10 );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_0927( var_0, var_1 )
{
    self endon( "disconnect" );

    if ( _func_0012( self._id_0AF4 ) && self._id_0AF4 )
        return;

    self._id_0AF4 = 1;
    self _meth_8070( var_0, var_1 );
    wait( var_1 + 1 );
    self._id_0AF4 = 0;
}

_id_14A3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( !_func_0012( var_1 ) )
        return;

    var_10 = 100;
    var_11 = 150;
    var_12 = var_4 + ( ( _func_003C( 2 ) - 1 ) * var_10, ( _func_003C( 2 ) - 1 ) * var_10, 4000 );
    var_13 = var_5 + ( ( _func_003C( 2 ) - 1 ) * var_11, ( _func_003C( 2 ) - 1 ) * var_11, 4000 );
    var_14 = _func_00E2( var_1, "script_model", var_12, "compass_objpoint_b2_airstrike_friendly", "compass_objpoint_b2_airstrike_enemy" );
    _id_06A6( var_14 );
    var_14 thread _id_1F87();
    var_14 _meth_82DE( "veh_b2_dist_loop" );
    var_14 _meth_802C( "vehicle_b2_bomber" );
    var_14 thread _id_1F8B( var_1 );
    var_14._id_266D = var_0;
    var_14._id_002F = var_8;
    var_15 = _func_0066( var_8 );
    var_14 _meth_8165( var_13, var_7, 0, 0 );
    thread _id_3BD3( var_14, var_13, var_7, var_9 );
    thread _id_0B60( var_14, var_3, var_1 );
    var_14 endon( "death" );
    wait( var_7 * 0.65 );
    _id_31ED( var_14 );
    var_14 notify( "delete" );
    var_14 _meth_802B();
}

_id_0B60( var_0, var_1, var_2 )
{
    var_0 endon( "death" );

    while ( !_id_3D6C( var_0, var_1, 5000 ) )
        wait 0.05;

    var_3 = 1;
    var_4 = 0;
    var_0 notify( "start_bombing" );
    var_5 = 0;

    for ( var_6 = _id_3D6A( var_0, var_1 ); var_6 < 5000; var_6 = _id_3D6A( var_0, var_1 ) )
    {
        if ( var_6 < 1500 && !var_4 )
        {
            var_0 _meth_82D3( "veh_b2_sonic_boom" );
            var_4 = 1;
        }

        if ( var_6 < 3000 && var_5 < 4 )
        {
            var_0 thread _id_160E( var_0, var_2 );
            var_5++;
            wait( _func_003E( 0.15, 0.3 ) );
        }

        wait 0.1;
    }

    var_0 notify( "stop_bombing" );
}

_id_160E( var_0, var_1 )
{
    self endon( "stop_bombing" );
    self endon( "death" );
    var_2 = _func_002D( "script_model", self._id_01A8 );
    var_2 _meth_802C( "parachute_cargo_static" );
    var_2._id_0278 = var_1._id_0278;
    var_2._id_01AB = var_1;
    var_2 _meth_8177( 1 );
    var_3 = _func_0030( var_2._id_01A8, var_2._id_01A8 - ( 0, 0, 20000 ), 0, var_2, 0, 0 );
    var_4 = var_3["position"];
    var_2 _meth_8165( var_4, _func_003D( 8, 14 ) );
    var_2 thread _id_0B5A( var_0, var_4 );
    var_2 thread _id_0B6F( var_0, var_4 );
}

_id_0B5A( var_0, var_1 )
{
    var_2 = self;
    self endon( "death" );
    self _meth_8177( 1 );
    self._id_010C = 999999;
    self._id_0163 = 200;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_4 ) )
            continue;

        if ( !_func_0012( self ) )
            return;

        self._id_43D8 = 1;
        self._id_008D += var_3;

        if ( _func_00F1( var_4 ) )
            var_4 _id_0471::_id_40C6( "tactical_insertion" );

        if ( self._id_008D >= self._id_0163 )
        {
            _func_008C( var_2._id_01A8, 1024, 600, 65, var_2._id_01AB, "MOD_EXPLOSIVE", "stealth_bomb_mp" );
            _func_007E( level._id_0741, var_2._id_01A8, _func_0066( var_2._id_002F ), var_2._id_01A8 - var_1 );

            if ( _func_0012( var_2 ) )
                var_2 _meth_802B();

            self notify( "death" );
        }
    }
}

_id_0B6F( var_0, var_1 )
{
    var_2 = self;
    var_2 endon( "death" );

    while ( var_2._id_01A8[2] > var_1[2] + 600 )
        wait 0.1;

    _func_008C( var_1 + ( 0, 0, 64 ), 1024, 600, 65, var_0._id_01AB, "MOD_EXPLOSIVE", "stealth_bomb_mp" );
    _func_007E( level._id_0741, var_2._id_01A8, _func_0066( var_2._id_002F ), var_2._id_01A8 - var_1 );
    var_2 _meth_802B();
}

_id_2DEA()
{
    self endon( "stop_bombing" );
    self endon( "death" );

    for (;;)
    {
        _func_007F( level._id_3BD4, self, "tag_left_alamo_missile" );
        _func_007F( level._id_3BD4, self, "tag_right_alamo_missile" );
        wait 0.5;
    }
}

_id_3BD3( var_0, var_1, var_2, var_3 )
{
    var_0 waittill( "start_bombing" );
    var_4 = _func_0066( var_0._id_002F );
    var_5 = _func_002D( "script_model", var_0._id_01A8 + ( 0, 0, 100 ) - var_4 * 200 );
    var_0._id_250A = var_5;
    var_0._id_250A _meth_833C( "airstrike" );
    var_0._id_0761 = var_3;
    var_5._id_3B93 = _func_0020();
    var_5 thread _id_131F( 15.0 );
    var_5 _meth_800F( var_0, "tag_origin", ( -256, 768, 768 ), ( 0, 0, 0 ) );
}

_id_0D9F( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_1 ) || var_1 _id_0454::iskillstreakdenied() )
    {
        self notify( "stop_bombing" );
        return;
    }

    var_4 = 512;
    var_5 = ( 0, _func_003B( 360 ), 0 );
    var_6 = var_0 + _func_0066( var_5 ) * _func_003C( var_4 );
    var_7 = _func_0030( var_6, var_6 + ( 0, 0, -10000 ), 0, undefined );
    var_6 = var_7["position"];
    var_8 = _func_0055( var_0, var_6 );

    if ( var_8 > 5000 )
        return;

    wait( 0.85 * var_8 / 2000 );

    if ( !_func_0012( var_1 ) || var_1 _id_0454::iskillstreakdenied() )
    {
        self notify( "stop_bombing" );
        return;
    }

    if ( var_3 )
    {
        _func_007E( level._id_2997, var_6 );
        level thread _id_0490::_id_3BD2( var_6 );
    }

    thread _id_0454::_id_2F38( "exp_airstrike_bomb", var_6 );
    _id_3090( var_6, 512, 8, 4, var_1._id_0278 );
    _id_2741( var_6 + ( 0, 0, 16 ), 896, 300, 50, var_1, self, "stealth_bomb_mp" );
}

_id_1564( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( !_func_0012( var_1 ) )
        return;

    var_10 = 100;
    var_11 = 150;
    var_12 = var_4 + ( ( _func_003C( 2 ) - 1 ) * var_10, ( _func_003C( 2 ) - 1 ) * var_10, 0 );
    var_13 = var_5 + ( ( _func_003C( 2 ) - 1 ) * var_11, ( _func_003C( 2 ) - 1 ) * var_11, 0 );
    var_14 = _func_002D( "script_model", var_12 );
    var_14._id_01AB = var_1;
    var_14._id_01A8 = var_12;
    var_14._id_002F = var_8;
    var_14 thread _id_1F87();

    if ( var_9 == "harrier_airstrike" )
    {
        if ( var_1._id_0278 == "allies" )
            var_14 _meth_802C( "vehicle_av8b_harrier_jet_mp" );
        else
            var_14 _meth_802C( "vehicle_av8b_harrier_jet_opfor_mp" );
    }
    else
        var_14 _meth_802C( "vehicle_mig29_desert" );

    var_14 _meth_82DE( "veh_mig29_dist_loop" );
    var_14 thread _id_1F8B( var_1 );
    var_14._id_266D = var_0;
    var_14._id_002F = var_8;
    var_15 = _func_0066( var_8 );
    var_14 thread _id_2F2F();
    var_14 _meth_8165( var_13, var_7, 0, 0 );
    thread _id_0DA0( var_14, var_13, var_7, var_6 - 1.0, var_1, var_2, var_9 );
    wait( var_6 - 0.75 );
    var_14 _meth_817F( "airstrike_mp" );
    var_14 endon( "death" );
    wait( var_7 - var_6 );
    _id_31ED( var_14 );
    var_14 notify( "delete" );
    var_14 _meth_802B();
}

_id_1F87()
{
    level endon( "game_ended" );
    self endon( "delete" );
    self waittill( "death" );
    var_0 = _func_0066( self._id_002F ) * 200;
    _func_007E( level._id_1FB6, self._id_01A8, var_0 );
    _id_31ED( self );
    self _meth_802B();
}

_id_06A6( var_0 )
{
    level._id_2DBB[level._id_2DBB.size] = var_0;
}

_id_31ED( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_2DBB.size; var_1++ )
    {
        if ( _func_0012( level._id_2DBB[var_1] ) && level._id_2DBB[var_1] == var_0 )
            level._id_2DBB[var_1] = undefined;
    }
}

_id_0DA0( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_0 endon( "death" );
    wait( var_3 );

    if ( !_func_0012( var_4 ) || var_4 _id_0454::iskillstreakdenied() )
        return;

    var_0 _meth_82D3( "veh_mig29_sonic_boom" );
    var_7 = _func_0066( var_0._id_002F );
    var_8 = _id_3A2D( var_0._id_01A8, var_0._id_002F );
    var_8 _meth_8169( _func_0066( var_0._id_002F ) * 4666.67, 3.0 );
    var_8._id_266D = var_5;
    var_9 = _func_002D( "script_model", var_0._id_01A8 + ( 0, 0, 100 ) - var_7 * 200 );
    var_8._id_250A = var_9;
    var_8._id_250A _meth_833C( "airstrike" );
    var_8._id_0761 = var_6;
    var_9._id_3B93 = _func_0020();
    var_9 thread _id_131F( 15.0 );
    var_9._id_002F = var_7;
    var_9 _meth_8165( var_1 + ( 0, 0, 100 ), var_2, 0, 0 );
    wait 0.4;
    var_9 _meth_8165( var_9._id_01A8 + var_7 * 4000, 1, 0, 0 );
    wait 0.45;
    var_9 _meth_8165( var_9._id_01A8 + ( var_7 + ( 0, 0, -0.2 ) ) * 3500, 2, 0, 0 );
    wait 0.15;
    var_10 = _func_002D( "script_model", var_8._id_01A8 );
    var_10 _meth_802C( "tag_origin" );
    var_10._id_01A8 = var_8._id_01A8;
    var_10._id_002F = var_8._id_002F;
    var_8 _meth_802C( "tag_origin" );
    wait 0.1;
    var_11 = var_10._id_01A8;
    var_12 = var_10._id_002F;

    if ( level._id_3AB2 )
        _func_007F( level._id_0760, var_10, "tag_origin" );
    else
        _func_007F( level._id_075C, var_10, "tag_origin" );

    wait 0.05;
    var_9 _meth_8165( var_9._id_01A8 + ( var_7 + ( 0, 0, -0.25 ) ) * 2500, 2, 0, 0 );
    wait 0.25;
    var_9 _meth_8165( var_9._id_01A8 + ( var_7 + ( 0, 0, -0.35 ) ) * 2000, 2, 0, 0 );
    wait 0.2;
    var_9 _meth_8165( var_9._id_01A8 + ( var_7 + ( 0, 0, -0.45 ) ) * 1500, 2, 0, 0 );
    wait 0.5;
    var_13 = 12;
    var_14 = 5;
    var_15 = 55;
    var_16 = ( var_15 - var_14 ) / var_13;
    var_17 = ( 0, 0, 0 );

    for ( var_18 = 0; var_18 < var_13; var_18++ )
    {
        var_19 = _func_0066( var_12 + ( var_15 - var_16 * var_18, _func_003B( 10 ) - 5, 0 ) );
        var_20 = var_11 + var_19 * 10000;
        var_21 = _func_0030( var_11, var_20, 0, undefined );
        var_22 = var_21["position"];
        var_17 += var_22;
        _func_007E( level._id_075B, var_22 );
        thread _id_2741( var_22 + ( 0, 0, 16 ), 512, 200, 30, var_4, var_8, "artillery_mp" );

        if ( var_18 % 3 == 0 )
        {
            thread _id_0454::_id_2F38( "exp_airstrike_bomb", var_22 );
            level thread _id_0490::_id_0756( var_22 );
        }

        wait 0.05;
    }

    var_17 = var_17 / var_13 + ( 0, 0, 128 );
    var_9 _meth_8165( var_8._id_250A._id_01A8 * 0.35 + var_17 * 0.65, 1.5, 0, 0.5 );
    wait 5.0;
    var_10 _meth_802B();
    var_8 _meth_802B();
}

_id_3A2D( var_0, var_1 )
{
    var_2 = _func_002D( "script_model", var_0 );
    var_2._id_002F = var_1;
    var_2 _meth_802C( "projectile_cbu97_clusterbomb" );
    return var_2;
}

_id_131F( var_0 )
{
    self endon( "death" );
    wait 10.0;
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
}

_id_0D9E( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = 0;
    var_7 = ( 0, var_3, 0 );
    var_5 = _func_00DF( "airstrikeheight", "targetname" );

    if ( var_4 == "stealth_airstrike" )
    {
        thread _id_0454::_id_3D8C( "used_stealth_airstrike", var_1, var_1._id_0278 );
        var_8 = 12000;
        var_9 = 4000;

        if ( !_func_0012( var_5 ) )
        {
            var_10 = 950;
            var_6 = 1500;

            if ( _func_0012( level._id_075D ) )
                var_10 *= level._id_075D;
        }
        else
        {
            var_10 = var_5._id_01A8[2];

            if ( _func_001C( "mapname" ) == "mp_exchange" )
                var_10 += 1024;

            var_6 = _id_1CBD( var_10 );
        }
    }
    else
    {
        var_8 = 24000;
        var_9 = 7000;

        if ( !_func_0012( var_5 ) )
        {
            var_10 = 850;
            var_6 = 1500;

            if ( _func_0012( level._id_075D ) )
                var_10 *= level._id_075D;
        }
        else
        {
            var_10 = var_5._id_01A8[2];
            var_6 = _id_1CBD( var_10 );
        }
    }

    var_1 endon( "disconnect" );
    var_11 = var_0;
    level._id_0757 = [];
    level._id_0758 = 0;
    level._id_0759 = 0;

    if ( var_4 == "harrier_airstrike" )
    {
        var_12 = _id_1CC6( var_2, var_7, var_8, var_5, var_10, var_9, var_6, var_4 );
        level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 500 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 500 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
        wait( _func_003E( 1.5, 2.5 ) );
        _id_047D::_id_43A9();
        level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
        wait( _func_003E( 1.5, 2.5 ) );
        _id_047D::_id_43A9();
        var_13 = _id_04AD::_id_0AEC( var_0, var_12["startPoint"], var_2 );
        var_1 thread _id_04AD::_id_12E1( var_13 );
    }
    else if ( var_4 == "stealth_airstrike" )
    {
        var_12 = _id_1CC6( var_2, var_7, var_8, var_5, var_10, var_9, var_6, var_4 );
        level thread _id_14A3( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 1000 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 1000 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
    }
    else
    {
        var_12 = _id_1CC6( var_2, var_7, var_8, var_5, var_10, var_9, var_6, var_4 );
        level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 500 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 500 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
        wait( _func_003E( 1.5, 2.5 ) );
        _id_047D::_id_43A9();
        level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
        wait( _func_003E( 1.5, 2.5 ) );
        _id_047D::_id_43A9();
        level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );

        if ( var_4 == "super_airstrike" )
        {
            wait( _func_003E( 2.5, 3.5 ) );
            _id_047D::_id_43A9();
            level thread _id_1564( var_0, var_1, var_11, var_2, var_12["startPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["endPoint"] + ( 0, 0, _func_003B( 200 ) ), var_12["bombTime"], var_12["flyTime"], var_7, var_4 );
        }
    }
}

_id_1CC6( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = var_0 + _func_0066( var_1 ) * ( -1 * var_2 );

    if ( _func_0012( var_3 ) )
        var_8 *= ( 1, 1, 0 );

    var_8 += ( 0, 0, var_4 );

    if ( var_7 == "stealth_airstrike" )
        var_9 = var_0 + _func_0066( var_1 ) * ( var_2 * 4 );
    else
        var_9 = var_0 + _func_0066( var_1 ) * var_2;

    if ( _func_0012( var_3 ) )
        var_9 *= ( 1, 1, 0 );

    var_9 += ( 0, 0, var_4 );
    var_10 = _func_0058( var_8 - var_9 );
    var_11 = var_10 / var_5;
    var_10 = _func_0047( var_10 / 2 + var_6 );
    var_12 = var_10 / var_5;
    var_13["startPoint"] = var_8;
    var_13["endPoint"] = var_9;
    var_13["bombTime"] = var_12;
    var_13["flyTime"] = var_11;
    return var_13;
}

_id_1CBD( var_0 )
{
    var_1 = 850;
    var_2 = 1500;
    var_3 = var_1 / var_0;
    var_4 = var_3 * var_2;
    return var_4;
}

_id_3D6A( var_0, var_1 )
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
    return var_7;
}

_id_3D6C( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 3000;

    var_3 = _id_3D6D( var_0, var_1 );

    if ( var_3 )
        var_4 = 1;
    else
        var_4 = -1;

    var_5 = _id_0362::_id_1987( var_0._id_01A8 );
    var_6 = var_5 + _func_0066( _id_0362::_id_1986( var_0._id_002F ) ) * ( var_4 * 100000 );
    var_7 = _func_0054( var_5, var_6, var_1 );
    var_8 = _func_0055( var_5, var_7 );

    if ( var_8 < var_2 )
        return 1;
    else
        return 0;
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

_id_431F()
{
    self waittill( "cancel_location" );
    self _meth_814C( 0, 0.3 );
}

_id_3567( var_0, var_1 )
{
    var_2 = level._id_2798 / 6.46875;

    if ( level._id_3AB2 )
        var_2 *= 1.5;

    var_3 = 0;

    switch ( var_1 )
    {
        case "precision_airstrike":
            var_3 = 1;
            self _meth_812A( game["voice"][self._id_0278] + "KS_hqr_airstrike" );
            break;
        case "stealth_airstrike":
            var_3 = 1;
            self _meth_812A( game["voice"][self._id_0278] + "KS_hqr_bomber" );
            break;
    }

    _id_0454::_id_04F3( var_1, "map_artillery_selector", var_3, var_2 );
    self endon( "stop_location_selection" );
    self waittill( "confirm_location", var_4, var_5 );

    if ( !var_3 )
        var_5 = _func_003B( 360 );

    self _meth_814C( 0, 0.3 );

    if ( var_1 == "harrier_airstrike" && ( _func_0012( level._id_1FB7 ) || level._id_1FBE.size > 1 ) )
    {
        self notify( "cancel_location" );
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    thread _id_075F( var_1 );
    _id_044A::_id_26FD( var_1, var_4 );
    thread _id_18EA( var_0, var_4, var_5, var_1 );
    return 1;
}

_id_18EA( var_0, var_1, var_2, var_3 )
{
    self notify( "used" );
    var_4 = _func_0030( level._id_2797 + ( 0, 0, 1000000.0 ), level._id_2797, 0, undefined );
    var_1 = ( var_1[0], var_1[1], var_4["position"][2] - 514 );
    thread _id_14A0( var_0, var_1, var_2, self, self._id_01BC["team"], var_3 );
}

_id_414C( var_0, var_1, var_2 )
{

}

_id_1F8B( var_0 )
{
    self endon( "death" );

    if ( var_0 _id_0454::_id_23C6() )
    {
        self notify( "death" );
        return;
    }

    for (;;)
    {
        level waittill( "emp_update" );

        if ( !var_0 _id_0454::_id_23C6() )
            continue;

        self notify( "death" );
    }
}

_id_075F( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );

    switch ( var_0 )
    {
        case "precision_airstrike":
            self _meth_812A( game["voice"][self._id_0278] + "KS_ast_inbound" );
            break;
        case "stealth_airstrike":
            self _meth_812A( game["voice"][self._id_0278] + "KS_bmb_inbound" );
            break;
    }
}
