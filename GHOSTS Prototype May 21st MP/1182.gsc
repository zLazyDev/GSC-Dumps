
_id_21FD()
{
    level._id_0514["airdrop_crate_destroy"] = _func_007D( "fx/explosions/sentry_gun_explosion" );

    if ( level._id_01F0 == "mp_character_room" )
        return;

    _id_3679( "airdrop_crate" );
    _id_3679( "care_package" );
    level._id_252A["airdrop_assault"] = ::_id_3F4A;
    level._id_252A["airdrop_support"] = ::_id_3F4A;
    level._id_252A["airdrop_mega"] = ::_id_3F4A;
    level._id_252A["airdrop_predator_missile"] = ::_id_3F4A;
    level._id_252A["airdrop_sentry_minigun"] = ::_id_3F4A;
    level._id_252A["airdrop_juggernaut"] = ::_id_3F4A;
    level._id_252A["airdrop_juggernaut_recon"] = ::_id_3F4A;
    level._id_252A["airdrop_juggernaut_maniac"] = ::_id_3F4A;
    level._id_252A["airdrop_remote_tank"] = ::_id_3F4A;
    level._id_2B7F = 0;
    level._id_26B2 = [];
    level._id_1098 = [];
    level._id_108C = [];
    var_0 = "com_plasticcase_friendly";
    var_1 = "com_plasticcase_enemy";
    var_2 = "mp_juggernaut_carepackage";
    _id_067A( "airdrop_assault", "uplink", 25, ::_id_2528, var_0, var_1, &"KILLSTREAKS_UPLINK_PICKUP" );
    _id_067A( "airdrop_assault", "ims", 25, ::_id_2528, var_0, var_1, &"KILLSTREAKS_IMS_PICKUP" );
    _id_067A( "airdrop_assault", "drone_hive", 20, ::_id_2528, var_0, var_1, &"KILLSTREAKS_DRONE_HIVE_PICKUP" );
    _id_067A( "airdrop_assault", "guard_dog", 20, ::_id_2528, var_0, var_1, &"KILLSTREAKS_GUARD_DOG_PICKUP" );
    _id_067A( "airdrop_assault", "ball_drone_backup", 4, ::_id_2528, var_0, var_1, &"KILLSTREAKS_BALL_DRONE_BACKUP_PICKUP" );
    _id_067A( "airdrop_assault", "vanguard", 4, ::_id_2528, var_0, var_1, &"KILLSTREAKS_VANGUARD_PICKUP" );
    _id_067A( "airdrop_assault", "agent", 4, ::_id_2528, var_0, var_1, &"KILLSTREAKS_AGENT_PICKUP" );
    _id_067A( "airdrop_assault", "airdrop_juggernaut_maniac", 3, ::_id_24C0, var_2, var_2, &"KILLSTREAKS_JUGGERNAUT_PICKUP" );
    _id_067A( "airdrop_assault", "remote_tank", 3, ::_id_2528, var_0, var_1, &"KILLSTREAKS_REMOTE_TANK_PICKUP" );
    _id_067A( "airdrop_assault", "helicopter_flares", 2, ::_id_2528, var_0, var_1, &"KILLSTREAKS_HELICOPTER_FLARES_PICKUP" );
    _id_067A( "airdrop_assault", "ac130", 2, ::_id_2528, var_0, var_1, &"KILLSTREAKS_AC130_PICKUP" );
    _id_067A( "airdrop_assault", "airdrop_juggernaut", 2, ::_id_24C0, var_2, var_2, &"KILLSTREAKS_JUGGERNAUT_PICKUP" );
    _id_067A( "airdrop_assault", "heli_pilot", 1, ::_id_2528, var_0, var_1, &"KILLSTREAKS_HELI_PILOT_PICKUP" );
    _id_067A( "airdrop_assault", "odin_assault", 1, ::_id_2528, var_0, var_1, &"KILLSTREAKS_ODIN_ASSAULT_PICKUP" );
    _id_067A( "airdrop_support", "uplink", 25, ::_id_2528, var_0, var_1, &"KILLSTREAKS_UPLINK_PICKUP" );
    _id_067A( "airdrop_support", "deployable_vest", 25, ::_id_2528, var_0, var_1, &"KILLSTREAKS_DEPLOYABLE_VEST_PICKUP" );
    _id_067A( "airdrop_support", "placeable_barrier", 20, ::_id_2528, var_0, var_1, &"KILLSTREAKS_PLACEABLE_COVER_PICKUP" );
    _id_067A( "airdrop_support", "gas_airstrike", 15, ::_id_2528, var_0, var_1, &"KILLSTREAKS_GAS_AIRSTRIKE_PICKUP" );
    _id_067A( "airdrop_support", "deployable_juicebox", 15, ::_id_2528, var_0, var_1, &"KILLSTREAKS_DEPLOYABLE_JUICEBOX_PICKUP" );
    _id_067A( "airdrop_support", "jammer", 8, ::_id_2528, var_0, var_1, &"KILLSTREAKS_JAMMER_PICKUP" );
    _id_067A( "airdrop_support", "air_superiority", 8, ::_id_2528, var_0, var_1, &"KILLSTREAKS_AIR_SUPERIORITY_PICKUP" );
    _id_067A( "airdrop_support", "ball_drone_radar", 8, ::_id_2528, var_0, var_1, &"KILLSTREAKS_BALL_DRONE_RADAR_PICKUP" );
    _id_067A( "airdrop_support", "aa_launcher", 8, ::_id_2528, var_0, var_1, &"KILLSTREAKS_AA_LAUNCHER_PICKUP" );
    _id_067A( "airdrop_support", "recon_agent", 4, ::_id_2528, var_0, var_1, &"KILLSTREAKS_RECON_AGENT_PICKUP" );
    _id_067A( "airdrop_support", "odin_support", 1, ::_id_2528, var_0, var_1, &"KILLSTREAKS_ODIN_SUPPORT_PICKUP" );
    _id_067A( "airdrop_grnd", "uav", 25, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "counter_uav", 25, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "deployable_vest", 21, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "sentry", 21, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "remote_mg_turret", 17, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "ims", 17, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "directional_uav", 13, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "predator_missile", 13, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "precision_airstrike", 9, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "stealth_airstrike", 9, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "helicopter", 9, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "remote_tank", 7, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "sam_turret", 7, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "littlebird_support", 4, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "littlebird_flock", 2, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "helicopter_flares", 2, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "remote_mortar", 2, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "ac130", 2, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_grnd", "emp", 1, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_mugger", "airdrop_jackpot", 1, ::_id_2A28 );
    _id_067A( "airdrop_sentry_minigun", "sentry", 100, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_juggernaut", "airdrop_juggernaut", 100, ::_id_24C0, var_2, var_2, &"KILLSTREAKS_JUGGERNAUT_PICKUP" );
    _id_067A( "airdrop_juggernaut_recon", "airdrop_juggernaut_recon", 100, ::_id_24C0, var_2, var_2, &"KILLSTREAKS_JUGGERNAUT_PICKUP" );
    _id_067A( "airdrop_juggernaut_maniac", "airdrop_juggernaut_maniac", 100, ::_id_24C0, var_2, var_2, &"KILLSTREAKS_JUGGERNAUT_PICKUP" );
    _id_067A( "littlebird_support", "littlebird_support", 100, ::_id_2528, var_0, var_1, "TEMP NEEDS HINT" );
    _id_067A( "airdrop_remote_tank", "remote_tank", 100, ::_id_2528, var_0, var_1, &"KILLSTREAKS_REMOTE_TANK_PICKUP" );

    if ( _func_0012( level.definechestweapons ) )
    {
        var_3 = [];
        var_3 = [[ level.definechestweapons ]]();
        var_4 = var_3;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];
            _id_067A( "airdrop_sotf", var_5._id_2168, var_5._id_449C, ::sotfcratethink, var_0, var_0, &"KILLSTREAKS_WEAPON_PICKUP" );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_7 = level._id_1098;

    for ( var_14 = _func_00B7( var_7 ); _func_0012( var_14 ); var_14 = _func_00B8( var_7, var_14 ) )
    {
        var_8 = var_7[var_14];
        var_9 = var_8;

        for ( var_13 = _func_00B7( var_9 ); _func_0012( var_13 ); var_13 = _func_00B8( var_9, var_13 ) )
        {
            var_10 = var_9[var_13];
            var_11 = var_10._id_1619;

            if ( !_func_0012( level._id_108C[var_11] ) )
                level._id_108C[var_11] = 0;

            var_12 = var_10._id_029D;

            if ( !level._id_1098[var_11][var_12]._id_449C )
                continue;

            level._id_108C[var_11] += level._id_1098[var_11][var_12]._id_449C;
            level._id_1098[var_11][var_12]._id_449C = level._id_108C[var_11];
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
}

_id_3679( var_0 )
{
    var_1 = _func_00E0( var_0, "targetname" );

    if ( !_func_0012( var_1 ) || var_1.size == 0 )
        return;

    level._id_0749 = _func_00DF( var_1[0]._id_0275, "targetname" );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_3 _id_1322();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_067A( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !_func_0012( var_4 ) )
        var_4 = "com_plasticcase_friendly";

    if ( !_func_0012( var_5 ) )
        var_5 = "com_plasticcase_enemy";

    level._id_1098[var_0][var_1] = _func_00E3();
    level._id_1098[var_0][var_1]._id_1619 = var_0;
    level._id_1098[var_0][var_1]._id_029D = var_1;
    level._id_1098[var_0][var_1]._id_449C = var_2;
    level._id_1098[var_0][var_1]._id_1A56 = var_3;
    level._id_1098[var_0][var_1]._id_2924 = var_4;
    level._id_1098[var_0][var_1]._id_2923 = var_5;

    if ( _func_0012( var_6 ) )
        game["strings"][var_1 + "_hint"] = var_6;
}

_id_1DB5( var_0 )
{
    var_1 = _func_003B( level._id_108C[var_0] );
    var_2 = undefined;
    var_3 = level._id_1098[var_0];

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = var_4._id_029D;

        if ( !level._id_1098[var_0][var_5]._id_449C )
            continue;

        var_2 = var_5;

        if ( level._id_1098[var_0][var_5]._id_449C > var_1 )
            break;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_1C8A( var_0 )
{
    switch ( var_0 )
    {
        case "airdrop_mugger":
            return "airdrop_jackpot";
        case "airdrop_sentry_minigun":
            return "sentry";
        case "airdrop_predator_missile":
            return "predator_missile";
        case "airdrop_juggernaut":
            return "airdrop_juggernaut";
        case "airdrop_juggernaut_def":
            return "airdrop_juggernaut_def";
        case "airdrop_juggernaut_gl":
            return "airdrop_juggernaut_gl";
        case "airdrop_juggernaut_recon":
            return "airdrop_juggernaut_recon";
        case "airdrop_juggernaut_maniac":
            return "airdrop_juggernaut_maniac";
        case "airdrop_remote_tank":
            return "remote_tank";
        case "airdrop_lase":
            return "lasedStrike";
        case "airdrop_grnd_mega":
        case "airdrop_escort":
        case "airdrop_sotf":
        case "airdrop_grnd":
        case "airdrop_mega":
        case "airdrop_support":
        case "airdrop_assault":
        default:
            return _id_1DB5( var_0 );
    }
}

_id_3F4A( var_0, var_1 )
{
    var_2 = var_1;
    var_3 = undefined;

    if ( !_func_0012( var_2 ) )
        var_2 = "airdrop_assault";

    var_4 = 1;

    if ( ( level._id_26B2.size >= 4 || level._id_1889 >= 4 ) && var_2 != "airdrop_mega" && !_func_006C( _func_006F( var_2 ), "juggernaut" ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_4 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }
    else if ( var_2 == "airdrop_lase" && _func_0012( level._id_2552 ) && level._id_2552 )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    if ( var_2 != "airdrop_mega" && !_func_006C( _func_006F( var_2 ), "juggernaut" ) )
        thread _id_4405();

    if ( !_func_006C( var_2, "juggernaut" ) )
        _id_0454::_id_21DB();

    var_3 = _id_0AE6( var_0, var_2 );

    if ( !_func_0012( var_3 ) || !var_3 )
    {
        self notify( "markerDetermined" );
        _id_0454::_id_12B3();
        return 0;
    }

    if ( var_2 == "airdrop_mega" )
        thread _id_0454::_id_3D8C( "used_airdrop_mega", self );

    self notify( "markerDetermined" );
    _id_044A::_id_26FD( var_2, self._id_01A8 );
    return 1;
}

_id_4405()
{
    self endon( "markerDetermined" );
    self waittill( "disconnect" );
    return;
}

_id_0AE6( var_0, var_1 )
{
    self notify( "beginAirdropViaMarker" );
    self endon( "beginAirdropViaMarker" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self._id_3DDE = undefined;
    self._id_3DDF = undefined;
    thread _id_43F5( var_0, var_1 );
    thread _id_43F4( var_0, var_1 );
    thread _id_43F3( var_0, var_1 );
    var_2 = _id_0362::_id_4364( "notAirDropWeapon", "markerDetermined" );

    if ( _func_0012( var_2 ) && var_2 == "markerDetermined" )
        return 1;
    else if ( !_func_0012( var_2 ) && _func_0012( self._id_3DDE ) )
        return 1;

    return 0;
}

_id_43F5( var_0, var_1 )
{
    level endon( "game_ended" );
    self notify( "watchAirDropWeaponChange" );
    self endon( "watchAirDropWeaponChange" );
    self endon( "disconnect" );
    self endon( "markerDetermined" );

    while ( _id_0454::_id_23B4() )
        wait 0.05;

    var_2 = self _meth_80F3();

    if ( _id_2390( var_2 ) )
        var_3 = var_2;
    else
        var_3 = undefined;

    while ( _id_2390( var_2 ) )
    {
        self waittill( "weapon_change", var_2 );

        if ( _id_2390( var_2 ) )
            var_3 = var_2;
    }

    if ( _func_0012( self._id_3DDE ) )
    {
        var_4 = _id_0454::_id_1D18( self._id_01BC["killstreaks"][self._id_3DDF]._id_3C23 );
        self _meth_80F1( var_4 );
        self notify( "markerDetermined" );
    }
    else
        self notify( "notAirDropWeapon" );
}

_id_43F4( var_0, var_1 )
{
    level endon( "game_ended" );
    self notify( "watchAirDropMarkerUsage" );
    self endon( "watchAirDropMarkerUsage" );
    self endon( "disconnect" );
    self endon( "markerDetermined" );

    for (;;)
    {
        self waittill( "grenade_pullback", var_2 );

        if ( !_id_2390( var_2 ) )
            continue;

        _id_0362::_id_0510();
        _id_0AE5();
    }
}

_id_43F3( var_0, var_1 )
{
    level endon( "game_ended" );
    self notify( "watchAirDropMarker" );
    self endon( "watchAirDropMarker" );
    self endon( "disconnect" );
    self endon( "markerDetermined" );

    for (;;)
    {
        self waittill( "grenade_fire", var_2, var_3 );

        if ( !_id_2390( var_3 ) )
            continue;

        self._id_3DDE = 1;
        self._id_3DDF = self._id_252C;
        var_2 thread _id_074A();
        var_2._id_01AB = self;
        var_2._id_4486 = var_3;
        var_2 thread _id_074B( var_1 );
    }
}

_id_0AE5()
{
    level endon( "game_ended" );
    self notify( "beginAirDropMarkerTracking" );
    self endon( "beginAirDropMarkerTracking" );
    self endon( "death" );
    self endon( "disconnect" );
    _id_0362::_id_435E( "grenade_fire", "weapon_change" );
    _id_0362::_id_0517();
}

_id_074B( var_0, var_1 )
{
    level endon( "game_ended" );
    self notify( "airDropMarkerActivate" );
    self endon( "airDropMarkerActivate" );
    self waittill( "explode", var_2 );
    var_3 = self._id_01AB;

    if ( !_func_0012( var_3 ) )
        return;

    if ( var_3 _id_0454::iskillstreakdenied() )
        return;

    if ( _func_006C( _func_006F( var_0 ), "escort_airdrop" ) && _func_0012( level._id_0ECD ) )
        return;

    wait 0.05;

    if ( _func_006C( _func_006F( var_0 ), "juggernaut" ) )
        level _id_14A6( var_3, var_2, _func_003C( 360 ), var_0 );
    else if ( _func_006C( _func_006F( var_0 ), "escort_airdrop" ) )
        var_3 _id_04AC::_id_18F3( var_1, var_2, _func_003C( 360 ), "escort_airdrop" );
    else
        level _id_14CA( var_3, var_2, _func_003C( 360 ), var_0 );
}

_id_227E()
{
    self._id_2334 = 0;
    self _meth_82E8();

    if ( _func_0012( self._id_0275 ) )
    {
        self._id_0F89 = _func_00DF( self._id_0275, "targetname" );
        self._id_0F89 _meth_8176();
    }
    else
        self._id_0F89 = undefined;
}

_id_132C( var_0 )
{
    wait 0.25;
    self _meth_800F( var_0, "tag_origin", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 waittill( "death" );
    self _meth_802B();
}

_id_1096()
{
    self endon( "death" );
    self _meth_82E8();
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( var_1._id_0278 != "spectator" )
            self _meth_8328( var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level waittill( "joined_team" );
        self _meth_82E8();
        var_3 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_3 ); _func_0012( var_4 ); var_4 = _func_00B8( var_3, var_4 ) )
        {
            var_1 = var_3[var_4];

            if ( var_1._id_0278 != "spectator" )
                self _meth_8328( var_1 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_108F( var_0 )
{
    self endon( "death" );
    self _meth_82E8();
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_0278 == var_0 )
            self _meth_8328( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level waittill( "joined_team" );
        self _meth_82E8();
        var_4 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
        {
            var_2 = var_4[var_5];

            if ( var_2._id_0278 == var_0 )
                self _meth_8328( var_2 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_108D( var_0 )
{
    self endon( "death" );
    self _meth_82E8();
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_0278 != var_0 )
            self _meth_8328( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level waittill( "joined_team" );
        self _meth_82E8();
        var_4 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
        {
            var_2 = var_4[var_5];

            if ( var_2._id_0278 != var_0 )
                self _meth_8328( var_2 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_108E( var_0, var_1 )
{
    self endon( "death" );
    self _meth_82E8();
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_1 && _func_0012( var_0 ) && var_3 != var_0 )
            continue;

        if ( !var_1 && _func_0012( var_0 ) && var_3 == var_0 )
            continue;

        self _meth_8328( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level waittill( "joined_team" );
        self _meth_82E8();
        var_5 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];

            if ( var_1 && _func_0012( var_0 ) && var_3 != var_0 )
                continue;

            if ( !var_1 && _func_0012( var_0 ) && var_3 == var_0 )
                continue;

            self _meth_8328( var_3 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_109B( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        _id_37A4( var_0 );
        level waittill( "joined_team" );
    }
}

_id_109C( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        _id_37A3( var_0 );
        level waittill( "joined_team" );
    }
}

_id_1099()
{
    if ( !_func_006C( self._id_1097, "juggernaut" ) )
        return;

    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "juggernaut_equipped", var_0 );
        self _meth_832A( var_0 );
        thread _id_109A( var_0 );
    }
}

_id_109A( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_0 waittill( "death" );
    self _meth_8329( var_0 );
}

_id_10E3( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_002D( "script_model", var_3 );
    var_4._id_1194 = 0;
    var_4._id_4180 = 0;
    var_4._id_4172 = 0;
    var_4._id_0278 = self._id_0278;

    if ( _func_0012( var_0 ) )
        var_4._id_01AB = var_0;
    else
        var_4._id_01AB = undefined;

    var_4._id_1097 = var_2;
    var_4._id_1619 = var_1;
    var_4._id_0277 = "care_package";

    if ( var_2 == "airdrop_jackpot" )
    {
        var_4 _meth_802C( level._id_1098[var_1][var_2]._id_2924 );
        var_4._id_1A4B = _func_002D( "script_model", var_3 );
        var_4._id_1A4B _meth_802C( level._id_1098[var_1][var_2]._id_2924 );
        var_4._id_1A4B thread _id_132C( var_4 );
    }
    else
    {
        var_4 _meth_802C( _id_0495::_id_1E1A( var_4._id_0278 ) );
        var_4 thread _id_1096();
        var_4._id_1A4B = _func_002D( "script_model", var_3 );
        var_4._id_1A4B _meth_802C( level._id_1098[var_1][var_2]._id_2924 );
        var_4._id_173F = _func_002D( "script_model", var_3 );
        var_4._id_173F _meth_802C( level._id_1098[var_1][var_2]._id_2923 );
        var_4._id_1A4B thread _id_132C( var_4 );

        if ( level._id_3D7E )
            var_4._id_1A4B thread _id_108F( var_4._id_0278 );
        else
            var_4._id_1A4B thread _id_108E( var_0, 1 );

        var_4._id_173F thread _id_132C( var_4 );

        if ( level._id_2A31 )
            var_4._id_173F thread _id_108D( var_4._id_0278 );
        else if ( level._id_3D7E )
            var_4._id_173F thread _id_108F( level._id_2CB8[var_4._id_0278] );
        else
            var_4._id_173F thread _id_108E( var_0, 0 );
    }

    var_4._id_2334 = 0;
    var_4 _meth_817C( level._id_0749 );
    var_4 thread _id_0362::_id_176E( 1.0 );
    var_4._id_250A = _func_002D( "script_model", var_4._id_01A8 + ( 0, 0, 300 ) );
    var_4._id_250A _meth_833C( "explosive" );
    var_4._id_250A _meth_800F( var_4 );
    level._id_2B7F++;
    var_4 thread _id_1609();
    return var_4;
}

_id_1609()
{
    level endon( "game_ended" );
    self waittill( "death" );
    level._id_2B7F--;
}

_id_1095( var_0, var_1, var_2 )
{
    self _meth_803D( "HINT_NOICON" );
    self _meth_803E( var_0 );
    self _meth_803B();
    self._id_2920 = var_1;

    if ( level._id_2A31 )
    {
        for ( var_3 = 0; var_3 < level._id_3D88.size; var_3++ )
        {
            var_4 = _id_0477::_id_1D54();
            _func_00CD( var_4, "invisible", ( 0, 0, 0 ) );
            _func_00D1( var_4, self._id_01A8 );
            _func_00CF( var_4, "active" );

            if ( level._id_3D88[var_3] == self._id_0278 )
            {
                var_5 = "compass_objpoint_ammo_friendly";
                _func_00D4( var_4, level._id_3D88[var_3] );
                _func_00D0( var_4, "compass_objpoint_ammo_friendly" );
                self._id_2BA3 = var_4;
                continue;
            }

            _func_00D4( var_4, level._id_3D88[var_3] );
            _func_00D0( var_4, "compass_objpoint_ammo_enemy" );
            self._id_2BA2[level._id_3D88[var_3]] = var_4;
        }
    }
    else
    {
        if ( level._id_3D7E || _func_0012( self._id_01AB ) )
        {
            var_4 = _id_0477::_id_1D54();
            _func_00CD( var_4, "invisible", ( 0, 0, 0 ) );
            _func_00D1( var_4, self._id_01A8 );
            _func_00CF( var_4, "active" );
            var_5 = "compass_objpoint_ammo_friendly";
            _func_00D0( var_4, var_5 );

            if ( !level._id_3D7E && _func_0012( self._id_01AB ) )
                _func_00D6( var_4, self._id_01AB _meth_807B() );
            else
                _func_00D4( var_4, self._id_0278 );

            self._id_2BA3 = var_4;
        }

        var_4 = _id_0477::_id_1D54();
        _func_00CD( var_4, "invisible", ( 0, 0, 0 ) );
        _func_00D1( var_4, self._id_01A8 );
        _func_00CF( var_4, "active" );

        if ( _func_0012( level.iconvisall ) )
            _func_00D0( var_4, "compass_objpoint_ammo_friendly" );
        else
            _func_00D0( var_4, "compass_objpoint_ammo_enemy" );

        if ( !level._id_3D7E && _func_0012( self._id_01AB ) )
            _func_00D7( var_4, self._id_01AB _meth_807B() );
        else
            _func_00D4( var_4, level._id_2CB8[self._id_0278] );

        self._id_2BA2 = var_4;
    }

    thread _id_109B();

    if ( _func_006C( self._id_1097, "juggernaut" ) )
    {
        var_6 = level._id_2EEE;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( var_7 _id_0454::_id_23F6() )
                thread _id_109A( var_7 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( level._id_3D7E )
        _id_0440::_id_36CD( self._id_0278, var_2, ( 0, 0, 24 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
    else if ( _func_0012( self._id_01AB ) )
        _id_0440::_id_36CD( self._id_01AB, var_2, ( 0, 0, 24 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );

    if ( var_2 != "none" )
    {
        if ( level._id_3D7E )
            _id_0440::_id_36CD( self._id_0278, var_2, ( 0, 0, 24 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
        else if ( _func_0012( self._id_01AB ) )
            _id_0440::_id_36CD( self._id_01AB, var_2, ( 0, 0, 24 ), 14, 14, undefined, undefined, undefined, undefined, undefined, 0 );
    }

    if ( _func_0012( level.iconvisall ) )
        [[ level.iconvisall ]]( self, var_2 );

    thread _id_1099();
}

_id_37A4( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_006C( self._id_1097, "juggernaut" ) && var_2 _id_0454::_id_23F6() )
        {
            self _meth_832A( var_2 );
            continue;
        }

        if ( _func_006C( self._id_1097, "lased" ) && _func_0012( var_2._id_1FED ) && var_2._id_1FED )
        {
            self _meth_832A( var_2 );
            continue;
        }

        if ( !_func_0012( var_0 ) || var_0 == var_2._id_0278 )
        {
            self _meth_8329( var_2 );
            continue;
        }

        self _meth_832A( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_37A3( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_006C( self._id_1097, "juggernaut" ) && var_2 _id_0454::_id_23F6() )
        {
            self _meth_832A( var_2 );
            continue;
        }

        if ( !_func_0012( var_0 ) || var_0 != var_2._id_0278 )
        {
            self _meth_8329( var_2 );
            continue;
        }

        self _meth_832A( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_1615( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = [];
    self._id_01AB endon( "disconnect" );

    if ( !_func_0012( var_4 ) )
    {
        if ( _func_0012( var_7 ) )
        {
            var_10 = undefined;
            var_11 = undefined;

            for ( var_12 = 0; var_12 < 100; var_12++ )
            {
                var_11 = _id_1C8A( var_1 );
                var_10 = 0;

                for ( var_13 = 0; var_13 < var_7.size; var_13++ )
                {
                    if ( var_11 == var_7[var_13] )
                    {
                        var_10 = 1;
                        break;
                    }
                }

                if ( var_10 == 0 )
                    break;
            }

            if ( var_10 == 1 )
                var_11 = _id_1C8A( var_1 );
        }
        else
            var_11 = _id_1C8A( var_1 );
    }
    else
        var_11 = var_4;

    if ( !_func_0012( var_6 ) )
        var_6 = ( _func_003B( 50 ), _func_003B( 50 ), _func_003B( 50 ) );

    var_9 = _id_10E3( self._id_01AB, var_1, var_11, var_5 );

    switch ( var_1 )
    {
        case "nuke_drop":
        case "airdrop_mega":
        case "airdrop_juggernaut_maniac":
        case "airdrop_juggernaut_recon":
        case "airdrop_juggernaut":
            var_9 _meth_800F( self, "tag_ground", ( 64, 32, -128 ), ( 0, 0, 0 ) );
            break;
        case "airdrop_osprey_gunner":
        case "airdrop_escort":
            var_9 _meth_800F( self, var_8, ( 0, 0, 0 ), ( 0, 0, 0 ) );
            break;
        default:
            var_9 _meth_800F( self, "tag_ground", ( 32, 0, 5 ), ( 0, 0, 0 ) );
            break;
    }

    var_9._id_002F = ( 0, 0, 0 );
    var_9 _meth_82E7();
    var_14 = self._id_02AE;
    thread _id_4329( var_9, var_6, var_1, var_11 );
    var_9._id_1612 = 1;
    return var_11;
}

_id_251B()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "player_pushed", var_0, var_1 );

        if ( _func_00F1( var_0 ) || _func_01E9( var_0 ) )
        {
            if ( var_1[2] < -20 )
                var_0 _meth_82E5( 1000, var_0._id_01A8 );
        }

        wait 0.05;
    }
}

_id_251C()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "unresolved_collision", var_0 );

        if ( _func_00F1( var_0 ) || _func_01E9( var_0 ) )
            var_0 _meth_82E5( 1000, var_0._id_01A8 );

        wait 0.05;
    }
}

_id_0745()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = _id_044E::_id_348D( 0 );
    _id_1322();
}

_id_4329( var_0, var_1, var_2, var_3 )
{
    self waittill( "drop_crate" );
    var_0 _meth_8011();
    var_0 _meth_817A( ( 0, 0, 0 ), var_1 );
    var_0 thread _id_2D89( var_2, var_3 );
    var_0 thread _id_251C();
    var_0 thread _id_251B();

    if ( _func_0012( var_0._id_250A ) )
    {
        var_0._id_250A _meth_8011();
        var_4 = _func_0030( var_0._id_01A8, var_0._id_01A8 + ( 0, 0, -10000 ), 0, var_0 );
        var_5 = _func_0055( var_0._id_01A8, var_4["position"] );
        var_6 = var_5 / 800;
        var_0._id_250A _meth_8165( var_4["position"] + ( 0, 0, 300 ), var_6 );
    }
}

_id_2D89( var_0, var_1 )
{
    self waittill( "physics_finished" );
    self._id_1612 = 0;
    self thread [[ level._id_1098[var_0][var_1]._id_1A56 ]]( var_0 );
    level thread _id_1616( self, self._id_01AB, var_1 );
    thread _id_0745();
    var_2 = _func_00E0( "trigger_hurt", "classname" );
    var_3 = var_2;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( self._id_1A4B _meth_8024( var_4 ) )
        {
            _id_1322();
            return;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( _func_0012( self._id_01AB ) && _func_0047( self._id_01A8[2] - self._id_01AB._id_01A8[2] ) > 3000 )
        _id_1322();
}

_id_1616( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );

    if ( var_0._id_1619 == "nuke_drop" )
        return;

    var_3 = 90.0;

    if ( var_2 == "supply" )
        var_3 = 20.0;

    _id_047D::_id_4349( var_3 );

    while ( var_0._id_1194 != 0 )
        wait 1;

    var_0 _id_1322();
}

_id_1D8B( var_0, var_1 )
{
    var_2 = 100;
    var_3 = 15000;
    var_4 = ( 0, var_1, 0 );
    var_5 = var_0 + _func_0066( var_4 ) * ( -1 * var_3 );
    var_5 += ( ( _func_003C( 2 ) - 1 ) * var_2, ( _func_003C( 2 ) - 1 ) * var_2, 0 );
    return var_5;
}

_id_1D89( var_0, var_1 )
{
    var_2 = 150;
    var_3 = 15000;
    var_4 = ( 0, var_1, 0 );
    var_5 = var_0 + _func_0066( var_4 + ( 0, 90, 0 ) ) * var_3;
    var_5 += ( ( _func_003C( 2 ) - 1 ) * var_2, ( _func_003C( 2 ) - 1 ) * var_2, 0 );
    return var_5;
}

_id_1CC8( var_0 )
{
    var_1 = 850;
    var_2 = _func_00DF( "airstrikeheight", "targetname" );

    if ( !_func_0012( var_2 ) )
    {
        if ( _func_0012( level._id_075D ) )
        {
            if ( level._id_075D > 2 )
            {
                var_1 = 1500;
                return var_1 * level._id_075D;
            }

            return var_1 * level._id_075D + 256 + var_0[2];
        }
        else
            return var_1 + var_0[2];
    }
    else
        return var_2._id_01A8[2];
}

_id_14CA( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_6 = _id_1CC8( var_1 );

    if ( _func_0012( var_4 ) )
        var_6 += var_4;

    var_7 = level._id_26B2;

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];

        if ( _func_0012( var_8._id_1619 ) )
            var_6 += 128;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_10 = var_1 * ( 1, 1, 0 ) + ( 0, 0, var_6 );
    var_11 = _id_1D8B( var_10, var_2 );
    var_12 = _id_1D89( var_10, var_2 );
    var_10 += _func_0066( ( 0, var_2, 0 ) ) * -50;
    var_13 = _id_20C0( var_0, var_11, var_10 );
    var_13 endon( "death" );

    if ( !_func_0012( var_5 ) )
        var_5 = undefined;

    var_13._id_1619 = var_3;
    var_13 _meth_81A4( var_10, 1 );
    var_13 thread _id_1615( var_1, var_3, var_6, 0, var_5, var_11 );
    wait 2;
    var_13 _meth_8187( 75, 40 );
    var_13 _meth_8196( 180, 180, 180, 0.3 );
    var_13 waittill( "goal" );
    wait 0.1;
    var_13 notify( "drop_crate" );
    var_13 _meth_81A4( var_12, 1 );
    var_13 _meth_8187( 300, 75 );
    var_13._id_263C = 1;
    var_13 waittill( "goal" );
    var_13 notify( "leaving" );
    var_13 notify( "delete" );
    _id_0454::_id_12B3();
    var_13 _meth_802B();
}

_id_150F( var_0, var_1, var_2, var_3 )
{
    level thread _id_14CA( var_0, var_1, var_2, var_3, 0 );
    wait( _func_003D( 1, 2 ) );
    level thread _id_14CA( var_0, var_1 + ( 128, 128, 0 ), var_2, var_3, 128 );
    wait( _func_003D( 1, 2 ) );
    level thread _id_14CA( var_0, var_1 + ( 172, 256, 0 ), var_2, var_3, 256 );
    wait( _func_003D( 1, 2 ) );
    level thread _id_14CA( var_0, var_1 + ( 64, 0, 0 ), var_2, var_3, 0 );
}

_id_14A6( var_0, var_1, var_2, var_3 )
{
    var_4 = 18000;
    var_5 = 3000;
    var_6 = _func_0061( var_1 - var_0._id_01A8 );
    var_7 = ( 0, var_6, 0 );
    var_8 = _id_1CC8( var_1 );
    var_9 = var_1 + _func_0066( var_7 ) * ( -1 * var_4 );
    var_9 = var_9 * ( 1, 1, 0 ) + ( 0, 0, var_8 );
    var_10 = var_1 + _func_0066( var_7 ) * var_4;
    var_10 = var_10 * ( 1, 1, 0 ) + ( 0, 0, var_8 );
    var_11 = _func_0058( var_9 - var_10 );
    var_12 = var_11 / var_5;
    var_13 = _id_0D4A( var_0, var_9, var_10 );
    var_13._id_02AE = var_5;
    var_13._id_1619 = var_3;
    var_13 _meth_82DE( "veh_ac130_dist_loop" );
    var_13._id_002F = var_7;
    var_14 = _func_0066( var_7 );
    var_13 _meth_8165( var_10, var_12, 0, 0 );
    var_15 = _func_0056( var_13._id_01A8, var_1 );
    var_16 = 0;

    for (;;)
    {
        var_17 = _func_0056( var_13._id_01A8, var_1 );

        if ( var_17 < var_15 )
            var_15 = var_17;
        else if ( var_17 > var_15 )
            break;

        if ( var_17 < 320 )
            break;
        else if ( var_17 < 768 )
        {
            _func_008F( 0.15, 1.5, var_1, 1500 );

            if ( !var_16 )
            {
                var_13 _meth_82D3( "veh_ac130_sonic_boom" );
                var_16 = 1;
            }
        }

        wait 0.05;
    }

    wait 0.05;
    var_18 = ( 0, 0, 0 );

    if ( !_id_0454::is_aliens() )
        var_19[0] = var_13 thread _id_1615( var_1, var_3, var_8, 0, undefined, var_9, var_18 );

    wait 0.05;
    var_13 notify( "drop_crate" );
    var_20 = var_1 + _func_0066( var_7 ) * ( var_4 * 1.5 );
    var_13 _meth_8165( var_20, var_12 / 2, 0, 0 );
    wait 6;
    var_13 _meth_802B();
}

_id_150E( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = 24000;
    var_6 = 2000;
    var_7 = _func_0061( var_1 - var_0._id_01A8 );
    var_8 = ( 0, var_7, 0 );
    var_9 = _func_0066( var_8 );

    if ( _func_0012( var_4 ) )
        var_1 += var_9 * var_4;

    var_10 = _id_1CC8( var_1 );
    var_11 = var_1 + _func_0066( var_8 ) * ( -1 * var_5 );
    var_11 = var_11 * ( 1, 1, 0 ) + ( 0, 0, var_10 );
    var_12 = var_1 + _func_0066( var_8 ) * var_5;
    var_12 = var_12 * ( 1, 1, 0 ) + ( 0, 0, var_10 );
    var_13 = _func_0058( var_11 - var_12 );
    var_14 = var_13 / var_6;
    var_15 = _id_0D4A( var_0, var_11, var_12 );
    var_15._id_02AE = var_6;
    var_15._id_1619 = var_3;
    var_15 _meth_82DE( "veh_ac130_dist_loop" );
    var_15._id_002F = var_8;
    var_9 = _func_0066( var_8 );
    var_15 _meth_8165( var_12, var_14, 0, 0 );
    var_16 = _func_0056( var_15._id_01A8, var_1 );
    var_17 = 0;

    for (;;)
    {
        var_18 = _func_0056( var_15._id_01A8, var_1 );

        if ( var_18 < var_16 )
            var_16 = var_18;
        else if ( var_18 > var_16 )
            break;

        if ( var_18 < 256 )
            break;
        else if ( var_18 < 768 )
        {
            _func_008F( 0.15, 1.5, var_1, 1500 );

            if ( !var_17 )
            {
                var_15 _meth_82D3( "veh_ac130_sonic_boom" );
                var_17 = 1;
            }
        }

        wait 0.05;
    }

    wait 0.05;
    var_19[0] = var_15 thread _id_1615( var_1, var_3, var_10, 0, undefined, var_11 );
    wait 0.05;
    var_15 notify( "drop_crate" );
    wait 0.05;
    var_19[1] = var_15 thread _id_1615( var_1, var_3, var_10, 0, undefined, var_11, undefined, var_19 );
    wait 0.05;
    var_15 notify( "drop_crate" );
    wait 0.05;
    var_19[2] = var_15 thread _id_1615( var_1, var_3, var_10, 0, undefined, var_11, undefined, var_19 );
    wait 0.05;
    var_15 notify( "drop_crate" );
    wait 0.05;
    var_19[3] = var_15 thread _id_1615( var_1, var_3, var_10, 0, undefined, var_11, undefined, var_19 );
    wait 0.05;
    var_15 notify( "drop_crate" );
    wait 4;
    var_15 _meth_802B();
}

_id_160C( var_0, var_1, var_2 )
{
    var_3 = 24000;
    var_4 = 2000;
    var_5 = _func_003B( 360 );
    var_6 = ( 0, var_5, 0 );
    var_7 = _id_1CC8( var_0 );
    var_8 = var_0 + _func_0066( var_6 ) * ( -1 * var_3 );
    var_8 = var_8 * ( 1, 1, 0 ) + ( 0, 0, var_7 );
    var_9 = var_0 + _func_0066( var_6 ) * var_3;
    var_9 = var_9 * ( 1, 1, 0 ) + ( 0, 0, var_7 );
    var_10 = _func_0058( var_8 - var_9 );
    var_11 = var_10 / var_4;
    var_12 = _id_0D4A( var_1, var_8, var_9 );
    var_12._id_02AE = var_4;
    var_12._id_1619 = var_2;
    var_12 _meth_82DE( "veh_ac130_dist_loop" );
    var_12._id_002F = var_6;
    var_13 = _func_0066( var_6 );
    var_12 _meth_8165( var_9, var_11, 0, 0 );
    var_14 = 0;
    var_15 = _func_0056( var_12._id_01A8, var_0 );

    for (;;)
    {
        var_16 = _func_0056( var_12._id_01A8, var_0 );

        if ( var_16 < var_15 )
            var_15 = var_16;
        else if ( var_16 > var_15 )
            break;

        if ( var_16 < 256 )
            break;
        else if ( var_16 < 768 )
        {
            _func_008F( 0.15, 1.5, var_0, 1500 );

            if ( !var_14 )
            {
                var_12 _meth_82D3( "veh_ac130_sonic_boom" );
                var_14 = 1;
            }
        }

        wait 0.05;
    }

    var_12 thread _id_1615( var_0, var_2, var_7, 0, "nuke", var_8 );
    wait 0.05;
    var_12 notify( "drop_crate" );
    wait 4;
    var_12 _meth_802B();
}

_id_3C0B( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    self _meth_8026();
}

_id_2F2A( var_0 )
{
    var_1 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_1 _meth_82E8();
    var_1 endon( "death" );
    thread _id_0362::_id_1311( var_1 );
    var_1._id_01A8 = self._id_01A8;
    var_1._id_002F = self._id_002F;
    var_1 _meth_800F( self );
    var_1 _meth_82DE( var_0 );
    self waittill( "stop sound" + var_0 );
    var_1 _meth_8026( var_0 );
    var_1 _meth_802B();
}

_id_0D4A( var_0, var_1, var_2 )
{
    var_3 = _func_0060( var_2 - var_1 );
    var_4 = _func_00E2( var_0, "script_model", var_1, "compass_objpoint_c130_friendly", "compass_objpoint_c130_enemy" );
    var_4 _meth_802C( "vehicle_ac130_low_mp" );

    if ( !_func_0012( var_4 ) )
        return;

    var_4._id_01AB = var_0;
    var_4._id_0278 = var_0._id_0278;
    level._id_0D49 = var_4;
    return var_4;
}

_id_20C0( var_0, var_1, var_2 )
{
    var_3 = _func_0060( var_2 - var_1 );
    var_4 = _func_00E4( var_0, var_1, var_3, "littlebird_mp", level._id_26AD );

    if ( !_func_0012( var_4 ) )
        return;

    var_4 _id_04AE::_id_06CE();
    var_4 thread _id_04AE::_id_31DB();
    var_4._id_010C = 999999;
    var_4._id_0163 = 500;
    var_4._id_008D = 0;
    var_4 _meth_8177( 1 );
    var_4._id_01AB = var_0;
    var_4._id_0278 = var_0._id_0278;
    var_4._id_238F = 1;
    var_4 thread _id_444F();
    var_4 thread _id_2032();
    var_4 thread _id_20A3();
    var_4 thread _id_2049();
    var_4 _meth_8198( 45, 85 );
    var_4 _meth_8187( 250, 175 );
    var_4._id_20C3 = "airdrop";
    var_4._id_3A85 = ::_id_0D8E;
    return var_4;
}

_id_444F()
{
    level endon( "game_ended" );
    self endon( "leaving" );
    self endon( "helicopter_gone" );
    self endon( "death" );
    _id_047D::_id_4349( 25.0 );
    self notify( "death" );
}

_id_2032()
{
    _id_0362::_id_435E( "crashing", "leaving" );
    self notify( "helicopter_gone" );
}

_id_2049()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( _func_0012( self._id_3A85 ) )
            self [[ self._id_3A85 ]]( undefined, var_1, var_0, var_8, var_4, var_9, var_3, var_2, undefined, undefined, var_5, var_7 );
    }
}

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( _func_0012( self._id_07F3 ) && self._id_07F3 )
        return;

    if ( !_func_0012( var_1 ) || var_1 == self )
        return;

    if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
        return;

    if ( _func_0012( var_3 ) && var_3 & level._id_2170 )
        self._id_43DA = 1;

    self._id_43D8 = 1;
    var_12 = var_2;

    if ( _func_00F1( var_1 ) )
    {
        var_1 _id_0471::_id_40C6( "helicopter" );

        if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
        {
            if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                var_12 += var_2 * level._id_08D0;
        }
    }

    if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
        var_1._id_01AB _id_0471::_id_40C6( "helicopter" );

    if ( _func_0012( var_5 ) )
    {
        switch ( var_5 )
        {
            case "javelin_mp":
            case "stinger_mp":
            case "remotemissile_projectile_mp":
            case "ac130_40mm_mp":
            case "ac130_105mm_mp":
            case "remote_mortar_missile_mp":
                self._id_254D = 1;
                var_12 = self._id_0163 + 1;
                break;
            case "sam_projectile_mp":
                self._id_254D = 1;
                var_12 = self._id_0163 * 0.5;
                break;
            case "emp_grenade_mp":
                self._id_254D = 0;
                var_12 = self._id_0163 + 1;
                break;
        }

        _id_04B6::_id_252B( var_1, var_5, self );
    }

    self._id_008D += var_12;

    if ( self._id_008D >= self._id_0163 )
    {
        if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
        {
            self._id_07F3 = 1;
            var_1 notify( "destroyed_helicopter" );
            var_1 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter", var_1 );
            var_1 thread _id_048D::_id_1EAD( "kill", 300, var_5, var_4 );
            var_1 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_HELICOPTER" );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_2, var_4, var_5 );
        }

        self notify( "death" );
    }
}

_id_20A3()
{
    self endon( "leaving" );
    self endon( "helicopter_gone" );
    self waittill( "death" );

    if ( !_func_0012( self ) )
        return;

    self _meth_8187( 25, 5 );
    thread _id_2607( _func_003D( 180, 220 ) );
    wait( _func_003E( 0.5, 1.5 ) );
    self notify( "drop_crate" );
    _id_2605();
}

_id_2605()
{
    var_0 = self._id_01A8 + ( 0, 0, 1 ) - self._id_01A8;
    _func_007E( level._id_0ECE["explode"]["death"]["cobra"], self._id_01A8, var_0 );
    self _meth_82D3( "cobra_helicopter_crash" );
    self notify( "explode" );
    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_2607( var_0 )
{
    self endon( "explode" );
    _func_007F( level._id_0ECE["explode"]["medium"], self, "tail_rotor_jnt" );
    _func_007F( level._id_0ECE["fire"]["trail"]["medium"], self, "tail_rotor_jnt" );
    self _meth_8196( var_0, var_0, var_0 );

    while ( _func_0012( self ) )
    {
        self _meth_81A7( self._id_002F[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_2B60()
{
    while ( _func_0012( self ) )
    {
        self waittill( "trigger", var_0 );

        if ( !var_0 _meth_810A() )
            continue;

        if ( !_id_4166( var_0 ) )
            continue;

        self notify( "captured", var_0 );
    }
}

_id_1091( var_0 )
{
    while ( _func_0012( self ) )
    {
        self waittill( "trigger", var_1 );

        if ( _func_0012( self._id_01AB ) && var_1 == self._id_01AB )
            continue;

        if ( !_id_41B5( var_1 ) )
            continue;

        var_1._id_23B0 = 1;
        var_2 = _id_113D();
        var_3 = var_2 _id_4166( var_1, undefined, var_0 );

        if ( _func_0012( var_2 ) )
            var_2 _meth_802B();

        if ( !var_3 )
        {
            var_1._id_23B0 = 0;
            continue;
        }

        var_1._id_23B0 = 0;
        self notify( "captured", var_1 );
    }
}

_id_1092( var_0 )
{
    while ( _func_0012( self ) )
    {
        self waittill( "trigger", var_1 );

        if ( _func_0012( self._id_01AB ) && var_1 != self._id_01AB )
            continue;

        if ( !_id_41B5( var_1 ) )
            continue;

        var_1._id_23B0 = 1;

        if ( !_id_4166( var_1, 500, var_0 ) )
        {
            var_1._id_23B0 = 0;
            continue;
        }

        var_1._id_23B0 = 0;
        self notify( "captured", var_1 );
    }
}

crateallcapturethink( var_0 )
{
    while ( _func_0012( self ) )
    {
        self waittill( "trigger", var_1 );

        if ( !_id_41B5( var_1 ) )
            continue;

        var_1._id_23B0 = 1;

        if ( !_id_4166( var_1, 500, var_0 ) )
        {
            var_1._id_23B0 = 0;
            continue;
        }

        var_1._id_23B0 = 0;
        self notify( "captured", var_1 );
    }
}

_id_41B5( var_0 )
{
    if ( ( self._id_1097 == "airdrop_juggernaut_recon" || self._id_1097 == "airdrop_juggernaut" || self._id_1097 == "airdrop_juggernaut_maniac" ) && var_0 _id_0454::_id_23F6() )
        return 0;

    if ( level._id_1AD1 == "sotf" )
        return 1;

    var_1 = var_0 _meth_80F3();

    if ( _id_0454::_id_2401( var_1 ) && !_id_0454::_id_23FB( var_1 ) )
        return 0;

    if ( _func_0012( var_0._id_0E69 ) && _id_0454::_id_2401( var_0._id_0E69 ) && !_func_006C( var_0._id_0E69, "jugg_mp" ) )
        return 0;

    return 1;
}

_id_2A28( var_0 )
{
    self endon( "death" );
    level notify( "airdrop_jackpot_landed", self._id_01A8 );
    wait 0.5;
    _id_1322();
}

sotfcratethink( var_0 )
{
    self endon( "death" );

    if ( _func_0012( game["strings"][self._id_1097 + "_hint"] ) )
        var_1 = game["strings"][self._id_1097 + "_hint"];
    else
        var_1 = &"PLATFORM_GET_KILLSTREAK";

    var_2 = _id_0454::_id_1D12( "specialty_quickdraw_ks" );
    _id_1095( var_1, "all", var_2 );
    thread crateallcapturethink();

    for (;;)
    {
        self waittill( "captured", var_3 );
        var_3 _meth_812A( "ammo_crate_use" );
        var_4 = self._id_1097;

        if ( _func_0012( var_3._id_2599 ) )
        {
            var_5 = var_3._id_2599;
            var_3 _meth_80F1( var_5 );
        }

        var_3 _id_0454::_id_0532( var_4 );
        var_3 _meth_812D( var_4, 0 );
        var_3 _meth_80F7( var_4 );
        _id_1322();
    }
}

_id_2528( var_0 )
{
    self endon( "death" );

    if ( _func_0012( game["strings"][self._id_1097 + "_hint"] ) )
        var_1 = game["strings"][self._id_1097 + "_hint"];
    else
        var_1 = &"PLATFORM_GET_KILLSTREAK";

    _id_1095( var_1, "all", _id_0454::_id_1D12( self._id_1097 ) );
    thread _id_1091();
    thread _id_1092();

    for (;;)
    {
        self waittill( "captured", var_2 );

        if ( _func_0012( self._id_01AB ) && var_2 != self._id_01AB )
        {
            if ( !level._id_3D7E || var_2._id_0278 != self._id_0278 )
            {
                switch ( var_0 )
                {
                    case "airdrop_osprey_gunner":
                    case "airdrop_escort":
                    case "airdrop_support":
                    case "airdrop_assault":
                        var_2 thread _id_0485::_id_1AEE( "hijacker_airdrop" );
                        var_2 thread _id_20E5( self, "airdrop" );
                        break;
                    case "airdrop_sentry_minigun":
                        var_2 thread _id_0485::_id_1AEE( "hijacker_airdrop" );
                        var_2 thread _id_20E5( self, "sentry" );
                        break;
                    case "airdrop_remote_tank":
                        var_2 thread _id_0485::_id_1AEE( "hijacker_airdrop" );
                        var_2 thread _id_20E5( self, "remote_tank" );
                        break;
                    case "airdrop_mega":
                        var_2 thread _id_0485::_id_1AEE( "hijacker_airdrop_mega" );
                        var_2 thread _id_20E5( self, "emergency_airdrop" );
                        break;
                }
            }
            else
            {
                self._id_01AB thread _id_048D::_id_1EAD( "killstreak_giveaway", _func_0045( _id_04B6::_id_1E05( self._id_1097 ) / 10 * 50 ) );
                self._id_01AB thread _id_047F::_id_3AAA( "sharepackage", _func_0045( _id_04B6::_id_1E05( self._id_1097 ) / 10 * 50 ) );
            }
        }

        var_2 _meth_812A( "ammo_crate_use" );
        var_2 thread _id_04B6::_id_1E9F( self._id_1097, 0, 0, self._id_01AB );
        _id_1322();
    }
}

_id_2553( var_0 )
{
    self endon( "death" );
    _id_1095( game["strings"]["marker_hint"], "all", _id_0454::_id_1D12( self._id_1097 ) );
    level._id_2552 = 1;
    thread _id_1092();
    thread _id_1091();
    var_1 = 0;
    var_2 = thread _id_04B7::_id_3A77( self._id_01AB );
    level._id_2554 = var_2;
    level._id_2551 = 1;
    level._id_3985 = self;

    for (;;)
    {
        self waittill( "captured", var_3 );

        if ( _func_0012( self._id_01AB ) && var_3 != self._id_01AB )
        {
            if ( !level._id_3D7E || var_3._id_0278 != self._id_0278 )
                _id_1322();
        }

        _id_37A4( self._id_0278 );
        var_3 thread _id_04B7::_id_1EA3();
        var_1++;

        if ( var_1 >= 5 )
            _id_1322();
    }
}

_id_2B61( var_0 )
{
    self endon( "death" );
    _id_1095( &"PLATFORM_CALL_NUKE", "nukeDrop", _id_0454::_id_1D12( self._id_1097 ) );
    thread _id_2B60();

    for (;;)
    {
        self waittill( "captured", var_1 );
        var_1 thread [[ level._id_252A[self._id_1097] ]]( level._id_1F27 );
        level notify( "nukeCaptured", var_1 );

        if ( _func_0012( level._id_1F27 ) && level._id_1F27 )
            var_1._id_0E15 = 1;

        var_1 _meth_812A( "ammo_crate_use" );
        _id_1322();
    }
}

_id_24C0( var_0 )
{
    self endon( "death" );
    _id_1095( game["strings"][self._id_1097 + "_hint"], "all", _id_0454::_id_1D12( self._id_1097 ) );
    thread _id_1091();
    thread _id_1092();

    for (;;)
    {
        self waittill( "captured", var_1 );

        if ( _func_0012( self._id_01AB ) && var_1 != self._id_01AB )
        {
            if ( !level._id_3D7E || var_1._id_0278 != self._id_0278 )
                var_1 thread _id_20E5( self, "juggernaut" );
            else
            {
                self._id_01AB thread _id_048D::_id_1EAD( "killstreak_giveaway", _func_0045( _id_04B6::_id_1E05( self._id_1097 ) / 10 ) * 50 );
                self._id_01AB _id_047F::_id_2EC5( "giveaway_juggernaut", var_1 );
            }
        }

        var_1 _meth_812A( "ammo_crate_use" );
        var_2 = "juggernaut";

        switch ( self._id_1097 )
        {
            case "airdrop_juggernaut":
                var_2 = "juggernaut";
                break;
            case "airdrop_juggernaut_recon":
                var_2 = "juggernaut_recon";
                break;
            case "airdrop_juggernaut_maniac":
                var_2 = "juggernaut_maniac";
                break;
        }

        var_1 thread _id_04B5::_id_1E9E( var_2 );
        _id_1322();
    }
}

_id_35A9( var_0 )
{
    self endon( "death" );
    _id_1095( game["strings"]["sentry_hint"], "all", _id_0454::_id_1D12( self._id_1097 ) );
    thread _id_1091();
    thread _id_1092();

    for (;;)
    {
        self waittill( "captured", var_1 );

        if ( _func_0012( self._id_01AB ) && var_1 != self._id_01AB )
        {
            if ( !level._id_3D7E || var_1._id_0278 != self._id_0278 )
            {
                if ( _func_006C( var_0, "airdrop_sentry" ) )
                    var_1 thread _id_20E5( self, "sentry" );
                else
                    var_1 thread _id_20E5( self, "emergency_airdrop" );
            }
            else
            {
                self._id_01AB thread _id_048D::_id_1EAD( "killstreak_giveaway", _func_0045( _id_04B6::_id_1E05( "sentry" ) / 10 ) * 50 );
                self._id_01AB _id_047F::_id_2EC5( "giveaway_sentry", var_1 );
            }
        }

        var_1 _meth_812A( "ammo_crate_use" );
        var_1 thread _id_35AF();
        _id_1322();
    }
}

_id_1322()
{
    self notify( "crate_deleting" );

    if ( _func_0012( self._id_2BA3 ) )
        _id_0454::_id_0550( self._id_2BA3 );

    if ( _func_0012( self._id_2BA2 ) )
    {
        if ( level._id_2A31 )
        {
            var_0 = self._id_2BA2;

            for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
            {
                var_1 = var_0[var_2];
                _id_0454::_id_0550( var_1 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
        else
            _id_0454::_id_0550( self._id_2BA2 );
    }

    if ( _func_0012( self._id_0B4D ) && _func_0012( self._id_0B4D._id_250A ) )
        self._id_0B4D._id_250A _meth_802B();

    if ( _func_0012( self._id_0B4D ) )
        self._id_0B4D _meth_802B();

    if ( _func_0012( self._id_250A ) )
        self._id_250A _meth_802B();

    if ( _func_0012( self._id_1619 ) )
        _func_007E( _id_0362::_id_1CD0( "airdrop_crate_destroy" ), self._id_01A8 );

    self _meth_802B();
}

_id_35AF()
{
    if ( !_id_04A0::_id_1EB2( "sentry_minigun" ) )
        _id_04B6::_id_1E9F( "sentry" );
}

_id_20E5( var_0, var_1 )
{
    self notify( "hijacker", var_1, var_0._id_01AB );
}

_id_3117( var_0 )
{
    var_1 = self _meth_813F();

    if ( var_0 )
    {
        if ( _id_0454::_id_0536( "specialty_tacticalinsertion" ) && self _meth_806D( "flare_mp" ) < 1 )
            _id_0454::_id_1EAA( "specialty_tacticalinsertion", 0 );

        if ( _id_0454::_id_0536( "specialty_scrambler" ) && self _meth_806D( "scrambler_mp" ) < 1 )
            _id_0454::_id_1EAA( "specialty_scrambler", 0 );

        if ( _id_0454::_id_0536( "specialty_portable_radar" ) && self _meth_806D( "portable_radar_mp" ) < 1 )
            _id_0454::_id_1EAA( "specialty_portable_radar", 0 );
    }

    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_006C( var_3, "grenade" ) || _func_006E( var_3, 0, 2 ) == "gl" )
        {
            if ( !var_0 || self _meth_806D( var_3 ) >= 1 )
                continue;
        }

        self _meth_80FB( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_4166( var_0, var_1, var_2 )
{
    if ( _func_00F1( var_0 ) )
        var_0 _meth_8014( self );
    else
        var_0 _meth_800F( self );

    var_0 _meth_8019();
    var_0 _id_0362::_id_0511();
    self._id_1194 = 0;
    self._id_2334 = 1;
    self._id_4172 = 0;

    if ( _func_0012( var_1 ) )
        self._id_4180 = var_1;
    else
        self._id_4180 = 3000;

    if ( _func_00F1( var_0 ) )
        var_0 thread _id_2D74( self, var_2 );

    var_3 = _id_4167( var_0 );

    if ( _func_00E5( var_0 ) )
    {
        var_0 _id_0362::_id_0518();
        var_0 _meth_8011();
    }

    if ( !_func_0012( self ) )
        return 0;

    self._id_2334 = 0;
    self._id_1194 = 0;
    return var_3;
}

_id_2D74( var_0, var_1 )
{
    self endon( "disconnect" );
    var_2 = _id_0480::_id_1126( 0, 25 );
    var_3 = _id_0480::_id_1127( 0, 25 );

    if ( !_func_0012( var_1 ) )
        var_1 = &"KILLSTREAKS_CAPTURING_CRATE";

    var_3 _meth_82AB( var_1 );
    var_4 = -1;

    while ( _id_0454::_id_2430( self ) && _func_0012( var_0 ) && var_0._id_2334 && !level._id_1ABD )
    {
        if ( var_4 != var_0._id_4172 )
        {
            if ( var_0._id_1194 > var_0._id_4180 )
                var_0._id_1194 = var_0._id_4180;

            var_2 _id_0480::_id_40B8( var_0._id_1194 / var_0._id_4180, 1000 / var_0._id_4180 * var_0._id_4172 );

            if ( !var_0._id_4172 )
            {
                var_2 _id_0480::_id_20D5();
                var_3 _id_0480::_id_20D5();
            }
            else
            {
                var_2 _id_0480::_id_38D8();
                var_3 _id_0480::_id_38D8();
            }
        }

        var_4 = var_0._id_4172;
        wait 0.05;
    }

    var_2 _id_0480::_id_1382();
    var_3 _id_0480::_id_1382();
}

_id_4167( var_0 )
{
    while ( !level._id_1ABD && _func_0012( self ) && _id_0454::_id_2430( var_0 ) && var_0 _meth_8105() && self._id_1194 < self._id_4180 )
    {
        self._id_1194 += 50 * self._id_4172;

        if ( _func_0012( self._id_2B9E ) )
            self._id_4172 = 1 * self._id_2B9E;
        else
            self._id_4172 = 1;

        if ( self._id_1194 >= self._id_4180 )
            return _id_0454::_id_2430( var_0 );

        wait 0.05;
    }

    return 0;
}

_id_2390( var_0 )
{
    switch ( var_0 )
    {
        case "airdrop_escort_marker_mp":
        case "airdrop_tank_marker_mp":
        case "airdrop_juggernaut_def_mp":
        case "airdrop_juggernaut_mp":
        case "airdrop_sentry_marker_mp":
        case "airdrop_mega_marker_mp":
        case "airdrop_marker_mp":
            return 1;
        default:
            return 0;
    }
}

_id_113D()
{
    var_0 = _func_002D( "script_origin", self._id_01A8 );
    var_0._id_1194 = 0;
    var_0._id_4180 = 0;
    var_0._id_4172 = 3000;
    var_0._id_2334 = 0;
    var_0 thread _id_133A( self );
    return var_0;
}

_id_133A( var_0 )
{
    self endon( "death" );
    var_0 waittill( "death" );
    self _meth_802B();
}

_id_074A()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    self _meth_8082();
}
