
_id_21FD()
{
    var_0 = _func_00E0( "destructable", "targetname" );

    if ( _func_001C( "scr_destructables" ) == "0" )
    {
        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            var_0[var_1] _meth_802B();
    }
    else
    {
        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            var_0[var_1] thread _id_138C();
    }
}

_id_138C()
{
    var_0 = 40;
    var_1 = 0;

    if ( _func_0012( self._id_338E ) )
        var_0 = self._id_338E;

    if ( _func_0012( self._id_3508 ) )
        var_1 = self._id_3508;

    if ( _func_0012( self._id_33EC ) )
    {
        var_2 = _func_0070( self._id_33EC, " " );

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
            _id_0B2A( var_2[var_3] );
    }

    if ( _func_0012( self._id_343A ) )
        self._id_1A6E = _func_007D( self._id_343A );

    var_4 = 0;
    self _meth_8177( 1 );

    for (;;)
    {
        self waittill( "damage", var_5, var_6 );

        if ( var_5 >= var_1 )
        {
            var_4 += var_5;

            if ( var_4 >= var_0 )
            {
                thread _id_138B();
                return;
            }
        }
    }
}

_id_138B()
{
    var_0 = self;

    if ( _func_0012( self._id_33EC ) )
    {
        var_1 = _func_0070( self._id_33EC, " " );

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
            _id_4025( var_1[var_2] );
    }

    if ( _func_0012( var_0._id_1A6E ) )
        _func_007E( var_0._id_1A6E, var_0._id_01A8 + ( 0, 0, 6 ) );

    var_0 _meth_802B();
}

_id_0B2A( var_0 )
{

}

_id_0B2B( var_0, var_1 )
{

}

_id_4025( var_0 )
{

}

_id_4026( var_0, var_1 )
{

}
