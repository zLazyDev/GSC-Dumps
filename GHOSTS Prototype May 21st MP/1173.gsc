
_id_21FD()
{
    _id_22CA();
    level._id_3D7C = _func_001D( "scr_teambalance" );
    level._id_27CF = _func_001D( "sv_maxclients" );
    _id_370D();
    level._id_1A05 = [];

    if ( level._id_3D7E )
    {
        level thread _id_2C54();
        level thread _id_4116();
        wait 0.15;
        level thread _id_40FB();
    }
    else
    {
        level thread _id_2C3F();
        wait 0.15;
        level thread _id_40D3();
    }
}

_id_22CA()
{
    _func_0017( "g_TeamName_Allies", _id_1E2A( "allies" ) );
    _func_0017( "g_TeamIcon_Allies", _id_1E26( "allies" ) );
    _func_0017( "g_TeamIcon_MyAllies", _id_1E26( "allies" ) );
    _func_0017( "g_TeamIcon_EnemyAllies", _id_1E26( "allies" ) );
    var_0 = _id_1E19( "allies" );
    _func_0017( "g_ScoresColor_Allies", var_0[0] + " " + var_0[1] + " " + var_0[2] );
    _func_0017( "g_TeamName_Axis", _id_1E2A( "axis" ) );
    _func_0017( "g_TeamIcon_Axis", _id_1E26( "axis" ) );
    _func_0017( "g_TeamIcon_MyAxis", _id_1E26( "axis" ) );
    _func_0017( "g_TeamIcon_EnemyAxis", _id_1E26( "axis" ) );
    var_0 = _id_1E19( "axis" );
    _func_0017( "g_ScoresColor_Axis", var_0[0] + " " + var_0[1] + " " + var_0[2] );
    _func_0017( "g_ScoresColor_Spectator", ".25 .25 .25" );
    _func_0017( "g_ScoresColor_Free", ".76 .78 .10" );
    _func_0017( "g_teamTitleColor_MyTeam", ".6 .8 .6" );
    _func_0017( "g_teamTitleColor_EnemyTeam", "1 .45 .5" );
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C46();
        var_0 thread _id_2C45();
        var_0 thread _id_2C5C();
        var_0 thread _id_3E6B();
    }
}

_id_2C3F()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_3E59();
    }
}

_id_2C46()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_team" );
        _id_411B();
    }
}

_id_2C45()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_spectators" );
        self._id_01BC["teamTime"] = undefined;
    }
}

_id_3E6B()
{
    self endon( "disconnect" );
    self._id_3E01["allies"] = 0;
    self._id_3E01["axis"] = 0;
    self._id_3E01["free"] = 0;
    self._id_3E01["other"] = 0;
    self._id_3E01["total"] = 0;
    _id_0454::_id_1AC4( "prematch_done" );

    for (;;)
    {
        if ( game["state"] == "playing" )
        {
            if ( self._id_0202 == "allies" )
            {
                self._id_3E01["allies"]++;
                self._id_3E01["total"]++;
            }
            else if ( self._id_0202 == "axis" )
            {
                self._id_3E01["axis"]++;
                self._id_3E01["total"]++;
            }
            else if ( self._id_0202 == "spectator" )
                self._id_3E01["other"]++;
        }

        wait 1.0;
    }
}

_id_40FB()
{
    if ( !level._id_30C3 )
        return;

    level endon( "game_ended" );

    for (;;)
    {
        _id_047D::_id_43A9();
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            var_1 _id_40F6();
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 1.0;
    }
}

