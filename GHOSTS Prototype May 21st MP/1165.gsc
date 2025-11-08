
_id_21FD()
{
    level._id_336C = [];
    level._id_44E7 = _func_001D( "scr_xpscale" );

    if ( level._id_44E7 > 4 || level._id_44E7 < 0 )
        _func_0107( 0 );

    level._id_44E7 = _func_0048( level._id_44E7, 4 );
    level._id_44E7 = _func_0049( level._id_44E7, 0 );
    level.teamxpscale["axis"] = 1;
    level.teamxpscale["allies"] = 1;
    level._id_30C6 = [];
    level._id_448A = [];
    _func_0077( "white" );
    _func_0078( &"RANK_PLAYER_WAS_PROMOTED_N" );
    _func_0078( &"RANK_PLAYER_WAS_PROMOTED" );
    _func_0078( &"RANK_WEAPON_WAS_PROMOTED" );
    _func_0078( &"RANK_PROMOTED" );
    _func_0078( &"RANK_PROMOTED_WEAPON" );
    _func_0078( &"MP_MINUS" );
    _func_0078( &"MP_PLUS" );
    _func_0078( &"RANK_ROMANI" );
    _func_0078( &"RANK_ROMANII" );
    _func_0078( &"RANK_ROMANIII" );
    _func_0078( &"SPLASHES_LONGSHOT" );
    _func_0078( &"SPLASHES_PROXIMITYASSIST" );
    _func_0078( &"SPLASHES_PROXIMITYKILL" );
    _func_0078( &"SPLASHES_EXECUTION" );
    _func_0078( &"SPLASHES_AVENGER" );
    _func_0078( &"SPLASHES_ASSISTEDSUICIDE" );
    _func_0078( &"SPLASHES_DEFENDER" );
    _func_0078( &"SPLASHES_POSTHUMOUS" );
    _func_0078( &"SPLASHES_REVENGE" );
    _func_0078( &"SPLASHES_DOUBLEKILL" );
    _func_0078( &"SPLASHES_TRIPLEKILL" );
    _func_0078( &"SPLASHES_MULTIKILL" );
    _func_0078( &"SPLASHES_BUZZKILL" );
    _func_0078( &"SPLASHES_COMEBACK" );
    _func_0078( &"SPLASHES_KNIFETHROW" );
    _func_0078( &"SPLASHES_ONE_SHOT_KILL" );

    if ( level._id_3D7E )
    {
        _id_3144( "kill", 100 );
        _id_3144( "headshot", 100 );
        _id_3144( "assist", 20 );
        _id_3144( "proximityassist", 20 );
        _id_3144( "proximitykill", 20 );
        _id_3144( "suicide", 0 );
        _id_3144( "teamkill", 0 );
    }
    else
    {
        _id_3144( "kill", 50 );
        _id_3144( "headshot", 50 );
        _id_3144( "assist", 0 );
        _id_3144( "suicide", 0 );
        _id_3144( "teamkill", 0 );
    }

    _id_3144( "win", 1 );
    _id_3144( "loss", 0.5 );
    _id_3144( "tie", 0.75 );
    _id_3144( "capture", 300 );
    _id_3144( "defend", 300 );
    _id_3144( "challenge", 2500 );
    level._id_27EE = _func_0045( _func_00BA( "mp/rankTable.csv", 0, "maxrank", 1 ) );
    level._id_27EC = _func_0045( _func_00BA( "mp/rankTable.csv", 0, "maxprestige", 1 ) );
    var_0 = 0;
    var_1 = 0;

    for ( var_0 = 0; var_0 <= _func_0048( 10, level._id_27EC ); var_0++ )
    {
        for ( var_1 = 0; var_1 <= level._id_27EE; var_1++ )
            _func_0077( _func_00BA( "mp/rankIconTable.csv", 0, var_1, var_0 + 1 ) );
    }

    var_2 = 0;

    for ( var_3 = _func_00BA( "mp/rankTable.csv", 0, var_2, 1 ); _func_0012( var_3 ) && var_3 != ""; var_3 = _func_00BA( "mp/rankTable.csv", 0, var_2, 1 ) )
    {
        level._id_30C6[var_2][1] = _func_00BA( "mp/rankTable.csv", 0, var_2, 1 );
        level._id_30C6[var_2][2] = _func_00BA( "mp/rankTable.csv", 0, var_2, 2 );
        level._id_30C6[var_2][3] = _func_00BA( "mp/rankTable.csv", 0, var_2, 3 );
        level._id_30C6[var_2][7] = _func_00BA( "mp/rankTable.csv", 0, var_2, 7 );
        _func_0078( _func_00BC( "mp/rankTable.csv", 0, var_2, 16 ) );
        var_2++;
    }

    var_4 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", 0, "maxrank", 1 ) );

    for ( var_5 = 0; var_5 < var_4 + 1; var_5++ )
    {
        level._id_448A[var_5][1] = _func_00BA( "mp/weaponRankTable.csv", 0, var_5, 1 );
        level._id_448A[var_5][2] = _func_00BA( "mp/weaponRankTable.csv", 0, var_5, 2 );
        level._id_448A[var_5][3] = _func_00BA( "mp/weaponRankTable.csv", 0, var_5, 3 );
    }

    _id_0485::_id_0D1A();
    level thread _id_2D3A();
    level thread _id_2C54();
}

