
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_02EC = "deployable_vest_marker_mp";
    var_0._id_2925 = "com_deploy_ballistic_vest_friend_world";
    var_0._id_2100 = &"KILLSTREAKS_SOFLAM_PICKUP";
    var_0._id_0E18 = &"KILLSTREAKS_BOX_GETTING_SOFLAM";
    var_0._id_17C5 = &"KILLSTREAKS_DEPLOYED_SOFLAM";
    var_0._id_3C23 = "deployable_soflam";
    var_0._id_3AA8 = "used_deployable_soflam";
    var_0._id_382C = "compass_objpoint_deploy_friendly";
    var_0._id_1FFD = 20;
    var_0._id_266E = 120.0;
    var_0._id_4186 = 50;
    var_0._id_42DB = "ballistic_vest_destroyed";
    var_0._id_1342 = "mp_vest_deployed_ui";
    var_0._id_2C76 = "ammo_crate_use";
    var_0._id_2C72 = ::_id_2C74;
    var_0._id_4180 = 2000;
    var_0._id_0163 = 300;
    var_0._id_1211 = "deployable_bag";
    var_0._id_125F = _func_007D( "fx/fire/ballistic_vest_death" );
    var_0._id_253F = 100;
    var_0._id_07D3 = 1;
    var_0._id_07D1 = 0;
    level._id_0C9E["deployable_soflam"] = var_0;
    level._id_252A["deployable_soflam"] = ::_id_3F60;
}

_id_3F60( var_0, var_1 )
{
    var_2 = _id_04A3::_id_0AEA( var_0, "deployable_soflam" );

    if ( !_func_0012( var_2 ) || !var_2 )
        return 0;

    _id_044A::_id_26FD( "lasedStrike", self._id_01A8 );
    return 1;
}

_id_2C74( var_0 )
{
    _id_04B6::_id_1E9F( "lasedStrike", 0, 0, var_0 );
}
