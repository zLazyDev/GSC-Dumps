
_id_28D6()
{
    var_0 = _func_00E0( "minefield", "targetname" );

    if ( var_0.size > 0 )
        level._id_0514["mine_explosion"] = _func_007D( "fx/explosions/grenadeExp_dirt" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] thread _id_28D5();
}

_id_28D5()
{
    for (;;)
    {
        self waittill( "trigger", var_0 );

        if ( _func_00F1( var_0 ) )
            var_0 thread _id_28D4( self );
    }
}

_id_28D4( var_0 )
{
    if ( _func_0012( self._id_28D3 ) )
        return;

    self._id_28D3 = 1;
    wait 0.5;
    wait( _func_003C( 0.5 ) );

    if ( _func_0012( self ) && self _meth_8024( var_0 ) )
    {
        var_1 = self _meth_82CE();
        var_2 = 300;
        var_3 = 2000;
        var_4 = 50;
        _func_008C( var_1, var_2, var_3, var_4 );
    }

    self._id_28D3 = undefined;
}