_id_2D3A()
{
    level endon( "game_ended" );

    while ( !_func_0012( level._id_2EEE ) || !level._id_2EEE.size )
        wait 0.05;

    if ( !_id_0454::_id_27B1() )
    {
        if ( _func_001C( "mapname" ) == "mp_rust" && _func_003B( 1000 ) == 999 )
            level._id_2D39 = level._id_2EEE[0]._id_0186;
    }
    else if ( _func_001C( "scr_patientZero" ) != "" )
        level._id_2D39 = _func_001C( "scr_patientZero" );
}

_id_2431( var_0 )
{
    if ( _func_0012( level._id_336C[var_0] ) )
        return 1;
    else
        return 0;
}

_id_3144( var_0, var_1 )
{
    level._id_336C[var_0]["value"] = var_1;
}

_id_1DD7( var_0 )
{
    var_1 = "scr_" + level._id_1AD1 + "_score_" + var_0;

    if ( _func_001C( var_1 ) != "" )
        return _func_001D( var_1 );
    else
        return level._id_336C[var_0]["value"];
}

_id_1DD6( var_0 )
{
    return level._id_336C[var_0]["label"];
}

_id_1DC0( var_0 )
{
    return _func_0045( level._id_30C6[var_0][2] );
}

_id_1E63( var_0 )
{
    return _func_0045( level._id_448A[var_0][1] );
}

_id_1DC1( var_0 )
{
    return _func_0045( level._id_30C6[var_0][3] );
}

_id_1E64( var_0 )
{
    return _func_0045( level._id_448A[var_0][2] );
}

_id_1DBF( var_0 )
{
    return _func_0045( level._id_30C6[var_0][7] );
}

_id_1E62( var_0 )
{
    return _func_0045( level._id_448A[var_0][3] );
}

_id_1DBC( var_0 )
{
    return _func_00BC( "mp/rankTable.csv", 0, var_0, 16 );
}

_id_1DBD( var_0, var_1 )
{
    return _func_00BA( "mp/rankIconTable.csv", 0, var_0, var_1 + 1 );
}

_id_1DBE( var_0 )
{
    return _func_0045( _func_00BA( "mp/rankTable.csv", 0, var_0, 13 ) );
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_01BC["participation"] = 0;
        var_0._id_44E9 = 0;
        var_0._id_0B76 = 0;
        var_0._id_2F70 = 0;

        if ( !_func_0012( var_0._id_01BC["postGameChallenges"] ) )
            var_0 _meth_8133( "ui_challenge_1_ref", "", "ui_challenge_2_ref", "", "ui_challenge_3_ref", "", "ui_challenge_4_ref", "", "ui_challenge_5_ref", "", "ui_challenge_6_ref", "", "ui_challenge_7_ref", "" );

        var_0 _meth_8132( "ui_promotion", 0 );

        if ( !_func_0012( var_0._id_01BC["summary"] ) )
        {
            var_0._id_01BC["summary"] = [];
            var_0._id_01BC["summary"]["xp"] = 0;
            var_0._id_01BC["summary"]["score"] = 0;
            var_0._id_01BC["summary"]["challenge"] = 0;
            var_0._id_01BC["summary"]["match"] = 0;
            var_0._id_01BC["summary"]["misc"] = 0;
            var_0 _meth_8132( "player_summary_xp", "0" );
            var_0 _meth_8132( "player_summary_score", "0" );
            var_0 _meth_8132( "player_summary_challenge", "0" );
            var_0 _meth_8132( "player_summary_match", "0" );
            var_0 _meth_8132( "player_summary_misc", "0" );
        }

        var_0 _meth_8132( "ui_opensummary", 0 );
        var_0 thread _id_0485::_id_40BD();
        var_0._id_1821[0] = 0;
        var_0._id_44DF = [];
        var_0._id_213D = var_0 _id_1140();
        var_0._id_213C = var_0 _id_113F();
        var_0 thread _id_2C5C();
        var_0 thread _id_2C46();
        var_0 thread _id_2C45();
        var_0 thread _id_36C3();
        var_0 thread _id_2C58();

        if ( var_0 _meth_80B2( "prestigeDoubleXp" ) )
            var_0._id_2F9E = 1;
        else
            var_0._id_2F9E = 0;

        if ( var_0 _meth_80B2( "prestigeDoubleWeaponXp" ) )
        {
            var_0._id_2F9D = 1;
            continue;
        }

        var_0._id_2F9D = 0;
    }
}

_id_36C3()
{
    self endon( "disconnect" );

    for (;;)
    {
        wait 30;

        if ( !self._id_1FDD )
            continue;

        _id_0488::_id_3B9D( "gamesPlayed", 1 );
        break;
    }
}

_id_2C46()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_team" );
        thread _id_31EF();
    }
}

