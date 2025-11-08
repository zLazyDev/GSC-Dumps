
_id_21FD()
{
    level._id_4137 = [];
    level._id_252A["uplink"] = ::_id_3F9B;
    level._id_252A["uplink_support"] = ::_id_3F9B;
    _func_011C( "axis" );
    _func_011C( "allies" );
    level thread _id_4138();
}

_id_4138()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "update_uplink" );

        if ( level._id_3D7E )
        {
            level childthread updateteamuplink( "axis" );
            level childthread updateteamuplink( "allies" );
        }
        else
            level childthread updateplayeruplink();

        level childthread updatecomexpuplink();
    }
}

updateteamuplink( var_0 )
{
    var_1 = getradarstrengthforteam( var_0 );
    var_2 = var_1 == 1;
    var_3 = var_1 >= 2;
    var_4 = var_1 >= 2;
    var_5 = var_1 >= 3;

    if ( var_3 )
        _func_011C( var_0 );

    if ( var_4 )
        level._id_01D3[var_0] = "normal_radar";
    else
        level._id_01D3[var_0] = "normal_radar";

    var_6 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];

        if ( var_7._id_0278 != var_0 )
            continue;

        var_7 _meth_8038( var_2 );
        var_7._id_01D3 = level._id_01D3[var_7._id_0278];
        var_7._id_01D4 = var_5;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_0112( var_0, var_3 );
    level notify( "radar_status_change", var_0 );
}

updateplayeruplink()
{
    var_0 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_0 ); _func_0012( var_7 ); var_7 = _func_00B8( var_0, var_7 ) )
    {
        var_1 = var_0[var_7];
        var_2 = getradarstrengthforplayer( var_1 );
        var_3 = var_2 == 1;
        var_4 = var_2 >= 2;
        var_5 = var_2 >= 2;
        var_6 = var_2 >= 3;
        var_1 _meth_8038( var_3 );
        var_1._id_01D4 = var_6;
        var_1._id_01D3 = "normal_radar";
        var_1._id_0109 = var_4;
        var_1._id_0129 = 0;

        if ( var_5 )
            var_1._id_01D3 = "normal_radar";
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
}

updatecomexpuplink()
{
    var_0 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_0 ); _func_0012( var_7 ); var_7 = _func_00B8( var_0, var_7 ) )
    {
        var_1 = var_0[var_7];

        if ( !var_1 _id_0454::_id_0536( "specialty_comexp" ) )
            continue;

        var_2 = getradarstrengthforcomexp( var_1 );
        var_3 = var_2 == 1;
        var_4 = var_2 >= 2;
        var_5 = var_2 >= 2;
        var_6 = var_2 >= 3;
        var_1 _meth_8038( var_3 );
        var_1._id_01D4 = var_6;
        var_1._id_01D3 = "normal_radar";
        var_1._id_0109 = var_4;
        var_1._id_0129 = 0;

        if ( var_5 )
            var_1._id_01D3 = "normal_radar";
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
}

_id_3F9B( var_0, var_1 )
{
    return _id_4183( self, var_0 );
}

_id_4183( var_0, var_1 )
{
    level thread _id_2992( var_0 );
    level thread _id_2994( var_0 );

    for (;;)
    {
        var_2 = var_0 _id_0362::_id_4364( "uplink_canceled", "uplink_deployed", "death", "disconnect" );

        if ( var_2 == "uplink_deployed" )
            return 1;

        return 0;
    }
}

_id_2992( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "uplink_deployed" );
    var_1 = var_0 _meth_80F3();

    while ( var_1 == "killstreak_uplink_mp" )
        var_0 waittill( "weapon_change", var_1 );

    var_0 notify( "uplink_canceled" );
}

