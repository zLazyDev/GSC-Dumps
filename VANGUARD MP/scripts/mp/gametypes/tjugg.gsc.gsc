
_id_028F()
{
    if ( getdvar( "#x376847958d67972ef" ) == "mp_background" )
        return;

    scripts\mp\_globallogic::init();
    scripts\mp\_globallogic::_id_D854();
    var_0[0] = scripts\mp\utility\_game::getgametype();
    scripts\mp\_gameobjects::_id_028F( var_0 );

    if ( isusingmatchrulesdata() )
    {
        level._id_81E5 = ::_id_81E5;
        [[ level._id_81E5 ]]();
        level thread scripts\mp\utility\_game::_id_C2EB();
    }
    else
    {
        scripts\mp\utility\_game::_id_C2C1( level.gametype, 10 );
        scripts\mp\utility\_game::_id_C2A9( level.gametype, 1 );
        scripts\mp\utility\_game::_id_C2AD( level.gametype, 150 );
        scripts\mp\utility\_game::_id_C2D0( level.gametype, 1 );
        scripts\mp\utility\_game::_id_C27E( level.gametype, 0 );
        scripts\mp\utility\_game::_id_C25D( level.gametype, 0 );
        level._id_8C8E = 90;
    }

    _id_FC7D();
    level._id_EF65 = 1;
    level._id_4E69 = 1;
    level._id_ABAD = ::_id_ABAD;
    level.onplayerconnect = ::onplayerconnect;
    level._id_6D4A = ::_id_6D4A;
    level._id_AB70 = ::_id_AB70;
    game["dialog"]["gametype"] = "gametype_tjugg";

    if ( getdvarint( "#x3af383f37c3a10748" ) )
        game["dialog"]["gametype"] = "hc_" + game["dialog"]["gametype"];
    else if ( getdvarint( "#x36c8f5946a1247e70" ) )
        game["dialog"]["gametype"] = "thirdp_" + game["dialog"]["gametype"];

    game["dialog"]["boost"] = "boost_tjugg";
    game["dialog"]["offense_obj"] = "boost_tjugg";
    game["dialog"]["defense_obj"] = "boost_tjugg";
}

_id_81E5()
{
    scripts\mp\utility\_game::_id_D4E0();
    _func_01D6( "#x3530bfb44da3cbecc", _func_00AD( "tjuggData", "juggHealth" ) );
    _func_01D6( "#x3b54bfcf1001a96af", _func_00AD( "tjuggData", "juggSwitchTime" ) );
    _func_01D6( "#x3818a4300c39650b9", _func_00AD( "tjuggData", "ppkAsJugg" ) );
    _func_01D6( "#x358d5b13d3f79c288", _func_00AD( "tjuggData", "ppkOnJugg" ) );
    _func_01D6( "#x3d4362a97a9b6315f", _func_00AD( "tjuggData", "ppkJuggOnJugg" ) );
    _func_01D6( "#x3c9b57cb44fba2b1b", 0 );
    scripts\mp\utility\_game::_id_C2AA( "tjugg", 0, 0, 9 );
    _func_01D6( "#x3fda3e010c9e2a176", 1 );
    scripts\mp\utility\_game::_id_C2A9( "tjugg", 1 );
    _func_01D6( "#x35c3fa5dce8ef2b18", 1 );
    scripts\mp\utility\_game::_id_C2D0( "tjugg", 1 );
    _func_01D6( "#x3b7697371e82cebb5", 0 );
    scripts\mp\utility\_game::_id_C25D( "tjugg", 0 );
    _func_01D6( "#x3e270c87d3032b9a3", 0 );
    _func_01D6( "#x37de759abe96789b7", 0 );
    _func_01D6( "#x388d06624940c1a88", 1 );
    _func_01D6( "#x3ee6d1b6a4d407071", 0 );
    _func_01D6( "#x38ad93cf3ff34555b", 0 );
}

