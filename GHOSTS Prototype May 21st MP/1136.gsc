
_id_245B()
{
    if ( _func_0012( self._id_3CE2 ) )
        return 1;

    return 0;
}

_id_2468()
{
    var_0 = _id_0495::_id_1036();
    var_0[self._id_263D]--;
    var_0[self._id_24BD]++;
    return var_0[self._id_24BD] - var_0[self._id_263D] < 2;
}

_id_23D5( var_0, var_1 )
{
    if ( !level._id_3D7E )
        return 0;

    if ( !_func_0012( var_1 ) )
        return 0;

    if ( !_func_00F1( var_1 ) && !_func_0012( var_1._id_0278 ) )
        return 0;

    if ( var_0._id_0278 != var_1._id_0278 )
        return 0;

    if ( var_0 == var_1 )
        return 0;

    return 1;
}

_id_2516( var_0 )
{
    if ( !_func_00F1( var_0 ) )
        return 0;

    if ( var_0 != self )
        return 0;

    return 1;
}

_id_1FA2()
{
    if ( !level._id_3D7E )
        return;

    if ( self._id_24BD == "spectator" || !_id_2468() )
    {
        self thread [[ level._id_2C7A ]]( "suicide" );
        _id_0454::_id_21D1( "suicides", 1 );
        self._id_3C5A = _id_0454::_id_1D94( "suicides" );
    }
}

_id_1FAA( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_0 ) )
        return;

    if ( !_func_0012( var_0._id_0278 ) )
    {
        _id_1FA1( var_2, var_3 );
        return;
    }

    if ( level._id_3D7E && var_0._id_0278 != self._id_0278 || !level._id_3D7E )
    {
        if ( _func_0012( level._id_2C4E ) && ( _func_00F1( var_0 ) || _func_01E9( var_0 ) ) && var_0._id_0278 != "spectator" )
            [[ level._id_2C4E ]]( self, var_0, var_1 );
    }
}

_id_1FA1( var_0, var_1 )
{
    self thread [[ level._id_2C7A ]]( "suicide" );
    _id_0454::_id_21D1( "suicides", 1 );
    self._id_3C5A = _id_0454::_id_1D94( "suicides" );

    if ( !_id_0454::_id_27B1() )
        _id_0454::_id_21D3( "suicides", 1 );

    var_2 = _id_0496::_id_1E43( "game", "suicidepointloss" );
    _id_0478::_id_0568( self, _id_0478::_id_052D( self ) - var_2 );

    if ( var_0 == "MOD_SUICIDE" && var_1 == "none" && _func_0012( self._id_3DE8 ) )
        self._id_25A5 = _func_0020();

    if ( _func_0012( level._id_2C6A ) )
        [[ level._id_2C6A ]]( self );

    if ( _func_0012( self._id_1A33 ) )
        self _meth_80CA( &"MP_FRIENDLY_FIRE_WILL_NOT" );
}

_id_1F8C( var_0 )
{
    var_0 thread [[ level._id_2C7A ]]( "teamkill" );
    var_0._id_01BC["teamkills"] += 1.0;
    var_0._id_3D86++;

    if ( _id_0496::_id_1E43( "team", "teamkillpointloss" ) )
    {
        var_1 = _id_048D::_id_1DD7( "kill" );
        _id_0478::_id_0568( var_0, _id_0478::_id_052D( var_0 ) - var_1 );
    }

    if ( level._id_27CB < 0 )
        return;

    if ( level._id_21FB )
    {
        var_2 = 1;
        var_0._id_01BC["teamkills"] += level._id_27CB;
    }
    else if ( var_0._id_01BC["teamkills"] > 1 && _id_0454::_id_1E36() < level._id_1EF6 * 1000 + 8000 + var_0._id_01BC["teamkills"] * 1000 )
    {
        var_2 = 1;
        var_0._id_01BC["teamkills"] += level._id_27CB;
    }
    else
        var_2 = var_0 _id_048A::_id_3D85();

    if ( var_2 > 0 )
    {
        var_0._id_01BC["teamKillPunish"] = 1;
        var_0 _id_0454::_id_0571();
    }
}

_id_1F94( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 thread _id_0441::_id_2513( var_0, self, var_3, var_4 );

    if ( var_4 == "MOD_HEAD_SHOT" )
    {
        var_1 _id_0454::_id_21D1( "headshots", 1 );
        var_1._id_2001 = var_1 _id_0454::_id_1D94( "headshots" );
        var_1 _id_0454::_id_21D3( "headshots", 1 );

        if ( _func_0012( var_1._id_0148 ) )
            var_5 = _id_048D::_id_1DD7( "kill" ) * 2;
        else
            var_5 = undefined;

        var_1 _meth_812A( "bullet_impact_headshot_2" );
    }
    else if ( _func_0012( var_1._id_0148 ) )
        var_5 = _id_048D::_id_1DD7( "kill" ) * 2;
    else
        var_5 = undefined;

    var_6 = var_1;

    if ( _func_0012( var_1._id_0FD5 ) )
        var_6 = var_1._id_0FD5;

    var_6 _id_0454::_id_21D1( "kills", 1 );
    var_6._id_0140 = var_6 _id_0454::_id_1D94( "kills" );
    var_6 _id_0454::_id_40F2( "kdRatio", "kills", "deaths" );
    var_6 _id_0488::_id_3BB2( "round", "kills", var_6._id_0140 );
    var_6 _id_0454::_id_21D3( "kills", 1 );

    if ( _id_23CF( self, var_1 ) )
    {
        var_6 _id_0454::_id_21D3( "flankkills", 1 );
        _id_0454::_id_21D3( "flankdeaths", 1 );
    }

    var_7 = var_1._id_01BC["cur_kill_streak"];

    if ( _func_00E5( var_1 ) || var_1._id_3C28 == "support" )
    {
        if ( var_4 == "MOD_MELEE" && !var_1 _id_0454::_id_23F6() || var_1 _id_0454::_id_251F( var_3 ) )
        {
            var_1 thread _id_04B6::_id_1E8E( "kill" );
            var_1._id_01BC["cur_kill_streak"]++;
            var_1 notify( "kill_streak_increased" );

            if ( !_id_0454::_id_2401( var_3 ) )
                var_1._id_01BC["cur_kill_streak_for_nuke"]++;

            var_8 = 25;

            if ( var_1 _id_0454::_id_0536( "specialty_hardline" ) )
                var_8--;

            if ( !_id_0454::_id_2401( var_3 ) && var_1._id_01BC["cur_kill_streak_for_nuke"] == var_8 )
            {
                var_1 thread _id_04B6::_id_1E9F( "nuke", 0, 1, var_1 );
                var_1 thread _id_047F::_id_2536( "nuke", var_8 );
            }
        }

        var_1 _id_0454::_id_3710( "killstreak", var_1._id_01BC["cur_kill_streak"] );

        if ( var_1._id_01BC["cur_kill_streak"] > var_1 _id_0454::_id_1D94( "longestStreak" ) )
            var_1 _id_0454::_id_3708( "longestStreak", var_1._id_01BC["cur_kill_streak"] );
    }

    var_1._id_01BC["cur_death_streak"] = 0;
    var_1 thread _id_048D::_id_1EAD( "kill", var_5, var_3, var_4, undefined, self );

    if ( var_1._id_01BC["cur_kill_streak"] > var_1 _id_0488::_id_3BA9( "round", "killStreak" ) )
        var_1 _id_0488::_id_3BB2( "round", "killStreak", var_1._id_01BC["cur_kill_streak"] );

    if ( var_1._id_01BC["cur_kill_streak"] > var_1._id_2503 )
    {
        var_1 _id_0488::_id_3BB0( "killStreak", var_1._id_01BC["cur_kill_streak"] );
        var_1._id_2503 = var_1._id_01BC["cur_kill_streak"];
    }

    _id_0478::_id_1EAC( "kill", var_1, self );
    var_9 = _id_0496::_id_1E43( "game", "deathpointloss" );
    _id_0478::_id_0568( self, _id_0478::_id_052D( self ) - var_9 );

    if ( _func_0012( level._id_05DB ) && level._id_05DB == var_1 )
        level notify( "ai_killed", self );

    level notify( "player_got_killstreak_" + var_1._id_01BC["cur_kill_streak"], var_1 );
    var_1 notify( "got_killstreak", var_1._id_01BC["cur_kill_streak"] );
    var_1 notify( "killed_enemy" );

    if ( _func_0012( self._id_401D ) )
    {
        if ( self._id_401D != var_1 )
            self._id_401D thread _id_04C2::_id_318B( self );

        self._id_401D = undefined;
    }

    if ( _func_0012( level._id_2C4E ) && var_1._id_01BC["team"] != "spectator" )
        [[ level._id_2C4E ]]( self, var_1, var_0 );

    if ( !level._id_3D7E )
    {
        self._id_0994 = [];
        return;
    }

    level thread _id_046C::_id_335B( var_1, "kill", 0.75 );

    if ( _func_0012( self._id_2584 ) && _func_0012( self._id_2585 ) && self._id_2584 != var_1 )
    {
        if ( _func_0020() - self._id_2585 < 2500 )
        {
            self._id_2584 thread _id_0478::_id_2FFD( self );

            if ( self._id_2584 _id_0454::_id_0536( "specialty_assists" ) )
            {
                self._id_2584._id_01BC["assistsToKill"]++;

                if ( !( self._id_2584._id_01BC["assistsToKill"] % 2 ) )
                {
                    self._id_2584 _id_0485::_id_2FF7( "ch_hardlineassists" );
                    self._id_2584 _id_04B6::_id_1E8E( "kill" );
                    self._id_2584._id_01BC["cur_kill_streak"]++;
                }
            }
            else
                self._id_2584._id_01BC["assistsToKill"] = 0;
        }
        else if ( _func_00E5( self._id_2584 ) && _func_0020() - self._id_2585 < 5000 )
        {
            var_10 = _func_005F( _func_0066( self._id_002F ) );
            var_11 = _func_005F( self._id_2584._id_01A8 - self._id_01A8 );

            if ( _func_005D( var_11, var_10 ) > 0.925 )
            {
                self._id_2584 thread _id_0478::_id_2FFD( self );

                if ( self._id_2584 _id_0454::_id_0536( "specialty_assists" ) )
                {
                    self._id_2584._id_01BC["assistsToKill"]++;

                    if ( !( self._id_2584._id_01BC["assistsToKill"] % 2 ) )
                    {
                        self._id_2584 _id_0485::_id_2FF7( "ch_hardlineassists" );
                        self._id_2584 _id_04B6::_id_1E8E( "kill" );
                        self._id_2584._id_01BC["cur_kill_streak"]++;
                    }
                }
                else
                    self._id_2584._id_01BC["assistsToKill"] = 0;
            }
        }
    }

    if ( _func_0012( self._id_0994 ) )
    {
        var_12 = self._id_0994;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( !_func_0012( var_13 ) )
                continue;

            if ( var_13 == var_1 )
                continue;

            if ( self == var_13 )
                continue;

            if ( _func_0012( level._id_095C ) )
                continue;

            var_13 thread _id_0478::_id_2FF6( self );

            if ( var_13 _id_0454::_id_0536( "specialty_assists" ) )
            {
                var_13._id_01BC["assistsToKill"]++;

                if ( !( var_13._id_01BC["assistsToKill"] % 2 ) )
                {
                    var_13 _id_0485::_id_2FF7( "ch_hardlineassists" );
                    var_13 _id_04B6::_id_1E8E( "kill" );
                    var_13._id_01BC["cur_kill_streak"]++;

                    if ( !_id_0454::_id_2401( var_3 ) )
                        var_13._id_01BC["cur_kill_streak_for_nuke"]++;

                    var_8 = 25;

                    if ( var_13 _id_0454::_id_0536( "specialty_hardline" ) )
                        var_8--;

                    if ( !_id_0454::_id_2401( var_3 ) && var_13._id_01BC["cur_kill_streak_for_nuke"] == var_8 )
                    {
                        var_13 thread _id_04B6::_id_1E9F( "nuke", 0, 1, var_13 );
                        var_13 thread _id_047F::_id_2536( "nuke", var_8 );
                    }
                }

                continue;
            }

            var_13._id_01BC["assistsToKill"] = 0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        self._id_0994 = [];
    }
}

