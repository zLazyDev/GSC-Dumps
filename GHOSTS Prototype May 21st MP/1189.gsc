
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_02EC = "deployable_vest_marker_mp";
    var_0._id_2925 = "afr_mortar_ammo_01";
    var_0._id_2100 = &"KILLSTREAKS_DEPLOYABLE_GRENADES_PICKUP";
    var_0._id_0E18 = &"KILLSTREAKS_DEPLOYABLE_GRENADES_TAKING";
    var_0._id_17C5 = &"KILLSTREAKS_DEPLOYABLE_GRENADES_TAKEN";
    var_0._id_3C23 = "deployable_grenades";
    var_0._id_3AA8 = "used_deployable_grenades";
    var_0._id_382C = "compass_objpoint_deploy_grenades_friendly";
    var_0._id_1FFD = 25;
    var_0._id_266E = 90.0;
    var_0._id_4186 = 50;
    var_0._id_42DB = "ballistic_vest_destroyed";
    var_0._id_1342 = "mp_vest_deployed_ui";
    var_0._id_2C76 = "ammo_crate_use";
    var_0._id_2C72 = ::_id_2C74;
    var_0._id_0E0B = ::_id_0E0C;
    var_0._id_4180 = 500;
    var_0._id_0163 = 150;
    var_0._id_1211 = "deployable_bag";
    var_0._id_1261 = "deployable_grenades_mp";
    var_0._id_125F = _func_007D( "fx/explosions/grenadeexp_default" );
    var_0._id_124A = 256;
    var_0._id_1248 = 150;
    var_0._id_1249 = 50;
    var_0._id_253F = 100;
    var_0._id_07D3 = 1;
    var_0._id_07D1 = 1;
    var_0._id_27F3 = 3;
    level._id_0C9E["deployable_grenades"] = var_0;
    level._id_252A["deployable_grenades"] = ::tryusedeployablegrenades;
}

tryusedeployablegrenades( var_0, var_1 )
{
    var_2 = _id_04A3::_id_0AEA( var_0, "deployable_grenades" );

    if ( !_func_0012( var_2 ) || !var_2 )
        return 0;

    _id_044A::_id_26FD( "deployable_grenades", self._id_01A8 );
    return 1;
}

_id_2C74( var_0 )
{
    _id_3119();
}

_id_3119()
{
    var_0 = self _meth_813F();

    if ( _func_0012( var_0 ) )
    {
        var_1 = var_0;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( _id_0497::_id_23DC( var_2 ) || _id_0497::_id_2418( var_2 ) )
                self _meth_80FA( var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _id_0454::_id_0536( "specialty_tacticalinsertion" ) && self _meth_806D( "flare_mp" ) < 1 )
        _id_0454::_id_1EAA( "specialty_tacticalinsertion", 0 );

    if ( _id_0454::_id_0536( "specialty_scrambler" ) && self _meth_806D( "scrambler_mp" ) < 1 )
        _id_0454::_id_1EAA( "specialty_scrambler", 0 );

    if ( _id_0454::_id_0536( "specialty_portable_radar" ) && self _meth_806D( "portable_radar_mp" ) < 1 )
        _id_0454::_id_1EAA( "specialty_portable_radar", 0 );
}

_id_0E0C( var_0 )
{
    if ( _id_0454::is_aliens() && _func_0012( var_0 ) && var_0._id_01AB == self )
        return 0;

    return !_id_0454::_id_23F6();
}
