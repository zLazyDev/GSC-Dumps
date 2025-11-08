
_id_0C04()
{
    if ( !_func_0012( level._id_2523 ) )
    {
        _id_0C2F( "helicopter_flares", ::_id_0C05, ::aerial_vehicle_allowed );
        _id_0C2F( "ball_drone_backup", ::_id_0C05 );
        _id_0C2F( "guard_dog", ::_id_0C05 );
        _id_0C2F( "agent", ::_id_0C05 );
        _id_0C2F( "jammer", ::_id_0C05, ::bot_can_use_emp );
        _id_0C2F( "air_superiority", ::_id_0C05, ::bot_can_use_air_superiority );
        _id_0C2F( "airdrop_juggernaut_maniac", ::_id_0BFF );
        _id_0C2F( "uplink", ::_id_0BFE );
        _id_0C2F( "deployable_juicebox", ::_id_0BFE );
        _id_0C2F( "odin_support", maps\mp\bots\_bots_ks_remote_vehicle::_id_0C02, ::aerial_vehicle_allowed, maps\mp\bots\_bots_ks_remote_vehicle::bot_control_odin_support );
        _id_0C2F( "heli_pilot", maps\mp\bots\_bots_ks_remote_vehicle::_id_0C02, maps\mp\bots\_bots_ks_remote_vehicle::heli_pilot_allowed, maps\mp\bots\_bots_ks_remote_vehicle::bot_control_heli_pilot );
        _id_0C2F( "ims", _id_0468::_id_0C03, undefined, "trap" );
        _id_0C2F( "aa_launcher", ::bot_killstreak_never_use, ::bot_can_use_aa_launcher );
        _id_0C2F( "airdrop_assault", ::_id_0BFF );
        _id_0C2F( "uav_3dping", ::_id_0BFF, ::bot_can_use_uav );
        _id_0C2F( "deployable_vest", ::_id_0BFE );
        _id_0C2F( "deployable_ammo", ::_id_0BFE );
        _id_0C2F( "deployable_grenades", ::_id_0BFE );
        _id_0C2F( "emp", ::_id_0C05, ::bot_can_use_emp );
        _id_0C2F( "helicopter", ::_id_0C05, ::aerial_vehicle_allowed );
        _id_0C2F( "precision_airstrike", ::_id_0BFC );
        _id_0C2F( "stealth_airstrike", ::_id_0BFC );
        _id_0C2F( "sam_turret", _id_0468::_id_0C03, undefined, "turret_air" );
        _id_0C2F( "sentry", _id_0468::_id_0C03, undefined, "turret" );
    }

    maps\mp\bots\_bots_ks_remote_vehicle::remote_vehicle_setup();
}

_id_0C2F( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( level._id_2523 ) )
        level._id_2523 = [];

    level._id_2523[var_0] = var_1;

    if ( !_func_0012( level.killstreak_botcanuse ) )
        level.killstreak_botcanuse = [];

    level.killstreak_botcanuse[var_0] = var_2;

    if ( !_func_0012( level._id_2524 ) )
        level._id_2524 = [];

    level._id_2524[var_0] = var_3;

    if ( !_func_0012( level._id_0C52 ) )
        level._id_0C52 = [];

    level._id_0C52[level._id_0C52.size] = var_0;
}

_id_0C07( var_0, var_1, var_2 )
{
    if ( _id_0454::_id_0BF7() )
        return 1;

    if ( _id_0C00( var_0, "bots", undefined, var_1 ) )
        return 1;
    else if ( var_2 )
    {

    }

    return 0;
}

_id_0C00( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;

    if ( !_id_0C01( var_0, var_1 ) )
        return 0;

    if ( _func_0012( var_3 ) )
    {
        var_4 = _func_006E( var_3, 11 );

        switch ( var_4 )
        {
            case "assault":
                if ( !_id_0454::_id_2398( var_0 ) )
                    return 0;

                break;
            case "support":
                if ( !_id_0454::_id_2459( var_0 ) )
                    return 0;

                break;
        }
    }

    return 1;
}

