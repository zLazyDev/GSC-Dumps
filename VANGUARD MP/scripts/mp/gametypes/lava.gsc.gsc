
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
        scripts\mp\utility\_game::_id_C2C1( scripts\mp\utility\_game::getgametype(), 10 );
        scripts\mp\utility\_game::_id_C2AD( scripts\mp\utility\_game::getgametype(), 75 );
        scripts\mp\utility\_game::_id_C2A9( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C2D0( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C27E( scripts\mp\utility\_game::getgametype(), 0 );
        scripts\mp\utility\_game::_id_C25D( scripts\mp\utility\_game::getgametype(), 0 );
    }

    level._id_EF65 = 1;
    level._id_ABAD = ::_id_ABAD;
    level._id_6D4A = ::_id_6D4A;
    level._id_AB3F = ::_id_AB3F;
    level._id_ABB3 = ::_id_ABB3;
    game["dialog"]["gametype"] = "tm_death";

    if ( getdvarint( "#x3af383f37c3a10748" ) )
        game["dialog"]["gametype"] = "hc_" + game["dialog"]["gametype"];
    else if ( getdvarint( "#x36c8f5946a1247e70" ) )
        game["dialog"]["gametype"] = "thirdp_" + game["dialog"]["gametype"];
    else if ( getdvarint( "#x3e488386ae6284c8" ) )
        game["dialog"]["gametype"] = "dh_" + game["dialog"]["gametype"];
    else if ( getdvarint( _func_0482( "#x3ecead486797add6d", scripts\mp\utility\_game::getgametype(), "_promode" ) ) )
        game["dialog"]["gametype"] += "_pro";

    game["strings"]["overtime_hint"] = &"MP/FIRST_BLOOD";
    level thread _id_10BD4();
}

_id_81E5()
{
    scripts\mp\utility\_game::_id_D4E0();
    _func_01D6( "#x3461c3e74fa669440", 0 );
    scripts\mp\utility\_game::_id_C2AA( "lava", 0, 0, 9 );
    _func_01D6( "#x3963376e86e4afc47", 1 );
    scripts\mp\utility\_game::_id_C2A9( "lava", 1 );
    _func_01D6( "#x36694d5c8cc374079", 1 );
    scripts\mp\utility\_game::_id_C2D0( "lava", 1 );
    _func_01D6( "#x35cf43c3fd1ddde9c", 0 );
    scripts\mp\utility\_game::_id_C25D( "lava", 0 );
    _func_01D6( "#x3d6b153255eed1ef8", 0 );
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
        scripts\mp\utility\_game::setobjectivetext( var_3, &"OBJECTIVES/LAVA" );

        if ( level.splitscreen )
            scripts\mp\utility\_game::setobjectivescoretext( var_3, &"OBJECTIVES/LAVA" );
        else
            scripts\mp\utility\_game::setobjectivescoretext( var_3, &"OBJECTIVES/LAVA_SCORE" );

        scripts\mp\utility\_game::_id_D615( var_3, &"OBJECTIVES/LAVA_HINT" );
    }

    _id_8294();
}

_id_8294()
{
    scripts\mp\_spawnlogic::_id_D461( "Default", "Crit_Frontline" );
    level._id_E327 = ( 0, 0, 0 );
    level._id_E324 = ( 0, 0, 0 );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_allies_start" );
    scripts\mp\_spawnlogic::_id_113A( "mp_tdm_spawn_axis_start" );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_tdm_spawn" );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_tdm_spawn" );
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
    {
        var_1 = scripts\mp\_spawnlogic::_id_6DDD( var_0 );
        var_2 = undefined;
    }

    return var_2;
}

_id_ABB3( var_0 )
{
    var_1 = scripts\mp\_rank::getscoreinfovalue( "score_increment" );
    level scripts\mp\_gamescore::_id_7001( scripts\mp\utility\_game::_id_6BE2( var_0.pers["team"] )[0], var_1, 0 );
}

_id_AB3F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    scripts\mp\gametypes\common.gsc::_id_AA89( var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_ABC0()
{
    var_0 = scripts\mp\_gamescore::_id_6AA0();

    if ( game["status"] == "overtime" )
        var_0 = "forfeit";
    else if ( "tie" )
        var_0 = "overtime";

    thread scripts\mp\_gamelogic::_id_52F7( var_0, game["end_reason"]["time_limit_reached"] );
}

_id_10BD4()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 _id_10BE3();
    }
}

_id_10BE3()
{
    self endon( "disconnect" );

    for (;;)
    {
        if ( scripts\mp\utility\_player::_id_89ED( self ) )
        {
            if ( self _meth_81D7() & !self _meth_8497() )
            {
                self _meth_80B8( 8.0, self.origin, self, undefined, "MOD_SUICIDE" );
                wait 1.0;
            }
        }

        waitframe;
    }
}
