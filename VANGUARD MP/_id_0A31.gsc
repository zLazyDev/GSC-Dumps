
_id_138E()
{
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "airdrop_multiple", _id_09A9::_id_F768 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "airdrop_multiple", "monitorDamage", ::_id_1390 );
}

_id_1390( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    scripts\mp\_damage::_id_A0FF( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
}
