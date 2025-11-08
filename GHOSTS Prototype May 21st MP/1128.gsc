
_id_0C03( var_0, var_1, var_2, var_3 )
{
    self endon( "bot_sentry_exited" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait( _func_003D( 3, 5 ) );

    while ( _func_0012( self._id_359C ) && _func_0020() < self._id_359C )
        wait 1;

    if ( _func_0012( self._id_00B2 ) && self._id_00B2._id_010C > 0 && self _meth_835E( self._id_00B2 ) )
        return 1;

    var_4 = _id_0C3B( var_3 );

    if ( !_func_0012( var_4 ) )
        return 1;

    _id_0C38( var_0, var_4, var_3, var_1 );

    while ( _id_0469::_id_0BF0( "sentry_placement" ) )
        wait 0.5;

    return 1;
}

_id_0C38( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0C3A( var_0, var_1, var_2, var_3 );

    if ( _func_0012( var_4 ) )
    {
        _id_0469::_id_0B79( "sentry_placement" );
        var_5 = _func_00E3();
        var_5._id_2B91 = var_4;
        var_5._id_3448 = var_4._id_44ED;
        var_5._id_3446 = 10;
        var_5._id_3B65 = ::_id_0C3E;
        var_5._id_16E4 = ::_id_0C39;
        var_5._id_388D = ::_id_0C40;
        var_5._id_05F3 = ::_id_0C37;
        _id_0469::_id_0C1B( "sentry_placement", var_4._id_0192._id_01A8, 0, var_5 );
    }
}

_id_0C40( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    if ( _func_0012( self._id_00B2 ) && self._id_00B2._id_010C > 0 && self _meth_835E( self._id_00B2 ) )
        return 1;

    self._id_359C = _func_0020() + 1000;
    return 0;
}

_id_0C3E( var_0 )
{
    thread _id_0C3F( var_0 );
}

_id_0C3F( var_0 )
{
    self endon( "stop_tactical_goal" );
    self endon( "bot_sentry_exited" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    while ( _func_0012( var_0._id_2B91 ) && _func_0012( var_0._id_2B91._id_02C5 ) )
    {
        if ( _func_0056( self._id_01A8, var_0._id_2B91._id_0192._id_01A8 ) < 400 )
        {
            _id_0465::_id_0C53( var_0._id_2B91._id_2525, var_0._id_2B91._id_2531, var_0._id_2B91._id_02C5 );
            return;
        }

        wait 0.05;
    }
}

_id_0C3B( var_0 )
{
    var_1 = _id_046A::defend_valid_center();

    if ( _func_0012( var_1 ) )
        return var_1;

    if ( _func_0012( self._id_2AAC ) )
        return self._id_2AAC._id_01A8;

    var_2 = _func_0158( self._id_01A8, 1000, 0, 512 );

    if ( var_0 == "turret_air" )
        var_3 = self _meth_8353( var_2, 5, "node_traffic", "ignore_no_sky" );
    else
        var_3 = self _meth_8353( var_2, 5, "node_traffic" );

    if ( _func_0012( var_3 ) )
        return var_3._id_01A8;
}

_id_0C3A( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = _func_0158( var_1, 1000, 0, 512 );

    if ( var_2 == "turret_air" )
        var_6 = self _meth_8353( var_5, 5, "node_sentry", var_1, "ignore_no_sky" );
    else if ( var_2 == "trap" )
        var_6 = self _meth_8353( var_5, 5, "node_traffic" );
    else
        var_6 = self _meth_8353( var_5, 5, "node_sentry", var_1 );

    if ( _func_0012( var_6 ) )
    {
        var_4 = _func_00E3();
        var_4._id_0192 = var_6;

        if ( var_1 != var_6._id_01A8 )
            var_4._id_44ED = _func_0061( var_1 - var_6._id_01A8 );
        else
            var_4._id_44ED = undefined;

        var_4._id_02C5 = var_0._id_02C5;
        var_4._id_2525 = var_0;
        var_4._id_2531 = var_3;
    }

    return var_4;
}

_id_0C37( var_0 )
{
    var_1 = 0;
    var_2 = undefined;

    if ( _func_0012( self._id_0E21 ) )
        var_2 = self._id_0E21;
    else if ( _func_0012( self.carriedims ) )
        var_2 = self.carriedims;

    if ( _func_0012( var_2 ) )
    {
        var_3 = 0;

        if ( !var_2._id_0DBC )
        {
            var_4 = 0.75;
            var_5 = _func_0020();
            var_6 = self._id_002F[1];

            if ( _func_0012( var_0._id_2B91._id_44ED ) )
                var_6 = var_0._id_2B91._id_44ED;

            var_7 = [];
            var_7[0] = var_6 + 180;
            var_7[1] = var_6 + 135;
            var_7[2] = var_6 - 135;
            var_8 = 1000;
            var_9 = var_7;

            for ( var_13 = _func_00B7( var_9 ); _func_0012( var_13 ); var_13 = _func_00B8( var_9, var_13 ) )
            {
                var_10 = var_9[var_13];
                var_11 = _func_0034( var_0._id_2B91._id_0192._id_01A8, var_0._id_2B91._id_0192._id_01A8 + _func_0066( ( 0, var_10 + 180, 0 ) ) * 100 );
                var_12 = _func_0056( var_11, var_0._id_2B91._id_0192._id_01A8 );

                if ( var_12 < var_8 )
                {
                    var_8 = var_12;
                    self _meth_8342( var_10, var_4 );
                    self _meth_835C( var_0._id_2B91._id_0192._id_01A8, var_4, "script_forced" );
                }
            }

            __asm_var_clear( 4 )
            __asm_var_clear( 0 )

            while ( !var_3 && _func_0012( var_2 ) && !var_2._id_0DBC )
            {
                wait 0.05;
                var_14 = _func_0046( _func_0020() - var_5 ) / 1000.0;

                if ( !var_2._id_0DBC && var_14 > var_4 )
                {
                    var_3 = 1;
                    self._id_359C = _func_0020() + 30000;
                }
            }
        }

        if ( _func_0012( var_2 ) && var_2._id_0DBC )
        {
            self notify( "place_sentry" );
            self notify( "place_ims" );
            var_1 = 1;
        }
    }

    wait 0.25;
    _id_0C3C();
    return var_1;
}

_id_0C39( var_0 )
{
    self notify( "cancel_sentry" );
    _id_0C3C();
}

_id_0C3C()
{
    self notify( "bot_sentry_abort_goal_think" );
    self notify( "bot_sentry_ensure_exit" );
    self endon( "bot_sentry_ensure_exit" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self _meth_8345();
    wait 0.25;
    var_0 = 0;

    while ( _func_0012( self._id_0E21 ) )
    {
        var_0++;
        self notify( "cancel_sentry" );
        wait 0.25;

        if ( var_0 > 2 )
            _id_0C3D();
    }

    self _meth_8114();
    self _meth_8118();
    self notify( "bot_sentry_exited" );
}

_id_0C3D()
{
    if ( _func_0012( self._id_0E21 ) )
        self._id_0E21 _id_04A0::_id_359F();

    self._id_0E21 = undefined;
    self _meth_8114();
    self _meth_8118();
}