_id_ABAD()
{
    _func_01D2( "auto_change" );

    if ( !isdefined( game["switchedsides"] ) )
        game["switchedsides"] = 0;

    if ( game["switchedsides"] )
    {
        var_0 = game["attackers"];
        var_1 = game["defenders"];
        game["attackers"] = var_1;
        game["defenders"] = var_0;
    }

    scripts\mp\utility\_game::setobjectivetext( "allies", &"OBJECTIVES/TJUGG" );
    scripts\mp\utility\_game::setobjectivetext( "axis", &"OBJECTIVES/TJUGG" );

    if ( level.splitscreen )
    {
        scripts\mp\utility\_game::setobjectivescoretext( "allies", &"OBJECTIVES/TJUGG" );
        scripts\mp\utility\_game::setobjectivescoretext( "axis", &"OBJECTIVES/TJUGG" );
    }
    else
    {
        scripts\mp\utility\_game::setobjectivescoretext( "allies", &"OBJECTIVES/TJUGG_SCORE" );
        scripts\mp\utility\_game::setobjectivescoretext( "axis", &"OBJECTIVES/TJUGG_SCORE" );
    }

    scripts\mp\utility\_game::_id_D615( "allies", &"OBJECTIVES/TJUGG_HINT" );
    scripts\mp\utility\_game::_id_D615( "axis", &"OBJECTIVES/TJUGG_HINT" );
    _id_8294();
    _id_0800::_id_C23B( "tjugg", [ "usability", "killstreaks", "supers" ] );
    level._id_C6C2 = _func_013A( "vfx/core/expl/bouncing_betty_explosion" );
    level._id_8BE5 = [];
    level._id_8BE5["axis"] = 1;
    level._id_8BE5["allies"] = 1;
    level._id_8BE4 = [];
    level._id_8BE4["axis"] = [];
    level._id_8BE4["allies"] = [];
    level._id_8BEE = [];
    level._id_8BEE["axis"] = undefined;
    level._id_8BEE["allies"] = undefined;
    level._id_F29B = [];
    level._id_F29B["allies"] = scripts\mp\_hud_util::_id_404A( "objective", 1.4, "allies" );
    level._id_F29B["allies"] scripts\mp\_hud_util::_id_D681( "TOPLEFT", "TOPLEFT", 55, 150 );
    level._id_F29B["allies"]._id_0269 = &"MP_JUGG_NEXT_JUGG_IN";
    level._id_F29B["allies"]._id_0048 = 0;
    level._id_F29B["allies"]._id_005F = 0;
    level._id_F29B["allies"]._id_021F = 1;
    level._id_F29B["axis"] = scripts\mp\_hud_util::_id_404A( "objective", 1.4, "axis" );
    level._id_F29B["axis"] scripts\mp\_hud_util::_id_D681( "TOPLEFT", "TOPLEFT", 55, 150 );
    level._id_F29B["axis"]._id_0269 = &"MP_JUGG_NEXT_JUGG_IN";
    level._id_F29B["axis"]._id_0048 = 0;
    level._id_F29B["axis"]._id_005F = 0;
    level._id_F29B["axis"]._id_021F = 1;
    thread _id_7919( level._id_F29B["allies"] );
    thread _id_7919( level._id_F29B["axis"] );
    level._id_59EC = 5;
}

_id_FC7D()
{
    scripts\mp\gametypes\common.gsc::_id_FC39();
    level._id_8C86 = _id_0A8F::_id_509C( "juggHealth", 1000, 1000, 10000 );
    level._id_8C8E = _id_0A8F::_id_509A( "juggSwitchTime", 60, 10, 180 );
    level._id_BB29 = _id_0A8F::_id_509C( "ppkAsJugg", 2, 1, 100 );
    level._id_BB2B = _id_0A8F::_id_509C( "ppkOnJugg", 5, 1, 100 );
    level._id_BB2A = _id_0A8F::_id_509C( "ppkJuggOnJugg", 10, 1, 100 );
}

onplayerconnect( var_0 )
{
    var_0._id_7543 = 0;
    var_0._id_8BDF = 0;
}

_id_8294()
{
    level._id_E327 = ( 0, 0, 0 );
    level._id_E324 = ( 0, 0, 0 );
    scripts\mp\_spawnlogic::_id_D461( "Default", "Crit_Frontline" );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_allies_start" );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_axis_start" );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_tdm_spawn_secondary", 1, 1 );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_tdm_spawn_secondary", 1, 1 );
    scripts\mp\_spawnlogic::_id_C2B9( "normal", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_C2B9( "fallback", "mp_tdm_spawn_secondary" );
    level._id_9AAC = scripts\mp\_spawnlogic::_id_5AE1( level._id_E327, level._id_E324 );
    _func_01DC( level._id_9AAC );
    scripts\mp\_spawnlogic::_id_0EE5();
}

