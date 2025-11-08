
_id_21FD()
{
    _id_2288();
    level thread _id_2C54();
    level thread _id_297D();
    level thread _id_296A();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );

        if ( !_func_0012( var_0._id_01BC["stats"] ) )
            var_0._id_01BC["stats"] = [];

        var_0._id_3BAF = var_0._id_01BC["stats"];

        if ( !var_0._id_3BAF.size )
        {
            var_0 _meth_80BB( "round", "awardCount", 0 );
            var_1 = level._id_0A24;

            for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
            {
                var_2 = var_1[var_3];

                if ( _func_0012( level._id_0A24[var_3]._id_12D3 ) )
                {
                    var_0 _id_0454::_id_22C4( var_3, level._id_0A24[var_3]._id_12D3 );
                    continue;
                }

                var_0 _id_0454::_id_22C4( var_3 );
            }

            __asm_var_clear( 2 )
        }

        var_0._id_2FB4 = var_0._id_01A8;
        var_0._id_2FAD = 0;
        var_0._id_07F5 = 0;
        var_0._id_3E32 = 0;
        var_0._id_415D = [];
        var_0 thread _id_2C5C();
        var_0 thread _id_297F();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        thread _id_2981();
        thread _id_2985();
        thread _id_298E();
        thread _id_296B();
        thread _id_2984();
        thread _id_2970();
        thread _id_298D();
        thread _id_298A();
    }
}