_id_0C01( var_0, var_1 )
{
    if ( var_1 == "humans" )
        return _func_0012( level._id_252A[var_0] ) && _id_0454::_id_1D0F( var_0 ) != -1;
    else if ( var_1 == "bots" )
        return _func_0012( level._id_2523[var_0] );
}

_id_0C5F()
{
    self notify( "bot_think_killstreak" );
    self endon( "bot_think_killstreak" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    while ( !_func_0012( level._id_2523 ) )
        wait 0.05;

    for (;;)
    {
        if ( _id_046A::_id_0B84() )
        {
            var_0 = self._id_01BC["killstreaks"];

            if ( _func_0012( var_0 ) )
            {
                var_1 = 0;

                for ( var_2 = 0; var_2 < var_0.size && !var_1; var_2++ )
                {
                    var_3 = var_0[var_2];

                    if ( _func_0012( var_3._id_3C23 ) && _func_0012( self._id_0C08 ) && _func_0012( self._id_0C08[var_3._id_3C23] ) && _func_0020() < self._id_0C08[var_3._id_3C23] )
                        continue;

                    if ( var_3._id_0A12 )
                    {
                        var_4 = level.killstreak_botcanuse[var_3._id_3C23];

                        if ( _func_0012( var_4 ) && !self [[ var_4 ]]() )
                            continue;

                        if ( !_id_0454::_id_41B7( var_3._id_3C23, 1 ) )
                            continue;

                        var_3._id_02C5 = _id_0454::_id_1D18( var_3._id_3C23 );
                        var_5 = level._id_2523[var_3._id_3C23];

                        if ( _func_0012( var_5 ) )
                        {
                            var_6 = self [[ var_5 ]]( var_3, var_0, var_4, level._id_2524[var_3._id_3C23] );

                            if ( !_func_0012( var_6 ) || var_6 == 0 )
                            {
                                if ( !_func_0012( self._id_0C08 ) )
                                    self._id_0C08 = [];

                                self._id_0C08[var_3._id_3C23] = _func_0020() + 5000;
                            }
                        }
                        else
                        {
                            var_3._id_0A12 = 0;
                            _id_04B6::_id_40DE( 0 );
                        }

                        var_1 = 1;
                    }
                }
            }
        }

        wait( _func_003E( 1.0, 2.0 ) );
    }
}

bot_can_use_aa_launcher()
{
    return 0;
}

bot_killstreak_never_use()
{

}

bot_can_use_air_superiority()
{
    if ( !aerial_vehicle_allowed() )
        return 0;

    var_0 = _id_049D::_id_18E3();
    var_1 = _func_0020();
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_1 - var_3._id_004E > 5000 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

aerial_vehicle_allowed()
{
    if ( _id_0454::_id_238E() )
        return 0;

    if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + 1 >= _id_0454::_id_27F4() )
        return 0;

    return 1;
}

bot_can_use_emp()
{
    if ( _func_0012( level._id_1692 ) )
        return 0;

    var_0 = level._id_2CB8[self._id_0278];

    if ( _func_0012( level._id_3D81 ) && _func_0012( level._id_3D81[var_0] ) && level._id_3D81[var_0] )
        return 0;

    return 1;
}

bot_can_use_uav()
{
    if ( _func_0012( level._id_0616 ) && _func_0012( level._id_0616[self._id_0278] ) && level._id_0616[self._id_0278] > 0 )
        return 0;

    if ( _func_0012( level._id_0616 ) && _func_0012( level._id_0616[self._id_1F28] ) && level._id_0616[self._id_1F28] > 0 )
        return 0;

    return 1;
}

_id_0C05( var_0, var_1, var_2, var_3 )
{
    self endon( "commander_took_over" );
    wait( _func_003D( 3, 5 ) );

    if ( !_id_046A::_id_0B84() )
        return 1;

    if ( _func_0012( var_2 ) && !self [[ var_2 ]]() )
        return 0;

    _id_0C53( var_0, var_1, var_0._id_02C5 );
    return 1;
}

_id_0BFE( var_0, var_1, var_2, var_3 )
{
    _id_0BFD( var_0, var_1, var_2, var_3, 0 );
}

_id_0BFF( var_0, var_1, var_2, var_3 )
{
    _id_0BFD( var_0, var_1, var_2, var_3, 1 );
}

_id_0BFD( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "commander_took_over" );
    wait( _func_003D( 2, 4 ) );

    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    if ( !_id_046A::_id_0B84() )
        return 1;

    if ( _func_0012( var_2 ) && !self [[ var_2 ]]() )
        return 0;

    var_5 = self _meth_812E( var_0._id_02C5 ) + self _meth_812F( var_0._id_02C5 );

    if ( var_5 == 0 )
    {
        var_6 = var_1;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( _func_0012( var_7._id_3C23 ) && var_7._id_3C23 == var_0._id_3C23 )
                var_7._id_0A12 = 0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        _id_04B6::_id_40DE( 0 );
        return 1;
    }

    var_9 = undefined;

    if ( var_4 )
    {
        var_10 = [];
        var_11 = _id_046A::_id_0BE4( 750, 0.6, 1 );
        var_12 = var_11;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( _func_01F9( var_13 ) )
                var_10 = _id_0362::_id_08DF( var_10, var_13 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_11.size > 5 && var_10.size > var_11.size * 0.6 )
        {
            var_15 = _id_0362::_id_1B04( self._id_01A8, var_10, undefined, undefined, undefined, 150 );

            if ( var_15.size > 0 )
                var_9 = _id_0362::_id_30A9( var_15 );
            else
                var_9 = _id_0362::_id_30A9( var_10 );
        }
    }

    if ( _func_0012( var_9 ) || !var_4 )
    {
        self _meth_8340( "disable_movement", 1 );

        if ( _func_0012( var_9 ) )
            self _meth_835C( var_9._id_01A8, 2.45, "script_forced" );

        _id_0C53( var_0, var_1, var_0._id_02C5 );
        wait 2.0;
        self _meth_836D( "attack" );
        wait 1.5;
        self _meth_80F7( "none" );
        self _meth_8340( "disable_movement", 0 );
    }

    return 1;
}