_id_2429( var_0 )
{
    if ( _func_009A( var_0 ) == "non-player" )
        return 0;

    if ( _func_009A( var_0 ) == "turret" )
        return 0;

    if ( _func_009B( var_0 ) == "primary" || _func_009B( var_0 ) == "altmode" )
        return 1;

    return 0;
}

_id_0D89( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    _id_2EE4( var_0, var_1, self, var_2, var_3, var_4, var_5, var_6, var_7, var_8, 0 );
}

_id_3054( var_0 )
{
    var_1 = 5;

    if ( !_func_0012( level._id_3854 ) )
        level._id_3854 = [];

    if ( level._id_3854.size >= var_1 )
    {
        var_2 = level._id_3854.size - 1;
        level._id_3854[0] _meth_802B();

        for ( var_3 = 0; var_3 < var_2; var_3++ )
            level._id_3854[var_3] = level._id_3854[var_3 + 1];

        level._id_3854[var_2] = undefined;
    }

    level._id_3854[level._id_3854.size] = var_0;
}

_id_2601( var_0, var_1 )
{
    self _meth_8003( "weapon_riot_shield_mp", "tag_inhand" );
    self._id_1FEB = 0;
    self._id_1FEC = 0;
}

_id_2EE4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_2 endon( "spawned" );
    var_2 notify( "killed_player" );

    if ( _func_0012( var_1 ) )
        var_1._id_095B = undefined;

    if ( !_func_0012( var_2._id_216A ) )
    {
        if ( var_4 == "MOD_SUICIDE" )
            var_2._id_216A = 0;
        else if ( var_4 == "MOD_GRENADE" )
        {
            if ( ( _func_006C( var_5, "frag_grenade" ) || _func_006C( var_5, "thermobaric_grenade" ) ) && var_3 == 100000 )
                var_2._id_216A = 0;
            else if ( var_5 == "nuke_mp" )
                var_2._id_216A = 0;
            else if ( level._id_1A35 >= 2 )
                var_2._id_216A = 0;
            else
            {

            }
        }
    }

    if ( var_2._id_1FEC )
        var_2 _id_2601( var_3, var_4 );

    if ( !var_10 )
    {
        if ( _func_0012( var_2._id_16F0 ) )
        {
            if ( _func_0012( level._id_2B64 ) )
                self _meth_8147( level._id_2B72, 2 );
            else
                self _meth_8147( "", 2 );
        }
        else
        {
            if ( _func_0012( level._id_2B64 ) )
                self _meth_8147( level._id_2B72, 0 );
            else
                self _meth_8147( "", 0 );

            var_2 _meth_8033();
        }
    }
    else
    {
        var_2._id_1887 = 1;
        self notify( "death" );
    }

    if ( game["state"] == "postgame" )
        return;

    if ( _func_0012( var_1 ) && _func_0012( var_2 ) && _func_00F1( var_1 ) && _func_00F1( var_2 ) && var_1 != var_2 )
    {
        if ( _func_0012( var_1._id_01BC["abilityRecharging"] ) && var_1._id_01BC["abilityRecharging"] )
            var_1 notify( "abilityFastRecharge" );
    }

    if ( _func_0012( var_1 ) && _func_0012( var_2 ) && _func_00F1( var_1 ) && _func_00F1( var_2 ) && var_1 != var_2 )
    {
        if ( _func_0012( var_1._id_01BC["abilityOn"] ) && var_1._id_01BC["abilityOn"] )
            var_1 notify( "abilityExtraTime" );
    }

    var_11 = 0;

    if ( !_func_00F1( var_0 ) && _func_0012( var_0._id_2FC7 ) )
        var_12 = var_0._id_2FC7;
    else if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && var_1 _meth_80F4() != "none" )
        var_12 = var_1 _meth_80F4();
    else if ( _func_006C( var_5, "alt_" ) )
        var_12 = _func_006E( var_5, 4, var_5.size );
    else
        var_12 = undefined;

    if ( _func_0012( var_2._id_416A ) || _func_0012( var_2._id_25D6 ) && var_4 == "MOD_SUICIDE" )
    {
        var_2 _id_174D();
        var_2._id_416A = undefined;
        var_0 = var_2._id_25D6._id_165B;
        var_1 = var_2._id_25D6._id_0989;
        var_3 = var_2._id_25D6._id_2169;
        var_4 = var_2._id_25D6._id_3940;
        var_5 = var_2._id_25D6._id_3C9F;
        var_12 = var_2._id_25D6._id_3AC9;
        var_6 = var_2._id_25D6._id_41D2;
        var_7 = var_2._id_25D6._id_3855;
        var_11 = ( _func_0020() - var_2._id_25D6._id_25DA ) / 1000;
        var_2._id_25D6 = undefined;
    }

    if ( ( !_func_0012( var_1 ) || var_1._id_0061 == "trigger_hurt" || var_1._id_0061 == "worldspawn" || var_1 == var_2 ) && _func_0012( self._id_0994 ) )
    {
        var_13 = undefined;
        var_14 = self._id_0994;

        for ( var_16 = _func_00B7( var_14 ); _func_0012( var_16 ); var_16 = _func_00B8( var_14, var_16 ) )
        {
            var_15 = var_14[var_16];

            if ( !_func_0012( var_15 ) )
                continue;

            if ( !_func_0012( var_2._id_098D[var_15._id_1F28]._id_0086 ) )
                continue;

            if ( var_15 == var_2 || level._id_3D7E && var_15._id_0278 == var_2._id_0278 )
                continue;

            if ( var_2._id_098D[var_15._id_1F28]._id_25F0 + 2500 < _func_0020() && ( var_1 != var_2 && ( _func_0012( var_2._id_0148 ) && var_2._id_0148 ) ) )
                continue;

            if ( var_2._id_098D[var_15._id_1F28]._id_0086 > 1 && !_func_0012( var_13 ) )
            {
                var_13 = var_15;
                continue;
            }

            if ( _func_0012( var_13 ) && var_2._id_098D[var_15._id_1F28]._id_0086 > var_2._id_098D[var_13._id_1F28]._id_0086 )
                var_13 = var_15;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( _func_0012( var_13 ) )
        {
            var_1 = var_13;
            var_1._id_095B = 1;
            var_5 = var_2._id_098D[var_13._id_1F28]._id_02C5;
            var_6 = var_2._id_098D[var_13._id_1F28]._id_41D2;
            var_7 = var_2._id_098D[var_13._id_1F28]._id_3855;
            var_8 = var_2._id_098D[var_13._id_1F28]._id_01D1;
            var_4 = var_2._id_098D[var_13._id_1F28]._id_3940;
            var_3 = var_2._id_098D[var_13._id_1F28]._id_0086;
            var_12 = var_2._id_098D[var_13._id_1F28]._id_3AC9;
            var_0 = var_1;
        }
    }
    else if ( _func_0012( var_1 ) )
        var_1._id_095B = undefined;

    if ( _id_0454::_id_23DE( var_5, var_7, var_4, var_1 ) )
        var_4 = "MOD_HEAD_SHOT";
    else if ( var_4 != "MOD_MELEE" && !_func_0012( var_2._id_2B62 ) )
        var_2 _id_0454::_id_2DF4();

    var_17 = _id_23D5( var_2, var_1 );

    if ( _func_0012( var_1 ) )
    {
        if ( var_1._id_0063 == "script_vehicle" && _func_0012( var_1._id_01AB ) )
            var_1 = var_1._id_01AB;

        if ( var_1._id_0063 == "misc_turret" && _func_0012( var_1._id_01AB ) )
        {
            if ( _func_0012( var_1._id_41D5 ) )
                var_1._id_41D5 notify( "killedPlayer", var_2 );

            var_1 = var_1._id_01AB;
        }

        if ( _func_01E9( var_1 ) )
        {
            var_5 = "agent_mp";
            var_4 = "MOD_RIFLE_BULLET";

            if ( _func_0012( var_1._id_06F5 ) && var_1._id_06F5 == "dog" )
                var_5 = "guard_dog_mp";

            if ( _func_0012( var_1._id_01AB ) )
                var_1 = var_1._id_01AB;
        }

        if ( var_1._id_0063 == "script_model" && _func_0012( var_1._id_01AB ) )
        {
            var_1 = var_1._id_01AB;

            if ( !_id_23D5( var_2, var_1 ) && var_1 != var_2 )
                var_1 notify( "crushed_enemy" );
        }
    }

    if ( var_4 != "MOD_SUICIDE" && ( _id_0454::_id_238D( var_2 ) || _id_0454::_id_238D( var_1 ) ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["get_attacker_ent"] ) )
    {
        var_18 = [[ level._id_0BDE["get_attacker_ent"] ]]( var_1, var_0 );

        if ( _func_0012( var_18 ) )
        {
            if ( _id_0454::_id_238D( var_2 ) )
                var_2 _meth_8351( "death", var_5, var_18._id_01A8, var_2._id_01A8, var_18 );

            if ( _id_0454::_id_238D( var_1 ) )
                var_1 _meth_8351( "kill", var_5, var_18._id_01A8, var_2._id_01A8, var_2 );
        }
    }

    var_2 _id_0497::_id_1614( var_1 );
    var_2 _id_0497::_id_161A( var_1, var_4 );

    if ( !var_10 )
        var_2 _id_0454::_id_410A( "dead", "hud_status_dead" );

    var_2 _id_048A::_id_31D5();

    if ( !_func_0012( var_2._id_3CE2 ) )
    {
        var_19 = var_2;

        if ( _func_0012( var_2._id_0FD5 ) )
            var_19 = var_2._id_0FD5;

        var_19 _id_0454::_id_21D1( "deaths", 1 );
        var_19._id_0095 = var_19 _id_0454::_id_1D94( "deaths" );
        var_19 _id_0454::_id_40F2( "kdRatio", "kills", "deaths" );
        var_19 _id_0488::_id_3BB2( "round", "deaths", var_19._id_0095 );
        var_19 _id_0454::_id_21D3( "deaths", 1 );
    }

    if ( _func_0012( var_1 ) && _func_00F1( var_1 ) )
        var_1 _id_0EAF( var_2 );

    _func_00FE( var_2, var_1, var_5, var_4 );
    var_20 = 0;
    var_21 = _id_0454::_id_1D50();
    var_2 _id_044A::_id_2702( var_21 );
    var_2 _id_044A::_id_2701( var_21, var_1, var_3, var_4, var_5, var_12, var_7 );

    if ( _func_00F1( var_1 ) )
    {
        if ( var_4 == "MOD_MELEE" )
        {
            if ( _func_006C( var_5, "riotshield" ) )
            {
                var_1 _id_0454::_id_21D3( "shieldkills", 1 );

                if ( !_id_0454::_id_27B1() )
                    var_2 _id_0454::_id_21D3( "shielddeaths", 1 );
            }
            else
                var_1 _id_0454::_id_21D3( "knifekills", 1 );
        }
    }

    if ( var_2 _id_245B() )
        _id_1FA2();
    else if ( !_func_00F1( var_1 ) || _func_00F1( var_1 ) && var_4 == "MOD_FALLING" )
    {
        _id_1FAA( var_1, var_21, var_4, var_7 );

        if ( _func_01E9( var_1 ) )
            var_20 = 1;
    }
    else if ( var_1 == var_2 )
        _id_1FA1( var_4, var_7 );
    else if ( var_17 )
    {
        if ( !_func_0012( var_2._id_2B62 ) )
            _id_1F8C( var_1 );
    }
    else
    {
        if ( var_4 == "MOD_GRENADE" && var_0 == var_1 )
            _id_0673( var_2, var_1, var_0, var_5, var_3, ( 0, 0, 0 ), var_6, var_7, var_8, var_4 );

        var_20 = 1;

        if ( _func_0161( var_2 ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["should_do_killcam"] ) )
            var_20 = var_2 [[ level._id_0BDE["should_do_killcam"] ]]();

        _id_1F94( var_21, var_1, var_0, var_5, var_4 );
        var_2 thread _id_0485::_id_2EE3( var_0, var_1, var_3, var_4, var_5, var_12, var_7, var_1._id_293C );
        var_2._id_01BC["cur_death_streak"]++;

        if ( _func_00F1( var_1 ) && var_2 _id_0454::_id_23F6() )
            var_1 thread _id_0454::_id_3D8C( "callout_killed_juggernaut", var_1 );
    }

    var_22 = 0;
    var_23 = undefined;

    if ( _func_0012( self._id_2FB0 ) )
    {
        var_22 = 1;
        var_23 = self._id_2FB0;
        self._id_2FB0 = undefined;
    }

    if ( _func_00F1( var_1 ) && var_1 != self && ( !level._id_3D7E || level._id_3D7E && self._id_0278 != var_1._id_0278 ) )
    {
        if ( var_22 && _func_0012( var_23 ) )
            var_24 = var_23;
        else
            var_24 = self._id_2599;

        thread _id_0476::_id_3E63( var_24, var_4 );
        var_1 thread _id_0476::_id_3E56( var_5, var_4 );
    }

    if ( _func_0012( var_1 ) && _func_0012( var_2 ) )
        _func_021A( "kills", "attackername %s attackerteam %s attackerx %f attackery %f attackerz %f attackerweapon %s victimx %f victimy %f victimz %f victimname %s victimteam %s damage %i damagetype %s damagelocation %s attackerisbot %i victimisbot %i timesincespawn %f", var_1._id_0186, var_1._id_0278, var_1._id_01A8[0], var_1._id_01A8[1], var_1._id_01A8[2], var_5, var_2._id_01A8[0], var_2._id_01A8[1], var_2._id_01A8[2], var_2._id_0186, var_2._id_0278, var_3, var_4, var_7, _func_0161( var_1 ), _func_0161( var_2 ), ( _func_0020() - var_2._id_25CB ) / 1000 );

    var_2._id_43E0 = undefined;

    if ( _func_0012( var_2._id_3CE2 ) )
        var_2._id_43E0 = 1;

    var_2 _id_322A();
    var_2._id_0146 = var_1;
    var_2._id_2596 = var_2._id_01A8;
    var_2._id_125E = _func_0020();
    var_2._id_43C7 = 0;
    var_2._id_3285 = 0;
    var_2._id_3325 = 0;

    if ( _id_04B6::_id_3C29( var_2._id_3C28 ) )
        var_2 _id_04B6::_id_3217();

    var_25 = undefined;

    if ( _id_0454::_id_2438() )
    {
        var_20 = 1;
        var_10 = 0;
        var_25 = self._id_250A;
        self waittill( "final_rocket_corpse_death" );
    }
    else
    {
        if ( var_10 )
        {
            var_20 = 0;
            var_9 = var_2 _meth_8338( var_0, var_4, var_5, var_7, var_6 );
        }

        var_2._id_0B48 = var_2 _meth_80CD( var_9 );

        if ( var_10 )
            var_2 _meth_8327();

        if ( var_2 _meth_8336() || var_2 _meth_8153() || !var_2 _meth_810A() || _func_0012( var_2._id_2B62 ) )
            var_2._id_0B48 _meth_831A();

        if ( !_func_0012( var_2._id_3CE2 ) )
            thread _id_0472::_id_067B( var_2._id_0B48, var_2, var_2._id_0278, 5.0 );

        thread _id_1301( var_2._id_0B48, var_7, var_6, var_5, var_0, var_4 );
    }

    var_2 thread [[ level._id_2C59 ]]( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_21 );

    if ( _func_0161( var_2 ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["on_killed"] ) )
        var_2 thread [[ level._id_0BDE["on_killed"] ]]( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_21 );

    if ( _id_0454::_id_23DA( var_1 ) )
        var_26 = var_1 _meth_807B();
    else
        var_26 = -1;

    if ( !_func_0012( var_25 ) )
        var_25 = var_2 _id_1D02( var_1, var_0, var_5 );

    var_27 = -1;
    var_28 = 0;

    if ( _func_0012( var_25 ) )
    {
        var_27 = var_25 _meth_807B();
        var_28 = var_25._id_004E;

        if ( !_func_0012( var_28 ) )
            var_28 = 0;
    }

    if ( var_4 != "MOD_SUICIDE" && !( !_func_0012( var_1 ) || var_1._id_0061 == "trigger_hurt" || var_1._id_0061 == "worldspawn" || var_1 == var_2 ) )
        _id_310B( 5.0, var_2, var_1, var_26, var_27, var_28, var_5, var_11, var_8, var_4 );

    var_2 _meth_80BB( "killCamHowKilled", 0 );

    switch ( var_4 )
    {
        case "MOD_HEAD_SHOT":
            var_2 _meth_80BB( "killCamHowKilled", 1 );
            break;
        default:
            break;
    }

    if ( !var_10 )
    {
        wait 0.25;
        var_2 thread _id_0483::_id_0DC4();
        wait 0.25;
        self._id_3244 = _func_0020() + 1000;
        var_29 = _id_048A::_id_3E0B( 1 );

        if ( var_29 < 1 )
            var_29 = 1;

        var_2 thread _id_048A::_id_2F8A( var_29 );
        wait 0.5;
        var_2 _meth_8147( "thermal_mp", 0.75 );
        wait 0.5;
        var_2 _meth_8147( "", 0.25 );
        var_2 notify( "death_delay_finished" );
    }

    var_30 = ( _func_0020() - var_2._id_125E ) / 1000;
    self._id_3244 = _func_0020();

    if ( !( _func_0012( var_2._id_0DC2 ) && var_2._id_0DC2 ) && var_20 && level._id_2507 && game["state"] == "playing" && !var_2 _id_0454::_id_246D() && !level._id_38DE )
    {
        var_31 = !( _id_0454::_id_1CD2() && !var_2._id_01BC["lives"] );
        var_29 = _id_048A::_id_3E0B( 1 );
        var_32 = var_31 && var_29 <= 0;

        if ( !var_31 )
        {
            var_29 = -1;
            level notify( "player_eliminated", var_2 );
        }

        var_2 _id_0483::_id_2507( var_26, var_27, var_28, var_5, var_30 + var_11, var_8, var_29, _id_0476::_id_3E0A(), var_1, var_2, var_4 );
    }

    if ( game["state"] != "playing" )
    {
        if ( !level._id_38DE )
        {
            var_2 _id_0454::_id_410A( "dead" );
            var_2 _id_0454::_id_0F3D();
        }

        return;
    }

    var_33 = _id_0454::_id_1CD2();
    var_34 = self._id_01BC["lives"];

    if ( self == var_2 && _func_0012( var_2._id_0AA1 ) && _id_0454::_id_2430( var_2._id_0AA1 ) && ( !_id_0454::_id_1CD2() || self._id_01BC["lives"] ) && !var_2 _id_0454::_id_246D() )
        _id_046B::_id_4333();

    if ( _id_0454::_id_2473( var_2._id_0EF0 ) )
        var_2 thread _id_048A::_id_3A2F();
}