_id_6D4A()
{
    var_0 = self.pers["team"];

    if ( game["switchedsides"] )
        var_0 = scripts\mp\utility\_game::_id_6BE2( var_0 )[0];

    if ( scripts\mp\_spawnlogic::_id_DC06() )
    {
        var_1 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn_" + var_0 + "_start" );
        var_2 = scripts\mp\_spawnlogic::_id_6D4D( var_1 );
    }
    else
        var_2 = scripts\mp\_spawnlogic::_id_6D4A( self, var_0, "normal", "fallback" );

    return var_2;
}

_id_AB70( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( var_3 == "MOD_SUICIDE" && var_4.basename == "none" && isdefined( self._id_10A21 ) )
        return;

    var_10 = self;

    if ( isdefined( var_10._id_88E5 ) )
    {
        if ( isdefined( var_10._id_8C89 ) )
            var_10._id_8C89 _meth_809C();

        var_10._id_B7E4 = undefined;
        var_10._id_A5DF = 0;
        var_10 scripts\mp\utility\_player::_id_0CF0( "iw8_defaultsuit_mp" );
        _id_3895( var_10 );
    }

    if ( isdefined( var_1 ) && isplayer( var_1 ) )
    {
        var_11 = 0;
        var_12 = 0;
        var_13 = 0;
        var_14 = 0;
        var_15 = 0;
        var_16 = 0;
        var_17 = 0;

        if ( var_1 == var_10 )
        {
            if ( isdefined( var_10._id_88E5 ) )
                var_12 = 1;
        }
        else if ( var_1.team != var_10.team )
        {
            if ( isdefined( var_10._id_88E5 ) )
            {
                var_12 = 1;

                if ( isdefined( var_1._id_88E5 ) )
                    var_13 = 1;
                else
                    var_14 = 1;
            }
            else if ( isdefined( var_1._id_88E5 ) )
                var_15 = 1;

            if ( level._id_8BE5[var_1.team] )
                var_11 = 1;
        }
        else if ( isdefined( var_10._id_88E5 ) && var_1.team == var_10.team )
        {
            var_10 thread _id_6FA9();
            return;
        }

        if ( var_11 )
            _id_C61B( var_1 );

        if ( var_12 )
        {
            var_18 = _id_691D( var_10.team, 0 );

            if ( !isdefined( var_18 ) )
                var_18 = _id_691D( var_10.team, 1 );

            if ( !isdefined( var_18 ) )
                var_18 = var_10;

            _id_C61B( var_18, var_10 );
        }

        if ( var_11 || var_12 )
            _id_0AA2::_id_B8F1( "mp_enemy_obj_captured" );

        if ( var_1 != var_10 && var_1.team != var_10.team && !isdefined( var_1._id_88E5 ) )
        {
            if ( var_1._id_7543 )
            {
                var_1._id_8BDF += 25;

                if ( var_14 )
                    var_1._id_8BDF += 75;

                if ( isdefined( level._id_8BE4[var_1.team][var_10._id_725C] ) )
                {
                    var_16 = 1;
                    var_1._id_8BDF += 50;
                    level._id_8BE4[var_1.team][var_10._id_725C] = undefined;
                }
            }
            else
            {
                var_1._id_8BDF += 50;

                if ( var_14 )
                    var_1._id_8BDF += 100;

                if ( isdefined( level._id_8BE4[var_1.team][var_10._id_725C] ) )
                {
                    var_16 = 1;
                    var_1._id_8BDF += 100;
                    level._id_8BE4[var_1.team][var_10._id_725C] = undefined;
                }
            }
        }

        if ( var_14 )
        {
            var_1 thread scripts\mp\utility\_points::_id_7003( "kill_juggernaut" );
            var_17 = level._id_BB2B;
        }
        else if ( var_13 )
        {
            var_1 thread scripts\mp\utility\_points::_id_7003( "jugg_on_jugg" );
            var_17 = level._id_BB2A;
        }
        else if ( var_15 )
        {
            var_1 thread scripts\mp\utility\_points::_id_7003( "kill_as_juggernaut" );
            var_17 = level._id_BB29;
        }

        if ( var_17 )
            var_1 scripts\mp\_gamescore::_id_7001( var_1.pers["team"], var_17 );

        if ( var_1.team != var_10.team && game["state"] == "postgame" && game["teamScores"][var_1.team] > game["teamScores"][level._id_AC9D[var_1.team]] )
        {
            var_1._id_5AA1 = 1;
            return;
        }
    }
    else if ( isdefined( var_10._id_88E5 ) )
    {
        var_18 = _id_691D( var_10.team, 0 );

        if ( !isdefined( var_18 ) )
            var_18 = _id_691D( var_10.team, 1 );

        if ( !isdefined( var_18 ) )
            var_18 = var_10;

        _id_C61B( var_18, var_10 );
    }
}

