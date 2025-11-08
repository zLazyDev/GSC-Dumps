
_id_21FD()
{
    if ( level._id_3D7E && !_func_0012( level.nobuddyspawns ) )
    {
        if ( !_func_0012( level._id_0AA3 ) )
            level._id_0AA3 = [];

        level thread _id_2C5C();
        level thread _id_2C54();
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connecting", var_0 );
        var_0 thread _id_2C08();
        var_0 thread _id_2C1A();
    }
}

_id_2C5C()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "player_spawned", var_0 );

        if ( !_func_0161( var_0 ) )
        {
            var_0._id_2449 = undefined;

            if ( var_0 _id_43C8() )
            {
                if ( !var_0 _id_1FD6() )
                {
                    var_0._id_1931 = 0;
                    var_0 _id_18D6();
                }

                continue;
            }

            var_0 leavebattlebuddysystem();
        }
    }
}

_id_2C08()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "luinotifyserver", var_0, var_1 );

        if ( var_0 == "battlebuddy_update" )
        {
            var_2 = !_id_43C8();
            self _meth_80B7( "enableBattleBuddy", var_2 );

            if ( var_2 )
                _id_18D6();
            else
                leavebattlebuddysystem();

            continue;
        }

        if ( var_0 == "team_select" && self._id_1FEE )
        {
            var_3 = _id_43C8();
            leavebattlebuddysystem();
            self _meth_80B7( "enableBattleBuddy", var_3 );
        }
    }
}

_id_2C1A()
{
    self waittill( "disconnect" );
    leavebattlebuddysystemdisconnect();
}

_id_4333()
{
    _id_0454::_id_410A( "spectator" );
    self._id_00E0 = self._id_0AA1 _meth_807B();
    self _meth_833E();
    self _meth_8131( "cam_scene_name", "over_shoulder" );
    self _meth_8131( "cam_scene_lead", self._id_0AA1 _meth_807B() );
    _id_4322();
}

_id_4413()
{
    self endon( "disconnect" );
    self endon( "abort_battlebuddy_spawn" );
    self endon( "teamSpawnPressed" );
    level endon( "game_ended" );
    self _meth_8131( "ui_battlebuddy_showButtonPrompt", 1 );
    self _meth_8150( "respawn_random", "+usereload" );
    wait 0.5;
    self waittill( "respawn_random" );
    self _meth_8131( "ui_battlebuddy_timer_ms", 0 );
    self _meth_8131( "ui_battlebuddy_showButtonPrompt", 0 );
    _id_3796();
}

_id_3796()
{
    _id_0F33();
    self._id_2449 = undefined;
    self notify( "randomSpawnPressed" );
    _id_0F0B();
}

_id_4322()
{
    self endon( "randomSpawnPressed" );
    level endon( "game_ended" );
    self._id_2449 = undefined;
    thread _id_4413();

    if ( _func_0012( self._id_0AA2 ) )
    {
        var_0 = 4000 - ( _func_0020() - self._id_0AA2 );

        if ( var_0 < 2000 )
            var_0 = 2000;
    }
    else
        var_0 = 4000;

    var_1 = _id_0E9A();

    if ( var_1._id_3BB4 == -1 || var_1._id_3BB4 == -3 )
        self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "err_combat" );
    else
        self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "err_pos" );

    _id_411F( var_0 );

    for ( var_1 = _id_0E9A(); var_1._id_3BB4 != 0; var_1 = _id_0E9A() )
    {
        if ( var_1._id_3BB4 == -1 || var_1._id_3BB4 == -3 )
        {
            self _meth_8131( "ui_battlebuddy_status", "wait_combat" );
            self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "err_combat" );
        }
        else if ( var_1._id_3BB4 == -2 )
        {
            self _meth_8131( "ui_battlebuddy_status", "wait_pos" );
            self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "err_pos" );
        }

        wait 0.5;
    }

    self._id_2449 = 1;
    thread _id_147B();
    self _meth_812A( "copycat_steal_class" );
    self notify( "teamSpawnPressed" );
}

_id_0F33()
{
    self _meth_8131( "ui_battlebuddy_status", "none" );
    self _meth_8131( "ui_battlebuddy_showButtonPrompt", 0 );

    if ( _func_0012( self._id_0AA1 ) )
        self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "none" );
}

_id_147C( var_0 )
{
    _id_0454::_id_36E4( "waiting_info", var_0, undefined, undefined, undefined, undefined, undefined, undefined, 1 );
}

_id_147B()
{
    _id_0F33();

    if ( _func_0012( self._id_0AA1 ) )
    {
        self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "on_you" );
        wait 1.5;
        self._id_0AA1 _meth_8131( "ui_battlebuddy_status", "none" );
    }
}

