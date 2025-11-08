
_id_0BE4( var_0, var_1, var_2 )
{
    var_3 = _func_0158( self._id_01A8, var_0, 0 );
    var_4 = [];
    var_5 = self _meth_8377();
    var_6 = _func_0066( self _meth_8104() );
    var_7 = _func_005F( var_6 * ( 1, 1, 0 ) );
    var_8 = var_3;

    for ( var_12 = _func_00B7( var_8 ); _func_0012( var_12 ); var_12 = _func_00B8( var_8, var_12 ) )
    {
        var_9 = var_8[var_12];
        var_10 = _func_005F( ( var_9._id_01A8 - self._id_01A8 ) * ( 1, 1, 0 ) );
        var_11 = _func_005D( var_10, var_7 );

        if ( var_11 > var_1 )
        {
            if ( !var_2 || _func_0012( var_5 ) && _func_01EF( var_9, var_5, 1 ) )
                var_4 = _id_0362::_id_08DF( var_4, var_9 );
        }
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    return var_4;
}

_id_0BED( var_0, var_1 )
{
    if ( var_0 == "none" )
        return var_1 == "none";
    else if ( var_0 == "hunt" )
        return var_1 == "hunt" || var_1 == "none";
    else if ( var_0 == "guard" )
        return var_1 == "guard" || var_1 == "hunt" || var_1 == "none";
    else if ( var_0 == "objective" )
        return var_1 == "objective" || var_1 == "guard" || var_1 == "hunt" || var_1 == "none";
    else if ( var_0 == "critical" )
        return var_1 == "critical" || var_1 == "objective" || var_1 == "guard" || var_1 == "hunt" || var_1 == "none";
    else if ( var_0 == "tactical" )
        return 1;
}

_id_0C43( var_0 )
{
    self _meth_8358( var_0 );
    _id_0467::_id_0B86();
    self _meth_8345();
}

_id_0BF3()
{
    if ( _id_0BF5() )
    {
        if ( self._id_0BAC == "capture" || self._id_0BAC == "capture_zone" )
            return 1;
    }

    return 0;
}

bot_is_patrolling()
{
    if ( _id_0BF5() )
    {
        if ( self._id_0BAC == "patrol" )
            return 1;
    }

    return 0;
}

_id_0BFA()
{
    if ( _id_0BF5() )
    {
        if ( self._id_0BAC == "protect" )
            return 1;
    }

    return 0;
}

bot_is_bodyguarding()
{
    if ( _id_0BF5() )
    {
        if ( self._id_0BAC == "bodyguard" )
            return 1;
    }

    return 0;
}

_id_0BF5()
{
    return _func_0012( self._id_0BA7 );
}

_id_0BF6( var_0 )
{
    if ( _id_0BF5() )
    {
        if ( _id_0C69( self._id_0BA8, var_0 ) )
            return 1;
    }

    return 0;
}

_id_0BF8( var_0 )
{
    if ( bot_is_bodyguarding() && self._id_0BA4 == var_0 )
        return 1;

    return 0;
}

_id_0B8A()
{
    var_0 = [];
    var_1 = [];
    var_2 = 0;
    var_3 = level._id_0B72;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_0[var_2] = _id_0362::_id_30A9( var_4._id_0C84 )._id_01A8;
        var_1[var_2] = "zone" + var_4._id_0142;
        var_2++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_0B89( var_0, var_1 );
}

_id_0B8B( var_0, var_1 )
{
    var_2 = [];
    var_3 = [];

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        if ( _func_0012( var_0[var_4]._id_0C83 ) )
            var_2[var_4] = var_0[var_4]._id_0C83._id_01A8;
        else
        {
            var_5 = bot_get_node_nearest_point( var_0[var_4]._id_01A8, 128 );

            if ( _func_0012( var_5 ) )
                var_2[var_4] = var_5._id_01A8;
            else
                var_2[var_4] = var_0[var_4]._id_01A8;
        }

        var_3[var_4] = var_1 + var_0[var_4]._id_3463;
    }

    _id_0B89( var_2, var_3 );
}

