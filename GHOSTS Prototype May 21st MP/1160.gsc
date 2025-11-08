
_id_21FD()
{
    level._id_2D69 = [];
    _id_046E::_id_21FD();
    _id_048D::_id_21FD();
    _id_0485::_id_21FD();
    _id_0489::_id_21FD();
    level thread _id_40BA();
    level thread _id_4139();
}

_id_228B()
{
    self._id_0CEA = [];
    self._id_0CEA["totalShots"] = self _meth_80B3( "totalShots" );
    self._id_0CEA["accuracy"] = self _meth_80B3( "accuracy" );
    self._id_0CEA["misses"] = self _meth_80B3( "misses" );
    self._id_0CEA["hits"] = self _meth_80B3( "hits" );
    self._id_0CEA["timePlayedAllies"] = self _meth_80B3( "timePlayedAllies" );
    self._id_0CEA["timePlayedOpfor"] = self _meth_80B3( "timePlayedOpfor" );
    self._id_0CEA["timePlayedOther"] = self _meth_80B3( "timePlayedOther" );
    self._id_0CEA["timePlayedTotal"] = self _meth_80B3( "timePlayedTotal" );
    self._id_0CE8 = [];
    self._id_0CE8["round"] = [];
    self._id_0CE8["round"]["timePlayed"] = self _meth_80B6( "round", "timePlayed" );
    self._id_0CE8["xpMultiplierTimePlayed"] = [];
    self._id_0CE8["xpMultiplierTimePlayed"][0] = self _meth_80B3( "xpMultiplierTimePlayed", 0 );
    self._id_0CE8["xpMultiplierTimePlayed"][1] = self _meth_80B3( "xpMultiplierTimePlayed", 1 );
    self._id_0CE8["xpMultiplierTimePlayed"][2] = self _meth_80B3( "xpMultiplierTimePlayed", 2 );
    self._id_0CE9["xpMaxMultiplierTimePlayed"] = [];
    self._id_0CE9["xpMaxMultiplierTimePlayed"][0] = self _meth_80B3( "xpMaxMultiplierTimePlayed", 0 );
    self._id_0CE9["xpMaxMultiplierTimePlayed"][1] = self _meth_80B3( "xpMaxMultiplierTimePlayed", 1 );
    self._id_0CE9["xpMaxMultiplierTimePlayed"][2] = self _meth_80B3( "xpMaxMultiplierTimePlayed", 2 );
    self._id_0CE8["challengeXPMultiplierTimePlayed"] = [];
    self._id_0CE8["challengeXPMultiplierTimePlayed"][0] = self _meth_80B3( "challengeXPMultiplierTimePlayed", 0 );
    self._id_0CE9["challengeXPMaxMultiplierTimePlayed"] = [];
    self._id_0CE9["challengeXPMaxMultiplierTimePlayed"][0] = self _meth_80B3( "challengeXPMaxMultiplierTimePlayed", 0 );
    self._id_0CE8["weaponXPMultiplierTimePlayed"] = [];
    self._id_0CE8["weaponXPMultiplierTimePlayed"][0] = self _meth_80B3( "weaponXPMultiplierTimePlayed", 0 );
    self._id_0CE9["weaponXPMaxMultiplierTimePlayed"] = [];
    self._id_0CE9["weaponXPMaxMultiplierTimePlayed"][0] = self _meth_80B3( "weaponXPMaxMultiplierTimePlayed", 0 );
    self._id_0CEA["prestigeDoubleXp"] = self _meth_80B3( "prestigeDoubleXp" );
    self._id_0CEA["prestigeDoubleXpTimePlayed"] = self _meth_80B3( "prestigeDoubleXpTimePlayed" );
    self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] = self _meth_80B3( "prestigeDoubleXpMaxTimePlayed" );
    self._id_0CEA["prestigeDoubleWeaponXp"] = self _meth_80B3( "prestigeDoubleWeaponXp" );
    self._id_0CEA["prestigeDoubleWeaponXpTimePlayed"] = self _meth_80B3( "prestigeDoubleWeaponXpTimePlayed" );
    self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] = self _meth_80B3( "prestigeDoubleWeaponXpMaxTimePlayed" );
}

