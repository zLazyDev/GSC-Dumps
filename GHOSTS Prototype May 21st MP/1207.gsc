
_id_21FD()
{
    level._id_252A["lasedStrike"] = ::_id_3F72;
    level._id_2B7A = 2;
    level._id_2557 = _func_007D( "fx/misc/laser_glow" );
    level._id_2556 = _func_007D( "fx/explosions/uav_advanced_death" );
    var_0 = _func_00E0( "remoteMissileSpawn", "targetname" );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2._id_0275 ) )
            var_2._id_3D69 = _func_00DF( var_2._id_0275, "targetname" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level._id_2555 = var_0;
    thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
        var_0._id_3984 = 0;
        var_0._id_1FED = 0;
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
        self waittill( "spawned_player" );
}

_id_3F72( var_0, var_1 )
{
    return _id_4169();
}

_id_4169()
{
    var_0 = _id_4443();

    if ( _func_0012( var_0 ) && var_0 )
    {
        self._id_1FED = 0;
        return 1;
    }
    else
        return 0;
}

_id_1EA3()
{
    _id_04B6::_id_1EA0( "iw5_soflam_mp" );
    self._id_1FED = 1;
    thread _id_4443();
}

_id_4443()
{
    self notify( "watchSoflamUsage" );
    self endon( "watchSoflamUsage" );
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );

    while ( _id_0454::_id_23B4() )
        wait 0.05;

    for (;;)
    {
        if ( self _meth_8106() && self _meth_80F3() == "iw5_soflam_mp" && self _meth_8107() )
        {
            self _meth_815A( 0 );
            self _meth_8159();
            var_0 = _id_1E13();

            if ( !_func_0012( var_0 ) )
            {
                wait 0.05;
                continue;
            }

            if ( !_func_0012( var_0[0] ) )
            {
                wait 0.05;
                continue;
            }

            var_1 = var_0[0];
            var_2 = _id_09A6( var_1 );

            if ( var_2 )
                self._id_3984++;

            if ( self._id_3984 >= level._id_2B7A )
                return 1;
        }

        if ( _id_0454::_id_23B4() )
            return 0;

        wait 0.05;
    }
}

_id_2F26()
{
    if ( _func_0012( self._id_2F21 ) && self._id_2F21 )
        return;

    self _meth_812A( "javelin_clu_lock" );
    self._id_2F21 = 1;
    wait 0.75;
    self _meth_812B( "javelin_clu_lock" );
    self._id_2F21 = 0;
}

_id_2F25()
{
    if ( _func_0012( self._id_2F21 ) && self._id_2F21 )
        return;

    self _meth_812A( "javelin_clu_aquiring_lock" );
    self._id_2F21 = 1;
    wait 0.75;
    self _meth_812B( "javelin_clu_aquiring_lock" );
    self._id_2F21 = 0;
}

