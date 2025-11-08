
_id_1361( var_0, var_1, var_2 )
{
    self endon( "death" );
    self._id_279B = undefined;

    if ( self _meth_80F3() == var_1 )
    {
        thread _id_135D( var_1 );
        thread _id_1362( var_0, var_1, var_2 );
        _id_1363( var_1 );
        return !( self _meth_806D( var_1 ) && self _meth_80F6( var_1 ) );
    }

    return 0;
}

_id_135D( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_1 = "";

    while ( var_1 != var_0 )
        self waittill( "grenade_pullback", var_1 );

    _id_0362::_id_0510();
    _id_135E();
}

_id_135E()
{
    self endon( "death" );
    self endon( "disconnect" );
    _id_0362::_id_435E( "grenade_fire", "weapon_change" );
    _id_0362::_id_0517();
}

_id_1362( var_0, var_1, var_2 )
{
    self endon( "designator_finished" );
    self endon( "spawned_player" );
    self endon( "disconnect" );
    var_3 = undefined;
    var_4 = "";

    while ( var_4 != var_1 )
        self waittill( "grenade_fire", var_3, var_4 );

    if ( _func_00E5( self ) )
    {
        var_3._id_01AB = self;
        var_3._id_4486 = var_1;
        self._id_279B = var_3;
        thread _id_135F( var_0, var_3, var_2 );
    }
    else
        var_3 _meth_802B();

    self notify( "designator_finished" );
}

_id_1363( var_0 )
{
    self endon( "spawned_player" );
    self endon( "disconnect" );
    var_1 = self _meth_80F3();

    while ( var_1 == var_0 )
        self waittill( "weapon_change", var_1 );

    if ( self _meth_806D( var_0 ) == 0 )
        _id_1360( var_0 );

    self notify( "designator_finished" );
}

_id_1360( var_0 )
{
    if ( self _meth_80F6( var_0 ) )
        self _meth_80F1( var_0 );
}

_id_135F( var_0, var_1, var_2 )
{
    var_1 waittill( "missile_stuck" );

    if ( _func_0012( var_1._id_01AB ) )
        self thread [[ var_2 ]]( var_0, var_1 );

    if ( _func_0012( var_1 ) )
        var_1 _meth_802B();
}