_id_0C53( var_0, var_1, var_2 )
{
    _id_0C1D( var_0, var_1 );
    wait 0.05;
    self _meth_80F7( var_2 );
}

_id_0C1D( var_0, var_1 )
{
    if ( _func_0012( var_0._id_23DB ) && var_0._id_23DB )
        self notify( "streakUsed1" );
    else
    {
        for ( var_2 = 0; var_2 < 3; var_2++ )
        {
            if ( _func_0012( var_1[var_2]._id_3C23 ) )
            {
                if ( var_1[var_2]._id_3C23 == var_0._id_3C23 )
                    break;
            }
        }

        self notify( "streakUsed" + ( var_2 + 1 ) );
    }
}

_id_0BFC( var_0, var_1, var_2, var_3 )
{
    self endon( "commander_took_over" );
    wait( _func_003D( 3, 5 ) );

    if ( !_id_046A::_id_0B84() )
        return;

    var_4 = _func_01F2( self._id_01A8 );

    if ( !_func_0012( var_4 ) )
        return;

    self _meth_8340( "disable_movement", 1 );
    _id_0C53( var_0, var_1, var_0._id_02C5 );
    wait 2;
    var_5 = level.zonecount;
    var_6 = -1;
    var_7 = 0;
    var_8 = [];
    var_9 = _func_003C( 100 ) > 50;

    for ( var_10 = 0; var_10 < var_5; var_10++ )
    {
        if ( var_9 )
            var_11 = var_5 - 1 - var_10;
        else
            var_11 = var_10;

        if ( var_11 != var_4 && _func_01E6( var_11 ) < 0.25 )
        {
            var_12 = _func_01E1( var_11, self._id_0278, "enemy_predict" );

            if ( var_12 > var_7 )
            {
                var_6 = var_11;
                var_7 = var_12;
            }

            var_8 = _id_0362::_id_08DF( var_8, var_11 );
        }
    }

    if ( var_6 >= 0 )
        var_13 = _func_01F5( var_6 );
    else if ( var_8.size > 0 )
        var_13 = _func_01F5( _id_0362::_id_30A9( var_8 ) );
    else
        var_13 = _func_01F5( _func_003B( level.zonecount ) );

    var_14 = ( _func_003E( -500, 500 ), _func_003E( -500, 500 ), 0 );
    self notify( "confirm_location", var_13 + var_14, _func_003D( 0, 360 ) );
    wait 1.0;
    self _meth_8340( "disable_movement", 0 );
}