_id_2C45()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "joined_spectators" );
        thread _id_31EF();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( !level._id_30C3 )
            self._id_01BC["rankxp"] = 0;
        else if ( !_func_0161( self ) )
            self._id_01BC["rankxp"] = self _meth_80B2( "characterXP", self._id_0EF1 );
        else
            self._id_01BC["rankxp"] = _id_0454::get_rank_xp_for_bot();

        if ( self._id_01BC["rankxp"] < 0 )
            self._id_01BC["rankxp"] = 0;

        var_0 = _id_1DBA( _id_1DC2() );
        self._id_01BC["rank"] = var_0;
        var_1 = _id_1DA7();
        self _meth_80D7( var_0, var_1 );
        self._id_01BC["prestige"] = var_1;

        if ( self._id_0F51 < level._id_27E2 )
        {
            _func_011F( "players", self._id_0F51, "rank", var_0 );
            _func_011F( "players", self._id_0F51, "Prestige", var_1 );
        }
    }
}

_id_2C58()
{
    self endon( "disconnect" );

    for (;;)
    {
        _id_0362::_id_435E( "giveLoadout", "changed_kit" );

        if ( _func_006C( self._id_0EF0, "custom" ) )
        {
            if ( !level._id_30C3 )
            {
                self._id_01BC["rankxp"] = 0;
                continue;
            }

            if ( _func_0161( self ) )
            {
                self._id_01BC["rankxp"] = 0;
                continue;
            }

            self._id_01BC["rankxp"] = self _meth_80B2( "characterXP", self._id_0EF1 );
        }
    }
}

_id_32C4( var_0 )
{
    if ( _func_0045( var_0 ) != var_0 )
        return _func_0045( var_0 + 1 );
    else
        return _func_0045( var_0 );
}

