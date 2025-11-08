
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_02EC = "deployable_vest_marker_mp";
    var_0._id_2925 = "mil_ammo_case_1_open";
    var_0._id_2100 = &"KILLSTREAKS_DEPLOYABLE_AMMO_PICKUP";
    var_0._id_0E18 = &"KILLSTREAKS_DEPLOYABLE_AMMO_TAKING";
    var_0._id_17C5 = &"KILLSTREAKS_DEPLOYABLE_AMMO_TAKEN";
    var_0._id_3C23 = "deployable_ammo";
    var_0._id_3AA8 = "used_deployable_ammo";
    var_0._id_382C = "compass_objpoint_deploy_ammo_friendly";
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
    var_0._id_1261 = "deployable_ammo_mp";
    var_0._id_125F = _func_007D( "fx/explosions/clusterbomb_exp_direct_runner" );
    var_0._id_124A = 256;
    var_0._id_1248 = 130;
    var_0._id_1249 = 50;
    var_0._id_253F = 100;
    var_0._id_07D3 = 1;
    var_0._id_07D1 = 1;
    var_0._id_27F3 = 4;
    level._id_0C9E["deployable_ammo"] = var_0;
    level._id_252A["deployable_ammo"] = ::_id_3F5F;
}

_id_3F5F( var_0, var_1 )
{
    var_2 = _id_04A3::_id_0AEA( var_0, "deployable_ammo" );

    if ( !_func_0012( var_2 ) || !var_2 )
        return 0;

    if ( !_id_0454::is_aliens() )
        _id_044A::_id_26FD( "deployable_ammo", self._id_01A8 );

    return 1;
}

_id_2C74( var_0 )
{
    if ( _id_0454::is_aliens() )
        addalienweaponammo( var_0 );
    else
        _id_0671();
}

_id_0671()
{
    var_0 = self _meth_813F();

    if ( _func_0012( var_0 ) )
    {
        var_1 = var_0;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( _id_0497::_id_23A9( var_2 ) )
            {
                _id_06A1( var_2, 2 );
                continue;
            }

            if ( _func_009A( var_2 ) == "rocketlauncher" )
                _id_06A1( var_2, 1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_06A1( var_0, var_1 )
{
    var_2 = _func_0093( var_0 );
    var_3 = self _meth_812F( var_0 );
    self _meth_812D( var_0, var_3 + var_1 * var_2 );
}

addratiomaxstocktoallweapons( var_0 )
{
    var_1 = self _meth_8140();
    var_2 = var_1;

    for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
    {
        var_3 = var_2[var_7];
        var_4 = self _meth_812F( var_3 );
        var_5 = _func_009D( var_3 );
        var_6 = var_4 + var_5 * var_0;
        self _meth_812D( var_3, _func_0045( _func_0048( var_6, var_5 ) ) );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

addfullcliptoallweapons()
{
    var_0 = self _meth_8140();
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = _func_0093( var_2 );
        self _meth_812C( var_2, var_3 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

addalienweaponammo( var_0 )
{
    var_1 = self _meth_8140();

    switch ( var_0.upgrade_rank )
    {
        case 0:
            addratiomaxstocktoallweapons( 0.4 );
            break;
        case 1:
            addratiomaxstocktoallweapons( 0.7 );
            break;
        case 2:
            addratiomaxstocktoallweapons( 1.0 );
            break;
        case 3:
            addratiomaxstocktoallweapons( 1.0 );
            addfullcliptoallweapons();
            break;
        case 4:
            addratiomaxstocktoallweapons( 1.0 );
            addfullcliptoallweapons();
            break;
    }
}

_id_0E0C( var_0 )
{
    if ( _id_0454::is_aliens() && _func_0012( var_0 ) && var_0._id_01AB == self )
        return 0;

    return !_id_0454::_id_23F6();
}