_id_0EA4()
{
    if ( level._id_1410 != 1 )
        return 0;

    if ( !_id_0454::_id_1CD2() )
        return 0;

    if ( level._id_26B4[self._id_0278] > 0 )
        return 0;

    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !_func_00E5( var_1 ) )
            continue;

        if ( var_1._id_0278 != self._id_0278 )
            continue;

        if ( var_1 == self )
            continue;

        if ( !var_1._id_22D9 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_3 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_3 ); _func_0012( var_4 ); var_4 = _func_00B8( var_3, var_4 ) )
    {
        var_1 = var_3[var_4];

        if ( !_func_00E5( var_1 ) )
            continue;

        if ( var_1._id_0278 != self._id_0278 )
            continue;

        if ( var_1._id_22D9 && var_1 != self )
            var_1 _id_25D2( 0 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    return 1;
}

_id_0EAF( var_0 )
{
    if ( _id_0454::_id_27B1() )
        return;

    var_1 = 0;
    var_2 = undefined;

    if ( _func_0012( var_0._id_098D ) && var_0._id_098D.size > 1 )
    {
        var_3 = var_0._id_098D;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( var_4._id_0086 > var_1 )
            {
                var_1 = var_4._id_0086;
                var_2 = var_4._id_098E;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( _func_0012( var_2 ) && var_2 != self )
            _id_0454::_id_21D3( "killsteals", 1 );
    }
}

_id_229F()
{
    level._id_18B4 = [];
    level._id_18BC = [];
    level._id_18B1 = [];
    level._id_18B2 = [];
    level._id_18B5 = [];
    level._id_18B6 = [];
    level._id_18B9 = [];
    level._id_18B3 = [];
    level._id_18B7 = [];
    level._id_18BB = [];
    level._id_18BA = [];
    level._id_18B8 = [];

    if ( level._id_2A31 )
    {
        var_0 = level._id_3D88;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            level._id_18B4[var_1] = undefined;
            level._id_18BC[var_1] = undefined;
            level._id_18B1[var_1] = undefined;
            level._id_18B2[var_1] = undefined;
            level._id_18B5[var_1] = undefined;
            level._id_18B6[var_1] = undefined;
            level._id_18B9[var_1] = undefined;
            level._id_18B3[var_1] = undefined;
            level._id_18B7[var_1] = undefined;
            level._id_18BB[var_1] = undefined;
            level._id_18BA[var_1] = undefined;
            level._id_18B8[var_1] = undefined;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        level._id_18B4["axis"] = undefined;
        level._id_18BC["axis"] = undefined;
        level._id_18B1["axis"] = undefined;
        level._id_18B2["axis"] = undefined;
        level._id_18B5["axis"] = undefined;
        level._id_18B6["axis"] = undefined;
        level._id_18B9["axis"] = undefined;
        level._id_18B3["axis"] = undefined;
        level._id_18B7["axis"] = undefined;
        level._id_18BB["axis"] = undefined;
        level._id_18BA["axis"] = undefined;
        level._id_18B8["axis"] = undefined;
        level._id_18B4["allies"] = undefined;
        level._id_18BC["allies"] = undefined;
        level._id_18B1["allies"] = undefined;
        level._id_18B2["allies"] = undefined;
        level._id_18B5["allies"] = undefined;
        level._id_18B6["allies"] = undefined;
        level._id_18B9["allies"] = undefined;
        level._id_18B3["allies"] = undefined;
        level._id_18B7["allies"] = undefined;
        level._id_18BB["allies"] = undefined;
        level._id_18BA["allies"] = undefined;
        level._id_18B8["allies"] = undefined;
    }

    level._id_18B4["none"] = undefined;
    level._id_18BC["none"] = undefined;
    level._id_18B1["none"] = undefined;
    level._id_18B2["none"] = undefined;
    level._id_18B5["none"] = undefined;
    level._id_18B6["none"] = undefined;
    level._id_18B9["none"] = undefined;
    level._id_18B3["none"] = undefined;
    level._id_18B7["none"] = undefined;
    level._id_18BB["none"] = undefined;
    level._id_18BA["none"] = undefined;
    level._id_18B8["none"] = undefined;
    level._id_18BD = undefined;
}

_id_310B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( level._id_3D7E && _func_0012( var_2._id_0278 ) )
    {
        level._id_18B4[var_2._id_0278] = var_0;
        level._id_18BC[var_2._id_0278] = var_1;
        level._id_18B1[var_2._id_0278] = var_2;
        level._id_18B2[var_2._id_0278] = var_3;
        level._id_18B5[var_2._id_0278] = var_4;
        level._id_18B6[var_2._id_0278] = var_5;
        level._id_18B9[var_2._id_0278] = var_6;
        level._id_18B3[var_2._id_0278] = var_7;
        level._id_18B7[var_2._id_0278] = var_8;
        level._id_18BB[var_2._id_0278] = _id_0454::_id_1DDB();
        level._id_18BA[var_2._id_0278] = _id_0454::_id_1DDB();
        level._id_18B8[var_2._id_0278] = var_9;
    }

    level._id_18B4["none"] = var_0;
    level._id_18BC["none"] = var_1;
    level._id_18B1["none"] = var_2;
    level._id_18B2["none"] = var_3;
    level._id_18B5["none"] = var_4;
    level._id_18B6["none"] = var_5;
    level._id_18B9["none"] = var_6;
    level._id_18B3["none"] = var_7;
    level._id_18B7["none"] = var_8;
    level._id_18BB["none"] = _id_0454::_id_1DDB();
    level._id_18BA["none"] = _id_0454::_id_1DDB();
    level._id_18BA["none"] = _id_0454::_id_1DDB();
    level._id_18B8["none"] = var_9;
}

_id_1789()
{
    if ( level._id_2A31 )
    {
        for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
        {
            level._id_18B4[level._id_3D88[var_0]] = undefined;
            level._id_18BC[level._id_3D88[var_0]] = undefined;
            level._id_18B1[level._id_3D88[var_0]] = undefined;
            level._id_18B2[level._id_3D88[var_0]] = undefined;
            level._id_18B5[level._id_3D88[var_0]] = undefined;
            level._id_18B6[level._id_3D88[var_0]] = undefined;
            level._id_18B9[level._id_3D88[var_0]] = undefined;
            level._id_18B3[level._id_3D88[var_0]] = undefined;
            level._id_18B7[level._id_3D88[var_0]] = undefined;
            level._id_18BB[level._id_3D88[var_0]] = undefined;
            level._id_18BA[level._id_3D88[var_0]] = undefined;
            level._id_18B8[level._id_3D88[var_0]] = undefined;
        }
    }
    else
    {
        level._id_18B4["axis"] = undefined;
        level._id_18BC["axis"] = undefined;
        level._id_18B1["axis"] = undefined;
        level._id_18B2["axis"] = undefined;
        level._id_18B5["axis"] = undefined;
        level._id_18B6["axis"] = undefined;
        level._id_18B9["axis"] = undefined;
        level._id_18B3["axis"] = undefined;
        level._id_18B7["axis"] = undefined;
        level._id_18BB["axis"] = undefined;
        level._id_18BA["axis"] = undefined;
        level._id_18B8["axis"] = undefined;
        level._id_18B4["allies"] = undefined;
        level._id_18BC["allies"] = undefined;
        level._id_18B1["allies"] = undefined;
        level._id_18B2["allies"] = undefined;
        level._id_18B5["allies"] = undefined;
        level._id_18B6["allies"] = undefined;
        level._id_18B9["allies"] = undefined;
        level._id_18B3["allies"] = undefined;
        level._id_18B7["allies"] = undefined;
        level._id_18BB["allies"] = undefined;
        level._id_18BA["allies"] = undefined;
        level._id_18B8["allies"] = undefined;
    }

    level._id_18B4["none"] = undefined;
    level._id_18BC["none"] = undefined;
    level._id_18B1["none"] = undefined;
    level._id_18B2["none"] = undefined;
    level._id_18B5["none"] = undefined;
    level._id_18B6["none"] = undefined;
    level._id_18B9["none"] = undefined;
    level._id_18B3["none"] = undefined;
    level._id_18B7["none"] = undefined;
    level._id_18BB["none"] = undefined;
    level._id_18BA["none"] = undefined;
    level._id_18B8["none"] = undefined;
    level._id_18BD = undefined;
}

_id_14C7()
{
    level waittill( "round_end_finished" );
    level._id_38DE = 1;
    var_0 = "none";

    if ( _func_0012( level._id_18BD ) )
        var_0 = level._id_18BD;

    var_1 = level._id_18B4[var_0];
    var_2 = level._id_18BC[var_0];
    var_3 = level._id_18B1[var_0];
    var_4 = level._id_18B2[var_0];
    var_5 = level._id_18B5[var_0];
    var_6 = level._id_18B6[var_0];
    var_7 = level._id_18B9[var_0];
    var_8 = level._id_18B3[var_0];
    var_9 = level._id_18B7[var_0];
    var_10 = level._id_18BB[var_0];
    var_11 = level._id_18BA[var_0];
    var_12 = level._id_18B8[var_0];

    if ( !_func_0012( var_2 ) || !_func_0012( var_3 ) )
    {
        level._id_38DE = 0;
        level notify( "final_killcam_done" );
        return;
    }

    var_13 = 15;
    var_14 = var_11 - var_10;

    if ( var_14 > var_13 )
    {
        level._id_38DE = 0;
        level notify( "final_killcam_done" );
        return;
    }

    if ( _func_0012( var_3 ) )
    {
        var_3._id_18B0 = 1;

        if ( level._id_1AD1 == "conf" && _func_0012( level._id_18B1[var_3._id_0278] ) && level._id_18B1[var_3._id_0278] == var_3 )
        {
            var_3 _id_0485::_id_2FF7( "ch_theedge" );

            if ( _func_0012( var_3._id_293C["revenge"] ) )
                var_3 _id_0485::_id_2FF7( "ch_moneyshot" );

            if ( _func_0012( var_3._id_21F0 ) && var_3._id_21F0 )
                var_3 _id_0485::_id_2FF7( "ch_lastresort" );

            if ( _func_0012( var_2 ) && _func_0012( var_2._id_1820 ) && _func_0012( var_2._id_1820["stickKill"] ) && var_2._id_1820["stickKill"] )
                var_3 _id_0485::_id_2FF7( "ch_stickman" );

            if ( _func_0012( var_2._id_098D[var_3._id_1F28] ) && _func_0012( var_2._id_098D[var_3._id_1F28]._id_3940 ) && _func_0012( var_2._id_098D[var_3._id_1F28]._id_02C5 ) && _func_006C( var_2._id_098D[var_3._id_1F28]._id_3940, "MOD_MELEE" ) && _func_006C( var_2._id_098D[var_3._id_1F28]._id_02C5, "riotshield_mp" ) )
                var_3 _id_0485::_id_2FF7( "ch_owned" );

            switch ( level._id_18B9[var_3._id_0278] )
            {
                case "artillery_mp":
                    var_3 _id_0485::_id_2FF7( "ch_finishingtouch" );
                    break;
                case "stealth_bomb_mp":
                    var_3 _id_0485::_id_2FF7( "ch_technokiller" );
                    break;
                case "pavelow_minigun_mp":
                    var_3 _id_0485::_id_2FF7( "ch_transformer" );
                    break;
                case "sentry_minigun_mp":
                    var_3 _id_0485::_id_2FF7( "ch_absentee" );
                    break;
                case "ac130_40mm_mp":
                case "ac130_105mm_mp":
                case "ac130_25mm_mp":
                    var_3 _id_0485::_id_2FF7( "ch_deathfromabove" );
                    break;
                case "remotemissile_projectile_mp":
                    var_3 _id_0485::_id_2FF7( "ch_dronekiller" );
                    break;
                case "cobra_20mm_mp":
                    var_3 _id_0485::_id_2FF7( "ch_og" );
                    break;
                default:
                    break;
            }
        }
    }

    var_15 = ( _func_0020() - var_2._id_125E ) / 1000;
    var_16 = level._id_2EEE;

    for ( var_18 = _func_00B7( var_16 ); _func_0012( var_18 ); var_18 = _func_00B8( var_16, var_18 ) )
    {
        var_17 = var_16[var_18];

        if ( _func_0012( level._id_2B64 ) )
            var_17 _meth_8147( level._id_2B72, 0 );
        else
            var_17 _meth_8147( "", 0 );

        var_17._id_013F = var_2 _meth_807B();
        var_17 thread _id_0483::_id_2507( var_4, var_5, var_6, var_7, var_15 + var_8, var_9, 0, 12, var_3, var_2, var_12 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    wait 0.1;

    while ( _id_08AF() )
        wait 0.05;

    level notify( "final_killcam_done" );
    level._id_38DE = 0;
}

_id_08AF()
{
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0012( var_1._id_2507 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_322A()
{
    self._id_2515 = [];
    self._id_3CE2 = undefined;
    self._id_24BD = undefined;
    self._id_263D = undefined;
    self._id_01BC["cur_kill_streak"] = 0;
    self._id_01BC["cur_kill_streak_for_nuke"] = 0;
    _id_0477::_id_13D2();
}

_id_1D02( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) || var_0 == var_1 && !_func_01E9( var_0 ) )
        return undefined;

    switch ( var_2 )
    {
        case "apache_minigun_mp":
        case "gas_strike_mp":
        case "guard_dog_mp":
        case "agent_mp":
        case "osprey_minigun_mp":
        case "littlebird_guard_minigun_mp":
        case "pavelow_minigun_mp":
        case "stealth_bomb_mp":
        case "artillery_mp":
        case "bouncingbetty_mp":
        case "bomb_site_mp":
            return var_1._id_250A;
        case "cobra_ffar_mp":
            if ( _func_0012( var_1._id_01AB ) )
                return var_1._id_01AB;
        case "sam_projectile_mp":
            if ( _func_0012( var_1._id_332A ) && _func_0012( var_1._id_332A._id_250A ) )
                return var_1._id_332A._id_250A;

            break;
        case "ims_projectile_mp":
            if ( _func_0012( var_0 ) && _func_0012( var_0._id_21BB ) )
                return var_0._id_21BB;

            break;
        case "ball_drone_projectile_mp":
        case "ball_drone_gun_mp":
            if ( _func_00F1( var_0 ) && _func_0012( var_0._id_0A67 ) && _func_0012( var_0._id_0A67._id_3FBC ) && _func_0012( var_0._id_0A67._id_3FBC._id_250A ) )
                return var_0._id_0A67._id_3FBC._id_250A;

            break;
        case "xm45_mp":
            if ( _func_0012( var_0 ) && _func_0012( var_1 ) )
                return var_1._id_250A;

            break;
        case "none":
            if ( _func_0012( var_1._id_0277 ) && var_1._id_0277 == "care_package" )
                return var_1._id_250A;

            break;
        case "ugv_turret_mp":
        case "osprey_player_minigun_mp":
        case "remote_turret_mp":
        case "remotemissile_projectile_mp":
        case "ac130_40mm_mp":
        case "ac130_105mm_mp":
        case "ac130_25mm_mp":
            return undefined;
    }

    if ( _id_0454::isdestructibleweapon( var_2 ) || _id_0454::isbombsiteweapon( var_2 ) )
    {
        if ( _func_0012( var_1._id_250A ) && !var_0 _id_0990() )
            return var_1._id_250A;
        else
            return undefined;
    }

    return var_1;
}

_id_0990()
{
    if ( !_func_0012( self ) )
        return 0;

    if ( _func_0012( level._id_05DB ) && self == level._id_05DB )
        return 1;

    if ( _func_0012( level._id_0ECD ) && _func_0012( level._id_0ECD._id_1F37 ) && self == level._id_0ECD._id_1F37 )
        return 1;

    if ( _func_0012( level._id_3155 ) && _func_0012( level._id_3155._id_01AB ) && self == level._id_3155._id_01AB )
        return 1;

    if ( _func_0012( self._id_418A ) && self._id_418A )
        return 1;

    if ( _func_0012( self._id_4189 ) && self._id_4189 )
        return 1;
    else if ( _func_0012( self.using_remote_a10 ) )
        return 1;

    return 0;
}

_id_2108( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = [];
    var_5[0] = 2;
    var_5[1] = 3;
    var_5[2] = 5;
    var_5[3] = 7;

    if ( !_func_001D( "scr_hitloc_debug" ) )
        return;

    if ( !_func_0012( var_0._id_2109 ) )
    {
        for ( var_6 = 0; var_6 < 6; var_6++ )
            var_0 _meth_8132( "ui_hitloc_" + var_6, "" );

        var_0._id_2109 = 1;
    }

    if ( level._id_3AB2 || !_func_00F1( var_0 ) )
        return;

    var_7 = 6;

    if ( !_func_0012( var_0._id_1213 ) )
    {
        var_0._id_1213 = [];

        for ( var_6 = 0; var_6 < var_7; var_6++ )
        {
            var_0._id_1213[var_6] = _func_00E3();
            var_0._id_1213[var_6]._id_0086 = 0;
            var_0._id_1213[var_6]._id_2107 = "";
            var_0._id_1213[var_6]._id_0CA2 = 0;
            var_0._id_1213[var_6]._id_24BE = 0;
            var_0._id_1213[var_6]._id_0F9C = 0;
        }

        var_0._id_1214 = 0;
        var_0._id_1215 = undefined;
    }

    for ( var_6 = var_7 - 1; var_6 > 0; var_6-- )
    {
        var_0._id_1213[var_6]._id_0086 = var_0._id_1213[var_6 - 1]._id_0086;
        var_0._id_1213[var_6]._id_2107 = var_0._id_1213[var_6 - 1]._id_2107;
        var_0._id_1213[var_6]._id_0CA2 = var_0._id_1213[var_6 - 1]._id_0CA2;
        var_0._id_1213[var_6]._id_24BE = var_0._id_1213[var_6 - 1]._id_24BE;
        var_0._id_1213[var_6]._id_0F9C = var_0._id_1213[var_6 - 1]._id_0F9C;
    }

    var_0._id_1213[0]._id_0086 = var_2;
    var_0._id_1213[0]._id_2107 = var_3;
    var_0._id_1213[0]._id_0CA2 = var_4 & level._id_2170;
    var_0._id_1213[0]._id_24BE = var_1 _id_0454::_id_23F6();

    if ( _func_0012( var_0._id_1215 ) && var_0._id_1215 != var_1 )
    {
        var_0._id_1214++;

        if ( var_0._id_1214 == var_5.size )
            var_0._id_1214 = 0;
    }

    var_0._id_1215 = var_1;
    var_0._id_1213[0]._id_0F9C = var_0._id_1214;

    for ( var_6 = 0; var_6 < var_7; var_6++ )
    {
        var_8 = "^" + var_5[var_0._id_1213[var_6]._id_0F9C];

        if ( var_0._id_1213[var_6]._id_2107 != "" )
        {
            var_9 = var_8 + var_0._id_1213[var_6]._id_2107;

            if ( var_0._id_1213[var_6]._id_0CA2 )
                var_9 += " (BP)";

            if ( var_0._id_1213[var_6]._id_24BE )
                var_9 += " (Jugg)";

            var_0 _meth_8132( "ui_hitloc_" + var_6, var_9 );
        }

        var_0 _meth_8132( "ui_hitloc_damage_" + var_6, var_8 + var_0._id_1213[var_6]._id_0086 );
    }
}

_id_1EAF()
{
    self endon( "death" );
    self endon( "disconnect" );
    self notify( "giveRecentShieldXP" );
    self endon( "giveRecentShieldXP" );
    self._id_30FD++;
    wait 20.0;
    self._id_30FD = 0;
}

_id_0D87( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = _func_001C( "g_gametype" );

    if ( _func_0012( var_5 ) && var_5 == "MOD_CRUSH" && _func_0012( var_0 ) && _func_0012( var_0._id_0061 ) && var_0._id_0061 == "script_vehicle" )
        return "crushed";

    if ( !_id_0454::_id_2430( var_2 ) )
        return "!isReallyAlive( victim )";

    if ( var_6 == "xm45_mp" && var_5 != "MOD_PROJECTILE" && _func_0012( var_1._id_01AB ) )
    {
        var_0 = var_1;
        var_1 = var_1._id_01AB;
    }

    if ( _func_0012( var_1 ) && var_1._id_0061 == "script_origin" && _func_0012( var_1._id_029D ) && var_1._id_029D == "soft_landing" )
        return "soft_landing";

    if ( var_6 == "killstreak_emp_mp" )
        return "sWeapon == killstreak_emp_mp";

    if ( var_6 == "bouncingbetty_mp" && !_id_0497::_id_28C9( var_0, var_2 ) )
        return "mineDamageHeightPassed";

    if ( var_6 == "bouncingbetty_mp" && ( var_2 _meth_806A() == "crouch" || var_2 _meth_806A() == "prone" ) )
        var_3 = _func_0045( var_3 / 2 );

    if ( var_6 == "xm25_mp" && var_5 == "MOD_IMPACT" )
        var_3 = 95;

    if ( var_6 == "emp_grenade_mp" && var_5 != "MOD_IMPACT" )
        var_2 notify( "emp_grenaded", var_1 );

    if ( _func_0012( level._id_2118 ) )
        return "level.hostMigrationTimer";

    if ( var_6 == "xm45_mp" && var_5 == "MOD_IMPACT" )
    {
        var_3 = 95;
        var_2 _meth_8070( "concussion_grenade_mp", level._id_0FE1 );
    }

    if ( var_5 == "MOD_FALLING" )
        var_2 thread _id_1683( var_3 );

    if ( var_5 == "MOD_EXPLOSIVE_BULLET" && var_3 != 1 )
    {
        var_3 *= _func_001E( "scr_explBulletMod" );
        var_3 = _func_0045( var_3 );
    }

    if ( _func_0012( var_1 ) && var_1._id_0061 == "worldspawn" )
        var_1 = undefined;

    if ( _func_0012( var_1 ) && _func_0012( var_1._id_1F37 ) )
        var_1 = var_1._id_1F37;

    var_12 = _func_0012( var_1 ) && !_func_0012( var_1._id_1F37 ) && ( var_1._id_0061 == "script_vehicle" || var_1._id_0061 == "misc_turret" || var_1._id_0061 == "script_model" );
    var_13 = _id_0454::_id_0991( var_2, var_1 );
    var_14 = _func_0012( var_1 ) && _func_0012( var_0 ) && _func_0012( var_2 ) && _func_00F1( var_1 ) && var_1 == var_0 && var_1 == var_2 && !_func_0012( var_0._id_2F53 );

    if ( var_14 )
        return "attackerIsInflictorVictim";

    var_15 = 0.0;

    if ( var_4 & level._id_2175 )
    {
        var_15 = 0.0;
        var_3 = 0.0;
    }
    else if ( var_9 == "shield" )
    {
        if ( var_13 && level._id_1A35 == 0 )
            return "attackerIsHittingTeammate";

        if ( var_5 == "MOD_PISTOL_BULLET" || var_5 == "MOD_RIFLE_BULLET" || var_5 == "MOD_EXPLOSIVE_BULLET" && !var_13 )
        {
            if ( _func_00F1( var_1 ) )
            {
                var_1._id_2584 = var_2;
                var_1._id_2585 = _func_0020();
            }

            var_2 notify( "shield_blocked" );

            if ( _id_0454::_id_23C9( var_6 ) )
                var_16 = 25;
            else
                var_16 = _id_04CB::_id_0D65( var_2, var_1, var_3, var_5, var_6, var_7, var_8, var_9 );

            var_2._id_3852 += var_16;

            if ( !_id_0454::_id_23C9( var_6 ) || _id_0362::_id_0F7C() )
                var_2._id_3851++;

            if ( var_2._id_3851 >= level._id_329E )
            {
                if ( self._id_30FD > 4 )
                    var_17 = _func_0045( 50 / self._id_30FD );
                else
                    var_17 = 50;

                var_2 thread _id_048D::_id_1EAD( "shield_damage", var_17 );
                var_2 thread _id_1EAF();
                var_2 thread _id_0485::_id_1AEE( "shield_damage", var_2._id_3852 );
                var_2 thread _id_0485::_id_1AEE( "shield_bullet_hits", var_2._id_3851 );
                var_2._id_3852 = 0;
                var_2._id_3851 = 0;
            }
        }

        if ( var_4 & level._id_2172 )
        {
            if ( !var_13 )
                var_2 thread _id_0485::_id_1AEE( "shield_explosive_hits", 1 );

            var_9 = "none";

            if ( !( var_4 & level._id_2173 ) )
                var_3 *= 0.0;
        }
        else if ( var_4 & level._id_2174 )
        {
            if ( _func_0012( var_0 ) && _func_0012( var_0._id_3C4A ) && var_0._id_3C4A == var_2 )
                var_3 = 151;

            var_2 thread _id_0485::_id_1AEE( "shield_explosive_hits", 1 );
            var_9 = "none";
        }
        else
            return "hit shield";
    }
    else if ( var_5 == "MOD_MELEE" && _func_006C( var_6, "riotshield" ) )
    {
        if ( !( var_13 && level._id_1A35 == 0 ) )
        {
            var_15 = 0.0;
            var_2 _meth_8071( 0.0 );
        }
    }

    if ( _func_0012( var_0 ) && _func_0012( var_0._id_3C4A ) && var_0._id_3C4A == var_2 )
        var_3 = 151;

    if ( !var_13 )
        var_3 = _id_04CB::_id_0D65( var_2, var_1, var_3, var_5, var_6, var_7, var_8, var_9, var_0 );

    if ( _func_0012( level._id_2942 ) )
        var_3 = [[ level._id_2942 ]]( var_2, var_1, var_3, var_5, var_6, var_7, var_8, var_9 );

    if ( !var_3 )
        return "!iDamage";

    var_2._id_216A = var_4;
    var_2._id_2176 = _func_0020();

    if ( game["state"] == "postgame" )
        return "game[ state ] == postgame";

    if ( var_2._id_0202 == "spectator" )
        return "victim.sessionteam == spectator";

    if ( _func_0012( var_2._id_0DCD ) && !var_2._id_0DCD )
        return "!victim.canDoCombat";

    if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && _func_0012( var_1._id_0DCD ) && !var_1._id_0DCD )
        return "!eAttacker.canDoCombat";

    if ( var_12 && var_13 )
    {
        if ( var_5 == "MOD_CRUSH" )
        {
            var_2 _id_0454::_id_0571();
            return "suicide crush";
        }

        if ( !level._id_1A35 )
            return "!level.friendlyfire";
    }

    if ( _func_0161( self ) )
        self [[ level._id_0BDE["on_damaged"] ]]( var_1, var_3, var_5, var_6, var_0, var_9 );

    if ( !_func_0012( var_8 ) )
        var_4 |= level._id_216C;

    var_18 = 0;

    if ( var_2._id_010C == var_2._id_0163 && ( !_func_0012( var_2._id_0148 ) || !var_2._id_0148 ) || !_func_0012( var_2._id_0994 ) && !_func_0012( var_2._id_0148 ) )
    {
        var_2._id_0994 = [];
        var_2._id_098D = [];
    }

    if ( _id_0454::_id_23DE( var_6, var_9, var_5, var_1 ) )
        var_5 = "MOD_HEAD_SHOT";

    if ( _id_0496::_id_1E43( "game", "onlyheadshots" ) )
    {
        if ( var_5 == "MOD_PISTOL_BULLET" || var_5 == "MOD_RIFLE_BULLET" || var_5 == "MOD_EXPLOSIVE_BULLET" )
            return "getTweakableValue( game, onlyheadshots )";
        else if ( var_5 == "MOD_HEAD_SHOT" )
        {
            if ( var_2 _id_0454::_id_23F6() )
                var_3 = 75;
            else
                var_3 = 150;
        }
    }

    if ( var_6 == "none" && _func_0012( var_0 ) )
    {
        if ( _func_0012( var_0._id_13C0 ) && _func_006C( var_0._id_13C0, "vehicle_" ) )
            var_6 = "destructible_car";
    }

    if ( _func_0020() < var_2._id_3A7B + level._id_2535 )
    {
        var_19 = _func_0045( _func_0049( var_2._id_010C / 4, 1 ) );

        if ( var_3 >= var_19 && _id_0454::_id_2401( var_6 ) && var_5 != "MOD_MELEE" )
            var_3 = var_19;
    }

    if ( !( var_4 & level._id_216D ) )
    {
        if ( !level._id_3D7E && var_12 && _func_0012( var_1._id_01AB ) && var_1._id_01AB == var_2 )
        {
            if ( var_5 == "MOD_CRUSH" )
                var_2 _id_0454::_id_0571();

            return "ffa suicide";
        }

        if ( ( _func_006C( var_5, "MOD_GRENADE" ) || _func_006C( var_5, "MOD_EXPLOSIVE" ) || _func_006C( var_5, "MOD_PROJECTILE" ) ) && _func_0012( var_0 ) && _func_0012( var_1 ) )
        {
            if ( var_2 != var_1 && var_0._id_0061 == "grenade" && var_2._id_25CB + 3500 > _func_0020() && _func_0012( var_2._id_25C9 ) && _func_0055( var_0._id_01A8, var_2._id_25C9._id_01A8 ) < 250 )
                return "spawnkill grenade protection";

            var_2._id_1820 = [];
            var_2._id_1820["damageTime"] = _func_0020();
            var_2._id_1820["damageId"] = var_0 _meth_807B();
            var_2._id_1820["returnToSender"] = 0;
            var_2._id_1820["counterKill"] = 0;
            var_2._id_1820["chainKill"] = 0;
            var_2._id_1820["cookedKill"] = 0;
            var_2._id_1820["throwbackKill"] = 0;
            var_2._id_1820["suicideGrenadeKill"] = 0;
            var_2._id_1820["weapon"] = var_6;
            var_20 = _func_006C( var_6, "frag_" );

            if ( var_1 != var_2 )
            {
                if ( ( _func_006C( var_6, "c4_" ) || _func_006C( var_6, "claymore_" ) ) && _func_0012( var_1 ) && _func_0012( var_0._id_01AB ) )
                {
                    var_2._id_1820["returnToSender"] = var_0._id_01AB == var_2;
                    var_2._id_1820["counterKill"] = _func_0012( var_0._id_43D8 );
                    var_2._id_1820["chainKill"] = _func_0012( var_0._id_43D5 );
                    var_2._id_1820["bulletPenetrationKill"] = _func_0012( var_0._id_43DA );
                    var_2._id_1820["cookedKill"] = 0;
                }

                if ( _func_0012( var_1._id_25A5 ) && var_1._id_25A5 >= _func_0020() - 50 && var_20 )
                    var_2._id_1820["suicideGrenadeKill"] = 1;
            }

            if ( var_20 )
            {
                var_2._id_1820["cookedKill"] = _func_0012( var_0._id_23BA );
                var_2._id_1820["throwbackKill"] = _func_0012( var_0._id_3DE0 );
            }

            var_2._id_1820["stickKill"] = _func_0012( var_0._id_2454 ) && var_0._id_2454 == "enemy";
            var_2._id_1820["stickFriendlyKill"] = _func_0012( var_0._id_2454 ) && var_0._id_2454 == "friendly";

            if ( _func_00F1( var_1 ) && var_1 != self && var_11 != "aliens" )
                _id_0476::_id_36D6( var_0, var_1, var_6 );
        }

        if ( _func_006C( var_5, "MOD_IMPACT" ) && ( var_6 == "m320_mp" || _func_006C( var_6, "gl" ) || _func_006C( var_6, "gp25" ) || var_6 == "xm25_mp" ) )
        {
            if ( _func_00F1( var_1 ) && var_1 != self && var_11 != "aliens" )
                _id_0476::_id_36D6( var_0, var_1, var_6 );
        }

        if ( _func_00F1( var_1 ) && _func_0012( var_1._id_01BC["participation"] ) )
            var_1._id_01BC["participation"]++;
        else if ( _func_00F1( var_1 ) )
            var_1._id_01BC["participation"] = 1;

        var_21 = var_2._id_010C / var_2._id_0163;

        if ( _func_001C( "g_gametype" ) == "cranked" )
        {
            if ( _func_0012( var_2._id_107E ) )
                var_3 = _func_0045( var_3 * 1.3 );
        }

        if ( var_13 )
        {
            if ( !_id_0454::_id_27B1() && _func_00F1( var_1 ) )
                var_1 _id_0454::_id_21D3( "mostff", 1 );

            if ( level._id_1A35 == 0 || !_func_00F1( var_1 ) && level._id_1A35 != 1 )
            {
                if ( var_6 == "artillery_mp" || var_6 == "stealth_bomb_mp" )
                    var_2 _id_121E( var_0, var_6, var_5, var_3, var_4, var_1 );

                return "friendly fire";
            }
            else if ( level._id_1A35 == 1 )
            {
                if ( var_3 < 1 )
                    var_3 = 1;

                if ( var_2 _id_0454::_id_23F6() )
                    var_3 = _id_04CB::_id_0D65( var_2, var_1, var_3, var_5, var_6, var_7, var_8, var_9 );

                var_2._id_2594 = 0;
                var_2 _id_18F2( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_15 );
            }
            else if ( level._id_1A35 == 2 && _id_0454::_id_2430( var_1 ) )
            {
                var_3 = _func_0045( var_3 * 0.5 );

                if ( var_3 < 1 )
                    var_3 = 1;

                var_1._id_2594 = 0;
                var_1._id_1A33 = 1;
                var_1 _id_18F2( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_15 );
                var_1._id_1A33 = undefined;
            }
            else if ( level._id_1A35 == 3 && _id_0454::_id_2430( var_1 ) )
            {
                var_3 = _func_0045( var_3 * 0.5 );

                if ( var_3 < 1 )
                    var_3 = 1;

                var_2._id_2594 = 0;
                var_1._id_2594 = 0;
                var_2 _id_18F2( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_15 );

                if ( _id_0454::_id_2430( var_1 ) )
                {
                    var_1._id_1A33 = 1;
                    var_1 _id_18F2( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_15 );
                    var_1._id_1A33 = undefined;
                }
            }

            var_18 = 1;
        }
        else
        {
            if ( var_3 < 1 )
                var_3 = 1;

            if ( _func_0012( var_1 ) && _func_00F1( var_1 ) )
                _id_0673( var_2, var_1, var_0, var_6, var_3, var_7, var_8, var_9, var_10, var_5 );

            if ( _func_0012( var_1 ) && !_func_00F1( var_1 ) && _func_0012( var_1._id_01AB ) && ( !_func_0012( var_1._id_337D ) || !var_1._id_337D ) )
                _id_0673( var_2, var_1._id_01AB, var_0, var_6, var_3, var_7, var_8, var_9, var_10, var_5 );
            else if ( _func_0012( var_1 ) && !_func_00F1( var_1 ) && _func_0012( var_1._id_3557 ) && _func_0012( var_1._id_337D ) && var_1._id_337D )
                _id_0673( var_2, var_1._id_3557, var_0, var_6, var_3, var_7, var_8, var_9, var_10, var_5 );

            if ( var_5 == "MOD_EXPLOSIVE" || var_5 == "MOD_GRENADE_SPLASH" && var_3 < var_2._id_010C )
                var_2 notify( "survived_explosion", var_1 );

            if ( _func_0012( var_1 ) )
                level._id_25B2 = var_1;

            if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && _func_0012( var_6 ) )
                var_1 thread _id_0497::_id_0EAC( var_6, var_2 );

            if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && _func_0012( var_6 ) && var_1 != var_2 )
            {
                var_1 thread _id_0441::_id_120D( self, var_3, var_6 );
                var_2._id_0993 = var_1._id_01A8;
            }
            else
                var_2._id_0993 = undefined;

            if ( _func_006C( var_5, "MOD_GRENADE" ) && _func_0012( var_0._id_23BA ) )
                var_2._id_43D6 = _func_0020();
            else
                var_2._id_43D6 = undefined;

            var_2._id_2594 = _func_0012( var_1 ) && var_1 != var_2;

            if ( var_2._id_2594 )
                var_1._id_120E[var_2._id_1F28] = _func_0020();

            var_2 _id_18F2( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_15 );

            if ( _func_0012( level._id_05DB ) && _func_0012( var_1 ) && level._id_05DB == var_1 )
                level notify( "ai_pain", var_2 );

            var_2 thread _id_0485::_id_2EC8( var_0, var_1, var_3, var_5, var_6, var_9 );
        }

        if ( var_12 && _func_0012( var_1._id_1F37 ) )
            var_22 = var_1._id_1F37;
        else
            var_22 = var_1;

        if ( _func_0012( var_22 ) && var_22 != var_2 && var_3 > 0 && ( !_func_0012( var_9 ) || var_9 != "shield" ) )
        {
            if ( var_4 & level._id_2175 )
                var_23 = "stun";
            else if ( _func_008B( var_5 ) && var_2 _id_0454::_id_0536( "_specialty_blastshield" ) )
                var_23 = "hitblastshield";
            else if ( var_2 _id_0454::_id_0536( "specialty_combathigh" ) )
                var_23 = "hitendgame";
            else if ( _func_0012( var_2._id_2679 ) && var_5 != "MOD_HEAD_SHOT" )
                var_23 = "hitlightarmor";
            else if ( _id_04CA::hasheavyarmor( var_2 ) )
                var_23 = "hitlightarmor";
            else if ( var_2 _id_0454::_id_23F6() )
                var_23 = "hitjuggernaut";
            else if ( var_2 _id_0454::_id_0536( "specialty_moreHealth" ) )
                var_23 = "hitmorehealth";
            else if ( !_id_38C8( var_6 ) )
                var_23 = "none";
            else
                var_23 = "standard";

            var_22 thread _id_0471::_id_40C6( var_23 );
        }

        _id_0476::_id_36CC( var_2, 1 );
    }

    if ( _func_0012( var_1 ) && var_1 != var_2 && !var_18 )
        level._id_4179 = 0;

    if ( var_3 > 10 && _func_0012( var_0 ) && !var_2 _id_0454::_id_246D() && _func_00F1( var_2 ) )
    {
        var_2 thread _id_0490::_id_0B31( var_0._id_01A8 );

        if ( _func_00F1( var_0 ) && var_5 == "MOD_MELEE" )
            var_0 thread _id_0490::_id_0B32();
    }

    _id_2108( var_1, var_2, var_3, var_9, var_4 );

    if ( _func_0012( var_1 ) && var_1 != var_2 )
    {
        if ( _func_00F1( var_1 ) )
            var_1 _id_0454::_id_21D3( "damagedone", var_3 );

        var_2 _id_0454::_id_21D3( "damagetaken", var_3 );
    }

    if ( _func_01E9( self ) )
        self [[ level._id_06ED[self._id_06F5]["on_damaged_finished"] ]]( var_0, var_1, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

    return "finished";
}

_id_38C8( var_0 )
{
    switch ( var_0 )
    {
        case "stealth_bomb_mp":
        case "artillery_mp":
            return 0;
    }

    return 1;
}

_id_0EC1( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_4 == "MOD_PISTOL_BULLET" || var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_HEAD_SHOT" )
    {
        if ( _func_0055( var_0._id_01A8, var_1._id_01A8 ) > 256 )
            return;

        var_5 = var_0 _meth_8102();

        if ( _func_005A( var_5 ) < 10 )
            return;

        var_6 = _id_0454::_id_18DD( var_0, var_1, 25 );

        if ( var_6 )
            var_0 thread _id_3C52();
    }
}

_id_3C52( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    self._id_22EB = 1;
    self._id_29D3 = 0.05;
    _id_0497::_id_40ED();
    wait 0.5;
    self._id_29D3 = 1;

    if ( _id_0454::_id_0536( "specialty_lightweight" ) )
        self._id_29D3 = _id_0454::_id_268C();

    _id_0497::_id_40ED();
    self._id_22EB = 0;
}

_id_0673( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( !_func_0012( var_0._id_098D ) )
        var_0._id_098D = [];

    if ( !_func_0012( var_0._id_098D[var_1._id_1F28] ) )
    {
        var_0._id_0994[var_1._id_1F28] = var_1;
        var_0._id_098D[var_1._id_1F28] = _func_00E3();
        var_0._id_098D[var_1._id_1F28]._id_0086 = 0;
        var_0._id_098D[var_1._id_1F28]._id_098E = var_1;
        var_0._id_098D[var_1._id_1F28]._id_1932 = _func_0020();
    }

    if ( _id_0497::_id_242D( var_3 ) && !_id_0497::_id_2443( var_3 ) )
        var_0._id_098D[var_1._id_1F28]._id_242B = 1;

    var_0._id_098D[var_1._id_1F28]._id_0086 += var_4;
    var_0._id_098D[var_1._id_1F28]._id_02C5 = var_3;
    var_0._id_098D[var_1._id_1F28]._id_42E8 = var_5;
    var_0._id_098D[var_1._id_1F28]._id_41D2 = var_6;
    var_0._id_098D[var_1._id_1F28]._id_3855 = var_7;
    var_0._id_098D[var_1._id_1F28]._id_01D1 = var_8;
    var_0._id_098D[var_1._id_1F28]._id_3940 = var_9;
    var_0._id_098D[var_1._id_1F28]._id_098E = var_1;
    var_0._id_098D[var_1._id_1F28]._id_25F0 = _func_0020();

    if ( _func_0012( var_2 ) && !_func_00F1( var_2 ) && _func_0012( var_2._id_2FC7 ) )
        var_0._id_098D[var_1._id_1F28]._id_3AC9 = var_2._id_2FC7;
    else if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && var_1 _meth_80F4() != "none" )
        var_0._id_098D[var_1._id_1F28]._id_3AC9 = var_1 _meth_80F4();
    else
        var_0._id_098D[var_1._id_1F28]._id_3AC9 = undefined;
}

