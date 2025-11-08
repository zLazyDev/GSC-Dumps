
_id_0D83()
{
    level._id_2117 = 0;

    if ( level._id_1ABD )
        return;

    level._id_2118 = 1;
    _func_0017( "ui_inhostmigration", 1 );
    level notify( "host_migration_begin" );
    _id_0476::_id_4120();
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 thread _id_2119();
        var_1 _meth_8132( "ui_session_state", _func_0162( var_1._id_0201 ) );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_3 = level._id_06F6;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_4 thread _id_2119();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_0017( "ui_game_state", game["state"] );
    level endon( "host_migration_begin" );
    _id_211B();
    level._id_2118 = undefined;
    _func_0017( "ui_inhostmigration", 0 );
    level notify( "host_migration_end" );
    _id_0476::_id_4120();
    level thread _id_0476::_id_40D6();
}

_id_211B()
{
    level endon( "game_ended" );
    level._id_21FB = 25;
    thread _id_0476::_id_27B9( "waiting_for_players", 20.0 );
    _id_211C();
    level._id_21FB = 10;
    thread _id_0476::_id_27B9( "match_resuming_in", 5.0 );
    wait 5;
    level._id_21FB = 0;
}

_id_211C()
{
    level endon( "hostmigration_enoughplayers" );
    wait 15;
}

_id_211A()
{
    level endon( "host_migration_begin" );
    level endon( "host_migration_end" );
    self._id_2116 = 0;

    while ( !_id_0454::_id_2430( self ) )
        self waittill( "spawned" );

    self._id_2116 = 1;
    _id_0454::_id_1A08( 1 );
    level waittill( "host_migration_end" );
}

_id_2119()
{
    self endon( "disconnect" );

    if ( _func_00F1( self ) )
        self _meth_8132( "cg_scoreboardPingGraph", "0" );

    _id_211A();

    if ( self._id_2116 )
        _id_0454::_id_1A08( 0 );

    if ( _func_00F1( self ) )
        self _meth_8132( "cg_scoreboardPingGraph", "1" );
}

_id_43A9()
{
    if ( !_func_0012( level._id_2118 ) )
        return 0;

    var_0 = _func_0020();
    level waittill( "host_migration_end" );
    return _func_0020() - var_0;
}

_id_43AA( var_0 )
{
    if ( _func_0012( level._id_2118 ) )
        return;

    level endon( "host_migration_begin" );
    wait( var_0 );
}

_id_4349( var_0 )
{
    if ( var_0 == 0 )
        return;

    var_1 = _func_0020();
    var_2 = _func_0020() + var_0 * 1000;

    while ( _func_0020() < var_2 )
    {
        _id_43AA( ( var_2 - _func_0020() ) / 1000 );

        if ( _func_0012( level._id_2118 ) )
        {
            var_3 = _id_43A9();
            var_2 += var_3;
        }
    }

    _id_43A9();
    return _func_0020() - var_1;
}

_id_4386( var_0, var_1 )
{
    self endon( var_0 );

    if ( var_1 == 0 )
        return;

    var_2 = _func_0020();
    var_3 = _func_0020() + var_1 * 1000;

    while ( _func_0020() < var_3 )
    {
        _id_43AA( ( var_3 - _func_0020() ) / 1000 );

        if ( _func_0012( level._id_2118 ) )
        {
            var_4 = _id_43A9();
            var_3 += var_4;
        }
    }

    _id_43A9();
    return _func_0020() - var_2;
}

_id_4348( var_0 )
{
    if ( var_0 == 0 )
        return;

    var_1 = _func_0020();
    var_2 = _func_0020() + var_0 * 1000;

    while ( _func_0020() < var_2 )
    {
        _id_43AA( ( var_2 - _func_0020() ) / 1000 );

        while ( _func_0012( level._id_2118 ) )
        {
            var_2 += 1000;
            _func_0132( _func_0045( var_2 ) );
            wait 1;
        }
    }

    while ( _func_0012( level._id_2118 ) )
    {
        var_2 += 1000;
        _func_0132( _func_0045( var_2 ) );
        wait 1;
    }

    return _func_0020() - var_1;
}
