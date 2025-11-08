
_id_21FD()
{

}

_id_384E( var_0, var_1 )
{
    if ( _id_0443::_id_23D0() )
        return;

    if ( var_0 == "MOD_EXPLOSIVE" || var_0 == "MOD_GRENADE" || var_0 == "MOD_GRENADE_SPLASH" || var_0 == "MOD_PROJECTILE" || var_0 == "MOD_PROJECTILE_SPLASH" )
    {
        if ( var_1 > 10 )
        {
            if ( _func_0012( self._id_384F ) && self._id_384F )
                self _meth_8070( "frag_grenade_mp", self._id_384F );
            else
                self _meth_8070( "frag_grenade_mp", 0.5 );
        }
    }
}

_id_1700()
{
    self waittill( "death" );
    waittillframeend;
    self notify( "end_explode" );
}

_id_1F06()
{
    thread _id_1700();
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    _func_00AA( "grenade_rumble", var_0 );
    _func_008F( 0.5, 0.75, var_0, 800 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 600 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_141C( var_0 )
{
    self notify( "dirtEffect" );
    self endon( "dirtEffect" );
    self endon( "disconnect" );
    var_1 = _func_005F( _func_0066( self._id_002F ) );
    var_2 = _func_005F( _func_0065( self._id_002F ) );
    var_3 = _func_005F( var_0 - self._id_01A8 );
    var_4 = _func_005D( var_3, var_1 );
    var_5 = _func_005D( var_3, var_2 );
    var_6 = [ "death", "damage" ];

    if ( var_4 > 0 && var_4 > 0.5 && self _meth_80F3() != "iw6_riotshield_mp" )
    {
        self _meth_8131( "ui_screen_effects_dirt_center", 1 );

        if ( _func_00E5( self ) )
            _id_0362::_id_4360( var_6, 2.0 );
    }
    else if ( _func_0047( var_4 ) < 0.866 )
    {
        if ( var_5 > 0 )
        {
            self _meth_8131( "ui_screen_effects_dirt_right", 1 );

            if ( _func_00E5( self ) )
                _id_0362::_id_4360( var_6, 2.0 );
        }
        else
        {
            self _meth_8131( "ui_screen_effects_dirt_left", 1 );

            if ( _func_00E5( self ) )
                _id_0362::_id_4360( var_6, 2.0 );
        }
    }
}

_id_0B31( var_0 )
{
    self notify( "bloodEffect" );
    self endon( "bloodEffect" );
    self endon( "disconnect" );
    var_1 = _func_005F( _func_0066( self._id_002F ) );
    var_2 = _func_005F( _func_0065( self._id_002F ) );
    var_3 = _func_005F( var_0 - self._id_01A8 );
    var_4 = _func_005D( var_3, var_1 );
    var_5 = _func_005D( var_3, var_2 );
    var_6 = [ "death", "damage" ];

    if ( var_4 > 0 && var_4 > 0.5 )
    {
        self _meth_8131( "ui_screen_effects_blood_center", 1 );

        if ( _func_00E5( self ) )
            _id_0362::_id_4360( var_6, 7.0 );
    }
    else if ( _func_0047( var_4 ) < 0.866 )
    {
        if ( var_5 > 0 )
        {
            self _meth_8131( "ui_screen_effects_blood_right", 1 );

            if ( _func_00E5( self ) )
                _id_0362::_id_4360( var_6, 7.0 );
        }
        else
        {
            self _meth_8131( "ui_screen_effects_blood_left", 1 );

            if ( _func_00E5( self ) )
                _id_0362::_id_4360( var_6, 7.0 );
        }
    }
}

_id_0B32()
{
    self endon( "disconnect" );
    wait 0.5;
    self _meth_8131( "ui_screen_effects_blood_melee", 1 );

    if ( _func_00E5( self ) )
        _id_0362::_id_4385( "death", 1.5 );
}

_id_0D4B()
{
    thread _id_1700();
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    _func_00AA( "grenade_rumble", var_0 );
    _func_008F( 0.4, 0.75, var_0, 512 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 512 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0A82()
{
    var_0 = self._id_01A8;
    _func_00AA( "grenade_rumble", var_0 );
    _func_008F( 0.4, 0.5, var_0, 512 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 512 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0925()
{
    var_0 = self._id_01A8;
    _func_00AA( "artillery_rumble", self._id_01A8 );
    _func_008F( 0.7, 0.5, self._id_01A8, 800 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 600 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3BD2( var_0 )
{
    _func_00AA( "grenade_rumble", var_0 );
    _func_008F( 1.0, 0.6, var_0, 2000 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 1000 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0756( var_0 )
{
    _func_00AA( "artillery_rumble", var_0 );
    _func_008F( 0.7, 0.75, var_0, 1000 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 _id_0454::_id_246D() )
            continue;

        if ( _func_0055( var_0, var_2._id_01A8 ) > 900 )
            continue;

        if ( var_2 _meth_8083( var_0 ) )
            var_2 thread _id_141C( var_0 );

        var_2 _meth_8132( "ui_hud_shake", 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}
