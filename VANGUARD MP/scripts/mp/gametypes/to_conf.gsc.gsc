
_id_028F()
{
    if ( getdvar( "#x376847958d67972ef" ) == "mp_background" )
        return;

    level._id_ED22 = "to_conf";
    level._id_41D2 = "to_conf";
    _func_01E8( "ui_tac_ops_submode", level._id_41D2 );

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
        scripts\mp\utility\_game::_id_C2AD( scripts\mp\utility\_game::getgametype(), 65 );
        scripts\mp\utility\_game::_id_C2A9( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C2D0( scripts\mp\utility\_game::getgametype(), 1 );
        scripts\mp\utility\_game::_id_C27E( scripts\mp\utility\_game::getgametype(), 0 );
        scripts\mp\utility\_game::_id_C25D( scripts\mp\utility\_game::getgametype(), 0 );
        scripts\mp\utility\_game::_id_C250( scripts\mp\utility\_game::getgametype(), 1 );
        level._id_9BEB = 0;
        level._id_9BF0 = 0;
    }

    _id_FC7D();
    level._id_EF65 = 1;
    level._id_6D4A = ::_id_6D4A;
    level._id_AB3F = ::_id_AB3F;
    level._id_9FE8 = ::_id_ABA4;
    level._id_ABC0 = scripts\mp\_gamelogic::_id_4580;

    if ( level._id_9BEB || level._id_9BF0 )
        level._id_A00B = scripts\mp\_damage::_id_60D1;

    level._id_3B72["vanish"] = _func_013A( "vfx/core/impacts/small_snowhit" );
    scripts\mp\bots\bots_gametype_to_conf.gsc::_id_D795();
    scripts\mp\bots\bots_gametype_to_conf.gsc::_id_D769();
    _id_ABAD();
}

_id_81E5()
{
    scripts\mp\utility\_game::_id_D4E0();
    _func_01D6( "#x39d81cb46387bee06", 5 );
    _func_01D6( "#x376e30d4ffec23996", 10 );
    _func_01D6( "#x3ea832f361e5f0f9e", _func_00AD( "confData", "pointsPerConfirm" ) );
    _func_01D6( "#x3ee3025e722ce448c", _func_00AD( "confData", "pointsPerDeny" ) );
    _func_01D6( "#x3e1cf872f62a500", 0 );
    scripts\mp\utility\_game::_id_C25D( "conf", 0 );
    _func_01D6( "#x3d628ca1e61295f94", 0 );
}

_id_ABAD()
{
    level._id_4CE2 = ::_id_4CE2;
    level._id_4CE6 = ::_id_4CE6;
    level._id_5856 = 0;
    _func_01D7( 0 );
    _id_0A8F::_id_D633( "timelimit", 6 );
}

_id_8294()
{
    scripts\mp\_spawnlogic::_id_D461( "TDM" );
    level._id_E327 = ( 0, 0, 0 );
    level._id_E324 = ( 0, 0, 0 );
    scripts\mp\_spawnlogic::_id_1136( "allies", "mp_front_spawn_allies" );
    scripts\mp\_spawnlogic::_id_1136( "axis", "mp_front_spawn_axis" );
    level._id_9AAC = scripts\mp\_spawnlogic::_id_5AE1( level._id_E327, level._id_E324 );
    _func_01DC( level._id_9AAC );
}

_id_FC7D()
{
    level._id_AD6A[_func_0482( "#x3ecead486797add6d", scripts\mp\utility\_game::getgametype(), "_dogtags" )] = 1;
    scripts\mp\gametypes\common.gsc::_id_FC39();
    level._id_CBF7 = _id_0A8F::_id_509C( "pointsPerConfirm", 1, 0, 25 );
    level._id_CBF8 = _id_0A8F::_id_509C( "pointsPerDeny", 0, 0, 25 );
}

_id_6D4A()
{
    var_0 = self.pers["team"];

    if ( game["switchedsides"] )
        var_0 = scripts\mp\utility\_game::_id_6BE2( var_0 )[0];

    if ( scripts\mp\_spawnlogic::_id_DC06() )
    {
        var_1 = scripts\mp\_spawnlogic::_id_6DDD( var_0 );
        var_2 = undefined;
    }
    else
    {
        var_1 = scripts\mp\_spawnlogic::_id_6DDD( var_0 );
        var_3 = scripts\mp\_spawnlogic::_id_6DCD( var_0 );
        var_2 = undefined;
    }

    return var_2;
    return var_2;
}

_id_AB3F( var_0, var_1, var_2, var_3, var_4 )
{
    scripts\mp\gametypes\common.gsc::_id_AA89( var_0, var_1, var_2, var_3, var_4 );
}

_id_ABA4()
{
    var_0 = 0;

    if ( self.team == "allies" )
        var_0 = 1;
    else if ( self.team == "axis" )
        var_0 = 2;

    self setclientomnvar( "ui_tacops_team", var_0 );
}

_id_4CE2( var_0 )
{
    if ( isplayer( var_0 ) )
    {
        var_0 scripts\mp\utility\_stats::setextrascore1( var_0.pers["denied"] );
        var_0 scripts\mp\_gamescore::_id_7001( var_0.pers["team"], level._id_CBF8, 0 );
    }
}

_id_4CE6( var_0 )
{
    if ( isplayer( var_0 ) )
    {
        var_0 scripts\mp\utility\_dialog::_id_9137( "kill_confirmed", undefined, undefined, undefined, 4 );
        var_0 scripts\mp\utility\_stats::setextrascore0( var_0.pers["confirmed"] );
    }

    var_0 scripts\mp\_gamescore::_id_7001( var_0.pers["team"], level._id_CBF7, 0 );
}
