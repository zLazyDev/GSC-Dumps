
init()
{
    if ( !level.leagueplaymatch )
        return;

    level.leagueplayprematchcancellingtimeout = getdvarint( "#x3402089f9112227c5", 0 );
    level.leagueplaymatchcancellingtimeout = getdvarint( "#x3335a9c8c9cff6e6c", 0 );
    var_0 = _func_00AD( "commonOption", "squadSize" );
    level._id_C587 = 1;
    level._id_C586["allies"] = var_0;
    level._id_C586["axis"] = var_0;
    level thread onconnect();
    _id_0A8E::_id_C285( ::_id_AAB6 );
    level thread ongameplaying();
    var_1 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPointsPlacement", 1 ) );
    level.leagueplayseason = _func_0489();
    _func_047B( var_1 );

    if ( !scripts\mp\_flags::gameflag( "prematch_done" ) && ( !isdefined( game["roundsPlayed"] ) || game["roundsPlayed"] == 0 ) )
        _func_01E8( "ui_mp_extended_load_screen", 1 );

    disablejoininprogress();
}

onconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );

        if ( istrue( level.leagueplaymatchcancelled ) )
            return;

        if ( !isplayer( var_0 ) || isbot( var_0 ) )
            return;

        var_1 = var_0 _meth_8199();

        if ( _func_048A( var_1 ) )
        {
            _func_048B( var_1 );
            _func_048E( var_1, "" );
            var_2 = get_league_season_for_match();

            if ( var_2 > -1 )
                var_0 reportchallengeuserevent2( "144115188075856039", [ 6, 0, 7, _func_048C(), 12, var_2 ] );
            else
                var_0 reportchallengeuserevent2( "144115188075856039", [ 6, 0, 7, _func_048C() ] );

            continue;
        }

        var_0 initializematchforplayer();
    }
}

_id_AAB6( var_0 )
{
    if ( istrue( level.leagueplaymatchcompleted ) || istrue( level.leagueplaymatchcancelled ) )
        return;

    if ( !isplayer( var_0 ) || isbot( var_0 ) )
        return;

    if ( !isdefined( var_0 ) || !isdefined( var_0.team ) )
        return;

    if ( !isdefined( var_0.pers["leaguePlayInit"] ) || var_0.pers["leaguePlayInit"] == 0 )
        return;

    var_1 = 0;
    var_2 = 0;
    var_3 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPointsLoss", 1 ) );
    var_4 = 0;
    var_5 = _id_0820::_id_3DA8();
    var_6 = var_0 _meth_8199();

    if ( isdefined( var_5 ) && isdefined( var_5[var_0.team] ) && var_5[var_0.team] == 3 )
    {
        var_2 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPenaltyFirstLeave", 1 ) );
        var_4 = 1;
        _func_048E( var_6, "first_quit" );
        var_1 = _func_0491( "first_quit" );
    }
    else
    {
        var_2 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPenaltyAdditionalLeave", 1 ) );
        var_4 = 2;
        _func_048E( var_6, "additional_quit" );
        var_1 = _func_0491( "additional_quit" );
    }

    if ( isdefined( var_0.hitffkicklimit ) && istrue( var_0.hitffkicklimit ) )
        var_4 = 3;

    _func_0481( var_6, var_2, 1 );

    if ( isdefined( var_0.team ) )
        _func_0485( var_6, 0, var_0.team );

    var_7 = get_league_season_for_match();

    if ( var_7 > -1 )
        var_0 reportchallengeuserevent2( "144115188075856039", [ 6, 1, 7, _func_048C(), 9, var_4, 10, -1 * ( var_3 + var_2 ), 11, var_1, 12, var_7 ] );
    else
        var_0 reportchallengeuserevent2( "144115188075856039", [ 6, 1, 7, _func_048C(), 9, var_4, 10, -1 * ( var_3 + var_2 ), 11, var_1 ] );
}

ongameplaying()
{
    level endon( "game_ended" );

    if ( !scripts\mp\_flags::gameflag( "prematch_done" ) )
        scripts\mp\_flags::_id_60C2( "prematch_done" );

    _func_047D();

    if ( !scripts\mp\utility\_game::_id_8A0B() || scripts\mp\utility\_game::_id_885C() )
        level thread match_cancelling();
}

prematch_cancelling()
{
    if ( !isdefined( level.leagueplayprematchcancellingtimeout ) || level.leagueplayprematchcancellingtimeout <= 0 )
        return;

    level endon( "game_ended" );
    level endon( "leaguePlayLoadingComplete" );
    level waittill( "prematch_started" );
    wait(level.leagueplayprematchcancellingtimeout);
    cancel_match();
}

match_cancelling()
{
    if ( !isdefined( level.leagueplaymatchcancellingtimeout ) || level.leagueplaymatchcancellingtimeout <= 0 )
        return;

    level endon( "game_ended" );
    wait(level.leagueplaymatchcancellingtimeout);
    disablejoininprogress();
    var_0 = level._id_EF6A["allies"]["players"].size;
    var_1 = level._id_EF6A["axis"]["players"].size;

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) || var_0 != var_1 || var_0 == 0 )
    {
        cancel_match();
        return;
    }
}

disablejoininprogress()
{
    _func_01E5( 1, 1 );
    _func_01E6( 1, 1 );
    level._id_A593 = 1;
}

