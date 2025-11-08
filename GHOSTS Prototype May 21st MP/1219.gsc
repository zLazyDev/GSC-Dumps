
_id_21FD()
{
    level._id_252A["tactical_assault_1"] = ::_id_3F94;
    level._id_252A["tactical_assault_2"] = ::_id_3F94;
    level._id_252A["tactical_assault_3"] = ::_id_3F94;
    level._id_252A["tactical_assault_4"] = ::_id_3F94;
    level._id_252A["tactical_assault_5"] = ::_id_3F94;
    level._id_252A["tactical_assault_6"] = ::_id_3F94;
    level._id_252A["tactical_assault_7"] = ::_id_3F94;
    level._id_252A["tactical_assault_8"] = ::_id_3F94;
    level._id_3CFA["assault"]["tactical_assault_1"][0] = "speed_boost";
    level._id_3CFA["assault"]["tactical_assault_1"][2] = "regen_faster";
    level._id_3CFA["assault"]["tactical_assault_2"][0] = "deployable_grenades";
    level._id_3CFA["assault"]["tactical_assault_2"][1] = "deployable_ammo";
    level._id_3CFA["assault"]["tactical_assault_2"][2] = "personal_3dping";
    level._id_3CFA["assault"]["tactical_assault_3"][0] = "predator_missile";
    level._id_3CFA["assault"]["tactical_assault_3"][1] = "guard_dog";
    level._id_3CFA["assault"]["tactical_assault_3"][2] = "ims";
    level._id_3CFA["assault"]["tactical_assault_4"][0] = "sentry";
    level._id_3CFA["assault"]["tactical_assault_4"][1] = "lasedStrike";
    level._id_3CFA["assault"]["tactical_assault_4"][2] = "precision_airstrike";
    level._id_3CFA["assault"]["tactical_assault_5"][0] = "agent";
    level._id_3CFA["assault"]["tactical_assault_5"][1] = "helicopter";
    level._id_3CFA["assault"]["tactical_assault_5"][2] = "heli_sniper";
    level._id_3CFA["assault"]["tactical_assault_6"][0] = "airdrop_juggernaut_maniac";
    level._id_3CFA["assault"]["tactical_assault_6"][1] = "stealth_airstrike";
    level._id_3CFA["assault"]["tactical_assault_6"][2] = "littlebird_support";
    level._id_3CFA["assault"]["tactical_assault_7"][0] = "airdrop_juggernaut";
    level._id_3CFA["assault"]["tactical_assault_7"][1] = "remote_mortar";
    level._id_3CFA["assault"]["tactical_assault_7"][2] = "remote_tank";
    level._id_3CFA["assault"]["tactical_assault_8"][0] = "ac130";
    level._id_3CFA["assault"]["tactical_assault_8"][1] = "helicopter_flares";
    level._id_3CFA["assault"]["tactical_assault_8"][2] = "none";
}

_id_3F94( var_0, var_1, var_2 )
{
    var_3 = _id_38EB( level._id_3CFA[self._id_3C28][var_0], var_1, var_2 );
    return var_3;
}