_id_3219()
{
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    wait 1.75;
    self._id_0994 = [];
    self._id_098D = [];
}

_id_0D86( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = _id_0D87( var_0, var_1, self, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_18F2( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !_func_00F1( self ) )
        return;

    if ( _id_0454::_id_246D() && var_2 >= self._id_010C && !( var_3 & level._id_2175 ) || _id_0454::_id_2438() )
    {
        if ( !_func_0012( var_7 ) )
            var_7 = ( 0, 0, 0 );

        if ( !_func_0012( var_1 ) && !_func_0012( var_0 ) )
        {
            var_1 = self;
            var_0 = var_1;
        }

        _id_2EE4( var_0, var_1, self, var_2, var_4, var_5, var_7, var_8, var_9, 0, 1 );
    }
    else
    {
        if ( !_id_0D84( var_0, var_1, var_2 - var_2 * var_10, var_3, var_4, var_5, var_6, var_7, var_8, var_9 ) )
            return;

        if ( !_func_00E5( self ) )
            return;

        self _meth_80C6( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    }

    if ( var_4 == "MOD_EXPLOSIVE_BULLET" )
        self _meth_8070( "damage_mp", _func_001E( "scr_csmode" ) );

    _id_121E( var_0, var_5, var_4, var_2, var_3, var_1 );
}

_id_0D8A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = _func_00E3();
    var_9._id_165B = var_0;
    var_9._id_0989 = var_1;
    var_9._id_2169 = var_2;
    var_9._id_0993 = var_1._id_01A8;

    if ( var_1 == self )
        var_9._id_3940 = "MOD_SUICIDE";
    else
        var_9._id_3940 = var_3;

    var_9._id_3C9F = var_4;

    if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && var_1 _meth_80F4() != "none" )
        var_9._id_3AC9 = var_1 _meth_80F4();
    else
        var_9._id_3AC9 = undefined;

    var_9._id_41D2 = var_5;
    var_9._id_3855 = var_6;
    var_9._id_25DA = _func_0020();
    var_10 = _id_27F7( var_4, var_3, var_6 );

    if ( _func_0012( self._id_16F0 ) )
        var_10 = 0;

    if ( level._id_3D7E && _func_0012( var_1._id_0278 ) && var_1._id_0278 == self._id_0278 )
        var_10 = 0;

    if ( level._id_1410 )
    {
        if ( level._id_3D80[self._id_0278] <= 1 )
            var_10 = 0;
        else if ( _id_0454::_id_2464() )
        {
            var_10 = 0;
            _id_0454::_id_253C( self._id_0278 );
        }
    }

    if ( !var_10 )
    {
        self._id_25D6 = var_9;
        self._id_416A = 1;
        _id_0454::_id_0571();
    }
    else
    {
        self._id_22D9 = 1;
        var_11 = _func_00E3();

        if ( _id_0454::_id_0536( "specialty_finalstand" ) )
        {
            var_11._id_3E12 = game["strings"]["final_stand"];
            var_11._id_2166 = "specialty_finalstand";
        }
        else if ( _id_0454::_id_0536( "specialty_c4death" ) )
        {
            var_11._id_3E12 = game["strings"]["c4_death"];
            var_11._id_2166 = "specialty_c4death";
        }
        else
        {
            var_11._id_3E12 = game["strings"]["last_stand"];
            var_11._id_2166 = "specialty_finalstand";
        }

        var_11._id_00F2 = ( 1, 0, 0 );
        var_11._id_39BB = "mp_last_stand";
        var_11._id_1632 = 2.0;
        self._id_010C = 1;
        thread _id_047F::_id_2B49( var_11 );
        var_12 = "frag_grenade_mp";

        if ( _func_0012( level._id_05DB ) && _func_0012( var_1 ) && level._id_05DB == var_1 )
            level notify( "ai_crawling", self );

        if ( _id_0454::_id_0536( "specialty_finalstand" ) )
        {
            self._id_25D6 = var_9;
            self._id_21F0 = 1;
            var_13 = self _meth_8143();
            var_14 = var_13;

            for ( var_16 = _func_00B7( var_14 ); _func_0012( var_16 ); var_16 = _func_00B8( var_14, var_16 ) )
            {
                var_15 = var_14[var_16];
                self _meth_80F1( var_15 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            _id_0362::_id_0510();
            thread _id_16C6();
            thread _id_25DB( 20, 1 );
        }
        else if ( _id_0454::_id_0536( "specialty_c4death" ) )
        {
            self._id_2FB0 = self._id_2599;
            self._id_25D6 = var_9;
            self _meth_80F2();
            self _meth_80F0( "c4death_mp", 0, 0 );
            self _meth_80F7( "c4death_mp" );
            _id_0362::_id_0510();
            self._id_21CB = 1;
            thread _id_25DB( 20, 0 );
            thread _id_13E9();
            thread _id_13E8();
        }
        else
        {
            if ( level._id_1410 )
            {
                var_1 _id_048D::_id_1EAD( "kill", 100, var_4, var_3 );
                self._id_25D6 = var_9;
                _id_0362::_id_0511();
                thread _id_25DB( 20, 0 );
                _id_0362::_id_0510();
                return;
            }

            self._id_25D6 = var_9;
            var_17 = undefined;
            var_18 = self _meth_8140();
            var_19 = var_18;

            for ( var_20 = _func_00B7( var_19 ); _func_0012( var_20 ); var_20 = _func_00B8( var_19, var_20 ) )
            {
                var_15 = var_19[var_20];

                if ( _id_0497::_id_2443( var_15 ) )
                    var_17 = var_15;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( !_func_0012( var_17 ) )
            {
                var_17 = "iw6_p226_mp";
                _id_0454::_id_0532( var_17 );
            }

            self _meth_80FB( var_17 );
            self _meth_8117();
            _id_0362::_id_0510();

            if ( !_id_0454::_id_0536( "specialty_laststandoffhand" ) )
                self _meth_8115();

            self _meth_80F7( var_17 );
            thread _id_25DB( 10, 0 );
        }
    }
}

_id_140E( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    level endon( "game_ended" );
    wait( var_0 );
    self._id_416A = 1;
    _id_0454::_id_0571();
}

_id_13E9()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    level endon( "game_ended" );
    self waittill( "detonate" );
    self._id_416A = 1;
    _id_0D50();
}

_id_13E8()
{
    self endon( "detonate" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    level endon( "game_ended" );
    self waittill( "death" );
    _id_0D50();
}

_id_0D50()
{
    self _meth_82D3( "detpack_explo_default" );
    self._id_0D51 = _func_007E( level._id_0D4F, self._id_01A8 );
    _func_008C( self._id_01A8, 312, 100, 100, self );

    if ( _func_00E5( self ) )
        _id_0454::_id_0571();
}

_id_16C6()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    _id_0454::_id_1A08( 1 );
    wait 0.3;
    _id_0454::_id_1A08( 0 );
}

_id_25DB( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "revive" );
    level endon( "game_ended" );
    level notify( "player_last_stand" );
    thread _id_25E2();
    self._id_0148 = 1;

    if ( !var_1 && ( !_func_0012( self._id_21CB ) || !self._id_21CB ) )
    {
        thread _id_25D1();
        _id_0454::_id_36E4( "last_stand", &"PLATFORM_COWARDS_WAY_OUT", undefined, undefined, undefined, undefined, undefined, undefined, 1 );
        thread _id_25D4();
    }

    if ( level._id_1410 == 1 && level._id_1410 != 2 )
    {
        var_2 = _func_002D( "script_model", self._id_01A8 );
        var_2 _meth_802C( "tag_origin" );
        var_2 _meth_803D( "HINT_NOICON" );
        var_2 _meth_803E( &"PLATFORM_REVIVE" );
        var_2 _id_3287( self );
        var_2 endon( "death" );
        var_3 = _func_00EF( self._id_0278 );
        var_3 _meth_82AD( "waypoint_revive", 8, 8 );
        var_3 _meth_82B9( 1, 1 );
        var_3 _meth_82AE( self );
        var_3 thread _id_1387( var_2 );
        var_3._id_0067 = ( 0.33, 0.75, 0.24 );
        _id_0454::_id_2DF4();

        if ( var_1 )
        {
            wait( var_0 );

            if ( self._id_21F0 )
                thread _id_25D2( var_1, var_2 );
        }

        return;
    }
    else if ( level._id_1410 == 2 )
    {
        thread _id_25D4();
        var_2 = _func_002D( "script_model", self._id_01A8 );
        var_2 _meth_802C( "tag_origin" );
        var_2 _meth_803D( "HINT_NOICON" );
        var_2 _meth_803E( &"PLATFORM_REVIVE" );
        var_2 _id_3287( self );
        var_2 endon( "death" );
        var_3 = _func_00EF( self._id_0278 );
        var_3 _meth_82AD( "waypoint_revive", 8, 8 );
        var_3 _meth_82B9( 1, 1 );
        var_3 _meth_82AE( self );
        var_3 thread _id_1387( var_2 );
        var_3._id_0067 = ( 0.33, 0.75, 0.24 );
        _id_0454::_id_2DF4();

        if ( var_1 )
        {
            wait( var_0 );

            if ( self._id_21F0 )
                thread _id_25D2( var_1, var_2 );
        }

        wait( var_0 / 3 );
        var_3._id_0067 = ( 1, 0.64, 0 );

        while ( var_2._id_2334 )
            wait 0.05;

        _id_0454::_id_2DF4();
        wait( var_0 / 3 );
        var_3._id_0067 = ( 1, 0, 0 );

        while ( var_2._id_2334 )
            wait 0.05;

        _id_0454::_id_2DF4();
        wait( var_0 / 3 );

        while ( var_2._id_2334 )
            wait 0.05;

        wait 0.05;
        thread _id_25D2( var_1 );
        return;
    }

    thread _id_25D4();
    wait( var_0 );
    thread _id_25D2( var_1 );
}

_id_27DD( var_0, var_1 )
{
    self endon( "stop_maxHealthOverlay" );
    self endon( "revive" );
    self endon( "death" );

    for (;;)
    {
        self._id_010C -= 1;
        self._id_0163 = var_0;
        wait 0.05;
        self._id_0163 = 50;
        self._id_010C += 1;
        wait 0.5;
    }
}

_id_25D2( var_0, var_1 )
{
    if ( var_0 )
    {
        self._id_0148 = undefined;
        self._id_21F0 = 0;
        self notify( "revive" );
        _id_0454::_id_0F41( "last_stand" );
        _id_048A::_id_25D7();

        if ( _func_0012( var_1 ) )
            var_1 _meth_802B();
    }
    else
    {
        self._id_416A = 1;
        self._id_0AF6 = 0;
        _id_0454::_id_0571();
    }
}

_id_25D1()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "revive" );

    for (;;)
    {
        if ( self _meth_8105() )
        {
            var_0 = _func_0020();

            while ( self _meth_8105() )
            {
                wait 0.05;

                if ( _func_0020() - var_0 > 700 )
                    break;
            }

            if ( _func_0020() - var_0 > 700 )
                break;
        }

        wait 0.05;
    }

    thread _id_25D2( 0 );
}