_id_3BA7( var_0 )
{
    return self _meth_80B3( var_0 );
}

_id_3BB0( var_0, var_1 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    self _meth_80B8( var_0, var_1 );
}

_id_3B9D( var_0, var_1, var_2 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    if ( _func_0012( var_2 ) )
    {
        var_3 = self _meth_80B3( var_0, var_2 );
        self _meth_80B8( var_0, var_2, var_1 + var_3 );
    }
    else
    {
        var_3 = self _meth_80B3( var_0 );
        self _meth_80B8( var_0, var_1 + var_3 );
    }
}

_id_3BA9( var_0, var_1 )
{
    if ( var_0 == "round" )
        return self _meth_80B6( var_0, var_1 );
    else
        return self _meth_80B3( var_0, var_1 );
}

_id_3BB2( var_0, var_1, var_2 )
{
    if ( _func_01E9( self ) )
        return;

    if ( !_id_0454::_id_30C5() )
        return;

    if ( var_0 == "round" )
        self _meth_80BB( var_0, var_1, var_2 );
    else
        self _meth_80B8( var_0, var_1, var_2 );
}

_id_3BA0( var_0, var_1, var_2 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    var_3 = self _meth_80B3( var_0, var_1 );
    self _meth_80B8( var_0, var_1, var_3 + var_2 );
}

_id_3BAA( var_0, var_1 )
{
    return self._id_0CE8[var_0][var_1];
}

_id_3BB3( var_0, var_1, var_2 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    self._id_0CE8[var_0][var_1] = var_2;
}

_id_3BA1( var_0, var_1, var_2 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    var_3 = _id_3BAA( var_0, var_1 );
    _id_3BB3( var_0, var_1, var_3 + var_2 );
}

_id_3B9F( var_0, var_1, var_2 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    var_3 = _id_3BA8( var_0 ) + var_1;

    if ( var_3 > var_2 )
        var_3 = var_2;

    if ( var_3 < _id_3BA8( var_0 ) )
        var_3 = var_2;

    _id_3BB1( var_0, var_3 );
}

_id_3BA2( var_0, var_1, var_2, var_3 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    var_4 = _id_3BAA( var_0, var_1 ) + var_2;

    if ( var_4 > var_3 )
        var_4 = var_3;

    if ( var_4 < _id_3BAA( var_0, var_1 ) )
        var_4 = var_3;

    _id_3BB3( var_0, var_1, var_4 );
}

_id_3BA8( var_0 )
{
    return self._id_0CEA[var_0];
}

_id_3BB1( var_0, var_1 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    self._id_0CEA[var_0] = var_1;
}

_id_3B9E( var_0, var_1 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    var_2 = _id_3BA8( var_0 );
    _id_3BB1( var_0, var_2 + var_1 );
}

_id_40BA()
{
    wait 0.15;
    var_0 = 0;

    while ( !level._id_1ABD )
    {
        _id_047D::_id_43A9();
        var_0++;

        if ( var_0 >= level._id_2EEE.size )
            var_0 = 0;

        if ( _func_0012( level._id_2EEE[var_0] ) )
        {
            level._id_2EEE[var_0] _id_44CB();
            level._id_2EEE[var_0] _id_412F();
        }

        wait 2.0;
    }

    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 _id_44CB();
        var_2 _id_412F();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_44CB()
{
    var_0 = self._id_0CEA;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        self _meth_80B8( var_2, var_1 );
    }

    __asm_var_clear( 2 )
    var_3 = self._id_0CE8;

    for ( var_2 = _func_00B7( var_3 ); _func_0012( var_2 ); var_2 = _func_00B8( var_3, var_2 ) )
    {
        var_1 = var_3[var_2];
        var_4 = var_1;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( var_2 == "round" )
            {
                self _meth_80BB( var_2, var_6, var_5 );
                continue;
            }

            self _meth_80B8( var_2, var_6, var_5 );
        }

        __asm_var_clear( 2 )
    }

    __asm_var_clear( 3 )
}

