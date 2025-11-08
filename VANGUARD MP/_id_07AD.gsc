
_id_8138()
{
    if ( isdefined( level._id_1A2F ) )
        return;

    level._id_1A2F = [];
    level._id_1A30 = [];

    if ( scripts\cp_mp\utility\game_utility::_id_6B2D() == "mp_junk" )
    {
        var_0 = _func_0097( "mag_up", "targetname" );

        if ( !isdefined( var_0 ) || var_0.size == 0 )
            return;

        level._id_1A2F = var_0;

        foreach ( var_2 in var_0 )
        {
            var_3 = var_2 _meth_8130();
            var_4 = spawnstruct();
            var_4._id_04A1 = var_2;
            var_4._id_2299 = undefined;
            var_4._id_5528 = [];

            if ( isdefined( var_2._id_047E ) )
            {
                var_4._id_2299 = _func_0096( var_2._id_047E, "targetname" );
                var_4._id_257F = var_4._id_2299.origin + ( 0, 0, -175 );
            }

            level._id_1A30[var_3] = var_4;
            thread _id_10A8D( var_4 );
            thread _id_10A8E( var_4 );
        }
    }
}

_id_10A8D( var_0 )
{
    for (;;)
    {
        var_0._id_04A1 waittill( "trigger", var_1 );

        if ( !isdefined( var_1 ) )
            continue;

        if ( !_id_DAF7( var_0, var_1 ) )
            continue;

        var_2 = var_1 _meth_8130();
        var_0._id_5528[var_2] = var_1;
        var_1._id_1A31 = var_0;
    }
}

_id_10A8E( var_0 )
{
    for (;;)
    {
        foreach ( var_2 in var_0._id_5528 )
        {
            if ( !isdefined( var_2 ) )
                continue;

            if ( !_id_DBC7( var_0, var_2 ) )
                continue;

            var_3 = var_2 _meth_8130();
            var_0._id_5528[var_3] = undefined;

            if ( isdefined( var_2._id_1A31 ) && var_2._id_1A31 == var_0 )
                var_2._id_1A31 = undefined;
        }

        waitframe;
    }
}

_id_DAF7( var_0, var_1 )
{
    if ( !isplayer( var_1 ) )
        return 0;

    var_2 = var_1 _meth_8130();

    if ( isdefined( var_0._id_5528[var_2] ) )
        return 0;

    return 1;
}

_id_DBC7( var_0, var_1 )
{
    if ( !var_1 _meth_81EF( var_0._id_04A1 ) )
        return 1;

    return 0;
}

_id_68CA()
{
    if ( !isdefined( self._id_1A31 ) )
        return undefined;

    return self._id_1A31._id_04A1;
}

_id_68CB()
{
    if ( !isdefined( self._id_1A31 ) )
        return undefined;

    return self._id_1A31._id_2299;
}

_id_68CC()
{
    if ( !isdefined( self._id_1A31 ) )
        return undefined;

    return self._id_1A31._id_257F;
}

_id_88B6()
{
    if ( isplayer( self ) )
    {
        if ( self _meth_8540() != ( 0, 0, 0 ) )
            return 1;
    }

    return 0;
}