_id_2288()
{
    if ( _func_0012( level._id_22A2 ) )
        [[ level._id_22A2 ]]();

    _id_2286( "10kills", ::_id_239A, 10, "kills" );
    _id_2286( "1death", ::_id_239A, 1, "deaths" );
    _id_2286( "nodeaths", ::_id_239B, 0, "deaths" );
    _id_2286( "nokills", ::_id_239B, 0, "kills" );
    _id_22BB( "mvp", "kills", "deaths" );
    _id_22BB( "punisher", "kills", "killstreak" );
    _id_22BB( "overkill", "kills", "headshots" );
    _id_22D0( "kdratio", 0, ::_id_20E1 );
    _id_22D0( "kills", 0, ::_id_20E1 );
    _id_22D0( "higherrankkills", 0, ::_id_20E1 );
    _id_22D0( "deaths", 0, ::_id_274B );
    _id_22D0( "killstreak", 0, ::_id_20E1 );
    _id_22D0( "headshots", 0, ::_id_20E1 );
    _id_22D0( "closertoenemies", 0, ::_id_20E1 );
    _id_22D0( "throwingknifekills", 0, ::_id_20E1 );
    _id_22D0( "grenadekills", 0, ::_id_20E1 );
    _id_22D0( "helicopters", 0, ::_id_20E1 );
    _id_22D0( "airstrikes", 0, ::_id_20E1 );
    _id_22D0( "uavs", 0, ::_id_20E1 );
    _id_22D0( "mostmultikills", 0, ::_id_20E1 );
    _id_22D0( "multikill", 0, ::_id_20E1 );
    _id_22D0( "knifekills", 0, ::_id_20E1 );
    _id_22D0( "flankkills", 0, ::_id_20E1 );
    _id_22D0( "bulletpenkills", 0, ::_id_20E1 );
    _id_22D0( "laststandkills", 0, ::_id_20E1 );
    _id_22D0( "laststanderkills", 0, ::_id_20E1 );
    _id_22D0( "assists", 0, ::_id_20E1 );
    _id_22D0( "c4kills", 0, ::_id_20E1 );
    _id_22D0( "claymorekills", 0, ::_id_20E1 );
    _id_22D0( "fragkills", 0, ::_id_20E1 );
    _id_22D0( "semtexkills", 0, ::_id_20E1 );
    _id_22D0( "explosionssurvived", 0, ::_id_20E1 );
    _id_22D0( "mosttacprevented", 0, ::_id_20E1 );
    _id_22D0( "avengekills", 0, ::_id_20E1 );
    _id_22D0( "rescues", 0, ::_id_20E1 );
    _id_22D0( "longshots", 0, ::_id_20E1 );
    _id_22D0( "adskills", 0, ::_id_20E1 );
    _id_22D0( "hipfirekills", 0, ::_id_20E1 );
    _id_22D0( "revengekills", 0, ::_id_20E1 );
    _id_22D0( "longestlife", 0, ::_id_20E1 );
    _id_22D0( "throwbacks", 0, ::_id_20E1 );
    _id_22D0( "otherweaponkills", 0, ::_id_20E1 );
    _id_22D0( "killedsameplayer", 0, ::_id_20E1, 2 );
    _id_22D0( "mostweaponsused", 0, ::_id_20E1, 3 );
    _id_22D0( "distancetraveled", 0, ::_id_20E1 );
    _id_22D0( "mostreloads", 0, ::_id_20E1 );
    _id_22D0( "mostswaps", 0, ::_id_20E1 );
    _id_22CF( "flankdeaths", 0 );
    _id_22D0( "thermalkills", 0, ::_id_20E1 );
    _id_22D0( "mostcamperkills", 0, ::_id_20E1 );
    _id_22D0( "fbhits", 0, ::_id_20E1 );
    _id_22D0( "stunhits", 0, ::_id_20E1 );
    _id_22D0( "scopedkills", 0, ::_id_20E1 );
    _id_22D0( "arkills", 0, ::_id_20E1 );
    _id_22D0( "arheadshots", 0, ::_id_20E1 );
    _id_22D0( "lmgkills", 0, ::_id_20E1 );
    _id_22D0( "lmgheadshots", 0, ::_id_20E1 );
    _id_22D0( "dmrkills", 0, ::_id_20E1 );
    _id_22D0( "sniperkills", 0, ::_id_20E1 );
    _id_22D0( "dmrheadshots", 0, ::_id_20E1 );
    _id_22D0( "sniperheadshots", 0, ::_id_20E1 );
    _id_22D0( "shieldblocks", 0, ::_id_20E1 );
    _id_22D0( "shieldkills", 0, ::_id_20E1 );
    _id_22D0( "smgkills", 0, ::_id_20E1 );
    _id_22D0( "smgheadshots", 0, ::_id_20E1 );
    _id_22D0( "shotgunkills", 0, ::_id_20E1 );
    _id_22D0( "shotgunheadshots", 0, ::_id_20E1 );
    _id_22D0( "pistolkills", 0, ::_id_20E1 );
    _id_22D0( "pistolheadshots", 0, ::_id_20E1 );
    _id_22D0( "rocketkills", 0, ::_id_20E1 );
    _id_22D0( "equipmentkills", 0, ::_id_20E1 );
    _id_22D0( "mostclasseschanged", 0, ::_id_20E1 );
    _id_22D0( "lowerrankkills", 0, ::_id_20E1 );
    _id_22D0( "sprinttime", 0, ::_id_20E1, 1 );
    _id_22D0( "crouchtime", 0, ::_id_20E1 );
    _id_22D0( "pronetime", 0, ::_id_20E1 );
    _id_22D0( "comebacks", 0, ::_id_20E1 );
    _id_22D0( "mostshotsfired", 0, ::_id_20E1 );
    _id_22D0( "timeinspot", 0, ::_id_20E1 );
    _id_22D0( "killcamtimewatched", 0, ::_id_20E1 );
    _id_22D0( "greatestavgalt", 0, ::_id_20E1 );
    _id_22D0( "leastavgalt", 9999999, ::_id_274A );
    _id_22D0( "weaponxpearned", 0, ::_id_20E1 );
    _id_22D0( "assaultkillstreaksused", 0, ::_id_20E1 );
    _id_22D0( "supportkillstreaksused", 0, ::_id_20E1 );
    _id_22D0( "specialistkillstreaksearned", 0, ::_id_20E1 );
    _id_22D0( "killsconfirmed", 0, ::_id_20E1 );
    _id_22D0( "killsdenied", 0, ::_id_20E1 );
    _id_22D0( "holdingteamdefenderflag", 0, ::_id_20E1 );
    _id_22D0( "damagedone", 0, ::_id_20E1 );
    _id_22D0( "damagetaken", 0, ::_id_274A );

    if ( !_id_0454::_id_27B1() )
    {
        _id_22D0( "killcamskipped", 0, ::_id_20E1 );
        _id_22D0( "killsteals", 0, ::_id_20E1 );
        _id_22D0( "shortestlife", 9999999, ::_id_274A );
        _id_22D0( "suicides", 0, ::_id_20E1 );
        _id_22D0( "mostff", 0, ::_id_20E1 );
        _id_22D0( "shotgundeaths", 0, ::_id_20E1 );
        _id_22D0( "shielddeaths", 0, ::_id_20E1 );
        _id_22D0( "flankdeaths", 0, ::_id_20E1 );
    }
}

