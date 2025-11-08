
_id_1E95( var_0 )
{
    var_1 = level._id_22F6._id_0E55[var_0];
    thread _id_1260();

    switch ( var_1 )
    {
        case "ch_intel_headshots":
            thread _id_22FD( var_0 );
            return;
        case "ch_intel_kills":
            thread _id_22FF( var_0 );
            return;
        case "ch_intel_knifekill":
            thread _id_2300( var_0 );
            return;
        case "ch_intel_explosivekill":
            thread _id_22F5( var_0 );
            return;
        case "ch_intel_crouchkills":
            thread _id_22F7( var_0 );
            return;
        case "ch_intel_pronekills":
            thread _id_2301( var_0 );
            return;
        case "ch_intel_backshots":
            thread _id_22F4( var_0 );
            return;
        case "ch_intel_target":
            thread _id_2304( var_0 );
            return;
        case "ch_intel_jumpshot":
            thread _id_22FE( var_0 );
            return;
        case "ch_intel_secondarykills":
            thread _id_2302( var_0 );
            return;
        case "ch_intel_foundshot":
            thread _id_22FC( var_0 );
            return;
        case "ch_intel_tbag":
            thread _id_2305( var_0 );
            return;
        default:
    }
}

_id_1260()
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "intel_challenge_complete" );
    self endon( "intel_failed" );
    self waittill( "death" );

    if ( _func_0012( self._id_3D6E ) )
    {
        if ( _func_0012( self._id_2EF9 ) )
        {
            self._id_2EF9 _meth_8132( "ui_intelActiveIndex", -1 );
            self._id_2EF9 _meth_8132( "ui_intelTargetPlayer", -1 );

            if ( _func_0012( self._id_2EF9._id_3D6E ) )
                _func_00CE( self._id_2EF9._id_3D6E );

            self._id_2EF9 = undefined;
        }

        _func_00CE( self._id_3D6E );
    }

    self _meth_8132( "ui_intelActiveIndex", -1 );
    self _meth_8132( "ui_intelTargetPlayer", -1 );
    thread _id_047F::_id_3AAA( "ch_intel_failed" );
}

_id_22FD( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( var_6 == "MOD_HEAD_SHOT" )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_22FF( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill" );
        var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_067D( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );

    if ( !_id_0454::_id_2430( var_0 ) )
        var_0 waittill( "spawned" );

    var_1 = _id_0477::_id_1D54();
    _func_00CD( var_1, "invisible", ( 0, 0, 0 ), "compass_objpoint_enemy_target", self );
    _func_00D3( var_1, var_0 );
    _func_00CF( var_1, "active" );
    _func_00D0( var_1, "compass_objpoint_enemy_target" );
    _func_00D5( var_1, self _meth_807B() );
    return var_1;
}

_id_440C( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "intel_challenge_complete" );
    self endon( "intel_failed" );
    self waittill( "death", var_1 );

    if ( !_func_00F1( var_1 ) && _func_0012( var_1._id_01AB ) )
        var_1 = var_1._id_01AB;

    if ( var_1 == var_0 )
    {
        var_0 thread _id_047F::_id_3AAA( "killedTheHunter", 500 );
        var_0 thread _id_04B6::_id_1E9F( "airdrop_assault", 0, 0, self );
        var_0 thread _id_048D::_id_1EAD( "intel", 500 );

        if ( _func_0012( var_0._id_3D6E ) )
            _func_00CE( var_0._id_3D6E );
    }
}

_id_2156( var_0 )
{
    level endon( "game_ended" );
    self endon( "intel_challenge_complete" );
    self endon( "intel_failed" );
    self endon( "death" );
    var_1 = self._id_3D6E;
    self waittill( "disconnect" );

    if ( _func_0012( var_0 ) )
    {
        var_0 _meth_8132( "ui_intelActiveIndex", -1 );
        var_0 _meth_8132( "ui_intelTargetPlayer", -1 );
        _func_00CE( var_0._id_3D6E );
    }

    _func_00CE( var_1 );
}

