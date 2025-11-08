
_id_2786( var_0 )
{
    var_1 = _id_1CEF( var_0 );

    if ( var_1 >= 0 )
        return var_1;

    if ( _func_0012( level._id_13A3[var_0] ) )
    {
        [[ level._id_13A3[var_0] ]]();
        var_1 = _id_1CEF( var_0 );
        return var_1;
    }

    switch ( var_0 )
    {
        default:
            break;
    }

    var_1 = _id_1CEF( var_0 );
    return var_1;
}

_id_1CEF( var_0 )
{
    if ( !_func_0012( level._id_13C0 ) )
        return -1;

    if ( level._id_13C0.size == 0 )
        return -1;

    for ( var_1 = 0; var_1 < level._id_13C0.size; var_1++ )
    {
        if ( var_0 == level._id_13C0[var_1]._id_41B2["type"] )
            return var_1;
    }

    return -1;
}
