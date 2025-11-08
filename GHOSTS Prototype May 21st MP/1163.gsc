
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_1ADF = "portable_radar";
    var_0._id_4486 = "portable_radar_mp";
    var_0._id_3D74 = "enemy";
    var_0._id_2C16 = ::_id_2C0C;
    var_0._id_2C17 = ::_id_2C18;
    var_0._id_2C24 = ::_id_2C2B;
    var_0._id_2C32 = ::_id_2C37;
    var_0._id_010C = 100;
    var_0._id_2DB2 = 40;
    var_0._id_2DB0 = "weapon_radar";
    var_0._id_0B69 = "weapon_radar_bombsquad";
    var_0._id_1211 = "portable_radar";
    var_0._id_4165 = &"MP_PATCH_PICKUP_PORTABLE_RADAR";
    var_0._id_1FFC = 25;
    var_0._id_4176 = "scavenger_pack_pickup";
    var_0._id_08B1 = 512;
    level._id_2F5F["portable_radar"] = var_0;
}

_id_2C0C( var_0, var_1 )
{
    self _meth_832C( var_0 );
    thread _id_2F60();
}

_id_2F60()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        wait 2.0;
        self _meth_82D3( "sentry_gun_beep" );
    }
}

_id_2C18( var_0, var_1 )
{
    self _meth_82D3( "sentry_explode" );
    self._id_124B = _func_007E( _id_0362::_id_1CD0( "equipment_explode" ), self._id_01A8 );
}

_id_2C2B()
{
    self._id_22DB = self._id_01AB;
}

_id_2C37()
{
    self._id_22DB = undefined;
}

_id_3715()
{
    _id_04BD::_id_37AC( "portable_radar" );
}

_id_406E()
{
    _id_04BD::_id_4085( "portable_radar" );
}

_id_1331( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2 ) )
            var_2._id_22DB = undefined;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_0 notify( "death" );
    var_0 _meth_802B();
    self._id_1341 = undefined;
}
