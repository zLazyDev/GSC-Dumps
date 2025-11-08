
_id_21FD()
{
    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
        {
            var_1 = "spawn_" + level._id_3D88[var_0];
            var_2 = "defeat_" + level._id_3D88[var_0];
            var_3 = "victory_" + level._id_3D88[var_0];
            var_4 = "winning_" + level._id_3D88[var_0];
            var_5 = "losing_" + level._id_3D88[var_0];
            game["music"][var_1] = _id_0495::_id_1E2E( "allies" ) + "spawn_music";
            game["music"][var_2] = _id_0495::_id_1E2E( "allies" ) + "defeat_music";
            game["music"][var_3] = _id_0495::_id_1E2E( "allies" ) + "victory_music";
            game["music"][var_4] = _id_0495::_id_1E2E( "allies" ) + "winning_music";
            game["music"][var_5] = _id_0495::_id_1E2E( "allies" ) + "losing_music";
            game["voice"][level._id_3D88[var_0]] = _id_0495::_id_1E2E( "allies" ) + "1mc_";
        }
    }
    else
    {
        game["music"]["spawn_allies"] = _id_0495::_id_1E2E( "allies" ) + "spawn_music";
        game["music"]["defeat_allies"] = _id_0495::_id_1E2E( "allies" ) + "defeat_music";
        game["music"]["victory_allies"] = _id_0495::_id_1E2E( "allies" ) + "victory_music";
        game["music"]["winning_allies"] = _id_0495::_id_1E2E( "allies" ) + "winning_music";
        game["music"]["losing_allies"] = _id_0495::_id_1E2E( "allies" ) + "losing_music";
        game["voice"]["allies"] = _id_0495::_id_1E2E( "allies" ) + "1mc_";
        game["music"]["spawn_axis"] = _id_0495::_id_1E2E( "axis" ) + "spawn_music";
        game["music"]["defeat_axis"] = _id_0495::_id_1E2E( "axis" ) + "defeat_music";
        game["music"]["victory_axis"] = _id_0495::_id_1E2E( "axis" ) + "victory_music";
        game["music"]["winning_axis"] = _id_0495::_id_1E2E( "axis" ) + "winning_music";
        game["music"]["losing_axis"] = _id_0495::_id_1E2E( "axis" ) + "losing_music";
        game["voice"]["axis"] = _id_0495::_id_1E2E( "axis" ) + "1mc_";
    }

    game["music"]["losing_time"] = "mp_time_running_out_losing";
    game["music"]["suspense"] = [];
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_01";
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_02";
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_03";
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_04";
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_05";
    game["music"]["suspense"][game["music"]["suspense"].size] = "mp_suspense_06";
    game["dialog"]["mission_success"] = "mission_success";
    game["dialog"]["mission_failure"] = "mission_fail";
    game["dialog"]["mission_draw"] = "draw";
    game["dialog"]["round_success"] = "encourage_win";
    game["dialog"]["round_failure"] = "encourage_lost";
    game["dialog"]["round_draw"] = "draw";
    game["dialog"]["timesup"] = "timesup";
    game["dialog"]["winning_time"] = "winning";
    game["dialog"]["losing_time"] = "losing";
    game["dialog"]["winning_score"] = "winning_fight";
    game["dialog"]["losing_score"] = "losing_fight";
    game["dialog"]["lead_lost"] = "lead_lost";
    game["dialog"]["lead_tied"] = "tied";
    game["dialog"]["lead_taken"] = "lead_taken";
    game["dialog"]["last_alive"] = "lastalive";
    game["dialog"]["boost"] = "boost";

    if ( !_func_0012( game["dialog"]["offense_obj"] ) )
        game["dialog"]["offense_obj"] = "boost";

    if ( !_func_0012( game["dialog"]["defense_obj"] ) )
        game["dialog"]["defense_obj"] = "boost";

    game["dialog"]["hardcore"] = "hardcore";
    game["dialog"]["highspeed"] = "highspeed";
    game["dialog"]["tactical"] = "tactical";
    game["dialog"]["challenge"] = "challengecomplete";
    game["dialog"]["promotion"] = "promotion";
    game["dialog"]["bomb_taken"] = "acheive_bomb";
    game["dialog"]["bomb_lost"] = "bomb_taken";
    game["dialog"]["bomb_defused"] = "bomb_defused";
    game["dialog"]["bomb_planted"] = "bomb_planted";
    game["dialog"]["obj_taken"] = "securedobj";
    game["dialog"]["obj_lost"] = "lostobj";
    game["dialog"]["obj_defend"] = "obj_defend";
    game["dialog"]["obj_destroy"] = "obj_destroy";
    game["dialog"]["obj_capture"] = "capture_obj";
    game["dialog"]["objs_capture"] = "capture_objs";
    game["dialog"]["hq_located"] = "hq_located";
    game["dialog"]["hq_enemy_captured"] = "hq_captured";
    game["dialog"]["hq_enemy_destroyed"] = "hq_destroyed";
    game["dialog"]["hq_secured"] = "hq_secured";
    game["dialog"]["hq_offline"] = "hq_offline";
    game["dialog"]["hq_online"] = "hq_online";
    game["dialog"]["move_to_new"] = "new_positions";
    game["dialog"]["push_forward"] = "pushforward";
    game["dialog"]["attack"] = "attack";
    game["dialog"]["defend"] = "defend";
    game["dialog"]["offense"] = "offense";
    game["dialog"]["defense"] = "defense";
    game["dialog"]["halftime"] = "halftime";
    game["dialog"]["overtime"] = "overtime";
    game["dialog"]["side_switch"] = "switching";
    game["dialog"]["flag_taken"] = "ourflag";
    game["dialog"]["flag_dropped"] = "ourflag_drop";
    game["dialog"]["flag_returned"] = "ourflag_return";
    game["dialog"]["flag_captured"] = "ourflag_capt";
    game["dialog"]["flag_getback"] = "getback_ourflag";
    game["dialog"]["enemy_flag_bringhome"] = "enemyflag_tobase";
    game["dialog"]["enemy_flag_taken"] = "enemyflag";
    game["dialog"]["enemy_flag_dropped"] = "enemyflag_drop";
    game["dialog"]["enemy_flag_returned"] = "enemyflag_return";
    game["dialog"]["enemy_flag_captured"] = "enemyflag_capt";
    game["dialog"]["got_flag"] = "achieve_flag";
    game["dialog"]["dropped_flag"] = "lost_flag";
    game["dialog"]["enemy_got_flag"] = "enemy_has_flag";
    game["dialog"]["enemy_dropped_flag"] = "enemy_dropped_flag";
    game["dialog"]["capturing_a"] = "capturing_a";
    game["dialog"]["capturing_b"] = "capturing_b";
    game["dialog"]["capturing_c"] = "capturing_c";
    game["dialog"]["captured_a"] = "capture_a";
    game["dialog"]["captured_b"] = "capture_c";
    game["dialog"]["captured_c"] = "capture_b";
    game["dialog"]["securing_a"] = "securing_a";
    game["dialog"]["securing_b"] = "securing_b";
    game["dialog"]["securing_c"] = "securing_c";
    game["dialog"]["secured_a"] = "secure_a";
    game["dialog"]["secured_b"] = "secure_b";
    game["dialog"]["secured_c"] = "secure_c";
    game["dialog"]["losing_a"] = "losing_a";
    game["dialog"]["losing_b"] = "losing_b";
    game["dialog"]["losing_c"] = "losing_c";
    game["dialog"]["lost_a"] = "lost_a";
    game["dialog"]["lost_b"] = "lost_b";
    game["dialog"]["lost_c"] = "lost_c";
    game["dialog"]["enemy_taking_a"] = "enemy_take_a";
    game["dialog"]["enemy_taking_b"] = "enemy_take_b";
    game["dialog"]["enemy_taking_c"] = "enemy_take_c";
    game["dialog"]["enemy_has_a"] = "enemy_has_a";
    game["dialog"]["enemy_has_b"] = "enemy_has_b";
    game["dialog"]["enemy_has_c"] = "enemy_has_c";
    game["dialog"]["lost_all"] = "take_positions";
    game["dialog"]["secure_all"] = "positions_lock";
    game["dialog"]["losing_target"] = "enemy_capture";
    game["dialog"]["lost_target"] = "lost_target";
    game["dialog"]["taking_target"] = "capturing_target";
    game["dialog"]["took_target"] = "achieve_target";
    game["dialog"]["defcon_raised"] = "defcon_raised";
    game["dialog"]["defcon_lowered"] = "defcon_lowered";
    game["dialog"]["one_minute_left"] = "one_minute";
    game["dialog"]["thirty_seconds_left"] = "thirty_seconds";
    game["dialog"]["destroy_sentry"] = "dest_sentrygun";
    game["music"]["nuke_music"] = "nuke_music";
    game["dialog"]["sentry_gone"] = "sentry_gone";
    game["dialog"]["sentry_destroyed"] = "sentry_destroyed";
    game["dialog"]["ti_gone"] = "ti_cancelled";
    game["dialog"]["ti_destroyed"] = "ti_blocked";
    game["dialog"]["ims_destroyed"] = "ims_destroyed";
    game["dialog"]["lbguard_destroyed"] = "lbguard_destroyed";
    game["dialog"]["ballistic_vest_destroyed"] = "ballistic_vest_destroyed";
    game["dialog"]["remote_sentry_destroyed"] = "remote_sentry_destroyed";
    game["dialog"]["sam_destroyed"] = "sam_destroyed";
    game["dialog"]["sam_gone"] = "sam_gone";
    game["dialog"]["backup_destroyed"] = "backup_destroyed";
    game["dialog"]["gpsb_destroyed"] = "gpsb_destroyed";
    game["dialog"]["radar_destroyed"] = "radar_destroyed";
    game["dialog"]["claymore_destroyed"] = "null";
    game["dialog"]["mine_destroyed"] = "null";
    level thread _id_2C54();
    level thread _id_2C48();
    level thread _id_2A3B();
    level thread _id_2C40();
    level thread _id_2C61();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
        var_0 thread _id_18BE();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );
    self waittill( "spawned_player" );

    if ( !level._id_3AB2 || level._id_3AB2 && !_func_0012( level._id_2DF6 ) )
    {
        if ( !self _meth_80E2() || self _meth_80E3() )
            self _meth_812A( game["music"]["spawn_" + self._id_0278] );

        if ( level._id_3AB2 )
            level._id_2DF6 = 1;
    }

    if ( _func_0012( game["dialog"]["gametype"] ) && ( !level._id_3AB2 || self == level._id_2EEE[0] ) )
    {
        if ( _func_0012( game["dialog"]["allies_gametype"] ) && self._id_0278 == "allies" )
            _id_0454::_id_262D( "allies_gametype" );
        else if ( _func_0012( game["dialog"]["axis_gametype"] ) && self._id_0278 == "axis" )
            _id_0454::_id_262D( "axis_gametype" );
        else if ( !self _meth_80E2() || self _meth_80E3() )
            _id_0454::_id_262D( "gametype" );
    }

    _id_0454::_id_1AC4( "prematch_done" );

    if ( self._id_0278 == game["attackers"] )
    {
        if ( !self _meth_80E2() || self _meth_80E3() )
            _id_0454::_id_262D( "offense_obj", "introboost" );
    }
    else if ( !self _meth_80E2() || self _meth_80E3() )
        _id_0454::_id_262D( "defense_obj", "introboost" );
}

