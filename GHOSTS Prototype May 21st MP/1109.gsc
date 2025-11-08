
_id_21FD()
{
    level._id_27C9 = 4;
    level._id_44D4 = 128;
    level._id_44D0 = 256;
    level._id_44D3 = 72;
    level._id_44D2 = 5;
    level._id_44D1 = 35;
    level._id_0FE1 = 0.75;
    level._id_44D5 = 35;
    thread _id_2C54();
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
        var_0 = self _meth_8140();
        self._id_44D6 = [];
        thread _id_445A();
        thread _id_4431();
        thread _id_4432();
    }
}

_id_445A()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "projectile_impact", var_0, var_1, var_2 );

        if ( var_0 != "xm45_mp" )
            continue;

        var_3 = _id_3A6A( var_1 );
        _id_2789( var_3 );
        var_3 thread _id_4424();
        thread _id_4412( var_3 );
    }
}

_id_4424()
{
    self endon( "delete" );
    self waittill( "death" );

    if ( _func_0012( self ) )
        self._id_01AB _id_13E7( self, 1 );

    wait 1;

    if ( _func_0012( self._id_250A ) )
        self._id_2509 _meth_802B();
}

_id_4412( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    wait 1;

    if ( !_func_0012( var_0 ) )
        return;

    for (;;)
    {
        var_0._id_028B waittill( "trigger", var_1 );

        if ( !_func_0012( var_0 ) )
            return;

        if ( _func_0012( var_1._id_01AB ) )
            continue;

        if ( var_1 == var_0._id_01AB )
            continue;

        if ( level._id_3D7E && var_1._id_0278 == var_0._id_01AB._id_0278 )
            continue;

        _id_13E7( var_0 );
    }
}

_id_3A6A( var_0 )
{
    var_1 = _func_002D( "script_model", var_0 );
    var_2 = _func_002D( "trigger_radius", var_0, 0, level._id_44D4, level._id_44D3 );
    var_1._id_028B = var_2;
    var_1._id_010C = level._id_44D5;
    var_1._id_0278 = self._id_0278;
    var_1._id_01AB = self;
    var_1 _meth_8177( 1 );
    var_1._id_0B69 = var_1 thread _id_0497::_id_10E8( "projectile_bouncing_betty_grenade_bombsquad", "tag_origin", self );
    var_1._id_250A = _func_002D( "script_model", var_0 + ( 0, 0, 65 ) );
    var_1._id_250A _meth_833C( "explosive" );
    var_1._id_250A _meth_800F( var_1 );
    var_1 _meth_802C( "projectile_bouncing_betty_grenade" );
    var_1._id_008D = 0;
    var_1 thread _id_28C4();
    return var_1;
}

_id_2789( var_0 )
{
    if ( self._id_44D6.size < level._id_27C9 )
        self._id_44D6[self._id_44D6.size] = var_0;
    else
    {
        _id_13E7( self._id_44D6[0], 1 );
        self._id_44D6[self._id_44D6.size] = var_0;
    }
}

_id_13E7( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        return;

    if ( _func_0012( var_0._id_028B ) )
        var_0._id_028B _meth_802B();

    var_0 _meth_82D3( "xm45_trigger" );

    if ( !_func_0012( var_1 ) || var_1 == 0 )
    {
        wait 0.5;
        wait( _func_003C( 0.5 ) );
    }

    if ( !_func_0012( var_0 ) )
        return;

    _func_007E( level._id_28BE, var_0._id_01A8 );
    self _meth_82D3( "explo_mine" );
    _func_008C( var_0._id_01A8 + ( 0, 0, 10 ), level._id_44D0, level._id_44D1, level._id_44D2, var_0, "MOD_EXPLOSIVE", "xm45_mp" );
    var_0 thread _id_0490::_id_1F06();
    var_2 = var_0._id_01AB;
    var_0 notify( "death" );
    var_0 _meth_802B();
    var_2 _id_3200();
}

_id_3200()
{
    var_0 = [];
    var_1 = self._id_44D6;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2 ) )
            continue;

        var_0[var_0.size] = var_2;
    }

    __asm_var_clear( 2 )
    self._id_44D6 = var_0;
}

_id_4431()
{
    self waittill( "death" );
    var_0 = self._id_44D6;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0012( var_1._id_028B ) )
            var_1._id_028B _meth_802B();

        var_1 notify( "death" );
        var_1 notify( "delete" );
        var_1 _meth_802B();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_4432()
{
    self waittill( "disconnect" );
    var_0 = self._id_44D6;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0012( var_1 ) )
        {
            if ( _func_0012( var_1._id_028B ) )
                var_1._id_028B _meth_802B();

            var_1 notify( "death" );
            var_1 notify( "delete" );
            var_1 _meth_802B();
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_28C4()
{
    wait 0.05;

    if ( !_func_0012( self ) )
        return;

    var_0["friendly"] = _func_0083( level._id_28BC["friendly"], self _meth_806E( "tag_fx" ) + ( 0, 0, 1.5 ) );
    var_0["enemy"] = _func_0083( level._id_28BC["enemy"], self _meth_806E( "tag_fx" ) + ( 0, 0, 1.5 ) );
    thread _id_28C5( var_0 );
    self waittill( "death" );
    var_0["friendly"] _meth_802B();
    var_0["enemy"] _meth_802B();
}

_id_28C5( var_0 )
{
    self endon( "death" );
    var_1 = self._id_01AB._id_0278;
    wait 0.05;
    _func_0084( var_0["friendly"] );
    _func_0084( var_0["enemy"] );

    for (;;)
    {
        var_0["friendly"] _meth_82E8();
        var_0["enemy"] _meth_82E8();
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( level._id_3D7E )
            {
                if ( var_3._id_0278 == var_1 )
                    var_0["friendly"] _meth_8328( var_3 );
                else
                    var_0["enemy"] _meth_8328( var_3 );

                continue;
            }

            if ( var_3 == self._id_01AB )
            {
                var_0["friendly"] _meth_8328( var_3 );
                continue;
            }

            var_0["enemy"] _meth_8328( var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level _id_0362::_id_4373( "joined_team", "player_spawned" );
    }
}
