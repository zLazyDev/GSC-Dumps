
_id_21FD()
{
    level._id_3156["laserTarget"] = _func_007D( "fx/misc/laser_glow" );
    level._id_3156["missileExplode"] = _func_007D( "fx/explosions/bouncing_betty_explosion" );
    level._id_3156["deathExplode"] = _func_007D( "fx/explosions/uav_advanced_death" );
    level._id_252A["remote_mortar"] = ::_id_3F83;
    level._id_3155 = undefined;
}

_id_3F83( var_0, var_1 )
{
    if ( _func_0012( level._id_3155 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    _id_0454::_id_37A8( "remote_mortar" );
    var_2 = _id_04B6::_id_22C7( "remote_mortar" );

    if ( var_2 != "success" )
    {
        if ( var_2 != "disconnect" )
            _id_0454::_id_0F50();

        return 0;
    }
    else if ( _func_0012( level._id_3155 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        _id_0454::_id_0F50();
        return 0;
    }

    _id_044A::_id_26FD( "remote_mortar", self._id_01A8 );
    return _id_3B8D( var_0 );
}

_id_3B8D( var_0 )
{
    var_1 = _id_3A77( var_0, self );

    if ( !_func_0012( var_1 ) )
        return 0;

    level._id_3155 = var_1;
    _id_316C( var_1 );
    thread _id_0454::_id_3D8C( "used_remote_mortar", self );
    return 1;
}

_id_3A77( var_0, var_1 )
{
    var_2 = _func_00E2( var_1, "script_model", level._id_401E _meth_806E( "tag_origin" ), "compass_objpoint_reaper_friendly", "compass_objpoint_reaper_enemy" );

    if ( !_func_0012( var_2 ) )
        return undefined;

    var_2 _meth_802C( "vehicle_predator_b" );
    var_2._id_266D = var_0;
    var_2._id_0278 = var_1._id_0278;
    var_2._id_01AB = var_1;
    var_2._id_2B82 = 1;
    var_2 _meth_8177( 1 );
    var_2 thread _id_1222();
    var_2._id_20C3 = "remote_mortar";
    var_2._id_4021 = "remote_mortar";
    var_2 _id_04C6::_id_06DB();
    var_3 = 6300;
    var_4 = _func_003B( 360 );
    var_5 = 6100;
    var_6 = _func_0040( var_4 ) * var_5;
    var_7 = _func_003F( var_4 ) * var_5;
    var_8 = _func_005F( ( var_6, var_7, var_3 ) );
    var_8 *= 6100;
    var_2 _meth_800F( level._id_401E, "tag_origin", var_8, ( 0, var_4 - 90, 10 ) );
    var_1 _meth_8132( "ui_reaper_targetDistance", -1 );
    var_1 _meth_8132( "ui_reaper_ammoCount", 14 );
    var_2 thread _id_1F87( var_1 );
    var_2 thread _id_1FA4( var_1 );
    var_2 thread _id_1F96( var_1 );
    var_2 thread _id_1F97( var_1 );
    var_2 thread _id_1F8F();
    var_2 thread _id_1F8E();
    return var_2;
}

_id_2710( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "death" );
    wait 0.05;
    var_1 = _func_0060( level._id_401E._id_01A8 - var_0 _meth_806E( "tag_player" ) );
    self _meth_8103( var_1 );
}

_id_316C( var_0 )
{
    _id_0454::_id_0532( "mortar_remote_mp" );
    self _meth_80F7( "mortar_remote_mp" );
    thread _id_4352( 1.0, var_0 );
    thread _id_0454::_id_314F( var_0 );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    self _meth_8016( var_0, "tag_player", 1.0, 40, 40, 25, 40 );
    thread _id_2710( var_0 );
    _id_0362::_id_0512();
    thread _id_316D( var_0 );
    thread _id_3163( var_0 );
    thread _id_3198( var_0 );
}

_id_4352( var_0, var_1 )
{
    self endon( "disconnect" );
    var_1 endon( "death" );
    wait( var_0 );
    self _meth_814A( level._id_05D2._id_174C, 0 );
    self._id_25F8 = level._id_05D2._id_174C;
    self _meth_8034();
}

_id_316D( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "remote_done" );
    var_0 endon( "death" );
    var_0._id_3D69 = _func_0083( level._id_3156["laserTarget"], ( 0, 0, 0 ) );

    for (;;)
    {
        var_1 = self _meth_8023();
        var_2 = _func_0066( self _meth_8104() );
        var_3 = var_1 + var_2 * 15000;
        var_4 = _func_0030( var_1, var_3, 0, var_0._id_3D69 );

        if ( _func_0012( var_4["position"] ) )
        {
            var_0._id_3D69._id_01A8 = var_4["position"];
            _func_0084( var_0._id_3D69 );
        }

        wait 0.05;
    }
}

_id_3163( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "remote_done" );
    var_0 endon( "death" );
    var_1 = _func_0020();
    var_2 = var_1 - 2200;
    var_3 = 14;
    self._id_1927 = 0;

    for (;;)
    {
        var_1 = _func_0020();

        if ( self _meth_8106() && var_1 - var_2 > 3000 )
        {
            var_3--;
            self _meth_8132( "ui_reaper_ammoCount", var_3 );
            var_2 = var_1;
            self._id_1927 = 1;
            self _meth_812A( "reaper_fire" );
            self _meth_8028( "damage_heavy" );
            var_4 = self _meth_8023();
            var_5 = _func_0066( self _meth_8104() );
            var_6 = _func_0065( self _meth_8104() );
            var_7 = var_4 + var_5 * 100 + var_6 * -100;
            var_8 = _func_00C1( "remote_mortar_missile_mp", var_7, var_0._id_3D69._id_01A8, self );
            var_8._id_029D = "remote_mortar";
            _func_008F( 0.3, 0.5, var_4, 256 );
            var_8 _meth_8085( var_0._id_3D69 );
            var_8 _meth_8088();
            var_8 thread _id_3169( var_0 );
            var_8 thread _id_316B( var_0 );
            var_8 waittill( "death" );
            self _meth_8132( "ui_reaper_targetDistance", -1 );
            self._id_1927 = 0;

            if ( var_3 == 0 )
                break;
        }
        else
            wait 0.05;
    }

    self notify( "removed_reaper_ammo" );
    _id_3161( var_0 );
    var_0 thread _id_3166();
}

