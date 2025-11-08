
_id_3366( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_3 ) )
        var_4 = [[ var_1 ]]( var_2, var_3 );
    else
        var_4 = [[ var_1 ]]( var_2 );

    var_4 = _func_0050( var_4, 0, 100 );
    var_4 *= var_0;
    return var_4;
}

_id_1146( var_0, var_1 )
{
    var_2 = [[ var_0 ]]( var_1 );
    var_2 = _func_0050( var_2, 0, 100 );
    return var_2;
}

_id_0A16( var_0 )
{
    var_1 = level._id_0E1F;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2 ) )
            continue;

        if ( _func_0057( var_0._id_01A8, var_2._id_01A8 ) < 22500 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 100;
}

_id_0A19( var_0 )
{
    var_1 = level._id_1F10;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2 ) )
            continue;

        if ( _func_0057( var_0._id_01A8, var_2._id_01A8 ) < 122500 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 100;
}

_id_0A1D( var_0 )
{
    var_1 = _id_0454::_id_0FB4( level._id_28D8, level._id_21A5 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_0012( var_3 ) )
            continue;

        if ( _func_0057( var_0._id_01A8, var_3._id_01A8 ) < 122500 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 100;
}

_id_0A15( var_0 )
{
    if ( !_func_0012( level._id_0926 ) )
        return 100;

    if ( !var_0._id_2CC4 )
        return 100;

    var_1 = _id_049F::_id_1C3B( var_0._id_01A8 );

    if ( var_1 > 0 )
        return 0;

    return 100;
}

avoidcornervisibleenemies( var_0 )
{
    var_1 = [];

    if ( level._id_3D7E )
        var_1 = _id_1CB4( self._id_0278 );
    else
        var_1[var_1.size] = "all";

    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_0.cornersights[var_3] > 0 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 100;
}

avoidfullvisibleenemies( var_0 )
{
    var_1 = [];

    if ( level._id_3D7E )
        var_1 = _id_1CB4( self._id_0278 );
    else
        var_1[var_1.size] = "all";

    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_0.fullsights[var_3] > 0 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 100;
}

_id_1CB4( var_0 )
{
    var_1 = [];
    var_2 = level._id_3D88;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 != var_0 )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_0A1F( var_0 )
{
    if ( _func_0012( self._id_07D8 ) )
        return 100;

    if ( _func_00FF( var_0._id_01A8 ) )
    {
        var_1 = var_0._id_07F4;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( !_func_00FF( var_2 ) )
                break;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return 0;
    }

    return 100;
}

_id_0A1E( var_0 )
{
    if ( _func_0012( self._id_25C9 ) && self._id_25C9 == var_0 )
        return 0;

    return 100;
}

_id_0A18( var_0 )
{
    if ( _func_0012( var_0._id_25CA ) && ( !level._id_3D7E || var_0._id_25CA != self._id_0278 ) )
    {
        var_1 = var_0._id_25CB + 500;

        if ( _func_0020() < var_1 )
            return 0;
    }

    return 100;
}

_id_0A1C( var_0 )
{
    if ( !_func_0012( self._id_2596 ) )
        return 100;

    var_1 = _func_0057( var_0._id_01A8, self._id_2596 );

    if ( var_1 > 3240000 )
        return 100;

    var_2 = var_1 / 3240000;
    return var_2 * 100;
}

_id_0A1B( var_0 )
{
    if ( !_func_0012( self._id_0146 ) || !_func_0012( self._id_0146._id_01A8 ) )
        return 100;

    if ( !_id_0454::_id_2430( self._id_0146 ) )
        return 100;

    var_1 = _func_0057( var_0._id_01A8, self._id_0146._id_01A8 );

    if ( var_1 > 3240000 )
        return 100;

    var_2 = var_1 / 3240000;
    return var_2 * 100;
}

_id_2F8D( var_0 )
{
    if ( var_0._id_3E35[self._id_0278] == 0 )
        return 0;

    var_1 = var_0._id_148D[self._id_0278] / var_0._id_3E35[self._id_0278];
    var_1 = _func_0048( var_1, 3240000 );
    var_2 = 1 - var_1 / 3240000;
    return var_2 * 100;
}

_id_0A17( var_0 )
{
    var_1 = [];
    var_2 = [];

    if ( level._id_3D7E )
        var_1 = _id_1CB4( self._id_0278 );
    else
        var_1[var_1.size] = "all";

    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_0._id_3E35[var_4] == 0 )
            continue;

        var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_2.size == 0 )
        return 100;

    var_6 = var_2;

    for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
    {
        var_4 = var_6[var_7];

        if ( var_0._id_28BB[var_4] < 250000 )
            return 0;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_8 = 0;
    var_9 = 0;
    var_10 = var_2;

    for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
    {
        var_4 = var_10[var_11];
        var_8 += var_0._id_148D[var_4];
        var_9 += var_0._id_3E35[var_4];
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_12 = var_8 / var_9;
    var_12 = _func_0048( var_12, 3240000 );
    var_13 = var_12 / 3240000;
    return var_13 * 100;
}

_id_2F8F( var_0, var_1 )
{
    if ( var_1[0] && var_0._id_1517 )
        return 100;

    if ( var_1[1] && var_0._id_1518 )
        return 100;

    if ( var_1[2] && var_0._id_1519 )
        return 100;

    return 0;
}

_id_2F8E( var_0, var_1 )
{
    if ( _func_0012( var_0._id_3D7D ) && var_0._id_3D7D == var_1 )
        return 100;

    return 0;
}
