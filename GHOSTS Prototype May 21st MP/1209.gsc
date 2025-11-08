
_id_21FD()
{
    level._id_252A["mrsiartillery"] = ::_id_3F91;
    var_0 = _func_00E3();
    var_0._id_4486 = "airdrop_marker_mp";
    var_0._id_3002 = "mrsiartillery_projectile_mp";
    var_0._id_2B8A = 6;
    var_0._id_22A9 = 1.0;
    var_0._id_28DF = 0.375;
    var_0._id_27D9 = 0.5;
    var_0._id_3C2B = 150;

    if ( !_func_0012( level._id_2527 ) )
        level._id_2527 = [];

    level._id_2527["mrsiartillery"] = var_0;
}

_id_3F91( var_0, var_1 )
{
    var_2 = level._id_2527["mrsiartillery"];
    var_3 = _id_04A8::_id_1361( "mrsiartillery", var_2._id_4486, ::_id_2C6D );

    if ( !_func_0012( var_3 ) || !var_3 )
        return 0;
    else
        return 1;
}

_id_2C6D( var_0, var_1 )
{
    var_2 = level._id_2527[var_0];
    var_3 = var_1._id_01AB;
    var_4 = var_1._id_01A8;
    var_1 _meth_8082();
    _id_1572( var_3, var_0, var_3._id_01A8, var_4 );
}

_id_1572( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_2527[var_1];
    var_5 = var_3 - var_2;
    var_6 = ( var_5[0], var_5[1], 0 );
    var_5 = _func_005F( var_5 );
    var_7 = var_3;
    var_8 = _id_04B6::_id_18E4( var_0, var_3 + ( 0, 0, 10 ), 10000 );

    if ( _func_0012( var_8 ) )
    {
        _func_00DC( "Firing Motar!" );
        wait( var_4._id_22A9 );
        wait( _func_003E( var_4._id_28DF, var_4._id_27D9 ) );
        var_9 = _func_00C1( var_4._id_3002, var_8, var_7, var_0 );

        for ( var_10 = 1; var_10 < var_4._id_2B8A; var_10++ )
        {
            wait( _func_003E( var_4._id_28DF, var_4._id_27D9 ) );
            var_11 = _id_2D8C( var_7, var_4._id_3C2B );
            var_9 = _func_00C1( var_4._id_3002, var_8, var_11, var_0 );
        }
    }
    else
        _func_00DC( "Mortar LOS blocked!" );
}

_id_2D8C( var_0, var_1 )
{
    var_2 = _func_003E( -1 * var_1, var_1 );
    var_3 = _func_003E( -1 * var_1, var_1 );
    return var_0 + ( var_2, var_3, 0 );
}