_id_C61B( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        var_1 notify( "lost_juggernaut" );
        var_1._id_88E5 = undefined;
    }
    else
        level._id_8BE5[var_0.team] = 0;

    level._id_8BEE[var_0.team] = undefined;
    level._id_F29B[var_0.team]._id_0048 = 0;
    level._id_8BE4[var_0.team] = [];

    foreach ( var_3 in level.players )
    {
        if ( var_3.team == var_0.team )
            var_3._id_8BDF = 0;
    }

    var_0 thread _id_6FA9();
}

_id_6FA9()
{
    if ( !scripts\mp\utility\_player::_id_89ED( self ) || scripts\mp\utility\_player::_id_8ACE() )
    {
        self endon( "disconnect" );
        thread _id_C61D( 0 );

        while ( !scripts\mp\utility\_player::_id_89ED( self ) || scripts\mp\utility\_player::_id_8ACE() )
            waitframe;

        self notify( "end_resetJuggLoadoutOnDisconnect" );
    }

    if ( isdefined( self._id_87A7 ) && self._id_87A7 == 1 )
    {
        self notify( "force_cancel_placement" );
        waitframe;
    }

    while ( self _meth_81CD() )
        waitframe;

    while ( !self _meth_81D7() )
        waitframe;

    if ( istrue( self._id_88E5 ) )
    {
        self notify( "lost_juggernaut" );
        waitframe;
    }

    self._id_88E5 = 1;
    level._id_8BEE[self.team] = self;
    self._id_7543 = 1;
    _id_0A18::_id_E346( self.origin, self.angles );
    self notify( "faux_spawn" );
    self._id_59DF = self _meth_8179();
    thread scripts\mp\_playerlogic::_id_E337( 1 );
    _id_4004( self );
    thread _id_FC99();
    self._id_88DF = 1;
    self._id_029D = level._id_8C86;
    self._id_0219 = self._id_029D;
    self._id_A5DF = 1;
    scripts\mp\_class::_id_9621( 1 );
    _id_0800::_id_1596( "tjugg", 0 );
    var_0 = scripts\mp\_class::_id_2D11( "s4_ar_stango44", [ "holo" ], "none", "none", -1 );
    self _meth_819D( var_0 );
    _id_09C3::_id_5ED6( var_0 );
    var_0 = scripts\mp\_class::_id_2D11( "s4_pi_mike1911", [], "none", "none", -1 );
    self _meth_819D( var_0 );
    self _meth_819B( var_0 );
    scripts\mp\utility\_perk::giveperk( "specialty_stun_resistance" );
    scripts\mp\utility\_perk::giveperk( "specialty_sharp_focus" );
    scripts\mp\utility\_player::_id_0CF0( "iw8_juggernaut_mp" );
    self._id_B7E4 = -0.2;
    scripts\mp\_weapons::_id_FCCC();
    _id_0820::_id_D5C3();
    self._id_8C89 = _func_0153( self );
    self._id_8C89._id_0507 = 0;
    self._id_8C89._id_050A = 0;
    self._id_8C89._id_003B = "left";
    self._id_8C89._id_003C = "top";
    self._id_8C89._id_0226 = "fullscreen";
    self._id_8C89._id_04E0 = "fullscreen";
    self._id_8C89 _meth_8378( "gasmask_overlay_delta", 640, 480 );
    self._id_8C89._id_03E4 = -10;
    self._id_8C89._id_005F = 1;
    self._id_8C89._id_0048 = 1.0;
    self._id_5FB9 = scripts\mp\utility\_outline::_id_ACD2( self, self.team, "outlinefill_nodepth_cyan", "killstreak" );
    thread _id_C61D( 1 );
    thread _id_C61C();
    thread _id_C814();
    thread _id_9758();

    if ( level._id_8C8E != 0 )
        thread _id_A4A9();
}