_id_25D4()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "revive" );

    while ( !level._id_1ABD )
    {
        self._id_010C = 2;
        wait 0.05;
        self._id_010C = 1;
        wait 0.5;
    }

    self._id_010C = self._id_0163;
}

_id_25E2()
{
    self endon( "disconnect" );
    self endon( "revive" );
    level endon( "game_ended" );
    self waittill( "death" );
    _id_0454::_id_0F41( "last_stand" );
    self._id_0148 = undefined;
}

_id_27F7( var_0, var_1, var_2 )
{
    if ( var_1 == "MOD_TRIGGER_HURT" )
        return 0;

    if ( var_1 != "MOD_PISTOL_BULLET" && var_1 != "MOD_RIFLE_BULLET" && var_1 != "MOD_FALLING" && var_1 != "MOD_EXPLOSIVE_BULLET" )
        return 0;

    if ( var_1 == "MOD_IMPACT" && ( var_0 == "throwingknife_mp" || var_0 == "throwingknifejugg_mp" ) )
        return 0;

    if ( var_1 == "MOD_IMPACT" && ( var_0 == "m79_mp" || _func_006C( var_0, "gl_" ) ) )
        return 0;

    if ( _id_0454::_id_23DE( var_0, var_2, var_1 ) )
        return 0;

    if ( _id_0454::_id_246D() )
        return 0;

    return 1;
}

