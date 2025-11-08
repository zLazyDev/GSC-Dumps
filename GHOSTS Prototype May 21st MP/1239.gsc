
_id_275E()
{
    self endon( "death" );
    self endon( "killanimscript" );
    self._id_1192 endon( "disconnect" );
    var_0 = _id_1D3D();
    var_1 = self._id_1192._id_01A8 - self._id_01A8;
    var_2 = _func_0058( var_1 );

    if ( var_2 < self._id_09AB )
        var_3 = self._id_01A8;
    else
    {
        var_1 /= var_2;
        var_3 = self._id_1192._id_01A8 - var_1 * self._id_09AB;
    }

    var_4 = 0;

    if ( !maps\mp\agents\_scriptedagents::_id_0DE8( self._id_01A8, var_3 ) )
    {
        if ( self _meth_837D( self._id_1192 ) )
        {
            var_5 = maps\mp\agents\_scriptedagents::_id_1613( self._id_1192._id_01A8 );

            if ( _func_0012( var_5 ) )
            {
                var_4 = 1;
                var_3 = var_5;
            }
            else
                return;
        }
        else
            return;
    }

    var_6 = self _meth_8399( var_0, 0 );
    var_7 = _func_002A( var_6 );
    var_8 = _func_002C( var_6, "dog_melee" );

    if ( var_8.size > 0 )
        var_9 = var_8[0] * var_7;
    else
        var_9 = var_7;

    self _meth_838E( self._id_01A8, var_3, var_9 );
    maps\mp\agents\_scriptedagents::_id_2DE2( var_0, 0, "attack", "dog_melee" );
    var_10 = self._id_1192._id_010C;

    if ( _func_0012( self._id_285A ) )
        var_10 = self._id_285A;

    self._id_1192 _meth_82E5( var_10, self._id_01A8, self, self, "MOD_MELEE_DOG" );
    self _meth_82D3( "anml_dog_attack_jump" );
    self._id_1192 = undefined;
    self _meth_8387( "gravity" );
    self _meth_8386( "anim deltas" );
    maps\mp\agents\_scriptedagents::_id_43B6( "attack", "end" );
}

_id_16D8()
{
    self _meth_8384( 1, 1 );
}

_id_1D3D()
{
    return "attack_run_and_jump";
}