_id_177B( var_0, var_1, var_2 )
{
    var_3 = ( 0, 0, 11 );
    var_4 = ( 0, 0, 40 );
    var_5 = undefined;

    if ( var_2 == "stand" )
        return 1;
    else if ( var_2 == "crouch" )
        var_5 = var_4;
    else if ( var_2 == "prone" )
        var_5 = var_3;

    return _func_0032( var_1 + var_5, var_0 + var_5, 0, undefined );
}

_id_0B89( var_0, var_1 )
{
    wait 0.1;
    var_2 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        var_4 = var_1[var_3];
        var_2[var_4] = _func_01FA( var_0[var_3] );
        wait 0.05;

        for ( var_5 = 0; var_5 < var_2[var_4].size; var_5++ )
        {
            var_6 = var_2[var_4][var_5];
            var_6._id_2375 = 1;
            var_6._id_300C[var_4] = _id_177B( var_6._id_01A8, var_0[var_3], "prone" );
            wait 0.05;
            var_6._id_1150[var_4] = _id_177B( var_6._id_01A8, var_0[var_3], "crouch" );
            wait 0.05;

            for ( var_7 = 0; var_7 < var_1.size; var_7++ )
            {
                for ( var_8 = var_7 + 1; var_8 < var_1.size; var_8++ )
                {
                    var_6._id_2C00[var_1[var_7]][var_1[var_8]] = 0;
                    var_6._id_2C00[var_1[var_8]][var_1[var_7]] = 0;
                }
            }
        }
    }

    var_9 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        for ( var_5 = var_3 + 1; var_5 < var_0.size; var_5++ )
        {
            var_10 = _id_1B57( var_0[var_3], var_0[var_5] );
            var_9[var_1[var_3]][var_1[var_5]] = var_10;
            var_9[var_1[var_5]][var_1[var_3]] = var_10;
            var_11 = var_10;

            for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
            {
                var_12 = var_11[var_13];
                var_12._id_2C00[var_1[var_3]][var_1[var_5]] = 1;
                var_12._id_2C00[var_1[var_5]][var_1[var_3]] = 1;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    if ( !_func_0012( level._id_2F84 ) )
        level._id_2F84 = [];

    if ( !_func_0012( level._id_1777 ) )
        level._id_1777 = [];

    if ( !_func_0012( level._id_1776 ) )
        level._id_1776 = [];

    if ( !_func_0012( level._id_1778 ) )
        level._id_1778 = [];

    level._id_2F84 = _id_0362::array_combine_non_integer_indices( level._id_2F84, var_9 );
    level._id_1777 = _id_0362::_id_08E1( level._id_1777, var_0 );
    level._id_1776 = _id_0362::_id_08E1( level._id_1776, var_1 );
    level._id_1778 = _id_0362::array_combine_non_integer_indices( level._id_1778, var_2 );
    level._id_1779 = 1;
}

_id_2AB2( var_0, var_1 )
{
    var_2 = _id_1B57( var_0, var_1 );

    if ( _func_0012( var_2 ) )
        return _id_0362::_id_08E4( var_2, self );

    return 0;
}

_id_1B57( var_0, var_1 )
{
    var_2 = _func_01F0( var_0, var_1 );

    if ( _func_0012( var_2 ) )
    {
        var_2 = _id_31A1( var_2 );
        var_2 = _id_1AFC( var_2 );
    }

    return var_2;
}

_id_2AB1( var_0, var_1 )
{
    if ( !_func_0012( self._id_2C00 ) || !_func_0012( self._id_2C00[var_0] ) || !_func_0012( self._id_2C00[var_0][var_1] ) )
    {
        var_2 = -1;
        var_3 = -1;

        for ( var_4 = 0; var_4 < level._id_1776.size; var_4++ )
        {
            if ( level._id_1776[var_4] == var_0 )
                var_2 = var_4;

            if ( level._id_1776[var_4] == var_1 )
                var_3 = var_4;
        }

        var_5 = _id_2AB2( level._id_1777[var_2], level._id_1777[var_3] );
        self._id_2C00[var_0][var_1] = var_5;
        self._id_2C00[var_1][var_0] = var_5;
    }

    return self._id_2C00[var_0][var_1];
}

_id_1AFC( var_0 )
{
    var_1 = var_0;

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = _func_01ED( var_0[var_2] );

        for ( var_4 = 0; var_4 < var_3.size; var_4++ )
        {
            if ( !_id_0362::_id_08E4( var_1, var_3[var_4] ) )
                var_1 = _id_0362::_id_08DF( var_1, var_3[var_4] );
        }
    }

    return var_1;
}

