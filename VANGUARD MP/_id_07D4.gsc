
_id_CE2A()
{
    if ( !isdefined( self._id_CD65 ) || !isdefined( self._id_CD63 ) || !isdefined( self._id_0393 ) )
    {
        self delete();
        return;
    }

    if ( isdefined( self._id_047E ) )
        var_0 = _func_0096( self._id_047E ).origin;
    else
        var_0 = "undefined";

    if ( self._id_CD63 == "OneShotfx" )
    {

    }

    if ( self._id_CD63 == "loopfx" )
    {

    }

    if ( self._id_CD63 == "loopsound" )
        return;
}

_id_7162( var_0 )
{
    _func_019A( level._id_0BCC["mechanical explosion"], var_0 );
    earthquake( 0.15, 0.5, var_0, 250 );
}

_id_E063( var_0, var_1, var_2 )
{
    var_3 = spawn( "script_origin", ( 0, 0, 0 ) );
    var_3.origin = var_1;
    var_3 _meth_8276( var_0 );

    if ( isdefined( var_2 ) )
        var_3 thread _id_E064( var_2 );
}

_id_E064( var_0 )
{
    level waittill( var_0 );
    self delete();
}

_id_6021()
{
    var_0 = [];
    var_1 = [];
    var_2 = _func_0097( "vfx_custom_glass", "targetname" );

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4._id_039B ) )
        {
            var_5 = _func_009F( var_4._id_039B );

            if ( isdefined( var_5 ) )
            {
                var_1[var_5] = var_4;
                var_0[var_0.size] = var_5;
            }
        }
    }

    var_7 = var_0.size;
    var_8 = var_0.size;
    var_9 = 5;
    var_10 = 0;

    while ( var_7 != 0 )
    {
        var_11 = var_10 + var_9 - 1;

        if ( var_11 > var_8 )
            var_11 = var_8;

        if ( var_10 == var_8 )
            var_10 = 0;

        while ( var_10 < var_11 )
        {
            var_12 = var_0[var_10];
            var_4 = var_1[var_12];

            if ( isdefined( var_4 ) )
            {
                if ( _func_0110( var_12 ) )
                {
                    var_4 delete();
                    var_7--;
                    var_1[var_12] = undefined;
                }
            }

            var_10++;
        }

        wait 0.05;
    }
}

_id_2557( var_0 )
{
    self waittill( "death" );
    var_0 delete();
}