_id_1EAD( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "disconnect" );
    var_6 = "none";

    if ( _func_0012( self._id_01AB ) && !_func_01E8( self ) )
        self._id_01AB _id_1EAD( var_0, var_1, var_2, var_3, var_4, var_5 );

    if ( !_func_01E8( self ) )
    {
        if ( _func_0012( self._id_0FD5 ) )
            self._id_0FD5 _id_1EAD( var_0, var_1, var_2, var_3, var_4, var_5 );
    }

    if ( !_func_00F1( self ) )
        return;

    if ( !_id_0454::_id_30C5() )
    {
        if ( var_0 == "assist" )
        {
            if ( _func_0012( self._id_3D09 ) )
                self._id_3D09 = undefined;
            else
            {
                var_7 = &"MP_ASSIST";

                if ( _id_0454::_id_0536( "specialty_assists" ) )
                {
                    if ( !( self._id_01BC["assistsToKill"] % 2 ) )
                        var_7 = &"MP_ASSIST_TO_KILL";
                }

                thread _id_44DC( var_7 );
            }
        }

        return;
    }

    if ( !_func_0012( level.forceranking ) || !level.forceranking )
    {
        if ( level._id_3D7E && ( !level._id_3D80["allies"] || !level._id_3D80["axis"] ) )
            return;
        else if ( !level._id_3D7E && level._id_3D80["allies"] + level._id_3D80["axis"] < 2 )
            return;
        else if ( _func_0012( level._id_1463 ) && level._id_1463 )
            return;
    }

    if ( !_func_0012( var_1 ) )
        var_1 = _id_1DD7( var_0 );

    if ( !_func_0012( self._id_44DF[var_0] ) )
        self._id_44DF[var_0] = 0;

    var_8 = var_1;

    if ( _func_0012( var_5 ) && _id_0454::_id_1E36() > 90000.0 )
    {
        var_9 = self;

        if ( level._id_3D7E )
        {
            var_10 = _id_0362::array_sort_with_func( level.teamlist[_id_0454::_id_1D71( var_9._id_0278 )], ::is_score_a_greater_than_b );
            var_11 = _id_0362::array_sort_with_func( level.teamlist[var_9._id_0278], ::is_score_a_greater_than_b );

            if ( _func_0012( var_10[0] ) && var_5 == var_10[0] )
            {
                if ( _func_0012( var_11[1] ) && var_9._id_01EF < var_11[1]._id_01EF )
                {
                    var_8 *= 2.0;
                    var_9 thread _id_44DC( &"MP_FIRST_PLACE_KILL" );
                }
            }
            else if ( _func_0012( var_10[1] ) && var_5 == var_10[1] )
            {
                if ( _func_0012( var_11[2] ) && var_9._id_01EF < var_11[2]._id_01EF )
                {
                    var_8 *= 1.5;
                    var_9 thread _id_44DC( &"MP_SECOND_PLACE_KILL" );
                }
            }
        }
        else
        {
            var_10 = _id_0362::array_sort_with_func( level._id_2EEE, ::is_score_a_greater_than_b );

            if ( _func_0012( var_10[0] ) && var_5 == var_10[0] )
            {
                if ( _func_0012( var_10[1] ) && var_9._id_01EF < var_10[1]._id_01EF )
                {
                    var_8 *= 2.0;
                    var_9 thread _id_44DC( &"MP_FIRST_PLACE_KILL" );
                }
            }
            else if ( _func_0012( var_10[1] ) && var_5 == var_10[1] )
            {
                if ( _func_0012( var_10[2] ) && var_9._id_01EF < var_10[2]._id_01EF )
                {
                    var_8 *= 1.5;
                    var_9 thread _id_44DC( &"MP_SECOND_PLACE_KILL" );
                }
            }
            else if ( _func_0012( var_10[2] ) && var_5 == var_10[2] )
            {
                if ( _func_0012( var_10[2] ) && var_9._id_01EF < var_10[2]._id_01EF )
                {
                    var_8 *= 1.5;
                    var_9 thread _id_44DC( &"MP_THIRD_PLACE_KILL" );
                }
            }
        }

        var_12 = var_9._id_01BC["cur_kill_streak"];

        if ( var_12 > 2 )
        {
            if ( !( var_12 % 5 ) )
                var_9 thread _id_0454::_id_3D8C( "callout_kill_streaking", var_9, undefined, var_12 );
        }
    }

    var_13 = 0;
    var_14 = 0;

    switch ( var_0 )
    {
        case "shield_damage":
        case "headshot":
        case "kill":
            var_8 *= self._id_44E8;
        case "team_restock":
        case "jugg_on_jugg":
        case "kill_juggernaut":
        case "kill_as_juggernaut":
        case "got_juggernaut":
        case "dropped_enemy_gun_rank":
        case "gained_gun_rank":
        case "final_rogue":
        case "survivor":
        case "draft_rogue":
        case "kill_carrier":
        case "kill_bonus":
        case "team_assist":
        case "tags_retrieved":
        case "kill_denied":
        case "kill_confirmed":
        case "defuse":
        case "save":
        case "plant":
        case "pickup":
        case "obj_return":
        case "assist":
        case "defend":
        case "capture":
        case "teamkill":
        case "assault":
        case "suicide":
        case "destroy":
            if ( _id_0454::_id_1CD2() > 0 && var_0 != "shield_damage" )
            {
                if ( !_func_0012( level.skiplivesxpscalar ) || !level.skiplivesxpscalar )
                {
                    var_15 = _func_0049( 1, _func_0045( 10 / _id_0454::_id_1CD2() ) );
                    var_8 = _func_0045( var_8 * var_15 );
                }
            }

            var_16 = 0;
            var_17 = 0;

            if ( self._id_2F9E )
            {
                var_18 = self _meth_80B2( "prestigeDoubleXpTimePlayed" );

                if ( var_18 >= self._id_0CEB["prestigeDoubleXpMaxTimePlayed"] )
                {
                    self _meth_80B7( "prestigeDoubleXp", 0 );
                    self _meth_80B7( "prestigeDoubleXpTimePlayed", 0 );
                    self _meth_80B7( "prestigeDoubleXpMaxTimePlayed", 0 );
                    self._id_2F9E = 0;
                }
                else
                    var_17 = 2;
            }

            if ( !self._id_2F9E )
            {
                for ( var_19 = 0; var_19 < 3; var_19++ )
                {
                    if ( self _meth_80B2( "xpMultiplierTimePlayed", var_19 ) < self._id_0CE9["xpMaxMultiplierTimePlayed"][var_19] )
                        var_16 += _func_0045( self _meth_80B2( "xpMultiplier", var_19 ) );
                }
            }

            if ( var_17 > 0 )
                var_8 = _func_0045( var_8 * var_17 );
            else if ( var_16 > 0 )
                var_8 = _func_0045( var_8 * var_16 );

            var_8 = _func_0045( var_8 * level._id_44E7 * level.teamxpscale[self._id_0278] );

            if ( _func_0012( level._id_2B64 ) && level._id_2B64 )
            {
                if ( level._id_3D7E && level._id_2B6B._id_0278 == self._id_0278 )
                    var_8 *= level._id_2B6B._id_44E6;
                else if ( !level._id_3D7E && level._id_2B6B._id_01C2 == self )
                    var_8 *= level._id_2B6B._id_44E6;

                var_8 = _func_0045( var_8 );
            }

            var_20 = _id_1DCD( var_8 );
            var_8 += var_20;

            if ( var_20 > 0 )
            {
                if ( _id_2404( var_8 ) )
                    thread _id_047F::_id_3AA9( "rested_done" );

                var_14 = 1;
            }

            break;
        case "challenge":
            var_16 = 0;

            if ( self _meth_80B2( "challengeXPMultiplierTimePlayed", 0 ) < self._id_0CE9["challengeXPMaxMultiplierTimePlayed"][0] )
            {
                var_16 += _func_0045( self _meth_80B2( "challengeXPMultiplier", 0 ) );

                if ( var_16 > 0 )
                    var_8 = _func_0045( var_8 * var_16 );
            }

            break;
    }

    if ( !var_14 )
    {
        if ( self _meth_80B2( "restXPGoal" ) > _id_1DC2() )
            self _meth_80B7( "restXPGoal", self _meth_80B2( "restXPGoal" ) + var_8 );
    }

    var_21 = _id_1DC2();
    self._id_44DF[var_0] += var_8;
    _id_21D5( var_8 );

    if ( _id_0454::_id_30C5() && _id_4101( var_21 ) )
        thread _id_4102();

    _id_3CE8();
    var_22 = _id_0485::_id_248B( var_4 );

    if ( var_22 )
        var_2 = self _meth_80F3();

    if ( var_0 == "shield_damage" )
    {
        var_2 = self _meth_80F3();
        var_3 = "MOD_MELEE";
    }

    if ( _id_4490( var_2, var_3 ) || var_22 )
    {
        var_23 = _func_0070( var_2, "_" );

        if ( var_23[0] == "iw5" || var_23[0] == "iw6" )
            var_24 = var_23[0] + "_" + var_23[1];
        else if ( var_23[0] == "alt" )
            var_24 = var_23[1] + "_" + var_23[2];
        else
            var_24 = var_23[0];

        if ( var_23[0] == "gl" )
            var_24 = var_23[1];

        if ( self _meth_80B1( var_24 ) )
        {
            if ( self._id_2FC7 == var_2 || self._id_3556 == var_2 || _func_009E( self._id_2FC7 ) == var_2 || _func_0012( self._id_3E1E ) && _func_0012( self._id_3E1E[var_2] ) )
            {
                var_25 = _id_1E65( var_24 );

                switch ( var_0 )
                {
                    case "kill":
                        var_26 = 100;
                        break;
                    default:
                        var_26 = var_1;
                        break;
                }

                if ( self._id_2F9D )
                {
                    var_27 = self _meth_80B2( "prestigeDoubleWeaponXpTimePlayed" );

                    if ( var_27 >= self._id_0CEB["prestigeDoubleWeaponXpMaxTimePlayed"] )
                    {
                        self _meth_80B7( "prestigeDoubleWeaponXp", 0 );
                        self _meth_80B7( "prestigeDoubleWeaponXpTimePlayed", 0 );
                        self _meth_80B7( "prestigeDoubleWeaponXpMaxTimePlayed", 0 );
                        self._id_2F9D = 0;
                    }
                    else
                        var_26 *= 2;
                }

                if ( self _meth_80B2( "weaponXPMultiplierTimePlayed", 0 ) < self._id_0CE9["weaponXPMaxMultiplierTimePlayed"][0] )
                {
                    var_28 = _func_0045( self _meth_80B2( "weaponXPMultiplier", 0 ) );

                    if ( var_28 > 0 )
                        var_26 *= var_28;
                }

                var_29 = var_25 + var_26;

                if ( !_id_248E( var_24 ) )
                {
                    var_30 = _id_1E5F( var_24 );

                    if ( var_29 > var_30 )
                    {
                        var_29 = var_30;
                        var_26 = var_30 - var_25;
                    }

                    if ( !_func_0012( self._id_4495 ) )
                    {
                        self._id_4495 = [];
                        self._id_449A = [];
                    }

                    var_31 = 0;
                    var_32 = 999;

                    for ( var_19 = 0; var_19 < self._id_4495.size; var_19++ )
                    {
                        if ( self._id_4495[var_19] == var_24 )
                        {
                            var_31 = 1;
                            var_32 = var_19;
                        }
                    }

                    if ( var_31 )
                        self._id_449A[var_32] += var_26;
                    else
                    {
                        self._id_4495[self._id_4495.size] = var_24;
                        self._id_449A[self._id_449A.size] = var_26;
                    }

                    self _meth_80B7( "weaponXP", var_24, var_29 );
                    _id_044A::_id_2705( var_24, "XP", var_26 );
                    _id_0454::_id_21D3( "weaponxpearned", var_26 );

                    if ( _id_0454::_id_30C5() && _id_4130( var_29, var_24 ) && !_id_0454::is_aliens() )
                        thread _id_4131();
                }
            }
        }
    }

    if ( !level._id_1FB0 )
    {
        if ( var_0 == "teamkill" )
            thread _id_44E5( 0 - _id_1DD7( "kill" ), 0, ( 1, 0, 0 ), 0 );
        else
        {
            var_33 = ( 1, 1, 0.5 );

            if ( var_14 )
                var_33 = ( 1, 0.65, 0 );

            thread _id_44E5( var_8, var_13, var_33, 0 );

            if ( var_0 == "assist" )
            {
                if ( _func_0012( self._id_3D09 ) )
                    self._id_3D09 = undefined;
                else
                {
                    var_7 = &"MP_ASSIST";

                    if ( level._id_1AD1 == "cranked" )
                    {
                        if ( _func_0012( self._id_107C ) )
                            var_7 = &"SPLASHES_ASSIST_CRANKED";
                    }

                    if ( _id_0454::_id_0536( "specialty_assists" ) )
                    {
                        if ( !( self._id_01BC["assistsToKill"] % 2 ) )
                            var_7 = &"MP_ASSIST_TO_KILL";
                    }

                    thread _id_44DC( var_7 );
                }
            }
        }
    }

    switch ( var_0 )
    {
        case "team_restock":
        case "jugg_on_jugg":
        case "kill_juggernaut":
        case "kill_as_juggernaut":
        case "got_juggernaut":
        case "dropped_enemy_gun_rank":
        case "gained_gun_rank":
        case "final_rogue":
        case "survivor":
        case "draft_rogue":
        case "kill_carrier":
        case "kill_bonus":
        case "team_assist":
        case "tags_retrieved":
        case "kill_denied":
        case "kill_confirmed":
        case "defuse":
        case "plant":
        case "pickup":
        case "obj_return":
        case "assist":
        case "defend":
        case "capture":
        case "teamkill":
        case "headshot":
        case "kill":
        case "assault":
        case "suicide":
            self._id_01BC["summary"]["score"] += var_8;
            self._id_01BC["summary"]["xp"] += var_8;
            break;
        case "loss":
        case "win":
        case "tie":
            self._id_01BC["summary"]["match"] += var_8;
            self._id_01BC["summary"]["xp"] += var_8;
            break;
        case "challenge":
            self._id_01BC["summary"]["challenge"] += var_8;
            self._id_01BC["summary"]["xp"] += var_8;
            break;
        default:
            self._id_01BC["summary"]["misc"] += var_8;
            self._id_01BC["summary"]["xp"] += var_8;
            break;
    }
}

