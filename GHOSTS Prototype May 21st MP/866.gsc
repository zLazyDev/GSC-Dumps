
_id_2ADC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( level._id_1A56 ) )
        return;

    if ( !_func_0012( level._id_1A56[var_0] ) )
        return;

    if ( !_func_0012( var_1 ) )
    {
        call [[ level._id_1A56[var_0] ]]();
        return;
    }

    if ( !_func_0012( var_2 ) )
    {
        call [[ level._id_1A56[var_0] ]]( var_1 );
        return;
    }

    if ( !_func_0012( var_3 ) )
    {
        call [[ level._id_1A56[var_0] ]]( var_1, var_2 );
        return;
    }

    if ( !_func_0012( var_4 ) )
    {
        call [[ level._id_1A56[var_0] ]]( var_1, var_2, var_3 );
        return;
    }

    call [[ level._id_1A56[var_0] ]]( var_1, var_2, var_3, var_4 );
}

_id_357C( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( level._id_1A56[var_0] ) )
        return;

    if ( !_func_0012( var_1 ) )
    {
        self call [[ level._id_1A56[var_0] ]]();
        return;
    }

    if ( !_func_0012( var_2 ) )
    {
        self call [[ level._id_1A56[var_0] ]]( var_1 );
        return;
    }

    if ( !_func_0012( var_3 ) )
    {
        self call [[ level._id_1A56[var_0] ]]( var_1, var_2 );
        return;
    }

    if ( !_func_0012( var_4 ) )
    {
        self call [[ level._id_1A56[var_0] ]]( var_1, var_2, var_3 );
        return;
    }

    self call [[ level._id_1A56[var_0] ]]( var_1, var_2, var_3, var_4 );
}

_id_30BE( var_0 )
{
    return ( _func_003C( var_0 ) - var_0 * 0.5, _func_003C( var_0 ) - var_0 * 0.5, _func_003C( var_0 ) - var_0 * 0.5 );
}

_id_30BF( var_0, var_1 )
{
    var_2 = _func_003E( var_0, var_1 );

    if ( _func_003B( 2 ) == 0 )
        var_2 *= -1;

    var_3 = _func_003E( var_0, var_1 );

    if ( _func_003B( 2 ) == 0 )
        var_3 *= -1;

    var_4 = _func_003E( var_0, var_1 );

    if ( _func_003B( 2 ) == 0 )
        var_4 *= -1;

    return ( var_2, var_3, var_4 );
}

_id_3907( var_0 )
{
    if ( var_0 >= 0 )
        return 1;

    return -1;
}

_id_291F( var_0, var_1 )
{
    var_2 = _func_0045( var_0 / var_1 );

    if ( var_0 * var_1 < 0 )
        var_2 -= 1;

    return var_0 - var_2 * var_1;
}

_id_3E49( var_0 )
{
    if ( _func_0012( self._id_11A8 ) )
    {
        if ( var_0 == self._id_11A8 )
            return;
    }

    self._id_11A8 = var_0;
}

_id_1B55( var_0 )
{
    var_1 = [];
    var_1["axis"] = "allies";
    var_1["allies"] = "axis";
    return var_1[var_0];
}

_id_0F1E( var_0 )
{
    self._id_17CD[var_0] = anim._id_12CE;
}

_id_35FD( var_0, var_1 )
{
    self._id_17CD[var_0] = var_1;
}

_id_35BB( var_0 )
{
    var_1 = _func_00B6( self._id_17CD );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        self._id_17CD[var_1[var_2]] = var_0;
}

_id_0F7C()
{
    return _func_003B( 100 ) >= 50;
}

_id_0EC3( var_0, var_1 )
{
    var_2 = _func_003B( var_1[var_1.size - 1] + 1 );

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( var_2 <= var_1[var_3] )
            return var_0[var_3];
    }
}

_id_1B35( var_0 )
{
    var_1 = [];
    var_2 = 0;

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        var_2 += var_0[var_3];
        var_1[var_3] = var_2;
    }

    return var_1;
}

_id_4390( var_0, var_1 )
{
    if ( var_0 != "death" )
        self endon( "death" );

    var_1 endon( "die" );
    self waittill( var_0 );
    var_1 notify( "returned", var_0 );
}

_id_4391( var_0, var_1 )
{
    var_1 endon( "die" );
    self waittill( var_0 );
    var_1 notify( "returned", var_0 );
}

_id_4381( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );
    var_5 = _func_00E3();
    var_5._id_3DCE = 0;

    if ( _func_0012( var_0 ) )
    {
        childthread _id_4390( var_0, var_5 );
        var_5._id_3DCE++;
    }

    if ( _func_0012( var_1 ) )
    {
        childthread _id_4390( var_1, var_5 );
        var_5._id_3DCE++;
    }

    if ( _func_0012( var_2 ) )
    {
        childthread _id_4390( var_2, var_5 );
        var_5._id_3DCE++;
    }

    if ( _func_0012( var_3 ) )
    {
        childthread _id_4390( var_3, var_5 );
        var_5._id_3DCE++;
    }

    if ( _func_0012( var_4 ) )
    {
        childthread _id_4390( var_4, var_5 );
        var_5._id_3DCE++;
    }

    while ( var_5._id_3DCE )
    {
        var_5 waittill( "returned" );
        var_5._id_3DCE--;
    }

    var_5 notify( "die" );
}

_id_4382( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self endon( "death" );
    var_8 = _func_00E3();
    var_8._id_3DCE = 0;

    if ( _func_0012( var_0 ) )
    {
        var_0 childthread _id_4390( var_1, var_8 );
        var_8._id_3DCE++;
    }

    if ( _func_0012( var_2 ) )
    {
        var_2 childthread _id_4390( var_3, var_8 );
        var_8._id_3DCE++;
    }

    if ( _func_0012( var_4 ) )
    {
        var_4 childthread _id_4390( var_5, var_8 );
        var_8._id_3DCE++;
    }

    if ( _func_0012( var_6 ) )
    {
        var_6 childthread _id_4390( var_7, var_8 );
        var_8._id_3DCE++;
    }

    while ( var_8._id_3DCE )
    {
        var_8 waittill( "returned" );
        var_8._id_3DCE--;
    }

    var_8 notify( "die" );
}

_id_4364( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( ( !_func_0012( var_0 ) || var_0 != "death" ) && ( !_func_0012( var_1 ) || var_1 != "death" ) && ( !_func_0012( var_2 ) || var_2 != "death" ) && ( !_func_0012( var_3 ) || var_3 != "death" ) && ( !_func_0012( var_4 ) || var_4 != "death" ) && ( !_func_0012( var_5 ) || var_5 != "death" ) )
        self endon( "death" );

    var_6 = _func_00E3();

    if ( _func_0012( var_0 ) )
        childthread _id_4390( var_0, var_6 );

    if ( _func_0012( var_1 ) )
        childthread _id_4390( var_1, var_6 );

    if ( _func_0012( var_2 ) )
        childthread _id_4390( var_2, var_6 );

    if ( _func_0012( var_3 ) )
        childthread _id_4390( var_3, var_6 );

    if ( _func_0012( var_4 ) )
        childthread _id_4390( var_4, var_6 );

    if ( _func_0012( var_5 ) )
        childthread _id_4390( var_5, var_6 );

    var_6 waittill( "returned", var_7 );
    var_6 notify( "die" );
    return var_7;
}

