
_id_21FD()
{
    _func_0078( &"MP_CHALLENGE_COMPLETED" );

    if ( !_id_27FC() )
        return;

    level._id_2908 = [];
    _id_313E( "playerKilled", ::_id_0E4A );
    _id_313E( "playerKilled", ::_id_0E50 );
    _id_313E( "playerHardpoint", ::_id_0E49 );
    _id_313E( "playerAssist", ::_id_0E44 );
    _id_313E( "roundEnd", ::_id_0E4C );
    _id_313E( "roundEnd", ::_id_0E4B );
    _id_313E( "vehicleKilled", ::_id_0E4F );
    level thread _id_1124();
    level thread _id_2C54();
}

_id_1124()
{
    level._id_2D5E = [];
    level._id_2D5E["specialty_bulletdamage"] = "specialty_stoppingpower";
    level._id_2D5E["specialty_quieter"] = "specialty_deadsilence";
    level._id_2D5E["specialty_localjammer"] = "specialty_scrambler";
    level._id_2D5E["specialty_fastreload"] = "specialty_sleightofhand";
    level._id_2D5E["specialty_pistoldeath"] = "specialty_laststand";
}

_id_27FC()
{
    return 0;
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );

        if ( !_func_0012( var_0._id_01BC["postGameChallenges"] ) )
            var_0._id_01BC["postGameChallenges"] = 0;

        var_0 thread _id_2C5C();
        var_0 thread _id_22B8();
        var_0 thread _id_2960();
        var_0 thread _id_296C();
        var_0 thread _id_2977();
        var_0 thread _id_298C();
        var_0 thread _id_298B();
        var_0 thread _id_2982();
        var_0 thread _id_295F();
        var_0 thread _id_298F();
        var_0 thread _id_2980();
        var_0 thread _id_2976();
        var_0 thread _id_296D();
        var_0 thread _id_295D();
        var_0 thread _id_2995();
        var_0 thread _id_296F();
        var_0 thread _id_2962();
        var_0 thread _id_2979();
        var_0 _meth_8150( "hold_breath", "+breath_sprint" );
        var_0 _meth_8150( "hold_breath", "+melee_breath" );
        var_0 _meth_8150( "release_breath", "-breath_sprint" );
        var_0 _meth_8150( "release_breath", "-melee_breath" );
        var_0 thread _id_2973();
        var_0 _meth_8150( "jumped", "+goStand" );
        var_0 thread _id_2978();

        if ( _func_0012( level._id_2D39 ) && _func_006C( var_0._id_0186, level._id_2D39 ) )
        {
            var_0 _meth_80B7( "challengeState", "ch_infected", 2 );
            var_0 _meth_80B7( "challengeProgress", "ch_infected", 1 );
            var_0 _meth_80B7( "challengeState", "ch_plague", 2 );
            var_0 _meth_80B7( "challengeProgress", "ch_plague", 1 );
        }

        var_0 _meth_80BB( "round", "weaponsUsed", 0, "none" );
        var_0 _meth_80BB( "round", "weaponsUsed", 1, "none" );
        var_0 _meth_80BB( "round", "weaponsUsed", 2, "none" );
        var_0 _meth_80BB( "round", "weaponXpEarned", 0, 0 );
        var_0 _meth_80BB( "round", "weaponXpEarned", 1, 0 );
        var_0 _meth_80BB( "round", "weaponXpEarned", 2, 0 );
        var_1 = var_0 _meth_80B2( "cardTitle" );
        var_2 = _func_00BB( "mp/cardTitleTable.csv", var_1, 0 );

        if ( var_2 == "cardtitle_infected" )
        {
            var_0._id_21ED = 1;
            continue;
        }

        if ( var_2 == "cardtitle_plague" )
            var_0._id_2DB6 = 1;
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        thread _id_2987();
    }
}

_id_2982()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "scavenger_pickup" );

        if ( self _meth_80B1( "specialty_scavenger" ) && _id_0454::_id_0536( "specialty_scavenger" ) && !_id_0454::_id_23F6() )
            _id_2FF7( "ch_scavenger_pro" );

        wait 0.05;
    }
}

_id_298B()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "received_earned_killstreak" );

        if ( self _meth_80B1( "specialty_hardline" ) && _id_0454::_id_0536( "specialty_hardline" ) )
            _id_2FF7( "ch_hardline_pro" );

        wait 0.05;
    }
}

_id_295F()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "survived_explosion", var_0 );

        if ( _func_0012( var_0 ) && _func_00F1( var_0 ) && self == var_0 )
            continue;

        if ( self _meth_80B1( "_specialty_blastshield" ) && _id_0454::_id_0536( "_specialty_blastshield" ) )
            _id_2FF7( "ch_blastshield_pro" );

        _id_0362::_id_4341();
    }
}

_id_298F()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "destroyed_insertion", var_0 );

        if ( self == var_0 )
            return;

        _id_2FF7( "ch_darkbringer" );
        _id_0454::_id_21D3( "mosttacprevented", 1 );
        thread _id_047F::_id_3AA9( "denied", 20 );
        var_0 _id_047F::_id_2EC5( "destroyed_insertion", self );
        _id_0362::_id_4341();
    }
}

_id_296D()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "revive" );
        _id_2FF7( "ch_livingdead" );
        _id_0362::_id_4341();
    }
}

_id_22B8()
{
    var_0 = _func_00B6( level._id_252A );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        self._id_01BC[var_2] = 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    self._id_01BC["lastBulletKillTime"] = 0;
    self._id_01BC["bulletStreak"] = 0;
    self._id_1820 = [];
}

_id_313E( var_0, var_1 )
{
    if ( !_func_0012( level._id_2908[var_0] ) )
        level._id_2908[var_0] = [];

    level._id_2908[var_0][level._id_2908[var_0].size] = var_1;
}

_id_1C71( var_0 )
{
    if ( _func_0012( self._id_0E53[var_0] ) )
        return self._id_0E53[var_0];
    else
        return 0;
}

_id_0E44( var_0 )
{
    var_1 = var_0._id_01C2;
    var_1 _id_2FF7( "ch_assists" );
}

