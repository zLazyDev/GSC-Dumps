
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
        scripts\mp\utility\_game::_id_C2AA( scripts\mp\utility\_game::getgametype(), 0, 0, 9 );
        scripts\mp\utility\_game::_id_C2C1( scripts\mp\utility\_game::getgametype(), 600 );
        scripts\mp\utility\_game::_id_C2AD( scripts\mp\utility\_game::getgametype(), 65 );
        scripts\mp\utility\_game::_id_C2A9( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C2D0( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C27E( scripts\mp\utility\_game::getgametype(), 0 );
        scripts\mp\utility\_game::_id_C25D( scripts\mp\utility\_game::getgametype(), 0 );
        scripts\mp\utility\_game::_id_C250( scripts\mp\utility\_game::getgametype(), 1 );
    }

    _id_FC7D();
    level._id_EF65 = 1;
    level._id_ABAD = ::_id_ABAD;
    level._id_6D4A = ::_id_6D4A;
    level._id_AB3F = ::_id_AB3F;
    level._id_9FE8 = ::_id_ABA4;
    game["dialog"]["gametype"] = "mp_glob_kcon_bchr_kcst";

    if ( getdvarint( "#x3af383f37c3a10748" ) )
        game["dialog"]["gametype"] = "mp_glob_kcon_bchr_kchc";

    game["dialog"]["boost"] = "mp_glob_gene_bchr_z254";
    game["dialog"]["offense_obj"] = "mp_glob_gene_bchr_z254";
    game["dialog"]["defense_obj"] = "mp_glob_gene_bchr_z254";
    game["dialog"]["kill_confirmed"] = [ "mp_glob_kcon_bchr_andthatsakillconfirm", "mp_glob_kcon_bchr_killconfirmednicejob", "mp_glob_kcon_bchr_thatsakillconfirmed", "mp_glob_kcon_bchr_anotherkillconfirmed" ];
    game["dialog"]["kill_denied"] = [ "mp_glob_kcon_bchr_killdeniedbutdontgiv", "mp_glob_kcon_bchr_thatsakilldeniedsold", "mp_glob_kcon_bchr_killdenied", "mp_glob_kcon_bchr_killdeniedbutitsnott" ];
    game["dialog"]["hint_tags"] = "hint_tags";
    level._id_3B72["vanish"] = _func_013A( "vfx/core/impacts/small_snowhit" );
}

_id_81E5()
{
    scripts\mp\utility\_game::_id_D4E0();
    _func_01D6( "#x3ea832f361e5f0f9e", _func_00AD( "confData", "pointsPerConfirm" ) );
    _func_01D6( "#x3ee3025e722ce448c", _func_00AD( "confData", "pointsPerDeny" ) );
    _func_01D6( "#x3e1cf872f62a500", 0 );
    scripts\mp\utility\_game::_id_C25D( "conf", 0 );
    _func_01D6( "#x3d628ca1e61295f94", 0 );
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

    foreach ( var_3 in level.teamnamelist )
    {
        scripts\mp\utility\_game::setobjectivetext( var_3, &"OBJECTIVES/CONF" );

        if ( level.splitscreen )
            scripts\mp\utility\_game::setobjectivescoretext( var_3, &"OBJECTIVES/CONF" );
        else
            scripts\mp\utility\_game::setobjectivescoretext( var_3, &"OBJECTIVES/CONF_SCORE" );

        scripts\mp\utility\_game::_id_D615( var_3, &"OBJECTIVES/CONF_HINT" );
    }

    _id_8294();
    level._id_4CE2 = ::_id_4CE2;
    level._id_4CE6 = ::_id_4CE6;
}

_id_8294()
{
    scripts\mp\_spawnlogic::_id_D461( "Default", "Crit_Frontline" );
    level._id_E327 = ( 0, 0, 0 );
    level._id_E324 = ( 0, 0, 0 );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_allies_start" );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_axis_start" );
    scripts\mp\_spawnlogic::_id_1136( game["attackers"], "mp_tdm_spawn_allies_start" );
    scripts\mp\_spawnlogic::_id_1136( game["defenders"], "mp_tdm_spawn_axis_start" );
    var_0 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn_allies_start" );
    var_1 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn_axis_start" );
    scripts\mp\_spawnlogic::_id_C2B9( "start_attackers", var_0 );
    scripts\mp\_spawnlogic::_id_C2B9( "start_defenders", var_1 );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_tdm_spawn_secondary", 1, 1 );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_tdm_spawn_secondary", 1, 1 );
    var_2 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn" );
    var_3 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn_secondary" );
    scripts\mp\_spawnlogic::_id_C2B9( "normal", var_2 );
    scripts\mp\_spawnlogic::_id_C2B9( "fallback", var_3 );
    level._id_9AAC = scripts\mp\_spawnlogic::_id_5AE1( level._id_E327, level._id_E324 );
    _func_01DC( level._id_9AAC );
    scripts\mp\_spawnlogic::_id_0EE5();
}

_id_FC7D()
{
    scripts\mp\gametypes\common.gsc::_id_FC39();
    level._id_CBF7 = _id_0A8F::_id_509C( "pointsPerConfirm", 1, 0, 25 );
    level._id_CBF8 = _id_0A8F::_id_509C( "pointsPerDeny", 0, 0, 25 );
}

_id_6D4A()
{
    var_0 = self.pers["team"];

    if ( scripts\mp\_spawnlogic::_id_DC06() )
    {
        if ( var_0 == game["attackers"] )
            var_1 = scripts\mp\_spawnlogic::_id_6D4A( self, var_0, "start_attackers", undefined );
        else
            var_1 = scripts\mp\_spawnlogic::_id_6D4A( self, var_0, "start_defenders", undefined );
    }
    else
        var_1 = scripts\mp\_spawnlogic::_id_6D4A( self, var_0, "normal", "fallback" );

    return var_1;
}

_id_AB3F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    scripts\mp\gametypes\common.gsc::_id_AA89( var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_ABA4()
{
    self setclientomnvar( "ui_match_status_hint_text", 33 );
}

_id_4CE2( var_0 )
{
    if ( isplayer( var_0 ) )
    {
        var_0 scripts\mp\utility\_stats::setextrascore1( var_0.pers["denied"] );
        var_1 = randomfloat( 1 );

        if ( var_1 < 0.33 )
            var_0 scripts\mp\utility\_dialog::_id_9137( "kill_denied", undefined, undefined, undefined, 4 );

        var_0 scripts\mp\_gamescore::_id_7001( var_0.pers["team"], level._id_CBF8, 0 );
    }
}

_id_4CE6( var_0 )
{
    if ( isplayer( var_0 ) )
    {
        var_1 = randomfloat( 1 );

        if ( var_1 < 0.33 )
            var_0 scripts\mp\utility\_dialog::_id_9137( "kill_confirmed", undefined, undefined, undefined, 4 );

        var_0 scripts\mp\utility\_stats::setextrascore0( var_0.pers["confirmed"] );
        var_0 thread scripts\cp_mp\challenges::creategametypechallenegeevent( "conf_confirm" );
    }

    var_0 scripts\mp\_gamescore::_id_7001( var_0.pers["team"], level._id_CBF7, 0 );
}
