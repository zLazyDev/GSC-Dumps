
_id_1EC3( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_0362::_id_1E09( var_0, "targetname" );

    if ( var_5.size <= 0 )
        return;

    if ( !_func_0012( var_2 ) )
        var_2 = _func_003E( -20, -15 );

    if ( !_func_0012( var_3 ) )
        var_3 = var_1;

    var_6 = var_5;

    for ( var_9 = _func_00B7( var_6 ); _func_0012( var_9 ); var_9 = _func_00B8( var_6, var_9 ) )
    {
        var_7 = var_6[var_9];

        if ( !_func_0012( level._id_0514 ) )
            level._id_0514 = [];

        if ( !_func_0012( level._id_0514[var_3] ) )
            level._id_0514[var_3] = _func_007D( var_1 );

        if ( !_func_0012( var_7._id_002F ) )
            var_7._id_002F = ( 0, 0, 0 );

        var_8 = _id_0362::_id_1122( var_3 );
        var_8._id_41B2["origin"] = var_7._id_01A8;
        var_8._id_41B2["angles"] = var_7._id_002F;
        var_8._id_41B2["fxid"] = var_3;
        var_8._id_41B2["delay"] = var_2;

        if ( _func_0012( var_4 ) )
            var_8._id_41B2["soundalias"] = var_4;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}
