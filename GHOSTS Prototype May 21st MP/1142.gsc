
_id_2C3E( var_0 )
{
    if ( _func_0012( level._id_19F4 ) )
        return;

    level endon( "abort_forfeit" );
    level thread _id_19F5();
    level._id_19F4 = 1;

    if ( !level._id_3D7E && level._id_2EEE.size > 1 )
        wait 10;

    level._id_19F3 = 0;
    var_1 = 20.0;
    _id_27AF( var_1 );
    var_2 = &"";

    if ( !_func_0012( var_0 ) )
    {
        level._id_18BD = "none";
        var_2 = game["strings"]["players_forfeited"];
        var_3 = level._id_2EEE[0];
    }
    else if ( var_0 == "axis" )
    {
        level._id_18BD = "axis";
        var_2 = game["strings"]["allies_forfeited"];
        var_3 = "axis";
    }
    else if ( var_0 == "allies" )
    {
        level._id_18BD = "allies";
        var_2 = game["strings"]["axis_forfeited"];
        var_3 = "allies";
    }
    else if ( level._id_2A31 && _func_006C( var_0, "team_" ) )
        var_3 = var_0;
    else
    {
        level._id_18BD = "none";
        var_3 = "tie";
    }

    level._id_19E1 = 1;

    if ( _func_00F1( var_3 ) )
        _func_00DE( "forfeit, win: " + var_3 _meth_80D1() + "(" + var_3._id_0186 + ")" );
    else
        _func_00DE( "forfeit, win: " + var_3 + ", allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );

    thread _id_16F0( var_3, var_2 );
}

_id_19F5()
{
    level endon( "game_ended" );
    level waittill( "abort_forfeit" );
    level._id_19F3 = 1;

    if ( _func_0012( level._id_27AF ) )
        level._id_27AF _id_0480::_id_1382();

    if ( _func_0012( level._id_27AE ) )
        level._id_27AE _id_0480::_id_1382();
}

_id_27B0( var_0, var_1 )
{
    waittillframeend;
    level endon( "match_forfeit_timer_beginning" );

    while ( var_0 > 0 && !level._id_1ABD && !level._id_19F3 && !level._id_21FB )
    {
        var_1 thread _id_047E::_id_19C8( level );
        wait( var_1._id_21F9 * 0.05 );
        var_1 _meth_82B8( var_0 );
        var_0--;
        wait( 1 - var_1._id_21F9 * 0.05 );
    }
}

_id_27AF( var_0 )
{
    level notify( "match_forfeit_timer_beginning" );
    var_1 = _id_0480::_id_112D( "objective", 1.5 );
    var_1 _id_0480::_id_3713( "CENTER", "CENTER", 0, -40 );
    var_1._id_020F = 1001;
    var_1 _meth_82AB( game["strings"]["opponent_forfeiting_in"] );
    var_1._id_00E2 = 0;
    var_1._id_0111 = 1;
    var_2 = _id_0480::_id_112D( "hudbig", 1 );
    var_2 _id_0480::_id_3713( "CENTER", "CENTER", 0, 0 );
    var_2._id_020F = 1001;
    var_2._id_0067 = ( 1, 1, 0 );
    var_2._id_00E2 = 0;
    var_2._id_0111 = 1;
    var_2 _id_047E::_id_19C9();
    var_3 = _func_0045( var_0 );
    level._id_27AF = var_2;
    level._id_27AE = var_1;
    _id_27B0( var_3, var_2 );
    var_2 _id_0480::_id_1382();
    var_1 _id_0480::_id_1382();
}

_id_12C0( var_0 )
{
    level._id_18BD = "none";

    if ( var_0 == "allies" )
    {
        _func_00DC( game["strings"]["allies_eliminated"] );
        _func_00DE( "team eliminated, win: opfor, allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
        level._id_18BD = "axis";
        thread _id_16F0( "axis", game["strings"]["allies_eliminated"] );
    }
    else if ( var_0 == "axis" )
    {
        _func_00DC( game["strings"]["axis_eliminated"] );
        _func_00DE( "team eliminated, win: allies, allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
        level._id_18BD = "allies";
        thread _id_16F0( "allies", game["strings"]["axis_eliminated"] );
    }
    else
    {
        _func_00DE( "tie, allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
        level._id_18BD = "none";

        if ( level._id_3D7E )
            thread _id_16F0( "tie", game["strings"]["tie"] );
        else
            thread _id_16F0( undefined, game["strings"]["tie"] );
    }
}

_id_12C2( var_0 )
{
    if ( level._id_3D7E )
    {
        var_1 = _id_0454::_id_1D1C( var_0 );
        var_1 thread _id_1EA1();
    }
    else
    {
        var_1 = _id_0454::_id_1D1C();
        _func_00DE( "last one alive, win: " + var_1._id_0186 );
        level._id_18BD = "none";
        thread _id_16F0( var_1, &"MP_ENEMIES_ELIMINATED" );
    }

    return 1;
}

_id_12C3()
{
    var_0 = undefined;
    level._id_18BD = "none";

    if ( level._id_3D7E )
    {
        if ( game["teamScores"]["allies"] == game["teamScores"]["axis"] )
            var_0 = "tie";
        else if ( game["teamScores"]["axis"] > game["teamScores"]["allies"] )
        {
            level._id_18BD = "axis";
            var_0 = "axis";
        }
        else
        {
            level._id_18BD = "allies";
            var_0 = "allies";
        }

        _func_00DE( "time limit, win: " + var_0 + ", allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
    }
    else
    {
        var_0 = _id_0478::_id_1CE1();

        if ( _func_0012( var_0 ) )
            _func_00DE( "time limit, win: " + var_0._id_0186 );
        else
            _func_00DE( "time limit, tie" );
    }

    thread _id_16F0( var_0, game["strings"]["time_limit_reached"] );
}

_id_12C1()
{
    var_0 = undefined;
    level._id_18BD = "none";
    thread _id_16F0( "halftime", game["strings"]["time_limit_reached"] );
}

_id_19E5()
{
    if ( level._id_2113 || level._id_19E1 )
        return;

    var_0 = undefined;
    level._id_18BD = "none";

    if ( level._id_3D7E )
    {
        if ( game["teamScores"]["allies"] == game["teamScores"]["axis"] )
            var_0 = "tie";
        else if ( game["teamScores"]["axis"] > game["teamScores"]["allies"] )
        {
            level._id_18BD = "axis";
            var_0 = "axis";
        }
        else
        {
            level._id_18BD = "allies";
            var_0 = "allies";
        }

        _func_00DE( "host ended game, win: " + var_0 + ", allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
    }
    else
    {
        var_0 = _id_0478::_id_1CE1();

        if ( _func_0012( var_0 ) )
            _func_00DE( "host ended game, win: " + var_0._id_0186 );
        else
            _func_00DE( "host ended game, tie" );
    }

    level._id_19E1 = 1;
    level._id_2113 = 1;

    if ( level._id_3AB2 )
        var_1 = &"MP_ENDED_GAME";
    else
        var_1 = &"MP_HOST_ENDED_GAME";

    thread _id_16F0( var_0, var_1 );
}

_id_2C63()
{
    var_0 = game["strings"]["score_limit_reached"];
    var_1 = undefined;
    level._id_18BD = "none";

    if ( level._id_2A31 )
    {
        var_1 = _id_0478::_id_1E69();

        if ( var_1 == "none" )
            var_1 = "tie";
    }
    else if ( level._id_3D7E )
    {
        if ( game["teamScores"]["allies"] == game["teamScores"]["axis"] )
            var_1 = "tie";
        else if ( game["teamScores"]["axis"] > game["teamScores"]["allies"] )
        {
            var_1 = "axis";
            level._id_18BD = "axis";
        }
        else
        {
            var_1 = "allies";
            level._id_18BD = "allies";
        }

        _func_00DE( "scorelimit, win: " + var_1 + ", allies: " + game["teamScores"]["allies"] + ", opfor: " + game["teamScores"]["axis"] );
    }
    else
    {
        var_1 = _id_0478::_id_1CE1();

        if ( _func_0012( var_1 ) )
            _func_00DE( "scorelimit, win: " + var_1._id_0186 );
        else
            _func_00DE( "scorelimit, tie" );
    }

    thread _id_16F0( var_1, var_0 );
    return 1;
}

_id_40D6()
{
    if ( _id_0454::_id_27B1() && !level._id_21FB && ( !_func_0012( level._id_145B ) || !level._id_145B ) )
    {
        if ( level._id_2A31 )
        {
            var_0 = 0;
            var_1 = 0;

            for ( var_2 = 0; var_2 < level._id_3D88.size; var_2++ )
            {
                var_0 += level._id_3D80[level._id_3D88[var_2]];

                if ( level._id_3D80[level._id_3D88[var_2]] )
                    var_1 += 1;
            }

            for ( var_2 = 0; var_2 < level._id_3D88.size; var_2++ )
            {
                if ( var_0 == level._id_3D80[level._id_3D88[var_2]] && game["state"] == "playing" )
                {
                    thread _id_2C3E( level._id_3D88[var_2] );
                    return;
                }
            }

            if ( var_1 > 1 )
            {
                level._id_19F4 = undefined;
                level notify( "abort_forfeit" );
            }
        }
        else if ( level._id_3D7E )
        {
            if ( level._id_3D80["allies"] < 1 && level._id_3D80["axis"] > 0 && game["state"] == "playing" )
            {
                thread _id_2C3E( "axis" );
                return;
            }

            if ( level._id_3D80["axis"] < 1 && level._id_3D80["allies"] > 0 && game["state"] == "playing" )
            {
                thread _id_2C3E( "allies" );
                return;
            }

            if ( level._id_3D80["axis"] > 0 && level._id_3D80["allies"] > 0 )
            {
                level._id_19F4 = undefined;
                level notify( "abort_forfeit" );
            }
        }
        else
        {
            if ( level._id_3D80["allies"] + level._id_3D80["axis"] == 1 && level._id_27EB > 1 )
            {
                thread _id_2C3E();
                return;
            }

            if ( level._id_3D80["axis"] + level._id_3D80["allies"] > 1 )
            {
                level._id_19F4 = undefined;
                level notify( "abort_forfeit" );
            }
        }
    }

    if ( !_id_0454::_id_1CD2() && ( !_func_0012( level._id_1466 ) || !level._id_1466 ) )
        return;

    if ( !_id_0454::_id_1AC5() )
        return;

    if ( level._id_21FB )
        return;

    if ( level._id_2A31 )
        return;

    if ( level._id_3D7E )
    {
        var_3["allies"] = level._id_26B4["allies"];
        var_3["axis"] = level._id_26B4["axis"];

        if ( _func_0012( level._id_1466 ) && level._id_1466 )
        {
            var_3["allies"] = 0;
            var_3["axis"] = 0;
        }

        if ( !level._id_07B1["allies"] && !level._id_07B1["axis"] && !var_3["allies"] && !var_3["axis"] )
            return [[ level._id_2C11 ]]( "all" );

        if ( !level._id_07B1["allies"] && !var_3["allies"] )
            return [[ level._id_2C11 ]]( "allies" );

        if ( !level._id_07B1["axis"] && !var_3["axis"] )
            return [[ level._id_2C11 ]]( "axis" );

        if ( level._id_07B1["allies"] == 1 && !var_3["allies"] )
        {
            if ( !_func_0012( level._id_2C1F["allies"] ) )
            {
                level._id_2C1F["allies"] = _func_0020();
                return [[ level._id_2C4F ]]( "allies" );
            }
        }

        if ( level._id_07B1["axis"] == 1 && !var_3["axis"] )
        {
            if ( !_func_0012( level._id_2C1F["axis"] ) )
            {
                level._id_2C1F["axis"] = _func_0020();
                return [[ level._id_2C4F ]]( "axis" );
                return;
            }

            return;
        }
    }
    else
    {
        if ( !level._id_07B1["allies"] && !level._id_07B1["axis"] && ( !level._id_26B4["allies"] && !level._id_26B4["axis"] ) )
            return [[ level._id_2C11 ]]( "all" );

        var_4 = _id_0454::_id_1DA2();

        if ( var_4.size == 1 )
            return [[ level._id_2C4F ]]( "all" );
    }
}

_id_43A7()
{
    if ( !_func_0012( level._id_18BD ) )
        return 0;

    level waittill( "final_killcam_done" );
    return 1;
}

_id_3DFA( var_0 )
{
    _func_0132( _func_0020() + _func_0045( var_0 * 1000 ) );
    var_1 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_1 _meth_82E8();

    if ( var_0 >= 10.0 )
        wait( var_0 - 10.0 );

    for (;;)
    {
        var_1 _meth_82D3( "ui_mp_timer_countdown" );
        wait 1.0;
    }
}

_id_4334( var_0 )
{
    var_1 = _func_0020() + var_0 * 1000 - 200;

    if ( level._id_3D7E )
    {
        while ( ( !level._id_1FEE["axis"] || !level._id_1FEE["allies"] ) && _func_0020() < var_1 )
            wait 0.05;
    }
    else
    {
        while ( level._id_27EB < 2 && _func_0020() < var_1 )
            wait 0.05;
    }
}

_id_2F96()
{
    level endon( "game_ended" );

    if ( level._id_2F96 > 0 )
    {
        if ( level._id_0FEF )
        {
            thread _id_27B9( "match_starting_in", level._id_2F96 );
            wait( level._id_2F96 );
        }
        else
            _id_27BB();
    }
    else
        _id_27BC();

    for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
    {
        level._id_2EEE[var_0] _id_0454::_id_1A08( 0 );
        level._id_2EEE[var_0] _meth_8114();

        if ( !_func_0012( level._id_2EEE[var_0]._id_01BC["team"] ) )
            continue;

        var_1 = _id_0454::_id_1D68( level._id_2EEE[var_0]._id_01BC["team"] );

        if ( !_func_0012( var_1 ) || !level._id_2EEE[var_0]._id_1FEE )
            continue;

        level._id_2EEE[var_0] _meth_8132( "scr_objectiveText", var_1 );
        level._id_2EEE[var_0] thread _id_047F::_id_20FA( var_1 );
    }

    if ( game["state"] != "playing" )
        return;
}

_id_1EF6()
{
    level endon( "game_ended" );

    while ( level._id_21FB > 0 )
    {
        wait 1.0;
        level._id_21FB--;
    }

    level notify( "grace_period_ending" );
    wait 0.05;
    _id_0454::_id_1AC3( "graceperiod_done" );
    level._id_21FB = 0;

    if ( game["state"] != "playing" )
        return;

    if ( _id_0454::_id_1CD2() )
    {
        var_0 = level._id_2EEE;

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        {
            var_2 = var_0[var_1];

            if ( !var_2._id_1FEE && var_2._id_0202 != "spectator" && !_func_00E5( var_2 ) )
                var_2._id_0221 = "hud_status_dead";
        }
    }

    level thread _id_40D6();
}

_id_36CC( var_0, var_1 )
{
    var_0._id_1FDD = var_1;
    var_2 = !_func_0012( var_0._id_1FDC ) || !var_0._id_1FDC;

    if ( var_2 && var_1 )
    {
        var_0._id_1FDC = 1;
        _id_40E1( var_0 );
    }
}

_id_4133( var_0 )
{
    if ( !var_0 _id_0454::_id_30C5() )
        return;

    if ( !_func_0012( var_0._id_1FDC ) || !var_0._id_1FDC )
        return;

    var_0 _id_0488::_id_3B9D( "losses", -1 );
    var_0 _id_0488::_id_3B9D( "wins", 1 );
    var_0 _id_0454::_id_40F2( "winLossRatio", "wins", "losses" );
    var_0 _id_0488::_id_3B9D( "currentWinStreak", 1 );
    var_1 = var_0 _id_0488::_id_3BA7( "currentWinStreak" );

    if ( var_1 > var_0 _id_0488::_id_3BA7( "winStreak" ) )
        var_0 _id_0488::_id_3BB0( "winStreak", var_1 );

    var_0 _id_0488::_id_3BB2( "round", "win", 1 );
    var_0 _id_0488::_id_3BB2( "round", "loss", 0 );
}

_id_40E1( var_0 )
{
    if ( !var_0 _id_0454::_id_30C5() )
        return;

    if ( !_func_0012( var_0._id_1FDC ) || !var_0._id_1FDC )
        return;

    var_0 _id_0488::_id_3B9D( "losses", 1 );
    var_0 _id_0454::_id_40F2( "winLossRatio", "wins", "losses" );
    var_0 _id_0488::_id_3BB2( "round", "loss", 1 );
}

_id_411E( var_0 )
{
    if ( !var_0 _id_0454::_id_30C5() )
        return;

    if ( !_func_0012( var_0._id_1FDC ) || !var_0._id_1FDC )
        return;

    var_0 _id_0488::_id_3B9D( "losses", -1 );
    var_0 _id_0488::_id_3B9D( "ties", 1 );
    var_0 _id_0454::_id_40F2( "winLossRatio", "wins", "losses" );
    var_0 _id_0488::_id_3BB0( "currentWinStreak", 0 );
}

_id_4132( var_0 )
{
    if ( _id_0454::_id_2FEA() )
        return;

    if ( !_id_0454::_id_43DD() )
        return;

    var_1 = level._id_2EEE;

    if ( !_func_0012( var_0 ) || _func_0012( var_0 ) && _func_0014( var_0 ) && var_0 == "tie" )
    {
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( _func_0012( var_3._id_0FE8 ) )
                continue;

            if ( level._id_2113 && var_3 _meth_80D2() )
            {
                var_3 _id_0488::_id_3BB0( "currentWinStreak", 0 );
                continue;
            }

            _id_411E( var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else if ( _func_00F1( var_0 ) )
    {
        if ( level._id_2113 && var_0 _meth_80D2() )
        {
            var_0 _id_0488::_id_3BB0( "currentWinStreak", 0 );
            return;
        }

        _id_4133( var_0 );
    }
    else if ( _func_0014( var_0 ) )
    {
        var_5 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];

            if ( _func_0012( var_3._id_0FE8 ) )
                continue;

            if ( level._id_2113 && var_3 _meth_80D2() )
            {
                var_3 _id_0488::_id_3BB0( "currentWinStreak", 0 );
                continue;
            }

            if ( var_0 == "tie" )
            {
                _id_411E( var_3 );
                continue;
            }

            if ( var_3._id_01BC["team"] == var_0 )
            {
                _id_4133( var_3 );
                continue;
            }

            var_3 _id_0488::_id_3BB0( "currentWinStreak", 0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_1A09( var_0 )
{
    self endon( "disconnect" );
    _id_0454::_id_0F42();

    if ( !_func_0012( var_0 ) )
        var_0 = 0.05;

    wait( var_0 );
    _id_0454::_id_1A08( 1 );
}

_id_40E5( var_0 )
{
    if ( !game["timePassed"] )
        return;

    if ( !_id_0454::_id_27B1() )
        return;

    if ( !_id_0454::_id_1E35() || level._id_19E1 )
    {
        var_1 = _id_0454::_id_1E36() / 1000;
        var_1 = _func_0048( var_1, 1200 );
    }
    else
        var_1 = _id_0454::_id_1E35() * 60;

    if ( level._id_3D7E )
    {
        if ( var_0 == "allies" )
        {
            var_2 = "allies";
            var_3 = "axis";
        }
        else if ( var_0 == "axis" )
        {
            var_2 = "axis";
            var_3 = "allies";
        }
        else
        {
            var_2 = "tie";
            var_3 = "tie";
        }

        if ( var_2 != "tie" )
        {
            var_4 = _id_048D::_id_1DD7( "win" );
            var_5 = _id_048D::_id_1DD7( "loss" );
            _func_00F3( var_2 );
        }
        else
        {
            var_4 = _id_048D::_id_1DD7( "tie" );
            var_5 = _id_048D::_id_1DD7( "tie" );
        }

        var_6 = level._id_2EEE;

        for ( var_10 = _func_00B7( var_6 ); _func_0012( var_10 ); var_10 = _func_00B8( var_6, var_10 ) )
        {
            var_7 = var_6[var_10];

            if ( _func_0012( var_7._id_0FE8 ) )
                continue;

            if ( !var_7 _id_0454::_id_30C5() )
                continue;

            if ( var_7._id_3E01["total"] < 1 || var_7._id_01BC["participation"] < 1 )
            {
                var_7 thread _id_048D::_id_16F7();
                continue;
            }

            if ( level._id_2113 && var_7 _meth_80D2() )
                continue;

            if ( !_func_0012( var_7._id_1FDC ) || !var_7._id_1FDC )
                continue;

            var_8 = var_7 _id_048D::_id_1DEF();

            if ( var_2 == "tie" )
            {
                var_9 = _func_0045( var_4 * ( var_1 / 60 * var_8 ) * var_7._id_3E01["total"] / var_1 );
                var_7 thread _id_1EA4( "tie", var_9 );
                var_7._id_27A9 = var_9;
                continue;
            }

            if ( _func_0012( var_7._id_01BC["team"] ) && var_7._id_01BC["team"] == var_2 )
            {
                var_9 = _func_0045( var_4 * ( var_1 / 60 * var_8 ) * var_7._id_3E01["total"] / var_1 );
                var_7 thread _id_1EA4( "win", var_9 );
                var_7._id_27A9 = var_9;
                continue;
            }

            if ( _func_0012( var_7._id_01BC["team"] ) && var_7._id_01BC["team"] == var_3 )
            {
                var_9 = _func_0045( var_5 * ( var_1 / 60 * var_8 ) * var_7._id_3E01["total"] / var_1 );
                var_7 thread _id_1EA4( "loss", var_9 );
                var_7._id_27A9 = var_9;
            }
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
    else
    {
        if ( _func_0012( var_0 ) )
        {
            var_4 = _id_048D::_id_1DD7( "win" );
            var_5 = _id_048D::_id_1DD7( "loss" );
        }
        else
        {
            var_4 = _id_048D::_id_1DD7( "tie" );
            var_5 = _id_048D::_id_1DD7( "tie" );
        }

        var_11 = level._id_2EEE;

        for ( var_14 = _func_00B7( var_11 ); _func_0012( var_14 ); var_14 = _func_00B8( var_11, var_14 ) )
        {
            var_7 = var_11[var_14];

            if ( _func_0012( var_7._id_0FE8 ) )
                continue;

            if ( var_7._id_3E01["total"] < 1 || var_7._id_01BC["participation"] < 1 )
            {
                var_7 thread _id_048D::_id_16F7();
                continue;
            }

            if ( !_func_0012( var_7._id_1FDC ) || !var_7._id_1FDC )
                continue;

            var_8 = var_7 _id_048D::_id_1DEF();
            var_12 = 0;

            for ( var_13 = 0; var_13 < _func_0048( level._id_2DB1["all"].size, 3 ); var_13++ )
            {
                if ( level._id_2DB1["all"][var_13] != var_7 )
                    continue;

                var_12 = 1;
            }

            if ( var_12 )
            {
                var_9 = _func_0045( var_4 * ( var_1 / 60 * var_8 ) * var_7._id_3E01["total"] / var_1 );
                var_7 thread _id_1EA4( "win", var_9 );
                var_7._id_27A9 = var_9;
                continue;
            }

            var_9 = _func_0045( var_5 * ( var_1 / 60 * var_8 ) * var_7._id_3E01["total"] / var_1 );
            var_7 thread _id_1EA4( "loss", var_9 );
            var_7._id_27A9 = var_9;
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }
}

_id_1EA4( var_0, var_1 )
{
    self endon( "disconnect" );
    level waittill( "give_match_bonus" );
    _id_048D::_id_1EAD( var_0, var_1 );
    _id_048D::_id_16F7();
}

_id_37AF( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];

        if ( !_func_0012( var_3._id_01EF ) || !_func_0012( var_3._id_01BC["team"] ) )
            continue;
    }

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];

        if ( !_func_0012( var_3._id_01EF ) || !_func_0012( var_3._id_01BC["team"] ) )
            continue;

        var_4 = var_3._id_01EF;

        if ( _id_0454::_id_1D3F() )
            var_4 = var_3._id_01EF / _id_0454::_id_1D3F();

        _func_0110( var_3, var_3._id_0F51, _func_0045( var_4 ) );
    }
}

_id_0EBC( var_0 )
{
    if ( _func_0012( level._id_3DFB ) && level._id_3DFB )
        return;

    if ( game["state"] != "playing" )
    {
        _func_0132( 0 );
        return;
    }

    if ( _id_0454::_id_1E35() <= 0 )
    {
        if ( _func_0012( level._id_3B93 ) )
            _func_0132( level._id_3B93 );
        else
            _func_0132( 0 );

        return;
    }

    if ( !_id_0454::_id_1AC0( "prematch_done" ) )
    {
        _func_0132( 0 );
        return;
    }

    if ( !_func_0012( level._id_3B93 ) )
        return;

    var_1 = _id_1E37();
    _func_0132( _func_0020() + _func_0045( var_1 ) );

    if ( var_1 > 0 )
    {
        if ( _id_0454::_id_1CDC() && _id_0EAB( var_0 ) )
            [[ level._id_2C42 ]]();

        return;
    }

    [[ level._id_2C6F ]]();
}

_id_0EAB( var_0 )
{
    if ( !level._id_3D7E )
        return 0;

    if ( _id_0454::_id_1E35() )
    {
        var_1 = _id_0454::_id_1E35() * 60 * 1000 * 0.5;

        if ( _id_0454::_id_1E36() >= var_1 && var_0 < var_1 && var_0 > 0 )
        {
            game["roundMillisecondsAlreadyPassed"] = _id_0454::_id_1E36();
            return 1;
        }
    }

    return 0;
}

_id_1E37()
{
    return _id_0454::_id_1E35() * 60 * 1000 - _id_0454::_id_1E36();
}

_id_1E38()
{
    return ( _id_0454::_id_1E35() * 60 * 1000 - _id_0454::_id_1E36() ) / _id_0454::_id_1E35() * 60 * 1000;
}

_id_0EBB( var_0 )
{
    if ( _id_0454::_id_1E54( "scorelimit" ) <= 0 || _id_0454::_id_2417() )
        return;

    if ( _func_0012( level._id_336D ) && level._id_336D )
        return;

    if ( level._id_1AD1 == "conf" || level._id_1AD1 == "jugg" )
        return;

    if ( !level._id_3D7E )
        return;

    if ( _id_0454::_id_1E36() < 60000 )
        return;

    var_1 = _id_178D( var_0 );

    if ( var_1 < 2 )
        level notify( "match_ending_soon", "score" );
}

_id_0EB6()
{
    if ( _id_0454::_id_1E54( "scorelimit" ) <= 0 || _id_0454::_id_2417() )
        return;

    if ( level._id_3D7E )
        return;

    if ( _id_0454::_id_1E36() < 60000 )
        return;

    var_0 = _id_178D();

    if ( var_0 < 2 )
        level notify( "match_ending_soon", "score" );
}

_id_0EB9()
{
    if ( _id_0454::_id_2417() )
        return 0;

    if ( _func_0012( level._id_336D ) && level._id_336D )
        return 0;

    if ( game["state"] != "playing" )
        return 0;

    if ( _id_0454::_id_1E54( "scorelimit" ) <= 0 )
        return 0;

    if ( level._id_3D7E )
    {
        var_0 = 0;

        for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
        {
            if ( game["teamScores"][level._id_3D88[var_1]] >= _id_0454::_id_1E54( "scorelimit" ) )
                var_0 = 1;
        }

        if ( !var_0 )
            return 0;
    }
    else
    {
        if ( !_func_00F1( self ) )
            return 0;

        if ( self._id_01EF < _id_0454::_id_1E54( "scorelimit" ) )
            return 0;
    }

    return _id_2C63();
}

_id_40D8()
{
    level endon( "game_ended" );

    while ( game["state"] == "playing" )
    {
        if ( _func_0012( level._id_3B93 ) )
        {
            if ( _id_1E37() < 3000 )
            {
                wait 0.1;
                continue;
            }
        }

        wait 1;
    }
}

_id_27BB()
{
    thread _id_27B9( "waiting_for_teams", level._id_2F96 + level._id_2F97 );
    _id_4334( level._id_2F96 );

    if ( level._id_2F97 > 0 )
        _id_27B9( "match_starting_in", level._id_2F97 );
}

_id_27BA( var_0, var_1 )
{
    waittillframeend;
    _func_0133( "mpIntro", 0 );
    level endon( "match_start_timer_beginning" );

    while ( var_0 > 0 && !level._id_1ABD )
    {
        var_1 thread _id_047E::_id_19C8( level );
        wait( var_1._id_21F9 * 0.05 );
        var_1 _meth_82B8( var_0 );

        if ( var_0 == 0 )
            _func_0133( "", 0 );

        var_0--;
        wait( 1 - var_1._id_21F9 * 0.05 );
    }
}

_id_27B9( var_0, var_1 )
{
    level notify( "match_start_timer_beginning" );
    var_2 = _id_0480::_id_112D( "objective", 1.5 );
    var_2 _id_0480::_id_3713( "CENTER", "CENTER", 0, -40 );
    var_2._id_020F = 1001;
    var_2 _meth_82AB( game["strings"]["waiting_for_teams"] );
    var_2._id_00E2 = 0;
    var_2._id_0111 = 1;
    var_2 _meth_82AB( game["strings"][var_0] );
    var_3 = _id_0480::_id_112D( "hudbig", 1 );
    var_3 _id_0480::_id_3713( "CENTER", "CENTER", 0, 0 );
    var_3._id_020F = 1001;
    var_3._id_0067 = ( 1, 1, 0 );
    var_3._id_00E2 = 0;
    var_3._id_0111 = 1;
    var_3 _id_047E::_id_19C9();
    var_4 = _func_0045( var_1 );

    if ( var_4 >= 2 )
    {
        _id_27BA( var_4, var_3 );
        _func_0133( "", 3.0 );
    }
    else
    {
        _func_0133( "mpIntro", 0 );
        _func_0133( "", 1.0 );
    }

    var_3 _id_0480::_id_1382();
    var_2 _id_0480::_id_1382();
}

_id_27BC()
{
    _func_0133( "", 0 );
}

_id_2C61()
{
    if ( !_func_0012( game["switchedsides"] ) )
        game["switchedsides"] = 0;

    if ( game["roundsWon"]["allies"] == _id_0454::_id_1E54( "winlimit" ) - 1 && game["roundsWon"]["axis"] == _id_0454::_id_1E54( "winlimit" ) - 1 )
    {
        var_0 = _id_1C66();

        if ( var_0 != game["defenders"] )
            game["switchedsides"] = !game["switchedsides"];
        else
            level._id_1F6D = "";

        level._id_1F6E = "overtime";
    }
    else
    {
        level._id_1F6E = "halftime";
        game["switchedsides"] = !game["switchedsides"];
    }
}

_id_0EB8()
{
    if ( !level._id_3D7E )
        return 0;

    if ( !_func_0012( level._id_32C0 ) || !level._id_32C0 )
        return 0;

    if ( game["roundsPlayed"] % level._id_32C0 == 0 )
    {
        _id_2C61();
        return 1;
    }

    return 0;
}

_id_3E0A()
{
    if ( level._id_1ABD )
    {
        var_0 = ( _func_0020() - level._id_1ABF ) / 1000;
        var_1 = level._id_2F72 - var_0;

        if ( var_1 < 0 )
            return 0;

        return var_1;
    }

    if ( _id_0454::_id_1E35() <= 0 )
        return undefined;

    if ( !_func_0012( level._id_3B93 ) )
        return undefined;

    var_2 = _id_0454::_id_1E35();
    var_0 = ( _func_0020() - level._id_3B93 ) / 1000;
    var_1 = _id_0454::_id_1E35() * 60 - var_0;

    if ( _func_0012( level._id_3E00 ) )
        var_1 += level._id_3E00;

    return var_1 + level._id_2F72;
}

_id_1A03()
{
    if ( _func_0012( self._id_2D5D ) )
    {
        if ( _func_0012( self._id_2D5D[0] ) )
        {
            self._id_2D5D[0] _id_0480::_id_1382();
            self._id_2D5F[0] _id_0480::_id_1382();
        }

        if ( _func_0012( self._id_2D5D[1] ) )
        {
            self._id_2D5D[1] _id_0480::_id_1382();
            self._id_2D5F[1] _id_0480::_id_1382();
        }

        if ( _func_0012( self._id_2D5D[2] ) )
        {
            self._id_2D5D[2] _id_0480::_id_1382();
            self._id_2D5F[2] _id_0480::_id_1382();
        }
    }

    self notify( "perks_hidden" );
    self._id_2743 _id_0480::_id_1382();
    self._id_2749 _id_0480::_id_1382();

    if ( _func_0012( self._id_302D ) )
        self._id_302D _id_0480::_id_1382();

    if ( _func_0012( self._id_302E ) )
        self._id_302E _id_0480::_id_1382();
}

_id_1CE3()
{
    var_0 = _func_00E0( "player", "classname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( var_0[var_1] _meth_80D2() )
            return var_0[var_1];
    }
}

_id_2114()
{
    var_0 = _id_1CE3();

    if ( _func_0012( var_0 ) && !var_0._id_1FEE && !_func_0012( var_0._id_356F ) )
        return 1;

    return 0;
}

_id_32BF( var_0, var_1 )
{
    var_2 = 0;

    while ( !var_2 )
    {
        var_3 = level._id_2EEE;
        var_2 = 1;
        var_4 = var_3;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( !_func_0012( var_5._id_1506 ) )
                continue;

            if ( !var_5 _id_047F::_id_23C5() )
                continue;

            var_2 = 0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.5;
    }

    if ( !var_1 )
    {
        wait( var_0 );
        level notify( "round_end_finished" );
        return;
    }

    wait( var_0 / 2 );
    level notify( "give_match_bonus" );
    wait( var_0 / 2 );
    var_2 = 0;

    while ( !var_2 )
    {
        var_3 = level._id_2EEE;
        var_2 = 1;
        var_7 = var_3;

        for ( var_8 = _func_00B7( var_7 ); _func_0012( var_8 ); var_8 = _func_00B8( var_7, var_8 ) )
        {
            var_5 = var_7[var_8];

            if ( !_func_0012( var_5._id_1506 ) )
                continue;

            if ( !var_5 _id_047F::_id_23C5() )
                continue;

            var_2 = 0;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        wait 0.5;
    }

    level notify( "round_end_finished" );
}

_id_32BE( var_0 )
{
    self _meth_8074( 0, 128, 512, 4000, 6, 1.8 );
}

_id_0D8D()
{
    _id_0449::_id_275E();
    _id_0454::_id_2661( "round_over", 0 );
    _id_0454::_id_2661( "game_over", 0 );
    _id_0454::_id_2661( "block_notifies", 0 );
    level._id_2F96 = 0;
    level._id_2F97 = 0;
    level._id_2F6F = 0;
    level._id_0124 = 0;
    _func_0017( "scr_gameended", 0 );
    _func_0017( "bg_compassShowEnemies", _func_001C( "scr_game_forceuav" ) );

    if ( _id_0454::_id_27B1() )
        _func_0017( "isMatchMakingGame", 1 );
    else
        _func_0017( "isMatchMakingGame", 0 );

    if ( level._id_2A31 )
        _func_0017( "ui_numteams", level._id_2B8C );

    if ( !_func_0012( game["gamestarted"] ) )
    {
        game["clientid"] = 0;
        var_0 = _func_013A( "allieschar" );

        if ( !_func_0012( var_0 ) || var_0 == "" )
        {
            if ( !_func_0012( game["allies"] ) )
                var_0 = "military";
            else
                var_0 = game["allies"];
        }

        var_1 = _func_013A( "axischar" );

        if ( !_func_0012( var_1 ) || var_1 == "" )
        {
            if ( !_func_0012( game["axis"] ) )
                var_1 = "pmc";
            else
                var_1 = game["axis"];
        }

        if ( level._id_2A31 )
        {
            var_2 = _func_013A( "allieschar" );

            if ( !_func_0012( var_2 ) || var_2 == "" )
                var_2 = "military";

            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
                game[level._id_3D88[var_3]] = var_2;
        }

        game["allies"] = var_0;
        game["axis"] = var_1;

        if ( !_func_0012( game["attackers"] ) || !_func_0012( game["defenders"] ) )
            thread _id_0362::_id_178A( "No attackers or defenders team defined in level .gsc." );

        if ( !_func_0012( game["attackers"] ) )
            game["attackers"] = "allies";

        if ( !_func_0012( game["defenders"] ) )
            game["defenders"] = "axis";

        if ( !_func_0012( game["state"] ) )
            game["state"] = "playing";

        _func_0102( "hud_status_dead" );
        _func_0102( "hud_status_connecting" );
        _func_0077( "white" );
        _func_0077( "black" );
        game["strings"]["press_to_spawn"] = &"PLATFORM_PRESS_TO_SPAWN";

        if ( level._id_3D7E )
        {
            game["strings"]["waiting_for_teams"] = &"MP_WAITING_FOR_TEAMS";
            game["strings"]["opponent_forfeiting_in"] = &"MP_OPPONENT_FORFEITING_IN";
        }
        else
        {
            game["strings"]["waiting_for_teams"] = &"MP_WAITING_FOR_MORE_PLAYERS";
            game["strings"]["opponent_forfeiting_in"] = &"MP_OPPONENT_FORFEITING_IN";
        }

        game["strings"]["match_starting_in"] = &"MP_MATCH_STARTING_IN";
        game["strings"]["match_resuming_in"] = &"MP_MATCH_RESUMING_IN";
        game["strings"]["waiting_for_players"] = &"MP_WAITING_FOR_PLAYERS";
        game["strings"]["spawn_next_round"] = &"MP_SPAWN_NEXT_ROUND";
        game["strings"]["spawn_tag_wait"] = &"MP_SPAWN_TAG_WAIT";
        game["strings"]["waiting_to_spawn"] = &"MP_WAITING_TO_SPAWN";
        game["strings"]["waiting_to_safespawn"] = &"MP_WAITING_TO_SAFESPAWN";
        game["strings"]["match_starting"] = &"MP_MATCH_STARTING";
        game["strings"]["change_class"] = &"MP_CHANGE_CLASS_NEXT_SPAWN";
        game["strings"]["last_stand"] = &"MPUI_LAST_STAND";
        game["strings"]["final_stand"] = &"MPUI_FINAL_STAND";
        game["strings"]["c4_death"] = &"MPUI_C4_DEATH";
        game["strings"]["cowards_way"] = &"PLATFORM_COWARDS_WAY_OUT";
        game["strings"]["tie"] = &"MP_MATCH_TIE";
        game["strings"]["round_draw"] = &"MP_ROUND_DRAW";
        game["strings"]["grabbed_flag"] = &"MP_GRABBED_FLAG_FIRST";
        game["strings"]["enemies_eliminated"] = &"MP_ENEMIES_ELIMINATED";
        game["strings"]["score_limit_reached"] = &"MP_SCORE_LIMIT_REACHED";
        game["strings"]["round_limit_reached"] = &"MP_ROUND_LIMIT_REACHED";
        game["strings"]["time_limit_reached"] = &"MP_TIME_LIMIT_REACHED";
        game["strings"]["players_forfeited"] = &"MP_PLAYERS_FORFEITED";
        game["colors"]["blue"] = ( 0.25, 0.25, 0.75 );
        game["colors"]["red"] = ( 0.75, 0.25, 0.25 );
        game["colors"]["white"] = ( 1, 1, 1 );
        game["colors"]["black"] = ( 0, 0, 0 );
        game["colors"]["green"] = ( 0.25, 0.75, 0.25 );
        game["colors"]["yellow"] = ( 0.65, 0.65, 0 );
        game["colors"]["orange"] = ( 1, 0.45, 0 );
        game["strings"]["allies_eliminated"] = _id_0495::_id_1E1D( "allies" );
        game["strings"]["allies_forfeited"] = _id_0495::_id_1E23( "allies" );
        game["strings"]["allies_name"] = _id_0495::_id_1E29( "allies" );
        game["icons"]["allies"] = _id_0495::_id_1E26( "allies" );
        game["colors"]["allies"] = _id_0495::_id_1E19( "allies" );
        game["strings"]["axis_eliminated"] = _id_0495::_id_1E1D( "axis" );
        game["strings"]["axis_forfeited"] = _id_0495::_id_1E23( "axis" );
        game["strings"]["axis_name"] = _id_0495::_id_1E29( "axis" );
        game["icons"]["axis"] = _id_0495::_id_1E26( "axis" );
        game["colors"]["axis"] = _id_0495::_id_1E19( "axis" );

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
            {
                var_4 = level._id_3D88[var_3] + "_eliminated";
                var_5 = level._id_3D88[var_3] + "_forfeited";
                var_6 = level._id_3D88[var_3] + "_name";
                game["strings"][var_4] = _id_0495::_id_1E1D( level._id_3D88[var_3] );
                game["strings"][var_5] = _id_0495::_id_1E23( level._id_3D88[var_3] );
                game["strings"][var_6] = _id_0495::_id_29FC( level._id_3D88[var_3] );
                game["icons"][level._id_3D88[var_3]] = _id_0495::_id_29FB( level._id_3D88[var_3] );
                game["colors"][level._id_3D88[var_3]] = _id_0495::_id_1E19( level._id_3D88[var_3] );
            }
        }

        if ( game["colors"]["allies"] == ( 0, 0, 0 ) )
            game["colors"]["allies"] = ( 0.5, 0.5, 0.5 );

        if ( game["colors"]["axis"] == ( 0, 0, 0 ) )
            game["colors"]["axis"] = ( 0.5, 0.5, 0.5 );

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
            {
                if ( game["colors"][level._id_3D88[var_3]] == ( 0, 0, 0 ) )
                    game["colors"][level._id_3D88[var_3]] = ( 0.5, 0.5, 0.5 );
            }
        }

        [[ level._id_2C5D ]]();

        if ( level._id_0FEF )
        {
            if ( !level._id_3AB2 )
            {
                if ( _func_001D( "systemlink" ) && _func_001D( "xblive_competitionmatch" ) )
                    level._id_2F96 = _id_0496::_id_1E43( "game", "graceperiod_comp" );
                else
                    level._id_2F96 = _id_0496::_id_1E43( "game", "graceperiod" );
            }
        }
        else
        {
            if ( _func_001D( "systemlink" ) && _func_001D( "xblive_competitionmatch" ) )
                level._id_2F96 = _id_0496::_id_1E43( "game", "playerwaittime_comp" );
            else
                level._id_2F96 = _id_0496::_id_1E43( "game", "playerwaittime" );

            level._id_2F97 = _id_0496::_id_1E43( "game", "matchstarttime" );
        }
    }
    else if ( level._id_0FEF )
    {
        if ( !level._id_3AB2 )
            level._id_2F96 = 5;
    }
    else
    {
        level._id_2F96 = 5;
        level._id_2F97 = _id_0496::_id_1E43( "game", "matchstarttime" );
    }

    if ( !_func_0012( game["status"] ) )
        game["status"] = "normal";

    _func_0017( "ui_overtime", game["status"] == "overtime" );

    if ( game["status"] != "overtime" && game["status"] != "halftime" )
    {
        game["teamScores"]["allies"] = 0;
        game["teamScores"]["axis"] = 0;

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
                game["teamScores"][level._id_3D88[var_3]] = 0;
        }
    }

    if ( !_func_0012( game["timePassed"] ) )
        game["timePassed"] = 0;

    if ( !_func_0012( game["roundsPlayed"] ) )
        game["roundsPlayed"] = 0;

    if ( !_func_0012( game["roundsWon"] ) )
        game["roundsWon"] = [];

    if ( level._id_3D7E )
    {
        if ( !_func_0012( game["roundsWon"]["axis"] ) )
            game["roundsWon"]["axis"] = 0;

        if ( !_func_0012( game["roundsWon"]["allies"] ) )
            game["roundsWon"]["allies"] = 0;

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
            {
                if ( !_func_0012( game["roundsWon"][level._id_3D88[var_3]] ) )
                    game["roundsWon"][level._id_3D88[var_3]] = 0;
            }
        }
    }

    level._id_1ABD = 0;
    level._id_19E1 = 0;
    level._id_2113 = 0;
    level._id_1FB0 = _func_001D( "g_hardcore" );

    if ( level._id_1FB0 )
        _func_00DE( "game mode: hardcore" );

    level._id_1410 = _func_001D( "scr_diehard" );

    if ( !level._id_3D7E )
        level._id_1410 = 0;

    if ( level._id_1410 )
        _func_00DE( "game mode: diehard" );

    level._id_252E = _func_001D( "scr_game_hardpoints" );
    level._id_4179 = 1;
    level._id_2B9C = 1;

    if ( _id_0454::_id_27B1() )
        level._id_27CB = 2;
    else
        level._id_27CB = -1;

    if ( !_id_0454::is_aliens() )
    {
        thread _id_047C::_id_21FD();
        thread _id_0481::_id_21FD();
        thread _id_0483::_id_21FD();
        thread _id_0470::_id_229F();
        thread _id_046C::_id_21FD();
        thread _id_0486::_id_21FD();
    }

    thread _id_0488::_id_21FD();
    thread _id_0484::_id_21FD();
    thread _id_047E::_id_21FD();
    thread _id_048F::_id_21FD();
    thread _id_0495::_id_21FD();
    thread _id_0497::_id_21FD();
    thread _id_0490::_id_21FD();
    thread _id_0472::_id_21FD();
    thread _id_0471::_id_21FD();
    thread _id_0494::_id_21FD();
    thread _id_0487::_id_21FD();
    thread _id_0477::_id_21FD();
    thread _id_0492::_id_21FD();
    thread _id_044A::_id_21FD();
    thread _id_0439::_id_21FD();
    thread _id_0452::_id_21FD();
    thread _id_0436::_id_21FD();
    thread _id_04B6::_id_21FD();
    thread _id_04CB::_id_21FD();
    thread _id_0441::_id_21FD();
    thread _id_043D::_id_21FD();
    thread _id_044B::_id_21FD();
    thread _id_046B::_id_21FD();
    thread _id_0456::_id_21FD();
    thread _id_0455::_id_21FD();

    if ( level._id_3D7E )
        thread _id_0475::_id_21FD();

    thread _id_047F::_id_21FD();
    var_7 = game["strings"];

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];
        _func_0078( var_8 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_10 = game["icons"];

    for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
    {
        var_11 = var_10[var_12];
        _func_0077( var_11 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    game["gamestarted"] = 1;
    level._id_27EB = 0;
    level._id_446E["allies"] = 0;
    level._id_446E["axis"] = 0;
    level._id_25F9["allies"] = 0;
    level._id_25F9["axis"] = 0;
    level._id_446F["allies"] = 0;
    level._id_446F["axis"] = 0;
    level._id_07B2["allies"] = [];
    level._id_07B2["axis"] = [];
    level._id_0615 = [];

    if ( level._id_2A31 )
    {
        for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
        {
            level._id_058D[level._id_3D88[var_3]] = 0;
            level._id_053F[level._id_3D88[var_3]] = 0;
            level._id_058E[level._id_3D88[var_3]] = 0;
            level._id_04E3[level._id_3D88[var_3]] = [];
        }
    }

    _func_0017( "ui_scorelimit", 0 );
    _func_0017( "ui_allow_teamchange", 1 );

    if ( _id_0454::_id_1CD2() )
        _func_0017( "g_deadChat", 0 );
    else
        _func_0017( "g_deadChat", 1 );

    var_13 = _func_001D( "scr_" + level._id_1AD1 + "_waverespawndelay" );

    if ( var_13 )
    {
        level._id_446E["allies"] = var_13;
        level._id_446E["axis"] = var_13;
        level._id_25F9["allies"] = 0;
        level._id_25F9["axis"] = 0;

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
            {
                level._id_058D[level._id_3D88[var_3]] = var_13;
                level._id_053F[level._id_3D88[var_3]] = 0;
            }
        }

        level thread _id_4472();
    }

    _id_0454::_id_1AC2( "prematch_done", 0 );

    if ( _id_0454::is_aliens() )
        level._id_1EF6 = 0;
    else
        level._id_1EF6 = 15;

    level._id_21FB = level._id_1EF6;
    _id_0454::_id_1AC2( "graceperiod_done", 0 );
    level._id_32BD = 4;
    level._id_1F6C = 4;
    level._id_2ACF = _func_00E0( "noragdoll", "targetname" );

    if ( level._id_3D7E )
    {
        _id_0478::_id_4119( "axis" );
        _id_0478::_id_4119( "allies" );

        if ( level._id_2A31 )
        {
            for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
                _id_0478::_id_4119( level._id_3D88[var_3] );
        }
    }
    else
        thread _id_0478::_id_22AA();

    thread _id_4127();
    level notify( "update_scorelimit" );
    [[ level._id_2C69 ]]();

    if ( !level._id_0FEF && ( _func_001C( "dedicated" ) == "dedicated LAN server" || _func_001C( "dedicated" ) == "dedicated internet server" ) )
        thread _id_427D();

    thread _id_3B78();
    level thread _id_0454::_id_412E();
    level thread _id_3DFC();

    if ( !_id_0454::is_aliens() )
        level thread _id_0470::_id_14C7();
    else
        _id_295E();
}

_id_0D82()
{
    _func_0111();

    if ( !level._id_1ABD )
        level thread _id_19E5();
}

_id_427D()
{
    for (;;)
    {
        if ( level._id_30C3 )
            _func_0107( 0 );

        if ( !_func_001D( "xblive_privatematch" ) )
            _func_0107( 0 );

        if ( _func_001C( "dedicated" ) != "dedicated LAN server" && _func_001C( "dedicated" ) != "dedicated internet server" )
            _func_0107( 0 );

        wait 5;
    }
}

_id_3DFC()
{
    level endon( "game_ended" );
    var_0 = _id_0454::_id_1E36();

    while ( game["state"] == "playing" )
    {
        thread _id_0EBC( var_0 );
        var_0 = _id_0454::_id_1E36();

        if ( _func_0012( level._id_3B93 ) )
        {
            if ( _id_1E37() < 3000 )
            {
                wait 0.1;
                continue;
            }
        }

        wait 1;
    }
}

_id_4127()
{
    for (;;)
    {
        level _id_0362::_id_4373( "update_scorelimit", "update_winlimit" );

        if ( !_id_0454::_id_2439() || !_id_0454::_id_2417() )
        {
            _func_0017( "ui_scorelimit", _id_0454::_id_1E54( "scorelimit" ) );
            thread _id_0EB9();
            continue;
        }

        _func_0017( "ui_scorelimit", _id_0454::_id_1E54( "winlimit" ) );
    }
}

_id_2F3E()
{
    self endon( "death" );
    self endon( "stop_ticking" );
    level endon( "game_ended" );
    var_0 = level._id_0B6D;

    for (;;)
    {
        self _meth_82D3( "ui_mp_suitcasebomb_timer" );

        if ( var_0 > 10 )
        {
            var_0 -= 1;
            wait 1;
        }
        else if ( var_0 > 4 )
        {
            var_0 -= 0.5;
            wait 0.5;
        }
        else if ( var_0 > 1 )
        {
            var_0 -= 0.4;
            wait 0.4;
        }
        else
        {
            var_0 -= 0.3;
            wait 0.3;
        }

        _id_047D::_id_43A9();
    }
}

_id_3C13()
{
    self notify( "stop_ticking" );
}

_id_3DF9()
{
    level endon( "game_ended" );
    wait 0.05;
    var_0 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_0 _meth_82E8();

    while ( game["state"] == "playing" )
    {
        if ( !level._id_3E05 && _id_0454::_id_1E35() )
        {
            var_1 = _id_1E37() / 1000;
            var_2 = _func_0045( var_1 + 0.5 );

            if ( _id_0454::_id_1CDC() && var_2 > _id_0454::_id_1E35() * 60 * 0.5 )
                var_2 -= _func_0045( _id_0454::_id_1E35() * 60 * 0.5 );

            if ( var_2 >= 30 && var_2 <= 60 )
                level notify( "match_ending_soon", "time" );

            if ( var_2 <= 10 || var_2 <= 30 && var_2 % 2 == 0 )
            {
                level notify( "match_ending_very_soon" );

                if ( var_2 == 0 )
                    break;

                var_0 _meth_82D3( "ui_mp_timer_countdown" );
            }

            if ( var_1 - _func_004A( var_1 ) >= 0.05 )
                wait( var_1 - _func_004A( var_1 ) );
        }

        wait 1.0;
    }
}

_id_1ACF()
{
    level endon( "game_ended" );
    level waittill( "prematch_over" );
    level._id_3B93 = _func_0020();
    level._id_146A = 0;

    if ( _func_0012( game["roundMillisecondsAlreadyPassed"] ) )
    {
        level._id_3B93 -= game["roundMillisecondsAlreadyPassed"];
        game["roundMillisecondsAlreadyPassed"] = undefined;
    }

    var_0 = _func_0020();

    while ( game["state"] == "playing" )
    {
        if ( !level._id_3E05 )
            game["timePassed"] += _func_0020() - var_0;

        var_0 = _func_0020();
        wait 1.0;
    }
}

_id_4120()
{
    var_0 = level._id_3E06 || _func_0012( level._id_2118 );

    if ( !_id_0454::_id_1AC0( "prematch_done" ) )
        var_0 = 0;

    if ( !level._id_3E05 && var_0 )
    {
        level._id_3E05 = 1;
        level._id_3E04 = _func_0020();
    }
    else if ( level._id_3E05 && !var_0 )
    {
        level._id_3E05 = 0;
        level._id_146A += _func_0020() - level._id_3E04;
    }
}

_id_2D53()
{
    level._id_3E06 = 1;
    _id_4120();
}

_id_3269()
{
    level._id_3E06 = 0;
    _id_4120();
}

_id_3B78()
{
    thread _id_1ACF();
    level._id_3E05 = 0;
    level._id_3E06 = 0;
    _func_0017( "ui_inprematch", 1 );

    if ( !_id_0454::is_aliens() )
        _id_2F96();

    _id_0454::_id_1AC3( "prematch_done" );
    level notify( "prematch_over" );
    _func_0017( "ui_inprematch", 0 );
    _id_4120();
    thread _id_3DF9();
    thread _id_1EF6();
    thread _id_0485::_id_32BA();
}

_id_4472()
{
    level endon( "game_ended" );

    while ( game["state"] == "playing" )
    {
        var_0 = _func_0020();

        if ( var_0 - level._id_25F9["allies"] > level._id_446E["allies"] * 1000 )
        {
            level notify( "wave_respawn_allies" );
            level._id_25F9["allies"] = var_0;
            level._id_446F["allies"] = 0;
        }

        if ( var_0 - level._id_25F9["axis"] > level._id_446E["axis"] * 1000 )
        {
            level notify( "wave_respawn_axis" );
            level._id_25F9["axis"] = var_0;
            level._id_446F["axis"] = 0;
        }

        if ( level._id_2A31 )
        {
            for ( var_1 = 0; var_1 < level._id_3D88.size; var_1++ )
            {
                if ( var_0 - level._id_25F9[level._id_3D88[var_1]] > level._id_058D[level._id_3D88[var_1]] * 1000 )
                {
                    var_2 = "wave_rewpawn_" + level._id_3D88[var_1];
                    level notify( var_2 );
                    level._id_25F9[level._id_3D88[var_1]] = var_0;
                    level._id_446F[level._id_3D88[var_1]] = 0;
                }
            }
        }

        wait 0.05;
    }
}

_id_1C66()
{
    var_0["allies"] = 0;
    var_0["axis"] = 0;
    var_1["allies"] = 0;
    var_1["axis"] = 0;
    var_2 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        var_4 = var_3._id_01BC["team"];

        if ( _func_0012( var_4 ) && ( var_4 == "allies" || var_4 == "axis" ) )
        {
            var_0[var_4] += var_3._id_0140;
            var_1[var_4] += var_3._id_0095;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_0["allies"] > var_0["axis"] )
        return "allies";
    else if ( var_0["axis"] > var_0["allies"] )
        return "axis";

    if ( var_1["allies"] < var_1["axis"] )
        return "allies";
    else if ( var_1["axis"] < var_1["allies"] )
        return "axis";

    if ( _func_003B( 2 ) == 0 )
        return "allies";

    return "axis";
}

_id_30C4( var_0 )
{
    if ( _id_0454::_id_27B1() )
    {
        _id_37AF();

        if ( _id_2114() )
        {
            level._id_2113 = 1;
            _func_00DE( "host idled out" );
            _func_0138();
        }

        _id_40E5( var_0 );
    }

    _id_4132( var_0 );
}

_id_1480( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_0FE8 ) || var_3._id_01BC["team"] == "spectator" )
            continue;

        if ( level._id_2A31 )
        {
            var_3 thread _id_047F::_id_29FD( var_0, var_1 );
            continue;
        }

        if ( level._id_3D7E )
        {
            var_3 thread _id_047F::_id_3D8B( var_0, 1, var_1 );
            continue;
        }

        var_3 thread _id_047F::_id_2CBB( var_0, var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_id_0454::_id_43DD() )
        level notify( "round_win", var_0 );

    if ( _id_0454::_id_43DD() )
        _id_32BF( level._id_32BD, 0 );
    else
        _id_32BF( level._id_32BD, 1 );
}

_id_147E( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_0FE8 ) || var_3._id_01BC["team"] == "spectator" )
            continue;

        if ( level._id_2A31 )
        {
            var_3 thread _id_047F::_id_29FD( var_0, var_1 );
            continue;
        }

        if ( level._id_3D7E )
        {
            var_3 thread _id_047F::_id_3D8B( var_0, 0, var_1 );
            continue;
        }

        var_3 thread _id_047F::_id_2CBB( var_0, var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level notify( "game_win", var_0 );
    _id_32BF( level._id_2F72, 1 );
}

_id_1481()
{
    var_0 = level._id_1F6E;

    if ( var_0 == "halftime" )
    {
        if ( _id_0454::_id_1E54( "roundlimit" ) )
        {
            if ( game["roundsPlayed"] * 2 == _id_0454::_id_1E54( "roundlimit" ) )
                var_0 = "halftime";
            else
                var_0 = "intermission";
        }
        else if ( _id_0454::_id_1E54( "winlimit" ) )
        {
            if ( game["roundsPlayed"] == _id_0454::_id_1E54( "winlimit" ) - 1 )
                var_0 = "halftime";
            else
                var_0 = "intermission";
        }
        else
            var_0 = "intermission";
    }

    level notify( "round_switch", var_0 );
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2._id_0FE8 ) || var_2._id_01BC["team"] == "spectator" )
            continue;

        var_2 thread _id_047F::_id_3D8B( var_0, 1, level._id_1F6D );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_32BF( level._id_1F6C, 0 );
}

_id_1A07( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_4 thread _id_1A09( var_0 );
        var_4 thread _id_32BE( 4.0 );
        var_4 _id_1A03();
        var_4 _meth_8133( "cg_everyoneHearsEveryone", 1, "cg_drawSpectatorMessages", 0 );

        if ( _func_0012( var_1 ) && _func_0012( var_2 ) )
            var_4 _meth_8133( var_1, var_2 );

        if ( var_4._id_01BC["team"] == "spectator" )
            var_4 thread _id_048A::_id_3A67();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_6 = level._id_06F6;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];
        var_7 _id_0454::_id_1A08( 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_16F5( var_0, var_1 )
{
    _func_0133( "mpOutro", 0.5 );
    _func_0017( "scr_gameended", 3 );
    _func_0017( "bg_compassShowEnemies", 0 );
    _id_1A07();
    level notify( "round_switch", "overtime" );
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_0FE8 ) || var_3._id_01BC["team"] == "spectator" )
            continue;

        if ( level._id_2A31 )
        {
            var_3 thread _id_047F::_id_29FD( var_0, var_1 );
            continue;
        }

        if ( level._id_3D7E )
        {
            var_3 thread _id_047F::_id_3D8B( var_0, 0, var_1 );
            continue;
        }

        var_3 thread _id_047F::_id_2CBB( var_0, var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_32BF( level._id_32BD, 0 );

    if ( _func_0012( level._id_18BD ) )
    {
        level._id_18BA[level._id_18BD] = _id_0454::_id_1DDB();
        var_5 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];
            var_3 notify( "reset_outcome" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        level notify( "game_cleanup" );
        _id_43A7();
    }

    game["status"] = "overtime";
    level notify( "restarting" );
    game["state"] = "playing";
    _func_0106( 1 );
}

_id_16F2()
{
    _func_0133( "mpOutro", 0.5 );
    _func_0017( "scr_gameended", 2 );
    _func_0017( "bg_compassShowEnemies", 0 );
    game["switchedsides"] = !game["switchedsides"];
    _id_1A07();
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1._id_01BC["stats"] = var_1._id_3BAF;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level notify( "round_switch", "halftime" );
    var_3 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_3 ); _func_0012( var_4 ); var_4 = _func_00B8( var_3, var_4 ) )
    {
        var_1 = var_3[var_4];

        if ( _func_0012( var_1._id_0FE8 ) || var_1._id_01BC["team"] == "spectator" )
            continue;

        var_1 thread _id_047F::_id_3D8B( "halftime", 1, level._id_1F6D );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    _id_32BF( level._id_32BD, 0 );

    if ( _func_0012( level._id_18BD ) )
    {
        level._id_18BA[level._id_18BD] = _id_0454::_id_1DDB();
        var_5 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_1 = var_5[var_6];
            var_1 notify( "reset_outcome" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        level notify( "game_cleanup" );
        _id_43A7();
    }

    game["status"] = "halftime";
    level notify( "restarting" );
    game["state"] = "playing";
    _func_0017( "ui_game_state", game["state"] );
    _func_0106( 1 );
}

_id_16F0( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( game["state"] == "postgame" || level._id_1ABD && ( !_func_0012( level._id_1F27 ) || !level._id_1F27 ) )
        return;

    game["state"] = "postgame";
    _func_0017( "ui_game_state", "postgame" );
    level._id_1ABF = _func_0020();
    level._id_1ABD = 1;
    level._id_21FB = 0;
    level notify( "game_ended", var_0 );
    _id_0454::_id_2663( "game_over" );
    _id_0454::_id_2663( "block_notifies" );
    _id_0362::_id_4341();
    _func_0132( 0 );
    var_3 = _func_0120( "gameLength" );
    var_3 += _func_0045( _id_0454::_id_1DDB() );
    _func_011F( "gameLength", var_3 );
    _id_048A::_id_2FE1();

    if ( _func_0012( var_0 ) && _func_0014( var_0 ) && var_0 == "overtime" )
    {
        level._id_18BD = "none";
        _id_16F5( var_0, var_1 );
        return;
    }

    if ( _func_0012( var_0 ) && _func_0014( var_0 ) && var_0 == "halftime" )
    {
        level._id_18BD = "none";
        _id_16F2();
        return;
    }

    if ( _func_0012( level._id_18BD ) )
        level._id_18BA[level._id_18BD] = _id_0454::_id_1DDB();

    game["roundsPlayed"]++;

    if ( level._id_3D7E )
    {
        if ( var_0 == "axis" || var_0 == "allies" )
            game["roundsWon"][var_0]++;

        _id_0478::_id_4119( "axis" );
        _id_0478::_id_4119( "allies" );
    }
    else if ( _func_0012( var_0 ) && _func_00F1( var_0 ) )
        game["roundsWon"][var_0._id_1F28]++;

    _id_0478::_id_40F4();
    _id_30C4( var_0 );
    var_4 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( _func_001D( "squad_match" ) )
            var_5 _meth_8132( "ui_opensummary", 1 );

        if ( _id_0454::_id_43DE() || _id_0454::_id_43DD() )
            var_5 _id_04B6::_id_0F3E();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( _func_001D( "squad_match" ) )
    {
        _func_0017( "squad_find_match", 1 );
        _func_0017( "squad_send_results", 1 );
    }

    _func_0017( "g_deadChat", 1 );
    _func_0017( "ui_allow_teamchange", 0 );
    _func_0017( "bg_compassShowEnemies", 0 );
    _id_1A07( 1.0, "cg_fovScale", 1 );

    if ( !var_2 )
        _func_0133( "mpOutro", 0.5 );

    if ( !_id_0454::_id_43DE() && !var_2 )
    {
        _func_0017( "scr_gameended", 2 );
        _id_1480( var_0, var_1 );

        if ( _func_0012( level._id_18BD ) )
        {
            var_7 = level._id_2EEE;

            for ( var_8 = _func_00B7( var_7 ); _func_0012( var_8 ); var_8 = _func_00B8( var_7, var_8 ) )
            {
                var_5 = var_7[var_8];
                var_5 notify( "reset_outcome" );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            level notify( "game_cleanup" );
            _id_43A7();
        }

        if ( !_id_0454::_id_43DD() )
        {
            _id_0454::_id_2660( "block_notifies" );

            if ( _id_0EB8() )
                _id_1481();

            var_9 = level._id_2EEE;

            for ( var_10 = _func_00B7( var_9 ); _func_0012( var_10 ); var_10 = _func_00B8( var_9, var_10 ) )
            {
                var_5 = var_9[var_10];
                var_5._id_01BC["stats"] = var_5._id_3BAF;
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            level notify( "restarting" );
            game["state"] = "playing";
            _func_0017( "ui_game_state", "playing" );
            _func_0106( 1 );
            return;
        }

        if ( !level._id_19E1 )
            var_1 = _id_40CB( var_0 );
    }

    if ( var_1 == game["strings"]["time_limit_reached"] )
        _func_0017( "scr_gameended", 3 );
    else
    {
        switch ( level._id_1AD1 )
        {
            case "sab":
            case "sd":
            case "ctf":
            case "koth":
            case "conf":
            case "dom":
                _func_0017( "scr_gameended", 4 );
                break;
            default:
                _func_0017( "scr_gameended", 1 );
                break;
        }
    }

    if ( !_func_0012( game["clientMatchDataDef"] ) )
    {
        game["clientMatchDataDef"] = "mp/clientmatchdata.def";
        _func_0128( game["clientMatchDataDef"] );
    }

    _id_0485::_id_32BC( var_0 );
    _id_147E( var_0, var_1 );

    if ( _func_0012( level._id_18BD ) && _id_0454::_id_43DE() )
    {
        var_11 = level._id_2EEE;

        for ( var_12 = _func_00B7( var_11 ); _func_0012( var_12 ); var_12 = _func_00B8( var_11, var_12 ) )
        {
            var_5 = var_11[var_12];
            var_5 notify( "reset_outcome" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        level notify( "game_cleanup" );
        _id_43A7();
    }

    _id_0454::_id_2660( "block_notifies" );
    level._id_0124 = 1;
    level notify( "spawning_intermission" );
    var_13 = level._id_2EEE;

    for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
    {
        var_5 = var_13[var_14];
        var_5 notify( "reset_outcome" );
        var_5 thread _id_048A::_id_3A67();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    _id_2FFB();
    wait 1.0;
    _id_0EA8();

    if ( level._id_3D7E )
    {
        if ( var_0 == "axis" || var_0 == "allies" )
            _func_011F( "victor", var_0 );
        else
            _func_011F( "victor", "none" );

        _func_011F( "alliesScore", _func_00F7( "allies" ) );
        _func_011F( "axisScore", _func_00F7( "axis" ) );
    }
    else
        _func_011F( "victor", "none" );

    _func_011F( "host", level._id_211D );
    _func_0121();
    var_15 = level._id_2EEE;

    for ( var_16 = _func_00B7( var_15 ); _func_0012( var_16 ); var_16 = _func_00B8( var_15, var_16 ) )
    {
        var_5 = var_15[var_16];
        var_5._id_01BC["stats"] = var_5._id_3BAF;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )

    if ( !var_2 && !level._id_2F6F )
    {
        if ( !_id_0454::_id_43DE() )
            wait 6.0;
        else
            wait 3.0;
    }
    else
        wait( _func_0048( 10.0, 4.0 + level._id_2F6F ) );

    level notify( "exitLevel_called" );
    _func_0107( 0 );
}

_id_40CB( var_0 )
{
    if ( !level._id_3D7E )
        return 1;

    if ( _id_0454::_id_210A() )
        return &"MP_ROUND_LIMIT_REACHED";

    if ( _id_0454::_id_210E() )
        return &"MP_SCORE_LIMIT_REACHED";

    if ( var_0 == "axis" )
        return &"SPETSNAZ_WIN";
    else
        return &"SAS_WIN";
}

_id_178D( var_0 )
{
    var_1 = _id_1DD9( var_0 );
    var_2 = _id_1DDA( var_0 );
    var_3 = 999999;

    if ( var_1 )
        var_3 = var_2 / var_1;

    return var_3;
}

_id_1DD9( var_0 )
{
    var_1 = _id_0454::_id_1E54( "scorelimit" );
    var_2 = _id_0454::_id_1E35();
    var_3 = _id_0454::_id_1E36() / 60000 + 0.0001;

    if ( _func_00F1( self ) )
        var_4 = self._id_01EF / var_3;
    else
        var_4 = _func_00F7( var_0 ) / var_3;

    return var_4;
}

_id_1DDA( var_0 )
{
    var_1 = _id_0454::_id_1E54( "scorelimit" );

    if ( _func_00F1( self ) )
        var_2 = var_1 - self._id_01EF;
    else
        var_2 = var_1 - _func_00F7( var_0 );

    return var_2;
}

_id_1EA1()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    _id_0454::_id_43AD( 3 );
    thread _id_0454::_id_3D8C( "callout_lastteammemberalive", self, self._id_01BC["team"] );
    var_0 = level._id_3D88;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( self._id_01BC["team"] != var_1 )
            thread _id_0454::_id_3D8C( "callout_lastenemyalive", self, var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level notify( "last_alive", self );
}

_id_2FFB()
{
    var_0 = 0;
    var_1 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_1 ); _func_0012( var_5 ); var_5 = _func_00B8( var_1, var_5 ) )
    {
        var_2 = var_1[var_5];

        if ( !_func_0012( var_2 ) )
            continue;

        var_2._id_0F52 = var_0;
        var_0++;

        if ( level._id_3037 && var_2._id_0186.size > level._id_27E6 )
        {
            var_3 = "";

            for ( var_4 = 0; var_4 < level._id_27E6 - 3; var_4++ )
                var_3 += var_2._id_0186[var_4];

            var_3 += "...";
        }
        else
            var_3 = var_2._id_0186;

        _func_0126( "players", var_2._id_0F52, "xuid", var_3 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    _id_0439::_id_095A();
    _id_0450::_id_2FFC();
    _func_0129();
}

_id_3E63( var_0, var_1 )
{
    thread _id_3DCD( var_0, 1, "deaths" );
}

_id_3E56( var_0, var_1 )
{
    if ( _func_0012( self ) && _func_00F1( self ) )
    {
        if ( var_1 != "MOD_FALLING" )
        {
            if ( var_1 == "MOD_MELEE" && _func_006C( var_0, "tactical" ) )
            {
                _id_044A::_id_26F5( "tactical", "kills", 1 );
                _id_044A::_id_26F5( "tactical", "hits", 1 );
                _id_0488::_id_21DA( "tactical", "kills", 1 );
                _id_0488::_id_21DA( "tactical", "hits", 1 );
                return;
            }

            if ( var_1 == "MOD_MELEE" && !_func_006C( var_0, "riotshield" ) )
            {
                _id_044A::_id_26F5( "none", "kills", 1 );
                _id_044A::_id_26F5( "none", "hits", 1 );
                _id_0488::_id_21DA( "none", "kills", 1 );
                _id_0488::_id_21DA( "none", "hits", 1 );
                return;
            }

            thread _id_3DCD( var_0, 1, "kills" );
        }

        if ( var_1 == "MOD_HEAD_SHOT" )
            thread _id_3DCD( var_0, 1, "headShots" );
    }
}

_id_37AD( var_0, var_1, var_2 )
{
    if ( !var_1 )
        return;

    var_3 = _id_0454::_id_1E5B( var_0 );

    if ( _id_0454::_id_2401( var_0 ) || var_3 == "killstreak" || var_3 == "other" )
        return;

    if ( _id_0454::_id_23C9( var_0 ) )
        return;

    if ( var_3 == "weapon_grenade" || var_3 == "weapon_explosive" )
    {
        var_4 = _id_0454::_id_3C37( var_0, "_mp" );
        _id_0488::_id_21DC( var_4, var_2, var_1 );
        _id_044A::_id_2705( var_4, var_2, var_1 );
        return;
    }

    if ( var_2 != "deaths" && var_3 != "weapon_projectile" )
        var_0 = self _meth_80F3();

    if ( _id_0454::_id_2401( var_0 ) || var_3 == "killstreak" || var_3 == "other" )
        return;

    if ( !_func_0012( self._id_3E60 ) )
        self._id_3E60 = var_0;

    if ( var_0 != self._id_3E60 )
    {
        _id_0488::_id_412F();
        self._id_3E60 = var_0;
    }

    switch ( var_2 )
    {
        case "shots":
            self._id_3E61++;
            break;
        case "hits":
            self._id_3E5E++;
            break;
        case "headShots":
            self._id_3E5D++;
            self._id_3E5E++;
            break;
        case "kills":
            self._id_3E5F++;
            break;
    }

    if ( var_2 == "deaths" )
    {
        var_5 = undefined;
        var_4 = _id_0454::_id_1C59( var_0 );

        if ( !_id_0454::_id_23AA( var_4 ) && !_id_0454::_id_23AB( var_4 ) )
            return;

        var_6 = _func_0070( var_0, "_" );

        if ( var_6[0] == "alt" )
        {
            var_7 = var_6;

            for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
            {
                var_8 = var_7[var_9];

                if ( var_8 == "gl" || var_8 == "gp25" || var_8 == "m320" )
                {
                    var_5 = "gl";
                    break;
                }

                if ( var_8 == "shotgun" )
                {
                    var_5 = "shotgun";
                    break;
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( var_5 ) && ( var_5 == "gl" || var_5 == "shotgun" ) )
        {
            _id_0488::_id_21DA( var_5, var_2, var_1 );
            _id_044A::_id_26F5( var_5, var_2, var_1 );
            return;
        }

        _id_0488::_id_21DC( var_4, var_2, var_1 );
        _id_044A::_id_2705( var_4, "deaths", var_1 );

        if ( var_6[0] != "none" )
        {
            for ( var_10 = 0; var_10 < var_6.size; var_10++ )
            {
                if ( var_6[var_10] == "alt" )
                {
                    var_10 += 2;
                    continue;
                }

                if ( var_6[var_10] == "iw5" || var_6[var_10] == "iw6" )
                {
                    var_10 += 1;
                    continue;
                }

                if ( var_6[var_10] == "mp" )
                    continue;

                if ( _func_006C( var_6[var_10], "camo" ) )
                    continue;

                if ( _func_006E( var_6[var_10], 0, 5 ) == "scope" )
                    continue;

                if ( _id_0454::isattachmentsniperscopedefaulttokenized( var_6, var_6[var_10] ) )
                    continue;

                var_6[var_10] = _id_0454::_id_41B4( var_6[var_10] );

                if ( var_10 == 0 && var_6[var_10] != "iw5" && var_6[var_10] != "iw6" && var_6[var_10] != "alt" )
                    continue;

                _id_0488::_id_21DA( var_6[var_10], var_2, var_1 );
                _id_044A::_id_26F5( var_6[var_10], var_2, var_1 );
            }
        }
    }
}

_id_36D6( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) )
        return;

    if ( !_func_0012( var_0 ) )
    {
        var_1 _id_37AD( var_2, 1, "hits" );
        return;
    }

    if ( !_func_0012( var_0._id_2EC1 ) )
        var_0._id_2EC1 = [];

    var_3 = 1;

    for ( var_4 = 0; var_4 < var_0._id_2EC1.size; var_4++ )
    {
        if ( var_0._id_2EC1[var_4] == self )
        {
            var_3 = 0;
            break;
        }
    }

    if ( var_3 )
    {
        var_0._id_2EC1[var_0._id_2EC1.size] = self;
        var_1 _id_37AD( var_2, 1, "hits" );
    }
}

_id_3DCD( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    waittillframeend;
    _id_37AD( var_0, var_1, var_2 );
}

_id_0EA8()
{
    var_0 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_0 ); _func_0012( var_8 ); var_8 = _func_00B8( var_0, var_8 ) )
    {
        var_1 = var_0[var_8];

        if ( !_func_0012( var_1 ) )
            continue;

        if ( var_1 _id_0454::_id_30C5() )
        {
            var_2 = var_1 _meth_80B6( "round", "kills" );
            var_3 = var_1 _meth_80B6( "round", "deaths" );
            var_4 = var_1._id_01BC["summary"]["xp"];
            var_5 = var_1 _meth_80B2( "bestKills" );
            var_6 = var_1 _meth_80B2( "mostDeaths" );
            var_7 = var_1 _meth_80B2( "mostXp" );

            if ( var_2 > var_5 )
                var_1 _meth_80B7( "bestKills", var_2 );

            if ( var_4 > var_7 )
                var_1 _meth_80B7( "mostXp", var_4 );

            if ( var_3 > var_6 )
                var_1 _meth_80B7( "mostDeaths", var_3 );

            if ( !_id_0454::is_aliens() )
                var_1 _id_0EA3();

            var_1 _id_044A::_id_2703( var_4, "totalXp" );
            var_1 _id_044A::_id_2703( var_1._id_01BC["summary"]["score"], "scoreXp" );
            var_1 _id_044A::_id_2703( var_1._id_01BC["summary"]["challenge"], "challengeXp" );
            var_1 _id_044A::_id_2703( var_1._id_01BC["summary"]["match"], "matchXp" );
            var_1 _id_044A::_id_2703( var_1._id_01BC["summary"]["misc"], "miscXp" );
        }

        if ( _func_0012( var_1._id_01BC["confirmed"] ) )
            var_1 _id_044A::_id_26FB();

        if ( _func_0012( var_1._id_01BC["denied"] ) )
            var_1 _id_044A::_id_26FC();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0EA3()
{
    var_0 = _id_044A::_id_0D19();

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = var_0[var_1];
        var_3 = _func_0070( var_2, "_" );

        if ( var_3[0] == "iw5" )
            var_2 = var_3[0] + "_" + var_3[1];

        if ( var_3[0] == "alt" )
            var_2 = var_3[1] + "_" + var_3[2];

        var_4 = _id_0454::_id_1E5B( var_2 );

        if ( !_id_0454::_id_2401( var_2 ) && var_4 != "killstreak" && var_4 != "other" )
        {
            var_5 = self _meth_80B2( "bestWeapon", "kills" );
            var_6 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "kills" );

            if ( var_6 > var_5 )
            {
                self _meth_80B7( "bestWeapon", "kills", var_6 );
                var_7 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "shots" );
                var_8 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "headShots" );
                var_9 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "hits" );
                var_10 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "deaths" );
                var_11 = _func_0120( "players", self._id_0F51, "weaponStats", var_2, "XP" );
                self _meth_80B7( "bestWeapon", "shots", var_7 );
                self _meth_80B7( "bestWeapon", "headShots", var_8 );
                self _meth_80B7( "bestWeapon", "hits", var_9 );
                self _meth_80B7( "bestWeapon", "deaths", var_10 );
                self _meth_80B7( "bestWeaponXP", var_11 );
                self _meth_80B7( "bestWeaponIndex", var_1 );
            }
        }
    }
}

_id_295E()
{
    level waittill( "round_end_finished" );
    level notify( "final_killcam_done" );
    level._id_19E1 = 1;
    level thread _id_16F0( "axis", game["strings"]["objective_failed"] );
}