waittill_any_return_no_endon_death( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_00E3();

    if ( _func_0012( var_0 ) )
        childthread _id_4391( var_0, var_6 );

    if ( _func_0012( var_1 ) )
        childthread _id_4391( var_1, var_6 );

    if ( _func_0012( var_2 ) )
        childthread _id_4391( var_2, var_6 );

    if ( _func_0012( var_3 ) )
        childthread _id_4391( var_3, var_6 );

    if ( _func_0012( var_4 ) )
        childthread _id_4391( var_4, var_6 );

    if ( _func_0012( var_5 ) )
        childthread _id_4391( var_5, var_6 );

    var_6 waittill( "returned", var_7 );
    var_6 notify( "die" );
    return var_7;
}

_id_4362( var_0 )
{
    var_1 = _func_00E3();
    var_2 = 0;
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        childthread _id_4390( var_4, var_1 );

        if ( var_4 == "death" )
            var_2 = 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !var_2 )
        self endon( "death" );

    var_1 waittill( "returned", var_6 );
    var_1 notify( "die" );
    return var_6;
}

waittill_any_in_array_return_no_endon_death( var_0 )
{
    var_1 = _func_00E3();
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        childthread _id_4391( var_3, var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_1 waittill( "returned", var_5 );
    var_1 notify( "die" );
    return var_5;
}

_id_4360( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_3 = 0;
    var_4 = var_0;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        childthread _id_4390( var_5, var_2 );

        if ( var_5 == "death" )
            var_3 = 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !var_3 )
        self endon( "death" );

    var_2 childthread _id_0576( var_1 );
    var_2 waittill( "returned", var_7 );
    var_2 notify( "die" );
    return var_7;
}

_id_4361( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        childthread _id_4391( var_4, var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_2 thread _id_0576( var_1 );
    var_2 waittill( "returned", var_6 );
    var_2 notify( "die" );
    return var_6;
}

_id_4365( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( ( !_func_0012( var_1 ) || var_1 != "death" ) && ( !_func_0012( var_2 ) || var_2 != "death" ) && ( !_func_0012( var_3 ) || var_3 != "death" ) && ( !_func_0012( var_4 ) || var_4 != "death" ) && ( !_func_0012( var_5 ) || var_5 != "death" ) && ( !_func_0012( var_6 ) || var_6 != "death" ) )
        self endon( "death" );

    var_7 = _func_00E3();

    if ( _func_0012( var_1 ) )
        childthread _id_4390( var_1, var_7 );

    if ( _func_0012( var_2 ) )
        childthread _id_4390( var_2, var_7 );

    if ( _func_0012( var_3 ) )
        childthread _id_4390( var_3, var_7 );

    if ( _func_0012( var_4 ) )
        childthread _id_4390( var_4, var_7 );

    if ( _func_0012( var_5 ) )
        childthread _id_4390( var_5, var_7 );

    if ( _func_0012( var_6 ) )
        childthread _id_4390( var_6, var_7 );

    var_7 childthread _id_0576( var_0 );
    var_7 waittill( "returned", var_8 );
    var_7 notify( "die" );
    return var_8;
}

_id_0576( var_0 )
{
    self endon( "die" );
    wait( var_0 );
    self notify( "returned", "timeout" );
}

_id_4366( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_00E3();

    if ( _func_0012( var_1 ) )
        childthread _id_4391( var_1, var_6 );

    if ( _func_0012( var_2 ) )
        childthread _id_4391( var_2, var_6 );

    if ( _func_0012( var_3 ) )
        childthread _id_4391( var_3, var_6 );

    if ( _func_0012( var_4 ) )
        childthread _id_4391( var_4, var_6 );

    if ( _func_0012( var_5 ) )
        childthread _id_4391( var_5, var_6 );

    var_6 childthread _id_0576( var_0 );
    var_6 waittill( "returned", var_7 );
    var_6 notify( "die" );
    return var_7;
}

_id_435E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( _func_0012( var_1 ) )
        self endon( var_1 );

    if ( _func_0012( var_2 ) )
        self endon( var_2 );

    if ( _func_0012( var_3 ) )
        self endon( var_3 );

    if ( _func_0012( var_4 ) )
        self endon( var_4 );

    if ( _func_0012( var_5 ) )
        self endon( var_5 );

    if ( _func_0012( var_6 ) )
        self endon( var_6 );

    if ( _func_0012( var_7 ) )
        self endon( var_7 );

    self waittill( var_0 );
}

_id_435F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    if ( _func_0012( var_2 ) && _func_0012( var_3 ) )
        var_2 endon( var_3 );

    if ( _func_0012( var_4 ) && _func_0012( var_5 ) )
        var_4 endon( var_5 );

    if ( _func_0012( var_6 ) && _func_0012( var_7 ) )
        var_6 endon( var_7 );

    if ( _func_0012( var_8 ) && _func_0012( var_9 ) )
        var_8 endon( var_9 );

    if ( _func_0012( var_10 ) && _func_0012( var_11 ) )
        var_10 endon( var_11 );

    if ( _func_0012( var_12 ) && _func_0012( var_13 ) )
        var_12 endon( var_13 );

    var_0 waittill( var_1 );
}

_id_23D1()
{
    if ( !_func_0012( self._id_1979 ) )
        return 0;

    return _func_0020() < self._id_1979;
}

_id_1942( var_0 )
{
    return _func_0012( level._id_1939[var_0] );
}

_id_1939( var_0 )
{
    return level._id_1939[var_0];
}

_id_2239()
{
    level._id_1939 = [];
    level._id_1957 = [];
    level._id_1AEA = 0;

    if ( !_func_0012( level._id_39D5 ) )
        level._id_39D5 = ::_id_1699;

    level._id_1946 = _func_00E3();
    level._id_1946 _id_0958();
}

_id_1943( var_0 )
{
    if ( !_func_0012( level._id_1939 ) )
        _id_2239();

    level._id_1939[var_0] = 0;

    if ( !_func_0012( level._id_3ED6 ) )
    {
        _id_2274();
        level._id_3ED6[var_0] = [];
    }
    else if ( !_func_0012( level._id_3ED6[var_0] ) )
        level._id_3ED6[var_0] = [];

    if ( _id_2458( var_0, "aa_" ) )
        thread [[ level._id_39D5 ]]( var_0 );
}

_id_1699( var_0 )
{

}

_id_2458( var_0, var_1 )
{
    if ( var_1.size > var_0.size )
        return 0;

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( var_0[var_2] != var_1[var_2] )
            return 0;
    }

    return 1;
}

_id_1945( var_0, var_1 )
{
    level._id_1939[var_0] = 1;
    _id_3664( var_0 );

    if ( _func_0012( var_1 ) )
        level notify( var_0, var_1 );
    else
        level notify( var_0 );
}

_id_0958()
{
    self._id_4031 = "generic" + level._id_1AEA;
    level._id_1AEA++;
}

_id_194A( var_0 )
{
    var_1 = undefined;

    while ( !_id_1939( var_0 ) )
    {
        var_1 = undefined;
        level waittill( var_0, var_1 );
    }

    if ( _func_0012( var_1 ) )
        return var_1;
}

_id_193B( var_0 )
{
    if ( !_id_1939( var_0 ) )
        return;

    level._id_1939[var_0] = 0;
    _id_3664( var_0 );
    level notify( var_0 );
}

_id_1951( var_0 )
{
    while ( _id_1939( var_0 ) )
        level waittill( var_0 );
}

_id_4373( var_0, var_1 )
{
    self endon( var_0 );
    self waittill( var_1 );
}

