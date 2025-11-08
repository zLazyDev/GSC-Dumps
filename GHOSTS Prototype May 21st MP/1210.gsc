
_id_21FD()
{
    level._id_2B72 = "aftermath";
    level._id_0514["nuke_player"] = _func_007D( "fx/explosions/player_death_nuke" );
    level._id_0514["nuke_flash"] = _func_007D( "fx/explosions/player_death_nuke_flash" );
    level._id_0514["nuke_aftermath"] = _func_007D( "fx/dust/nuke_aftermath_mp" );
    level._id_252A["nuke"] = ::_id_3F78;
    _func_0019( "scr_nukeTimer", 10 );
    _func_0019( "scr_nukeCancelMode", 0 );
    level._id_2B6F = _func_001D( "scr_nukeTimer" );
    level._id_0DC9 = _func_001D( "scr_nukeCancelMode" );

    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
            level._id_3D89[level._id_3D88[var_0]] = 0;
    }
    else
    {
        level._id_3D89["allies"] = 0;
        level._id_3D89["axis"] = 0;
    }

    level._id_2B68 = 60.0;
    level._id_2B69 = _func_0045( level._id_2B68 );
    level._id_2B6B = _func_00E3();
    level._id_2B6B._id_44E6 = 2;
    level._id_2B64 = undefined;
    level thread _id_2B5D();
    level thread _id_2C54();
}

_id_3F78( var_0, var_1, var_2 )
{
    if ( _func_0012( level._id_2B6A ) )
    {
        self _meth_80CA( &"KILLSTREAKS_NUKE_ALREADY_INBOUND" );
        return 0;
    }

    if ( _id_0454::_id_246D() && ( !_func_0012( level._id_1F27 ) || !level._id_1F27 ) )
        return 0;

    if ( !_func_0012( var_2 ) )
        var_2 = 1;

    thread _id_1548( var_2 );
    self notify( "used_nuke" );
    _id_044A::_id_26FD( "nuke", self._id_01A8 );
    return 1;
}

_id_1303( var_0, var_1 )
{
    level endon( "nuke_cancelled" );
    _id_047D::_id_4349( var_0 );
    thread [[ var_1 ]]();
}

_id_1548( var_0 )
{
    level endon( "nuke_cancelled" );
    level._id_2B6B._id_01C2 = self;
    level._id_2B6B._id_0278 = self._id_01BC["team"];
    level._id_2B6A = 1;
    level._id_2FBB = _func_001D( "ui_bomb_timer" );
    _func_0017( "ui_bomb_timer", 4 );

    if ( level._id_3D7E )
        thread _id_0454::_id_3D8C( "used_nuke", self, self._id_0278 );
    else if ( !level._id_1FB0 )
        self _meth_80CA( &"KILLSTREAKS_FRIENDLY_TACTICAL_NUKE" );

    level thread _id_1303( level._id_2B6F - 3.3, ::_id_2B6E );
    level thread _id_1303( level._id_2B6F, ::_id_2B6D );
    level thread _id_1303( level._id_2B6F, ::_id_2B6C );
    level thread _id_1303( level._id_2B6F, ::_id_2B67 );
    level thread _id_1303( level._id_2B6F + 0.25, ::_id_2B70 );
    level thread _id_1303( level._id_2B6F + 1.5, ::_id_2B63 );
    level thread _id_1303( level._id_2B6F + 1.5, ::_id_2B65 );
    level thread _id_2B5F();
    level thread _id_40AB();

    if ( level._id_0DC9 && var_0 )
        level thread _id_0DCA( self );

    if ( !_func_0012( level._id_2B5B ) )
    {
        level._id_2B5B = _func_002D( "script_origin", ( 0, 0, 0 ) );
        level._id_2B5B _meth_82E8();
    }

    if ( !_func_0012( level._id_2B5E ) )
    {
        level._id_2B5E = _func_002D( "script_origin", ( 0, 0, 1 ) );
        level._id_2B5E _meth_82E8();
    }

    for ( var_1 = level._id_2B6F; var_1 > 0; var_1-- )
    {
        level._id_2B5B _meth_82D3( "ui_mp_nukebomb_timer" );
        wait 1.0;
    }
}

