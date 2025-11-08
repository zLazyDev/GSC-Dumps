
init()
{
    level._id_2A16 = getdvarint( "#x3caa1c1db64166782", 0 );

    if ( !istrue( level._id_2A16 ) )
        return;

    level._id_0BCC["poi_light_bank"] = _func_013A( "vfx/iw8_br/gameplay/vfx_br_poi_light_bank.vfx" );
    level._id_21CC = _func_0097( "bank_entry_detector", "targetname" );

    foreach ( var_1 in level._id_21CC )
    {
        if ( !isdefined( var_1 ) )
            continue;

        var_1._id_B7BE = 0;
        var_1._id_1420 = 0;
        var_1._id_21D2 = scripts\engine\_utility::_id_6D9A( var_1._id_047E, "targetname" );
        var_1 thread _id_0AA6::_id_99E8( var_1, ::_id_21D3, ::_id_21D4 );
    }
}

_id_21D3( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return;

    var_1._id_B7BE += 1;

    if ( var_1._id_B7BE != 1 )
        return;

    var_1 thread _id_21DE();
}

_id_21D4( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return;

    var_1._id_B7BE = max( var_1._id_B7BE - 1, 0 );

    if ( var_1._id_B7BE == 0 )
        var_1 thread _id_21DD();
}

_id_21D6()
{
    if ( !istrue( level._id_2A16 ) )
        return;

    var_0 = self;
    var_0 notify( "bankPlunderDeposited" );
    var_0 endon( "bankPlunderDeposited" );
    var_1 = scripts\engine\_utility::_id_6969( var_0.origin, level._id_21CC, 90000 );

    if ( !isdefined( var_1 ) )
        return;

    var_1 _id_21DD();
    var_2 = getdvarint( "#x3ea5b7e8f11705f62", 15 );
    wait(var_2);

    if ( var_1._id_B7BE > 0 )
        var_1 _id_21DE();
}

_id_21DE()
{
    self notify( "bank_alarm_triggered" );
    var_0 = self;
    var_0._id_1420 = 1;
    var_0 _meth_8276( "bank_alarm_lp" );

    foreach ( var_2 in var_0._id_21D2 )
    {
        var_3 = anglestoforward( var_2.angles );
        var_4 = _func_0010( var_2.angles );
        var_2._id_605B = _func_020B( level._id_0BCC["poi_light_bank"], var_2.origin + var_3 * 5, var_3, var_4 );
        _func_024F( var_2._id_605B );
    }

    var_6 = getdvarint( "#x319c586f0a9c4e673", 5 );
    wait(var_6);
    var_0._id_1420 = 0;

    if ( var_0._id_B7BE == 0 )
        var_0 _id_21DD();
}

_id_21DD()
{
    self endon( "bank_alarm_triggered" );
    var_0 = self;

    if ( var_0._id_1420 )
        return;

    wait 3;
    var_0 _meth_83F0();

    foreach ( var_2 in var_0._id_21D2 )
    {
        if ( isdefined( var_2._id_605B ) )
            var_2._id_605B delete();
    }
}
