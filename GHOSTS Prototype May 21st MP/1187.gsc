
_id_21FD()
{
    if ( !_func_0012( level._id_0C9E ) )
        level._id_0C9E = [];
}

_id_0AEA( var_0, var_1 )
{
    self endon( "death" );
    self._id_279B = undefined;
    thread _id_4423( var_0, var_1 );
    var_2 = self _meth_80F3();
    var_3 = undefined;

    while ( _id_240C( var_2, var_1 ) )
    {
        var_3 = var_2;
        self waittill( "weapon_change", var_2 );
    }

    self notify( "stopWatchingMarker" );

    if ( !_func_0012( var_3 ) )
        return 0;

    return !( self _meth_806D( var_3 ) && self _meth_80F6( var_3 ) );
}

_id_4423( var_0, var_1 )
{
    self notify( "watchMarkerUsage" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "watchMarkerUsage" );
    self endon( "stopWatchingMarker" );
    thread _id_4422( var_0, var_1 );

    for (;;)
    {
        self waittill( "grenade_pullback", var_2 );

        if ( _id_240C( var_2, var_1 ) )
        {
            _id_0362::_id_0510();
            _id_0AED();
        }
    }
}

_id_4422( var_0, var_1 )
{
    self notify( "watchMarker" );
    self endon( "watchMarker" );
    self endon( "spawned_player" );
    self endon( "disconnect" );
    self endon( "stopWatchingMarker" );

    for (;;)
    {
        self waittill( "grenade_fire", var_2, var_3 );

        if ( !_id_240C( var_3, var_1 ) )
            continue;

        if ( !_func_00E5( self ) )
        {
            var_2 _meth_802B();
            return;
        }

        var_2._id_01AB = self;
        var_2._id_4486 = var_3;
        self._id_279B = var_2;
        _id_3D23( var_2, var_3, var_1 );
        var_2 thread _id_279C( var_0, var_1, ::_id_0C96 );
    }
}

_id_3D23( var_0, var_1, var_2 )
{
    var_0 _meth_8326( level._id_0C9E[var_2]._id_1342, self );

    if ( self _meth_80F6( var_1 ) )
    {
        self _meth_80F1( var_1 );
        self _meth_80F7( _id_0362::_id_1D1D() );
    }
}

_id_0AED()
{
    self notify( "beginMarkerTracking" );
    self endon( "beginMarkerTracking" );
    self endon( "death" );
    self endon( "disconnect" );
    _id_0362::_id_435E( "grenade_fire", "weapon_change" );
    _id_0362::_id_0517();
}

_id_279C( var_0, var_1, var_2 )
{
    self notify( "markerActivate" );
    self endon( "markerActivate" );
    self waittill( "missile_stuck" );
    var_3 = self._id_01AB;
    var_4 = self._id_01A8;

    if ( !_func_0012( var_3 ) )
        return;

    var_5 = _id_10E9( var_1, var_4, var_3 );
    var_6 = self _meth_83B2();

    if ( _func_0012( var_6 ) )
        var_5 _meth_800F( var_6 );

    wait 0.05;
    var_5 thread [[ var_2 ]]();
    var_5 thread _id_044E::_id_348D( 1 );
    self _meth_802B();
}

_id_240C( var_0, var_1 )
{
    return var_0 == level._id_0C9E[var_1]._id_02EC;
}