_id_09A6( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = 6000;
    var_4 = ( 0, 0, var_3 );
    var_5 = 3000;
    var_6 = _func_0066( self._id_002F );
    var_7 = self._id_01A8;
    var_8 = var_7 + var_4 + var_6 * var_5 * -1;
    var_9 = 0;
    var_10 = _func_0030( var_0 + ( 0, 0, var_3 ), var_0, 0 );

    if ( var_10["fraction"] > 0.99 )
    {
        var_9 = 1;
        var_8 = var_0 + ( 0, 0, var_3 );
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( 300, 0, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( 300, 0, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( 0, 300, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( 0, 300, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( 0, -300, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( 0, -300, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( 300, 300, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( 300, 300, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( -300, 0, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( -300, 0, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( -300, -300, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( -300, -300, var_3 );
        }
    }

    if ( !var_9 )
    {
        var_10 = _func_0030( var_0 + ( 300, -300, var_3 ), var_0, 0 );

        if ( var_10["fraction"] > 0.99 )
        {
            var_9 = 1;
            var_8 = var_0 + ( 300, -300, var_3 );
        }
    }

    if ( !var_9 )
    {
        for ( var_11 = 0; var_11 < 5; var_11++ )
        {
            var_3 /= 2;
            var_4 = ( 0, 0, var_3 );
            var_8 = self._id_01A8 + var_4 + var_6 * var_5 * -1;
            var_12 = _func_0030( var_0, var_8, 0 );

            if ( var_12["fraction"] > 0.99 )
            {
                var_9 = 1;
                break;
            }

            wait 0.05;
        }
    }

    if ( !var_9 )
    {
        for ( var_11 = 0; var_11 < 5; var_11++ )
        {
            var_3 *= 2.5;
            var_4 = ( 0, 0, var_3 );
            var_8 = self._id_01A8 + var_4 + var_6 * var_5 * -1;
            var_12 = _func_0030( var_0, var_8, 0 );

            if ( var_12["fraction"] > 0.99 )
            {
                var_9 = 1;
                break;
            }

            wait 0.05;
        }
    }

    if ( !var_9 )
    {
        thread _id_0E05();
        return 0;
    }

    var_1 = _func_0083( level._id_2557, var_0 );
    thread _id_2F26();
    self _meth_8158( var_0, ( 0, 0, 0 ), 0 );
    var_13 = _func_00C1( "lasedStrike_missile_mp", var_8, var_0, self );
    var_13 _meth_8085( var_1 );
    thread _id_2734( var_1, var_13 );
    var_13 waittill( "death" );

    if ( _func_0012( var_1 ) )
        var_1 _meth_802B();

    self _meth_8159();
    return 1;
}

_id_2734( var_0, var_1 )
{
    var_1 endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        _func_0084( var_0 );
        wait 0.05;
    }
}

_id_2550( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "remote_done" );
    self endon( "death" );

    for (;;)
    {
        var_1 = _func_0055( self._id_01A8, var_0._id_3D69._id_01A8 );
        var_0._id_01AB _meth_8132( "ui_reaper_targetDistance", _func_0045( var_1 / 12 ) );
        wait 0.05;
    }
}

_id_0E05()
{
    thread _id_2F25();
    self _meth_815A( 1 );
}

_id_0E99( var_0, var_1 )
{
    var_2 = level._id_2555;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        var_4 = _func_0030( var_3._id_01A8, var_1, 0, var_0 );

        if ( var_4["fraction"] >= 0.98 )
            return var_3;

        wait 0.05;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return;
}

_id_1E13()
{
    var_0 = self _meth_8023();
    var_1 = self _meth_8104();
    var_2 = _func_0066( var_1 );
    var_3 = var_0 + var_2 * 15000;
    var_4 = _func_0030( var_0, var_3, 0, undefined );

    if ( var_4["surfacetype"] == "none" )
        return undefined;

    if ( var_4["surfacetype"] == "default" )
        return undefined;

    var_5 = var_4["entity"];

    if ( _func_0012( var_5 ) )
    {
        if ( var_5 == level._id_05D2._id_2DB9 )
            return undefined;
    }

    var_6 = [];
    var_6[0] = var_4["position"];
    var_6[1] = var_4["normal"];
    return var_6;
}

_id_3A77( var_0 )
{
    var_1 = _func_00E2( var_0, "script_model", level._id_401E _meth_806E( "tag_origin" ), "compass_objpoint_reaper_friendly", "compass_objpoint_reaper_enemy" );

    if ( !_func_0012( var_1 ) )
        return undefined;

    var_1 _meth_802C( "vehicle_predator_b" );
    var_1._id_0278 = var_0._id_0278;
    var_1._id_01AB = var_0;
    var_1._id_2B82 = 2;
    var_1 _meth_8177( 1 );
    var_1 thread _id_1222();
    var_1._id_20C3 = "remote_mortar";
    var_1._id_4021 = "remote_mortar";
    var_1 _id_04C6::_id_06DB();
    var_2 = 6300;
    var_3 = _func_003B( 360 );
    var_4 = 6100;
    var_5 = _func_0040( var_3 ) * var_4;
    var_6 = _func_003F( var_3 ) * var_4;
    var_7 = _func_005F( ( var_5, var_6, var_2 ) );
    var_7 *= 6100;
    var_1 _meth_800F( level._id_401E, "tag_origin", var_7, ( 0, var_3 - 90, 10 ) );
    var_1 thread _id_1F87( var_0 );
    var_1 thread _id_1F96( var_0 );
    var_1 thread _id_1F97( var_0 );
    var_1 thread _id_1FA4();
    var_1 thread _id_1F8F();
    var_1 thread _id_1F8E();
    return var_1;
}

_id_1F87( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    self endon( "remote_removed" );
    self endon( "remote_done" );
    self waittill( "death" );
    level thread _id_31F0( self, 1 );
}

_id_1F96( var_0 )
{
    level endon( "game_ended" );
    self endon( "remote_done" );
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "removed_reaper_ammo" );
    var_0 _id_0362::_id_435E( "joined_team", "joined_spectators" );
    thread _id_3166();
}

_id_1F97( var_0 )
{
    level endon( "game_ended" );
    self endon( "remote_done" );
    self endon( "death" );
    var_0 endon( "removed_reaper_ammo" );
    var_0 waittill( "disconnect" );
    thread _id_3166();
}

_id_3880()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "remote_done" );
    var_0 = 0;

    for (;;)
    {
        self waittill( "lasedTargetShotFired" );
        var_0++;

        if ( var_0 >= 5 )
            break;
    }

    thread _id_3166();
}

_id_1FA4()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "remote_done" );
    wait 120;
    thread _id_3166();
}

_id_31F0( var_0, var_1 )
{
    self notify( "remote_removed" );

    if ( _func_0012( var_0._id_3D69 ) )
        var_0._id_3D69 _meth_802B();

    level._id_2551 = 0;
    level._id_2552 = 0;

    if ( _func_0012( var_0 ) )
    {
        var_0 _meth_802B();
        var_0 _id_04C6::_id_31FA();
    }

    if ( !_func_0012( var_1 ) || var_1 == 1 )
        level._id_3155 = undefined;
}

_id_3166()
{
    level._id_3155 = undefined;
    level endon( "game_ended" );
    self endon( "death" );
    self notify( "remote_done" );
    var_0 = self._id_01A8 + _func_0066( self._id_002F ) * 20000;
    self _meth_8165( var_0, 30 );
    _func_007F( level._id_0514["ac130_engineeffect"], self, "tag_origin" );
    _id_047D::_id_4349( 3 );
    self _meth_8165( var_0, 4, 4, 0.0 );
    _id_047D::_id_4349( 4 );
    level thread _id_31F0( self, 0 );
}

_id_3162()
{
    self notify( "death" );
    self _meth_82E8();
    var_0 = _func_0065( self._id_002F ) * 200;
    _func_007E( level._id_2556, self._id_01A8, var_0 );
    level._id_2551 = 0;
    level._id_2552 = 0;
}

_id_1222()
{
    level endon( "game_ended" );
    self._id_01AB endon( "disconnect" );
    self._id_010C = 999999;
    self._id_0163 = 1500;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
            continue;

        if ( !_func_0012( self ) )
            return;

        if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        var_10 = var_0;

        if ( _func_00F1( var_1 ) )
        {
            var_1 _id_0471::_id_40C6( "" );

            if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
            {
                if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                    var_10 += var_0 * level._id_08D0;
            }
        }

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "javelin_mp":
                case "stinger_mp":
                    self._id_254D = 1;
                    var_10 = self._id_0163 + 1;
                    break;
                case "sam_projectile_mp":
                    self._id_254D = 1;
                    break;
            }

            _id_04B6::_id_252B( var_1, var_9, self );
        }

        self._id_008D += var_10;

        if ( _func_0012( self._id_01AB ) )
            self._id_01AB _meth_812A( "reaper_damaged" );

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
            {
                var_1 notify( "destroyed_killstreak", var_9 );
                thread _id_0454::_id_3D8C( "callout_destroyed_remote_mortar", var_1 );
                var_1 thread _id_048D::_id_1EAD( "kill", 50, var_9, var_4 );
                var_1 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_REMOTE_MORTAR" );
                thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_0, var_4, var_9 );
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_01AB _meth_812B( "missile_incoming" );

            thread _id_3162();
            level._id_3155 = undefined;
            return;
        }
    }
}