_id_40F6()
{
    if ( _func_0161( self ) )
        return;

    if ( !_id_0454::_id_30C5() )
        return;

    if ( self._id_3E01["allies"] )
    {
        _id_0488::_id_3B9E( "timePlayedAllies", self._id_3E01["allies"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["allies"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["allies"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3BA2( "challengeXPMultiplierTimePlayed", 0, self._id_3E01["allies"], self._id_0CE9["challengeXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3BA2( "weaponXPMultiplierTimePlayed", 0, self._id_3E01["allies"], self._id_0CE9["weaponXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["allies"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["allies"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( self._id_3E01["axis"] )
    {
        _id_0488::_id_3B9E( "timePlayedOpfor", self._id_3E01["axis"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["axis"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["axis"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3BA2( "challengeXPMultiplierTimePlayed", 0, self._id_3E01["axis"], self._id_0CE9["challengeXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3BA2( "weaponXPMultiplierTimePlayed", 0, self._id_3E01["axis"], self._id_0CE9["weaponXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["axis"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["axis"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( self._id_3E01["other"] )
    {
        _id_0488::_id_3B9E( "timePlayedOther", self._id_3E01["other"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["other"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["other"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3BA2( "challengeXPMultiplierTimePlayed", 0, self._id_3E01["other"], self._id_0CE9["challengeXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3BA2( "weaponXPMultiplierTimePlayed", 0, self._id_3E01["other"], self._id_0CE9["weaponXPMaxMultiplierTimePlayed"][0] );
        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["other"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["other"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( game["state"] == "postgame" )
        return;

    self._id_3E01["allies"] = 0;
    self._id_3E01["axis"] = 0;
    self._id_3E01["other"] = 0;
}

_id_411B()
{
    if ( game["state"] != "playing" )
        return;

    self._id_01BC["teamTime"] = _func_0020();
}

_id_4117()
{
    for (;;)
    {
        var_0 = _func_001D( "scr_teambalance" );

        if ( level._id_3D7C != var_0 )
            level._id_3D7C = _func_001D( "scr_teambalance" );

        wait 1;
    }
}

_id_4116()
{
    level._id_3D87 = level._id_27CF / 2;
    level thread _id_4117();
    wait 0.15;

    if ( level._id_3D7C && _id_0454::_id_2439() )
    {
        if ( _func_0012( game["BalanceTeamsNextRound"] ) )
            _func_00DD( &"MP_AUTOBALANCE_NEXT_ROUND" );

        level waittill( "restarting" );

        if ( _func_0012( game["BalanceTeamsNextRound"] ) )
        {
            level _id_0A60();
            game["BalanceTeamsNextRound"] = undefined;
        }
        else if ( !_id_1E18() )
            game["BalanceTeamsNextRound"] = 1;
    }
    else
    {
        level endon( "game_ended" );

        for (;;)
        {
            if ( level._id_3D7C )
            {
                if ( !_id_1E18() )
                {
                    _func_00DD( &"MP_AUTOBALANCE_SECONDS", 15 );
                    wait 15.0;

                    if ( !_id_1E18() )
                        level _id_0A60();
                }

                wait 59.0;
            }

            wait 1.0;
        }
    }
}

_id_1E18()
{
    level._id_0278["allies"] = 0;
    level._id_0278["axis"] = 0;
    var_0 = level._id_2EEE;

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( _func_0012( var_0[var_1]._id_01BC["team"] ) && var_0[var_1]._id_01BC["team"] == "allies" )
        {
            level._id_0278["allies"]++;
            continue;
        }

        if ( _func_0012( var_0[var_1]._id_01BC["team"] ) && var_0[var_1]._id_01BC["team"] == "axis" )
            level._id_0278["axis"]++;
    }

    if ( level._id_0278["allies"] > level._id_0278["axis"] + level._id_3D7C || level._id_0278["axis"] > level._id_0278["allies"] + level._id_3D7C )
        return 0;
    else
        return 1;
}

_id_0A60()
{
    _func_00DD( game["strings"]["autobalance"] );
    var_0 = [];
    var_1 = [];
    var_2 = level._id_2EEE;

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        if ( !_func_0012( var_2[var_3]._id_01BC["teamTime"] ) )
            continue;

        if ( _func_0012( var_2[var_3]._id_01BC["team"] ) && var_2[var_3]._id_01BC["team"] == "allies" )
        {
            var_0[var_0.size] = var_2[var_3];
            continue;
        }

        if ( _func_0012( var_2[var_3]._id_01BC["team"] ) && var_2[var_3]._id_01BC["team"] == "axis" )
            var_1[var_1.size] = var_2[var_3];
    }

    var_4 = undefined;

    while ( var_0.size > var_1.size + 1 || var_1.size > var_0.size + 1 )
    {
        if ( var_0.size > var_1.size + 1 )
        {
            for ( var_5 = 0; var_5 < var_0.size; var_5++ )
            {
                if ( _func_0012( var_0[var_5]._id_152F ) )
                    continue;

                if ( !_func_0012( var_4 ) )
                {
                    var_4 = var_0[var_5];
                    continue;
                }

                if ( var_0[var_5]._id_01BC["teamTime"] > var_4._id_01BC["teamTime"] )
                    var_4 = var_0[var_5];
            }

            var_4 [[ level._id_2C6E ]]( "axis" );
        }
        else if ( var_1.size > var_0.size + 1 )
        {
            for ( var_5 = 0; var_5 < var_1.size; var_5++ )
            {
                if ( _func_0012( var_1[var_5]._id_152F ) )
                    continue;

                if ( !_func_0012( var_4 ) )
                {
                    var_4 = var_1[var_5];
                    continue;
                }

                if ( var_1[var_5]._id_01BC["teamTime"] > var_4._id_01BC["teamTime"] )
                    var_4 = var_1[var_5];
            }

            var_4 [[ level._id_2C6E ]]( "allies" );
        }

        var_4 = undefined;
        var_0 = [];
        var_1 = [];
        var_2 = level._id_2EEE;

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        {
            if ( _func_0012( var_2[var_3]._id_01BC["team"] ) && var_2[var_3]._id_01BC["team"] == "allies" )
            {
                var_0[var_0.size] = var_2[var_3];
                continue;
            }

            if ( _func_0012( var_2[var_3]._id_01BC["team"] ) && var_2[var_3]._id_01BC["team"] == "axis" )
                var_1[var_1.size] = var_2[var_3];
        }
    }
}

_id_370D()
{
    _id_3748();
    game["allies_model"]["JUGGERNAUT"] = _id_03B9::_id_275E;
    game["axis_model"]["JUGGERNAUT"] = _id_03DD::_id_275E;
    game["allies_model"]["JUGGERNAUT_MANIAC"] = _id_04B5::_id_36D8;
    game["axis_model"]["JUGGERNAUT_MANIAC"] = _id_04B5::_id_36D8;
}

_id_2EE8( var_0, var_1 )
{

}

_id_1036()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
        var_0[level._id_3D88[var_1]] = 0;

    for ( var_1 = 0; var_1 < level._id_2EEE.size; var_1++ )
    {
        if ( level._id_2EEE[var_1] == self )
            continue;

        if ( level._id_2EEE[var_1]._id_01BC["team"] == "spectator" )
            continue;

        if ( _func_0012( level._id_2EEE[var_1]._id_01BC["team"] ) )
            var_0[level._id_2EEE[var_1]._id_01BC["team"]]++;
    }

    return var_0;
}

_id_06BA( var_0, var_1 )
{
    level._id_1FFF[var_0][level._id_1FFF[var_0].size] = var_1;
}

_id_06B9( var_0, var_1, var_2 )
{
    level._id_0B4B[var_0][level._id_0B4B[var_0].size] = var_1;
    level._id_0F66[var_0][level._id_0F66[var_0].size] = var_2;
}

_id_3748()
{
    if ( !_func_0012( level._id_1FFF ) )
    {
        level._id_1FFF = [];
        level._id_1FFF["allies"] = [];
        level._id_1FFF["axis"] = [];
        _id_06BA( "allies", "head_mp_test_military_head_a" );
        _id_06BA( "allies", "head_mp_test_military_head_aa" );
        _id_06BA( "allies", "head_mp_test_military_head_k" );
        _id_06BA( "allies", "head_mp_test_military_head_ka" );
        _id_06BA( "allies", "head_mp_test_military_head_l" );
        _id_06BA( "allies", "head_mp_test_military_head_la" );
        _id_06BA( "allies", "head_mp_test_military_head_s" );
        _id_06BA( "axis", "head_mp_test_pmc_head_a" );
        _id_06BA( "axis", "head_mp_test_pmc_head_aa" );
        _id_06BA( "axis", "head_mp_test_pmc_head_k" );
        _id_06BA( "axis", "head_mp_test_pmc_head_ka" );
        _id_06BA( "axis", "head_mp_test_pmc_head_l" );
        _id_06BA( "axis", "head_mp_test_pmc_head_la" );
        _id_06BA( "axis", "head_mp_test_pmc_head_s" );
    }

    if ( !_func_0012( level._id_0B4B ) )
    {
        level._id_0B4B = [];
        level._id_0B4B["allies"] = [];
        level._id_0B4B["axis"] = [];
        level._id_0F66 = [];
        level._id_0F66["allies"] = [];
        level._id_0F66["axis"] = [];
        _id_06B9( "allies", "body_mp_test_military_assault_a_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_assault_d_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_lmg_a_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_lmg_d_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_shotgun_a_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_shotgun_d_urban", "vestlight" );
        _id_06B9( "allies", "body_mp_test_military_smg_a_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_assault_a_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_assault_d_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_lmg_a_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_lmg_d_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_shotgun_a_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_shotgun_d_urban", "vestlight" );
        _id_06B9( "axis", "body_mp_test_pmc_smg_a_urban", "vestlight" );
    }

    if ( !_func_0012( level._id_4296 ) )
    {
        level._id_4296 = [];
        level._id_4296["allies"] = [];
        level._id_4296["axis"] = [];
        level._id_4296["allies"][level._id_4296["allies"].size] = "viewhands_delta";
        level._id_4296["axis"][level._id_4296["axis"].size] = "viewhands_pmc";
    }

    if ( !_func_0012( level._id_42E0 ) )
    {
        level._id_42E0 = [];
        level._id_42E0["allies"] = [];
        level._id_42E0["axis"] = [];
        level._id_42E0["allies"][level._id_42E0["allies"].size] = "delta";
        level._id_42E0["axis"][level._id_42E0["axis"].size] = "russian";
    }
}

_id_2EE9()
{
    var_0 = self._id_0278;
    var_1 = self _meth_807B();
    var_2 = var_1 % level._id_1FFF[var_0].size;
    var_3 = var_1 % level._id_0B4B[var_0].size;
    var_4 = level._id_0B4B[var_0][var_3];
    self _meth_802C( var_4 );
    self _meth_83A1( level._id_0F66[var_0][var_3] );
    self _meth_8000( level._id_1FFF[var_0][var_2], "", 1 );
    self._id_1FFE = level._id_1FFF[var_0][var_2];
    self _meth_810C( level._id_4296[var_0][0] );
    self._id_42DD = level._id_42E0[var_0][0];

    if ( _func_01E8( self ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["setup_appearance"] ) )
        self [[ level._id_0BDE["setup_appearance"] ]]( var_3, var_2 );

    if ( _id_0454::_id_23F6() )
    {
        if ( _func_0012( self._id_23F9 ) && self._id_23F9 )
            [[ game[var_0 + "_model"]["JUGGERNAUT_MANIAC"] ]]();
        else
            [[ game[var_0 + "_model"]["JUGGERNAUT"] ]]();
    }
}

_id_3E59()
{
    self endon( "disconnect" );
    self._id_3E01["allies"] = 0;
    self._id_3E01["axis"] = 0;
    self._id_3E01["other"] = 0;
    self._id_3E01["total"] = 0;

    for (;;)
    {
        if ( game["state"] == "playing" )
        {
            if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "allies" && self._id_0202 != "spectator" )
            {
                self._id_3E01["allies"]++;
                self._id_3E01["total"]++;
            }
            else if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "axis" && self._id_0202 != "spectator" )
            {
                self._id_3E01["axis"]++;
                self._id_3E01["total"]++;
            }
            else
                self._id_3E01["other"]++;
        }

        wait 1.0;
    }
}

_id_40D3()
{
    if ( !level._id_30C3 )
        return;

    var_0 = 0;

    for (;;)
    {
        var_0++;

        if ( var_0 >= level._id_2EEE.size )
            var_0 = 0;

        if ( _func_0012( level._id_2EEE[var_0] ) )
            level._id_2EEE[var_0] _id_40D2();

        wait 1.0;
    }
}

_id_40D2()
{
    if ( !_id_0454::_id_30C5() )
        return;

    if ( _func_0161( self ) )
        return;

    if ( self._id_3E01["allies"] )
    {
        _id_0488::_id_3B9E( "timePlayedAllies", self._id_3E01["allies"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["allies"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["allies"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["allies"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["allies"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["allies"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( self._id_3E01["axis"] )
    {
        _id_0488::_id_3B9E( "timePlayedOpfor", self._id_3E01["axis"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["axis"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["axis"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["axis"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["axis"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["axis"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( self._id_3E01["other"] )
    {
        _id_0488::_id_3B9E( "timePlayedOther", self._id_3E01["other"] );
        _id_0488::_id_3B9E( "timePlayedTotal", self._id_3E01["other"] );
        _id_0488::_id_3BA1( "round", "timePlayed", self._id_3E01["other"] );

        if ( !self._id_2F9E )
        {
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 0, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][0] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 1, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][1] );
            _id_0488::_id_3BA2( "xpMultiplierTimePlayed", 2, self._id_3E01["other"], self._id_0CE9["xpMaxMultiplierTimePlayed"][2] );
        }

        _id_0488::_id_3B9F( "prestigeDoubleXpTimePlayed", self._id_3E01["other"], self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] );
        _id_0488::_id_3B9F( "prestigeDoubleWeaponXpTimePlayed", self._id_3E01["other"], self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] );
    }

    if ( game["state"] == "postgame" )
        return;

    self._id_3E01["allies"] = 0;
    self._id_3E01["axis"] = 0;
    self._id_3E01["other"] = 0;
}

_id_1CF6( var_0 )
{
    if ( _id_0454::is_aliens() )
        return 1;

    var_1 = 0;
    var_2 = 0;
    var_3 = level._id_2EEE;

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        var_5 = var_3[var_4];

        if ( _func_0012( var_5._id_01BC["team"] ) && var_5._id_01BC["team"] == var_0 )
        {
            var_1++;

            if ( _func_01E8( var_5 ) )
                var_2++;
        }
    }

    if ( var_1 < level._id_3D87 )
        return 1;
    else if ( var_2 > 0 )
        return 1;
    else
        return 0;
}

_id_2C5C()
{
    level endon( "game_ended" );

    for (;;)
        self waittill( "spawned_player" );
}

_id_29FC( var_0 )
{
    return _func_00BC( "mp/MTTable.csv", 0, var_0, 1 );
}

_id_29FB( var_0 )
{
    return _func_00BA( "mp/MTTable.csv", 0, var_0, 2 );
}

_id_29FA( var_0 )
{
    return _func_00BA( "mp/MTTable.csv", 0, var_0, 3 );
}

_id_1E29( var_0 )
{
    return _func_00BC( "mp/factionTable.csv", 0, game[var_0], 1 );
}

_id_1E2A( var_0 )
{
    return _func_00BC( "mp/factionTable.csv", 0, game[var_0], 2 );
}

_id_1E23( var_0 )
{
    return _func_00BC( "mp/factionTable.csv", 0, game[var_0], 4 );
}

_id_1E1D( var_0 )
{
    return _func_00BC( "mp/factionTable.csv", 0, game[var_0], 3 );
}

_id_1E26( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 5 );
}

_id_1E25( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 6 );
}

_id_1E24( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 17 );
}

_id_1E2E( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 7 );
}

_id_1E2C( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 8 );
}

_id_1E2F( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 9 );
}

_id_1E22( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 10 );
}

_id_1E1E( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 11 );
}

_id_1E21( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 12 );
}

_id_1E20( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 13 );
}

_id_1E19( var_0 )
{
    return ( _id_0454::_id_3C36( _func_00BA( "mp/factionTable.csv", 0, game[var_0], 14 ) ), _id_0454::_id_3C36( _func_00BA( "mp/factionTable.csv", 0, game[var_0], 15 ) ), _id_0454::_id_3C36( _func_00BA( "mp/factionTable.csv", 0, game[var_0], 16 ) ) );
}

_id_1E1A( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 18 );
}

_id_1E1B( var_0 )
{
    return _func_00BA( "mp/factionTable.csv", 0, game[var_0], 19 );
}
