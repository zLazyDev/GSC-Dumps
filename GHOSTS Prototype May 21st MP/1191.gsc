
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_02EC = "deployable_vest_marker_mp";
    var_0._id_2925 = "com_deploy_ballistic_vest_friend_world";
    var_0._id_2100 = &"KILLSTREAKS_LIGHT_ARMOR_PICKUP";
    var_0._id_0E18 = &"KILLSTREAKS_BOX_GETTING_VEST";
    var_0._id_17C5 = &"KILLSTREAKS_DEPLOYED_VEST";
    var_0._id_3C23 = "deployable_vest";
    var_0._id_3AA8 = "used_deployable_vest";
    var_0._id_382C = "compass_objpoint_deploy_friendly";
    var_0._id_1FFD = 20;
    var_0._id_266E = 90.0;
    var_0._id_4186 = 50;
    var_0._id_42DB = "ballistic_vest_destroyed";
    var_0._id_1342 = "mp_vest_deployed_ui";
    var_0._id_2C76 = "ammo_crate_use";
    var_0._id_2C72 = ::_id_2C74;
    var_0._id_0E0B = ::_id_0E0C;
    var_0._id_4180 = 500;
    var_0._id_0163 = 300;
    var_0._id_1211 = "deployable_bag";
    var_0._id_125F = _func_007D( "fx/fire/ballistic_vest_death" );
    var_0._id_253F = 100;
    var_0._id_07D3 = 1;
    var_0._id_07D1 = 0;
    var_0._id_27F3 = 4;
    level._id_0C9E["deployable_vest"] = var_0;
    level._id_252A["deployable_vest"] = ::_id_3F61;
}

_id_3F61( var_0, var_1 )
{
    var_2 = _id_04A3::_id_0AEA( var_0, "deployable_vest" );

    if ( !_func_0012( var_2 ) || !var_2 )
        return 0;

    if ( !_id_0454::is_aliens() )
        _id_044A::_id_26FD( "deployable_vest", self._id_01A8 );

    return 1;
}

_id_0E0C( var_0 )
{
    if ( !_id_0454::is_aliens() )
        return !_id_04CA::_id_1FE8() && !_id_0454::_id_23F6();

    if ( _func_0012( var_0 ) && var_0._id_01AB == self )
        return 0;

    return !_id_0454::_id_23F6();
}

_id_2C74( var_0 )
{
    if ( _id_0454::is_aliens() )
    {
        var_1 = 0;

        if ( _func_0012( self._id_2679 ) )
            var_1 = self._id_2679;

        var_2 = get_adjusted_armor( var_1, var_0.upgrade_rank );
        _id_04CA::_id_36E0( var_2 );
        self notify( "enable_armor" );
    }
    else
        _id_04CA::_id_36E0();
}

get_adjusted_armor( var_0, var_1 )
{
    if ( var_0 + level.deployablebox_vest_rank[var_1] > level.deployablebox_vest_max )
        return level.deployablebox_vest_max;

    return var_0 + level.deployablebox_vest_rank[var_1];
}