_id_1C23( var_0, var_1 )
{
    var_2 = [];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_01EF( var_4, var_1, 1 ) )
            var_2 = _id_0362::_id_08DF( var_2, var_4 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_31A1( var_0 )
{
    var_0[var_0.size - 1] = undefined;
    var_0[0] = undefined;
    return _id_0362::_id_08FD( var_0 );
}

_id_0C6C()
{
    var_0 = 1;

    while ( var_0 )
    {
        if ( _id_0B88() )
            var_0 = 0;

        wait 0.5;
    }
}

_id_0B88()
{
    if ( _func_01E0() )
        return 1;

    if ( _id_0C7C() )
        return 1;

    return 0;
}

_id_0C6E( var_0 )
{
    var_1 = _func_0020();

    for (;;)
    {
        if ( _func_0012( var_0 ) )
        {
            if ( _func_0020() > var_1 + var_0 )
                return;
        }

        if ( !_func_0012( self._id_00B2 ) )
            return;
        else if ( !_id_0BF1() )
            return;

        wait 0.05;
    }
}

_id_0BF1( var_0 )
{
    var_1 = _func_0020() - self._id_2566;
    var_2 = level._id_0C1F;

    if ( _func_0012( var_0 ) )
        var_2 = var_0;

    return var_1 < var_2;
}

_id_0C6D( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) && _func_0012( var_2 ) )
    {

    }

    if ( _func_0012( var_0 ) )
        var_3 = _id_0362::_id_4365( var_0, "goal", "bad_path", "node_relinquished", "script_goal_changed", var_1, var_2 );
    else
        var_3 = _id_0362::_id_4364( "goal", "bad_path", "node_relinquished", "script_goal_changed", var_1, var_2 );

    return var_3;
}

_id_0C66( var_0, var_1, var_2 )
{
    if ( _func_0012( var_1 ) )
        level endon( var_1 );

    if ( _func_0012( var_2 ) )
        self endon( var_2 );

    var_3 = undefined;

    if ( _func_0012( var_0 ) )
    {
        var_4 = _func_0020();
        var_3 = var_4 + var_0;
    }

    var_5 = 1;

    while ( var_5 )
    {
        wait 0.05;

        if ( !self _meth_8105() )
            var_5 = 0;

        if ( _func_0012( var_3 ) && _func_0020() >= var_3 )
            var_5 = 0;
    }
}

