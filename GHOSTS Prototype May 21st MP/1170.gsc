
_id_21FD()
{
    level._id_2535 = 5000;
    level._id_19DC = 0;
    level._id_3A6B = ( 0, 0, 0 );
    level._id_3A69 = ( 0, 0, 0 );
    level._id_0F53 = _id_1C79();
    level._id_1451 = 0;
    level._id_2EEE = [];
    level._id_2D14 = [];
    level._id_3A70 = [];
    level._id_1F10 = [];
    level._id_2901 = [];
    level._id_0E1F = [];
    level._id_20BF = [];
    level._id_3FFA = [];
    level._id_3D4D = [];
    level._id_3380 = [];
    level._id_21A5 = [];
    level._id_4023 = [];
    level._id_0A7A = [];
    level thread _id_2C54();
    level thread _id_3A75();
    level thread _id_3E5A();
    level thread _id_3E6A();
    level thread _id_3E57();
    level thread trackhostmigrationend();

    for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
        level._id_3D93[level._id_3D88[var_0]] = [];
}

trackhostmigrationend()
{
    for (;;)
    {
        self waittill( "host_migration_end" );
        var_0 = level._id_2D14;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            var_1._id_0DEC = _id_0DEC( var_1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        level thread _id_3B6E( var_0 );
        level thread _id_1836( var_0 );
    }
}

_id_1836( var_0 )
{
    var_0 endon( "disconnect" );

    for (;;)
    {
        if ( var_0._id_0201 == "playing" && _id_0454::_id_2430( var_0 ) && !var_0 _id_0454::_id_0536( "specialty_coldblooded" ) )
        {
            var_1 = 0;
            var_2 = var_0 _meth_80E7();
            var_3 = var_2;

            for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            {
                var_4 = var_3[var_5];

                if ( level._id_3D7E && var_4._id_0278 == var_0._id_0278 )
                    continue;

                if ( var_0._id_0201 != "playing" || !_id_0454::_id_2430( var_0 ) )
                    continue;

                var_1 = 1;
                break;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            var_0 _meth_80E4( var_1 );
        }
        else
            var_0 _meth_80E4( 0 );

        wait 0.05;
    }
}

_id_3B6E( var_0 )
{
    var_0._id_0DEC = _id_0DEC( var_0 );

    if ( !var_0._id_0DEC )
        return;

    wait 0.05;
    var_0 _meth_8134( level._id_0F53 );
}

_id_0DEC( var_0 )
{
    if ( level._id_1451 )
        return 0;

    if ( !_func_0012( level._id_0F53 ) )
        return 0;

    if ( _func_0161( var_0 ) )
        return 0;

    if ( var_0 _meth_80D2() )
        return 0;

    return 1;
}

_id_1C79()
{
    var_0 = undefined;

    switch ( level._id_1AD1 )
    {
        case "dom":
            var_0 = "mp_dom_spawn";
            break;
        case "conf":
        case "war":
            var_0 = "mp_tdm_spawn";
            break;
        case "dm":
            var_0 = "mp_dm_spawn";
            break;
    }

    return var_0;
}

_id_06B7( var_0 )
{
    var_1 = _id_1DEA( var_0 );

    if ( !var_1.size )
        return;

    if ( !_func_0012( level._id_3B8F ) )
        level._id_3B8F = [];

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_1[var_2] _id_3A72();
        level._id_3B8F[level._id_3B8F.size] = var_1[var_2];
    }
}

_id_06B5( var_0, var_1, var_2 )
{
    if ( !_func_0012( level._id_3A73 ) )
        level._id_3A73 = [];

    if ( !_func_0012( level._id_3D93[var_0] ) )
        level._id_3D93[var_0] = [];

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    var_3 = [];
    var_3 = _id_1DEA( var_1 );

    if ( !var_3.size && !var_2 )
        return;

    var_4 = var_3;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( !_func_0012( var_5._id_229D ) )
        {
            var_5 _id_3A72();
            level._id_3A73[level._id_3A73.size] = var_5;
        }

        level._id_3D93[var_0][level._id_3D93[var_0].size] = var_5;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3A72()
{
    var_0 = self;
    level._id_3A6B = _id_17F5( level._id_3A6B, var_0._id_01A8 );
    level._id_3A69 = _id_17F4( level._id_3A69, var_0._id_01A8 );
    var_0._id_00E3 = _func_0066( var_0._id_002F );
    var_0._id_3906 = var_0._id_01A8 + ( 0, 0, 50 );
    var_0._id_25CB = _func_0020();
    var_0._id_2CC4 = 1;
    var_0._id_229D = 1;
    var_0._id_07F4 = [];
    var_1 = 1024;

    if ( !_func_0031( var_0._id_3906, var_0._id_3906 + ( 0, 0, var_1 ), 0, undefined ) )
    {
        var_2 = var_0._id_3906 + var_0._id_00E3 * 100;

        if ( !_func_0031( var_2, var_2 + ( 0, 0, var_1 ), 0, undefined ) )
            var_0._id_2CC4 = 0;
    }

    var_3 = _func_0065( var_0._id_002F );
    _id_0672( var_0, var_0._id_01A8 + var_3 * 45 );
    _id_0672( var_0, var_0._id_01A8 - var_3 * 45 );
    _id_22CD( var_0 );
}

_id_0672( var_0, var_1 )
{
    var_2 = _func_0034( var_0._id_01A8, var_0._id_01A8 + ( 0, 0, 18 ), 0, undefined );
    var_3 = var_2[2] - var_0._id_01A8[2];
    var_4 = ( var_1[0], var_1[1], var_1[2] + var_3 );
    var_5 = _func_0034( var_2, var_4, 0, undefined );

    if ( var_5 != var_4 )
        return;

    var_6 = _func_0034( var_4, var_1 );
    var_0._id_07F4[var_0._id_07F4.size] = var_6;
}

_id_1DEA( var_0 )
{
    if ( !_func_0012( level._id_3A70 ) )
        level._id_3A70 = [];

    if ( !_func_0012( level._id_3A70[var_0] ) )
    {
        level._id_3A70[var_0] = [];
        level._id_3A70[var_0] = _func_00E1( var_0 );
        var_1 = level._id_3A70[var_0];

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            var_2._id_0061 = var_0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    return level._id_3A70[var_0];
}

_id_1DE8( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return undefined;

    var_1 = undefined;
    var_0 = _id_0493::_id_0E9F( var_0 );
    var_0 = _id_0362::_id_08F3( var_0 );
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_1 = var_3;

        if ( _func_0100( var_1._id_01A8 ) && !_func_00FF( var_1._id_01A8 ) )
            break;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1DE6( var_0, var_1 )
{
    for (;;)
        wait 5;
}

_id_3E5A()
{
    for (;;)
    {
        level._id_1F10 = _func_00E0( "grenade", "classname" );
        wait 0.05;
    }
}

_id_3E6A()
{
    for (;;)
    {
        level._id_2901 = _func_00E0( "rocket", "classname" );
        wait 0.05;
    }
}

_id_3E57()
{
    for (;;)
    {
        level._id_0E1F = _func_00E0( "care_package", "targetname" );
        wait 0.05;
    }
}

_id_1E2D( var_0 )
{
    return level._id_3D93[var_0];
}

_id_241F()
{
    if ( !_func_0012( level._id_2D30 ) )
    {
        var_0 = _func_0157();
        level._id_2D30 = _func_0012( var_0 ) && var_0.size > 150;
    }

    return level._id_2D30;
}

_id_06D1()
{
    level._id_2D14[level._id_2D14.size] = self;
}

_id_31DD()
{
    var_0 = 0;

    for ( var_1 = 0; var_1 < level._id_2D14.size; var_1++ )
    {
        if ( level._id_2D14[var_1] == self )
        {
            for ( var_0 = 1; var_1 < level._id_2D14.size - 1; var_1++ )
                level._id_2D14[var_1] = level._id_2D14[var_1 + 1];

            level._id_2D14[var_1] = undefined;
            break;
        }
    }
}

_id_3A75()
{
    while ( !_func_0012( level._id_3A73 ) || level._id_3A73.size == 0 )
        wait 0.05;

    level thread _id_3A74();
    level thread _id_3A71();

    for (;;)
    {
        level._id_1451 = _func_001D( "scr_disableClientSpawnTraces" ) > 0;
        wait 0.05;
    }
}

getactiveplayerlist()
{
    var_0 = [];
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_0201 != "playing" )
            continue;

        if ( !_id_0454::_id_2430( var_2 ) )
            continue;

        var_2.spawnlogicteam = _id_1DEB( var_2 );

        if ( !var_2._id_0DEC )
            var_2.spawnlogictraceheight = _id_1DA0( var_2 );

        var_0[var_0.size] = var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = level._id_06F6;

    for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
    {
        var_5 = var_4[var_7];

        if ( !_func_0012( var_5 ) )
            continue;

        if ( !_func_0012( var_5._id_2388 ) || !var_5._id_2388 )
            continue;

        if ( !_id_0454::_id_2430( var_5 ) )
            continue;

        var_5.spawnlogicteam = _id_1DEB( var_5 );
        var_6 = var_5._id_06F5 == "dog";
        var_5.spawnlogictraceheight = _id_1DA0( var_5, var_6 );
        var_0[var_0.size] = var_5;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_3A74()
{
    var_0 = 18;
    var_1 = 0;
    var_2 = 0;
    var_3 = getactiveplayerlist();

    for (;;)
    {
        if ( var_2 )
        {
            wait 0.05;
            var_1 = 0;
            var_2 = 0;
            var_3 = getactiveplayerlist();
        }

        var_4 = level._id_3A73;
        var_4 = _id_0493::_id_0E9F( var_4 );
        var_2 = 1;
        var_5 = var_4;

        for ( var_11 = _func_00B7( var_5 ); _func_0012( var_11 ); var_11 = _func_00B8( var_5, var_11 ) )
        {
            var_6 = var_5[var_11];
            _id_0F4B( var_6 );
            var_7 = var_3;

            for ( var_10 = _func_00B7( var_7 ); _func_0012( var_10 ); var_10 = _func_00B8( var_7, var_10 ) )
            {
                var_8 = var_7[var_10];

                if ( var_6.fullsights[var_8.spawnlogicteam] )
                    continue;

                if ( var_8._id_0DEC )
                    var_9 = var_8 _meth_8135( var_6._id_21DD );
                else
                {
                    var_9 = _func_013B( var_6, var_6._id_01A8 + ( 0, 0, var_8.spawnlogictraceheight ), var_8._id_01A8 + ( 0, 0, var_8.spawnlogictraceheight ) );
                    var_1++;
                }

                if ( !var_9 )
                    continue;

                if ( var_9 > 0.95 )
                {
                    var_6.fullsights[var_8.spawnlogicteam]++;
                    continue;
                }

                var_6.cornersights[var_8.spawnlogicteam]++;
            }

            __asm_var_clear( 4 )
            __asm_var_clear( 1 )
            _id_0685( var_6, level._id_3FFA );
            _id_0685( var_6, level._id_4023 );

            if ( _id_38BA( var_0, var_1 ) )
            {
                wait 0.05;
                var_1 = 0;
                var_2 = 0;
                var_3 = getactiveplayerlist();
            }
        }

        __asm_var_clear( 6 )
        __asm_var_clear( 0 )
    }
}

_id_38BA( var_0, var_1 )
{
    var_2 = 0;
    var_3 = level._id_2D14;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( !var_4._id_0DEC )
            var_2++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_1 + var_2 > var_0 )
        return 1;

    return 0;
}

_id_3A71()
{
    var_0 = getactiveplayerlist();
    var_1 = _func_0020();
    var_2 = 4;
    var_3 = 0;

    for (;;)
    {
        var_4 = level._id_3A73;
        var_4 = _id_0493::_id_0E9F( var_4 );
        var_5 = var_4;

        for ( var_11 = _func_00B7( var_5 ); _func_0012( var_11 ); var_11 = _func_00B8( var_5, var_11 ) )
        {
            var_6 = var_5[var_11];
            _id_0F4A( var_6 );
            var_3++;
            var_7 = var_0;

            for ( var_10 = _func_00B7( var_7 ); _func_0012( var_10 ); var_10 = _func_00B8( var_7, var_10 ) )
            {
                var_8 = var_7[var_10];
                var_9 = _func_0057( var_8._id_01A8, var_6._id_01A8 );

                if ( var_9 < var_6._id_28BB[var_8.spawnlogicteam] )
                    var_6._id_28BB[var_8.spawnlogicteam] = var_9;

                var_6._id_148D[var_8.spawnlogicteam] += var_9;
                var_6._id_3E35[var_8.spawnlogicteam]++;
            }

            __asm_var_clear( 4 )
            __asm_var_clear( 1 )

            if ( var_3 == var_2 )
            {
                wait 0.05;
                var_0 = getactiveplayerlist();
                var_1 = _func_0020();
                var_3 = 0;
            }
        }

        __asm_var_clear( 6 )
        __asm_var_clear( 0 )
    }
}

_id_1DEB( var_0 )
{
    var_1 = "all";

    if ( level._id_3D7E )
        var_1 = var_0._id_0278;

    return var_1;
}

_id_22CD( var_0 )
{
    _id_0F4B( var_0 );
    _id_0F4A( var_0 );
}

_id_0F4B( var_0 )
{
    if ( level._id_3D7E )
    {
        var_1 = level._id_3D88;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            _id_0F4D( var_0, var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
        _id_0F4D( var_0, "all" );
}

_id_0F4A( var_0 )
{
    if ( level._id_3D7E )
    {
        var_1 = level._id_3D88;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            _id_0F4C( var_0, var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
        _id_0F4C( var_0, "all" );
}

_id_0F4D( var_0, var_1 )
{
    var_0.fullsights[var_1] = 0;
    var_0.cornersights[var_1] = 0;
}

_id_0F4C( var_0, var_1 )
{
    var_0._id_148D[var_1] = 0;
    var_0._id_28BB[var_1] = 9999999;
    var_0._id_3E35[var_1] = 0;
}

_id_1DA0( var_0, var_1 )
{
    if ( _func_0012( var_1 ) && var_1 )
        return 72;

    var_2 = var_0 _meth_806A();

    if ( var_2 == "stand" )
        return 72;

    if ( var_2 == "crouch" )
        return 54;

    return 32;
}

_id_0685( var_0, var_1 )
{
    var_2 = var_1;

    for ( var_6 = _func_00B7( var_2 ); _func_0012( var_6 ); var_6 = _func_00B8( var_2, var_6 ) )
    {
        var_3 = var_2[var_6];

        if ( !_func_0012( var_3 ) )
            continue;

        var_4 = _id_1DEB( var_3 );

        if ( var_0.fullsights[var_4] )
            continue;

        var_5 = _func_013B( var_0, var_0._id_3906, var_3._id_01A8 + ( 0, 0, 50 ) );

        if ( !var_5 )
            continue;

        if ( var_5 > 0.95 )
        {
            var_0.fullsights[var_4]++;
            continue;
        }

        var_0.cornersights[var_4]++;
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
}

_id_18AF( var_0 )
{
    var_1 = _func_0020();
    self._id_25C9 = var_0;
    self._id_25CB = var_1;
    var_0._id_25CB = var_1;
    var_0._id_25CA = self._id_0278;
}

_id_17F6( var_0 )
{
    var_1 = _id_1DEA( var_0 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        level._id_3A6B = _id_17F5( level._id_3A6B, var_1[var_2]._id_01A8 );
        level._id_3A69 = _id_17F4( level._id_3A69, var_1[var_2]._id_01A8 );
    }
}

_id_17F5( var_0, var_1 )
{
    if ( var_0[0] > var_1[0] )
        var_0 = ( var_1[0], var_0[1], var_0[2] );

    if ( var_0[1] > var_1[1] )
        var_0 = ( var_0[0], var_1[1], var_0[2] );

    if ( var_0[2] > var_1[2] )
        var_0 = ( var_0[0], var_0[1], var_1[2] );

    return var_0;
}

_id_17F4( var_0, var_1 )
{
    if ( var_0[0] < var_1[0] )
        var_0 = ( var_1[0], var_0[1], var_0[2] );

    if ( var_0[1] < var_1[1] )
        var_0 = ( var_0[0], var_1[1], var_0[2] );

    if ( var_0[2] < var_1[2] )
        var_0 = ( var_0[0], var_0[1], var_1[2] );

    return var_0;
}

_id_18D7( var_0, var_1 )
{
    var_2 = ( 0, 0, 0 );
    var_2 = var_1 - var_0;
    var_2 = ( var_2[0] / 2, var_2[1] / 2, var_2[2] / 2 ) + var_0;
    return var_2;
}

_id_36E5()
{
    level._id_3A6B = ( 0, 0, 0 );
    level._id_3A69 = ( 0, 0, 0 );
    _id_17F6( "mp_tdm_spawn_allies_start" );
    _id_17F6( "mp_tdm_spawn_axis_start" );
    level._id_2797 = _id_18D7( level._id_3A6B, level._id_3A69 );
    _func_0131( level._id_2797 );
}
