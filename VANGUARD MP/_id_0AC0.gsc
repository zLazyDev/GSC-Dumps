
_id_101DA()
{
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "onEnterVehicle", ::_id_101DC );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "onExitVehicle", ::_id_101DD );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "registerInstance", ::_id_101DE );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "deregisterInstance", ::_id_101D4 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "updateOwner", ::_id_101E6 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "registerSentient", ::_id_101DF );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "unregisterSentient", ::_id_101E4 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "isSentient", ::_id_101DB );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "takeRiotShield", ::_id_101E3 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "giveRiotShield", ::_id_101D6 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "updateRiotShield", ::_id_101E7 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "hideCashBag", ::_id_101D7 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "showCashBag", ::_id_101E0 );
    scripts\cp_mp\utility\script_utility::registersharedfunc( "vehicle_occupancy", "changedSeats", ::_id_101D3 );
    _id_0800::_id_C23B( "vehicle", [ "gesture", "killstreaks", "supers", "cp_munitions" ] );
    _id_0800::_id_C23B( "vehicle_passenger", [ "gesture", "supers", "cp_munitions" ] );
}

_id_101DC( var_0, var_1, var_2, var_3 )
{
    if ( level.gametype != "base" )
        var_2 scripts\mp\utility\_perk::giveperk( "specialty_ghost" );

    var_2 scripts\mp\utility\_perk::giveperk( "specialty_tracker_jammer" );
    var_4 = level.gametype == "br";

    if ( !var_4 || _id_09E3::_id_101BC( var_0, var_1 ) )
        var_2 _id_0800::_id_1596( "vehicle", 0 );
    else if ( var_4 )
        var_2 _id_0800::_id_1596( "vehicle_passenger", 0 );

    if ( getdvar( "#x3f59526763711edc4", "" ) == "dmz" )
        scripts\mp\gametypes\br_plunder.gsc::_id_B92B( var_2, 0, 1 );

    _id_101E3( var_2 );
    scripts\mp\_outofbounds::_id_5262( var_2 );

    if ( scripts\mp\_outofbounds::_id_8965( var_0, 1 ) )
        var_0 thread _id_0AC1::_id_10223( var_2 );

    if ( isdefined( var_2.team ) && isdefined( var_2._id_E496 ) && istrue( var_0._id_89D9 ) )
        thread _id_0819::_id_C1AD( var_2.team, var_2._id_E496 );

    _id_101E5( var_0 );
}

_id_101DD( var_0, var_1, var_2, var_3 )
{
    if ( !istrue( var_3._id_B695 ) )
    {
        if ( !istrue( var_3._id_B68D ) )
        {
            if ( level.gametype != "base" )
                var_2 scripts\mp\utility\_perk::_id_C4FD( "specialty_ghost" );

            var_2 scripts\mp\utility\_perk::_id_C4FD( "specialty_tracker_jammer" );
            var_4 = level.gametype == "br";

            if ( !var_4 || _id_09E3::_id_101BC( var_0, var_1 ) )
                var_2 _id_0800::_id_1596( "vehicle", 1 );
            else if ( var_4 )
                var_2 _id_0800::_id_1596( "vehicle_passenger", 1 );

            if ( getdvar( "#x3f59526763711edc4", "" ) == "dmz" )
                scripts\mp\gametypes\br_plunder.gsc::_id_B92B( var_2, 1, 1 );

            if ( scripts\mp\_outofbounds::_id_8965( var_0, 1 ) )
            {
                var_0 thread _id_0AC1::_id_10225( var_2 );
                var_2.oobvehicle = var_0;
            }

            scripts\mp\_outofbounds::_id_4AD5( var_2 );

            if ( isdefined( var_2.oobvehicle ) )
                var_2.oobvehicle = undefined;
        }

        _id_101D6( var_2, var_3._id_B68D, var_3._id_B707 );

        if ( isdefined( var_2.team ) && isdefined( var_2._id_E496 ) && istrue( var_0._id_89D9 ) )
            thread _id_0819::_id_C1AD( var_3.team, var_3._id_E496 );

        var_2 notify( "vehicle_exit" );
    }

    _id_101E5( var_0 );
}

_id_101D3( var_0, var_1, var_2, var_3 )
{
    var_4 = level.gametype == "br";

    if ( var_4 && isdefined( var_2 ) && isdefined( var_3 ) )
    {
        if ( _id_09E3::_id_101BC( var_1, var_2 ) )
        {
            var_0 _id_0800::_id_1596( "vehicle", 1 );
            var_0 _id_0800::_id_1596( "vehicle_passenger", 0 );
        }
        else if ( _id_09E3::_id_101BC( var_1, var_3 ) )
        {
            var_0 _id_0800::_id_1596( "vehicle_passenger", 1 );
            var_0 _id_0800::_id_1596( "vehicle", 0 );
        }
    }
}

_id_101E5( var_0 )
{
    if ( !isdefined( var_0._id_A924 ) )
        return;

    if ( !isdefined( var_0._id_9B86 ) )
        var_0._id_9B86 = 1;

    var_1 = var_0._id_9B86;
    var_2 = _id_09E3::_id_1018B( var_0 );
    var_0._id_9B86 = var_2.size > 0;

    if ( var_1 && !var_0._id_9B86 )
        var_0 _meth_86FE( "killstreak" );
    else if ( !var_1 && var_0._id_9B86 )
        var_0 _meth_86FD( "killstreak" );

    if ( var_0._id_9B86 )
    {
        if ( level._id_EF65 )
        {
            var_3 = [];

            foreach ( var_5 in var_2 )
            {
                if ( !scripts\engine\_utility::_id_1BA0( var_3, var_5.team ) )
                    var_3[var_3.size] = var_5.team;
            }

            var_0 _meth_8705( var_3 );
        }
        else
            var_0 _meth_8705( var_2 );
    }
}