_id_1F8F()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "remote_done" );

    for (;;)
    {
        level waittill( "stinger_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_2 ) || var_2 != self )
            continue;

        var_1 thread _id_3BE4( var_2, var_0 );
    }
}

_id_3BE4( var_0, var_1 )
{
    self endon( "death" );
    var_0 endon( "death" );

    if ( _func_0012( var_0._id_01AB ) )
        var_0._id_01AB _meth_812A( "missile_incoming" );

    self _meth_8085( var_0 );
    var_2 = _func_0055( self._id_01A8, var_0 _meth_80A8( 0, 0, 0 ) );
    var_3 = var_0 _meth_80A8( 0, 0, 0 );

    for (;;)
    {
        if ( !_func_0012( var_0 ) )
            var_4 = var_3;
        else
            var_4 = var_0 _meth_80A8( 0, 0, 0 );

        var_3 = var_4;
        var_5 = _func_0055( self._id_01A8, var_4 );

        if ( var_5 < 3000 && var_0._id_2B82 > 0 )
        {
            var_0._id_2B82--;
            var_0 thread _id_04AE::_id_2F12();
            var_6 = var_0 _id_04AE::_id_1343();
            self _meth_8085( var_6 );
            var_0 = var_6;

            if ( _func_0012( var_0._id_01AB ) )
                var_0._id_01AB _meth_812B( "missile_incoming" );

            return;
        }

        if ( var_5 < var_2 )
            var_2 = var_5;

        if ( var_5 > var_2 )
        {
            if ( var_5 > 1536 )
                return;

            if ( _func_0012( var_0._id_01AB ) )
            {
                var_0._id_01AB _meth_812B( "missile_incoming" );

                if ( level._id_3D7E )
                {
                    if ( var_0._id_0278 != var_1._id_0278 )
                        _func_008C( self._id_01A8, 1000, 1000, 1000, var_1, "MOD_EXPLOSIVE", "stinger_mp" );
                }
                else
                    _func_008C( self._id_01A8, 1000, 1000, 1000, var_1, "MOD_EXPLOSIVE", "stinger_mp" );
            }

            self _meth_82E8();
            wait 0.05;
            self _meth_802B();
        }

        wait 0.05;
    }
}