_id_23E3()
{
    var_0 = self _meth_80F3();

    if ( _func_0012( var_0 ) )
    {
        var_1 = level._id_0C9E;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( var_0 == var_2._id_02EC )
                return 1;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    return 0;
}

_id_10E9( var_0, var_1, var_2 )
{
    var_3 = level._id_0C9E[var_0];
    var_4 = _func_002D( "script_model", var_1 );
    var_4 _meth_802C( var_3._id_2925 );
    var_4._id_010C = 999999;
    var_4._id_0163 = var_3._id_0163;
    var_4._id_002F = var_2._id_002F;
    var_4._id_0CA0 = var_0;
    var_4._id_01AB = var_2;
    var_4._id_0278 = var_2._id_0278;

    if ( _func_0012( var_3._id_27F3 ) )
        var_4._id_4178 = var_3._id_27F3;

    if ( level._id_1AD1 == "aliens" )
    {
        var_5 = var_4._id_01AB;

        if ( var_0 == "deployable_ammo" && _func_0012( var_5.team_ammo_rank ) )
            var_4.upgrade_rank = var_5.team_ammo_rank;
        else if ( var_0 == "deployable_juicebox" && _func_0012( var_5.team_boost_rank ) )
            var_4.upgrade_rank = var_5.team_boost_rank;
        else if ( var_0 == "deployable_vest" && _func_0012( var_5.team_armor_rank ) )
            var_4.upgrade_rank = var_5.team_armor_rank;
        else if ( var_0 == "deployable_explosives" && _func_0012( var_5.team_explosives_rank ) )
            var_4.upgrade_rank = var_5.team_explosives_rank;
    }

    var_4 _id_0C98();
    var_4 thread _id_0C92();
    return var_4;
}

_id_0C96()
{
    self _meth_803D( "HINT_NOICON" );
    var_0 = level._id_0C9E[self._id_0CA0];
    self _meth_803E( var_0._id_2100 );
    self._id_2334 = 0;
    var_1 = _id_0477::_id_1D54();
    _func_00CD( var_1, "invisible", ( 0, 0, 0 ) );
    _func_00D1( var_1, self._id_01A8 );
    _func_00CF( var_1, "active" );
    _func_00D0( var_1, var_0._id_382C );
    self._id_2BA3 = var_1;

    if ( _func_0012( var_0._id_2C72 ) && ( !_func_0012( var_0._id_0E0B ) || self._id_01AB [[ var_0._id_0E0B ]]() ) )
        self._id_01AB [[ var_0._id_2C72 ]]( self );

    if ( level._id_3D7E )
    {
        _func_00D4( var_1, self._id_0278 );
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( self._id_0278 == var_3._id_0278 && ( !_func_0012( var_0._id_0E0B ) || var_3 [[ var_0._id_0E0B ]]( self ) ) )
                _id_0C97( var_3, var_0._id_3C23, var_0._id_1FFD );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        _func_00D5( var_1, self._id_01AB _meth_807B() );

        if ( !_func_0012( var_0._id_0E0B ) || self._id_01AB [[ var_0._id_0E0B ]]( self ) )
            _id_0C97( self._id_01AB, var_0._id_3C23, var_0._id_1FFD );
    }

    self _meth_803B();
    self._id_246C = 1;
    self _meth_8177( 1 );
    thread _id_0C90();
    thread _id_0C91();
    thread _id_0C99();
    thread _id_1469();
    _id_0362::_id_2776( self._id_0278, 1 );

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB notify( "new_deployable_box", self );

    if ( level._id_3D7E )
    {
        var_5 = level._id_2D14;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];
            _id_04F4( var_3, self._id_0278 == var_3._id_0278, var_0._id_0E0B );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
    else
    {
        var_7 = level._id_2D14;

        for ( var_8 = _func_00B7( var_7 ); _func_0012( var_8 ); var_8 = _func_00B8( var_7, var_8 ) )
        {
            var_3 = var_7[var_8];
            _id_04F4( var_3, _func_0012( self._id_01AB ) && self._id_01AB == var_3, var_0._id_0E0B );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }

    level thread _id_0454::_id_3D8C( var_0._id_3AA8, self._id_01AB, self._id_0278 );
    thread _id_0C94();
    thread _id_0C8C();
}

_id_04F4( var_0, var_1, var_2 )
{
    if ( var_1 )
    {
        if ( !_func_0012( var_2 ) || var_0 [[ var_2 ]]( self ) )
            _id_0C8F( var_0 );
        else
        {
            _id_0C8E( var_0 );
            thread _id_157D( var_0 );
        }

        thread _id_0C9F( var_0 );
    }
    else
        _id_0C8E( var_0 );
}

_id_0C94()
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        childthread _id_0C9A( var_0 );
    }
}

_id_0C8C()
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "spawned_agent", var_0 );
        _id_0C8B( var_0 );
    }
}

_id_0C9A( var_0 )
{
    var_0 waittill( "spawned_player" );

    if ( level._id_3D7E )
        _id_0C8B( var_0 );
}

