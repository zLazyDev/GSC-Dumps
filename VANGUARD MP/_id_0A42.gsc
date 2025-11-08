
init()
{
    scripts\cp_mp\utility\script_utility::registersharedfunc( "empDroneTargeted", "getSelectMapPoint", ::_id_5182 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "empDroneTargeted", "startMapSelectSequence", ::_id_5184 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "empDroneTargeted", "monitorDamage", ::_id_5183 );
}

_id_5182( var_0, var_1, var_2 )
{
    return scripts\mp\killstreaks\_mapselect::getselectmappoint( var_0, var_1, var_2 );
}

_id_5184( var_0, var_1, var_2, var_3 )
{
    scripts\mp\killstreaks\_mapselect::startmapselectsequence( var_0, var_1, var_2, var_3 );
}

_id_5183( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    scripts\mp\_damage::_id_A0FF( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
}