_id_1F8E()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "remote_done" );

    for (;;)
    {
        level waittill( "sam_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_2 ) || var_2 != self )
            continue;

        level thread _id_3328( var_2, var_0, var_1 );
    }
}

_id_3328( var_0, var_1, var_2 )
{
    var_0 endon( "death" );

    if ( _func_0012( var_0._id_01AB ) )
        var_0._id_01AB _meth_812A( "missile_incoming" );

    var_3 = 150;
    var_4 = 1000;
    var_5 = [];

    for ( var_6 = 0; var_6 < var_2.size; var_6++ )
    {
        if ( _func_0012( var_2[var_6] ) )
        {
            var_5[var_6] = _func_0055( var_2[var_6]._id_01A8, var_0 _meth_80A8( 0, 0, 0 ) );
            continue;
        }

        var_5[var_6] = undefined;
    }

    for (;;)
    {
        var_7 = var_0 _meth_80A8( 0, 0, 0 );
        var_8 = [];

        for ( var_6 = 0; var_6 < var_2.size; var_6++ )
        {
            if ( _func_0012( var_2[var_6] ) )
                var_8[var_6] = _func_0055( var_2[var_6]._id_01A8, var_7 );
        }

        for ( var_6 = 0; var_6 < var_8.size; var_6++ )
        {
            if ( _func_0012( var_8[var_6] ) )
            {
                if ( var_8[var_6] < 3000 && var_0._id_2B82 > 0 )
                {
                    var_0._id_2B82--;
                    var_0 thread _id_04AE::_id_2F12();
                    var_9 = var_0 _id_04AE::_id_1343();

                    for ( var_10 = 0; var_10 < var_2.size; var_10++ )
                    {
                        if ( _func_0012( var_2[var_10] ) )
                            var_2[var_10] _meth_8085( var_9 );
                    }

                    if ( _func_0012( var_0._id_01AB ) )
                        var_0._id_01AB _meth_812B( "missile_incoming" );

                    return;
                }

                if ( var_8[var_6] < var_5[var_6] )
                    var_5[var_6] = var_8[var_6];

                if ( var_8[var_6] > var_5[var_6] )
                {
                    if ( var_8[var_6] > 1536 )
                        continue;

                    if ( _func_0012( var_0._id_01AB ) )
                    {
                        var_0._id_01AB _meth_812B( "missile_incoming" );

                        if ( level._id_3D7E )
                        {
                            if ( var_0._id_0278 != var_1._id_0278 )
                                _func_008C( var_2[var_6]._id_01A8, var_4, var_3, var_3, var_1, "MOD_EXPLOSIVE", "sam_projectile_mp" );
                        }
                        else
                            _func_008C( var_2[var_6]._id_01A8, var_4, var_3, var_3, var_1, "MOD_EXPLOSIVE", "sam_projectile_mp" );
                    }

                    var_2[var_6] _meth_82E8();
                    wait 0.05;
                    var_2[var_6] _meth_802B();
                }
            }
        }

        wait 0.05;
    }
}
