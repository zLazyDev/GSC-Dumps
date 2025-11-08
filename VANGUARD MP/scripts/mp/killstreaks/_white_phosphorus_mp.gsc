
init()
{
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "white_phosphorus", scripts\cp_mp\killstreaks\_white_phosphorus::tryusewpfromstruct );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "white_phosphorus", "startMapSelectSequence", ::white_phosphorus_startmapselectsequence );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "white_phosphorus", "getSelectMapPoint", ::white_phosphorus_getmapselectpoint );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "white_phosphorus", "monitorDamage", scripts\mp\_damage::_id_A0FF );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "white_phosphorus", "codcasterAddPhosphorousStatusEffect", ::codcaster_add_phosphorous_status_effect );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "white_phosphorus", "codcasterRemovePhosphorousStatusEffect", ::codcaster_remove_phosphorous_status_effect );
}

white_phosphorus_startmapselectsequence( var_0, var_1, var_2, var_3 )
{
    scripts\mp\killstreaks\_mapselect::startmapselectsequence( var_0, var_1, var_2 );
}

white_phosphorus_getmapselectpoint( var_0, var_1, var_2 )
{
    return scripts\mp\killstreaks\_mapselect::getselectmappoint( var_0, var_1, var_2 );
}

codcaster_add_phosphorous_status_effect()
{
    scripts\mp\utility\_player::_id_3A20( "phosphorous", -1 );
}

codcaster_remove_phosphorous_status_effect()
{
    scripts\mp\utility\_player::_id_3A20( "phosphorous", 0 );
}