_id_174D()
{
    if ( !_func_0012( self._id_25D6._id_0989 ) )
        self._id_25D6._id_0989 = self;
}

_id_1CE2( var_0 )
{
    switch ( var_0 )
    {
        case "neck":
        case "helmet":
        case "head":
            return 60;
        case "gun":
        case "left_hand":
        case "right_hand":
        case "left_arm_lower":
        case "right_arm_lower":
        case "left_arm_upper":
        case "right_arm_upper":
        case "torso_upper":
            return 48;
        case "torso_lower":
            return 40;
        case "left_leg_upper":
        case "right_leg_upper":
            return 32;
        case "left_leg_lower":
        case "right_leg_lower":
            return 10;
        case "left_foot":
        case "right_foot":
            return 5;
    }

    return 48;
}

_id_1301( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( _func_0012( var_0 ) )
    {
        var_6 = var_0 _meth_8337();

        if ( _func_002B( var_6, "ignore_ragdoll" ) )
            return;
    }

    if ( _func_0012( level._id_2ACF ) && level._id_2ACF.size )
    {
        var_7 = level._id_2ACF;

        for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
        {
            var_8 = var_7[var_9];

            if ( _func_0057( var_0._id_01A8, var_8._id_01A8 ) < 65536 )
                return;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    wait 0.2;

    if ( !_func_0012( var_0 ) )
        return;

    if ( var_0 _meth_808C() )
        return;

    var_6 = var_0 _meth_8337();
    var_10 = 0.35;

    if ( _func_002B( var_6, "start_ragdoll" ) )
    {
        var_11 = _func_002C( var_6, "start_ragdoll" );

        if ( _func_0012( var_11 ) )
            var_10 = var_11[0];
    }

    var_12 = var_10 * _func_002A( var_6 );
    wait( var_12 );

    if ( _func_0012( var_0 ) )
        var_0 _meth_831A();
}

_id_1D43()
{
    var_0 = "";
    var_1 = 0;
    var_2 = _func_00B6( self._id_2511 );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];

        if ( self._id_2511[var_4] <= var_1 )
            continue;

        var_1 = self._id_2511[var_4];
        var_5 = var_4;
    }

    return var_0;
}