_id_0908( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !_func_0012( var_2 ) )
    {
        var_11 = var_0;

        for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
        {
            var_12 = var_11[var_13];
            var_12 thread [[ var_1 ]]();
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        if ( !_func_0012( var_3 ) )
        {
            var_14 = var_0;

            for ( var_15 = _func_00B7( var_14 ); _func_0012( var_15 ); var_15 = _func_00B8( var_14, var_15 ) )
            {
                var_12 = var_14[var_15];
                var_12 thread [[ var_1 ]]( var_2 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_4 ) )
        {
            var_16 = var_0;

            for ( var_17 = _func_00B7( var_16 ); _func_0012( var_17 ); var_17 = _func_00B8( var_16, var_17 ) )
            {
                var_12 = var_16[var_17];
                var_12 thread [[ var_1 ]]( var_2, var_3 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_5 ) )
        {
            var_18 = var_0;

            for ( var_19 = _func_00B7( var_18 ); _func_0012( var_19 ); var_19 = _func_00B8( var_18, var_19 ) )
            {
                var_12 = var_18[var_19];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_6 ) )
        {
            var_20 = var_0;

            for ( var_21 = _func_00B7( var_20 ); _func_0012( var_21 ); var_21 = _func_00B8( var_20, var_21 ) )
            {
                var_12 = var_20[var_21];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_7 ) )
        {
            var_22 = var_0;

            for ( var_23 = _func_00B7( var_22 ); _func_0012( var_23 ); var_23 = _func_00B8( var_22, var_23 ) )
            {
                var_12 = var_22[var_23];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_8 ) )
        {
            var_24 = var_0;

            for ( var_25 = _func_00B7( var_24 ); _func_0012( var_25 ); var_25 = _func_00B8( var_24, var_25 ) )
            {
                var_12 = var_24[var_25];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6, var_7 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_9 ) )
        {
            var_26 = var_0;

            for ( var_27 = _func_00B7( var_26 ); _func_0012( var_27 ); var_27 = _func_00B8( var_26, var_27 ) )
            {
                var_12 = var_26[var_27];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        if ( !_func_0012( var_10 ) )
        {
            var_28 = var_0;

            for ( var_29 = _func_00B7( var_28 ); _func_0012( var_29 ); var_29 = _func_00B8( var_28, var_29 ) )
            {
                var_12 = var_28[var_29];
                var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            return;
        }

        var_30 = var_0;

        for ( var_31 = _func_00B7( var_30 ); _func_0012( var_31 ); var_31 = _func_00B8( var_30, var_31 ) )
        {
            var_12 = var_30[var_31];
            var_12 thread [[ var_1 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_08E0( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_4 ) )
    {
        var_5 = var_0;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];
            var_6 call [[ var_1 ]]( var_2, var_3, var_4 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_3 ) )
    {
        var_8 = var_0;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_6 = var_8[var_9];
            var_6 call [[ var_1 ]]( var_2, var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_2 ) )
    {
        var_10 = var_0;

        for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
        {
            var_6 = var_10[var_11];
            var_6 call [[ var_1 ]]( var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    var_12 = var_0;

    for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
    {
        var_6 = var_12[var_13];
        var_6 call [[ var_1 ]]();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2AD9( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_4 ) )
    {
        var_5 = var_0;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];
            call [[ var_1 ]]( var_6, var_2, var_3, var_4 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_3 ) )
    {
        var_8 = var_0;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_6 = var_8[var_9];
            call [[ var_1 ]]( var_6, var_2, var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_2 ) )
    {
        var_10 = var_0;

        for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
        {
            var_6 = var_10[var_11];
            call [[ var_1 ]]( var_6, var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    var_12 = var_0;

    for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
    {
        var_6 = var_12[var_13];
        call [[ var_1 ]]( var_6 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0909( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    _id_0908( var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_090A( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    _id_0908( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
}

_id_3EF9( var_0, var_1 )
{
    if ( _func_0012( var_0 ) && _func_0012( var_1 ) )
    {
        var_2 = _func_00E0( var_0, var_1 );
        _id_0908( var_2, ::_id_3EFA );
    }
    else
        _id_3EFA();
}

_id_3EFA()
{
    if ( _func_0012( self._id_30F2 ) )
        self._id_01A8 = self._id_30F2;

    self._id_3EF7 = undefined;
}

_id_3EF7( var_0, var_1 )
{
    if ( _func_0012( var_0 ) && _func_0012( var_1 ) )
    {
        var_2 = _func_00E0( var_0, var_1 );
        _id_0908( var_2, ::_id_3EF8 );
    }
    else
        _id_3EF8();
}

_id_3EF8()
{
    if ( !_func_0012( self._id_30F2 ) )
        self._id_30F2 = self._id_01A8;

    if ( self._id_01A8 == self._id_30F2 )
        self._id_01A8 += ( 0, 0, -10000 );

    self._id_3EF7 = 1;
}

_id_3664( var_0 )
{
    if ( !_func_0012( level._id_3ED6 ) )
        return;

    level._id_3ED6[var_0] = _id_08FD( level._id_3ED6[var_0] );
    _id_0908( level._id_3ED6[var_0], ::_id_40A9 );
}

_id_40A9()
{
    var_0 = 1;

    if ( _func_0012( self._id_3424 ) )
    {
        var_0 = 0;
        var_1 = _id_10B3( self._id_3424 );
        var_2 = var_1;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( _id_1939( var_3 ) )
            {
                var_0 = 1;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_5 = 1;

    if ( _func_0012( self._id_3422 ) )
    {
        var_1 = _id_10B3( self._id_3422 );
        var_6 = var_1;

        for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
        {
            var_3 = var_6[var_7];

            if ( _id_1939( var_3 ) )
            {
                var_5 = 0;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    [[ level._id_3EDA[var_0 && var_5] ]]();
}

_id_10B3( var_0 )
{
    var_1 = _func_0070( var_0, " " );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( !_func_0012( level._id_1939[var_1[var_2]] ) )
            _id_1943( var_1[var_2] );
    }

    return var_1;
}

_id_2274()
{
    level._id_3ED6 = [];
    level._id_3EDA[1] = ::_id_3EF9;
    level._id_3EDA[0] = ::_id_3EF7;
}

_id_1E07( var_0, var_1 )
{
    var_2 = level._id_3C42[var_1][var_0];

    if ( !_func_0012( var_2 ) )
        return undefined;

    if ( var_2.size > 1 )
        return undefined;

    return var_2[0];
}

_id_1E09( var_0, var_1 )
{
    var_2 = level._id_3C42[var_1][var_0];

    if ( !_func_0012( var_2 ) )
        return [];

    return var_2;
}

_id_3C41()
{
    level._id_3C42 = [];
    level._id_3C42["target"] = [];
    level._id_3C42["targetname"] = [];
    level._id_3C42["script_noteworthy"] = [];
    level._id_3C42["script_linkname"] = [];
    var_0 = level._id_3C3D;

    for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
    {
        var_1 = var_0[var_3];

        if ( _func_0012( var_1._id_0277 ) )
        {
            if ( !_func_0012( level._id_3C42["targetname"][var_1._id_0277] ) )
                level._id_3C42["targetname"][var_1._id_0277] = [];

            var_2 = level._id_3C42["targetname"][var_1._id_0277].size;
            level._id_3C42["targetname"][var_1._id_0277][var_2] = var_1;
        }

        if ( _func_0012( var_1._id_0275 ) )
        {
            if ( !_func_0012( level._id_3C42["target"][var_1._id_0275] ) )
                level._id_3C42["target"][var_1._id_0275] = [];

            var_2 = level._id_3C42["target"][var_1._id_0275].size;
            level._id_3C42["target"][var_1._id_0275][var_2] = var_1;
        }

        if ( _func_0012( var_1._id_01F4 ) )
        {
            if ( !_func_0012( level._id_3C42["script_noteworthy"][var_1._id_01F4] ) )
                level._id_3C42["script_noteworthy"][var_1._id_01F4] = [];

            var_2 = level._id_3C42["script_noteworthy"][var_1._id_01F4].size;
            level._id_3C42["script_noteworthy"][var_1._id_01F4][var_2] = var_1;
        }

        if ( _func_0012( var_1._id_01F2 ) )
            level._id_3C42["script_linkname"][var_1._id_01F2][0] = var_1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_18AA( var_0 )
{

}

_id_18A8()
{

}

_id_18A6( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;
}

_id_18A7( var_0, var_1 )
{

}

_id_18A5()
{

}

_id_18A4()
{

}

_id_18A9( var_0 )
{

}

_id_08F4( var_0, var_1 )
{
    var_2 = [];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4 != var_1 )
            var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_08F5( var_0, var_1 )
{
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_0 = _id_08F4( var_0, var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_08FD( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_0012( var_3 ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    return var_1;
}

_id_08F7( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_8 = _func_00B7( var_2 ); _func_0012( var_8 ); var_8 = _func_00B8( var_2, var_8 ) )
    {
        var_3 = var_2[var_8];

        if ( !_func_0012( var_3 ) )
            continue;

        var_4 = 1;
        var_5 = var_1;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];

            if ( var_3 == var_6 )
            {
                var_4 = 0;
                break;
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )

        if ( var_4 )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 6 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_08EF( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_4 ) )
    {
        var_5 = var_0;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];
            thread [[ var_1 ]]( var_6, var_2, var_3, var_4 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_3 ) )
    {
        var_8 = var_0;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_6 = var_8[var_9];
            thread [[ var_1 ]]( var_6, var_2, var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_2 ) )
    {
        var_10 = var_0;

        for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
        {
            var_6 = var_10[var_11];
            thread [[ var_1 ]]( var_6, var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    var_12 = var_0;

    for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
    {
        var_6 = var_12[var_13];
        thread [[ var_1 ]]( var_6 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_08EE( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_4 ) )
    {
        var_5 = var_0;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];
            call [[ var_1 ]]( var_6, var_2, var_3, var_4 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_3 ) )
    {
        var_8 = var_0;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_6 = var_8[var_9];
            call [[ var_1 ]]( var_6, var_2, var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    if ( _func_0012( var_2 ) )
    {
        var_10 = var_0;

        for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
        {
            var_6 = var_10[var_11];
            call [[ var_1 ]]( var_6, var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return;
    }

    var_12 = var_0;

    for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
    {
        var_6 = var_12[var_13];
        call [[ var_1 ]]( var_6 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0657( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        return var_0;

    if ( !_func_0012( var_0 ) )
        var_0[0] = var_1;
    else
        var_0[var_0.size] = var_1;

    return var_0;
}

_id_193A( var_0 )
{

}

_id_194E( var_0, var_1 )
{
    for (;;)
    {
        if ( _id_1939( var_0 ) )
            return;

        if ( _id_1939( var_1 ) )
            return;

        level _id_4373( var_0, var_1 );
    }
}

_id_194F( var_0, var_1 )
{
    for (;;)
    {
        if ( _id_1939( var_0 ) )
            return var_0;

        if ( _id_1939( var_1 ) )
            return var_1;

        var_2 = level _id_4364( var_0, var_1 );
        return var_2;
    }
}

_id_194C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = [];

    if ( _func_0012( var_5 ) )
    {
        var_6[var_6.size] = var_0;
        var_6[var_6.size] = var_1;
        var_6[var_6.size] = var_2;
        var_6[var_6.size] = var_3;
        var_6[var_6.size] = var_4;
        var_6[var_6.size] = var_5;
    }
    else if ( _func_0012( var_4 ) )
    {
        var_6[var_6.size] = var_0;
        var_6[var_6.size] = var_1;
        var_6[var_6.size] = var_2;
        var_6[var_6.size] = var_3;
        var_6[var_6.size] = var_4;
    }
    else if ( _func_0012( var_3 ) )
    {
        var_6[var_6.size] = var_0;
        var_6[var_6.size] = var_1;
        var_6[var_6.size] = var_2;
        var_6[var_6.size] = var_3;
    }
    else if ( _func_0012( var_2 ) )
    {
        var_6[var_6.size] = var_0;
        var_6[var_6.size] = var_1;
        var_6[var_6.size] = var_2;
    }
    else if ( _func_0012( var_1 ) )
    {
        _id_194E( var_0, var_1 );
        return;
    }
    else
        return;

    for (;;)
    {
        for ( var_7 = 0; var_7 < var_6.size; var_7++ )
        {
            if ( _id_1939( var_6[var_7] ) )
                return;
        }

        level _id_435E( var_0, var_1, var_2, var_3, var_4, var_5 );
    }
}

_id_194D( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];

    if ( _func_0012( var_4 ) )
    {
        var_5[var_5.size] = var_0;
        var_5[var_5.size] = var_1;
        var_5[var_5.size] = var_2;
        var_5[var_5.size] = var_3;
        var_5[var_5.size] = var_4;
    }
    else if ( _func_0012( var_3 ) )
    {
        var_5[var_5.size] = var_0;
        var_5[var_5.size] = var_1;
        var_5[var_5.size] = var_2;
        var_5[var_5.size] = var_3;
    }
    else if ( _func_0012( var_2 ) )
    {
        var_5[var_5.size] = var_0;
        var_5[var_5.size] = var_1;
        var_5[var_5.size] = var_2;
    }
    else if ( _func_0012( var_1 ) )
    {
        var_6 = _id_194F( var_0, var_1 );
        return var_6;
    }
    else
        return;

    for (;;)
    {
        for ( var_7 = 0; var_7 < var_5.size; var_7++ )
        {
            if ( _id_1939( var_5[var_7] ) )
                return var_5[var_7];
        }

        var_6 = level _id_4364( var_0, var_1, var_2, var_3, var_4 );
        return var_6;
    }
}

_id_194B( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_0 ) )
        _id_194A( var_0 );

    if ( _func_0012( var_1 ) )
        _id_194A( var_1 );

    if ( _func_0012( var_2 ) )
        _id_194A( var_2 );

    if ( _func_0012( var_3 ) )
        _id_194A( var_3 );
}

_id_1950( var_0, var_1 )
{
    var_2 = var_1 * 1000;
    var_3 = _func_0020();

    for (;;)
    {
        if ( _id_1939( var_0 ) )
            break;

        if ( _func_0020() >= var_3 + var_2 )
            break;

        var_4 = var_2 - ( _func_0020() - var_3 );
        var_5 = var_4 / 1000;
        _id_42F8( var_0, var_5 );
    }
}

_id_1952( var_0, var_1 )
{
    var_2 = _func_0020();

    for (;;)
    {
        if ( !_id_1939( var_0 ) )
            break;

        if ( _func_0020() >= var_2 + var_1 * 1000 )
            break;

        _id_42F8( var_0, var_1 );
    }
}

_id_42F8( var_0, var_1 )
{
    level endon( var_0 );
    wait( var_1 );
}

_id_12F2( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    thread _id_12F3( var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_12F3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( _id_2447() )
    {
        self endon( "death" );
        self endon( "stop_delay_call" );
    }

    wait( var_1 );

    if ( _func_0012( var_9 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else if ( _func_0012( var_8 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else if ( _func_0012( var_7 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6, var_7 );
    else if ( _func_0012( var_6 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6 );
    else if ( _func_0012( var_5 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4, var_5 );
    else if ( _func_0012( var_4 ) )
        self call [[ var_0 ]]( var_2, var_3, var_4 );
    else if ( _func_0012( var_3 ) )
        self call [[ var_0 ]]( var_2, var_3 );
    else if ( _func_0012( var_2 ) )
        self call [[ var_0 ]]( var_2 );
    else
        self call [[ var_0 ]]();
}

_id_2ADA( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    thread _id_2ADB( var_1, var_0, var_2, var_3, var_4, var_5 );
}

_id_2ADB( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    wait( var_1 );

    if ( _func_0012( var_5 ) )
        call [[ var_0 ]]( var_2, var_3, var_4, var_5 );
    else if ( _func_0012( var_4 ) )
        call [[ var_0 ]]( var_2, var_3, var_4 );
    else if ( _func_0012( var_3 ) )
        call [[ var_0 ]]( var_2, var_3 );
    else if ( _func_0012( var_2 ) )
        call [[ var_0 ]]( var_2 );
    else
        call [[ var_0 ]]();
}

_id_2447()
{
    if ( !_func_0012( level._id_2447 ) )
        level._id_2447 = !_id_3C30( _func_001C( "mapname" ), "mp_" );

    return level._id_2447;
}

_id_2448()
{
    if ( !_func_0012( level._id_2448 ) )
        level._id_2448 = _id_3C30( _func_001C( "mapname" ), "so_td_" );

    return level._id_2448;
}

_id_3C30( var_0, var_1 )
{
    if ( var_0.size < var_1.size )
        return 0;

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( _func_006F( var_0[var_2] ) != _func_006F( var_1[var_2] ) )
            return 0;
    }

    return 1;
}

_id_2F4B( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_0[0];

    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    if ( !_func_0012( var_2 ) )
        var_2 = 1;

    if ( !_func_0012( var_3 ) )
        var_3 = 1;

    if ( !_func_0012( var_4 ) )
        var_4 = 0.05;

    for ( var_6 = 1; var_6 < var_0.size; var_6++ )
    {
        thread _id_1596( var_5, var_0[var_6], var_1, var_2, var_3, var_4 );
        var_5 = var_0[var_6];
    }
}

_id_1596( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_5 = _func_0020() + var_5 * 1000;

    while ( _func_0020() < var_5 )
        wait 0.05;
}

_id_3CE9( var_0, var_1 )
{
    var_2 = [];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_2[var_5] = var_4;
    }

    __asm_var_clear( 2 )
    var_6 = var_1;

    for ( var_5 = _func_00B7( var_6 ); _func_0012( var_5 ); var_5 = _func_00B8( var_6, var_5 ) )
    {
        var_4 = var_6[var_5];
        var_2[var_5] = var_4;
    }

    __asm_var_clear( 0 )
    return var_2;
}

_id_08E1( var_0, var_1 )
{
    var_2 = [];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_6 = var_1;

    for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
    {
        var_4 = var_6[var_7];
        var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    return var_2;
}

array_combine_non_integer_indices( var_0, var_1 )
{
    var_2 = [];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_2[var_5] = var_4;
    }

    __asm_var_clear( 2 )
    var_6 = var_1;

    for ( var_5 = _func_00B7( var_6 ); _func_0012( var_5 ); var_5 = _func_00B8( var_6, var_5 ) )
    {
        var_4 = var_6[var_5];
        var_2[var_5] = var_4;
    }

    __asm_var_clear( 0 )
    return var_2;
}

_id_08F3( var_0 )
{
    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = _func_003B( var_0.size );
        var_3 = var_0[var_1];
        var_0[var_1] = var_0[var_2];
        var_0[var_2] = var_3;
    }

    return var_0;
}

_id_08DF( var_0, var_1 )
{
    var_0[var_0.size] = var_1;
    return var_0;
}

_id_08EC( var_0, var_1, var_2 )
{
    if ( var_2 == var_0.size )
    {
        var_3 = var_0;
        var_3[var_3.size] = var_1;
        return var_3;
    }

    var_3 = [];
    var_4 = 0;

    for ( var_5 = 0; var_5 < var_0.size; var_5++ )
    {
        if ( var_5 == var_2 )
        {
            var_3[var_5] = var_1;
            var_4 = 1;
        }

        var_3[var_5 + var_4] = var_0[var_5];
    }

    return var_3;
}

_id_08E4( var_0, var_1 )
{
    if ( var_0.size <= 0 )
        return 0;

    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == var_1 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_08E8( var_0, var_1 )
{
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == var_1 )
            return var_4;
    }

    __asm_var_clear( 2 )
    return undefined;
}

_id_1986( var_0 )
{
    var_1 = ( 0, var_0[1], 0 );
    return var_1;
}

_id_1987( var_0 )
{
    var_1 = ( var_0[0], var_0[1], 0 );
    return var_1;
}

_id_1587( var_0, var_1, var_2, var_3 )
{
    level endon( "newpath" );
    var_4 = [];
    var_5 = _func_0060( var_0 - var_1 );
    var_6 = _func_0065( var_5 );
    var_7 = _func_0066( var_5 );
    var_8 = _func_0064( var_5 );
    var_9 = _func_0055( var_0, var_1 );
    var_10 = [];
    var_11 = 0.1;
    var_10[0] = var_0;
    var_10[1] = var_0 + var_6 * ( var_9 * var_11 ) + var_7 * ( var_9 * -0.1 );
    var_10[2] = var_1;
    var_10[3] = var_0 + var_6 * ( var_9 * ( -1 * var_11 ) ) + var_7 * ( var_9 * -0.1 );
    var_10[4] = var_0;
    var_10[5] = var_0 + var_8 * ( var_9 * var_11 ) + var_7 * ( var_9 * -0.1 );
    var_10[6] = var_1;
    var_10[7] = var_0 + var_8 * ( var_9 * ( -1 * var_11 ) ) + var_7 * ( var_9 * -0.1 );
    var_10[8] = var_0;
    var_12 = var_2[0];
    var_13 = var_2[1];
    var_14 = var_2[2];
    _id_2F4B( var_10, var_12, var_13, var_14, var_3 );
}

_id_1B8D()
{
    var_0 = [];

    if ( _func_0012( self._id_3469 ) )
    {
        var_1 = _id_1B93();
        var_2 = var_1;

        for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
        {
            var_3 = var_2[var_5];
            var_4 = _func_00E0( var_3, "script_linkname" );

            if ( var_4.size > 0 )
                var_0 = _id_08E1( var_0, var_4 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }

    return var_0;
}

_id_1B92()
{
    var_0 = [];

    if ( _func_0012( self._id_3469 ) )
    {
        var_1 = _id_1B93();
        var_2 = var_1;

        for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
        {
            var_3 = var_2[var_5];
            var_4 = _func_00A3( var_3, "script_linkname" );

            if ( var_4.size > 0 )
                var_0 = _id_08E1( var_0, var_4 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }

    return var_0;
}

_id_1B8C()
{
    var_0 = _id_1B8D();
    return var_0[0];
}

_id_1B91()
{
    var_0 = _id_1B92();
    return var_0[0];
}

_id_1B93()
{
    return _func_0070( self._id_3469, " " );
}

_id_32EC( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_00E0( var_0, "targetname" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = _id_1E09( var_0, "targetname" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = call [[ level._id_1D58 ]]( var_0, "targetname" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = _func_00A3( var_0, "targetname" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
}

_id_32EB( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_00E0( var_0, "script_noteworthy" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = _id_1E09( var_0, "script_noteworthy" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = call [[ level._id_1D58 ]]( var_0, "script_noteworthy" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
    var_5 = _func_00A3( var_0, "script_noteworthy" );
    _id_0908( var_5, var_1, var_2, var_3, var_4 );
}

_id_1586( var_0, var_1, var_2 )
{
    level endon( "newpath" );
    var_3 = [];
    var_4 = _func_0060( var_0 - var_1 );
    var_5 = _func_0065( var_4 );
    var_6 = _func_0066( var_4 );
    var_7 = _func_0055( var_0, var_1 );
    var_8 = [];
    var_9 = 0.05;
    var_8[0] = var_0;
    var_8[1] = var_0 + var_5 * ( var_7 * var_9 ) + var_6 * ( var_7 * -0.2 );
    var_8[2] = var_1;
    var_8[3] = var_0 + var_5 * ( var_7 * ( -1 * var_9 ) ) + var_6 * ( var_7 * -0.2 );

    for ( var_10 = 0; var_10 < 4; var_10++ )
    {
        var_11 = var_10 + 1;

        if ( var_11 >= 4 )
            var_11 = 0;
    }
}

_id_1593( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = ( 0, 1, 0 );

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    if ( !_func_0012( var_4 ) )
        var_4 = 0.05;

    if ( var_3 )
        var_5 = _func_0045( var_4 / 0.05 );
    else
        var_5 = _func_0045( var_1 / 0.05 );

    var_6 = [];
    var_7 = [];
    var_8 = _func_0020();

    for ( var_9 = var_8 + var_1 * 1000; var_8 < var_9 && _func_0012( var_0 ); var_8 = _func_0020() )
    {
        var_6[0] = var_0 _meth_80A8( 1, 1, 1 );
        var_6[1] = var_0 _meth_80A8( 1, 1, -1 );
        var_6[2] = var_0 _meth_80A8( -1, 1, -1 );
        var_6[3] = var_0 _meth_80A8( -1, 1, 1 );
        var_7[0] = var_0 _meth_80A8( 1, -1, 1 );
        var_7[1] = var_0 _meth_80A8( 1, -1, -1 );
        var_7[2] = var_0 _meth_80A8( -1, -1, -1 );
        var_7[3] = var_0 _meth_80A8( -1, -1, 1 );

        for ( var_10 = 0; var_10 < 4; var_10++ )
        {
            var_11 = var_10 + 1;

            if ( var_11 == 4 )
                var_11 = 0;
        }

        if ( !var_3 )
            return;

        wait( var_4 );
    }
}

_id_15A3( var_0, var_1, var_2, var_3, var_4 )
{
    _id_1593( var_0, var_1, var_2, var_3, var_4 );
}

_id_15A2( var_0, var_1, var_2, var_3, var_4 )
{
    _id_1593( var_0, var_1, var_2, var_3, var_4 );
}

_id_1CD0( var_0 )
{
    return level._id_0514[var_0];
}

_id_1A97( var_0 )
{
    return _func_0012( level._id_0514[var_0] );
}

_id_2FCD( var_0, var_1 )
{
    var_2 = var_1 + "," + var_0;

    if ( _func_0012( level._id_1185[var_2] ) )
        return;

    level._id_1185[var_2] = 1;
}

_id_18A0( var_0 )
{

}

_id_1D1D()
{
    return self._id_334A;
}

_id_2EFE()
{

}

_id_246B()
{
    return !self._id_1457;
}

_id_0510()
{
    if ( !_func_0012( self._id_1457 ) )
        self._id_1457 = 0;

    self._id_1457++;
    self _meth_8120();
}

_id_0517()
{
    if ( !_func_0012( self._id_1457 ) )
        self._id_1457 = 0;
    else if ( self._id_1457 > 0 )
    {
        self._id_1457--;

        if ( self._id_1457 == 0 )
            self _meth_8121();
    }
}

_id_3238()
{
    self._id_1457 = 0;
    self _meth_8121();
}

_id_0511()
{
    if ( !_func_0012( self._id_1458 ) )
        self._id_1458 = 0;

    self._id_1458++;
    self _meth_8113();
}

_id_0518()
{
    if ( !_func_0012( self._id_1458 ) )
        self._id_1458 = 0;

    self._id_1458--;

    if ( !self._id_1458 )
        self _meth_8114();
}

_id_248C()
{
    return !self._id_1458;
}

_id_0512()
{
    if ( !_func_0012( self._id_1459 ) )
        self._id_1459 = 0;

    self._id_1459++;
    self _meth_8117();
}

_id_0519()
{
    if ( !_func_0012( self._id_1459 ) )
        self._id_1459 = 0;

    self._id_1459--;

    if ( !self._id_1459 )
        self _meth_8118();
}

_id_248F()
{
    return !self._id_1459;
}

_id_050F()
{
    if ( !_func_0012( self._id_1455 ) )
        self._id_1455 = 0;

    self._id_1455++;
    self _meth_8115();
}

_id_0516()
{
    if ( !_func_0012( self._id_1455 ) )
        self._id_1455 = 0;

    self._id_1455--;

    if ( !self._id_1455 )
        self _meth_8116();
}

_id_2419()
{
    return !self._id_1455;
}

_id_30A9( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )

    if ( !var_1.size )
        return undefined;

    return var_1[_func_003B( var_1.size )];
}

_id_3A10()
{
    var_0 = _func_002D( "script_model", ( 0, 0, 0 ) );
    var_0 _meth_802C( "tag_origin" );
    var_0 _meth_82E8();

    if ( _func_0012( self._id_01A8 ) )
        var_0._id_01A8 = self._id_01A8;

    if ( _func_0012( self._id_002F ) )
        var_0._id_002F = self._id_002F;

    return var_0;
}

_id_4385( var_0, var_1 )
{
    self endon( var_0 );
    wait( var_1 );
}

_id_4387( var_0, var_1 )
{
    self endon( var_0 );
    wait( var_1 );
    return "timeout";
}

_id_18A3()
{
    level._id_18AB = 0;
    level._id_18A1 = 1;
    _id_18A1( "GAMEPRINTSTARTFILE:" );
}

_id_18A1( var_0 )
{
    level._id_18AB++;

    if ( level._id_18AB > 200 )
    {
        wait 0.05;
        level._id_18AB = 0;
    }
}

_id_18A2( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 0;

    if ( var_1 )
        _id_18A1( "GAMEPRINTENDFILE:GAMEPRINTP4ENABLED:" + var_0 );
    else
        _id_18A1( "GAMEPRINTENDFILE:" + var_0 );

    var_2 = _func_0020() + 4000;

    while ( _func_001D( "LAUNCHER_PRINT_SUCCESS" ) == 0 && _func_001C( "LAUNCHER_PRINT_FAIL" ) == "0" && _func_0020() < var_2 )
        wait 0.05;

    if ( !( _func_0020() < var_2 ) )
    {
        _func_00DD( "LAUNCHER_PRINT_FAIL:( TIMEOUT ): launcherconflict? restart launcher and try again? " );
        level._id_18A1 = undefined;
        return 0;
    }

    var_3 = _func_001C( "LAUNCHER_PRINT_FAIL" );

    if ( var_3 != "0" )
    {
        _func_00DD( "LAUNCHER_PRINT_FAIL:( " + var_3 + " ): launcherconflict? restart launcher and try again? " );
        level._id_18A1 = undefined;
        return 0;
    }

    level._id_18A1 = undefined;
    return 1;
}

_id_25FE( var_0 )
{
    level._id_18AB = 0;
    _id_18A1( "LAUNCHER_CLIP:" + var_0 );
}

_id_23C4()
{
    if ( !_func_0012( self ) )
        return 0;

    return _func_0012( self._id_13C0 );
}

_id_2D4F()
{
    _id_0359::_id_3BF9();
}

_id_0601()
{
    common_scripts\_exploder::activate_individual_exploder_proc();
}

_id_4341()
{
    wait 0.05;
}

_id_1C04( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = self._id_0275;

    var_1 = _func_00DF( var_0, "targetname" );

    if ( _func_0012( var_1 ) )
        return var_1;

    if ( _id_2447() )
    {
        var_1 = call [[ level._id_1D5D ]]( var_0, "targetname" );

        if ( _func_0012( var_1 ) )
            return var_1;
    }

    var_1 = _id_1E07( var_0, "targetname" );

    if ( _func_0012( var_1 ) )
        return var_1;

    var_1 = _func_00A2( var_0, "targetname" );

    if ( _func_0012( var_1 ) )
        return var_1;
}

_id_1BB0( var_0 )
{
    var_1 = _func_00DF( var_0, "script_noteworthy" );

    if ( _func_0012( var_1 ) )
        return var_1;

    if ( _id_2447() )
    {
        var_1 = call [[ level._id_1D5D ]]( var_0, "script_noteworthy" );

        if ( _func_0012( var_1 ) )
            return var_1;
    }

    var_1 = _id_1E07( var_0, "script_noteworthy" );

    if ( _func_0012( var_1 ) )
        return var_1;

    var_1 = _func_00A2( var_0, "script_noteworthy" );

    if ( _func_0012( var_1 ) )
        return var_1;
}

_id_1492( var_0, var_1 )
{
    var_2 = level._id_1650[var_0];
    _func_008F( var_2["magnitude"], var_2["duration"], var_1, var_2["radius"] );
}

_id_2DCF( var_0, var_1 )
{
    var_2 = _func_002D( "script_origin", ( 0, 0, 0 ) );

    if ( !_func_0012( var_1 ) )
        var_1 = self._id_01A8;

    var_2._id_01A8 = var_1;
    var_2 _meth_82DE( var_0 );
    return var_2;
}

_id_2DD5( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_002D( "script_origin", ( 0, 0, 1 ) );

    if ( !_func_0012( var_1 ) )
        var_1 = self._id_01A8;

    var_4._id_01A8 = var_1;
    var_4._id_002F = var_2;

    if ( _id_2447() )
    {
        if ( _func_0012( var_3 ) && var_3 )
            var_4 _meth_82DD( var_0, "sounddone" );
        else
            var_4 _meth_82D3( var_0, "sounddone" );

        var_4 waittill( "sounddone" );
    }
    else if ( _func_0012( var_3 ) && var_3 )
        var_4 _meth_82DD( var_0 );
    else
        var_4 _meth_82D3( var_0 );

    var_4 _meth_802B();
}

_id_2DD4( var_0, var_1, var_2 )
{
    _id_2DD5( var_0, var_1, ( 0, 0, 0 ), var_2 );
}

_id_271D( var_0, var_1, var_2, var_3, var_4 )
{
    _id_2720( var_0, var_1, ( 0, 0, 0 ), var_2, var_3, var_4 );
}

_id_2720( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( _func_0012( var_3 ) && var_3 )
    {
        if ( !_func_0012( level._id_1928 ) || level._id_1928 == 1 )
            _func_002F( var_0, var_1, var_2 );
    }
    else
    {
        if ( level._id_1102 && _func_0012( var_5._id_2730 ) )
            var_7 = var_5._id_2730;
        else
            var_7 = _func_002D( "script_origin", ( 0, 0, 0 ) );

        if ( _func_0012( var_4 ) )
        {
            thread _id_2721( var_4, var_7 );
            self endon( var_4 );
        }

        var_7._id_01A8 = var_1;
        var_7._id_002F = var_2;
        var_7 _meth_82DE( var_0 );

        if ( level._id_1102 )
            var_5._id_2730 = var_7;
        else
            var_7 _meth_8043();
    }
}

_id_271E( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    _id_271F( var_0, var_1, ( 0, 0, 0 ), var_2, var_3, var_4, var_5 );
}

_id_271F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _func_002D( "script_origin", ( 0, 0, 0 ) );

    if ( _func_0012( var_3 ) )
    {
        thread _id_2721( var_3, var_7 );
        self endon( var_3 );
    }

    var_7._id_01A8 = var_1;
    var_7._id_002F = var_2;

    if ( var_5 >= var_6 )
    {
        for (;;)
            wait 0.05;
    }

    if ( !_func_00AD( var_0 ) )
    {
        for (;;)
            wait 0.05;
    }

    for (;;)
    {
        wait( _func_003E( var_5, var_6 ) );
        _id_26E5( "createfx_looper" );
        thread _id_2DD5( var_0, var_7._id_01A8, var_7._id_002F, undefined );
        _id_4042( "createfx_looper" );
    }
}

_id_2721( var_0, var_1 )
{
    var_1 endon( "death" );
    self waittill( var_0 );
    var_1 _meth_802B();
}

_id_111C( var_0 )
{
    var_1 = _id_0359::_id_10F7( "loopfx", var_0 );
    var_1._id_41B2["delay"] = _id_0359::_id_1D2B();
    return var_1;
}

_id_1122( var_0 )
{
    var_1 = _id_0359::_id_10F7( "oneshotfx", var_0 );
    var_1._id_41B2["delay"] = _id_0359::_id_1D6E();
    return var_1;
}

_id_10F8( var_0 )
{
    var_1 = _id_0359::_id_10F7( "exploder", var_0 );
    var_1._id_41B2["delay"] = _id_0359::_id_1CBE();
    var_1._id_41B2["exploder_type"] = "normal";
    return var_1;
}

_id_07EF( var_0 )
{
    if ( var_0.size <= 1 )
        return var_0;

    var_1 = 0;

    for ( var_2 = var_0.size - 1; var_2 >= 1; var_2-- )
    {
        var_3 = var_0[var_2];
        var_4 = var_2;

        for ( var_5 = 0; var_5 < var_2; var_5++ )
        {
            var_6 = var_0[var_5];

            if ( _func_0071( var_6, var_3 ) > 0 )
            {
                var_3 = var_6;
                var_4 = var_5;
            }
        }

        if ( var_4 != var_2 )
        {
            var_0[var_4] = var_0[var_2];
            var_0[var_2] = var_3;
        }
    }

    return var_0;
}

_id_2366( var_0, var_1 )
{
    return _func_0071( var_0, var_1 ) > 0;
}

_id_2DCD( var_0, var_1 )
{
    var_2 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_2 endon( "death" );
    thread _id_1311( var_2 );

    if ( _func_0012( var_1 ) )
    {
        var_2._id_01A8 = self._id_01A8 + var_1;
        var_2._id_002F = self._id_002F;
        var_2 _meth_800F( self );
    }
    else
    {
        var_2._id_01A8 = self._id_01A8;
        var_2._id_002F = self._id_002F;
        var_2 _meth_800F( self );
    }

    var_2 _meth_82DE( var_0 );
    self waittill( "stop sound" + var_0 );
    var_2 _meth_8026( var_0 );
    var_2 _meth_802B();
}

_id_3BFC( var_0 )
{
    self notify( "stop sound" + var_0 );
}

_id_1311( var_0 )
{
    var_0 endon( "death" );
    self waittill( "death" );

    if ( _func_0012( var_0 ) )
        var_0 _meth_802B();
}

_id_178A( var_0 )
{
    _id_4341();
}

_id_1800( var_0 )
{
    [[ level._id_052B._id_180F ]]( var_0 );
}

_id_10B2( var_0, var_1 )
{
    _func_0019( var_0, var_1 );
}

_id_42E1()
{

}

_id_3CFF( var_0, var_1 )
{
    var_2 = self _meth_806E( var_0 );
    var_3 = self _meth_806F( var_0 );
    var_4 = _func_0066( var_3 );
    var_4 = _func_005F( var_4 ) * var_1;
    return var_2 + var_4;
}

_id_3DAD( var_0, var_1, var_2 )
{
    if ( var_0 )
        return var_1;

    return var_2;
}

_id_10CA( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    if ( !_func_0012( level._id_26E5 ) )
        level._id_26E5 = [];

    var_2 = _func_00E3();
    var_2._id_27C0 = var_1;
    var_2._id_006F = 0;
    level._id_26E5[var_0] = var_2;
}

_id_26E5( var_0 )
{
    var_1 = level._id_26E5[var_0];

    while ( var_1._id_006F >= var_1._id_27C0 )
        var_1 waittill( "unlocked" );

    var_1._id_006F++;
}

_id_2368( var_0 )
{
    var_1 = level._id_26E5[var_0];
    return var_1._id_006F > var_1._id_27C0;
}

_id_4044( var_0 )
{
    thread _id_4043( var_0 );
    wait 0.05;
}

_id_4042( var_0 )
{
    thread _id_4043( var_0 );
}

_id_4043( var_0 )
{
    wait 0.05;
    var_1 = level._id_26E5[var_0];
    var_1._id_006F--;
    var_1 notify( "unlocked" );
}

_id_1C0E()
{
    var_0 = level._id_01F0;

    if ( _func_0012( level._id_3DAB ) )
        var_0 = level._id_3DAB;

    return var_0;
}

_id_2372()
{
    if ( !level._id_0FEF )
    {
        var_0 = self _meth_833D();

        if ( _func_0012( var_0 ) )
            return var_0;
        else
            return 0;
    }

    return 1;
}

_id_08FE( var_0 )
{
    var_1 = [];

    for ( var_2 = var_0.size - 1; var_2 >= 0; var_2-- )
        var_1[var_1.size] = var_0[var_2];

    return var_1;
}

_id_1489( var_0, var_1 )
{
    var_2 = ( var_0[0] - var_1[0], var_0[1] - var_1[1], 0 );
    return _func_005A( var_2 );
}

_id_1B05( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_1B04( var_0, var_1, var_2, var_3, var_4, var_5 );
    var_6 = _id_08FE( var_6 );
    return var_6;
}

_id_1B04( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = var_1.size;

    if ( !_func_0012( var_2 ) )
        var_2 = [];

    var_6 = undefined;

    if ( _func_0012( var_4 ) )
        var_6 = var_4 * var_4;

    var_7 = 0;

    if ( _func_0012( var_5 ) )
        var_7 = var_5 * var_5;

    if ( var_2.size == 0 && var_3 >= var_1.size && var_7 == 0 && !_func_0012( var_6 ) )
        return _func_00B9( var_1, var_0 );

    var_8 = [];
    var_9 = var_1;

    for ( var_16 = _func_00B7( var_9 ); _func_0012( var_16 ); var_16 = _func_00B8( var_9, var_16 ) )
    {
        var_10 = var_9[var_16];
        var_11 = 0;
        var_12 = var_2;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( var_10 == var_13 )
            {
                var_11 = 1;
                break;
            }
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 2 )

        if ( var_11 )
            continue;

        var_15 = _func_0057( var_0, var_10._id_01A8 );

        if ( _func_0012( var_6 ) && var_15 > var_6 )
            continue;

        if ( var_15 < var_7 )
            continue;

        var_8[var_8.size] = var_10;
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
    var_8 = _func_00B9( var_8, var_0 );

    if ( var_3 >= var_8.size )
        return var_8;

    var_17 = [];

    for ( var_18 = 0; var_18 < var_3; var_18++ )
        var_17[var_18] = var_8[var_18];

    return var_17;
}

_id_1603( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1500;

    if ( !_func_0012( var_2 ) )
        var_2 = -12000;

    return _func_0033( var_0 + ( 0, 0, var_1 ), var_0 + ( 0, 0, var_2 ) );
}

_id_062C( var_0, var_1 )
{
    if ( !_func_0012( level._id_13A3 ) )
        level._id_13A3 = [];

    level._id_13A3[var_0] = var_1;
}

_id_062D( var_0, var_1 )
{
    if ( !_func_0012( level._id_13BF ) )
        level._id_13BF = [];

    level._id_13BF[var_0] = var_1;
}

_id_44B6( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_005F( var_2 - var_0 );
    var_5 = _func_0066( var_1 );
    var_6 = _func_005D( var_5, var_4 );
    return var_6 >= var_3;
}

_id_176E( var_0 )
{
    self notify( "entity_path_disconnect_thread" );
    self endon( "entity_path_disconnect_thread" );
    self endon( "death" );
    level endon( "game_ended" );
    self _meth_82ED();

    for (;;)
    {
        var_1 = self._id_01A8;
        wait( var_0 );

        if ( _func_0057( self._id_01A8, var_1 ) > 0 )
            self _meth_82ED();
    }
}

_id_2776( var_0, var_1 )
{
    if ( level._id_1AD1 == "aliens" && _func_0012( level.aliens_make_entity_sentient_func ) )
        return self [[ level.aliens_make_entity_sentient_func ]]( var_0, var_1 );

    if ( _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["bots_make_entity_sentient"] ) )
        return self [[ level._id_0BDE["bots_make_entity_sentient"] ]]( var_0, var_1 );
}

ai_3d_sighting_model( var_0, var_1 )
{
    if ( _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["ai_3d_sighting_model"] ) )
        return self [[ level._id_0BDE["ai_3d_sighting_model"] ]]( var_0, var_1 );
}

_id_35DD( var_0, var_1, var_2 )
{
    if ( !_func_0012( level._id_0851 ) )
        level._id_0851 = [];

    var_3 = _func_006F( _func_001C( "mapname" ) );
    var_4 = 1;

    if ( _id_3C30( var_3, "mp_" ) )
        var_4 = 0;

    if ( var_4 )
        level._id_0851[var_0]["basic"] = var_1;
    else
        level._id_0851[var_0]["basic"] = var_2;
}

_id_1C7A( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 500000;

    var_3 = undefined;
    var_4 = var_1;

    for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
    {
        var_5 = var_4[var_7];
        var_6 = _func_0055( var_5._id_01A8, var_0 );

        if ( var_6 >= var_2 )
            continue;

        var_2 = var_6;
        var_3 = var_5;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_3;
}

_id_1CC1( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 500000;

    var_3 = 0;
    var_4 = undefined;
    var_5 = var_1;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];
        var_7 = _func_0055( var_6._id_01A8, var_0 );

        if ( var_7 <= var_3 || var_7 >= var_2 )
            continue;

        var_3 = var_7;
        var_4 = var_6;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_4;
}

_id_28F7( var_0, var_1, var_2 )
{
    var_2 = _id_3DAD( _func_0012( var_2 ), var_2, ( 0, 0, 0 ) );
    self _meth_8085( var_0, var_2 );

    switch ( var_1 )
    {
        case "direct":
            self _meth_8088();
            break;
        case "top":
            self _meth_8089();
            break;
    }
}

add_fx( var_0, var_1 )
{
    if ( !_func_0012( level._id_0514 ) )
        level._id_0514 = [];

    level._id_0514[var_0] = _func_007D( var_1 );
}

_id_08FF( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_0.size - 1; var_2++ )
    {
        for ( var_3 = var_2 + 1; var_3 < var_0.size; var_3++ )
        {
            if ( var_0[var_3] [[ var_1 ]]() < var_0[var_2] [[ var_1 ]]() )
            {
                var_4 = var_0[var_3];
                var_0[var_3] = var_0[var_2];
                var_0[var_2] = var_4;
            }
        }
    }

    return var_0;
}

array_sort_with_func( var_0, var_1 )
{
    for ( var_2 = 1; var_2 < var_0.size; var_2++ )
    {
        var_3 = var_0[var_2];

        for ( var_4 = var_2 - 1; var_4 >= 0 && ![[ var_1 ]]( var_0[var_4], var_3 ); var_4-- )
            var_0[var_4 + 1] = var_0[var_4];

        var_0[var_4 + 1] = var_3;
    }

    return var_0;
}