_id_2C48()
{
    level endon( "game_ended" );
    level waittill( "last_alive", var_0 );

    if ( !_func_00E5( var_0 ) )
        return;

    var_0 _id_0454::_id_262D( "last_alive" );
}

_id_2C61()
{
    level waittill( "round_switch", var_0 );

    switch ( var_0 )
    {
        case "halftime":
            var_1 = level._id_2EEE;

            for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
            {
                var_2 = var_1[var_3];

                if ( var_2 _meth_80E2() && !var_2 _meth_80E3() )
                    continue;

                var_2 _id_0454::_id_262D( "halftime" );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            break;
        case "overtime":
            var_4 = level._id_2EEE;

            for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
            {
                var_2 = var_4[var_5];

                if ( var_2 _meth_80E2() && !var_2 _meth_80E3() )
                    continue;

                var_2 _id_0454::_id_262D( "overtime" );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            break;
        default:
            var_6 = level._id_2EEE;

            for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
            {
                var_2 = var_6[var_7];

                if ( var_2 _meth_80E2() && !var_2 _meth_80E3() )
                    continue;

                var_2 _id_0454::_id_262D( "side_switch" );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            break;
    }
}

_id_2C40()
{
    level thread _id_32C5();
    level thread _id_1AD3();
    level waittill( "game_win", var_0 );

    if ( level._id_3D7E )
    {
        if ( level._id_3AB2 )
        {
            if ( var_0 == "allies" )
                _id_0454::_id_2F39( game["music"]["victory_allies"], "allies" );
            else if ( var_0 == "axis" )
                _id_0454::_id_2F39( game["music"]["victory_axis"], "axis" );
            else
                _id_0454::_id_2F39( game["music"]["nuke_music"] );
        }
        else if ( var_0 == "allies" )
        {
            _id_0454::_id_2F39( game["music"]["victory_allies"], "allies" );
            _id_0454::_id_2F39( game["music"]["defeat_axis"], "axis" );
        }
        else if ( var_0 == "axis" )
        {
            _id_0454::_id_2F39( game["music"]["victory_axis"], "axis" );
            _id_0454::_id_2F39( game["music"]["defeat_allies"], "allies" );
        }
        else
            _id_0454::_id_2F39( game["music"]["nuke_music"] );
    }
    else
    {
        var_1 = level._id_2EEE;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( var_2 _meth_80E2() && !var_2 _meth_80E3() )
                continue;

            if ( var_2._id_01BC["team"] != "allies" && var_2._id_01BC["team"] != "axis" )
            {
                var_2 _meth_812A( game["music"]["nuke_music"] );
                continue;
            }

            if ( _func_0012( var_0 ) && _func_00F1( var_0 ) && var_2 == var_0 )
            {
                var_2 _meth_812A( game["music"]["victory_" + var_2._id_01BC["team"]] );
                continue;
            }

            if ( !level._id_3AB2 )
                var_2 _meth_812A( game["music"]["defeat_" + var_2._id_01BC["team"]] );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_32C5()
{
    level waittill( "round_win", var_0 );
    var_1 = level._id_32BD / 4;

    if ( var_1 > 0 )
        wait( var_1 );

    if ( !_func_0012( var_0 ) || _func_00F1( var_0 ) )
        return;

    if ( var_0 == "allies" )
    {
        _id_0454::_id_2626( "round_success", "allies" );
        _id_0454::_id_2626( "round_failure", "axis" );
    }
    else if ( var_0 == "axis" )
    {
        _id_0454::_id_2626( "round_success", "axis" );
        _id_0454::_id_2626( "round_failure", "allies" );
    }
}

_id_1AD3()
{
    level waittill( "game_win", var_0 );
    var_1 = level._id_2F72 / 2;

    if ( var_1 > 0 )
        wait( var_1 );

    if ( !_func_0012( var_0 ) || _func_00F1( var_0 ) )
        return;

    if ( var_0 == "allies" )
    {
        _id_0454::_id_2626( "mission_success", "allies" );
        _id_0454::_id_2626( "mission_failure", "axis" );
    }
    else if ( var_0 == "axis" )
    {
        _id_0454::_id_2626( "mission_success", "axis" );
        _id_0454::_id_2626( "mission_failure", "allies" );
    }
    else
        _id_0454::_id_2626( "mission_draw" );
}

_id_2A3B()
{
    level endon( "game_ended" );

    if ( !level._id_1FB0 )
        thread _id_3C9A();

    level waittill( "match_ending_soon", var_0 );

    if ( _id_0454::_id_1E54( "roundlimit" ) == 1 || game["roundsPlayed"] == _id_0454::_id_1E54( "roundlimit" ) - 1 )
    {
        if ( !level._id_3AB2 )
        {
            if ( var_0 == "time" )
            {
                if ( level._id_3D7E )
                {
                    if ( game["teamScores"]["allies"] > game["teamScores"]["axis"] )
                    {
                        if ( !level._id_1FB0 )
                        {
                            _id_0454::_id_2F39( game["music"]["winning_allies"], "allies" );
                            _id_0454::_id_2F39( game["music"]["losing_axis"], "axis" );
                        }

                        _id_0454::_id_2626( "winning_time", "allies" );
                        _id_0454::_id_2626( "losing_time", "axis" );
                    }
                    else if ( game["teamScores"]["axis"] > game["teamScores"]["allies"] )
                    {
                        if ( !level._id_1FB0 )
                        {
                            _id_0454::_id_2F39( game["music"]["winning_axis"], "axis" );
                            _id_0454::_id_2F39( game["music"]["losing_allies"], "allies" );
                        }

                        _id_0454::_id_2626( "winning_time", "axis" );
                        _id_0454::_id_2626( "losing_time", "allies" );
                    }
                }
                else
                {
                    if ( !level._id_1FB0 )
                        _id_0454::_id_2F39( game["music"]["losing_time"] );

                    _id_0454::_id_2626( "timesup" );
                }
            }
            else if ( var_0 == "score" )
            {
                if ( level._id_3D7E )
                {
                    if ( game["teamScores"]["allies"] > game["teamScores"]["axis"] )
                    {
                        if ( !level._id_1FB0 )
                        {
                            _id_0454::_id_2F39( game["music"]["winning_allies"], "allies" );
                            _id_0454::_id_2F39( game["music"]["losing_axis"], "axis" );
                        }

                        _id_0454::_id_2626( "winning_score", "allies" );
                        _id_0454::_id_2626( "losing_score", "axis" );
                    }
                    else if ( game["teamScores"]["axis"] > game["teamScores"]["allies"] )
                    {
                        if ( !level._id_1FB0 )
                        {
                            _id_0454::_id_2F39( game["music"]["winning_axis"], "axis" );
                            _id_0454::_id_2F39( game["music"]["losing_allies"], "allies" );
                        }

                        _id_0454::_id_2626( "winning_score", "axis" );
                        _id_0454::_id_2626( "losing_score", "allies" );
                    }
                }
                else
                {
                    var_1 = _id_0478::_id_1CE1();
                    var_2 = _id_0478::_id_1D2C();
                    var_3[0] = var_1;

                    if ( !level._id_1FB0 )
                    {
                        var_1 _meth_812A( game["music"]["winning_" + var_1._id_01BC["team"]] );
                        var_4 = level._id_2EEE;

                        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
                        {
                            var_5 = var_4[var_6];

                            if ( var_5 == var_1 )
                                continue;

                            var_5 _meth_812A( game["music"]["losing_" + var_5._id_01BC["team"]] );
                        }

                        __asm_var_clear( 2 )
                        __asm_var_clear( 0 )
                    }

                    var_1 _id_0454::_id_262D( "winning_score" );
                    _id_0454::_id_262F( "losing_score", var_2 );
                }
            }

            level waittill( "match_ending_very_soon" );
            _id_0454::_id_2626( "timesup" );
        }
    }
    else
    {
        if ( !level._id_1FB0 )
            _id_0454::_id_2F39( game["music"]["losing_allies"] );

        _id_0454::_id_2626( "timesup" );
    }
}

_id_3C9A()
{
    level endon( "game_ended" );
    level endon( "match_ending_soon" );

    if ( _func_0012( level._id_2ADD ) && level._id_2ADD )
        return;

    var_0 = game["music"]["suspense"].size;
    wait 120;

    for (;;)
    {
        wait( _func_003E( 60, 120 ) );
        _id_0454::_id_2F39( game["music"]["suspense"][_func_003B( var_0 )] );
    }
}

_id_18BE()
{
    self waittill( "showing_final_killcam" );
}