_id_1D42()
{
    var_0 = "";
    var_1 = 0;
    var_2 = _func_00B6( self._id_2514 );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];

        if ( self._id_2514[var_4] <= var_1 )
            continue;

        var_1 = self._id_2514[var_4];
        var_0 = var_4;
    }

    return var_0;
}

_id_121E( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    thread _id_0497::_id_2C78( var_0, var_1, var_2, var_3, var_5 );
    self _meth_8028( "damage_heavy" );
}

_id_3287( var_0 )
{
    var_1 = var_0._id_0278;
    self _meth_800F( var_0, "tag_origin" );
    self._id_01AB = var_0;
    self._id_2334 = 0;
    self _meth_803B();
    _id_4129( var_1 );
    thread _id_3E6F( var_1 );
    thread _id_3288( var_1 );
    thread _id_132D();
}

_id_132D()
{
    self endon( "death" );
    self._id_01AB _id_0362::_id_435E( "death", "disconnect" );
    self _meth_802B();
}

_id_4129( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_0 == var_2._id_0278 && var_2 != self._id_01AB )
        {
            self _meth_8329( var_2 );
            continue;
        }

        self _meth_832A( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3E6F( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "joined_team" );
        _id_4129( var_0 );
    }
}

_id_3E62( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "player_last_stand" );
        _id_4129( var_0 );
    }
}