_id_0DCA( var_0 )
{
    var_0 _id_0362::_id_435E( "death", "disconnect" );

    if ( _func_0012( var_0 ) && level._id_0DC9 == 2 )
        var_0 thread _id_04AB::_id_1689( 0, 0 );

    var_1 = 0;

    if ( _func_0012( level._id_2FBB ) )
        var_1 = level._id_2FBB;

    _func_0017( "ui_bomb_timer", var_1 );
    level._id_2B6A = undefined;
    level notify( "nuke_cancelled" );
}

_id_2B6E()
{
    level endon( "nuke_cancelled" );

    if ( _func_0012( level._id_2B5E ) )
        level._id_2B5E _meth_82D3( "nuke_incoming" );
}

_id_2B6D()
{
    level endon( "nuke_cancelled" );

    if ( _func_0012( level._id_2B5E ) )
    {
        level._id_2B5E _meth_82D3( "nuke_explosion" );
        level._id_2B5E _meth_82D3( "nuke_wave" );
    }
}

_id_2B67()
{
    level endon( "nuke_cancelled" );
    var_0 = 0;

    if ( _func_0012( level._id_2FBB ) )
        var_0 = level._id_2FBB;

    _func_0017( "ui_bomb_timer", var_0 );
    level._id_2B64 = 1;
    var_1 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
    {
        var_2 = var_1[var_7];
        var_3 = _func_0066( var_2._id_002F );
        var_3 = ( var_3[0], var_3[1], 0 );
        var_3 = _func_005F( var_3 );
        var_4 = 5000;
        var_5 = _func_002D( "script_model", var_2._id_01A8 + var_3 * var_4 );
        var_5 _meth_802C( "tag_origin" );
        var_5._id_002F = ( 0, var_2._id_002F[1] + 180, 90 );
        var_5 thread _id_2B66( var_2 );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_2B66( var_0 )
{
    level endon( "nuke_cancelled" );
    var_0 endon( "disconnect" );
    _id_0362::_id_4341();
    _func_0085( level._id_0514["nuke_flash"], self, "tag_origin", var_0 );
}

_id_2B5F()
{
    level endon( "nuke_cancelled" );
    level waittill( "spawning_intermission" );
    var_0 = _func_00E0( "mp_global_intermission", "classname" );
    var_0 = var_0[0];
    var_1 = _func_0064( var_0._id_002F );
    var_2 = _func_0065( var_0._id_002F );
    _func_007E( level._id_0514["nuke_aftermath"], var_0._id_01A8, var_1, var_2 );
}

_id_2B6C()
{
    level endon( "nuke_cancelled" );
    _func_003A( 1.0, 0.25, 0.5 );
    level waittill( "nuke_death" );
    _func_003A( 0.25, 1, 2.0 );
}

_id_2B70()
{
    level endon( "nuke_cancelled" );
    level._id_2B71 = 1;
    _func_0133( "mpnuke", 3 );
    level waittill( "nuke_death" );
    _func_0133( level._id_2B72, 5 );
    _func_0137( level._id_2B72 );
}

_id_2B63()
{
    level endon( "nuke_cancelled" );
    level notify( "nuke_death" );
    _id_047D::_id_43A9();
    _func_0073( 1 );
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( level._id_3D7E )
        {
            if ( _func_0012( level._id_2B6B._id_0278 ) && var_1._id_0278 == level._id_2B6B._id_0278 )
                continue;
        }
        else if ( _func_0012( level._id_2B6B._id_01C2 ) && var_1 == level._id_2B6B._id_01C2 )
            continue;

        var_1._id_2B62 = 1;

        if ( _func_00E5( var_1 ) )
            var_1 thread _id_0470::_id_18F2( level._id_2B6B._id_01C2, level._id_2B6B._id_01C2, 999999, 0, "MOD_EXPLOSIVE", "nuke_mp", var_1._id_01A8, var_1._id_01A8, "none", 0, 0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level thread _id_2B5C();
    level._id_2B6A = undefined;
}

_id_2B65()
{
    level endon( "nuke_cancelled" );
    level waittill( "nuke_death" );
}

_id_2B5C()
{
    level endon( "game_ended" );
    level notify( "nuke_EMPJam" );
    level endon( "nuke_EMPJam" );

    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
        {
            if ( level._id_2B6B._id_0278 != level._id_3D88[var_0] )
            {
                level _id_04AB::_id_137C( level._id_2B6B._id_01C2, level._id_3D88[var_0] );
                level._id_3D89[level._id_3D88[var_0]] = 1;
            }
        }
    }
    else if ( level._id_3D7E )
    {
        level _id_04AB::_id_137C( level._id_2B6B._id_01C2, _id_0454::_id_1D71( level._id_2B6B._id_0278 ) );
        level._id_3D89[_id_0454::_id_1D71( level._id_2B6B._id_0278 )] = 1;
    }
    else
    {
        level _id_04AB::_id_137C( level._id_2B6B._id_01C2, _id_0454::_id_1D71( level._id_2B6B._id_0278 ) );
        level._id_3D89[level._id_2B6B._id_0278] = 1;
        level._id_3D89[_id_0454::_id_1D71( level._id_2B6B._id_0278 )] = 1;
    }

    level notify( "nuke_emp_update" );
    level thread _id_24E8();
    _id_047D::_id_4349( level._id_2B68 );

    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
        {
            if ( level._id_2B6B._id_0278 != level._id_3D88[var_0] )
                level._id_3D89[level._id_3D88[var_0]] = 0;
        }
    }
    else if ( level._id_3D7E )
        level._id_3D89[_id_0454::_id_1D71( level._id_2B6B._id_0278 )] = 0;
    else
    {
        level._id_3D89[level._id_2B6B._id_0278] = 0;
        level._id_3D89[_id_0454::_id_1D71( level._id_2B6B._id_0278 )] = 0;
    }

    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( level._id_3D7E && var_2._id_0278 == level._id_2B6B._id_0278 )
            continue;

        var_2._id_2B62 = undefined;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level notify( "nuke_emp_update" );
    level notify( "nuke_emp_ended" );
}

_id_24E8()
{
    level notify( "keepNukeEMPTimeRemaining" );
    level endon( "keepNukeEMPTimeRemaining" );
    level endon( "nuke_emp_ended" );

    for ( level._id_2B69 = _func_0045( level._id_2B68 ); level._id_2B69; level._id_2B69-- )
        wait 1.0;
}

_id_2B5D()
{
    level endon( "game_ended" );

    for (;;)
    {
        level _id_0362::_id_4373( "joined_team", "nuke_emp_update" );
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( var_1._id_0278 == "spectator" )
                continue;

            if ( level._id_3D7E )
            {
                if ( _func_0012( level._id_2B6B._id_0278 ) && var_1._id_0278 == level._id_2B6B._id_0278 )
                    continue;
            }
            else if ( _func_0012( level._id_2B6B._id_01C2 ) && var_1 == level._id_2B6B._id_01C2 )
                continue;

            if ( !level._id_3D89[var_1._id_0278] && !var_1 _id_0454::_id_23C6() )
            {
                var_1 _meth_80AF( 0 );
                continue;
            }

            var_1 _meth_80AF( 1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( level._id_3D89[self._id_0278] )
        {
            if ( level._id_3D7E )
                self _meth_80AF( 1 );
            else if ( !_func_0012( level._id_2B6B._id_01C2 ) || _func_0012( level._id_2B6B._id_01C2 ) && self != level._id_2B6B._id_01C2 )
                self _meth_80AF( 1 );
        }

        if ( _func_0012( level._id_2B64 ) )
            self _meth_8147( level._id_2B72, 0 );
    }
}

_id_40AB()
{
    level endon( "game_ended" );
    level endon( "disconnect" );
    level endon( "nuke_cancelled" );
    level endon( "nuke_death" );
    var_0 = level._id_2B6F * 1000 + _func_0020();
    _func_0015( "ui_nuke_end_milliseconds", var_0 );
    level waittill( "host_migration_begin" );
    var_1 = _id_047D::_id_43A9();

    if ( var_1 > 0 )
        _func_0015( "ui_nuke_end_milliseconds", var_0 + var_1 );
}
