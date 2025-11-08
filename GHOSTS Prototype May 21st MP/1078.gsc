
_id_21FD()
{
    level._id_3987 = _func_00E0( "trigger_multiple_softlanding", "classname" );
    var_0 = _func_00E0( "destructible_vehicle", "targetname" );
    var_1 = level._id_3987;

    for ( var_6 = _func_00B7( var_1 ); _func_0012( var_6 ); var_6 = _func_00B8( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];

        if ( var_2._id_3518 != "car" )
            continue;

        var_3 = var_0;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( _func_0055( var_2._id_01A8, var_4._id_01A8 ) > 64.0 )
                continue;

            var_2._id_138D = var_4;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_3986 = undefined;
        var_0 thread _id_3988();
    }
}

_id_2ED4( var_0 )
{
    self._id_3986 = var_0;
}

_id_2EE6( var_0 )
{
    self._id_3986 = undefined;
}

_id_3988()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "soft_landing", var_0, var_1 );

        if ( !_func_0012( var_0._id_138D ) )
            continue;
    }
}