_id_0C64()
{
    self notify( "bot_think_watch_aerial_killstreak" );
    self endon( "bot_think_watch_aerial_killstreak" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 = 8;
    var_1 = 10;

    if ( !_func_0012( level._id_2568 ) )
        level._id_2568 = _func_0020();

    var_2 = 0;

    for (;;)
    {
        if ( _id_0454::_id_246D() )
        {
            wait 1.0;
            continue;
        }

        var_3 = 0;

        if ( _func_0012( level._id_0ECD ) && level._id_0ECD._id_0278 != self._id_0278 )
            var_3 = 1;

        if ( _func_0012( level._id_2061[_id_0362::_id_1B55( self._id_0278 )] ) )
            var_3 = 1;

        if ( _func_0012( level._id_0926 ) )
        {
            var_4 = level._id_0926;

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];

                if ( var_5._id_0278 == self._id_0278 )
                {
                    if ( _id_0454::_id_2453( var_5._id_3C23, "precision" ) || _id_0454::_id_2453( var_5._id_3C23, "harrier" ) )
                        var_3 = 1;
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( level._id_1FBE ) )
        {
            var_7 = level._id_1FBE;

            for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
            {
                var_8 = var_7[var_9];

                if ( _func_0012( var_8 ) && var_8._id_0278 != self._id_0278 )
                    var_3 = 1;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( level._id_05DA ) && level._id_05DA )
        {
            if ( _func_0012( level._id_05DB ) && level._id_05DB._id_0278 != self._id_0278 )
            {
                var_3 = 1;

                if ( _func_0020() > level._id_2568 + var_0 * 1000 )
                {
                    _func_01FB( "", var_1, self._id_0278, "only_sky" );
                    level._id_2568 = _func_0020();
                }
            }
        }

        if ( _func_0012( level._id_3155 ) && level._id_3155._id_0278 != self._id_0278 )
        {
            var_3 = 1;

            if ( _func_0020() > level._id_2568 + var_0 * 1000 )
            {
                _func_01FB( "", var_1, self._id_0278, "only_sky" );
                level._id_2568 = _func_0020();
            }
        }

        if ( _func_0012( level._id_316A ) )
        {
            var_10 = level._id_32A2;

            for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
            {
                var_11 = var_10[var_12];

                if ( var_11._id_029D == "remote" && var_11._id_0278 != self._id_0278 )
                {
                    var_3 = 1;

                    if ( _func_0020() > level._id_2568 + var_0 * 1000 )
                    {
                        _func_01FB( "", var_1, self._id_0278, "only_sky" );
                        level._id_2568 = _func_0020();
                    }
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( !var_2 && var_3 )
        {
            var_2 = 1;
            self _meth_8340( "hide_indoors", 1 );
        }

        if ( var_2 && !var_3 )
        {
            var_2 = 0;
            self _meth_8340( "hide_indoors", 0 );
        }

        wait( _func_003E( 0.05, 4.0 ) );
    }
}
