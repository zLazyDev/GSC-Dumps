
init()
{
    _func_01B1( "objpoint_default" );
    level._id_A918 = [];
    level._id_A919 = [];

    if ( level.splitscreen )
        level._id_A91B = 15;
    else
        level._id_A91B = 8;

    level._id_A917 = 0.75;
    level._id_A91A = 1.0;
}

_id_4060( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_3 ) )
        var_3 = "objpoint_default";

    if ( !isdefined( var_5 ) )
        var_5 = 1.0;

    var_6 = undefined;

    if ( var_2 != "all" )
        var_6 = _func_0155( var_2 );
    else
        var_6 = _func_0154();

    var_6._id_7C8C = var_0;
    var_6._id_0507 = var_1[0];
    var_6._id_050A = var_1[1];
    var_6._id_050C = var_1[2];
    var_6.team = var_2;
    var_6._id_8864 = 0;
    var_6._id_8A30 = 1;
    var_6 _meth_8378( var_3, level._id_A91B, level._id_A91B );
    var_6 _meth_83B1( 1, 0 );

    if ( isdefined( var_4 ) )
        var_6._id_0048 = var_4;
    else
        var_6._id_0048 = level._id_A917;

    var_6._id_22AE = var_6._id_0048;
    return var_6;
}

_id_4776( var_0 )
{
    if ( level._id_A919.size == 1 )
    {
        level._id_A919 = [];
        level._id_A918 = [];
        var_0 _meth_809C();
        return;
    }

    var_1 = var_0._id_0233;
    var_2 = level._id_A918.size - 1;
    var_3 = _id_6BC3( var_2 );
    level._id_A918[var_1] = var_3._id_02DA;
    var_3._id_0233 = var_1;
    level._id_A918[var_2] = undefined;
    level._id_A919[var_0._id_02DA] = undefined;
    var_0 _meth_809C();
}

_id_FCE0( var_0 )
{
    if ( self._id_0507 != var_0[0] )
        self._id_0507 = var_0[0];

    if ( self._id_050A != var_0[1] )
        self._id_050A = var_0[1];

    if ( self._id_050C != var_0[2] )
        self._id_050C = var_0[2];
}

_id_D62C( var_0, var_1 )
{
    var_2 = _id_6BC4( var_0 );
    var_2 _id_FCE0( var_1 );
}

_id_6BC4( var_0 )
{
    if ( isdefined( level._id_A919[var_0] ) )
        return level._id_A919[var_0];
    else
        return undefined;
}

_id_6BC3( var_0 )
{
    if ( isdefined( level._id_A918[var_0] ) )
        return level._id_A919[level._id_A918[var_0]];
    else
        return undefined;
}

_id_E6AC()
{
    self endon( "stop_flashing_thread" );

    if ( self._id_8864 )
        return;

    self._id_8864 = 1;

    while ( self._id_8864 )
    {
        self _meth_80EB( 0.75 );
        self._id_0048 = 0.35 * self._id_22AE;
        wait 0.75;
        self _meth_80EB( 0.75 );
        self._id_0048 = self._id_22AE;
        wait 0.75;
    }

    self._id_0048 = self._id_22AE;
}

_id_E90C()
{
    if ( !self._id_8864 )
        return;

    self._id_8864 = 0;
}