_id_0C95( var_0 )
{
    self endon( "death" );
    var_0 endon( "disconnect" );

    for (;;)
    {
        var_0 waittill( "joined_team" );

        if ( level._id_3D7E )
            _id_0C8B( var_0 );
    }
}

_id_0C8B( var_0 )
{
    if ( self._id_0278 == var_0._id_0278 )
    {
        _id_0C8F( var_0 );
        thread _id_0C9F( var_0 );
        _id_0C97( var_0, level._id_0C9E[self._id_0CA0]._id_3C23, level._id_0C9E[self._id_0CA0]._id_1FFD );
    }
    else
    {
        _id_0C8E( var_0 );
        _id_0440::_id_36CD( var_0, "", ( 0, 0, 0 ) );
    }
}

_id_0C97( var_0, var_1, var_2 )
{
    if ( _id_0454::is_aliens() )
    {
        if ( self._id_0CA0 == "deployable_ammo" )
        {
            if ( self.upgrade_rank == 0 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_ammo", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 1 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_ammo_1", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 2 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_ammo_2", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 3 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_ammo_3", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 4 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_ammo_4", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
        }

        if ( self._id_0CA0 == "deployable_juicebox" )
        {
            if ( self.upgrade_rank == 0 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_boost", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 1 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_boost_1", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 2 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_boost_2", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 3 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_boost_3", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 4 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_boost_4", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
        }

        if ( self._id_0CA0 == "deployable_vest" )
        {
            if ( self.upgrade_rank == 0 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_armor", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 1 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_armor_1", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 2 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_armor_2", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 3 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_armor_3", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 4 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_team_armor_4", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
        }

        if ( self._id_0CA0 == "deployable_explosives" )
        {
            if ( self.upgrade_rank == 0 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_mortar_shell", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 1 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_claymore", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 2 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_betties", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 3 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_claymore_2", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

            if ( self.upgrade_rank == 4 )
                _id_0440::_id_36CD( var_0, "alien_dpad_icon_betties_2", ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
        }
    }
    else
        _id_0440::_id_36CD( var_0, _id_0454::_id_1D12( var_1 ), ( 0, 0, var_2 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
}

_id_0C8F( var_0 )
{
    if ( _func_00F1( var_0 ) )
        self _meth_8329( var_0 );

    self.disabled_use_for[var_0 _meth_807B()] = 0;
}

_id_0C8E( var_0 )
{
    if ( _func_00F1( var_0 ) )
        self _meth_832A( var_0 );

    self.disabled_use_for[var_0 _meth_807B()] = 1;
}

_id_0C98()
{
    self _meth_803C();
    self._id_246C = 0;
    _id_0440::_id_36CD( "none", "", ( 0, 0, 0 ) );

    if ( _func_0012( self._id_2BA3 ) )
        _id_0454::_id_0550( self._id_2BA3 );
}

_id_0C90()
{
    self._id_010C = 999999;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_func_0012( self ) )
            return;

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
            continue;

        var_10 = level._id_0C9E[self._id_0CA0];

        if ( !var_10._id_07D1 && _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        if ( var_4 == "MOD_MELEE" )
        {
            if ( var_10._id_07D3 )
                self._id_008D += self._id_0163;
            else
                continue;
        }

        if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        var_11 = var_0;

        if ( _func_00F1( var_1 ) )
        {
            var_1 _id_0471::_id_40C6( var_10._id_1211 );

            if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
            {
                if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                    var_11 += var_0 * level._id_08D0;
            }
        }
        else if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
            var_1._id_01AB _id_0471::_id_40C6( var_10._id_1211 );

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "javelin_mp":
                case "stinger_mp":
                case "remotemissile_projectile_mp":
                case "ac130_40mm_mp":
                case "ac130_105mm_mp":
                case "remote_mortar_missile_mp":
                    self._id_254D = 1;
                    var_11 = self._id_0163 + 1;
                    break;
                case "stealth_bomb_mp":
                case "artillery_mp":
                    self._id_254D = 0;
                    var_11 += var_0 * 4;
                    break;
                case "bomb_site_mp":
                    self._id_254D = 0;
                    var_11 = self._id_0163 + 1;
                    break;
            }

            _id_04B6::_id_252B( var_1, var_9, self );
        }

        self._id_008D += var_11;

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
            {
                var_1 thread _id_048D::_id_1EAD( "kill", var_10._id_253F, var_9, var_4 );
                var_1 notify( "destroyed_killstreak" );
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_01AB thread _id_0454::_id_262D( var_10._id_42DB, undefined, undefined, self._id_01A8 );

            self notify( "death" );
            return;
        }
    }
}

_id_0C91()
{
    self waittill( "death" );

    if ( !_func_0012( self ) )
        return;

    _id_0C98();
    var_0 = level._id_0C9E[self._id_0CA0];
    _func_007E( var_0._id_125F, self._id_01A8 );

    if ( _func_0012( var_0._id_1248 ) )
    {
        var_1 = undefined;

        if ( _func_0012( self._id_01AB ) )
            var_1 = self._id_01AB;

        _func_008C( self._id_01A8 + ( 0, 0, var_0._id_1FFD ), var_0._id_124A, var_0._id_1248, var_0._id_1249, var_1, "MOD_EXPLOSIVE", var_0._id_1261 );
    }

    wait 0.1;
    self notify( "deleting" );
    self _meth_802B();
}

_id_0C92()
{
    self endon( "death" );
    level endon( "game_ended" );
    self notify( "box_handleOwner" );
    self endon( "box_handleOwner" );
    self._id_01AB waittill( "killstreak_disowned" );
    self notify( "death" );
}

_id_0C9F( var_0 )
{
    self endon( "death" );
    thread _id_0C9B( var_0 );

    if ( !_func_0012( var_0._id_0C9C ) )
        var_0._id_0C9C = [];

    var_0._id_0C9C[var_0._id_0C9C.size] = self;
    var_1 = level._id_0C9E[self._id_0CA0];

    for (;;)
    {
        self waittill( "captured", var_2 );

        if ( var_2 == var_0 )
        {
            var_0 _meth_812A( var_1._id_2C76 );

            if ( _func_0012( var_1._id_2C72 ) )
                var_0 [[ var_1._id_2C72 ]]( self );

            if ( _func_0012( self._id_01AB ) && var_0 != self._id_01AB )
            {
                self._id_01AB thread _id_048D::_id_44DC( var_1._id_17C5 );
                self._id_01AB thread _id_048D::_id_1EAD( "support", var_1._id_4186 );
            }

            if ( _func_0012( self._id_4178 ) )
            {
                self._id_4178--;

                if ( self._id_4178 == 0 )
                {
                    _id_0C8D();
                    break;
                }
            }

            _id_0440::_id_36CD( var_0, "", ( 0, 0, 0 ) );
            _id_0C8E( var_0 );
            thread _id_157D( var_0 );
        }
    }
}

_id_157D( var_0 )
{
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 waittill( "death" );

    if ( level._id_3D7E )
    {
        if ( self._id_0278 == var_0._id_0278 )
        {
            _id_0C97( var_0, level._id_0C9E[self._id_0CA0]._id_3C23, level._id_0C9E[self._id_0CA0]._id_1FFD );
            _id_0C8F( var_0 );
        }
    }
    else if ( _func_0012( self._id_01AB ) && self._id_01AB == var_0 )
    {
        _id_0C97( var_0, level._id_0C9E[self._id_0CA0]._id_3C23, level._id_0C9E[self._id_0CA0]._id_1FFD );
        _id_0C8F( var_0 );
    }
}

_id_0C9B( var_0 )
{
    while ( _func_0012( self ) )
    {
        self waittill( "trigger", var_1 );

        if ( var_1 == var_0 && _id_4166( var_0, level._id_0C9E[self._id_0CA0]._id_4180 ) )
            self notify( "captured", var_0 );
    }
}

_id_23D7( var_0 )
{
    return level._id_3D7E && self._id_0278 == var_0._id_0278;
}

_id_0C99()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = level._id_0C9E[self._id_0CA0]._id_266E;

    while ( var_0 > 0.0 )
    {
        wait 1.0;
        _id_047D::_id_43A9();

        if ( !_func_0012( self._id_0E20 ) )
            var_0 -= 1.0;
    }

    _id_0C8D();
}

_id_0C8D()
{
    _id_0C98();
    _func_007E( _id_0362::_id_1CD0( "airdrop_crate_destroy" ), self._id_01A8 );
    wait 0.05;
    self notify( "deleting" );
    self _meth_802B();
}

_id_132C( var_0 )
{
    wait 0.25;
    self _meth_800F( var_0, "tag_origin", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 waittill( "death" );
    _id_0C8D();
}

_id_0C93( var_0 )
{
    self endon( "death" );
    self _meth_82E8();
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_0278 == var_0 )
            self _meth_8328( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level waittill( "joined_team" );
        self _meth_82E8();
        var_4 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
        {
            var_2 = var_4[var_5];

            if ( var_2._id_0278 == var_0 )
                self _meth_8328( var_2 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_4166( var_0, var_1 )
{
    if ( _func_00F1( var_0 ) )
        var_0 _meth_8014( self );
    else
        var_0 _meth_800F( self );

    var_0 _meth_8019();
    var_0 _id_0362::_id_0511();
    var_0._id_0C9D = _func_00E3();
    var_0._id_0C9D._id_1194 = 0;
    var_0._id_0C9D._id_2334 = 1;
    var_0._id_0C9D._id_4172 = 0;

    if ( _func_0012( var_1 ) )
        var_0._id_0C9D._id_4180 = var_1;
    else
        var_0._id_0C9D._id_4180 = 3000;

    if ( _func_00F1( var_0 ) )
        var_0 thread _id_2D74( self );

    var_2 = _id_4167( var_0 );

    if ( _func_00E5( var_0 ) )
    {
        var_0 _id_0362::_id_0518();
        var_0 _meth_8011();
    }

    if ( !_func_0012( self ) )
        return 0;

    var_0._id_0C9D._id_2334 = 0;
    var_0._id_0C9D._id_1194 = 0;
    return var_2;
}

_id_2D74( var_0 )
{
    self endon( "disconnect" );
    var_1 = _id_0480::_id_1126( 0, 25 );
    var_2 = _id_0480::_id_1127( 0, 25 );
    var_2 _meth_82AB( level._id_0C9E[var_0._id_0CA0]._id_0E18 );
    var_3 = -1;

    while ( _id_0454::_id_2430( self ) && _func_0012( var_0 ) && self._id_0C9D._id_2334 && var_0._id_246C && !level._id_1ABD )
    {
        if ( var_3 != self._id_0C9D._id_4172 )
        {
            if ( self._id_0C9D._id_1194 > self._id_0C9D._id_4180 )
                self._id_0C9D._id_1194 = self._id_0C9D._id_4180;

            var_1 _id_0480::_id_40B8( self._id_0C9D._id_1194 / self._id_0C9D._id_4180, 1000 / self._id_0C9D._id_4180 * self._id_0C9D._id_4172 );

            if ( !self._id_0C9D._id_4172 )
            {
                var_1 _id_0480::_id_20D5();
                var_2 _id_0480::_id_20D5();
            }
            else
            {
                var_1 _id_0480::_id_38D8();
                var_2 _id_0480::_id_38D8();
            }
        }

        var_3 = self._id_0C9D._id_4172;
        wait 0.05;
    }

    var_1 _id_0480::_id_1382();
    var_2 _id_0480::_id_1382();
}

_id_4167( var_0 )
{
    while ( !level._id_1ABD && _func_0012( self ) && _id_0454::_id_2430( var_0 ) && var_0 _meth_8105() && var_0._id_0C9D._id_1194 < var_0._id_0C9D._id_4180 )
    {
        var_0._id_0C9D._id_1194 += 50 * var_0._id_0C9D._id_4172;

        if ( _func_0012( var_0._id_2B9E ) )
            var_0._id_0C9D._id_4172 = 1 * var_0._id_2B9E;
        else
            var_0._id_0C9D._id_4172 = 1;

        if ( var_0._id_0C9D._id_1194 >= var_0._id_0C9D._id_4180 )
            return _id_0454::_id_2430( var_0 );

        wait 0.05;
    }

    return 0;
}

_id_1469()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        level waittill( "juggernaut_equipped", var_0 );
        _id_0440::_id_36CD( var_0, "", ( 0, 0, 0 ) );
        _id_0C8E( var_0 );
        thread _id_157D( var_0 );
    }
}