initializematchforplayer()
{
    var_0 = self;

    if ( !isplayer( var_0 ) || isbot( var_0 ) )
        return;

    if ( isdefined( var_0.pers["leaguePlayInit"] ) && var_0.pers["leaguePlayInit"] == 1 )
        return;

    var_1 = var_0 _meth_8199();
    var_2 = _func_0480();

    if ( var_2 != "" )
        var_0.pers["leaguePlayLeagueID"] = var_2;

    var_3 = 0;
    var_4 = 0;
    var_0.pers["leaguePlayOnLadder"] = 0;

    if ( get_league_season_for_match() > -1 )
    {
        var_4 = var_0 getplayerdata( level.progressiongroup, "leaguePlayData", "season", level.leagueplayseason, "pmatches" ) == getdvarint( "#x3f92161f7dd269767", 5 ) - 1;
        var_5 = var_0 getplayerdata( level.progressiongroup, "leaguePlayData", "season", level.leagueplayseason, "pmatches" ) >= getdvarint( "#x3f92161f7dd269767", 5 );
        var_0.pers["leaguePlayOnLadder"] = var_0 getplayerdata( level.progressiongroup, "leaguePlayData", "league_id" ) == var_2;

        if ( var_5 && !var_0.pers["leaguePlayOnLadder"] )
            var_3 = 1;
    }

    _func_047C( var_1, var_3, var_0.pers["leaguePlayOnLadder"], var_4 );
    var_0.pers["leaguePlayInit"] = 1;
}

cancel_match()
{
    level.leagueplaymatchcancelled = 1;
    level._id_A2AD = 0;

    if ( !scripts\mp\_flags::gameflag( "prematch_done" ) )
    {
        level notify( "exitLevel_called" );
        exitlevel( 0 );
    }
    else
        level thread scripts\mp\_gamelogic::_id_5E9E();
}

get_league_season_for_match()
{
    if ( isdefined( level.leagueplayseason ) && level.leagueplayseason >= 0 )
        return level.leagueplayseason;

    return -1;
}

get_match_result( var_0 )
{
    var_1 = self;

    if ( level._id_EF65 )
    {
        if ( scripts\mp\utility\_teams::_id_8878( var_0 ) )
        {
            if ( isdefined( var_1.team ) )
            {
                if ( var_1.team == var_0 )
                    return 3;
                else
                    return 1;
            }
        }
        else if ( !isdefined( var_0 ) || isdefined( var_0 ) && _func_0120( var_0 ) && var_0 == "tie" )
            return 2;
    }

    return undefined;
}

get_bonus_pool_reward( var_0 )
{
    var_1 = self;
    var_2 = var_1 getplayerdata( level.progressiongroup, "leaguePlayData", "bonuspool" );
    var_3 = var_2 - var_0;

    if ( var_3 >= 0 )
    {
        var_1 setplayerdata( level.progressiongroup, "leaguePlayData", "bonuspool", var_3 );
        return var_0;
    }

    return 0;
}

match_end( var_0 )
{
    level.leagueplaymatchcompleted = 1;
    var_1 = istrue( level.leagueplaymatchcancelled );
    var_2 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPointsWin", 1 ) );
    var_3 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPointsLoss", 1 ) );
    var_4 = int( tablelookup( "mp/leagueplay_config.csv", 0, "ladderPointsBonusPoolStep", 1 ) );
    var_5 = get_league_season_for_match();

    foreach ( var_7 in level.players )
    {
        if ( !isdefined( var_7.pers["leaguePlayInit"] ) || var_7.pers["leaguePlayInit"] == 0 )
            continue;

        if ( !isplayer( var_7 ) || isbot( var_7 ) )
            continue;

        var_8 = var_7 _meth_8199();
        var_9 = var_7 get_match_result( var_0 );
        var_10 = _func_0490( var_8 );
        var_11 = 0;
        var_12 = _func_0484( var_8 );
        var_13 = isdefined( var_7.pers["leaguePlayOnLadder"] ) && var_7.pers["leaguePlayOnLadder"];

        if ( var_13 || var_12 )
            var_11 = _func_048D( var_10 );

        if ( var_1 )
            var_9 = 0;
        else if ( isdefined( var_9 ) && ( var_13 || var_12 ) )
        {
            if ( var_9 == 3 )
            {
                var_14 = 0;

                if ( var_13 )
                    var_14 = var_7 get_bonus_pool_reward( var_4 );

                _func_0481( var_8, var_2 + var_14 );
            }
            else if ( var_9 == 1 )
                _func_0481( var_8, var_3 );
            else
            {

            }
        }

        if ( isdefined( var_7.pers["leaguePlayLeagueID"] ) && isdefined( var_9 ) && var_5 > -1 )
        {
            if ( var_10 > 0 )
                var_7 reportchallengeuserevent2( "144115188075856026", [ 0, var_7.pers["leaguePlayLeagueID"], 1, var_9, 2, var_10, 3, var_11, 8, var_12, 13, var_13, 12, var_5 ] );
            else
                var_7 reportchallengeuserevent2( "144115188075856026", [ 0, var_7.pers["leaguePlayLeagueID"], 1, var_9, 3, var_11, 8, var_12, 13, var_13, 12, var_5 ] );
        }

        if ( isdefined( var_7.team ) )
        {
            var_15 = 0;

            if ( !var_1 && isdefined( var_7.pers["score"] ) )
                var_15 = var_7.pers["score"];

            _func_0485( var_8, var_15, var_7.team );
        }
    }

    for ( var_17 = 0; var_17 < level.teamnamelist.size; var_17++ )
    {
        var_18 = 0;

        if ( !var_1 )
            var_18 = scripts\mp\_gamescore::_id_0C0F( level.teamnamelist[var_17] );

        _func_0486( level.teamnamelist[var_17], var_18 );
    }

    _func_047E( var_1 );
}