_id_0C7C()
{
    var_0 = level._id_2D14;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0161( var_1 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_0BE1( var_0, var_1 )
{
    if ( !_func_0012( level._id_1779 ) && !_func_0012( self._id_12E7 ) )
        return undefined;

    var_2 = [];

    if ( _func_0012( self._id_12E7 ) )
        var_2 = self._id_12E7;
    else
        var_2 = level._id_1778[var_1];

    if ( !_func_0012( var_0 ) || var_0 == "stand" )
        return var_2;
    else if ( var_0 == "crouch" )
    {
        var_3 = [];
        var_4 = var_2;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( var_5._id_1150[var_1] )
                var_3 = _id_0362::_id_08DF( var_3, var_5 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return var_3;
    }
    else if ( var_0 == "prone" )
    {
        var_3 = [];
        var_7 = var_2;

        for ( var_8 = _func_00B7( var_7 ); _func_0012( var_8 ); var_8 = _func_00B8( var_7, var_8 ) )
        {
            var_5 = var_7[var_8];

            if ( var_5._id_300C[var_1] )
                var_3 = _id_0362::_id_08DF( var_3, var_5 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return var_3;
    }

    return undefined;
}

_id_0B9F( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( self [[ var_1 ]]( var_0[var_3] ) )
            var_2 = _id_0362::_id_08DF( var_2, var_0[var_3] );
    }

    return var_2;
}

_id_0BC3( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = self._id_0BA4 _meth_8102();

    if ( _func_005A( var_4 ) > 100 )
    {
        var_5 = _func_0158( var_0, var_1 * 1.75, var_1 * 0.5, 500 );
        var_6 = [];
        var_7 = _func_005F( var_4 );

        for ( var_8 = 0; var_8 < var_5.size; var_8++ )
        {
            var_9 = _func_005F( var_5[var_8]._id_01A8 - self._id_0BA4._id_01A8 );

            if ( _func_005D( var_9, var_7 ) > 0.1 )
                var_6 = _id_0362::_id_08DF( var_6, var_5[var_8] );
        }
    }
    else
        var_6 = _func_0158( var_0, var_1, 0, 500 );

    var_10 = [];
    var_11 = [];
    var_12 = [];
    var_13 = 10000;

    for ( var_8 = 0; var_8 < var_6.size; var_8++ )
    {
        if ( !self [[ var_2 ]]( var_6[var_8] ) )
            continue;

        var_14 = _func_0057( var_6[var_8]._id_01A8, var_0 ) > var_13;
        var_15 = _func_0047( var_6[var_8]._id_01A8[2] - self._id_0BA4._id_01A8[2] ) < 50;

        if ( var_14 )
            var_10 = _id_0362::_id_08DF( var_10, var_6[var_8] );

        if ( var_15 )
            var_11 = _id_0362::_id_08DF( var_11, var_6[var_8] );

        if ( var_14 && var_15 )
            var_12 = _id_0362::_id_08DF( var_12, var_6[var_8] );
    }

    if ( var_12.size > 0 )
        var_3 = self _meth_8353( var_12, var_12.size * 0.15, "node_capture", var_0, undefined, self._id_12E8 );

    if ( !_func_0012( var_3 ) && var_11.size > 0 )
        var_3 = self _meth_8353( var_11, var_11.size * 0.15, "node_capture", var_0, undefined, self._id_12E8 );

    if ( !_func_0012( var_3 ) && var_10.size > 0 )
        var_3 = self _meth_8353( var_10, var_10.size * 0.15, "node_capture", var_0, undefined, self._id_12E8 );

    return var_3;
}

_id_0BC1( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = _func_0158( var_0, var_1, 0, 500 );
    var_6 = _id_0B9F( var_5, var_3 );

    if ( var_6.size > 0 )
        var_4 = self _meth_8353( var_6, var_6.size * 0.15, "node_capture", var_0, var_2, self._id_12E8 );

    return var_4;
}

_id_0BC2( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = _id_0B9F( var_0, var_2 );

    if ( var_4.size > 0 )
        var_3 = self _meth_8353( var_4, var_4.size * 0.15, "node_capture", undefined, var_1, self._id_12E8 );

    return var_3;
}

_id_0BC0( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = _func_0158( var_0, var_1, 0, 500 );
    var_5 = _id_0B9F( var_4, var_2 );

    if ( var_5.size > 0 )
        var_3 = self _meth_8353( var_5, var_5.size * 0.15, "node_protect", var_0, self._id_12E8 );

    return var_3;
}

_id_0C26( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = _func_0158( var_0, var_1, 0, 500 );

    if ( _func_0012( var_6 ) && var_6.size >= 2 )
        var_5 = _id_0BC4( var_6, var_2 );

    if ( !_func_0012( var_5 ) )
    {
        if ( !_func_0012( var_3 ) )
            var_3 = 0;

        if ( !_func_0012( var_4 ) )
            var_4 = 1;

        var_7 = _func_003E( self._id_0BAA * var_3, self._id_0BAA * var_4 );
        var_8 = _func_0066( ( 0, _func_003B( 360 ), 0 ) );
        var_5 = var_0 + var_8 * var_7;
    }

    return var_5;
}

_id_0C25( var_0, var_1, var_2 )
{
    var_3 = undefined;

    if ( var_1.size >= 2 )
        var_3 = _id_0BC4( var_1, var_2 );

    if ( !_func_0012( var_3 ) )
    {
        var_4 = _id_0362::_id_30A9( var_1 );
        var_5 = var_4._id_01A8 - var_0;
        var_3 = var_0 + _func_005F( var_5 ) * _func_0058( var_5 ) * _func_003C( 1.0 );
    }

    return var_3;
}

_id_0BC4( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = _id_0362::_id_08F3( var_0 );

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        for ( var_5 = var_4 + 1; var_5 < var_3.size; var_5++ )
        {
            var_6 = var_3[var_4];
            var_7 = var_3[var_5];

            if ( _func_01EF( var_6, var_7, 1 ) )
            {
                var_2 = ( ( var_6._id_01A8[0] + var_7._id_01A8[0] ) * 0.5, ( var_6._id_01A8[1] + var_7._id_01A8[1] ) * 0.5, ( var_6._id_01A8[2] + var_7._id_01A8[2] ) * 0.5 );

                if ( _func_0012( var_1 ) && self [[ var_1 ]]( var_2 ) == 1 )
                    return var_2;
            }
        }
    }

    return var_2;
}

defend_valid_center()
{
    if ( _func_0012( self.bot_defending_override_origin_node ) )
        return self.bot_defending_override_origin_node._id_01A8;
    else if ( _func_0012( self._id_0BA8 ) )
        return self._id_0BA8;

    return undefined;
}

_id_0B84()
{
    if ( !_func_00E5( self ) )
        return 0;

    if ( _id_0454::_id_0BF7() )
    {
        if ( _func_0012( self._id_38FD ) && self._id_38FD == 1 )
            return 0;
    }

    if ( _id_0454::iskillstreakdenied() )
        return 0;

    if ( _id_0454::_id_246D() )
        return 0;

    if ( !_id_0BF1( 500 ) )
        return 1;

    if ( !_func_00E5( self._id_00B2 ) )
        return 1;

    return 0;
}

_id_0C2E()
{
    var_0 = undefined;
    var_1 = _func_01E4( "investigated", "killer_died" );
    var_2 = _func_01E4( "investigated" );
    var_3 = _id_0362::_id_30A9( _func_01DF( 0, _func_0020() - 10000, 1, "death", var_1, self ) );

    if ( _func_0012( var_3 ) )
    {
        var_0 = var_3;
        self._id_0C17 = 10000;
    }
    else
    {
        var_4 = undefined;

        if ( self _meth_834C() != "none" )
            var_4 = self _meth_8349();

        var_5 = _func_01DF( 0, _func_0020() - 45000, 1, "kill", var_2, self );
        var_6 = _func_01DF( 0, _func_0020() - 45000, 1, "death", var_1, self );
        var_3 = _id_0362::_id_30A9( _id_0362::_id_08E1( var_5, var_6 ) );

        if ( _func_0012( var_3 ) > 0 && ( !_func_0012( var_4 ) || _func_0057( var_4, var_3 ) > 1000000 ) )
        {
            var_0 = var_3;
            self._id_0C17 = 45000;
        }
    }

    if ( _func_0012( var_0 ) )
    {
        var_7 = _func_01F2( var_0 );
        var_8 = _func_01F2( self._id_01A8 );

        if ( _func_0012( var_7 ) && _func_0012( var_8 ) && var_8 != var_7 )
        {
            var_9 = _func_01E1( var_7, self._id_0278, "ally" ) + _func_01E1( var_7, self._id_0278, "path_ally" );

            if ( var_9 > 1 )
                var_0 = undefined;
        }
    }

    if ( _func_0012( var_0 ) )
        self._id_0C16 = var_0;

    return var_0;
}

_id_0BB8( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{

}

_id_0BB9( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{

}

_id_0BB7( var_0, var_1, var_2, var_3, var_4 )
{

}

_id_0BE9()
{
    var_0 = 0;
    var_1 = undefined;

    if ( _func_0012( self._id_4481 ) && self._id_4481.size > 0 )
        var_1 = self._id_4481;
    else
        var_1 = self _meth_8140();

    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_0 += self _meth_812E( var_3 );
        var_0 += self _meth_812F( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_0C1E()
{
    var_0 = undefined;

    if ( _func_0012( self._id_4481 ) && self._id_4481.size > 0 )
        var_0 = self._id_4481;
    else
        var_0 = self _meth_8140();

    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( self _meth_812E( var_2 ) > 0 )
            return 0;

        if ( self _meth_812F( var_2 ) > 0 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 1;
}

_id_0BE2()
{
    var_0 = 0;
    var_1 = self _meth_8141();
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_0 += self _meth_812F( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

bot_grenade_matches_purpose( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        return 0;

    switch ( var_0 )
    {
        case "trap_directional":
            switch ( var_1 )
            {
                case "claymore_mp":
                    return 1;
            }

            break;
        case "trap":
            switch ( var_1 )
            {
                case "specialty_scrambler":
                case "bouncingbetty_mp":
                case "motion_sensor_mp":
                case "trophy_mp":
                    return 1;
            }

            break;
        case "c4":
            switch ( var_1 )
            {
                case "c4_mp":
                    return 1;
            }

            break;
        case "tacticalinsertion":
            switch ( var_1 )
            {
                case "specialty_tacticalinsertion":
                    return 1;
            }

            break;
    }

    return 0;
}

bot_get_grenade_for_purpose( var_0 )
{
    if ( self _meth_836A( "allowGrenades" ) != 0 )
    {
        var_1 = self _meth_83CD( "lethal" );

        if ( bot_grenade_matches_purpose( var_0, var_1 ) )
            return "lethal";

        var_1 = self _meth_83CD( "tactical" );

        if ( bot_grenade_matches_purpose( var_0, var_1 ) )
            return "tactical";
    }
}

_id_0C72( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self notify( "bot_watch_nodes" );
    self endon( "bot_watch_nodes" );
    self endon( "bot_watch_nodes_stop" );
    self endon( "disconnect" );
    self endon( "death" );

    if ( _func_0012( var_0 ) )
        self._id_43EF = var_0;

    if ( !_func_0012( self._id_43EF ) )
        return;

    if ( _func_0012( var_4 ) )
        self endon( var_4 );

    if ( _func_0012( var_5 ) )
        self endon( var_5 );

    if ( _func_0012( var_6 ) )
        self endon( var_6 );

    if ( _func_0012( var_7 ) )
        self endon( var_7 );

    thread watch_nodes_aborted();
    self._id_43EF = _id_0362::_id_08F3( self._id_43EF );
    var_8 = self._id_43EF;

    for ( var_10 = _func_00B7( var_8 ); _func_0012( var_10 ); var_10 = _func_00B8( var_8, var_10 ) )
    {
        var_9 = var_8[var_10];
        var_9._id_43EE[self._id_176D] = 1.0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_11 = _func_0020();
    var_12 = var_11;
    var_13 = [];
    var_14 = undefined;

    if ( _func_0012( var_1 ) )
        var_14 = ( 0, var_1, 0 );

    var_15 = _func_0012( var_14 ) && _func_0012( var_2 );
    var_16 = undefined;

    for (;;)
    {
        var_17 = _func_0020();
        self notify( "still_watching_nodes" );
        var_18 = self _meth_8362();

        if ( _func_0012( var_3 ) && var_17 >= var_3 )
            return;

        if ( _id_0469::_id_0BF0() )
        {
            self _meth_835C( undefined );
            wait 0.2;
            continue;
        }

        if ( _func_0012( var_16 ) && var_16._id_43EE[self._id_176D] == 0.0 )
            var_12 = var_17;

        if ( self._id_43EF.size > 0 )
        {
            if ( var_17 >= var_12 )
            {
                var_19 = [];

                for ( var_20 = 0; var_20 < self._id_43EF.size; var_20++ )
                {
                    var_9 = self._id_43EF[var_20];
                    var_21 = var_9 _meth_8370();

                    if ( var_15 && !_id_0362::_id_44B6( self._id_01A8, var_14, var_9._id_01A8, var_2 ) )
                        continue;

                    if ( !_func_0012( var_13[var_21] ) )
                        var_13[var_21] = 0;

                    if ( _id_0362::_id_44B6( self._id_01A8, self._id_002F, var_9._id_01A8, var_18 ) )
                        var_13[var_21] = var_17;

                    for ( var_22 = 0; var_22 < var_19.size; var_22++ )
                    {
                        if ( var_13[var_19[var_22] _meth_8370()] > var_13[var_21] )
                            break;
                    }

                    var_19 = _id_0362::_id_08EC( var_19, var_9, var_22 );
                }

                var_16 = undefined;

                for ( var_20 = 0; var_20 < var_19.size; var_20++ )
                {
                    if ( _func_003C( 1 ) > var_19[var_20]._id_43EE[self._id_176D] )
                        continue;

                    var_16 = var_19[var_20];
                    var_12 = var_17 + _func_003D( 3000, 5000 );
                    break;
                }
            }

            if ( _func_0012( var_16 ) )
            {
                var_23 = ( 0, 0, self _meth_80ED() );
                self _meth_835C( var_16._id_01A8 + var_23, 0.4, "script_search" );
            }
        }

        wait 0.2;
    }
}

watch_nodes_stop()
{
    self notify( "bot_watch_nodes_stop" );
    self._id_43EF = undefined;
}

watch_nodes_aborted()
{
    self notify( "watch_nodes_aborted" );
    self endon( "watch_nodes_aborted" );

    for (;;)
    {
        var_0 = _id_0362::_id_4365( 0.5, "still_watching_nodes" );

        if ( !_func_0012( var_0 ) || var_0 != "still_watching_nodes" )
        {
            watch_nodes_stop();
            return;
        }
    }
}

_id_0C0A( var_0, var_1 )
{
    if ( _func_0012( var_1 ) && var_1 != ( 0, 0, 0 ) )
    {
        if ( !_id_0362::_id_44B6( self._id_01A8, self._id_002F, var_1, self _meth_8362() ) )
        {
            var_2 = self _meth_835D( var_1 );

            if ( _func_0012( var_2 ) )
                self _meth_835C( var_2 + ( 0, 0, 40 ), 1.0, "script_seek" );
        }

        self _meth_8351( "known_enemy", undefined, var_1 );
    }
}

_id_0BE3( var_0, var_1 )
{
    if ( _func_0012( var_1 ) )
    {
        if ( var_1._id_0061 == "grenade" )
        {
            if ( !_func_0012( var_1._id_4486 ) || var_1._id_4486 != "c4_mp" && var_1._id_4486 != "claymore_mp" )
                return var_0;
        }
        else if ( var_1._id_0061 == "rocket" )
        {
            if ( _func_0012( var_1._id_01AB ) )
                return var_1._id_01AB;
        }
        else if ( var_1._id_0061 == "worldspawn" || var_1._id_0061 == "trigger_hurt" )
            return undefined;

        return var_1;
    }

    return var_0;
}

_id_0C69( var_0, var_1 )
{
    return var_0[0] == var_1[0] && var_0[1] == var_1[1] && var_0[2] == var_1[2];
}

_id_0B7F( var_0 )
{
    var_0._id_20E0 = [];

    if ( var_0._id_0BF2 == "use" )
        _id_0B80( var_0 );
    else if ( var_0._id_0BF2 == "damage" )
        _id_0B7E( var_0 );
    else
    {

    }
}

_id_0C30( var_0 )
{
    var_0._id_07F2 = 1;
    level._id_265C = _id_0362::_id_08F4( level._id_265C, var_0 );
}

_id_0B80( var_0 )
{
    if ( !_func_006C( var_0._id_0063, "trigger_use" ) )
        return;

    if ( !_func_0012( var_0._id_0275 ) )
        return;

    if ( _func_0012( var_0._id_0C55 ) )
        return;

    if ( !_func_0012( var_0._id_4147 ) )
        return;

    var_1 = _func_0156( var_0._id_0275, "targetname" );

    if ( var_1.size != 1 )
        return;

    var_0._id_0C55 = var_1[0];

    if ( !_func_0012( level._id_265C ) )
        level._id_265C = [];

    level._id_265C = _id_0362::_id_08DF( level._id_265C, var_0 );
}

_id_0B7E( var_0 )
{
    if ( !_func_006C( var_0._id_0063, "trigger_damage" ) )
        return;

    var_1 = _func_0156( var_0._id_0275, "targetname" );

    if ( var_1.size != 2 )
        return;

    var_0._id_0C57 = var_1;

    if ( !_func_0012( level._id_265C ) )
        level._id_265C = [];

    level._id_265C = _id_0362::_id_08DF( level._id_265C, var_0 );
}

_id_0BE5( var_0, var_1 )
{
    var_2 = 0;
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_2 == var_1 )
            return var_5;

        var_2++;
    }

    __asm_var_clear( 2 )
    return undefined;
}

_id_0BEB( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < level.zonecount; var_2++ )
    {
        var_3 = _func_01F8( var_2 );
        var_3._id_42CB = 0;
    }

    var_4 = _func_01F8( var_0 );
    return _id_0BEC( var_4, var_1 );
}

_id_0BEC( var_0, var_1 )
{
    var_2 = [];
    var_2[0] = _func_01F6( var_0 );
    var_0._id_42CB = 1;
    var_3 = _func_01FD( var_0 );
    var_4 = var_3;

    for ( var_8 = _func_00B7( var_4 ); _func_0012( var_8 ); var_8 = _func_00B8( var_4, var_8 ) )
    {
        var_5 = var_4[var_8];

        if ( !var_5._id_42CB )
        {
            var_6 = _func_0055( var_0._id_01A8, var_5._id_01A8 );

            if ( var_6 < var_1 )
            {
                var_7 = _id_0BEC( var_5, var_1 - var_6 );
                var_2 = _id_0362::_id_08E1( var_7, var_2 );
            }
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

bot_crate_is_command_goal( var_0 )
{
    return _func_0012( var_0 ) && _func_0012( var_0.command_goal ) && var_0.command_goal;
}

_id_0BE6()
{
    return _func_0045( _id_0BE0() / 2 );
}

_id_0BE0()
{
    var_0 = 12;

    if ( _id_0454::_id_0BF7() )
        var_0 = 14;

    return _func_0045( _func_0048( var_0, level._id_27CF ) );
}

bot_get_node_nearest_point( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 256;

    var_2 = _func_0159( var_0, var_1, 0 );

    if ( _func_0012( var_2 ) && var_2.size > 0 )
        return var_2[0];
}

bot_queued_process_level_thread()
{
    self notify( "bot_queued_process_level_thread" );
    self endon( "bot_queued_process_level_thread" );

    for (;;)
    {
        if ( _func_0012( level.bot_queued_process_queue ) && level.bot_queued_process_queue.size > 0 )
        {
            var_0 = level.bot_queued_process_queue[0];

            if ( _func_0012( var_0 ) && _func_0012( var_0._id_01AB ) )
            {
                var_1 = undefined;

                if ( _func_0012( var_0.parm4 ) )
                    var_1 = var_0._id_01AB [[ var_0._id_1A56 ]]( var_0.parm1, var_0.parm2, var_0.parm3, var_0.parm4 );
                else if ( _func_0012( var_0.parm3 ) )
                    var_1 = var_0._id_01AB [[ var_0._id_1A56 ]]( var_0.parm1, var_0.parm2, var_0.parm3 );
                else if ( _func_0012( var_0.parm2 ) )
                    var_1 = var_0._id_01AB [[ var_0._id_1A56 ]]( var_0.parm1, var_0.parm2 );
                else if ( _func_0012( var_0.parm1 ) )
                    var_1 = var_0._id_01AB [[ var_0._id_1A56 ]]( var_0.parm1 );
                else
                    var_1 = var_0._id_01AB [[ var_0._id_1A56 ]]();

                var_0._id_01AB notify( var_0.name_complete, var_1 );
            }

            var_2 = [];

            for ( var_3 = 1; var_3 < level.bot_queued_process_queue.size; var_3++ )
                var_2[var_3 - 1] = level.bot_queued_process_queue[var_3];

            level.bot_queued_process_queue = var_2;
        }

        wait 0.05;
    }
}

bot_queued_process( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0012( level.bot_queued_process_queue ) )
        level.bot_queued_process_queue = [];

    var_6 = level.bot_queued_process_queue;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];

        if ( var_7._id_01AB == self && var_7._id_0186 == var_0 )
        {
            self notify( var_7._id_0186 );
            level.bot_queued_process_queue[var_8] = undefined;
        }
    }

    __asm_var_clear( 2 )
    var_7 = _func_00E3();
    var_7._id_01AB = self;
    var_7._id_0186 = var_0;
    var_7.name_complete = var_7._id_0186 + "_done";
    var_7._id_1A56 = var_1;
    var_7.parm1 = var_2;
    var_7.parm2 = var_3;
    var_7.parm3 = var_4;
    var_7.parm4 = var_5;
    level.bot_queued_process_queue[level.bot_queued_process_queue.size] = var_7;

    if ( !_func_0012( level.bot_queued_process_level_thread_active ) )
    {
        level.bot_queued_process_level_thread_active = 1;
        level thread bot_queued_process_level_thread();
    }

    self waittill( var_7.name_complete, var_9 );
    return var_9;
}
