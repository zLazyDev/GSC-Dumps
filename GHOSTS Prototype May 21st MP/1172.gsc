
_id_21FD()
{
    level._id_3A97["allies"] = _func_00E3();
    level._id_3A97["axis"] = _func_00E3();
    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C46();
        var_0 thread _id_2C45();
        var_0 thread _id_2C68();
    }
}

_id_2C46()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_team" );
        _id_3739();
    }
}

_id_2C45()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_spectators" );
        _id_3739();
    }
}

_id_2C68()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spectating_cycle" );
        var_0 = self _meth_80D3();

        if ( _func_0012( var_0 ) )
            self _meth_80DB( var_0, 6 );
    }
}

_id_410C()
{
    level endon( "game_ended" );

    for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
        level._id_2EEE[var_0] _id_3739();
}

_id_3739()
{
    var_0 = self._id_0202;

    if ( level._id_1ABD && _func_0020() - level._id_1ABF >= 2000 )
    {
        if ( level._id_2A31 )
        {
            for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
                self _meth_80CF( level._id_3D88[var_1], 0 );
        }
        else
        {
            self _meth_80CF( "allies", 0 );
            self _meth_80CF( "axis", 0 );
        }

        self _meth_80CF( "freelook", 0 );
        self _meth_80CF( "none", 1 );
        return;
    }

    var_2 = _id_0496::_id_1E43( "game", "spectatetype" );

    if ( _id_0454::_id_0BF7() )
        var_2 = 1;

    switch ( var_2 )
    {
        case 0:
            if ( level._id_2A31 )
            {
                for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
                    self _meth_80CF( level._id_3D88[var_1], 0 );
            }
            else
            {
                self _meth_80CF( "allies", 0 );
                self _meth_80CF( "axis", 0 );
            }

            self _meth_80CF( "freelook", 0 );
            self _meth_80CF( "none", 0 );
            break;
        case 1:
            if ( !level._id_3D7E )
            {
                self _meth_80CF( "allies", 1 );
                self _meth_80CF( "axis", 1 );
                self _meth_80CF( "none", 1 );
                self _meth_80CF( "freelook", 0 );
            }
            else if ( _func_0012( var_0 ) && ( var_0 == "allies" || var_0 == "axis" ) && !level._id_2A31 )
            {
                self _meth_80CF( var_0, 1 );
                self _meth_80CF( _id_0454::_id_1D71( var_0 ), 0 );
                self _meth_80CF( "freelook", 0 );
                self _meth_80CF( "none", 0 );
            }
            else if ( _func_0012( var_0 ) && _func_006C( var_0, "team_" ) && level._id_2A31 )
            {
                for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
                {
                    if ( var_0 == level._id_3D88[var_1] )
                    {
                        self _meth_80CF( level._id_3D88[var_1], 1 );
                        continue;
                    }

                    self _meth_80CF( level._id_3D88[var_1], 0 );
                }

                self _meth_80CF( "freelook", 0 );
                self _meth_80CF( "none", 0 );
            }
            else
            {
                if ( level._id_2A31 )
                {
                    for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
                        self _meth_80CF( level._id_3D88[var_1], 0 );
                }
                else
                {
                    self _meth_80CF( "allies", 0 );
                    self _meth_80CF( "axis", 0 );
                }

                self _meth_80CF( "freelook", 0 );
                self _meth_80CF( "none", 0 );
            }

            break;
        case 2:
            if ( level._id_2A31 )
            {
                for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
                    self _meth_80CF( level._id_3D88[var_1], 1 );
            }
            else
            {
                self _meth_80CF( "allies", 1 );
                self _meth_80CF( "axis", 1 );
            }

            self _meth_80CF( "freelook", 1 );
            self _meth_80CF( "none", 1 );
            break;
    }

    if ( _func_0012( var_0 ) && ( var_0 == "axis" || var_0 == "allies" ) )
    {
        if ( _func_0012( level._id_3A97[var_0]._id_07D0 ) )
            self _meth_80CF( "freelook", 1 );

        if ( _func_0012( level._id_3A97[var_0]._id_07CF ) )
            self _meth_80CF( _id_0454::_id_1D71( var_0 ), 1 );
    }
}