is_score_a_greater_than_b( var_0, var_1 )
{
    return var_0._id_01EF > var_1._id_01EF;
}

_id_4490( var_0, var_1 )
{
    if ( self _meth_80B1( "cac" ) && !_id_0454::_id_23F6() && _func_0012( var_0 ) && _func_0012( var_1 ) && !_id_0454::_id_2401( var_0 ) )
    {
        if ( _id_0454::_id_23A8( var_1 ) )
            return 1;

        if ( _func_008B( var_1 ) || var_1 == "MOD_IMPACT" )
        {
            if ( _id_0454::_id_1E5B( var_0 ) == "weapon_projectile" || _id_0454::_id_1E5B( var_0 ) == "weapon_assault" )
                return 1;
        }

        if ( var_1 == "MOD_MELEE" )
        {
            if ( _id_0454::_id_1E5B( var_0 ) == "weapon_riot" )
                return 1;
        }
    }

    return 0;
}

_id_0E6E( var_0, var_1 )
{
    var_2 = 1.2;

    if ( _func_0012( var_0 ) && _func_0012( self._id_0E6D ) )
    {
        switch ( _id_0454::_id_1E5B( var_0 ) )
        {
            case "weapon_smg":
                if ( self._id_0E6D == "charactertype_smg" )
                    var_1 *= var_2;

                break;
            case "weapon_assault":
                if ( self._id_0E6D == "charactertype_assault" )
                    var_1 *= var_2;

                break;
            case "weapon_shotgun":
                if ( self._id_0E6D == "charactertype_shotgun" )
                    var_1 *= var_2;

                break;
            case "weapon_dmr":
                if ( self._id_0E6D == "charactertype_dmr" )
                    var_1 *= var_2;

                break;
            case "weapon_sniper":
                if ( self._id_0E6D == "charactertype_sniper" )
                    var_1 *= var_2;

                break;
            case "weapon_lmg":
                if ( self._id_0E6D == "charactertype_lmg" )
                    var_1 *= var_2;

                break;
            default:
                break;
        }
    }

    return _func_0045( var_1 );
}

