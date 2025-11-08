
_id_275E()
{
    if ( !_func_0012( level._id_0851 ) )
        level._id_0851 = [];

    var_0 = _func_00B6( level._id_0851 );
    var_1 = var_0;

    for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
    {
        var_2 = var_1[var_7];
        var_3 = _func_00B6( level._id_0851[var_2] );
        var_4 = var_3;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];
            _func_0105( level._id_0851[var_2][var_5] );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 6 )
    __asm_var_clear( 0 )
    waittillframeend;
    level._id_2204 = [];
    var_8 = _func_00E0( "animated_model", "targetname" );
    _id_0362::_id_0908( var_8, ::_id_0887 );
    level._id_2204 = undefined;
}

_id_0887()
{
    if ( _func_0012( self._id_088A ) )
        var_0 = self._id_088A;
    else
    {
        var_1 = _func_00B6( level._id_0851[self._id_0182] );
        var_2 = var_1[_func_003B( var_1.size )];
        var_0 = level._id_0851[self._id_0182][var_2];
    }

    self _meth_817D( var_0 );
    self _meth_8043();
}