_id_0E49( var_0 )
{
    var_1 = var_0._id_01C2;
    var_1._id_01BC[var_0._id_1FB3]++;

    switch ( var_0._id_1FB3 )
    {
        case "uav":
            var_1 _id_2FF7( "ch_uav" );
            var_1 _id_2FF7( "ch_assault_streaks" );

            if ( var_1._id_01BC["uav"] >= 3 )
                var_1 _id_2FF7( "ch_nosecrets" );

            break;
        case "airdrop_assault":
            var_1 _id_2FF7( "ch_airdrop_assault" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "predator_missile":
            var_1 _id_2FF7( "ch_predator_missile" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "ims":
            var_1 _id_2FF7( "ch_ims" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "airdrop_sentry_minigun":
            var_1 _id_2FF7( "ch_airdrop_sentry_minigun" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "precision_airstrike":
            var_1 _id_2FF7( "ch_precision_airstrike" );
            var_1 _id_2FF7( "ch_assault_streaks" );

            if ( var_1._id_01BC["precision_airstrike"] >= 2 )
                var_1 _id_2FF7( "ch_afterburner" );

            break;
        case "helicopter":
            var_1 _id_2FF7( "ch_helicopter" );
            var_1 _id_2FF7( "ch_assault_streaks" );

            if ( var_1._id_01BC["helicopter"] >= 2 )
                var_1 _id_2FF7( "ch_airsuperiority" );

            break;
        case "littlebird_flock":
            var_1 _id_2FF7( "ch_littlebird_flock" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "littlebird_support":
            var_1 _id_2FF7( "ch_littlebird_support" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "remote_mortar":
            var_1 _id_2FF7( "ch_remote_mortar" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "airdrop_remote_tank":
            var_1 _id_2FF7( "ch_airdrop_remote_tank" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "helicopter_flares":
            var_1 _id_2FF7( "ch_helicopter_flares" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "ac130":
            var_1 _id_2FF7( "ch_ac130" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "airdrop_juggernaut":
            var_1 _id_2FF7( "ch_airdrop_juggernaut" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "osprey_gunner":
            var_1 _id_2FF7( "ch_osprey_gunner" );
            var_1 _id_2FF7( "ch_assault_streaks" );
            break;
        case "uav_support":
            var_1 _id_2FF7( "ch_uav_support" );
            var_1 _id_2FF7( "ch_support_streaks" );

            if ( var_1._id_01BC["uav"] >= 3 )
                var_1 _id_2FF7( "ch_nosecrets" );

            break;
        case "counter_uav":
            var_1 _id_2FF7( "ch_counter_uav" );
            var_1 _id_2FF7( "ch_support_streaks" );

            if ( var_1._id_01BC["counter_uav"] >= 3 )
                var_1 _id_2FF7( "ch_sunblock" );

            break;
        case "deployable_vest":
            var_1 _id_2FF7( "ch_deployable_vest" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "sam_turret":
            var_1 _id_2FF7( "ch_sam_turret" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "remote_uav":
            var_1 _id_2FF7( "ch_remote_uav" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "directional_uav":
            var_1 _id_2FF7( "ch_directional_uav" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "remote_mg_turret":
            var_1 _id_2FF7( "ch_remote_mg_turret" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "stealth_airstrike":
            var_1 _id_2FF7( "ch_stealth_airstrike" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "emp":
            var_1 _id_2FF7( "ch_emp" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "airdrop_juggernaut_recon":
            var_1 _id_2FF7( "ch_airdrop_juggernaut_recon" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "escort_airdrop":
            var_1 _id_2FF7( "ch_escort_airdrop" );
            var_1 _id_2FF7( "ch_support_streaks" );
            break;
        case "specialty_longersprint_ks_pro":
        case "specialty_longersprint_ks":
            var_1 _id_2FF7( "ch_longersprint_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_fastreload_ks_pro":
        case "specialty_fastreload_ks":
            var_1 _id_2FF7( "ch_fastreload_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_scavenger_ks_pro":
        case "specialty_scavenger_ks":
            var_1 _id_2FF7( "ch_scavenger_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_blindeye_ks_pro":
        case "specialty_blindeye_ks":
            var_1 _id_2FF7( "ch_blindeye_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_paint_ks_pro":
        case "specialty_paint_ks":
            var_1 _id_2FF7( "ch_paint_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_hardline_ks_pro":
        case "specialty_hardline_ks":
            var_1 _id_2FF7( "ch_hardline_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_coldblooded_ks_pro":
        case "specialty_coldblooded_ks":
            var_1 _id_2FF7( "ch_coldblooded_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_quickdraw_ks_pro":
        case "specialty_quickdraw_ks":
            var_1 _id_2FF7( "ch_quickdraw_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "_specialty_blastshield_ks_pro":
        case "_specialty_blastshield_ks":
            var_1 _id_2FF7( "ch_blastshield_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_detectexplosive_ks_pro":
        case "specialty_detectexplosive_ks":
            var_1 _id_2FF7( "ch_detectexplosive_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_autospot_ks_pro":
        case "specialty_autospot_ks":
            var_1 _id_2FF7( "ch_autospot_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_bulletaccuracy_ks_pro":
        case "specialty_bulletaccuracy_ks":
            var_1 _id_2FF7( "ch_bulletaccuracy_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_quieter_ks_pro":
        case "specialty_quieter_ks":
            var_1 _id_2FF7( "ch_quieter_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "specialty_stalker_ks_pro":
        case "specialty_stalker_ks":
            var_1 _id_2FF7( "ch_stalker_ks" );
            var_1 _id_2FF7( "ch_specialist_streaks" );
            break;
        case "all_perks_bonus":
            var_1 _id_2FF7( "ch_all_perks_bonus" );
            break;
        case "nuke":
            var_1 _id_2FF7( "ch_nuke" );
            break;
    }
}

_id_0E50( var_0 )
{
    if ( !_func_0012( var_0._id_0989 ) || !_func_00F1( var_0._id_0989 ) )
        return;

    if ( !_id_0454::_id_2401( var_0._id_3C9F ) )
        return;

    var_1 = var_0._id_0989;

    if ( !_func_0012( var_1._id_01BC[var_0._id_3C9F + "_streak"] ) || _func_0012( var_1._id_01BC[var_0._id_3C9F + "_streakTime"] ) && _func_0020() - var_1._id_01BC[var_0._id_3C9F + "_streakTime"] > 7000 )
    {
        var_1._id_01BC[var_0._id_3C9F + "_streak"] = 0;
        var_1._id_01BC[var_0._id_3C9F + "_streakTime"] = _func_0020();
    }

    var_1._id_01BC[var_0._id_3C9F + "_streak"]++;

    switch ( var_0._id_3C9F )
    {
        case "artillery_mp":
            var_1 _id_2FF7( "ch_carpetbomber" );

            if ( var_1._id_01BC[var_0._id_3C9F + "_streak"] >= 5 )
                var_1 _id_2FF7( "ch_carpetbomb" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_finishingtouch" );

            break;
        case "stealth_bomb_mp":
            var_1 _id_2FF7( "ch_thespirit" );

            if ( var_1._id_01BC[var_0._id_3C9F + "_streak"] >= 6 )
                var_1 _id_2FF7( "ch_redcarpet" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_technokiller" );

            break;
        case "pavelow_minigun_mp":
            var_1 _id_2FF7( "ch_jollygreengiant" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_transformer" );

            break;
        case "sentry_minigun_mp":
            var_1 _id_2FF7( "ch_looknohands" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_absentee" );

            break;
        case "ac130_40mm_mp":
        case "ac130_105mm_mp":
        case "ac130_25mm_mp":
            var_1 _id_2FF7( "ch_spectre" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_deathfromabove" );

            break;
        case "remotemissile_projectile_mp":
            var_1 _id_2FF7( "ch_predator" );

            if ( var_1._id_01BC[var_0._id_3C9F + "_streak"] >= 4 )
                var_1 _id_2FF7( "ch_reaper" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_dronekiller" );

            break;
        case "cobra_20mm_mp":
            var_1 _id_2FF7( "ch_choppervet" );

            if ( _func_0012( var_1._id_18B0 ) )
                var_1 _id_2FF7( "ch_og" );

            break;
        case "nuke_mp":
            var_0._id_428E _id_2FF7( "ch_radiationsickness" );
            break;
        default:
            break;
    }
}

_id_0E4F( var_0 )
{
    if ( !_func_0012( var_0._id_0989 ) || !_func_00F1( var_0._id_0989 ) )
        return;

    var_1 = var_0._id_0989;
}

_id_0F3B( var_0 )
{
    self endon( "disconnect" );
    self notify( "clearing_expID_" + var_0 );
    self endon( "clearing_expID_" + var_0 );
    wait 3.0;
    self._id_1821[var_0] = undefined;
}

_id_28A1()
{
    var_0 = self;

    if ( !_func_0012( var_0._id_01BC["MGStreak"] ) )
    {
        var_0._id_01BC["MGStreak"] = 0;
        var_0 thread _id_16FB();

        if ( !_func_0012( var_0._id_01BC["MGStreak"] ) )
            return;
    }

    var_0._id_01BC["MGStreak"]++;

    if ( var_0._id_01BC["MGStreak"] >= 5 )
        var_0 _id_2FF7( "ch_mgmaster" );
}

_id_16FB()
{
    self endon( "disconnect" );

    for (;;)
    {
        if ( !_func_00E5( self ) || self _meth_8105() )
        {
            self._id_01BC["MGStreak"] = undefined;
            break;
        }

        wait 0.05;
    }
}

_id_16FA()
{
    self._id_01BC["MGStreak"] = undefined;
}

_id_2510( var_0 )
{
    if ( !_func_0012( self._id_01BC["countermvp_streak"] ) || !var_0 )
        self._id_01BC["countermvp_streak"] = 0;

    self._id_01BC["countermvp_streak"]++;

    if ( self._id_01BC["countermvp_streak"] == 3 )
        _id_2FF7( "ch_thebiggertheyare" );
    else if ( self._id_01BC["countermvp_streak"] == 5 )
        _id_2FF7( "ch_thehardertheyfall" );

    if ( self._id_01BC["countermvp_streak"] >= 10 )
        _id_2FF7( "ch_countermvp" );
}

_id_23E2( var_0 )
{
    if ( !_func_0012( var_0._id_01EF ) || var_0._id_01EF < 1 )
        return 0;

    var_1 = level._id_2EEE;

    if ( level._id_3D7E )
        var_2 = var_0._id_01BC["team"];
    else
        var_2 = "all";

    var_3 = var_0._id_01EF;

    for ( var_4 = 0; var_4 < var_1.size; var_4++ )
    {
        if ( !_func_0012( var_1[var_4]._id_01EF ) )
            continue;

        if ( var_1[var_4]._id_01EF < 1 )
            continue;

        if ( var_2 != "all" && var_1[var_4]._id_01BC["team"] != var_2 )
            continue;

        if ( var_1[var_4]._id_01EF > var_3 )
            return 0;
    }

    return 1;
}

_id_0E4A( var_0, var_1 )
{
    var_0._id_428E _id_2ECA();

    if ( !_func_0012( var_0._id_0989 ) || !_func_00F1( var_0._id_0989 ) )
        return;

    var_2 = var_0._id_0989;
    var_1 = var_0._id_3DF3;

    if ( var_2._id_01BC["cur_kill_streak"] == 10 )
        var_2 _id_2FF7( "ch_fearless" );

    if ( level._id_3D7E )
    {
        if ( level._id_3D80[var_0._id_428E._id_01BC["team"]] > 3 && var_2._id_2514.size >= level._id_3D80[var_0._id_428E._id_01BC["team"]] )
            var_2 _id_2FF7( "ch_tangodown" );

        if ( level._id_3D80[var_0._id_428E._id_01BC["team"]] > 3 && var_2._id_2515.size >= level._id_3D80[var_0._id_428E._id_01BC["team"]] )
            var_2 _id_2FF7( "ch_extremecruelty" );
    }

    if ( _func_0012( var_0._id_428E._id_22DD ) && var_0._id_428E._id_22DD == var_2 )
        var_2 _id_2FF7( "ch_smokeemifyougotem" );

    if ( _func_0012( var_0._id_428E._id_22DC ) && var_0._id_428E._id_22DC == var_2 )
        var_2 _id_2FF7( "ch_scram" );

    if ( _func_0012( var_0._id_428E._id_22DB ) && var_0._id_428E._id_22DB == var_2 )
        var_2 _id_2FF7( "ch_zerolatency" );

    if ( _func_0012( var_2._id_2514[var_0._id_428E._id_1F28] ) && var_2._id_2514[var_0._id_428E._id_1F28] == 5 )
        var_2 _id_2FF7( "ch_rival" );

    if ( _func_0012( var_2._id_3E1E[var_0._id_3C9F] ) )
    {
        if ( var_2._id_3E1E[var_0._id_3C9F] == var_0._id_428E && var_0._id_3940 != "MOD_MELEE" )
            var_2 _id_2FF7( "ch_cruelty" );
    }

    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 1;
    var_7[var_0._id_428E._id_0186] = var_0._id_428E._id_0186;
    var_8[var_0._id_3C9F] = var_0._id_3C9F;
    var_9 = 1;
    var_10 = [];
    var_11 = var_2._id_2522;

    for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
    {
        var_12 = var_11[var_13];

        if ( _id_0454::_id_23AB( var_12._id_3C9F ) && var_12._id_3940 != "MOD_MELEE" )
            var_4++;

        if ( _func_0012( var_12._id_293C["longshot"] ) )
            var_5++;

        if ( var_1 - var_12._id_3DF3 < 10000 )
            var_6++;

        if ( _id_0454::_id_2401( var_12._id_3C9F ) )
        {
            if ( !_func_0012( var_10[var_12._id_3C9F] ) )
                var_10[var_12._id_3C9F] = 0;

            var_10[var_12._id_3C9F]++;
            continue;
        }

        if ( _func_0012( level._id_2C1F[var_2._id_0278] ) && var_12._id_3DF3 > level._id_2C1F[var_2._id_0278] )
            var_3++;

        if ( _func_0012( var_12._id_428E ) )
        {
            if ( !_func_0012( var_7[var_12._id_428E._id_0186] ) && !_func_0012( var_8[var_12._id_3C9F] ) && !_id_0454::_id_2401( var_12._id_3C9F ) )
                var_9++;

            var_7[var_12._id_428E._id_0186] = var_12._id_428E._id_0186;
        }

        var_8[var_12._id_3C9F] = var_12._id_3C9F;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_14 = var_10;

    for ( var_16 = _func_00B7( var_14 ); _func_0012( var_16 ); var_16 = _func_00B8( var_14, var_16 ) )
    {
        var_15 = var_14[var_16];

        if ( var_15 >= 10 )
            var_2 _id_2FF7( "ch_crabmeat" );
    }

    __asm_var_clear( 2 )

    if ( var_9 == 3 )
        var_2 _id_2FF7( "ch_renaissance" );

    if ( var_6 > 3 && level._id_3D80[var_0._id_428E._id_0278] <= var_6 )
        var_2 _id_2FF7( "ch_omnicide" );

    if ( _id_0454::_id_23AB( var_0._id_3C9F ) && var_4 == 2 )
        var_2 _id_2FF7( "ch_sidekick" );

    if ( _func_0012( var_0._id_293C["longshot"] ) && var_5 == 2 )
        var_2 _id_2FF7( "ch_nbk" );

    if ( _func_0012( level._id_2C1F[var_2._id_0278] ) && var_3 == 2 )
        var_2 _id_2FF7( "ch_enemyofthestate" );

    if ( var_2 _meth_80B1( "specialty_twoprimaries" ) && var_2 _id_0454::_id_0536( "specialty_twoprimaries" ) && var_2._id_3556 == var_0._id_3C9F )
        var_2 _id_2FF7( "ch_twoprimaries_pro" );

    if ( var_0._id_428E._id_01EF > 0 )
    {
        if ( level._id_3D7E )
        {
            var_17 = var_0._id_428E._id_01BC["team"];

            if ( _func_0012( var_17 ) && var_17 != var_2._id_01BC["team"] )
            {
                if ( _id_23E2( var_0._id_428E ) && level._id_2EEE.size >= 6 )
                    var_2 _id_2510( 1 );
                else
                    var_2 _id_2510( 0 );
            }
        }
        else if ( _id_23E2( var_0._id_428E ) && level._id_2EEE.size >= 4 )
            var_2 _id_2510( 1 );
        else
            var_2 _id_2510( 0 );
    }

    if ( _func_0012( var_0._id_293C["avenger"] ) )
        var_2 _id_2FF7( "ch_avenger" );

    if ( _func_0012( var_0._id_293C["buzzkill"] ) && var_0._id_293C["buzzkill"] >= 9 )
        var_2 _id_2FF7( "ch_thedenier" );

    if ( _func_0012( var_2._id_18B0 ) )
        var_2 _id_2FF7( "ch_theedge" );

    if ( _id_0454::_id_2401( var_0._id_3C9F ) )
        return;

    if ( _func_0012( var_0._id_293C["jackintheboxkill"] ) )
        var_2 _id_2FF7( "ch_jackinthebox" );

    if ( _func_0012( var_0._id_293C["cooking"] ) )
        var_2 _id_2FF7( "ch_no" );

    if ( _func_0012( var_2._id_18B0 ) )
    {
        if ( _func_0012( var_0._id_293C["revenge"] ) )
            var_2 _id_2FF7( "ch_moneyshot" );
    }

    if ( var_2 _id_2399() )
    {
        var_2._id_0CDD++;

        if ( var_2._id_0CDD >= 3 )
            var_2 _id_2FF7( "ch_thebrink" );
    }

    if ( _func_0012( var_2._id_21F0 ) && var_2._id_21F0 )
    {
        if ( _func_0012( var_0._id_293C["revenge"] ) )
            var_2 _id_2FF7( "ch_robinhood" );

        if ( _func_0012( var_2._id_18B0 ) )
            var_2 _id_2FF7( "ch_lastresort" );

        if ( _id_0454::_id_2453( var_0._id_3C9F, "c4_" ) )
            var_2 _id_2FF7( "ch_clickclickboom" );

        var_2 _id_2FF7( "ch_laststandvet" );
    }

    if ( var_0._id_3940 == "MOD_PISTOL_BULLET" || var_0._id_3940 == "MOD_RIFLE_BULLET" )
    {
        var_18 = _id_0454::_id_1E5B( var_0._id_3C9F );
        _id_0E45( var_0, var_2, var_1, var_18 );

        if ( _id_0454::_id_23C9( var_0._id_3C9F ) )
            var_2 _id_28A1();
        else
        {
            var_19 = _id_0454::_id_1C59( var_0._id_3C9F );

            if ( _func_0012( level._id_0E54["ch_marksman_" + var_19] ) )
                var_2 _id_2FF7( "ch_marksman_" + var_19 );

            if ( _func_0012( level._id_0E54["pr_marksman_" + var_19] ) )
                var_2 _id_2FF7( "pr_marksman_" + var_19 );

            var_18 = _func_00BA( "mp/statstable.csv", 4, var_19, 2 );

            switch ( var_18 )
            {
                case "weapon_smg":
                    var_2 _id_2FF7( "ch_smg_kill" );
                    break;
                case "weapon_assault":
                    var_2 _id_2FF7( "ch_ar_kill" );
                    break;
                case "weapon_shotgun":
                    var_2 _id_2FF7( "ch_shotgun_kill" );
                    break;
                case "weapon_dmr":
                    break;
                case "weapon_sniper":
                    var_2 _id_2FF7( "ch_sniper_kill" );
                    break;
                case "weapon_pistol":
                    var_2 _id_2FF7( "ch_handgun_kill" );
                    break;
                case "weapon_machine_pistol":
                    var_2 _id_2FF7( "ch_machine_pistols_kill" );
                    break;
                case "weapon_lmg":
                    var_2 _id_2FF7( "ch_lmg_kill" );
                    break;
                default:
            }
        }
    }
    else if ( _func_006C( var_0._id_3940, "MOD_GRENADE" ) || _func_006C( var_0._id_3940, "MOD_EXPLOSIVE" ) || _func_006C( var_0._id_3940, "MOD_PROJECTILE" ) )
    {
        if ( _id_0454::_id_2453( var_0._id_3C9F, "frag_grenade_short" ) && ( !_func_0012( var_0._id_428E._id_1820["throwbackKill"] ) || !var_0._id_428E._id_1820["throwbackKill"] ) )
            var_2 _id_2FF7( "ch_martyr" );

        if ( _func_0012( var_0._id_428E._id_1820["damageTime"] ) && var_0._id_428E._id_1820["damageTime"] == var_1 )
        {
            if ( var_0._id_3C9F == "none" )
                var_0._id_3C9F = var_0._id_428E._id_1820["weapon"];

            var_20 = var_1 + "_" + var_0._id_428E._id_1820["damageId"];

            if ( !_func_0012( var_2._id_1821[var_20] ) )
                var_2._id_1821[var_20] = 0;

            var_2 thread _id_0F3B( var_20 );
            var_2._id_1821[var_20]++;
            var_19 = _id_0454::_id_1C59( var_0._id_3C9F );

            if ( var_19 == "javelin" || var_19 == "m79" || var_19 == "at4" || var_19 == "rpg" || var_19 == "iw5_smaw" )
            {
                var_2 _id_2FF7( "ch_launcher_kill" );

                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "pr_expert_" + var_19 );
            }

            var_21 = _func_0025( var_0._id_3C9F );
            var_22 = var_21;

            for ( var_24 = _func_00B7( var_22 ); _func_0012( var_24 ); var_24 = _func_00B8( var_22, var_24 ) )
            {
                var_23 = var_22[var_24];

                switch ( var_23 )
                {
                    case "m320":
                    case "gp25":
                    case "gl":
                        if ( _id_0454::_id_2453( var_0._id_3C9F, "alt_" ) )
                            var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                        break;
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( _func_0012( var_0._id_428E._id_1820["stickKill"] ) && var_0._id_428E._id_1820["stickKill"] )
            {
                if ( _func_0012( var_0._id_293C["revenge"] ) )
                    var_2 _id_2FF7( "ch_overdraft" );

                if ( _func_0012( var_2._id_18B0 ) )
                    var_2 _id_2FF7( "ch_stickman" );

                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "ch_grouphug" );
            }

            if ( _func_0012( var_0._id_428E._id_1820["stickFriendlyKill"] ) && var_0._id_428E._id_1820["stickFriendlyKill"] )
                var_2 _id_2FF7( "ch_resourceful" );

            if ( !_func_006C( var_19, "stinger" ) )
            {
                if ( _func_0012( level._id_0E54["ch_marksman_" + var_19] ) )
                    var_2 _id_2FF7( "ch_marksman_" + var_19 );

                if ( _func_0012( level._id_0E54["pr_marksman_" + var_19] ) )
                    var_2 _id_2FF7( "pr_marksman_" + var_19 );
            }

            if ( _id_0454::_id_2453( var_0._id_3C9F, "frag_" ) )
            {
                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "ch_multifrag" );

                if ( _func_0012( var_0._id_293C["revenge"] ) )
                    var_2 _id_2FF7( "ch_bangforbuck" );

                var_2 _id_2FF7( "ch_grenadekill" );

                if ( var_0._id_428E._id_1820["cookedKill"] )
                    var_2 _id_2FF7( "ch_masterchef" );

                if ( var_0._id_428E._id_1820["suicideGrenadeKill"] )
                    var_2 _id_2FF7( "ch_miserylovescompany" );

                if ( var_0._id_428E._id_1820["throwbackKill"] )
                    var_2 _id_2FF7( "ch_hotpotato" );
            }
            else if ( _id_0454::_id_2453( var_0._id_3C9F, "semtex_" ) )
            {
                if ( _func_0012( var_0._id_293C["revenge"] ) )
                    var_2 _id_2FF7( "ch_timeismoney" );
            }
            else if ( _id_0454::_id_2453( var_0._id_3C9F, "c4_" ) )
            {
                if ( _func_0012( var_0._id_293C["revenge"] ) )
                    var_2 _id_2FF7( "ch_iamrich" );

                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "ch_multic4" );

                if ( var_0._id_428E._id_1820["returnToSender"] )
                    var_2 _id_2FF7( "ch_returntosender" );

                if ( var_0._id_428E._id_1820["counterKill"] )
                    var_2 _id_2FF7( "ch_counterc4" );

                if ( _func_0012( var_0._id_428E._id_1820["bulletPenetrationKill"] ) && var_0._id_428E._id_1820["bulletPenetrationKill"] )
                    var_2 _id_2FF7( "ch_howthe" );

                if ( var_0._id_428E._id_1820["chainKill"] )
                    var_2 _id_2FF7( "ch_dominos" );

                var_2 _id_2FF7( "ch_c4shot" );
            }
            else if ( _id_0454::_id_2453( var_0._id_3C9F, "claymore_" ) )
            {
                if ( _func_0012( var_0._id_293C["revenge"] ) )
                    var_2 _id_2FF7( "ch_breakbank" );

                var_2 _id_2FF7( "ch_claymoreshot" );

                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "ch_multiclaymore" );

                if ( var_0._id_428E._id_1820["returnToSender"] )
                    var_2 _id_2FF7( "ch_returntosender" );

                if ( var_0._id_428E._id_1820["counterKill"] )
                    var_2 _id_2FF7( "ch_counterclaymore" );

                if ( _func_0012( var_0._id_428E._id_1820["bulletPenetrationKill"] ) && var_0._id_428E._id_1820["bulletPenetrationKill"] )
                    var_2 _id_2FF7( "ch_howthe" );

                if ( var_0._id_428E._id_1820["chainKill"] )
                    var_2 _id_2FF7( "ch_dominos" );
            }
            else if ( _id_0454::_id_2453( var_0._id_3C9F, "bouncingbetty_" ) )
                var_2 _id_2FF7( "ch_bouncingbetty" );
            else if ( var_0._id_3C9F == "explodable_barrel" )
            {

            }
            else if ( var_0._id_3C9F == "destructible_car" )
                var_2 _id_2FF7( "ch_carbomb" );
            else if ( _id_0454::_id_2453( var_0._id_3C9F, "rpg_" ) || _id_0454::_id_2453( var_0._id_3C9F, "at4_" ) || _id_0454::_id_2453( var_0._id_3C9F, "iw5_smaw_" ) )
            {
                if ( var_2._id_1821[var_20] > 1 )
                    var_2 _id_2FF7( "ch_multirpg" );
            }
        }
    }
    else if ( _func_006C( var_0._id_3940, "MOD_MELEE" ) && !_func_006C( var_0._id_3C9F, "riotshield_mp" ) )
    {
        var_2 _id_16FA();
        var_2 _id_2FF7( "ch_knifevet" );
        var_2._id_01BC["meleeKillStreak"]++;

        if ( var_2._id_01BC["meleeKillStreak"] == 3 )
            var_2 _id_2FF7( "ch_slasher" );

        if ( var_2 _meth_80B1( "specialty_quieter" ) && var_2 _id_0454::_id_0536( "specialty_quieter" ) )
            var_2 _id_2FF7( "ch_deadsilence_pro" );

        var_25 = var_0._id_428E._id_081F[1];
        var_26 = var_2._id_0820[1];
        var_27 = _func_0052( var_25 - var_26 );

        if ( _func_0047( var_27 ) < 30 )
        {
            var_2 _id_2FF7( "ch_backstabber" );

            if ( _func_0012( var_2._id_0994 ) )
            {
                var_28 = var_2._id_0994;

                for ( var_30 = _func_00B7( var_28 ); _func_0012( var_30 ); var_30 = _func_00B8( var_28, var_30 ) )
                {
                    var_29 = var_28[var_30];

                    if ( var_29 != var_0._id_428E )
                        continue;

                    var_2 _id_2FF7( "ch_neverforget" );
                    break;
                }

                __asm_var_clear( 2 )
                __asm_var_clear( 0 )
            }
        }

        if ( !var_2 _id_2ED9() )
            var_2 _id_2FF7( "ch_survivor" );

        if ( _func_0012( var_2._id_21ED ) )
            var_0._id_428E _id_2FF7( "ch_infected" );

        if ( _func_0012( var_0._id_428E._id_2DB6 ) )
            var_2 _id_2FF7( "ch_plague" );

        var_19 = _id_0454::_id_1C59( var_0._id_3C9F );
        var_21 = _func_0025( var_0._id_3C9F );
        var_31 = var_21;

        for ( var_32 = _func_00B7( var_31 ); _func_0012( var_32 ); var_32 = _func_00B8( var_31, var_32 ) )
        {
            var_23 = var_31[var_32];

            switch ( var_23 )
            {
                case "tactical":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    if ( _func_0012( level._id_0E54["ch_marksman_" + var_19] ) )
                        var_2 _id_2FF7( "ch_marksman_" + var_19 );

                    if ( _func_0012( level._id_0E54["pr_marksman_" + var_19] ) )
                        var_2 _id_2FF7( "pr_marksman_" + var_19 );

                    break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else if ( _func_006C( var_0._id_3940, "MOD_MELEE" ) && _func_006C( var_0._id_3C9F, "riotshield_mp" ) )
    {
        var_2 _id_16FA();
        var_2 _id_2FF7( "ch_shieldvet" );
        var_2._id_01BC["shieldKillStreak"]++;

        if ( var_2._id_01BC["shieldKillStreak"] == 3 )
            var_2 _id_2FF7( "ch_smasher" );

        if ( _func_0012( var_2._id_18B0 ) )
            var_2 _id_2FF7( "ch_owned" );

        var_2 _id_2FF7( "ch_riot_kill" );
        var_25 = var_0._id_428E._id_081F[1];
        var_26 = var_2._id_0820[1];
        var_27 = _func_0052( var_25 - var_26 );

        if ( _func_0047( var_27 ) < 30 )
            var_2 _id_2FF7( "ch_backsmasher" );

        if ( !var_2 _id_2ED9() )
            var_2 _id_2FF7( "ch_survivor" );
    }
    else if ( _func_006C( var_0._id_3940, "MOD_IMPACT" ) )
    {
        if ( _id_0454::_id_2453( var_0._id_3C9F, "frag_" ) )
            var_2 _id_2FF7( "ch_thinkfast" );
        else if ( _id_0454::_id_2453( var_0._id_3C9F, "concussion_" ) )
            var_2 _id_2FF7( "ch_thinkfastconcussion" );
        else if ( _id_0454::_id_2453( var_0._id_3C9F, "flash_" ) )
            var_2 _id_2FF7( "ch_thinkfastflash" );

        if ( var_0._id_3C9F == "throwingknife_mp" )
        {
            if ( _func_0012( var_0._id_293C["revenge"] ) )
                var_2 _id_2FF7( "ch_atm" );

            if ( var_1 < var_2._id_1979 || var_1 < var_2._id_0FE2 )
                var_2 _id_2FF7( "ch_didyouseethat" );

            if ( _func_0012( var_2._id_18B0 ) )
                var_2 _id_2FF7( "ch_unbelievable" );

            var_2 _id_2FF7( "ch_carnie" );

            if ( _func_0012( var_0._id_428E._id_098D[var_2._id_1F28]._id_242B ) )
                var_2 _id_2FF7( "ch_its_personal" );

            if ( var_2 _meth_80B1( "specialty_fastoffhand" ) && var_2 _id_0454::_id_0536( "specialty_fastoffhand" ) )
                var_2 _id_2FF7( "ch_fastoffhand" );
        }

        var_21 = _func_0025( var_0._id_3C9F );
        var_19 = _id_0454::_id_1C59( var_0._id_3C9F );
        var_33 = var_21;

        for ( var_34 = _func_00B7( var_33 ); _func_0012( var_34 ); var_34 = _func_00B8( var_33, var_34 ) )
        {
            var_23 = var_33[var_34];

            switch ( var_23 )
            {
                case "m320":
                case "gp25":
                case "gl":
                    if ( _id_0454::_id_2453( var_0._id_3C9F, "alt_" ) )
                    {
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                        if ( _func_0012( level._id_0E54["ch_marksman_" + var_19] ) )
                            var_2 _id_2FF7( "ch_marksman_" + var_19 );

                        if ( _func_0012( level._id_0E54["pr_marksman_" + var_19] ) )
                            var_2 _id_2FF7( "pr_marksman_" + var_19 );

                        var_2 _id_2FF7( "ch_ouch" );
                    }

                    break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else if ( var_0._id_3940 == "MOD_HEAD_SHOT" )
    {
        var_18 = _id_0454::_id_1E5B( var_0._id_3C9F );
        _id_0E45( var_0, var_2, var_1, var_18 );

        switch ( var_18 )
        {
            case "weapon_smg":
                var_2 _id_2FF7( "ch_smg_kill" );
                var_2 _id_2FF7( "ch_expert_smg" );
                break;
            case "weapon_assault":
                var_2 _id_2FF7( "ch_ar_kill" );
                var_2 _id_2FF7( "ch_expert_assault" );
                break;
            case "weapon_shotgun":
                var_2 _id_2FF7( "ch_shotgun_kill" );
                break;
            case "weapon_dmr":
                break;
            case "weapon_sniper":
                var_2 _id_2FF7( "ch_sniper_kill" );
                break;
            case "weapon_pistol":
                var_2 _id_2FF7( "ch_handgun_kill" );
                break;
            case "weapon_machine_pistol":
                var_2 _id_2FF7( "ch_machine_pistols_kill" );
                break;
            case "weapon_lmg":
                var_2 _id_2FF7( "ch_lmg_kill" );
                var_2 _id_2FF7( "ch_expert_lmg" );
                break;
            default:
        }

        if ( _func_0012( var_0._id_293C["revenge"] ) )
            var_2 _id_2FF7( "ch_colorofmoney" );

        if ( _id_0454::_id_23C9( var_0._id_3C9F ) )
            var_2 _id_28A1();
        else if ( _id_0454::_id_2453( var_0._id_3C9F, "frag_" ) )
            var_2 _id_2FF7( "ch_thinkfast" );
        else if ( _id_0454::_id_2453( var_0._id_3C9F, "concussion_" ) )
            var_2 _id_2FF7( "ch_thinkfastconcussion" );
        else if ( _id_0454::_id_2453( var_0._id_3C9F, "flash_" ) )
            var_2 _id_2FF7( "ch_thinkfastflash" );
        else
        {
            var_19 = _id_0454::_id_1C59( var_0._id_3C9F );

            if ( _func_0012( level._id_0E54["ch_expert_" + var_19] ) )
                var_2 _id_2FF7( "ch_expert_" + var_19 );

            if ( _func_0012( level._id_0E54["pr_expert_" + var_19] ) )
                var_2 _id_2FF7( "pr_expert_" + var_19 );

            if ( _func_0012( level._id_0E54["ch_marksman_" + var_19] ) )
                var_2 _id_2FF7( "ch_marksman_" + var_19 );

            if ( _func_0012( level._id_0E54["pr_marksman_" + var_19] ) )
                var_2 _id_2FF7( "pr_marksman_" + var_19 );
        }
    }

    if ( ( var_0._id_3940 == "MOD_PISTOL_BULLET" || var_0._id_3940 == "MOD_RIFLE_BULLET" || var_0._id_3940 == "MOD_HEAD_SHOT" ) && !_id_0454::_id_2401( var_0._id_3C9F ) && !_id_0454::_id_23C9( var_0._id_3C9F ) )
    {
        var_21 = _func_0025( var_0._id_3C9F );
        var_19 = _id_0454::_id_1C59( var_0._id_3C9F );
        var_35 = var_21;

        for ( var_36 = _func_00B7( var_35 ); _func_0012( var_36 ); var_36 = _func_00B8( var_35, var_36 ) )
        {
            var_23 = var_35[var_36];

            switch ( var_23 )
            {
                case "acogsmg":
                case "acog":
                    var_23 = "acog";

                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "akimbo":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                case "eotechlmg":
                case "eotechsmg":
                case "eotech":
                    var_23 = "eotech";

                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "grip":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                case "heartbeat":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                case "hamrhybrid":
                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "hybrid":
                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "reflexlmg":
                case "reflexsmg":
                case "reflex":
                    var_23 = "reflex";

                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "rof":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                case "shotgun":
                    if ( _id_0454::_id_2453( var_0._id_3C9F, "alt_" ) )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "silencer01":
                case "silencer03":
                case "silencer02":
                case "silencer":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                case "thermalsmg":
                case "thermal":
                    var_23 = "thermal";

                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "vzscope":
                    if ( var_2 _meth_8109() )
                        var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );

                    break;
                case "xmags":
                    var_2 _id_2FF7( "ch_" + var_19 + "_" + var_23 );
                    break;
                default:
                    break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_2 _meth_80B1( "specialty_autospot" ) && var_2 _id_0454::_id_0536( "specialty_autospot" ) && ( var_2._id_2110 && var_2 _meth_8109() ) )
            var_2 _id_2FF7( "ch_autospot_pro" );

        if ( var_2 _meth_80B1( "specialty_bulletaccuracy" ) && var_2 _id_0454::_id_0536( "specialty_bulletaccuracy" ) && !var_2 _meth_8109() )
            var_2 _id_2FF7( "ch_bulletaccuracy_pro" );

        if ( var_2 _meth_80B1( "specialty_stalker" ) && var_2 _id_0454::_id_0536( "specialty_stalker" ) && var_2 _meth_8109() )
            var_2 _id_2FF7( "ch_stalker_pro" );

        if ( _func_0057( var_2._id_01A8, var_0._id_428E._id_01A8 ) < 65536 )
        {
            if ( var_2 _meth_80B1( "specialty_quieter" ) && var_2 _id_0454::_id_0536( "specialty_quieter" ) )
                var_2 _id_2FF7( "ch_deadsilence_pro" );
        }

        if ( var_2 _meth_80B1( "specialty_fastreload" ) && var_2 _id_0454::_id_0536( "specialty_fastreload" ) )
            var_2 _id_2FF7( "ch_sleightofhand_pro" );

        if ( var_2 _id_0454::_id_23A7( "specialty_marksman", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_marksman", var_19 ) && var_2 _id_0454::_id_0536( "specialty_marksman" ) && var_2 _meth_8109() )
            var_2 _id_2FF7( "ch_kickstop" );

        if ( var_0._id_428E._id_2176 == var_1 )
        {
            if ( var_0._id_428E._id_216A & level._id_2170 )
            {
                if ( var_2 _id_0454::_id_23A7( "specialty_bulletpenetration", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_bulletpenetration", var_19 ) && var_2 _id_0454::_id_0536( "specialty_bulletpenetration" ) )
                    var_2 _id_2FF7( "ch_xrayvision" );
            }
        }

        if ( var_2 _id_0454::_id_23A7( "specialty_bling", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_bling", var_19 ) && var_2 _id_0454::_id_0536( "specialty_bling" ) && var_21.size > 1 )
            var_2 _id_2FF7( "ch_blingbling" );

        if ( var_2 _id_0454::_id_23A7( "specialty_sharp_focus", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_sharp_focus", var_19 ) && var_2 _id_0454::_id_0536( "specialty_sharp_focus" ) && var_2._id_010C < var_2._id_0163 && _func_0012( var_2._id_0994 ) )
        {
            var_37 = var_2._id_0994;

            for ( var_38 = _func_00B7( var_37 ); _func_0012( var_38 ); var_38 = _func_00B8( var_37, var_38 ) )
            {
                var_29 = var_37[var_38];

                if ( var_29 == var_0._id_428E )
                {
                    var_2 _id_2FF7( "ch_unshakeable" );
                    break;
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( var_2 _id_0454::_id_23A7( "specialty_holdbreathwhileads", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_holdbreathwhileads", var_19 ) && var_2 _id_0454::_id_0536( "specialty_holdbreathwhileads" ) && ( var_2._id_2110 && var_2 _meth_8109() ) )
            var_2 _id_2FF7( "ch_holditrightthere" );

        if ( var_2 _id_0454::_id_23A7( "specialty_reducedsway", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_reducedsway", var_19 ) && var_2 _id_0454::_id_0536( "specialty_reducedsway" ) && var_2 _meth_8109() )
            var_2 _id_2FF7( "ch_swayless" );

        if ( var_2 _id_0454::_id_23A7( "specialty_longerrange", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_longerrange", var_19 ) && var_2 _id_0454::_id_0536( "specialty_longerrange" ) )
            var_2 _id_2FF7( "ch_longishshot" );

        if ( var_2 _id_0454::_id_23A7( "specialty_lightweight", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_lightweight", var_19 ) && var_2 _id_0454::_id_0536( "specialty_lightweight" ) )
            var_2 _id_2FF7( "ch_lightweight" );

        if ( var_2 _id_0454::_id_23A7( "specialty_moredamage", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_moredamage", var_19 ) && var_2 _id_0454::_id_0536( "specialty_moredamage" ) )
            var_2 _id_2FF7( "ch_moredamage" );
    }

    if ( var_0._id_3940 == "MOD_MELEE" )
    {
        var_19 = _id_0454::_id_1C59( var_0._id_3C9F );

        if ( var_2 _id_0454::_id_23A7( "specialty_fastermelee", var_19 ) && var_2 _id_0454::_id_23A6( "specialty_fastermelee", var_19 ) && var_2 _id_0454::_id_0536( "specialty_fastermelee" ) )
            var_2 _id_2FF7( "ch_coldsteel" );
    }

    if ( var_2 _meth_80B1( "specialty_quickdraw" ) && var_2 _id_0454::_id_0536( "specialty_quickdraw" ) && ( var_2._id_06E0 > 0 && var_2._id_06E0 < 3 ) )
        var_2 _id_2FF7( "ch_quickdraw_pro" );

    if ( var_2 _meth_80B1( "specialty_coldblooded" ) && var_2 _id_0454::_id_0536( "specialty_coldblooded" ) )
    {
        if ( level._id_3D7E )
        {
            var_39 = 0;
            var_40 = level._id_401C[_id_0454::_id_1D71( var_2._id_0278 )];

            for ( var_42 = _func_00B7( var_40 ); _func_0012( var_42 ); var_42 = _func_00B8( var_40, var_42 ) )
            {
                var_41 = var_40[var_42];

                switch ( var_41._id_4021 )
                {
                    case "counter":
                    case "remote_mortar":
                        continue;
                }

                var_39 = 1;
                break;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_39 )
                var_2 _id_2FF7( "ch_coldblooded_pro" );
        }
        else
        {
            var_43 = 0;
            var_44 = level._id_2EEE;

            for ( var_46 = _func_00B7( var_44 ); _func_0012( var_46 ); var_46 = _func_00B8( var_44, var_46 ) )
            {
                var_45 = var_44[var_46];

                if ( var_45 == var_2 )
                    continue;

                var_43 += level._id_0616[var_45._id_1F28];
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_43 > 0 )
                var_2 _id_2FF7( "ch_coldblooded_pro" );
        }
    }

    if ( var_2 _meth_80B1( "specialty_empimmune" ) && var_2 _id_0454::_id_0536( "specialty_empimmune" ) )
    {
        if ( level._id_3D7E )
        {
            var_47 = 0;
            var_48 = level._id_401C[_id_0454::_id_1D71( var_2._id_0278 )];

            for ( var_50 = _func_00B7( var_48 ); _func_0012( var_50 ); var_50 = _func_00B8( var_48, var_50 ) )
            {
                var_49 = var_48[var_50];

                if ( var_49._id_4021 != "counter" )
                    continue;

                var_47 = 1;
                break;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_47 || var_2 _id_0454::_id_23C6() )
                var_2 _id_2FF7( "ch_spygame" );
        }
        else if ( var_2._id_0129 || var_2 _id_0454::_id_23C6() )
            var_2 _id_2FF7( "ch_spygame" );
    }

    if ( _func_0012( var_0._id_428E._id_2425 ) && var_0._id_428E._id_2425 )
        var_2 _id_2FF7( "ch_bombplanter" );

    if ( _func_0012( var_0._id_428E._id_23C0 ) && var_0._id_428E._id_23C0 )
        var_2 _id_2FF7( "ch_bombdefender" );

    if ( _func_0012( var_0._id_428E._id_23A4 ) && var_0._id_428E._id_23A4 && ( !_func_0012( level._id_122E ) || !level._id_122E ) )
        var_2 _id_2FF7( "ch_bombdown" );

    if ( _func_0012( var_0._id_428E._id_43E1 ) && var_0._id_428E._id_43E1 )
        var_2 _id_2FF7( "ch_tacticaldeletion" );

    if ( var_2 _meth_80B1( "specialty_quickswap" ) && var_2 _id_0454::_id_0536( "specialty_quickswap" ) )
    {
        if ( _func_0012( var_2._id_25BE ) && _func_0020() - var_2._id_25BE < 3000 )
            var_2 _id_2FF7( "ch_quickswap" );
    }

    if ( var_2 _meth_80B1( "specialty_extraammo" ) && var_2 _id_0454::_id_0536( "specialty_extraammo" ) )
        var_2 _id_2FF7( "ch_extraammo" );

    if ( _func_008B( var_0._id_3940 ) )
    {
        switch ( var_0._id_3C9F )
        {
            case "semtex_mp":
            case "concussion_grenade_mp":
            case "emp_grenade_mp":
            case "flash_grenade_mp":
            case "mortar_shell_mp":
            case "thermobaric_grenade_mp":
            case "frag_grenade_mp":
                if ( var_2 _meth_80B1( "specialty_fastoffhand" ) && var_2 _id_0454::_id_0536( "specialty_fastoffhand" ) )
                    var_2 _id_2FF7( "ch_fastoffhand" );

                break;
        }
    }

    if ( var_2 _meth_80B1( "specialty_overkillpro" ) && var_2 _id_0454::_id_0536( "specialty_overkillpro" ) )
    {
        if ( var_2._id_3556 == var_0._id_3C9F )
        {
            var_21 = _func_0025( var_0._id_3C9F );

            if ( var_21.size > 0 )
                var_2 _id_2FF7( "ch_secondprimary" );
        }
    }

    if ( var_2 _meth_80B1( "specialty_stun_resistance" ) && var_2 _id_0454::_id_0536( "specialty_stun_resistance" ) )
    {
        if ( _func_0012( var_2._id_25A1 ) && _func_0020() - var_2._id_25A1 < 5000 )
            var_2 _id_2FF7( "ch_stunresistance" );
        else if ( _func_0012( var_2._id_2592 ) && _func_0020() - var_2._id_2592 < 5000 )
            var_2 _id_2FF7( "ch_stunresistance" );
    }

    if ( var_2 _meth_80B1( "specialty_selectivehearing" ) && var_2 _id_0454::_id_0536( "specialty_selectivehearing" ) )
        var_2 _id_2FF7( "ch_selectivehearing" );

    if ( var_2 _meth_80B1( "specialty_fastsprintrecovery" ) && var_2 _id_0454::_id_0536( "specialty_fastsprintrecovery" ) )
    {
        if ( _func_0012( var_2._id_25CC ) && _func_0020() - var_2._id_25CC < 3000 )
            var_2 _id_2FF7( "ch_fastsprintrecovery" );
    }
}

_id_0E45( var_0, var_1, var_2, var_3 )
{
    if ( !_id_0454::_id_23C9( var_0._id_3C9F ) )
        var_1 _id_16FA();

    if ( _id_0454::_id_2401( var_0._id_3C9F ) )
        return;

    if ( var_1._id_01BC["lastBulletKillTime"] == var_2 )
        var_1._id_01BC["bulletStreak"]++;
    else
        var_1._id_01BC["bulletStreak"] = 1;

    var_1._id_01BC["lastBulletKillTime"] = var_2;

    if ( !var_0._id_428F )
        var_1 _id_2FF7( "ch_hardlanding" );

    if ( !var_0._id_0992 )
        var_1._id_01BC["midairStreak"]++;

    if ( var_1._id_01BC["midairStreak"] == 2 )
        var_1 _id_2FF7( "ch_airborne" );

    if ( var_2 < var_0._id_428E._id_1979 )
        var_1 _id_2FF7( "ch_flashbangvet" );

    if ( var_2 < var_1._id_1979 )
        var_1 _id_2FF7( "ch_blindfire" );

    if ( var_2 < var_0._id_428E._id_0FE2 )
        var_1 _id_2FF7( "ch_concussionvet" );

    if ( var_2 < var_1._id_0FE2 )
        var_1 _id_2FF7( "ch_slowbutsure" );

    if ( var_1._id_01BC["bulletStreak"] == 2 )
    {
        if ( _func_0012( var_0._id_293C["headshot"] ) )
        {
            var_4 = var_1._id_2522;

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];

                if ( var_5._id_3DF3 != var_2 )
                    continue;

                if ( !_func_0012( var_0._id_293C["headshot"] ) )
                    continue;

                var_1 _id_2FF7( "ch_allpro" );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( var_3 == "weapon_sniper" )
            var_1 _id_2FF7( "ch_collateraldamage" );
    }

    if ( var_3 == "weapon_pistol" )
    {
        if ( _func_0012( var_0._id_428E._id_098D ) && _func_0012( var_0._id_428E._id_098D[var_1._id_1F28] ) )
        {
            if ( _func_0012( var_0._id_428E._id_098D[var_1._id_1F28]._id_242B ) )
                var_1 _id_2FF7( "ch_fastswap" );
        }
    }

    if ( !_func_0012( var_1._id_21F0 ) || !var_1._id_21F0 )
    {
        if ( var_0._id_0996 == "crouch" )
            var_1 _id_2FF7( "ch_crouchshot" );
        else if ( var_0._id_0996 == "prone" )
        {
            var_1 _id_2FF7( "ch_proneshot" );

            if ( var_3 == "weapon_sniper" )
                var_1 _id_2FF7( "ch_invisible" );
        }
    }

    if ( var_3 == "weapon_sniper" )
    {
        if ( _func_0012( var_0._id_293C["oneshotkill"] ) )
            var_1 _id_2FF7( "ch_ghillie" );
    }

    if ( _func_006C( var_0._id_3C9F, "silencer" ) )
        var_1 _id_2FF7( "ch_stealthvet" );
}

_id_0E4B( var_0 )
{
    var_1 = var_0._id_01C2;

    if ( var_1._id_43D3 )
    {
        var_2 = var_1._id_01BC["deaths"];
        var_3 = var_1._id_01BC["kills"];
        var_4 = 1000000;

        if ( var_2 > 0 )
            var_4 = var_3 / var_2;

        if ( var_4 >= 5.0 && var_3 >= 5.0 )
            var_1 _id_2FF7( "ch_starplayer" );

        if ( var_2 == 0 && _id_0454::_id_1E36() > 300000 )
            var_1 _id_2FF7( "ch_flawless" );

        if ( level._id_2DB1["all"].size < 3 )
            return;

        if ( var_1._id_01EF > 0 )
        {
            switch ( level._id_1AD1 )
            {
                case "dm":
                    if ( var_0._id_2DAE < 3 )
                    {
                        var_1 _id_2FF7( "ch_victor_dm" );
                        var_1 _id_2FF7( "ch_ffa_win" );
                    }

                    var_1 _id_2FF7( "ch_ffa_participate" );
                    break;
                case "war":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_war_win" );

                    var_1 _id_2FF7( "ch_war_participate" );
                    break;
                case "kc":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_kc_win" );

                    var_1 _id_2FF7( "ch_kc_participate" );
                    break;
                case "dd":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_dd_win" );

                    var_1 _id_2FF7( "ch_dd_participate" );
                    break;
                case "koth":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_koth_win" );

                    var_1 _id_2FF7( "ch_koth_participate" );
                    break;
                case "sab":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_sab_win" );

                    var_1 _id_2FF7( "ch_sab_participate" );
                    break;
                case "sd":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_sd_win" );

                    var_1 _id_2FF7( "ch_sd_participate" );
                    break;
                case "dom":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_dom_win" );

                    var_1 _id_2FF7( "ch_dom_participate" );
                    break;
                case "ctf":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_ctf_win" );

                    var_1 _id_2FF7( "ch_ctf_participate" );
                    break;
                case "tdef":
                    if ( var_0._id_44B2 )
                        var_1 _id_2FF7( "ch_tdef_win" );

                    var_1 _id_2FF7( "ch_tdef_participate" );
                    break;
            }
        }
    }
}

_id_0E4C( var_0 )
{
    if ( !var_0._id_44B2 )
        return;

    var_1 = var_0._id_01C2;

    if ( var_1._id_43D3 )
    {
        switch ( level._id_1AD1 )
        {
            case "war":
                if ( level._id_1FB0 )
                {
                    var_1 _id_2FF7( "ch_teamplayer_hc" );

                    if ( var_0._id_2DAE == 0 )
                        var_1 _id_2FF7( "ch_mvp_thc" );
                }
                else
                {
                    var_1 _id_2FF7( "ch_teamplayer" );

                    if ( var_0._id_2DAE == 0 )
                        var_1 _id_2FF7( "ch_mvp_tdm" );
                }

                break;
            case "sab":
                var_1 _id_2FF7( "ch_victor_sab" );
                break;
            case "sd":
                var_1 _id_2FF7( "ch_victor_sd" );
                break;
            case "hc":
            case "dm":
            case "ctf":
            case "koth":
            case "dom":
                break;
            default:
                break;
        }
    }
}

_id_2EC8( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_00F1( self ) )
        return;

    self endon( "disconnect" );

    if ( _func_0012( var_1 ) )
        var_1 endon( "disconnect" );

    wait 0.05;
    _id_0454::_id_43B0();
    var_6 = _func_00E3();
    var_6._id_428E = self;
    var_6._id_165B = var_0;
    var_6._id_0989 = var_1;
    var_6._id_2169 = var_2;
    var_6._id_3940 = var_3;
    var_6._id_3C9F = var_4;
    var_6._id_3855 = var_5;
    var_6._id_428F = var_6._id_428E _meth_810A();

    if ( _func_00F1( var_1 ) )
    {
        var_6._id_098F = _func_0012( var_6._id_0989._id_0148 );
        var_6._id_0992 = var_6._id_0989 _meth_810A();
        var_6._id_0996 = var_6._id_0989 _meth_806A();
    }
    else
    {
        var_6._id_098F = 0;
        var_6._id_0992 = 0;
        var_6._id_0996 = "stand";
    }

    _id_1515( "playerDamaged", var_6 );
}

_id_2EE3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self._id_081F = self _meth_8104();

    if ( _func_0012( var_1 ) )
        var_1._id_0820 = var_1 _meth_8104();

    self endon( "disconnect" );
    var_8 = _func_00E3();
    var_8._id_428E = self;
    var_8._id_165B = var_0;
    var_8._id_0989 = var_1;
    var_8._id_2169 = var_2;
    var_8._id_3940 = var_3;
    var_8._id_3C9F = var_4;
    var_8._id_3AC9 = var_5;
    var_8._id_3855 = var_6;
    var_8._id_3DF3 = _func_0020();
    var_8._id_293C = var_7;
    var_8._id_428F = var_8._id_428E _meth_810A();

    if ( _func_00F1( var_1 ) )
    {
        var_8._id_098F = _func_0012( var_8._id_0989._id_0148 );
        var_8._id_0992 = var_8._id_0989 _meth_810A();
        var_8._id_0996 = var_8._id_0989 _meth_806A();
    }
    else
    {
        var_8._id_098F = 0;
        var_8._id_0992 = 0;
        var_8._id_0996 = "stand";
    }

    _id_431B( var_8 );

    if ( _func_0012( var_1 ) && _id_0454::_id_2430( var_1 ) )
        var_1._id_2522[var_1._id_2522.size] = var_8;

    var_8._id_0989 notify( "playerKilledChallengesProcessed" );
}

_id_4273( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _func_00E3();
    var_7._id_41D5 = var_1;
    var_7._id_428E = var_0;
    var_7._id_165B = var_2;
    var_7._id_0989 = var_3;
    var_7._id_2169 = var_4;
    var_7._id_3940 = var_5;
    var_7._id_3C9F = var_6;
    var_7._id_3DF3 = _func_0020();

    if ( _func_0012( var_3 ) && _func_00F1( var_3 ) && ( !_func_0012( var_0 ) || var_3 != var_0 ) && !_id_0454::_id_2401( var_6 ) )
    {
        var_3 _id_04B6::_id_1E8E( "vehicleDestroyed" );

        switch ( var_6 )
        {
            case "stinger_mp":
                if ( _func_0012( var_1._id_20C3 ) && ( var_1._id_20C3 == "flares" || var_1._id_20C3 == "littlebird" || var_1._id_20C3 == "helicopter" || var_1._id_20C3 == "airdrop" ) )
                    var_3 _id_2FF7( "pr_expert_stinger" );

                var_3 _id_2FF7( "ch_marksman_stinger" );
                var_3 _id_2FF7( "pr_marksman_stinger" );
                break;
            default:
                var_8 = _id_0454::_id_1C59( var_6 );

                if ( _func_0012( level._id_0E54["ch_marksman_" + var_8] ) )
                    var_3 _id_2FF7( "ch_marksman_" + var_8 );

                if ( _func_0012( level._id_0E54["pr_marksman_" + var_8] ) )
                    var_3 _id_2FF7( "pr_marksman_" + var_8 );

                break;
        }

        switch ( var_6 )
        {
            case "javelin_mp":
            case "iw5_smaw_mp":
            case "stinger_mp":
                if ( var_3 _meth_80B1( "specialty_fasterlockon" ) && var_3 _id_0454::_id_0536( "specialty_fasterlockon" ) )
                    var_3 _id_2FF7( "ch_fasterlockon" );

                break;
        }

        if ( var_3 _meth_80B1( "specialty_blindeye" ) && var_3 _id_0454::_id_0536( "specialty_blindeye" ) )
        {
            var_9 = 1;

            if ( _func_0012( var_3._id_3384 ) && var_3._id_3384 )
                var_9 = 0;

            if ( _func_0012( var_3._id_3A6E ) && var_3._id_3A6E )
                var_9 = 0;

            if ( var_9 )
                var_3 _id_2FF7( "ch_blindeye_pro" );
        }
    }
}

_id_431B( var_0 )
{
    if ( _func_0012( var_0._id_0989 ) )
        var_0._id_0989 endon( "disconnect" );

    self._id_2FFA = 1;
    wait 0.05;
    _id_0454::_id_43B0();
    _id_1515( "playerKilled", var_0 );
    self._id_2FFA = undefined;
}

_id_2EC2()
{
    var_0 = _func_00E3();
    var_0._id_01C2 = self;
    _id_1515( "playerAssist", var_0 );
}

_id_415F( var_0 )
{
    self endon( "disconnect" );
    wait 0.05;
    _id_0454::_id_43B0();
    var_1 = _func_00E3();
    var_1._id_01C2 = self;
    var_1._id_1FB3 = var_0;
    _id_1515( "playerHardpoint", var_1 );
}

_id_32BA()
{
    _id_1515( "roundBegin" );
}

_id_32BC( var_0 )
{
    var_1 = _func_00E3();

    if ( level._id_3D7E )
    {
        var_2 = "allies";

        for ( var_3 = 0; var_3 < level._id_2DB1[var_2].size; var_3++ )
        {
            var_1._id_01C2 = level._id_2DB1[var_2][var_3];
            var_1._id_44B2 = var_2 == var_0;
            var_1._id_2DAE = var_3;
            _id_1515( "roundEnd", var_1 );
        }

        var_2 = "axis";

        for ( var_3 = 0; var_3 < level._id_2DB1[var_2].size; var_3++ )
        {
            var_1._id_01C2 = level._id_2DB1[var_2][var_3];
            var_1._id_44B2 = var_2 == var_0;
            var_1._id_2DAE = var_3;
            _id_1515( "roundEnd", var_1 );
        }
    }
    else
    {
        for ( var_3 = 0; var_3 < level._id_2DB1["all"].size; var_3++ )
        {
            var_1._id_01C2 = level._id_2DB1["all"][var_3];
            var_1._id_44B2 = _func_0012( var_0 ) && _func_00F1( var_0 ) && var_1._id_01C2 == var_0;
            var_1._id_2DAE = var_3;
            _id_1515( "roundEnd", var_1 );
        }
    }
}

_id_1515( var_0, var_1 )
{
    if ( !_id_27FC() )
        return;

    if ( _func_001D( "disable_challenges" ) > 0 )
        return;

    if ( !_func_0012( level._id_2908[var_0] ) )
        return;

    if ( _func_0012( var_1 ) )
    {
        for ( var_2 = 0; var_2 < level._id_2908[var_0].size; var_2++ )
            thread [[ level._id_2908[var_0][var_2] ]]( var_1 );
    }
    else
    {
        for ( var_2 = 0; var_2 < level._id_2908[var_0].size; var_2++ )
            thread [[ level._id_2908[var_0][var_2] ]]();
    }
}

_id_2987()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "sprint_begin" );
        self._id_3ACE = 0;
        thread _id_2988();
        _id_2986();

        if ( self _meth_80B1( "specialty_longersprint" ) && _id_0454::_id_0536( "specialty_longersprint" ) )
            _id_2FF7( "ch_longersprint_pro", _func_0045( self._id_3ACE / 12 ) );
    }
}

_id_2986()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "sprint_end" );
    var_0 = self._id_01A8;

    for (;;)
    {
        wait 0.1;
        self._id_3ACE += _func_0055( self._id_01A8, var_0 );
        var_0 = self._id_01A8;
    }
}

_id_2988()
{
    level endon( "game_ended" );
    self endon( "spawned_player" );
    self endon( "death" );
    self endon( "disconnect" );
    var_0 = _func_0020();
    self waittill( "sprint_end" );
    var_1 = _func_0045( _func_0020() - var_0 );
    _id_0454::_id_21D3( "sprinttime", var_1 );
    self._id_25CC = _func_0020();
}

_id_296C()
{
    self endon( "disconnect" );
    self._id_01BC["midairStreak"] = 0;

    for (;;)
    {
        if ( !_func_00E5( self ) )
        {
            self waittill( "spawned_player" );
            continue;
        }

        if ( !self _meth_810A() )
        {
            self._id_01BC["midairStreak"] = 0;
            var_0 = self._id_01A8[2];

            while ( !self _meth_810A() && _func_00E5( self ) )
            {
                if ( self._id_01A8[2] > var_0 )
                    var_0 = self._id_01A8[2];

                wait 0.05;
            }

            self._id_01BC["midairStreak"] = 0;
            var_1 = var_0 - self._id_01A8[2];

            if ( var_1 < 0 )
                var_1 = 0;

            if ( var_1 / 12.0 > 15 && _func_00E5( self ) )
                _id_2FF7( "ch_basejump" );

            if ( var_1 / 12.0 > 30 && !_func_00E5( self ) )
                _id_2FF7( "ch_goodbye" );
        }

        wait 0.05;
    }
}

_id_25B5()
{
    if ( !_id_27FC() )
        return;

    if ( !self._id_43D3 )
        return;

    if ( self._id_3D86 > 0 )
        return;

    _id_2FF7( "ch_lastmanstanding" );
}

_id_2960()
{
    self endon( "disconnect" );

    for (;;)
    {
        var_0 = _id_0362::_id_4364( "bomb_planted", "bomb_defused" );

        if ( !_func_0012( var_0 ) )
            continue;

        if ( var_0 == "bomb_planted" )
        {
            _id_2FF7( "ch_saboteur" );
            continue;
        }

        if ( var_0 == "bomb_defused" )
            _id_2FF7( "ch_hero" );
    }
}

_id_2977()
{
    for (;;)
    {
        self waittill( "spawned_player" );
        thread _id_3C94();
    }
}

_id_3C94()
{
    self endon( "death" );
    self endon( "disconnect" );
    wait 300;

    if ( _func_0012( self ) )
        _id_2FF7( "ch_survivalist" );
}

_id_298C()
{
    self endon( "disconnect" );
    self._id_01BC["airstrikeStreak"] = 0;
    self._id_01BC["meleeKillStreak"] = 0;
    self._id_01BC["shieldKillStreak"] = 0;
    thread _id_297A();

    for (;;)
    {
        self waittill( "death" );
        self._id_01BC["airstrikeStreak"] = 0;
        self._id_01BC["meleeKillStreak"] = 0;
        self._id_01BC["shieldKillStreak"] = 0;
    }
}

_id_297A()
{
    thread _id_297C( "destroyed_explosive" );
    thread _id_297C( "begin_airstrike" );
    thread _id_297C( "destroyed_car" );
    thread _id_297C( "destroyed_helicopter" );
    thread _id_297C( "used_uav" );
    thread _id_297C( "used_directional_uav" );
    thread _id_297C( "used_counter_uav" );
    thread _id_297C( "used_airdrop" );
    thread _id_297C( "used_emp" );
    thread _id_297C( "used_nuke" );
    thread _id_297C( "crushed_enemy" );
    self waittill( "disconnect" );
    self notify( "destroyed_explosive" );
    self notify( "begin_airstrike" );
    self notify( "destroyed_car" );
    self notify( "destroyed_helicopter" );
}

_id_297C( var_0 )
{
    for (;;)
    {
        self waittill( var_0 );

        if ( !_func_0012( self ) )
            return;

        _id_297B( var_0 );
    }
}

_id_297B( var_0 )
{
    switch ( var_0 )
    {
        case "begin_airstrike":
            self._id_01BC["airstrikeStreak"] = 0;
            break;
        case "destroyed_explosive":
            if ( self _meth_80B1( "specialty_detectexplosive" ) && _id_0454::_id_0536( "specialty_detectexplosive" ) )
                _id_2FF7( "ch_detectexplosives_pro" );

            _id_2FF7( "ch_backdraft" );
            break;
        case "destroyed_helicopter":
            _id_2FF7( "ch_flyswatter" );
            break;
        case "destroyed_car":
            _id_2FF7( "ch_vandalism" );
            break;
        case "crushed_enemy":
            _id_2FF7( "ch_heads_up" );

            if ( _func_0012( self._id_18B0 ) )
                _id_2FF7( "ch_droppincrates" );

            break;
    }
}

_id_200E()
{
    if ( !_func_00E5( self ) )
        return;

    if ( !_id_27FC() )
        return;

    if ( !_id_0454::_id_30C5() )
        return;

    thread _id_321A();
    self notify( "healed" );

    if ( _func_0012( self._id_2594 ) && self._id_2594 )
    {
        self._id_2010++;

        if ( self._id_2010 >= 5 )
            _id_2FF7( "ch_invincible" );
    }
}

_id_321A()
{
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "damage" );
    wait 1;
    self._id_0CDD = 0;
}

_id_2EF6()
{
    self._id_0CDD = 0;
    self._id_2010 = 0;
    self._id_01BC["MGStreak"] = 0;
}

_id_2ECA()
{
    self._id_0CDD = 0;
    self._id_2010 = 0;
    self._id_01BC["MGStreak"] = 0;
}

_id_2399()
{
    var_0 = self._id_010C / self._id_0163;
    return var_0 <= level._id_200A;
}

_id_2FF7( var_0, var_1, var_2 )
{
    if ( !_id_27FC() )
        return;

    if ( level._id_2EEE.size < 2 )
        return;

    if ( !_id_0454::_id_30C5() )
        return;

    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    if ( !_func_006C( var_0, "_daily" ) && !_func_006C( var_0, "_weekly" ) && self _meth_80B1( "tier_90" ) )
    {
        thread _id_2FF7( var_0 + "_daily", var_1, var_2 );
        thread _id_2FF7( var_0 + "_weekly", var_1, var_2 );
    }

    var_3 = _id_1C71( var_0 );

    if ( var_3 == 0 )
        return;

    if ( var_3 > level._id_0E54[var_0]["targetval"].size )
        return;

    var_4 = _id_0480::_id_0E46( var_0 );

    if ( _func_0012( var_2 ) && var_2 )
        var_5 = var_1;
    else
        var_5 = var_4 + var_1;

    var_6 = level._id_0E54[var_0]["targetval"][var_3];

    if ( var_5 >= var_6 )
    {
        var_7 = 1;
        var_5 = var_6;
    }
    else
        var_7 = 0;

    if ( var_4 < var_5 )
        _id_0480::_id_0E4D( var_0, var_5 );

    if ( var_7 )
    {
        thread _id_1EAE( var_0, var_3 );
        _id_044A::_id_26F7( var_0, var_3 );

        if ( !_func_0012( self._id_0E57 ) )
            self._id_0E57 = [];

        var_8 = 0;
        var_9 = self._id_0E57;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];

            if ( var_10 == var_0 )
                var_8 = 1;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( !var_8 )
            self._id_0E57[self._id_0E57.size] = var_0;

        var_3++;
        _id_0480::_id_0E4E( var_0, var_3 );
        self._id_0E53[var_0] = var_3;
        thread _id_047F::_id_0E58( var_0 );
    }
}

_id_1EAE( var_0, var_1 )
{
    self endon( "disconnect" );
    wait 0.25;
    _id_048D::_id_1EAD( "challenge", level._id_0E54[var_0]["reward"][var_1], undefined, undefined, var_0 );
}

_id_1D32( var_0, var_1 )
{
    return _func_00BA( "mp/unlockTable.csv", 0, var_0, 4 + var_1 );
}

_id_1E57( var_0, var_1 )
{
    return _func_00BA( "mp/statsTable.csv", 4, var_0, 11 + var_1 );
}

_id_27A7( var_0 )
{
    if ( _func_00BA( "mp/allChallengesTable.csv", 0, "ch_" + var_0 + "_mastery", 1 ) == "" )
        return;

    var_1 = 0;

    for ( var_2 = 0; var_2 <= 10; var_2++ )
    {
        var_3 = _id_1E57( var_0, var_2 );

        if ( var_3 == "" )
            continue;

        if ( _id_046E::_id_239E( var_0, var_3 ) )
            var_1++;
    }

    _id_2FF7( "ch_" + var_0 + "_mastery", var_1, 1 );
}

_id_23B3( var_0, var_1 )
{
    var_2 = _func_00BB( "mp/allChallengesTable.csv", var_1, 8 );

    if ( var_2 != "" )
    {
        var_3 = _id_1C71( var_2 );

        if ( var_3 > 1 )
            return 1;
    }

    var_4 = _func_00BB( "mp/allChallengesTable.csv", var_1, 6 );

    if ( var_4 != "" )
    {
        var_5 = _id_048D::_id_1DB9();

        if ( var_5 < _func_0045( var_4 ) )
            return 0;
    }

    var_6 = _func_00BB( "mp/allChallengesTable.csv", var_1, 7 );

    if ( var_6 != "" )
    {
        var_7 = _id_1C71( var_6 );

        if ( var_7 <= 1 )
            return 0;
    }

    return 1;
}

_id_40BD()
{
    self._id_0E53 = [];
    self endon( "disconnect" );

    if ( !_id_27FC() )
        return;

    if ( !self _meth_80B1( "challenges" ) )
        return;

    var_0 = 0;
    var_1 = level._id_0E54;

    for ( var_9 = _func_00B7( var_1 ); _func_0012( var_9 ); var_9 = _func_00B8( var_1, var_9 ) )
    {
        var_2 = var_1[var_9];
        var_0++;

        if ( var_0 % 40 == 0 )
            wait 0.05;

        self._id_0E53[var_9] = 0;

        if ( var_2["type"] == 1 )
        {
            var_3 = _id_0480::_id_1C94( var_9 );

            if ( var_3 == "" )
                continue;
        }
        else if ( var_2["type"] == 2 )
        {
            var_4 = _id_0480::_id_1E67( var_9 );

            if ( var_4 == "" )
                continue;
        }
        else
        {
            var_5 = var_2["index"];

            if ( _func_0012( var_2["weapon"] ) )
            {
                if ( !_id_23B3( var_9, var_5 ) )
                    continue;

                var_6 = var_2["weapon"];

                if ( !self _meth_80B1( var_6 ) )
                    continue;

                if ( _func_0012( var_2["attachment"] ) )
                {
                    if ( !_id_046E::_id_239E( var_6, var_2["attachment"] ) )
                        continue;
                }
            }
            else if ( _func_0012( var_2["killstreak"] ) )
            {
                if ( !_id_23B3( var_9, var_5 ) )
                    continue;

                var_7 = var_2["killstreak"];

                if ( _func_0012( var_7 ) )
                {
                    if ( !self _meth_80B6( "killstreakUnlocked", var_7 ) )
                        continue;
                }
            }
            else
            {
                if ( !_id_23B3( var_9, var_5 ) )
                    continue;

                if ( _func_0012( var_2["requirement"] ) && !self _meth_80B1( var_2["requirement"] ) )
                    continue;
            }
        }

        var_8 = _id_0480::_id_0E47( var_9 );

        if ( var_8 == 0 )
        {
            _id_0480::_id_0E4E( var_9, 1 );
            var_8 = 1;
        }

        self._id_0E53[var_9] = var_8;
    }

    __asm_var_clear( 8 )
}

_id_23F2( var_0 )
{
    return _func_00BA( "mp/unlockTable.csv", 0, var_0, 0 ) != "";
}

_id_1C70( var_0 )
{
    return _func_00BA( "mp/allChallengesTable.csv", 0, var_0, 5 );
}

_id_1C72( var_0 )
{
    return _func_00BA( "mp/challengeTable.csv", 8, var_0, 4 );
}

_id_1E33( var_0, var_1 )
{
    return _func_00BA( var_0, 0, var_1, 1 );
}

_id_248B( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    var_1 = _id_1C70( var_0 );

    if ( _func_0012( var_1 ) && var_1 == "riotshield" )
        return 1;

    var_2 = _func_0070( var_0, "_" );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];

        if ( var_4 == "iw5" || var_4 == "iw6" )
            var_4 = var_2[var_3] + "_" + var_2[var_3 + 1];

        if ( _id_046E::_id_247D( var_4, 0 ) || _id_046E::_id_247F( var_4, 0 ) )
            return 1;
    }

    return 0;
}

_id_1E5D( var_0 )
{
    var_1 = "ch_";

    if ( _func_006C( var_0, "ch_marksman_" ) )
        var_1 = "ch_marksman_";
    else if ( _func_006C( var_0, "ch_expert_" ) )
        var_1 = "ch_expert_";
    else if ( _func_006C( var_0, "pr_marksman_" ) )
        var_1 = "pr_marksman_";
    else if ( _func_006C( var_0, "pr_expert_" ) )
        var_1 = "pr_expert_";

    var_2 = _func_006E( var_0, var_1.size, var_0.size );
    var_3 = _func_0070( var_2, "_" );
    var_2 = undefined;

    if ( var_3[0] == "iw5" || var_3[0] == "iw6" )
        var_2 = var_3[0] + "_" + var_3[1];
    else
        var_2 = var_3[0];

    return var_2;
}

_id_1E56( var_0 )
{
    var_1 = "ch_";

    if ( _func_006C( var_0, "ch_marksman_" ) )
        var_1 = "ch_marksman_";
    else if ( _func_006C( var_0, "ch_expert_" ) )
        var_1 = "ch_expert_";
    else if ( _func_006C( var_0, "pr_marksman_" ) )
        var_1 = "pr_marksman_";
    else if ( _func_006C( var_0, "pr_expert_" ) )
        var_1 = "pr_expert_";

    var_2 = _func_006E( var_0, var_1.size, var_0.size );
    var_3 = _func_0070( var_2, "_" );
    var_4 = undefined;

    if ( _func_0012( var_3[2] ) && _id_0454::_id_239D( var_3[2] ) )
        var_4 = var_3[2];

    return var_4;
}

_id_2400( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    var_1 = _id_1C70( var_0 );

    if ( _func_0012( var_1 ) && ( var_1 == "killstreaks_assault" || var_1 == "killstreaks_support" ) )
        return 1;

    return 0;
}

_id_1D0D( var_0 )
{
    var_1 = "ch_";
    var_2 = _func_006E( var_0, var_1.size, var_0.size );

    if ( var_2 == "assault_streaks" || var_2 == "support_streaks" )
        var_2 = undefined;

    return var_2;
}

_id_0E52( var_0, var_1, var_2 )
{
    var_3 = _func_00BA( var_0, 0, var_1, 9 + ( var_2 - 1 ) * 2 );
    return _func_0045( var_3 );
}

_id_0E51( var_0, var_1, var_2 )
{
    var_3 = _func_00BA( var_0, 0, var_1, 10 + ( var_2 - 1 ) * 2 );
    return _func_0045( var_3 );
}

_id_0D1B( var_0, var_1 )
{
    var_2 = 0;
    var_3 = 0;
    var_4 = _func_00BB( var_0, 0, 0 );

    for ( var_2 = 1; var_4 != ""; var_2++ )
    {
        level._id_0E54[var_4] = [];
        level._id_0E54[var_4]["index"] = var_2 - 1;
        level._id_0E54[var_4]["type"] = var_1;
        level._id_0E54[var_4]["targetval"] = [];
        level._id_0E54[var_4]["reward"] = [];

        if ( _id_248B( var_4 ) )
        {
            var_5 = _id_1E5D( var_4 );
            var_6 = _id_1E56( var_4 );

            if ( _func_0012( var_5 ) )
                level._id_0E54[var_4]["weapon"] = var_5;

            if ( _func_0012( var_6 ) )
                level._id_0E54[var_4]["attachment"] = var_6;
        }
        else if ( _id_2400( var_4 ) )
        {
            var_7 = _id_1D0D( var_4 );

            if ( _func_0012( var_7 ) )
                level._id_0E54[var_4]["killstreak"] = var_7;
        }

        for ( var_8 = 1; var_8 < 11; var_8++ )
        {
            var_9 = _id_0E52( var_0, var_4, var_8 );
            var_10 = _id_0E51( var_0, var_4, var_8 );

            if ( var_9 == 0 )
                break;

            level._id_0E54[var_4]["targetval"][var_8] = var_9;
            level._id_0E54[var_4]["reward"][var_8] = var_10;
            var_3 += var_10;
        }

        var_4 = _func_00BB( var_0, var_2, 0 );
    }

    return _func_0045( var_3 );
}

_id_0D1A()
{
    level._id_0E54 = [];
    var_0 = 0;
    var_0 += _id_0D1B( "mp/allChallengesTable.csv", 0 );
    var_0 += _id_0D1B( "mp/dailychallengesTable.csv", 1 );
    var_0 += _id_0D1B( "mp/weeklychallengesTable.csv", 2 );
    var_1 = _func_00BB( "mp/challengeTable.csv", 0, 4 );

    for ( var_2 = 1; var_1 != ""; var_2++ )
    {
        var_3 = _func_00BB( var_1, 0, 0 );

        for ( var_4 = 1; var_3 != ""; var_4++ )
        {
            var_5 = _func_00BA( var_1, 0, var_3, 1 );

            if ( var_5 != "" )
                level._id_0E54[var_3]["requirement"] = var_5;

            var_3 = _func_00BB( var_1, var_4, 0 );
        }

        var_1 = _func_00BB( "mp/challengeTable.csv", var_2, 4 );
    }
}

_id_2980()
{
    self endon( "disconnect" );
    level endon( "game_end" );

    for (;;)
    {
        if ( !_id_27FC() )
            return;

        self waittill( "process", var_0 );
        _id_2FF7( var_0 );
    }
}

_id_2976()
{
    self endon( "disconnect" );
    level endon( "game_end" );

    for (;;)
    {
        self waittill( "got_killstreak", var_0 );

        if ( !_func_0012( var_0 ) )
            continue;

        switch ( var_0 )
        {
            case 3:
                _id_04B6::_id_1E8E( "3streak" );
                break;
            case 4:
                _id_04B6::_id_1E8E( "4streak" );
                break;
            case 5:
                _id_04B6::_id_1E8E( "5streak" );
                break;
            case 6:
                _id_04B6::_id_1E8E( "6streak" );
                break;
            case 7:
                _id_04B6::_id_1E8E( "7streak" );
                break;
            case 8:
                _id_04B6::_id_1E8E( "8streak" );
                break;
            case 9:
                _id_04B6::_id_1E8E( "9streak" );
                break;
            case 10:
                _id_04B6::_id_1E8E( "10streak" );
                break;
            default:
                break;
        }

        if ( var_0 == 10 && self._id_2530.size == 0 )
        {
            _id_2FF7( "ch_theloner" );
            continue;
        }

        if ( var_0 == 9 )
        {
            if ( _func_0012( self._id_2530[7] ) && _func_0012( self._id_2530[8] ) && _func_0012( self._id_2530[9] ) )
                _id_2FF7( "ch_6fears7" );
        }
    }
}

_id_2974()
{
    self endon( "disconnect" );
    level endon( "game_end" );

    for (;;)
    {
        self waittill( "destroyed_killstreak", var_0 );

        if ( self _meth_80B1( "specialty_blindeye" ) && _id_0454::_id_0536( "specialty_blindeye" ) )
            _id_2FF7( "ch_blindeye_pro" );

        if ( _func_0012( var_0 ) && var_0 == "stinger_mp" )
        {
            _id_2FF7( "ch_marksman_stinger" );
            _id_2FF7( "pr_marksman_stinger" );
        }
    }
}

_id_1AEE( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "hijacker_airdrop":
            _id_2FF7( "ch_smoothcriminal" );
            break;
        case "hijacker_airdrop_mega":
            _id_2FF7( "ch_poolshark" );
            break;
        case "wargasm":
            _id_2FF7( "ch_wargasm" );
            break;
        case "weapon_assault":
            _id_2FF7( "ch_surgical_assault" );
            break;
        case "weapon_smg":
            _id_2FF7( "ch_surgical_smg" );
            break;
        case "weapon_lmg":
            _id_2FF7( "ch_surgical_lmg" );
            break;
        case "weapon_dmr":
            break;
        case "weapon_sniper":
            _id_2FF7( "ch_surgical_sniper" );
            break;
        case "shield_damage":
            if ( !_id_0454::_id_23F6() )
                _id_2FF7( "ch_shield_damage", var_1 );

            break;
        case "shield_bullet_hits":
            if ( !_id_0454::_id_23F6() )
                _id_2FF7( "ch_shield_bullet", var_1 );

            break;
        case "shield_explosive_hits":
            if ( !_id_0454::_id_23F6() )
                _id_2FF7( "ch_shield_explosive", var_1 );

            break;
    }
}

_id_2ED9()
{
    var_0 = self _meth_8140();
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];

        if ( self _meth_812E( var_2 ) )
            return 1;

        var_3 = _func_009E( var_2 );

        if ( !_func_0012( var_3 ) || var_3 == "none" )
            continue;

        if ( self _meth_812E( var_3 ) )
            return 1;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return 0;
}

_id_295D()
{
    self endon( "disconnect" );
    self._id_06E0 = 0.0;

    for (;;)
    {
        if ( self _meth_8109() == 1 )
            self._id_06E0 += 0.05;
        else
            self._id_06E0 = 0.0;

        wait 0.05;
    }
}

_id_2973()
{
    self endon( "disconnect" );
    self._id_2110 = 0;

    for (;;)
    {
        self waittill( "hold_breath" );
        self._id_2110 = 1;
        self waittill( "release_breath" );
        self._id_2110 = 0;
    }
}

_id_2978()
{
    self endon( "disconnect" );
    self._id_278B = 0;

    for (;;)
    {
        self waittill( "jumped" );
        var_0 = self _meth_80F3();
        _id_0362::_id_4385( "weapon_change", 1 );
        var_1 = self _meth_80F3();

        if ( var_1 == "none" )
            self._id_278B = 1;
        else
            self._id_278B = 0;

        if ( self._id_278B )
        {
            if ( self _meth_80B1( "specialty_fastmantle" ) && _id_0454::_id_0536( "specialty_fastmantle" ) )
                _id_2FF7( "ch_fastmantle" );

            _id_0362::_id_4385( "weapon_change", 1 );
            var_1 = self _meth_80F3();

            if ( var_1 == var_0 )
                self._id_278B = 0;
        }
    }
}

_id_2995()
{
    self endon( "disconnect" );
    var_0 = self _meth_80F3();

    for (;;)
    {
        self waittill( "weapon_change", var_1 );

        if ( var_1 == "none" )
            continue;

        if ( var_1 == var_0 )
            continue;

        if ( _id_0454::_id_2401( var_1 ) )
            continue;

        if ( var_1 == "briefcase_bomb_mp" || var_1 == "briefcase_bomb_defuse_mp" )
            continue;

        var_2 = _func_009B( var_1 );

        if ( var_2 != "primary" )
            continue;

        self._id_25BE = _func_0020();
    }
}

_id_296F()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "flashbang", var_0, var_1, var_2, var_3 );

        if ( self == var_3 )
            continue;

        self._id_25A1 = _func_0020();
    }
}

_id_2962()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "concussed", var_0 );

        if ( self == var_0 )
            continue;

        self._id_2592 = _func_0020();
    }
}

_id_2979()
{
    self endon( "disconnect" );

    for (;;)
    {
        _id_0362::_id_435E( "triggered_mine", "triggered_claymore", "triggered_ims" );
        thread _id_431E();
    }
}

_id_431E()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait( level._id_12FF + 2 );
    _id_2FF7( "ch_delaymine" );
}