_id_3288( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "trigger", var_1 );
        self._id_01AB._id_0AF6 = 1;

        if ( _func_0012( var_1._id_0AF6 ) && var_1._id_0AF6 )
        {
            self._id_01AB._id_0AF6 = 0;
            continue;
        }

        self _meth_803C();
        self._id_01AB _id_0454::_id_1A08( 1 );
        var_2 = _id_4166( var_1 );
        self._id_01AB._id_0AF6 = 0;

        if ( !_func_00E5( self._id_01AB ) )
        {
            self _meth_802B();
            return;
        }

        self._id_01AB _id_0454::_id_1A08( 0 );

        if ( var_2 )
        {
            var_1 thread _id_047F::_id_3AAA( "reviver", 200 );
            var_1 thread _id_048D::_id_1EAD( "reviver", 200 );
            self._id_01AB._id_0148 = undefined;
            self._id_01AB _id_0454::_id_0F41( "last_stand" );
            self._id_01AB._id_29D3 = 1;

            if ( self._id_01AB _id_0454::_id_0536( "specialty_lightweight" ) )
                self._id_01AB._id_29D3 = _id_0454::_id_268C();

            self._id_01AB _id_0362::_id_0518();
            self._id_01AB._id_0163 = 100;
            self._id_01AB _id_0497::_id_40ED();
            self._id_01AB _id_048A::_id_25D7();
            self._id_01AB _id_0454::_id_1EA8( "specialty_pistoldeath", 0 );
            self._id_01AB._id_0AF6 = 0;
            self _meth_802B();
            return;
        }

        self _meth_803B();
        _id_4129( var_0 );
    }
}

_id_4166( var_0, var_1 )
{
    var_2 = 3000;
    var_3 = _func_002D( "script_origin", self._id_01A8 );
    var_3 _meth_82E8();
    var_0 _meth_8014( var_3 );
    var_0 _meth_8019();
    var_0 _id_0362::_id_0511();
    self._id_1194 = 0;
    self._id_2334 = 1;
    self._id_4172 = 0;

    if ( _func_0012( var_1 ) )
        self._id_4180 = var_1;
    else
        self._id_4180 = var_2;

    var_0 thread _id_2D74( self );
    var_4 = _id_4167( var_0 );
    self._id_2334 = 0;
    var_3 _meth_802B();

    if ( _func_0012( var_0 ) && _id_0454::_id_2430( var_0 ) )
    {
        var_0 _meth_8011();
        var_0 _id_0362::_id_0518();
    }

    if ( _func_0012( var_4 ) && var_4 )
    {
        self._id_01AB thread _id_047F::_id_2EC5( "revived", var_0 );
        self._id_01AB._id_22D9 = 0;
        return 1;
    }

    return 0;
}

_id_2D74( var_0 )
{
    var_1 = _id_0480::_id_1126();
    var_2 = _id_0480::_id_1127();
    var_2 _meth_82AB( &"MPUI_REVIVING" );
    var_3 = var_0._id_01AB _id_0480::_id_1126();
    var_4 = var_0._id_01AB _id_0480::_id_1127();
    var_4 _meth_82AB( &"MPUI_BEING_REVIVED" );
    var_5 = -1;

    while ( _id_0454::_id_2430( self ) && _func_0012( var_0 ) && var_0._id_2334 && !level._id_1ABD && _func_0012( self ) )
    {
        if ( var_5 != var_0._id_4172 )
        {
            if ( var_0._id_1194 > var_0._id_4180 )
                var_0._id_1194 = var_0._id_4180;

            var_1 _id_0480::_id_40B8( var_0._id_1194 / var_0._id_4180, 1000 / var_0._id_4180 * var_0._id_4172 );
            var_3 _id_0480::_id_40B8( var_0._id_1194 / var_0._id_4180, 1000 / var_0._id_4180 * var_0._id_4172 );

            if ( !var_0._id_4172 )
            {
                var_1 _id_0480::_id_20D5();
                var_2 _id_0480::_id_20D5();
                var_3 _id_0480::_id_20D5();
                var_4 _id_0480::_id_20D5();
            }
            else
            {
                var_1 _id_0480::_id_38D8();
                var_2 _id_0480::_id_38D8();
                var_3 _id_0480::_id_38D8();
                var_4 _id_0480::_id_38D8();
            }
        }

        var_5 = var_0._id_4172;
        wait 0.05;
    }

    if ( _func_0012( var_1 ) )
        var_1 _id_0480::_id_1382();

    if ( _func_0012( var_2 ) )
        var_2 _id_0480::_id_1382();

    if ( _func_0012( var_3 ) )
        var_3 _id_0480::_id_1382();

    if ( _func_0012( var_4 ) )
        var_4 _id_0480::_id_1382();
}

_id_4167( var_0 )
{
    level endon( "game_ended" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );

    while ( _id_0454::_id_2430( var_0 ) && var_0 _meth_8105() && self._id_1194 < self._id_4180 )
    {
        self._id_1194 += 50 * self._id_4172;
        self._id_4172 = 1;

        if ( self._id_1194 >= self._id_4180 )
        {
            self._id_2334 = 0;
            return _id_0454::_id_2430( var_0 );
        }

        wait 0.05;
    }

    return 0;
}

_id_0D84( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( _func_0012( self._id_2594 ) && self._id_2594 && var_2 >= self._id_010C && _func_0012( self._id_0FA8 ) && self._id_0FA8 == "specialty_endgame" )
    {
        _id_0454::_id_1EA8( "specialty_endgame", 0 );
        return 0;
    }

    return 1;
}

_id_1683( var_0 )
{
    _func_0086( self._id_01A8, 64, 64, 1 );
    var_1 = [];

    for ( var_2 = 0; var_2 < 360; var_2 += 30 )
    {
        var_3 = _func_0040( var_2 ) * 16;
        var_4 = _func_003F( var_2 ) * 16;
        var_5 = _func_0030( self._id_01A8 + ( var_3, var_4, 4 ), self._id_01A8 + ( var_3, var_4, -6 ), 1, self );

        if ( _func_0012( var_5["entity"] ) && _func_0012( var_5["entity"]._id_0277 ) && ( var_5["entity"]._id_0277 == "destructible_vehicle" || var_5["entity"]._id_0277 == "destructible_toy" ) )
            var_1[var_1.size] = var_5["entity"];
    }

    if ( var_1.size )
    {
        var_6 = _func_002D( "script_origin", self._id_01A8 );
        var_6 _meth_82E8();
        var_6._id_029D = "soft_landing";
        var_6._id_13C4 = var_1;
        _func_008C( self._id_01A8, 64, 100, 100, var_6 );
        wait 0.1;
        var_6 _meth_802B();
    }
}

_id_23CF( var_0, var_1 )
{
    var_2 = _func_0066( var_0._id_002F );
    var_2 = ( var_2[0], var_2[1], 0 );
    var_2 = _func_005F( var_2 );
    var_3 = var_0._id_01A8 - var_1._id_01A8;
    var_3 = ( var_3[0], var_3[1], 0 );
    var_3 = _func_005F( var_3 );
    var_4 = _func_005D( var_2, var_3 );

    if ( var_4 > 0 )
        return 1;
    else
        return 0;
}

_id_1387( var_0 )
{
    var_0 waittill( "death" );
    self _meth_82C1();
}

_id_1AC9( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( _func_0012( var_1 ) && _func_00F1( var_1 ) && _func_00E5( var_1 ) )
    {
        if ( level._id_27B5 )
            var_2 *= level._id_27B5;

        if ( level._id_27B8 )
            var_1._id_010C = _func_0045( _func_0048( _func_0046( var_1._id_0163 ), _func_0046( var_1._id_010C + 20 ) ) );
    }

    return var_2;
}