_id_2289( var_0 )
{
    level._id_0A24[var_0] = _func_00E3();
    level._id_0A24[var_0]._id_44B3 = [];
    level._id_0A24[var_0]._id_00BB = 1;
}

_id_2287( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_1 ) )
        level._id_0A24[var_0]._id_2FEB = var_1;

    if ( _func_0012( var_2 ) )
        level._id_0A24[var_0]._id_41CE = var_2;

    if ( _func_0012( var_3 ) )
        level._id_0A24[var_0]._id_41CF = var_3;
}

_id_22CF( var_0, var_1 )
{
    _id_2289( var_0 );
    level._id_0A24[var_0]._id_12D3 = var_1;
    level._id_0A24[var_0]._id_029D = "stat";
}

_id_22D0( var_0, var_1, var_2, var_3, var_4 )
{
    _id_2289( var_0 );
    _id_2287( var_0, var_2, var_3, var_4 );
    level._id_0A24[var_0]._id_12D3 = var_1;
    level._id_0A24[var_0]._id_029D = "stat";
}

_id_2293( var_0, var_1, var_2, var_3 )
{
    _id_2289( var_0 );
    _id_2287( var_0, var_1, var_2, var_3 );
    level._id_0A24[var_0]._id_029D = "derived";
}

_id_2286( var_0, var_1, var_2, var_3 )
{
    _id_2289( var_0 );
    _id_2287( var_0, var_1, var_2, var_3 );
    level._id_0A24[var_0]._id_029D = "flag";
}

_id_22BB( var_0, var_1, var_2 )
{
    _id_2289( var_0 );
    level._id_0A24[var_0]._id_0A21 = var_1;
    level._id_0A24[var_0]._id_0A22 = var_2;
    level._id_0A24[var_0]._id_029D = "multi";
}

_id_22D5( var_0, var_1, var_2, var_3 )
{
    _id_2289( var_0 );
    _id_2287( var_0, var_1, var_2, var_3 );
    level._id_0A24[var_0]._id_029D = "threshold";
}

_id_36E7( var_0 )
{
    var_1 = _id_0454::_id_1D9E( var_0 );
    var_2 = _id_0454::_id_1D9F( var_0 );
    var_3 = _id_1C54( var_0 );
    var_4 = _id_1C55( var_0 );

    if ( !_func_0012( var_3 ) || var_1 > var_3 )
    {
        _id_0F31( var_0 );
        _id_0674( var_0, self._id_0F51 );
        _id_3685( var_0, var_1, var_2 );
    }
    else if ( var_1 == var_3 )
    {
        if ( _id_23A2( var_0 ) )
        {
            if ( !_func_0012( var_4 ) || var_2 < var_4 )
            {
                _id_0F31( var_0 );
                _id_0674( var_0, self._id_0F51 );
                _id_3685( var_0, var_1, var_2 );
            }
        }
        else
            _id_0674( var_0, self._id_0F51 );
    }
}

_id_36E8( var_0 )
{
    var_1 = _id_0454::_id_1D9E( var_0 );
    var_2 = _id_0454::_id_1D9F( var_0 );
    var_3 = _id_1C54( var_0 );
    var_4 = _id_1C55( var_0 );

    if ( !_func_0012( var_3 ) || var_1 < var_3 )
    {
        _id_0F31( var_0 );
        _id_0674( var_0, self._id_0F51 );
        _id_3685( var_0, var_1, var_2 );
    }
    else if ( var_1 == var_3 )
    {
        if ( _id_23A2( var_0 ) )
        {
            if ( !_func_0012( var_4 ) || var_2 < var_4 )
            {
                _id_0F31( var_0 );
                _id_0674( var_0, self._id_0F51 );
                _id_3685( var_0, var_1, var_2 );
            }
        }
        else
            _id_0674( var_0, self._id_0F51 );
    }
}

_id_1C9A( var_0 )
{
    var_1 = _id_1DC5( var_0 );
    var_2 = _id_1DC4( var_0 );

    if ( !var_1 )
        return var_2 + 0.001;

    return var_2 / var_1;
}