_id_2994( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "uplink_canceled" );

    for (;;)
    {
        var_0 waittill( "grenade_fire", var_1, var_2 );

        if ( _id_0454::_id_2430( var_0 ) )
            break;
    }

    var_0 notify( "uplink_deployed" );

    if ( var_0 _meth_80F6( var_2 ) )
    {
        var_0 _meth_80F1( var_2 );
        var_0 _id_0454::_id_3CE0( var_0 _id_0362::_id_1D1D() );
    }

    var_1 _meth_8326( "mp_vest_deployed_ui", var_0 );
    var_1 waittill( "missile_stuck" );
    var_3 = _func_002D( "script_model", var_1._id_01A8 );
    var_3 _meth_802C( "mp_trophy_system" );
    var_3._id_002F = var_1._id_002F;
    var_3._id_01AB = var_0;
    var_3._id_0278 = var_0._id_0278;
    var_3._id_4486 = var_2;
    var_3 _id_0362::_id_2776( var_0._id_0278, 1 );
    _id_06DC( var_3 );
    var_1 _meth_802B();
    level thread _id_2967( var_3 );
    level thread _id_2993( var_3 );
    level thread _id_2965( var_3 );
    level thread _id_379A( var_3 );
}

_id_379A( var_0 )
{
    var_0 endon( "death" );
    _id_0362::_id_4341();

    if ( level._id_3D7E )
        var_0 _id_0440::_id_3749( var_0._id_0278, ( 0, 0, 56 ) );
    else
        var_0 _id_0440::_id_370C( var_0._id_01AB, ( 0, 0, 56 ) );
}

_id_2967( var_0 )
{
    var_0 endon( "death" );
    var_0._id_01AB waittill( "killstreak_disowned" );
    var_0 notify( "death" );
}

_id_2965( var_0 )
{
    var_0 _id_0362::_id_4387( "death", 30 );
    _func_007F( _id_0362::_id_1CD0( "sentry_explode_mp" ), var_0, "tag_origin" );
    _func_007F( _id_0362::_id_1CD0( "sentry_smoke_mp" ), var_0, "tag_origin" );
    var_0 _meth_82D3( "sentry_explode" );
    _id_31FD( var_0 );
    wait 3.0;

    if ( _func_0012( var_0 ) )
        var_0 _meth_802B();
}

_id_2993( var_0 )
{
    var_0 endon( "death" );
    var_0 _meth_8177( 1 );
    var_0._id_010C = 999999;
    var_0._id_0163 = 250;
    var_0._id_008D = 0;

    for (;;)
    {
        var_0 waittill( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

        if ( !_func_00F1( var_2 ) )
            continue;

        if ( !_id_0497::_id_1A3E( var_0._id_01AB, var_2 ) )
            continue;

        if ( _func_0012( var_10 ) )
        {
            switch ( var_10 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        if ( var_5 == "MOD_MELEE" )
            var_0._id_008D += var_0._id_0163;

        var_0._id_008D += var_1;

        if ( _func_00F1( var_2 ) )
            var_2 _id_0471::_id_40C6( "trophy" );

        if ( var_0._id_008D >= var_0._id_0163 )
        {
            if ( _func_00F1( var_2 ) && var_2 != var_0._id_01AB )
            {
                var_2 thread _id_048D::_id_1EAD( "kill", 100 );
                var_2 thread _id_04B6::_id_1E8E( "vehicleDestroyed" );
            }

            var_0 notify( "death" );
        }
    }
}

_id_06DC( var_0 )
{
    var_1 = var_0 _meth_807B();
    level._id_4137[var_1] = var_0;
    level notify( "update_uplink" );
}

_id_31FD( var_0 )
{
    var_1 = var_0 _meth_807B();
    level._id_4137[var_1] = undefined;
    level notify( "update_uplink" );
}

getradarstrengthforteam( var_0 )
{
    var_1 = 0;
    var_2 = level._id_4137;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3 ) && var_3._id_0278 == var_0 )
            var_1++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return _func_0050( var_1, 0, 3 );
}

getradarstrengthforplayer( var_0 )
{
    if ( var_0 _id_0454::_id_0536( "specialty_comexp" ) )
        var_1 = 1;
    else
        var_1 = 0;

    var_2 = level._id_4137;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3 ) && var_3._id_01AB._id_1F28 == var_0._id_1F28 )
            var_1++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return _func_0050( var_1, 0, 3 );
}

getradarstrengthforcomexp( var_0 )
{
    var_1 = 0;
    var_2 = level._id_4137;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3 ) )
            var_1++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return _func_0050( var_1, 0, 3 );
}