_id_101DE( var_0 )
{

}

_id_101D4( var_0 )
{

}

_id_101D7( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_09E3::_id_101A2( var_0._id_1031E, var_1 );

    if ( istrue( var_4._id_DC8E ) )
        return;

    if ( isdefined( level._id_9891 ) && scripts\engine\_utility::_id_1BA0( level._id_9891, var_2 ) )
    {
        if ( isdefined( var_2._id_1D7D ) )
        {
            _func_021C( level._id_0BCC["vfx_br_cashLeaderBag"], var_2, "j_bag_left" );
            var_2 _meth_81A9( "j_bag_left", "accessory_money_bag_large_closed_player" );
        }
    }
}

_id_101E0( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_09E3::_id_101A2( var_0._id_1031E, var_1 );

    if ( istrue( var_4._id_DC8E ) )
        return;

    if ( isdefined( level._id_9891 ) && scripts\engine\_utility::_id_1BA0( level._id_9891, var_2 ) )
    {
        if ( isdefined( var_2._id_1D7D ) )
        {
            var_2 _meth_83C8( "j_bag_left", "accessory_money_bag_large_closed_player" );
            _func_019B( level._id_0BCC["vfx_br_cashLeaderBag"], var_2, "j_bag_left" );
        }
    }
}

_id_101E6( var_0 )
{
    _id_101E5( var_0 );
}

_id_101E3( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = var_0 _meth_8196();

    foreach ( var_8 in var_6 )
    {
        if ( _func_0373( var_8 ) )
            continue;

        if ( _id_080B::_id_8A09( var_8 ) )
        {
            var_3 = var_8;

            if ( _func_0372( var_3, var_0 _meth_8125() ) )
                var_4 = 1;

            continue;
        }

        if ( !isdefined( var_5 ) )
        {
            var_9 = var_8 _meth_8627();

            if ( var_9.inventorytype != "primary" )
                continue;

            var_5 = var_8;
        }
    }

    if ( isdefined( var_3 ) )
    {
        var_0 _id_09C3::_id_0D93( var_3 );
        var_0._id_C88C = var_3;
        var_0._id_C885 = var_4;

        if ( istrue( var_4 ) )
            _id_101E7( var_0, var_1, var_2 );

        var_0 scripts\mp\_class::_id_C88B( var_5 );
        var_0 notify( "modified_riot_shield" );
        var_0 endon( "modified_riot_shield" );
        var_0 childthread _id_09C3::_id_5ED6( var_5 );
    }
}

_id_101D6( var_0, var_1, var_2 )
{
    if ( isdefined( var_0._id_C88C ) )
    {
        if ( !istrue( var_1 ) && !istrue( var_2 ) )
        {
            var_0 _id_09C3::_id_0C14( var_0._id_C88C );
            var_0 scripts\mp\_class::_id_F432();

            if ( istrue( var_0._id_C885 ) )
            {
                var_0 notify( "modified_riot_shield" );
                var_0 endon( "modified_riot_shield" );
                var_0 childthread _id_09C3::_id_0D90( var_0._id_C88C );
            }
        }

        var_0._id_C88C = undefined;
        var_0._id_C885 = undefined;
        var_0 notify( "modified_riot_shield" );
    }
}

_id_101E7( var_0, var_1, var_2 )
{
    if ( isdefined( var_0._id_C88C ) && istrue( var_0._id_C885 ) )
    {
        if ( !isdefined( var_2 ) )
            return;

        if ( _id_09E3::_id_101BC( var_1, var_2 ) )
            return;

        if ( _id_09E3::_id_1025C( var_1, var_2 ) )
            return;

        var_3 = _id_09E3::_id_101A2( var_1._id_1031E, var_2 );

        if ( isdefined( var_3._id_F88B ) )
            return;

        var_0._id_C885 = undefined;
    }
}

_id_101DF( var_0 )
{
    var_1 = _id_09E3::_id_101A3( var_0._id_1031E );

    if ( !isdefined( var_1._id_048B ) )
        return;

    if ( level._id_EF65 )
    {
        var_2 = var_0.team;

        if ( isdefined( var_0.team ) && var_0.team == "neutral" )
            var_2 = undefined;

        if ( !isdefined( var_2 ) && isdefined( var_0.owner ) )
            var_2 = var_0.owner.team;

        if ( isdefined( var_2 ) )
        {
            if ( !isdefined( var_0._id_D0CD ) || var_0._id_D0CD != var_2 )
            {
                _id_101E4( var_0 );
                var_0 _id_0812::_id_C2B2( var_1._id_048B, var_2 );
                var_0._id_D0CD = var_2;
            }
        }
        else if ( isdefined( var_0._id_D0CD ) )
            _id_101E4( var_0 );
    }
}

_id_101E4( var_0 )
{
    var_0 notify( "remove_sentient" );
    var_0._id_D0CD = undefined;
}

_id_101DB( var_0 )
{
    return isdefined( var_0._id_D0CD );
}
