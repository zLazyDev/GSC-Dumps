
_id_703E( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = scripts\engine\_utility::_id_6D9A( var_0, "targetname" );

    if ( var_5.size <= 0 )
        return;

    if ( !isdefined( var_2 ) )
        var_2 = randomfloatrange( -20, -15 );

    if ( !isdefined( var_3 ) )
        var_3 = var_1;

    foreach ( var_7 in var_5 )
    {
        if ( !isdefined( level._id_0BCC ) )
            level._id_0BCC = [];

        if ( !isdefined( level._id_0BCC[var_3] ) )
            level._id_0BCC[var_3] = _func_013A( var_1 );

        if ( !isdefined( var_7.angles ) )
            var_7.angles = ( 0, 0, 0 );

        var_8 = scripts\engine\_utility::_id_4027( var_3 );
        var_8._id_FF27["origin"] = var_7.origin;
        var_8._id_FF27["angles"] = var_7.angles;
        var_8._id_FF27["fxid"] = var_3;
        var_8._id_FF27["delay"] = var_2;

        if ( isdefined( var_4 ) )
            var_8._id_FF27["soundalias"] = var_4;
    }
}