_id_3705( var_0 )
{
    var_1 = self _meth_80B6( "bests", var_0 );
    var_2 = _id_0454::_id_1D9E( var_0 );

    if ( var_1 == 0 || var_2 > var_1 )
    {
        var_2 = _id_1CC9( var_0, var_2 );
        self _meth_80BB( "bests", var_0, var_2 );
    }
}

_id_3706( var_0 )
{
    var_1 = self _meth_80B6( "bests", var_0 );
    var_2 = _id_0454::_id_1D9E( var_0 );

    if ( var_1 == 0 || var_2 < var_1 )
    {
        var_2 = _id_1CC9( var_0, var_2 );
        self _meth_80BB( "bests", var_0, var_2 );
    }
}

_id_21D2( var_0 )
{
    var_1 = self _meth_80B6( "awards", var_0 );
    self _meth_80BB( "awards", var_0, var_1 + 1 );
}

_id_0674( var_0, var_1 )
{
    var_2 = level._id_0A24[var_0]._id_44B3;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == var_1 )
            return;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level._id_0A24[var_0]._id_44B3[level._id_0A24[var_0]._id_44B3.size] = var_1;
}

_id_1C57( var_0 )
{
    return level._id_0A24[var_0]._id_44B3;
}

_id_0F31( var_0 )
{
    level._id_0A24[var_0]._id_44B3 = [];
}

_id_3685( var_0, var_1, var_2 )
{
    level._id_0A24[var_0]._id_41BA = var_1;
    level._id_0A24[var_0]._id_3DF3 = var_2;
}

_id_1C54( var_0 )
{
    return level._id_0A24[var_0]._id_41BA;
}

_id_1C55( var_0 )
{
    return level._id_0A24[var_0]._id_3DF3;
}

