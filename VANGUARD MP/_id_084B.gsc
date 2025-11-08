
_id_16D5()
{
    if ( weaponclass( level._id_032F _meth_8126() ) == "rifle" )
    {
        _id_0847::_id_DF08( "weap_putaway_large_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_large_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "smg" )
    {
        _id_0847::_id_DF08( "weap_putaway_medium_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_medium_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "spread" )
    {
        _id_0847::_id_DF08( "weap_putaway_medium_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_medium_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "pistol" )
    {
        _id_0847::_id_DF08( "weap_putaway_small_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_small_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "sniper" )
    {
        _id_0847::_id_DF08( "weap_putaway_large_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_large_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "rocketlauncher" )
    {
        _id_0847::_id_DF08( "weap_putaway_launcher_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_launcher_plr", level._id_032F );
    }

    if ( weaponclass( level._id_032F _meth_8126() ) == "mg" )
    {
        _id_0847::_id_DF08( "weap_putaway_launcher_plr", level._id_032F );
        wait 0.5;
        _id_0847::_id_DF08( "weap_ammo_pickup", level._id_032F );
        wait 1;
        _id_0847::_id_DF08( "weap_raise_launcher_plr", level._id_032F );
    }
}
