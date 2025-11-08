
_id_21FD()
{
    level._id_0514["emp_flash"] = _func_007D( "fx/explosions/emp_flash_mp" );

    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
            level._id_3D81[level._id_3D88[var_0]] = 0;
    }
    else
    {
        level._id_3D81["allies"] = 0;
        level._id_3D81["axis"] = 0;
    }

    level._id_1692 = undefined;
    level._id_1695 = 15.0;
    level._id_1696 = _func_0045( level._id_1695 );

    if ( level._id_3D7E )
        level thread _id_1688();
    else
        level thread _id_1687();

    level._id_252A["emp"] = ::_id_1689;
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

        if ( level._id_3D7E && level._id_3D81[self._id_0278] || !level._id_3D7E && _func_0012( level._id_1692 ) && level._id_1692 != self )
            self _meth_80AF( 1 );
    }
}

_id_1689( var_0, var_1 )
{
    var_2 = self._id_01BC["team"];

    if ( level._id_2A31 )
        thread _id_1686( var_2 );
    else if ( level._id_3D7E )
    {
        var_3 = level._id_2CB8[var_2];
        thread _id_1685( var_3 );
    }
    else
        thread _id_1684( self );

    _id_044A::_id_26FD( "emp", self._id_01A8 );
    self notify( "used_emp" );
    return 1;
}