_id_4101( var_0 )
{
    var_1 = _id_1DB9();

    if ( var_1 == self._id_01BC["rank"] || self._id_01BC["rank"] == level._id_27EE )
        return 0;

    var_2 = self._id_01BC["rank"];
    self._id_01BC["rank"] = var_1;
    self _meth_80D7( var_1 );
    return 1;
}

_id_4130( var_0, var_1 )
{
    var_2 = _id_1E60( var_1 );

    if ( var_2 == self _meth_80B2( "weaponRank", var_1 ) )
        return 0;

    self._id_01BC["weaponRank"] = var_2;
    self _meth_80B7( "weaponRank", var_1, var_2 );
    thread _id_0485::_id_27A7( var_1 );
    return 1;
}

_id_4102()
{
    self endon( "disconnect" );
    self notify( "update_rank" );
    self endon( "update_rank" );
    var_0 = self._id_01BC["team"];

    if ( !_func_0012( var_0 ) )
        return;

    if ( !_id_0454::_id_265F( "game_over" ) )
        level _id_0362::_id_4385( "game_over", 0.25 );

    var_1 = _id_1DBC( self._id_01BC["rank"] );
    var_2 = level._id_30C6[self._id_01BC["rank"]][1];
    var_3 = _func_0045( var_2[var_2.size - 1] );

    if ( var_3 > 1 )
        return;

    for ( var_4 = 0; var_4 < level._id_2EEE.size; var_4++ )
    {
        var_5 = level._id_2EEE[var_4];
        var_6 = var_5._id_01BC["team"];

        if ( _func_0012( var_6 ) && var_5 != self )
        {
            if ( var_6 == var_0 )
                var_5 _meth_80C9( &"RANK_PLAYER_WAS_PROMOTED", self, var_1 );
        }
    }
}

_id_4131()
{
    self endon( "disconnect" );
    self notify( "update_weapon_rank" );
    self endon( "update_weapon_rank" );
    var_0 = self._id_01BC["team"];

    if ( !_func_0012( var_0 ) )
        return;

    if ( !_id_0454::_id_265F( "game_over" ) )
        level _id_0362::_id_4385( "game_over", 0.25 );
}

_id_16F7()
{
    var_0 = self;
}

_id_1140()
{
    var_0 = _func_00EE( self );
    var_0._id_0115 = "center";
    var_0._id_02B5 = "middle";
    var_0._id_0020 = "center";
    var_0._id_0021 = "middle";
    var_0._id_02D0 = 30;

    if ( level._id_3AB2 )
        var_0._id_02D1 = -30;
    else
        var_0._id_02D1 = -50;

    var_0._id_00DA = "hudbig";
    var_0._id_00DB = 0.65;
    var_0._id_0035 = 0;
    var_0._id_0067 = ( 0.5, 0.5, 0.5 );
    var_0._id_020F = 10000;
    var_0 _id_047E::_id_19C9( 3.0 );
    return var_0;
}

