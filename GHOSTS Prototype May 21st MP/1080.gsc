
_id_222B()
{
    if ( !_func_0012( level._id_09D8 ) )
        level._id_09D8 = _func_00E3();

    _id_2262();
    _id_2278();
    level._id_2C55 = ::_id_2C55;
}

_id_2C55()
{
    _id_08B8( "default" );
}

_id_2262()
{
    _id_064E( "default", "generic", 0.15, 0.9, 2 );
}

_id_064E( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];
    _id_2378( var_1 );
    var_5["roomtype"] = var_1;
    var_5["wetlevel"] = var_2;
    var_5["drylevel"] = var_3;
    var_5["fadetime"] = var_4;
    level._id_09D8._id_327E[var_0] = var_5;
}

_id_2378( var_0 )
{

}

_id_08B8( var_0 )
{
    if ( !_func_0012( level._id_09D8._id_327E[var_0] ) )
        var_1 = level._id_09D8._id_327E["default"];
    else
        var_1 = level._id_09D8._id_327E[var_0];

    self _meth_8124( "snd_enveffectsprio_level", var_1["roomtype"], var_1["drylevel"], var_1["wetlevel"], var_1["fadetime"] );
}

_id_2278()
{
    level._id_09D8._id_44A9 = [];
    _id_366D( 15.0, 30.0, 50.0 );
    _id_366E( 150.0, 250.0, 350.0 );
}

_id_366D( var_0, var_1, var_2 )
{
    level._id_09D8._id_44A9["radius"] = [ var_0, var_1, var_2 ];
}

_id_366E( var_0, var_1, var_2 )
{
    level._id_09D8._id_44A9["spread"] = [ var_0, var_1, var_2 ];
}

_id_08BB()
{
    var_0 = level._id_09D8._id_44A9;
    var_1 = var_0["spread"];
    var_2 = var_0["radius"];
    self _meth_8122( var_1[0], var_1[1], var_1[2] );
    self _meth_8123( var_2[0], var_2[1], var_2[2] );
}
