
_id_21FD()
{
    _func_0077( "objpoint_default" );
    level._id_2BA7 = [];
    level._id_2BA8 = [];

    if ( level._id_3AB2 )
        level._id_2BAA = 15;
    else
        level._id_2BAA = 8;

    level._id_2BA6 = 0.75;
    level._id_2BA9 = 1.0;
}

_id_1135( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_1D6C( var_0 );

    if ( _func_0012( var_6 ) )
        _id_1328( var_6 );

    if ( !_func_0012( var_3 ) )
        var_3 = "objpoint_default";

    if ( !_func_0012( var_5 ) )
        var_5 = 1.0;

    if ( var_2 != "all" )
        var_6 = _func_00EF( var_2 );
    else
        var_6 = _func_00ED();

    var_6._id_0186 = var_0;
    var_6._id_02D0 = var_1[0];
    var_6._id_02D1 = var_1[1];
    var_6._id_02D2 = var_1[2];
    var_6._id_0278 = var_2;
    var_6._id_23D2 = 0;
    var_6._id_2442 = 1;
    var_6 _meth_82AD( var_3, level._id_2BAA, level._id_2BAA );
    var_6 _meth_82B9( 1, 0 );

    if ( _func_0012( var_4 ) )
        var_6._id_0028 = var_4;
    else
        var_6._id_0028 = level._id_2BA6;

    var_6._id_0A93 = var_6._id_0028;
    var_6._id_21DD = level._id_2BA7.size;
    level._id_2BA8[var_0] = var_6;
    level._id_2BA7[level._id_2BA7.size] = var_0;
    return var_6;
}

_id_1328( var_0 )
{
    if ( level._id_2BA8.size == 1 )
    {
        level._id_2BA8 = [];
        level._id_2BA7 = [];
        var_0 _meth_82C1();
        return;
    }

    var_1 = var_0._id_21DD;
    var_2 = level._id_2BA7.size - 1;
    var_3 = _id_1D6B( var_2 );
    level._id_2BA7[var_1] = var_3._id_0186;
    var_3._id_21DD = var_1;
    level._id_2BA7[var_2] = undefined;
    level._id_2BA8[var_0._id_0186] = undefined;
    var_0 _meth_82C1();
}

_id_40F0( var_0 )
{
    if ( self._id_02D0 != var_0[0] )
        self._id_02D0 = var_0[0];

    if ( self._id_02D1 != var_0[1] )
        self._id_02D1 = var_0[1];

    if ( self._id_02D2 != var_0[2] )
        self._id_02D2 = var_0[2];
}

_id_36FE( var_0, var_1 )
{
    var_2 = _id_1D6C( var_0 );
    var_2 _id_40F0( var_1 );
}

_id_1D6C( var_0 )
{
    if ( _func_0012( level._id_2BA8[var_0] ) )
        return level._id_2BA8[var_0];
    else
        return undefined;
}

_id_1D6B( var_0 )
{
    if ( _func_0012( level._id_2BA7[var_0] ) )
        return level._id_2BA8[level._id_2BA7[var_0]];
    else
        return undefined;
}

_id_3B77()
{
    self endon( "stop_flashing_thread" );

    if ( self._id_23D2 )
        return;

    self._id_23D2 = 1;

    while ( self._id_23D2 )
    {
        self _meth_82BD( 0.75 );
        self._id_0028 = 0.35 * self._id_0A93;
        wait 0.75;
        self _meth_82BD( 0.75 );
        self._id_0028 = self._id_0A93;
        wait 0.75;
    }

    self._id_0028 = self._id_0A93;
}

_id_3C07()
{
    if ( !self._id_23D2 )
        return;

    self._id_23D2 = 0;
}