_id_095A()
{
    var_0 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];

        if ( !var_1 _id_0454::_id_30C5() )
            return;

        var_2 = var_1 _id_0454::_id_1D9E( "kills" );
        var_3 = var_1 _id_0454::_id_1D9E( "deaths" );

        if ( var_3 == 0 )
            var_3 = 1;

        var_1 _id_0454::_id_370F( "kdratio", var_2 / var_3 );

        if ( _func_00E5( var_1 ) )
        {
            var_4 = _func_0020() - var_1._id_3A7B;
            var_1 _id_0454::_id_3710( "longestlife", var_4 );
        }
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_6 = level._id_0A24;

    for ( var_11 = _func_00B7( var_6 ); _func_0012( var_11 ); var_11 = _func_00B8( var_6, var_11 ) )
    {
        var_7 = var_6[var_11];

        if ( !_func_0012( level._id_0A24[var_11]._id_2FEB ) )
            continue;

        var_8 = level._id_0A24[var_11]._id_2FEB;
        var_9 = level._id_0A24[var_11]._id_41CE;
        var_10 = level._id_0A24[var_11]._id_41CF;

        if ( _func_0012( var_9 ) && _func_0012( var_10 ) )
        {
            [[ var_8 ]]( var_11, var_9, var_10 );
            continue;
        }

        if ( _func_0012( var_9 ) )
        {
            [[ var_8 ]]( var_11, var_9 );
            continue;
        }

        [[ var_8 ]]( var_11 );
    }

    __asm_var_clear( 5 )
    var_12 = level._id_0A24;

    for ( var_11 = _func_00B7( var_12 ); _func_0012( var_11 ); var_11 = _func_00B8( var_12, var_11 ) )
    {
        var_7 = var_12[var_11];

        if ( !_id_240F( var_11 ) )
            continue;

        var_13 = level._id_0A24[var_11]._id_0A21;
        var_14 = level._id_0A24[var_11]._id_0A22;
        var_15 = _id_1C57( var_13 );
        var_16 = _id_1C57( var_14 );

        if ( !_func_0012( var_15 ) || !_func_0012( var_16 ) )
            continue;

        var_17 = var_15;

        for ( var_24 = _func_00B7( var_17 ); _func_0012( var_24 ); var_24 = _func_00B8( var_17, var_24 ) )
        {
            var_18 = var_17[var_24];
            var_19 = var_16;

            for ( var_23 = _func_00B7( var_19 ); _func_0012( var_23 ); var_23 = _func_00B8( var_19, var_23 ) )
            {
                var_20 = var_19[var_23];

                if ( var_18 == var_20 )
                {
                    _id_0674( var_11, var_18 );
                    var_1 = _id_0454::_id_2ED5( var_18 );
                    var_21 = var_1 _id_0454::_id_1D9E( var_13 );
                    var_22 = var_1 _id_0454::_id_1D9E( var_14 );
                    var_1 _id_0454::_id_370F( var_11, _id_16CB( var_21, var_22 ) );
                }
            }

            __asm_var_clear( 3 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 0 )
    }

    __asm_var_clear( 10 )
    var_25 = level._id_0A24;

    for ( var_11 = _func_00B7( var_25 ); _func_0012( var_11 ); var_11 = _func_00B8( var_25, var_11 ) )
    {
        var_7 = var_25[var_11];

        if ( !_id_23A3( var_11 ) )
            _id_0959( var_11 );
    }

    __asm_var_clear( 0 )
    var_26 = level._id_2EEE;

    for ( var_30 = _func_00B7( var_26 ); _func_0012( var_30 ); var_30 = _func_00B8( var_26, var_30 ) )
    {
        var_1 = var_26[var_30];
        var_27 = var_1 _meth_80B6( "round", "awardCount" );

        for ( var_28 = 0; var_28 < var_27 && var_28 < 3; var_28++ )
        {
            var_7 = var_1 _meth_80B6( "round", "awards", var_28, "award" );
            var_29 = var_1 _meth_80B6( "round", "awards", var_28, "value" );
        }
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
}

_id_0959( var_0 )
{
    var_1 = _id_1C57( var_0 );

    if ( !_func_0012( var_1 ) )
        return;

    var_2 = var_1;

    for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
    {
        var_3 = var_2[var_7];
        var_4 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( var_5._id_0F51 == var_3 )
                var_5 _id_1E91( var_0 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_1C56( var_0 )
{
    if ( _func_0012( level._id_0A24[var_0]._id_029D ) )
        return level._id_0A24[var_0]._id_029D;
    else
        return "none";
}

_id_240F( var_0 )
{
    return _id_1C56( var_0 ) == "multi";
}

_id_2451( var_0 )
{
    return _id_1C56( var_0 ) == "stat";
}

_id_246A( var_0 )
{
    return _id_1C56( var_0 ) == "threshold";
}

_id_23A3( var_0 )
{
    return _id_1C56( var_0 ) == "flag";
}

_id_23A2( var_0 )
{
    if ( _func_0012( level._id_0A24[var_0]._id_00BB ) )
        return level._id_0A24[var_0]._id_00BB;
    else
        return 1;
}

_id_1FDA( var_0 )
{
    var_1 = _id_1C56( var_0 );

    switch ( var_1 )
    {
        case "derived":
            var_2 = 0;
            break;
        case "stat":
        case "multi":
        default:
            var_2 = 1;
            break;
    }

    return var_2;
}

_id_1E91( var_0 )
{
    var_1 = self _meth_80B6( "round", "awardCount" );
    _id_21D2( var_0 );

    if ( _id_1FDA( var_0 ) )
    {
        if ( _id_2451( var_0 ) )
        {

        }

        var_2 = _id_0454::_id_1D9E( var_0 );
    }
    else
        var_2 = 1;

    var_2 = _id_1CC9( var_0, var_2 );

    if ( var_1 < 5 )
    {
        self _meth_80BB( "round", "awards", var_1, "award", var_0 );
        self _meth_80BB( "round", "awards", var_1, "value", var_2 );
    }

    var_1++;
    self _meth_80BB( "round", "awardCount", var_1 );
    _id_044A::_id_26F6( var_0 );

    if ( var_1 == 1 )
        _id_0447::_id_1E9C( var_0, var_2 );
}

_id_1CC9( var_0, var_1 )
{
    var_2 = _func_00BA( "mp/awardTable.csv", 1, var_0, 7 );

    switch ( var_2 )
    {
        case "float":
            var_1 = _id_0454::_id_268E( var_1, 2 );
            var_1 *= 100;
            break;
        case "ratio":
        case "time":
        case "multi":
        case "count":
        case "distance":
        case "none":
        default:
            break;
    }

    var_1 = _func_0045( var_1 );
    return var_1;
}

_id_20E1( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 _id_0454::_id_30C5() && var_3 _id_3BB6( var_0 ) && ( !_func_0012( var_1 ) || var_3 _id_0454::_id_1D9E( var_0 ) >= var_1 ) )
        {
            var_3 _id_36E7( var_0 );

            if ( !_id_23A3( var_0 ) )
                var_3 _id_3705( var_0 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_274A( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 _id_0454::_id_30C5() && var_3 _id_3BB6( var_0 ) && ( !_func_0012( var_1 ) || var_3 _id_0454::_id_1D9E( var_0 ) <= var_1 ) )
        {
            var_3 _id_36E8( var_0 );

            if ( !_id_23A3( var_0 ) )
                var_3 _id_3706( var_0 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_274B( var_0 )
{
    var_1 = _id_0454::_id_1E36() / 1000;
    var_2 = var_1 * 0.5;
    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4._id_1FEE && var_4._id_3E01["total"] >= var_2 )
        {
            var_4 _id_36E8( var_0 );

            if ( !_id_23A3( var_0 ) )
                var_4 _id_3706( var_0 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3BB6( var_0 )
{
    var_1 = _id_0454::_id_1D9E( var_0 );
    var_2 = level._id_0A24[var_0]._id_12D3;

    if ( var_1 == var_2 )
        return 0;
    else
        return 1;
}

_id_239A( var_0, var_1, var_2 )
{
    var_3 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_3 ); _func_0012( var_7 ); var_7 = _func_00B8( var_3, var_7 ) )
    {
        var_4 = var_3[var_7];
        var_5 = var_4 _id_0454::_id_1D9E( var_2 );
        var_6 = var_5;

        if ( var_6 >= var_1 )
            _id_0674( var_0, var_4._id_0F51 );

        if ( _id_246A( var_0 ) || _id_23A3( var_0 ) )
            var_4 _id_0454::_id_370F( var_0, var_5 );
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
}

_id_239B( var_0, var_1, var_2 )
{
    var_3 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = var_4 _id_0454::_id_1D9E( var_2 );

        if ( var_5 <= var_1 )
            _id_0674( var_0, var_4._id_0F51 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_239C( var_0, var_1, var_2 )
{
    var_3 = _id_0454::_id_1E36() / 1000;
    var_4 = var_3 * 0.5;
    var_5 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];

        if ( var_6._id_1FEE && var_6._id_3E01["total"] >= var_4 )
        {
            var_7 = var_6 _id_0454::_id_1D9E( var_2 );

            if ( var_7 <= var_1 )
                _id_0674( var_0, var_6._id_0F51 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_371D( var_0, var_1, var_2 )
{
    var_3 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_3 ); _func_0012( var_8 ); var_8 = _func_00B8( var_3, var_8 ) )
    {
        var_4 = var_3[var_8];
        var_5 = var_4 _id_0454::_id_1D9E( var_1 );
        var_6 = var_4 _id_0454::_id_1D9E( var_2 );

        if ( var_6 == 0 )
        {
            var_4 _id_0454::_id_370F( var_0, var_5 );
            continue;
        }

        var_7 = var_5 / var_6;
        var_4 _id_0454::_id_370F( var_0, var_7 );
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
}

_id_1D05( var_0 )
{
    switch ( var_0 )
    {
        case "directional_uav":
        case "counter_uav":
        case "uav_support":
        case "uav":
            return "uavs";
        case "super_airstrike":
        case "harrier_airstrike":
        case "airstrike":
        case "stealth_airstrike":
        case "precision_airstrike":
            return "airstrikes";
        case "helicopter_blackbox":
        case "littlebird_flock":
        case "littlebird_support":
        case "helicopter":
        case "helicopter_flares":
        case "helicopter_mk19":
        case "helicopter_minigun":
            return "helicopters";
        default:
            return undefined;
    }
}

_id_2981()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "reload" );
        _id_0454::_id_21D3( "mostreloads", 1 );
    }
}

_id_2985()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        _id_0454::_id_21D3( "mostshotsfired", 1 );
    }
}

_id_298E()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );
    var_0 = "none";

    for (;;)
    {
        self waittill( "weapon_change", var_1 );

        if ( var_0 == var_1 )
            continue;

        if ( var_1 == "none" )
            continue;

        if ( !_id_0497::_id_242D( var_1 ) )
            continue;

        var_0 = var_1;
        _id_0454::_id_21D3( "mostswaps", 1 );
        var_2 = 0;
        var_3 = self._id_415D;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( var_1 == var_4 )
            {
                var_2 = 1;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( !var_2 )
        {
            self._id_415D[self._id_415D.size] = var_1;
            _id_0454::_id_21D3( "mostweaponsused", 1 );
        }
    }
}

_id_297D()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_0 ); _func_0012( var_4 ); var_4 = _func_00B8( var_0, var_4 ) )
        {
            var_1 = var_0[var_4];

            if ( !_func_00E5( var_1 ) )
                continue;

            if ( var_1._id_0095 != var_1._id_2FAD )
            {
                var_1._id_2FB4 = var_1._id_01A8;
                var_1._id_2FAD = var_1._id_0095;
            }

            var_2 = _func_0055( var_1._id_01A8, var_1._id_2FB4 );
            var_1 _id_0454::_id_21D3( "distancetraveled", var_2 );
            var_1._id_2FB4 = var_1._id_01A8;
            var_1._id_07F5++;
            var_1._id_3E32 += var_1._id_01A8[2];
            var_3 = var_1._id_3E32 / var_1._id_07F5;
            var_1 _id_0454::_id_370F( "leastavgalt", var_3 );
            var_1 _id_0454::_id_370F( "greatestavgalt", var_3 );
            wait 0.05;
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}

_id_297F()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self._id_2587 = _func_0020();
    self._id_2F67 = [];
    var_0 = 512;

    for (;;)
    {
        if ( !_func_00E5( self ) )
        {
            wait 0.5;
            self._id_2587 = _func_0020();
            self._id_2F67 = [];
            continue;
        }

        self._id_2F67[self._id_2F67.size] = self._id_01A8;

        if ( _func_0020() - self._id_2587 >= 15000 )
        {
            if ( _func_0055( self._id_2F67[0], self._id_01A8 ) < var_0 && _func_0055( self._id_2F67[1], self._id_2F67[0] ) < var_0 )
            {
                var_1 = _func_0020() - self._id_2587;
                _id_0454::_id_21D3( "timeinspot", var_1 );
            }

            self._id_2F67 = [];
            self._id_2587 = _func_0020();
        }

        wait 5;
    }
}

_id_16CB( var_0, var_1 )
{
    return var_0 + ( var_1 << 16 );
}

_id_1DC4( var_0 )
{
    return var_0 & 65535;
}

_id_1DC5( var_0 )
{
    return var_0 >> 16;
}

_id_296A()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    while ( level._id_2EEE.size < 3 )
        wait 1;

    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
        {
            var_1 = var_0[var_3];

            if ( !_func_0012( var_1 ) )
                continue;

            if ( var_1._id_0278 == "spectator" )
                continue;

            if ( !_func_00E5( var_1 ) )
                continue;

            var_2 = _func_00B9( level._id_2EEE, var_1._id_01A8 );

            if ( !var_2.size )
            {
                wait 0.05;
                continue;
            }

            if ( var_2.size < 2 )
            {
                wait 0.05;
                continue;
            }

            if ( var_2[1]._id_0278 != var_1._id_0278 )
                var_1 _id_0454::_id_21D3( "closertoenemies", 0.05 );

            wait 0.05;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}

_id_296B()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "survived_explosion", var_0 );

        if ( _func_0012( var_0 ) && _func_00F1( var_0 ) && self == var_0 )
            continue;

        _id_0454::_id_21D3( "explosionssurvived", 1 );
        wait 0.05;
    }
}

_id_2984()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "shield_blocked" );
        _id_0454::_id_21D3( "shieldblocks", 1 );
        wait 0.05;
    }
}

_id_2970()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "flash_hit" );
        _id_0454::_id_21D3( "fbhits", 1 );
        wait 0.05;
    }
}

_id_298D()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "stun_hit" );
        _id_0454::_id_21D3( "stunhits", 1 );
        wait 0.05;
    }
}

_id_298A()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        if ( self _meth_806A() == "crouch" )
            _id_0454::_id_21D3( "crouchtime", 500 );
        else if ( self _meth_806A() == "prone" )
            _id_0454::_id_21D3( "pronetime", 500 );

        wait 0.5;
    }
}