_id_44E5( var_0, var_1, var_2, var_3 )
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );

    if ( var_0 == 0 )
        return;

    self notify( "xpPointsPopup" );
    self endon( "xpPointsPopup" );
    self._id_44E9 += var_0;
    self._id_0B76 += var_1;
    wait 0.05;

    if ( self._id_44E9 < 0 )
        self._id_213D._id_0142 = &"MP_MINUS";
    else
        self._id_213D._id_0142 = &"MP_PLUS";

    self._id_213D._id_0067 = var_2;
    self._id_213D._id_00F2 = var_2;
    self._id_213D._id_00F1 = var_3;
    self._id_213D _meth_82B8( self._id_44E9 );
    self._id_213D._id_0028 = 0.85;
    self._id_213D thread _id_047E::_id_19C8( self );
    var_4 = _func_0049( _func_0045( self._id_0B76 / 20 ), 1 );

    if ( self._id_0B76 )
    {
        while ( self._id_0B76 > 0 )
        {
            self._id_44E9 += _func_0048( self._id_0B76, var_4 );
            self._id_0B76 -= _func_0048( self._id_0B76, var_4 );
            self._id_213D _meth_82B8( self._id_44E9 );
            wait 0.05;
        }
    }
    else
        wait 1.0;

    self._id_213D _meth_82BD( 0.75 );
    self._id_213D._id_0028 = 0;
    self._id_44E9 = 0;
}

_id_113F()
{
    var_0 = _func_00EE( self );
    var_0._id_0EC2 = [];
    var_0._id_0115 = "center";
    var_0._id_02B5 = "middle";
    var_0._id_0020 = "center";
    var_0._id_0021 = "middle";
    var_0._id_02D0 = 55;

    if ( level._id_3AB2 )
        var_0._id_02D1 = -20;
    else
        var_0._id_02D1 = -35;

    var_0._id_00DA = "hudbig";
    var_0._id_00DB = 0.65;
    var_0._id_0035 = 0;
    var_0._id_0067 = ( 0.5, 0.5, 0.5 );
    var_0._id_020F = 10000;
    var_0._id_1662 = "msgText";
    var_0 _id_047E::_id_19C9( 3.0 );
    return var_0;
}

_id_44DD( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    self notify( "xpEventPopup" );
    self endon( "xpEventPopup" );

    if ( level._id_1FB0 )
        return;

    wait 0.05;

    if ( !_func_0012( var_1 ) )
        var_1 = ( 1, 1, 0.5 );

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_func_0012( self ) )
        return;

    self._id_213C._id_0067 = var_1;
    self._id_213C._id_00F2 = var_1;
    self._id_213C._id_00F1 = var_2;
    self._id_213C _meth_82AB( var_0 );
    self._id_213C._id_0028 = 0.85;
    wait 1.0;

    if ( !_func_0012( self ) )
        return;

    self._id_213C _meth_82BD( 0.75 );
    self._id_213C._id_0028 = 0;
    self notify( "PopComplete" );
}

_id_44DE()
{
    self endon( "PopComplete" );
    _id_0362::_id_435E( "joined_team", "joined_spectators" );
    self._id_213C _meth_82BD( 0.05 );
    self._id_213C._id_0028 = 0;
}

_id_44DC( var_0, var_1, var_2 )
{
    if ( _func_0012( self._id_01AB ) )
        self._id_01AB _id_44DC( var_0, var_1, var_2 );

    if ( !_func_00F1( self ) )
        return;

    thread _id_44DD( var_0, var_1, var_2 );
    thread _id_44DE();
}

_id_31EF()
{
    self._id_213D._id_0028 = 0;
}

_id_1DB9()
{
    var_0 = self._id_01BC["rankxp"];
    var_1 = self._id_01BC["rank"];

    if ( var_0 < _id_1DC0( var_1 ) + _id_1DC1( var_1 ) )
        return var_1;
    else
        return _id_1DBA( var_0 );
}

_id_1E60( var_0 )
{
    var_1 = self _meth_80B2( "weaponXP", var_0 );
    return _id_1E61( var_1, var_0 );
}

_id_2666( var_0 )
{
    return _id_1DBA( var_0 );
}

_id_4480( var_0 )
{
    return _id_1E61( var_0 );
}

_id_1C92()
{
    var_0 = self _meth_80F3();

    if ( _func_0012( var_0 ) )
        return self _meth_80B2( "weaponXP", var_0 );

    return 0;
}

_id_1DBA( var_0 )
{
    var_1 = 0;
    var_2 = level._id_30C6[var_1][1];

    while ( _func_0012( var_2 ) && var_2 != "" )
    {
        if ( var_0 < _id_1DC0( var_1 ) + _id_1DC1( var_1 ) )
            return var_1;

        var_1++;

        if ( _func_0012( level._id_30C6[var_1] ) )
        {
            var_2 = level._id_30C6[var_1][1];
            continue;
        }

        var_2 = undefined;
    }

    var_1--;
    return var_1;
}

_id_1E61( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    var_2 = _func_00BA( "mp/statsTable.csv", 4, var_1, 2 );
    var_3 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", 0, var_2, 1 ) );

    for ( var_4 = 0; var_4 < var_3 + 1; var_4++ )
    {
        if ( var_0 < _id_1E63( var_4 ) + _id_1E64( var_4 ) )
            return var_4;
    }

    return var_4 - 1;
}

