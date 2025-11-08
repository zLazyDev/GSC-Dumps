
_id_60B6()
{
    scripts\cp_mp\utility\script_utility::registersharedfunc( "game_utility", "getTimeSinceGameStart", ::_id_60B5 );
}

_id_60B5()
{
    return scripts\mp\_matchdata::_id_6DE4( gettime() );
}