_id_1FA5( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "remote_done" );
    var_0 endon( "death" );
    self _meth_8150( "remote_mortar_toggleZoom1", "+ads_akimbo_accessible" );

    if ( !level._id_0FEF )
        self _meth_8150( "remote_mortar_toggleZoom1", "+toggleads_throw" );

    for (;;)
    {
        var_1 = _id_0362::_id_4364( "remote_mortar_toggleZoom1" );

        if ( !_func_0012( self._id_3157 ) )
            self._id_3157 = 0;

        self._id_3157 = 1 - self._id_3157;
    }
}

_id_3198( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "remote_done" );
    var_0 endon( "death" );
    self._id_3157 = undefined;
    thread _id_1FA5( var_0 );
    var_0._id_44FF = 0;
    var_1 = 0;

    for (;;)
    {
        if ( self _meth_8107() )
        {
            wait 0.05;

            if ( _func_0012( self._id_3157 ) )
                var_1 = 1;

            break;
        }

        wait 0.05;
    }

    for (;;)
    {
        if ( !var_1 && self _meth_8107() || var_1 && self._id_3157 )
        {
            if ( var_0._id_44FF == 0 )
            {
                _id_0454::_id_0532( "mortar_remote_zoom_mp" );
                self _meth_80F7( "mortar_remote_zoom_mp" );
                var_0._id_44FF = 1;
            }
        }
        else if ( !var_1 && !self _meth_8107() || var_1 && !self._id_3157 )
        {
            if ( var_0._id_44FF == 1 )
            {
                _id_0454::_id_0532( "mortar_remote_mp" );
                self _meth_80F7( "mortar_remote_mp" );
                var_0._id_44FF = 0;
            }
        }

        wait 0.05;
    }
}

_id_3169( var_0 )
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

_id_316B( var_0 )
{
    self endon( "death" );
    _id_047D::_id_4349( 6 );
    _func_007E( level._id_3156["missileExplode"], self._id_01A8 );
    self _meth_802B();
}

_id_3161( var_0 )
{
    if ( !_id_0454::_id_246D() )
        return;

    if ( _func_0012( var_0 ) )
        var_0 notify( "helicopter_done" );

    self _meth_8033();
    self _meth_8035();
    self _meth_814A( game["thermal_vision"], 0 );

    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 0 );
    else
        self _meth_8147( "", 0 );

    self _meth_8011();
    _id_0454::_id_0F50();

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 1 );

    self _meth_80F7( _id_0362::_id_1D1D() );
    var_1 = _id_0454::_id_1D18( "remote_mortar" );
    self _meth_80F1( var_1 );
    self _meth_80F1( "mortar_remote_zoom_mp" );
    self _meth_80F1( "mortar_remote_mp" );
    _id_0362::_id_0519();
}

_id_1FA4( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_0 endon( "removed_reaper_ammo" );
    self endon( "death" );
    var_1 = 40.0;
    _id_047D::_id_4349( var_1 );

    while ( var_0._id_1927 )
        wait 0.05;

    if ( _func_0012( var_0 ) )
        var_0 _id_3161( self );

    thread _id_3166();
}

_id_1F87( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    self endon( "remote_removed" );
    self endon( "remote_done" );
    self waittill( "death" );

    if ( _func_0012( var_0 ) )
        var_0 _id_3161( self );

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

    if ( _func_0012( var_0 ) )
        var_0 _id_3161( self );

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

_id_31F0( var_0, var_1 )
{
    self notify( "remote_removed" );

    if ( _func_0012( var_0._id_3D69 ) )
        var_0._id_3D69 _meth_802B();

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
    self _meth_8011();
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
    _func_007E( level._id_3156["deathExplode"], self._id_01A8, var_0 );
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
