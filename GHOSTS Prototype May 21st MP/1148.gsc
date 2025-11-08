
_id_21FD()
{
    level._id_200A = 0.55;
    var_0 = 5;
    var_0 = _id_0496::_id_1E43( "player", "healthregentime" );
    level._id_2EDA = var_0 * 1000;
    level._id_200D = level._id_2EDA <= 0;
    level thread _id_2C54();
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
        thread _id_2EDB();
        self _meth_814A( game["thermal_vision"] );
    }
}

_id_2EDB()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    self endon( "faux_spawn" );
    level endon( "game_ended" );

    if ( self._id_010C <= 0 )
        return;

    var_0 = 0;
    var_1 = 0;
    thread _id_2EEC( self._id_0163 * 0.55 );

    for (;;)
    {
        self waittill( "damage" );

        if ( self._id_010C <= 0 )
            return;

        if ( _id_0454::_id_23F6() && ( _func_0012( self._id_23F9 ) && self._id_23F9 ) )
            continue;

        var_1 = _func_0020();
        var_2 = self._id_010C / self._id_0163;
        self._id_3130 = 1;

        if ( _id_0454::_id_0536( "specialty_regenfaster" ) )
            self._id_3130 *= level._id_312E;

        if ( var_2 <= level._id_200A )
            self._id_095D = 1;

        thread _id_200F( var_1, var_2 );
        thread _id_0CD7( var_1, var_2 );
    }
}

_id_0CD7( var_0, var_1 )
{
    self notify( "breathingManager" );
    self endon( "breathingManager" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    level endon( "game_ended" );

    if ( _id_0454::_id_246D() )
        return;

    self._id_0CD8 = var_0 + 6000 * self._id_3130;
    wait( 6 * self._id_3130 );

    if ( !level._id_1ABD )
        self _meth_812A( "breathing_better" );
}

_id_200F( var_0, var_1 )
{
    self notify( "healthRegeneration" );
    self endon( "healthRegeneration" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    level endon( "game_ended" );
    var_2 = level._id_200D || _func_0012( self._id_200D ) && self._id_200D;

    if ( var_2 )
        return;

    wait( level._id_2EDA / 1000 * self._id_3130 );

    if ( var_1 < 0.55 )
        var_3 = 1;
    else
        var_3 = 0;

    for (;;)
    {
        if ( !_func_0012( self._id_3130 ) || self._id_3130 == 1 )
        {
            wait 0.05;

            if ( self._id_010C < self._id_0163 )
            {
                self._id_010C += 1;
                var_1 = self._id_010C / self._id_0163;
            }
            else
                break;
        }
        else
        {
            wait 0.05;

            if ( self._id_010C < self._id_0163 )
                self._id_010C += level._id_312D;
            else
                break;
        }

        if ( self._id_010C > self._id_0163 )
            self._id_010C = self._id_0163;
    }

    self notify( "healed" );
    _id_0470::_id_3219();

    if ( var_3 )
        _id_0485::_id_200E();
}

_id_42FD()
{
    self notify( "waiting_to_stop_remote" );
    self endon( "waiting_to_stop_remote" );
    self endon( "death" );
    level endon( "game_ended" );
    self waittill( "stopped_using_remote" );

    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 0 );
    else
        self _meth_8147( "", 0 );
}

_id_2EEC( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    wait 2;

    for (;;)
    {
        wait 0.2;

        if ( self._id_010C <= 0 )
            return;

        if ( self._id_010C >= var_0 )
            continue;

        var_1 = level._id_200D || _func_0012( self._id_200D ) && self._id_200D;

        if ( var_1 && _func_0020() > self._id_0CD8 )
            continue;

        if ( _id_0454::_id_246D() )
            continue;

        self _meth_812A( "breathing_hurt" );
        wait 0.784;
        wait( 0.1 + _func_003C( 0.8 ) );
    }
}
