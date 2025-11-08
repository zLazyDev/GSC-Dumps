
_id_06F7( var_0 )
{
    return level._id_06ED[self._id_06F5][var_0];
}

_id_35B7( var_0, var_1 )
{
    self._id_0278 = var_0;
    self._id_0016 = var_0;
    self._id_01BC["team"] = var_0;
    self._id_01AB = var_1;
    self _meth_8372( var_1 );
    self _meth_8375( var_1 );
}

_id_227D()
{
    self._id_06F5 = "player";
    self._id_01BC = [];
    self._id_1FD9 = 0;
    self._id_2388 = 0;
    self._id_238B = 1;
    self._id_43E1 = 0;
    self._id_2445 = 0;
    self._id_3A7B = 0;
    self._id_176D = self _meth_807B();
    self._id_06F4 = 0;
    self._id_06EE = 0;
    _id_22C3( 0 );
}

_id_22C3( var_0 )
{
    if ( !var_0 )
    {
        self._id_0EF0 = undefined;
        self._id_2590 = undefined;
        self._id_29D3 = undefined;
        self._id_0A1A = undefined;
        self._id_1F28 = undefined;
        self._id_0186 = undefined;
        self._id_3349 = undefined;
        self._id_2D60 = undefined;
        self._id_4481 = undefined;
        self._id_2BF7 = undefined;
        self._id_2B9E = undefined;
        self._id_3E3C = undefined;
        self._id_0E27 = undefined;
        self._id_0EEC = undefined;
        self._id_0DED = undefined;
        self._id_2512 = undefined;
        self._id_0202 = undefined;
        self._id_0201 = undefined;
        self._id_25CB = undefined;
        self._id_25C9 = undefined;
        self._id_1458 = undefined;
        self._id_1459 = undefined;
        self._id_1455 = undefined;
        self._id_1457 = undefined;
        self._id_3852 = undefined;
        self._id_3851 = undefined;
        self._id_30FD = undefined;
    }
    else
    {
        self._id_29D3 = 1;
        self._id_0A1A = 5;
        self._id_1F28 = self _meth_80D0();
        self._id_0186 = self._id_1F28;
        self._id_0202 = self._id_0278;
        self._id_0201 = "playing";
        self._id_3852 = 0;
        self._id_3851 = 0;
        self._id_30FD = 0;
        self._id_06EE = 1;
        _id_048A::_id_37A1();
        thread _id_04CB::_id_2C5C();

        if ( _id_0454::_id_23DA( self ) )
        {
            self._id_2B9E = 1;
            _id_0477::_id_225D();
            self._id_1458 = 0;
            self._id_1459 = 0;
            self._id_1455 = 0;
        }
    }

    self._id_0DEC = 0;
    self._id_1457 = 1;
}

initplayerclass()
{
    if ( _func_0012( self.class_override ) )
        self._id_0EF0 = self.class_override;
    else if ( _id_0466::_id_0C47() )
        self._id_0EF0 = "callback";
    else
        self._id_0EF0 = "class1";
}

_id_1CCC( var_0 )
{
    var_1 = undefined;

    if ( _func_0012( level._id_06F6 ) )
    {
        var_2 = level._id_06F6;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( !_func_0012( var_3._id_2388 ) || !var_3._id_2388 )
            {
                var_1 = var_3;
                var_1 _id_227D();

                if ( _func_0012( var_0 ) )
                    var_1._id_06F5 = var_0;

                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    return var_1;
}

_id_1232()
{
    thread deactivateagentdelayed();
}

deactivateagentdelayed()
{
    self notify( "deactivateAgentDelayed" );
    self endon( "deactivateAgentDelayed" );

    if ( _id_0454::_id_23DA( self ) )
        _id_0492::_id_31DD();

    wait 0.05;
    self._id_2388 = 0;
    self._id_1FD9 = 0;
    self._id_01AB = undefined;

    if ( _func_0012( self._id_1FFE ) )
    {
        self _meth_8002( self._id_1FFE );
        self._id_1FFE = undefined;
    }

    self notify( "disconnect" );
}

_id_1D65( var_0 )
{
    var_1 = 0;

    if ( !_func_0012( level._id_06F6 ) )
        return var_1;

    var_2 = level._id_06F6;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_2388 ) && var_3._id_2388 )
        {
            if ( !_func_0012( var_0 ) || var_3._id_06F5 == var_0 )
                var_1++;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1C34( var_0 )
{
    var_1 = [];

    if ( !_func_0012( level._id_06F6 ) )
        return var_1;

    if ( !_func_0012( var_0 ) )
        return level._id_06F6;

    var_2 = level._id_06F6;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_2388 ) && var_3._id_2388 && var_3._id_06F5 == var_0 )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1D66( var_0 )
{
    var_1 = 0;

    if ( !_func_0012( level._id_06F6 ) )
        return var_1;

    var_2 = level._id_06F6;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_2388 ) && var_3._id_2388 && _func_0012( var_3._id_01AB ) && var_3._id_01AB == var_0 )
            var_1++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1D67( var_0, var_1 )
{
    var_2 = 0;

    if ( !_func_0012( level._id_06F6 ) )
        return var_2;

    var_3 = level._id_06F6;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0012( var_4._id_2388 ) && var_4._id_2388 && _func_0012( var_4._id_01AB ) && var_4._id_01AB == var_0 && var_4._id_06F5 == var_1 )
            var_2++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_1D8A()
{
    var_0 = _func_0158( self._id_01A8, 350, 0, 128, "Path" );
    var_1 = undefined;

    if ( !_func_0012( var_0 ) || var_0.size == 0 )
        return var_1;

    var_2 = _func_0066( self._id_002F );
    var_3 = -10;
    var_4 = var_0;

    for ( var_9 = _func_00B7( var_4 ); _func_0012( var_9 ); var_9 = _func_00B8( var_4, var_9 ) )
    {
        var_5 = var_4[var_9];
        var_6 = _func_005F( var_5._id_01A8 - self._id_01A8 );
        var_7 = _func_005D( var_2, var_6 );

        if ( var_3 < var_7 )
        {
            if ( _func_0057( var_5._id_01A8, self._id_01A8 ) < 4096 )
                continue;

            var_8 = _id_0492::_id_1DA0( self );

            if ( !_func_0032( self._id_01A8 + ( 0, 0, var_8 ), var_5._id_01A8 + ( 0, 0, var_8 ), 0, self ) )
                continue;

            var_1 = var_5;
            var_3 = var_7;
        }
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    return var_1;
}

killagent( var_0 )
{
    var_0 _meth_82E5( var_0._id_010C + 10, var_0._id_01A8 );
}