_id_1DEF()
{
    var_0 = _id_1DB9() + 1;
    return ( 3 + var_0 * 0.5 ) * 10;
}

_id_1DA7()
{
    if ( _func_0161( self ) && _func_0012( self._id_01BC["prestige_fake"] ) )
        return self._id_01BC["prestige_fake"];
    else
        return _id_0488::_id_3BA7( "prestige" );
}

_id_1DC2()
{
    return self._id_01BC["rankxp"];
}

_id_1E65( var_0 )
{
    return self _meth_80B2( "weaponXP", var_0 );
}

_id_1E5F( var_0 )
{
    var_1 = _func_00BA( "mp/statsTable.csv", 4, var_0, 2 );
    var_2 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", 0, var_1, 1 ) );
    var_3 = _id_1E62( var_2 );
    return var_3;
}

_id_248E( var_0 )
{
    var_1 = self _meth_80B2( "weaponXP", var_0 );
    var_2 = _id_1E5F( var_0 );
    return var_1 >= var_2;
}

_id_21D5( var_0 )
{
    if ( !_id_0454::_id_30C5() )
        return;

    if ( _func_0012( self._id_23B7 ) )
        return;

    var_1 = self _meth_80B2( "points" );
    var_2 = var_1 + var_0;

    if ( var_2 >= 2000 )
    {
        var_2 -= 2000;
        self _meth_80B7( "points", var_2 );
        thread _id_047F::_id_2EC5( "earned_unlock", self );
        var_3 = self _meth_80B2( "unlockPoints" );
        var_4 = var_3 + 1;
        self _meth_80B7( "unlockPoints", var_4 );
    }
    else
        self _meth_80B7( "points", var_2 );

    var_5 = _id_1DC2();
    var_6 = _func_0045( _func_0048( var_5, _id_1DBF( level._id_27EE ) ) ) + var_0;

    if ( self._id_01BC["rank"] == level._id_27EE && var_6 >= _id_1DBF( level._id_27EE ) )
        var_6 = _id_1DBF( level._id_27EE );

    self._id_01BC["rankxp"] = var_6;
}

_id_1DCD( var_0 )
{
    if ( !_func_001D( "scr_restxp_enable" ) )
        return 0;

    var_1 = _func_001E( "scr_restxp_restedAwardScale" );
    var_2 = _func_0045( var_0 * var_1 );
    var_3 = self _meth_80B2( "restXPGoal" ) - _id_1DC2();

    if ( var_3 <= 0 )
        return 0;

    return var_2;
}

_id_2404( var_0 )
{
    if ( !_func_001D( "scr_restxp_enable" ) )
        return 0;

    var_1 = _func_001E( "scr_restxp_restedAwardScale" );
    var_2 = _func_0045( var_0 * var_1 );
    var_3 = self _meth_80B2( "restXPGoal" ) - _id_1DC2();

    if ( var_3 <= 0 )
        return 0;

    if ( var_2 >= var_3 )
        return 1;

    return 0;
}

_id_3CE8()
{
    if ( level._id_44E7 > 4 || level._id_44E7 <= 0 )
        _func_0107( 0 );

    if ( _func_0012( self._id_2590 ) && _func_006C( self._id_2590, "custom" ) )
    {
        var_0 = _id_1DC2();
        var_1 = _id_0454::_id_1C78( self._id_2590 );
        self _meth_80B7( "characterXP", var_1, var_0 );
    }
}

_id_1120()
{
    var_0 = _func_00EE( self );
    var_0._id_0115 = "center";
    var_0._id_02B5 = "bottom";
    var_0._id_0020 = "center";
    var_0._id_0021 = "middle";
    var_0._id_02D0 = 70;

    if ( level._id_3AB2 )
        var_0._id_02D1 = -55;
    else
        var_0._id_02D1 = -10;

    var_0._id_00DA = "hudbig";
    var_0._id_00DB = 0.65;
    var_0._id_0035 = 0;
    var_0._id_0067 = ( 1, 1, 1 );
    var_0._id_020F = 10000;
    var_0 _id_047E::_id_19C9( 1.5 );
    return var_0;
}

_id_2A2E( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    level endon( "round_end_finished" );
    self endon( "death" );
    self notify( "multiplierTextPopup" );
    self endon( "multiplierTextPopup" );

    if ( !_func_0012( self._id_2133 ) )
        self._id_2133 = _id_1120();

    wait 0.05;
    thread _id_2A2F();
    thread _id_2A30();
    self._id_2133 _meth_82AB( var_0 );

    for (;;)
    {
        self._id_2133._id_0028 = 0.85;
        self._id_2133 thread _id_047E::_id_19C8( self );
        wait 1.0;
        self._id_2133 _meth_82BD( 0.75 );
        self._id_2133._id_0028 = 0.25;
        wait 1.0;
    }
}

_id_2A2F()
{
    self waittill( "death" );

    if ( _func_0012( self._id_2133 ) )
        self._id_2133._id_0028 = 0;
}

_id_2A30()
{
    level waittill( "game_ended" );

    if ( _func_0012( self._id_2133 ) )
        self._id_2133._id_0028 = 0;
}