_id_A4A9()
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );
    level._id_F29B[self.team]._id_0269 = &"MP_JUGG_NEXT_JUGG_IN";
    level._id_F29B[self.team] _meth_8390( level._id_8C8E );
    level._id_F29B[self.team]._id_0048 = 1;
    scripts\mp\_hostmigration::_id_1084F( level._id_8C8E );
    level._id_F29B[self.team]._id_0048 = 0;
    var_0 = _id_691D( self.team, 0 );

    if ( !isdefined( var_0 ) )
        var_0 = _id_691D( self.team, 1 );

    if ( !isdefined( var_0 ) )
        var_0 = self;

    _id_0AA2::_id_B8F1( "mp_enemy_obj_captured" );
    _id_C61B( var_0, self );

    if ( var_0 != self )
        thread _id_C6C1();
}

_id_C6C1()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    while ( !scripts\mp\utility\_player::_id_89ED( self ) || scripts\mp\utility\_player::_id_8ACE() )
        waitframe;

    if ( isdefined( self._id_87A7 ) && self._id_87A7 == 1 )
    {
        self notify( "force_cancel_placement" );
        waitframe;
    }

    _id_0A18::_id_E346( self.origin, self.angles );
    _func_019A( level._id_C6C2, self.origin );
    self notify( "lost_juggernaut" );
    waitframe;

    while ( !self _meth_81D7() )
        waitframe;

    self notify( "faux_spawn" );

    if ( isdefined( self._id_8C89 ) )
        self._id_8C89 _meth_809C();

    self._id_59DF = self _meth_8179();
    self._id_B7E4 = undefined;
    self._id_88DF = 0;
    self._id_A5DF = 0;
    scripts\mp\utility\_outline::_id_ACCA( self._id_5FB9, self );
    self._id_029D = _id_0824::_id_6E14( "player", "maxhealth" );
    thread scripts\mp\_playerlogic::_id_E337( 1 );
    scripts\mp\utility\_player::_id_0CF0( "iw8_defaultsuit_mp" );
    scripts\mp\_weapons::_id_FCCC();
    _id_3895( self );
}

_id_C814()
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );

    for (;;)
    {
        wait 1.0;

        foreach ( var_1 in level.players )
        {
            if ( scripts\mp\utility\_player::_id_89ED( var_1 ) && !var_1 scripts\mp\utility\_player::_id_8ACE() && var_1 != self && var_1.team == self.team && distancesquared( var_1.origin, self.origin ) < 48400 )
            {
                if ( var_1._id_7543 )
                {
                    var_1._id_8BDF += 15;
                    continue;
                }

                var_1._id_8BDF += 25;
            }
        }
    }
}

_id_9758()
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1 );

        if ( isplayer( var_1 ) && var_1.team != self.team )
        {
            if ( !isdefined( level._id_8BE4[self.team][var_1._id_725C] ) )
                level._id_8BE4[self.team][var_1._id_725C] = 1;
        }
    }
}

_id_C61D( var_0 )
{
    level endon( "game_ended" );

    if ( var_0 )
        self endon( "death" );
    else
        self endon( "end_resetJuggLoadoutOnDisconnect" );

    var_1 = self.team;
    self waittill( "disconnect" );
    var_2 = _id_691D( var_1, 0 );

    if ( !isdefined( var_2 ) )
        var_2 = _id_691D( var_1, 1 );

    if ( isdefined( var_2 ) )
    {
        _id_0AA2::_id_B8F1( "mp_enemy_obj_captured" );
        _id_C61B( var_2 );
    }
    else
    {
        level._id_8BE5[var_1] = 1;
        level._id_8BEE[var_1] = undefined;
        level._id_F29B[var_1]._id_0048 = 0;
        level._id_8BE4[var_1] = [];

        foreach ( var_4 in level.players )
        {
            if ( var_4.team == var_1 )
                var_4._id_8BDF = 0;
        }
    }
}

_id_C61C()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 = self.team;
    scripts\engine\_utility::_id_10880( "joined_team", "joined_spectators" );
    self._id_88E5 = undefined;
    var_1 = _id_691D( var_0, 0 );

    if ( !isdefined( var_1 ) )
        var_1 = _id_691D( var_0, 1 );

    if ( isdefined( var_1 ) )
    {
        _id_0AA2::_id_B8F1( "mp_enemy_obj_captured" );
        _id_C61B( var_1 );
    }
    else
    {
        level._id_8BE5[var_0] = 1;
        level._id_8BEE[var_0] = undefined;
        level._id_F29B[var_0]._id_0048 = 0;
        level._id_8BE4[var_0] = [];

        foreach ( var_3 in level.players )
        {
            if ( var_3.team == var_0 )
                var_3._id_8BDF = 0;
        }
    }
}