_id_21DC( var_0, var_1, var_2 )
{
    if ( _id_0454::_id_2401( var_0 ) )
        return;

    if ( _id_0454::_id_30C5() )
    {
        var_3 = self _meth_80B3( "weaponStats", var_0, var_1 );
        self _meth_80B8( "weaponStats", var_0, var_1, var_3 + var_2 );
    }
}

_id_21DA( var_0, var_1, var_2 )
{
    if ( _id_0454::_id_30C5() )
    {
        var_3 = self _meth_80B3( "attachmentsStats", var_0, var_1 );
        self _meth_80B8( "attachmentsStats", var_0, var_1, var_3 + var_2 );
    }
}

_id_412F()
{
    if ( !_func_0012( self._id_3E60 ) )
        return;

    if ( self._id_3E60 == "" || self._id_3E60 == "none" )
        return;

    var_0 = self._id_3E60;

    if ( _id_0454::_id_2401( var_0 ) || _id_0454::_id_23C9( var_0 ) )
        return;

    var_1 = _func_0070( var_0, "_" );

    if ( var_1[0] == "iw5" || var_1[0] == "iw6" )
        var_1[0] = var_1[0] + "_" + var_1[1];

    if ( var_1[0] == "alt" )
    {
        var_2 = var_1;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_3 == "gl" || var_3 == "gp25" || var_3 == "m320" )
            {
                var_1[0] = "gl";
                break;
            }

            if ( var_3 == "shotgun" )
            {
                var_1[0] = "shotgun";
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_1[0] == "alt" )
            var_1[0] = var_1[1] + "_" + var_1[2];
    }

    if ( var_1[0] == "gl" || var_1[0] == "shotgun" )
    {
        if ( self._id_3E61 > 0 )
        {
            _id_21DA( var_1[0], "shots", self._id_3E61 );
            _id_044A::_id_26F5( var_1[0], "shots", self._id_3E61 );
        }

        if ( self._id_3E5F > 0 )
        {
            _id_21DA( var_1[0], "kills", self._id_3E5F );
            _id_044A::_id_26F5( var_1[0], "kills", self._id_3E5F );
        }

        if ( self._id_3E5E > 0 )
        {
            _id_21DA( var_1[0], "hits", self._id_3E5E );
            _id_044A::_id_26F5( var_1[0], "hits", self._id_3E5E );
        }

        if ( self._id_3E5D > 0 )
        {
            _id_21DA( var_1[0], "headShots", self._id_3E5D );
            _id_044A::_id_26F5( var_1[0], "headShots", self._id_3E5D );
        }

        if ( self._id_3E5C > 0 )
        {
            _id_21DA( var_1[0], "deaths", self._id_3E5C );
            _id_044A::_id_26F5( var_1[0], "deaths", self._id_3E5C );
        }

        self._id_3E60 = "none";
        self._id_3E61 = 0;
        self._id_3E5F = 0;
        self._id_3E5E = 0;
        self._id_3E5D = 0;
        self._id_3E5C = 0;
        return;
    }

    if ( !_id_0454::_id_23AA( var_1[0] ) && !_id_0454::_id_23AB( var_1[0] ) )
        return;

    if ( self._id_3E61 > 0 )
    {
        _id_21DC( var_1[0], "shots", self._id_3E61 );
        _id_044A::_id_2705( var_1[0], "shots", self._id_3E61 );
    }

    if ( self._id_3E5F > 0 )
    {
        _id_21DC( var_1[0], "kills", self._id_3E5F );
        _id_044A::_id_2705( var_1[0], "kills", self._id_3E5F );
    }

    if ( self._id_3E5E > 0 )
    {
        _id_21DC( var_1[0], "hits", self._id_3E5E );
        _id_044A::_id_2705( var_1[0], "hits", self._id_3E5E );
    }

    if ( self._id_3E5D > 0 )
    {
        _id_21DC( var_1[0], "headShots", self._id_3E5D );
        _id_044A::_id_2705( var_1[0], "headShots", self._id_3E5D );
    }

    if ( self._id_3E5C > 0 )
    {
        _id_21DC( var_1[0], "deaths", self._id_3E5C );
        _id_044A::_id_2705( var_1[0], "deaths", self._id_3E5C );
    }

    var_1 = _func_0070( var_0, "_" );

    if ( var_1[0] != "none" )
    {
        for ( var_5 = 0; var_5 < var_1.size; var_5++ )
        {
            if ( var_1[var_5] == "mp" || var_1[var_5] == "scope1" || var_1[var_5] == "scope2" || var_1[var_5] == "scope3" || var_1[var_5] == "scope4" || var_1[var_5] == "scope5" || var_1[var_5] == "scope6" || var_1[var_5] == "scope7" || var_1[var_5] == "scope8" || var_1[var_5] == "scope9" || var_1[var_5] == "scope10" )
                continue;

            if ( _func_006C( var_1[var_5], "camo" ) )
                continue;

            if ( _func_006C( var_1[var_5], "scope" ) && !_func_006C( var_1[var_5], "vz" ) )
                continue;

            if ( var_1[var_5] == "alt" )
            {
                var_5 += 2;
                continue;
            }

            if ( var_1[var_5] == "iw5" || var_1[var_5] == "iw6" )
            {
                var_5 += 1;
                continue;
            }

            var_1[var_5] = _id_0454::_id_41B4( var_1[var_5] );

            if ( var_1[var_5] == "gl" || var_1[var_5] == "shotgun" )
                continue;

            if ( var_5 == 0 && var_1[var_5] != "iw5" && var_1[var_5] != "iw6" && var_1[var_5] != "alt" )
                continue;

            if ( self._id_3E61 > 0 )
            {
                if ( var_1[var_5] != "tactical" )
                {
                    _id_21DA( var_1[var_5], "shots", self._id_3E61 );
                    _id_044A::_id_26F5( var_1[var_5], "shots", self._id_3E61 );
                }
            }

            if ( self._id_3E5F > 0 )
            {
                if ( var_1[var_5] != "tactical" )
                {
                    _id_21DA( var_1[var_5], "kills", self._id_3E5F );
                    _id_044A::_id_26F5( var_1[var_5], "kills", self._id_3E5F );
                }
            }

            if ( self._id_3E5E > 0 )
            {
                if ( var_1[var_5] != "tactical" )
                {
                    _id_21DA( var_1[var_5], "hits", self._id_3E5E );
                    _id_044A::_id_26F5( var_1[var_5], "hits", self._id_3E5E );
                }
            }

            if ( self._id_3E5D > 0 )
            {
                if ( var_1[var_5] != "tactical" )
                {
                    _id_21DA( var_1[var_5], "headShots", self._id_3E5D );
                    _id_044A::_id_26F5( var_1[var_5], "headShots", self._id_3E5D );
                }
            }

            if ( self._id_3E5C > 0 )
            {
                _id_21DA( var_1[var_5], "deaths", self._id_3E5C );
                _id_044A::_id_26F5( var_1[var_5], "deaths", self._id_3E5C );
            }
        }
    }

    self._id_3E60 = "none";
    self._id_3E61 = 0;
    self._id_3E5F = 0;
    self._id_3E5E = 0;
    self._id_3E5D = 0;
    self._id_3E5C = 0;
}

_id_4139()
{
    level waittill( "game_ended" );

    if ( !_id_0454::_id_27B1() )
        return;

    var_0 = 0;
    var_1 = 0;
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];
        var_5 += var_7._id_3E01["total"];
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_013C( "global_minutes", _func_0045( var_5 / 60 ) );

    if ( !_id_0454::_id_43DD() )
        return;

    wait 0.05;
    var_9 = level._id_2EEE;

    for ( var_10 = _func_00B7( var_9 ); _func_0012( var_10 ); var_10 = _func_00B8( var_9, var_10 ) )
    {
        var_7 = var_9[var_10];
        var_0 += var_7._id_0140;
        var_1 += var_7._id_0095;
        var_2 += var_7._id_0039;
        var_3 += var_7._id_2001;
        var_4 += var_7._id_3C5A;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    _func_013C( "global_kills", var_0 );
    _func_013C( "global_deaths", var_1 );
    _func_013C( "global_assists", var_2 );
    _func_013C( "global_headshots", var_3 );
    _func_013C( "global_suicides", var_4 );
    _func_013C( "global_games", 1 );
}
