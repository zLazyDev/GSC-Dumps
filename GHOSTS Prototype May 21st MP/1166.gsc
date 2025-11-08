
_id_21FD()
{
    var_0 = _func_00E3();
    var_0._id_1ADF = "scrambler";
    var_0._id_4486 = "scrambler_mp";
    var_0._id_3D74 = "enemy";
    var_0._id_2C16 = ::_id_2C0D;
    var_0._id_2C17 = ::_id_2C19;
    var_0._id_2C24 = ::_id_2C2C;
    var_0._id_2C32 = ::_id_2C38;
    var_0._id_010C = 100;
    var_0._id_2DB2 = 40;
    var_0._id_2DB0 = "weapon_jammer";
    var_0._id_0B69 = "weapon_jammer_bombsquad";
    var_0._id_1211 = "scrambler";
    var_0._id_4165 = &"MP_PATCH_PICKUP_SCRAMBLER";
    var_0._id_1FFC = 25;
    var_0._id_4176 = "scavenger_pack_pickup";
    var_0._id_08B1 = 512;
    level._id_2F5F["scrambler"] = var_0;
}

_id_2C0D( var_0, var_1 )
{
    self _meth_832B( var_0 );
    thread _id_337F();
}

_id_337F()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        wait 3.0;
        self _meth_82D3( "scrambler_beep" );
    }
}

_id_2C19( var_0, var_1 )
{
    self _meth_82D3( "sentry_explode" );
    self._id_124B = _func_007E( _id_0362::_id_1CD0( "equipment_explode" ), self._id_01A8 );
}

_id_2C2C()
{
    _id_0454::_id_1EA8( "specialty_blindeye", 0 );
    self._id_3384 = 1;
}

_id_2C38()
{
    if ( _func_0012( self._id_3384 ) )
    {
        if ( !_id_04BB::_id_2423( "specialty_blindeye_ks" ) )
            _id_0454::_id_057A( "specialty_blindeye" );

        self._id_3384 = undefined;
    }
}

_id_3728()
{
    _id_04BD::_id_37AC( "scrambler" );
}

_id_4078()
{
    _id_04BD::_id_4085( "scrambler" );
}