_id_691D( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = -1;

    foreach ( var_5 in level.players )
    {
        if ( ( var_1 || !var_5 scripts\mp\utility\_player::_id_8ACE() ) && var_5 != self && var_5.team == var_0 && var_5._id_8BDF > var_3 )
        {
            var_2 = var_5;
            var_3 = var_5._id_8BDF;
        }
    }

    return var_2;
}

_id_7919( var_0 )
{
    level waittill( "game_ended" );
    var_0._id_0048 = 0;
}

_id_4004( var_0 )
{
    var_1 = _id_07F9::_id_C57D( 99 );
    var_0._id_8C88 = var_1;
    var_0._id_A97E = ( 0, 0, 90 );
    var_0._id_1041A = "any";
    var_0.ownerteam = var_0.team;
    _id_07F9::_id_A867( var_1, "current", var_0.origin, "icon_minimap_juggernaut" );
    _id_07F9::_id_A8B1( var_1, 0 );
    _id_07F9::_id_A8B2( var_1, 0 );
    _id_07F9::_id_A8A2( var_1 );
    _id_07F9::_id_FB93( var_1, var_0 );
    _id_07F9::_id_FB9D( var_1, var_0._id_A97E[2] );
    _func_0181( var_1, var_0.team );
    _func_0167( var_1, "MP_INGAME_ONLY/OBJ_DEFEND_CAPS" );
    _func_0168( var_1, "MP_INGAME_ONLY/OBJ_KILL_CAPS" );
}

_id_3895( var_0 )
{
    _id_07F9::_id_C799( var_0._id_8C88 );
    var_0._id_8C88 = undefined;
}

_id_FC98()
{
    self endon( "death_or_disconnect" );
    self endon( "lost_juggernaut" );

    for (;;)
    {
        self._id_4140 = self.origin + ( 0, 0, 90 );
        waitframe;
    }
}

_id_FC99()
{
    self endon( "death_or_disconnect" );
    self endon( "lost_juggernaut" );
    thread _id_FC98();

    if ( !isdefined( self._id_A912 ) )
        self._id_A912 = 4.0;

    for (;;)
    {
        foreach ( var_1 in level.teamnamelist )
        {
            if ( !scripts\mp\_gameobjects::_id_886F( var_1 ) )
            {
                _func_0190( self._id_8C88, var_1 );
                _func_018E( self._id_8C88 );
            }
        }

        scripts\engine\_utility::_id_108AE( self._id_A912 );
    }
}

_id_D6E1()
{
    level._id_F29A["default"]["loadoutArchetype"] = "archetype_assault";
    level._id_F29A["default"]["loadoutPrimary"] = "s4_ar_stango44";
    level._id_F29A["default"]["loadoutPrimaryAttachment"] = "none";
    level._id_F29A["default"]["loadoutPrimaryAttachment2"] = "none";
    level._id_F29A["default"]["loadoutPrimaryCamo"] = "none";
    level._id_F29A["default"]["loadoutPrimaryReticle"] = "none";
    level._id_F29A["default"]["loadoutSecondary"] = "s4_la_m1bravo";
    level._id_F29A["default"]["loadoutSecondaryAttachment"] = "none";
    level._id_F29A["default"]["loadoutSecondaryAttachment2"] = "none";
    level._id_F29A["default"]["loadoutSecondaryCamo"] = "none";
    level._id_F29A["default"]["loadoutSecondaryReticle"] = "none";
    level._id_F29A["default"]["loadoutMeleeSlot"] = "s4_me_fists_mp_ls";
    level._id_F29A["default"]["loadoutEquipmentPrimary"] = "equip_frag";
    level._id_F29A["default"]["loadoutEquipmentSecondary"] = "equip_smoke";
    level._id_F29A["default"]["loadoutStreakType"] = "assault";
    level._id_F29A["default"]["loadoutKillstreak1"] = "none";
    level._id_F29A["default"]["loadoutKillstreak2"] = "none";
    level._id_F29A["default"]["loadoutKillstreak3"] = "none";
    level._id_F29A["default"]["loadoutSuper"] = "none";
    level._id_F29A["default"]["loadoutPerks"] = [ "specialty_scavenger", "specialty_blastshield" ];
    level._id_F29A["default"]["loadoutGesture"] = "playerData";
}