_id_1686( var_0 )
{
    level endon( "game_ended" );
    thread _id_0454::_id_3D8C( "used_emp", self );
    level notify( "EMP_JamTeam" + var_0 );
    level endon( "EMP_JamTeam" + var_0 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 _meth_812A( "emp_activate" );

        if ( var_2._id_0278 == var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A3();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_0133( "coup_sunblind", 0.1 );
    thread _id_168C();
    wait 0.1;
    _func_0133( "coup_sunblind", 0 );

    if ( _func_0012( level._id_2B64 ) )
        _func_0133( level._id_2B72, 3.0 );
    else
        _func_0133( "", 3.0 );

    for ( var_4 = 0; var_4 < level._id_3D88.size; var_4++ )
    {
        if ( var_0 != level._id_3D88[var_4] )
            level._id_3D81[level._id_3D88[var_4]] = 1;
    }

    level notify( "emp_update" );

    for ( var_4 = 0; var_4 < level._id_3D88.size; var_4++ )
    {
        if ( var_0 != level._id_3D88[var_4] )
            level _id_137C( self, level._id_3D88[var_4] );
    }

    level thread _id_24E6();
    _id_047D::_id_4349( level._id_1695 );

    for ( var_4 = 0; var_4 < level._id_3D88.size; var_4++ )
    {
        if ( var_0 != level._id_3D88[var_4] )
            level._id_3D81[level._id_3D88[var_4]] = 0;
    }

    var_5 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
    {
        var_2 = var_5[var_6];

        if ( var_2._id_0278 == var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A2();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    level notify( "emp_update" );
}

_id_1685( var_0 )
{
    level endon( "game_ended" );
    thread _id_0454::_id_3D8C( "used_emp", self );
    level notify( "EMP_JamTeam" + var_0 );
    level endon( "EMP_JamTeam" + var_0 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 _meth_812A( "emp_activate" );

        if ( var_2._id_0278 != var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A3();

        var_2 _meth_8147( "coup_sunblind", 0.1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    thread _id_168C();
    wait 0.1;
    _func_0133( "coup_sunblind", 0 );

    if ( _func_0012( level._id_2B64 ) )
        _func_0133( level._id_2B72, 3.0 );
    else
        _func_0133( "", 3.0 );

    level._id_3D81[var_0] = 1;
    level notify( "emp_update" );
    level _id_137C( self, var_0 );
    level thread _id_24E6();
    _id_047D::_id_4349( level._id_1695 );
    level._id_3D81[var_0] = 0;
    var_4 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
    {
        var_2 = var_4[var_5];

        if ( var_2._id_0278 != var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A2();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    level notify( "emp_update" );
}

_id_1684( var_0 )
{
    level notify( "EMP_JamPlayers" );
    level endon( "EMP_JamPlayers" );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 _meth_812A( "emp_activate" );

        if ( var_2 == var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A3();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_0133( "coup_sunblind", 0.1 );
    thread _id_168C();
    wait 0.1;
    _func_0133( "coup_sunblind", 0 );

    if ( _func_0012( level._id_2B64 ) )
        _func_0133( level._id_2B72, 3.0 );
    else
        _func_0133( "", 3.0 );

    level notify( "emp_update" );
    level._id_1692 = var_0;
    level._id_1692 thread _id_1693();
    level _id_137C( var_0 );
    level notify( "emp_update" );
    level thread _id_24E6();
    _id_047D::_id_4349( level._id_1695 );
    var_4 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
    {
        var_2 = var_4[var_5];

        if ( var_2 == var_0 )
            continue;

        if ( var_2 _id_0454::_id_0536( "specialty_localjammer" ) )
            var_2 _meth_80A2();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    level._id_1692 = undefined;
    level notify( "emp_update" );
    level notify( "emp_ended" );
}

_id_24E6()
{
    level notify( "keepEMPTimeRemaining" );
    level endon( "keepEMPTimeRemaining" );
    level endon( "emp_ended" );

    for ( level._id_1696 = _func_0045( level._id_1695 ); level._id_1696; level._id_1696-- )
        wait 1.0;
}

_id_1693()
{
    level endon( "EMP_JamPlayers" );
    level endon( "emp_ended" );
    self waittill( "disconnect" );
    level notify( "emp_update" );
}

_id_168C()
{
    var_0 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];
        var_2 = _func_0066( var_1._id_002F );
        var_2 = ( var_2[0], var_2[1], 0 );
        var_2 = _func_005F( var_2 );
        var_3 = 20000;
        var_4 = _func_002D( "script_model", var_1._id_01A8 + ( 0, 0, 8000 ) + var_2 * var_3 );
        var_4 _meth_802C( "tag_origin" );
        var_4._id_002F += ( 270, 0, 0 );
        var_4 thread _id_168B( var_1 );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_168B( var_0 )
{
    var_0 endon( "disconnect" );
    wait 0.5;
    _func_0085( level._id_0514["emp_flash"], self, "tag_origin", var_0 );
}

_id_1688()
{
    level endon( "game_ended" );

    for (;;)
    {
        level _id_0362::_id_4373( "joined_team", "emp_update" );
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( var_1._id_0278 == "spectator" )
                continue;

            if ( !level._id_3D81[var_1._id_0278] && !var_1 _id_0454::_id_23C6() )
            {
                var_1 _meth_80AF( 0 );
                continue;
            }

            var_1 _meth_80AF( 1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_1687()
{
    level endon( "game_ended" );

    for (;;)
    {
        level _id_0362::_id_4373( "joined_team", "emp_update" );
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( var_1._id_0278 == "spectator" )
                continue;

            if ( _func_0012( level._id_1692 ) && level._id_1692 != var_1 )
            {
                var_1 _meth_80AF( 1 );
                continue;
            }

            if ( !var_1 _id_0454::_id_23C6() )
                var_1 _meth_80AF( 0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_137C( var_0, var_1 )
{
    thread _id_1375( var_0, var_1 );
    thread _id_1377( var_0, var_1 );
    thread _id_1379( var_0, var_1 );
    thread _id_1378( var_0, var_1 );
    thread _id_137A( var_0, var_1 );
    thread _id_1376( var_0, var_1 );
    thread _id_137B( var_0, var_1 );
    thread _id_1373( var_0, var_1 );
    thread _id_1374( var_0, var_1 );
    thread _id_138A( var_0, var_1, level._id_315F );
    thread _id_138A( var_0, var_1, level._id_4137 );
}

_id_138A( var_0, var_1, var_2 )
{
    var_3 = "MOD_EXPLOSIVE";
    var_4 = "killstreak_emp_mp";
    var_5 = 5000;
    var_6 = ( 0, 0, 0 );
    var_7 = ( 0, 0, 0 );
    var_8 = "";
    var_9 = "";
    var_10 = "";
    var_11 = undefined;
    var_12 = var_2;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];

        if ( level._id_3D7E && _func_0012( var_1 ) )
        {
            if ( _func_0012( var_13._id_0278 ) && var_13._id_0278 != var_1 )
                continue;
        }
        else if ( _func_0012( var_13._id_01AB ) && var_13._id_01AB == var_0 )
            continue;

        var_13 notify( "damage", var_5, var_0, var_6, var_7, var_3, var_8, var_9, var_10, var_11, var_4 );
        wait 0.05;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_1375( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_20BF );
}

_id_1377( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_26B2 );
}

_id_1379( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_3FFA );
}

_id_1378( var_0, var_1 )
{
    var_2 = "MOD_EXPLOSIVE";
    var_3 = "killstreak_emp_mp";
    var_4 = 5000;
    var_5 = ( 0, 0, 0 );
    var_6 = ( 0, 0, 0 );
    var_7 = "";
    var_8 = "";
    var_9 = "";
    var_10 = undefined;
    var_11 = level._id_32A2;

    for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
    {
        var_12 = var_11[var_13];

        if ( level._id_3D7E && _func_0012( var_1 ) )
        {
            if ( _func_0012( var_12._id_0278 ) && var_12._id_0278 != var_1 )
                continue;
        }
        else if ( _func_0012( var_12._id_01AB ) && var_12._id_01AB == var_0 )
            continue;

        _func_007E( level._id_3168["explode"], var_12._id_01A8 );
        var_12 _meth_802B();
        wait 0.05;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_137A( var_0, var_1 )
{
    var_2 = level._id_401C;

    if ( level._id_3D7E && _func_0012( var_1 ) )
        var_2 = level._id_401C[var_1];

    _id_138A( var_0, var_1, var_2 );
}

_id_1376( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_21A5 );
}

_id_137B( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_4023 );
}

_id_1373( var_0, var_1 )
{
    var_2 = "MOD_EXPLOSIVE";
    var_3 = "killstreak_emp_mp";
    var_4 = 5000;
    var_5 = ( 0, 0, 0 );
    var_6 = ( 0, 0, 0 );
    var_7 = "";
    var_8 = "";
    var_9 = "";
    var_10 = undefined;

    if ( level._id_3D7E && _func_0012( var_1 ) )
    {
        if ( _func_0012( level._id_05DB ) && _func_0012( level._id_05DB._id_0278 ) && level._id_05DB._id_0278 == var_1 )
            level._id_05D2._id_2DB9 notify( "damage", var_4, var_0, var_5, var_6, var_2, var_7, var_8, var_9, var_10, var_3 );
    }
    else if ( _func_0012( level._id_05DB ) )
    {
        if ( !_func_0012( level._id_05D2._id_01AB ) || _func_0012( level._id_05D2._id_01AB ) && level._id_05D2._id_01AB != var_0 )
            level._id_05D2._id_2DB9 notify( "damage", var_4, var_0, var_5, var_6, var_2, var_7, var_8, var_9, var_10, var_3 );
    }
}

_id_1374( var_0, var_1 )
{
    _id_138A( var_0, var_1, level._id_0A7A );
}
