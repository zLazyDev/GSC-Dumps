
_id_21FD()
{
    thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        thread _id_2969();
    }
}

_id_2969()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self._id_168D = 0;

    for (;;)
    {
        self waittill( "emp_grenaded", var_0 );

        if ( !_func_00E5( self ) )
            continue;

        if ( _func_0012( self._id_4196 ) )
            continue;

        if ( _id_0454::_id_0536( "specialty_empimmune" ) )
            continue;

        var_1 = 1;
        var_2 = 0;

        if ( level._id_3D7E && _func_0012( var_0 ) && _func_0012( var_0._id_01BC["team"] ) && var_0._id_01BC["team"] == self._id_01BC["team"] && var_0 != self )
        {
            if ( level._id_1A35 == 0 )
                continue;
            else if ( level._id_1A35 == 1 )
            {
                var_2 = 0;
                var_1 = 1;
            }
            else if ( level._id_1A35 == 2 )
            {
                var_1 = 0;
                var_2 = 1;
            }
            else if ( level._id_1A35 == 3 )
            {
                var_2 = 1;
                var_1 = 1;
            }
        }
        else if ( _func_0012( var_0 ) )
        {
            var_0 notify( "emp_hit" );

            if ( var_0 != self )
                var_0 _id_0485::_id_2FF7( "ch_onthepulse" );
        }

        if ( var_1 && _func_0012( self ) )
            thread _id_08BD();

        if ( var_2 && _func_0012( var_0 ) )
            var_0 thread _id_08BD();
    }
}

_id_08BD()
{
    self notify( "applyEmp" );
    self endon( "applyEmp" );
    self endon( "death" );
    wait 0.05;
    self._id_168A = 15;
    self._id_168F = 1;
    self _meth_8070( "flashbang_mp", 1 );
    self._id_168D = _func_0020() + self._id_168A * 1000;
    thread _id_1694( 0.75 );
    self _meth_80AF( 1 );
    thread _id_1690();
    wait( self._id_168A );
    self notify( "empGrenadeTimedOut" );
    _id_0EBD();
}

_id_1690()
{
    self notify( "empGrenadeDeathWaiter" );
    self endon( "empGrenadeDeathWaiter" );
    self endon( "empGrenadeTimedOut" );
    self waittill( "death" );
    _id_0EBD();
}

_id_0EBD()
{
    self._id_168F = 0;

    if ( level._id_3D7E && ( level._id_3D81[self._id_0278] || level._id_3D89[self._id_0278] ) || !level._id_3D7E && _func_0012( level._id_1692 ) && level._id_1692 != self || !level._id_3D7E && _func_0012( level._id_2B6B._id_01C2 ) && level._id_2B6B._id_01C2 != self )
        return;

    self _meth_80AF( 0 );
}

_id_1694( var_0 )
{
    self endon( "emp_rumble_loop" );
    self notify( "emp_rumble_loop" );
    var_1 = _func_0020() + var_0 * 1000;

    while ( _func_0020() < var_1 )
    {
        self _meth_8028( "damage_heavy" );
        wait 0.05;
    }
}

_id_23C7()
{
    return _func_0012( self._id_168D ) && _func_0020() < self._id_168D;
}