_id_38EB( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self notify( "showTacticalSelections" );
    var_3 = var_0[0];
    var_4 = var_0[1];
    var_5 = var_0[2];
    level thread _id_4418( self );
    self._id_38DF = 1;
    self _meth_8150( "dpad_up", "+actionslot 1" );
    self _meth_8150( "dpad_down", "+actionslot 2" );
    self _meth_8150( "dpad_left", "+actionslot 3" );
    self _meth_8150( "dpad_right", "+actionslot 4" );
    _id_0454::_id_0563( 3, "" );
    var_6 = _func_00BE( "mp/killstreakTable.csv", 1, var_3 );
    var_7 = _func_00BE( "mp/killstreakTable.csv", 1, var_4 );
    var_8 = _func_00BE( "mp/killstreakTable.csv", 1, var_5 );
    self _meth_8132( "ui_killstreak_show_selections_icon_1", var_6 );
    self _meth_8132( "ui_killstreak_show_selections_icon_2", var_7 );
    self _meth_8132( "ui_killstreak_show_selections_icon_3", var_8 );
    self _meth_8132( "ui_killstreak_show_selections", 1 );
    var_9 = [ "dpad_up", "dpad_left", "dpad_down", "dpad_right", "death", "showTacticalSelections", "game_ended" ];

    for (;;)
    {
        var_10 = _id_0362::_id_4362( var_9 );

        if ( var_10 == "dpad_up" && var_3 == "none" )
            continue;

        if ( var_10 == "dpad_left" && var_4 == "none" )
            continue;

        if ( var_10 == "dpad_down" && var_5 == "none" )
            continue;

        break;
    }

    switch ( var_10 )
    {
        case "dpad_left":
        case "dpad_down":
        case "dpad_up":
            if ( !_id_0454::_id_41B7() )
                return 0;

            break;
    }

    switch ( var_10 )
    {
        case "dpad_up":
            _id_0DA1( var_3 );
            break;
        case "dpad_left":
            _id_0DA1( var_4 );
            break;
        case "dpad_down":
            _id_0DA1( var_5 );
            break;
        case "dpad_right":
            self _meth_812A( "detpack_trigger" );
            break;
        default:
            break;
    }

    self _meth_8132( "ui_killstreak_show_selections", 0 );
    wait 0.5;

    if ( var_10 != "showTacticalSelections" )
    {
        self._id_38DF = 0;
        _id_0454::_id_0563( 3, "altMode" );
    }

    if ( var_10 == "death" || var_10 == "dpad_right" )
        return 0;

    return 1;
}

_id_0DA1( var_0 )
{
    if ( self._id_252C == 0 )
        self._id_01BC["killstreaks"][self._id_01BC["killstreaks"][0]._id_2A96] = undefined;
    else
        self._id_01BC["killstreaks"][self._id_252C]._id_0A12 = 0;

    _id_04B6::_id_1E9F( var_0 );
    var_1 = _id_0454::_id_1D18( var_0 );

    while ( _id_0454::_id_23B4() )
        wait 0.05;

    self _meth_80F7( var_1 );
}

_id_4418( var_0 )
{
    var_0 endon( "disconnect" );
    level notify( "watchGameEnded" );
    level endon( "watchGameEnded" );
    self waittill( "game_ended" );

    if ( _func_0012( var_0 ) )
        var_0 notify( "game_ended" );
}

_id_444A()
{
    self notify( "watchTacticalKillstreakUse" );
    self endon( "watchTacticalKillstreakUse" );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self _meth_8150( "dpad_right", "+actionslot 4" );

    for (;;)
    {
        self waittill( "dpad_right" );

        if ( !_func_0012( self._id_252C ) )
            return;

        if ( _id_0454::_id_246D() )
            continue;

        var_0 = self._id_01BC["killstreaks"];
        var_1 = var_0[self._id_252C]._id_3C23;
        var_2 = var_0[self._id_252C]._id_266D;
        var_3 = var_0[self._id_252C]._id_164B;
        var_4 = var_0[self._id_252C]._id_0A25;
        var_5 = var_0[self._id_252C]._id_24F1;
        var_6 = var_0[self._id_252C]._id_23DB;

        if ( !_id_0454::_id_245E( var_1 ) )
            continue;

        self _meth_812A( "detpack_trigger" );

        if ( self [[ level._id_252A[var_1] ]]( var_1, var_2, var_5 ) )
        {
            var_0 = self._id_01BC["killstreaks"];
            var_7 = 0;

            for ( var_8 = 0; var_8 < var_0.size; var_8++ )
            {
                if ( _func_0012( var_0[var_8]._id_3C23 ) && _id_0454::_id_245E( var_0[var_8]._id_3C23 ) )
                {
                    var_7 = 1;
                    break;
                }
            }

            if ( !var_7 )
                return;
        }
    }
}