_id_2304( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received" );
    var_4 = undefined;
    var_5 = 0;

    if ( level._id_2A31 )
    {
        var_6 = level._id_3D88;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( var_7 != self._id_0278 )
                var_5 += level._id_3D80[var_7];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        var_9 = _id_0454::_id_1D71( self._id_0278 );
        var_5 = level._id_3D80[var_9];
    }

    if ( var_5 > 1 )
        var_10 = _func_003D( 1, var_5 );
    else
        var_10 = 1;

    var_11 = 0;
    var_12 = level._id_2EEE;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];

        if ( var_13._id_0278 == self._id_0278 )
            continue;

        var_11++;

        if ( var_11 >= var_10 )
            var_4 = var_13;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_4 ) )
    {
        _id_0481::_id_0A23( var_0 );
        return;
    }

    var_15 = var_4._id_0186;
    self._id_2EF9 = var_4;
    var_16 = _id_067D( var_4 );
    self._id_3D6E = var_16;
    self _meth_8132( "ui_intelTargetPlayer", var_4 _meth_807B() );
    self _meth_8132( "ui_intelActiveIndex", var_0 );
    var_4 _meth_8132( "ui_intelActiveIndex", 1337 );
    var_4 _meth_8132( "ui_intelTargetPlayer", self _meth_807B() );
    var_16 = var_4 _id_067D( self );
    var_4._id_3D6E = var_16;
    thread _id_3D68( var_4, var_0 );
    thread _id_440C( var_4 );
    thread _id_2156( var_4 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_17 );

        if ( var_17 == var_4 )
            var_1++;
    }

    var_4 _meth_8132( "ui_intelActiveIndex", -1 );
    var_4 _meth_8132( "ui_intelTargetPlayer", -1 );
    self._id_2EF9 = undefined;

    if ( _func_0012( self._id_3D6E ) )
        _func_00CE( self._id_3D6E );

    if ( _func_0012( var_4._id_3D6E ) )
        _func_00CE( var_4._id_3D6E );

    self notify( "intel_challenge_complete" );
    _id_0481::_id_0A23( var_0 );
}

_id_3D68( var_0, var_1 )
{
    self endon( "death" );
    self endon( "intel_challenge_complete" );
    self endon( "intel_failed" );
    self endon( "disconnect" );
    var_0 waittill( "disconnect" );
    self _meth_8132( "ui_intelActiveIndex", -1 );
    self _meth_8132( "ui_intelTargetPlayer", -1 );
    self._id_2EF9 = undefined;
    _func_00CE( self._id_3D6E );
    _id_0481::_id_0A23( var_1 );
    self notify( "intel_challenge_complete" );
}

_id_22F7( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5 );

        if ( self _meth_806A() == "crouch" )
        {
            if ( _id_0454::_id_2401( var_5 ) && !_id_0454::_id_23FB( var_5 ) )
                continue;

            var_1++;
        }
    }

    _id_0481::_id_0A23( var_0 );
}

_id_22FC( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5 );

        if ( !_func_006C( var_5, self._id_26CA ) && !_func_006C( var_5, self._id_26D1 ) && !_id_0454::_id_2401( var_5 ) )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_2302( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5 );

        if ( _id_0454::_id_23AB( var_5 ) )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_22F4( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( _id_0454::_id_2401( var_5 ) && !_id_0454::_id_23FB( var_5 ) )
            continue;

        var_7 = var_4._id_081F[1];
        var_8 = self._id_0820[1];
        var_9 = _func_0052( var_7 - var_8 );

        if ( _func_0047( var_9 ) < 45 )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_22FE( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( _id_0454::_id_2401( var_5 ) && !_id_0454::_id_23FB( var_5 ) )
            continue;

        if ( !self _meth_810A() )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_2300( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( var_6 == "MOD_MELEE" )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_22F5( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( _id_0454::_id_2401( var_5 ) && !_id_0454::_id_23FB( var_5 ) )
            continue;

        if ( var_5 == "throwingknife_mp" )
            continue;

        if ( var_6 == "MOD_EXPLOSIVE" || var_6 == "MOD_GRENADE" || var_6 == "MOD_GRENADE_SPLASH" || var_6 == "MOD_PROJECTILE" || var_6 == "MOD_IMPACT" )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_2301( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_1 = 0;
    var_2 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_3 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_3 + "_received", var_2 );
    self _meth_8132( "ui_intelActiveIndex", var_0 );

    while ( var_1 < var_2 )
    {
        self waittill( "got_a_kill", var_4, var_5, var_6 );

        if ( _id_0454::_id_2401( var_5 ) && !_id_0454::_id_23FB( var_5 ) )
            continue;

        if ( self _meth_806A() == "prone" )
            var_1++;
    }

    _id_0481::_id_0A23( var_0 );
}

_id_2305( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "complete" );
    self endon( "intel_failed" );
    var_1 = _func_0045( level._id_22F6._id_0E59[var_0] );
    var_2 = level._id_22F6._id_0E55[var_0];
    thread _id_047F::_id_3AAA( var_2 + "_received" );
    self _meth_8132( "ui_intelActiveIndex", var_0 );
    self waittill( "got_a_kill", var_3 );
    thread _id_4414( var_3._id_01A8, var_0 );
    wait 7;
    thread _id_0481::_id_22FB();
}

_id_4414( var_0, var_1 )
{
    self endon( "death" );
    self endon( "intel_failed" );
    var_2 = 0;

    for (;;)
    {
        while ( self _meth_806A() != "stand" )
            wait 0.05;

        self waittill( "adjustedStance" );

        while ( self _meth_806A() != "crouch" )
            wait 0.05;

        if ( _func_0056( self._id_01A8, var_0 ) < 128 )
        {
            self waittill( "adjustedStance" );

            while ( self _meth_806A() != "stand" )
                wait 0.05;

            if ( _func_0056( self._id_01A8, var_0 ) < 128 )
                var_2++;
        }

        if ( var_2 )
        {
            thread _id_0481::_id_0A23( var_1 );
            self notify( "complete" );
            return;
        }
    }
}