_id_0E9A()
{
    var_0 = _func_00E3();

    if ( !_func_0012( self._id_0AA1 ) )
        return var_0;

    if ( _id_0493::_id_2427( self._id_0AA1 ) )
        var_0._id_3BB4 = -1;
    else
    {
        var_1 = _id_0493::_id_18E1( self._id_0AA1 );

        if ( _func_0012( var_1 ) )
        {
            var_2 = _func_00E3();
            var_2._id_27F1 = 18;
            var_2._id_11BB = 0;

            if ( !_id_0493::_id_243B( self._id_0AA1, var_1, var_2 ) )
                var_0._id_3BB4 = -3;
            else
            {
                var_0._id_3BB4 = 0;
                var_0._id_01A8 = var_1;
                var_0._id_002F = ( 0, self._id_0AA1._id_002F[1], 0 );
            }
        }
        else
            var_0._id_3BB4 = -2;
    }

    return var_0;
}

_id_0F0B()
{
    thread _id_0494::_id_3739();
    self._id_00E0 = -1;
    _id_0454::_id_410A( "dead" );
    self _meth_833F();
    self._id_2449 = undefined;
    self _meth_8131( "cam_scene_name", "unknown" );
    self notify( "abort_battlebuddy_spawn" );
}

_id_411F( var_0 )
{
    self endon( "disconnect" );
    self endon( "abort_battlebuddy_spawn" );
    self endon( "teamSpawnPressed" );
    var_1 = var_0 * 0.001;
    self _meth_8131( "ui_battlebuddy_timer_ms", var_0 + _func_0020() );
    wait( var_1 );
    self _meth_8131( "ui_battlebuddy_timer_ms", 0 );
}

_id_43C8()
{
    return self _meth_80B2( "enableBattleBuddy" );
}

_id_1FD6()
{
    return _func_0012( self._id_0AA1 );
}

_id_2A55()
{
    return _id_43C8() && !_id_1FD6();
}

_id_2471( var_0 )
{
    return self != var_0 && self._id_0278 == var_0._id_0278 && var_0 _id_2A55();
}

_id_2CF7( var_0 )
{
    _id_31D7( var_0 );
    self._id_0AA1 = var_0;
    var_0._id_0AA1 = self;
    self _meth_8131( "ui_battlebuddy_idx", var_0 _meth_807B() );
    var_0 _meth_8131( "ui_battlebuddy_idx", self _meth_807B() );
}

_id_1E52()
{
    return level._id_0AA3[self._id_0278];
}

_id_06CA( var_0 )
{
    if ( !_func_0012( level._id_0AA3[var_0._id_0278] ) )
        level._id_0AA3[var_0._id_0278] = var_0;
    else if ( level._id_0AA3[var_0._id_0278] != var_0 )
        return;
}

_id_31D7( var_0 )
{
    if ( _func_0012( var_0._id_0278 ) && _func_0012( level._id_0AA3[var_0._id_0278] ) && var_0 == level._id_0AA3[var_0._id_0278] )
        level._id_0AA3[var_0._id_0278] = undefined;
}

_id_18D6()
{
    if ( level._id_2C49 )
    {
        self._id_1920 = self _meth_8162();

        if ( self._id_1920.size >= 1 )
        {
            var_0 = self._id_1920;

            for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
            {
                var_1 = var_0[var_2];

                if ( _id_2471( var_1 ) )
                    _id_2CF7( var_1 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    if ( !_id_1FD6() )
    {
        var_1 = _id_1E52();

        if ( _func_0012( var_1 ) && _id_2471( var_1 ) )
            _id_2CF7( var_1 );
        else
        {
            _id_06CA( self );
            self _meth_8131( "ui_battlebuddy_idx", -1 );
        }
    }
}

_id_0F32()
{
    if ( !_func_00E5( self ) )
        _id_3796();

    self _meth_8131( "ui_battlebuddy_idx", -1 );
    self._id_0AA1 = undefined;
}

leavebattlebuddysystem()
{
    if ( _id_1FD6() )
    {
        var_0 = self._id_0AA1;
        _id_0F32();
        self _meth_80B7( "enableBattleBuddy", 0 );
        var_0 _id_0F32();
        var_0 _id_18D6();
    }
    else
    {
        _id_31D7( self );
        self _meth_8131( "ui_battlebuddy_idx", -1 );
    }
}

leavebattlebuddysystemdisconnect()
{
    if ( _id_1FD6() )
    {
        var_0 = self._id_0AA1;
        var_0 _id_0F32();
        var_0 _id_18D6();
        var_0 _id_0F33();
    }
    else
    {
        var_1 = level._id_0AA3;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( var_2 == self )
            {
                level._id_0AA3[var_3] = undefined;
                break;
            }
        }

        __asm_var_clear( 2 )
    }
}
