
init()
{
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "warmachine", ::_id_F7A7, undefined );
}

_id_F7A7( var_0 )
{
    if ( getdvarint( "#x3882670a2685b1355", 1 ) == 0 )
    {
        scripts\mp\_hud_message::_id_DCA2( "KILLSTREAKS/UNAVAILABLE" );
        return 0;
    }

    if ( isdefined( level._id_8DEB ) )
    {
        if ( !level [[ level._id_8DEB ]]( var_0 ) )
            return 0;
    }

    if ( isdefined( level._id_8DC6 ) )
    {
        if ( !level [[ level._id_8DC6 ]]( var_0 ) )
            return 0;
    }

    if ( self._id_0133.basename == "s4_mg_streak_mp" )
    {
        self notify( "non_temp_weapon_switch" );
        self waittill( "deathmachine_ended" );
    }

    var_1 = makeweapon( "s4_la_walpha2_mp" );
    self _meth_819D( var_1 );
    var_2 = scripts\engine\_utility::_id_F082( isdefined( self.pers["wmStreakAmmo"] ), self.pers["wmStreakAmmo"], wmgetclipsize() );
    self setweaponammoclip( var_1, var_2 );
    self _meth_83B6( var_1, 0 );
    _id_09C3::_id_0D90( var_1 );
    thread _id_07F8::killstreak_warmachine_music();
    self _meth_80B1();

    if ( scripts\cp_mp\utility\killstreak_utility::shoulddisablekillstreakweaponswitch() )
        self _meth_80B3();

    var_3 = isdefined( self.pers["wmStreakAmmo"] );

    if ( !var_3 )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "teamPlayerCardSplash" ) )
            level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "teamPlayerCardSplash" ) ]]( "used_warmachine", var_0.owner );

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "playKillstreakDeployDialog" ) )
            level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "playKillstreakDeployDialog" ) ]]( self, var_0._id_EA12 );
    }

    if ( isdefined( var_2 ) && var_2 <= 3 )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "trySayLocalSound" ) )
            level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "trySayLocalSound" ) ]]( self, "warmachine_low" );
    }
    else if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "playKillstreakDeployDialog" ) )
        level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "playKillstreakDeployDialog" ) ]]( self, var_0._id_EA12 );

    thread _id_A154( var_0, var_1 );

    while ( var_1 != self _meth_8126() )
    {
        if ( scripts\mp\utility\_game::_id_875D() && self _meth_81A4( var_1 ) )
            _id_09C3::_id_0D90( var_1 );

        waitframe;
    }

    thread _id_A151();
    thread _id_10A8C( var_1 );
    return 1;
}

wmgetclipsize()
{
    var_0 = makeweapon( "s4_la_walpha2_mp" );
    return _func_026F( var_0 );
}

_id_A151()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "non_temp_weapon_switch" );

    for (;;)
    {
        var_0 = self _meth_8126();
        var_1 = var_0;
        var_2 = self _meth_854C();

        while ( var_0 == var_1 || var_0.basename == "none" || var_0 == var_2 )
        {
            var_0 = self _meth_8126();
            waitframe;
        }

        self notify( "non_temp_weapon_switch" );
    }
}

_id_A154( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    thread monitorfire( var_0, var_1 );
    var_2 = scripts\engine\_utility::_id_10898( "death", "non_temp_weapon_switch", "round_ended" );

    if ( scripts\engine\_utility::_id_85BE( var_2, "non_temp_weapon_switch" ) && self _meth_81D8() )
    {
        _id_A154( var_0, var_1 );
        return;
    }

    if ( isdefined( level._id_8DD3 ) )
        level [[ level._id_8DD3 ]]( var_0 );

    var_3 = self _meth_818E( var_1 );
    self.pers["wmStreakAmmo"] = scripts\engine\_utility::_id_F082( var_3 == 0, undefined, var_3 );

    if ( var_3 != 0 )
    {
        if ( scripts\mp\utility\_game::isbasegametype() )
            thread scripts\mp\killstreaks\_killstreaks::_id_1FC8( "warmachine" );
        else
            scripts\mp\killstreaks\_killstreaks::storekillstreak( var_0._id_EA12 );
    }

    scripts\cp_mp\utility\killstreak_utility::_id_C14A( var_0 );

    if ( var_2 != "round_ended" )
    {
        self _meth_80E6();
        self _meth_80E4();
        self _meth_8402( var_1 );
        self notify( "warmachine_ended" );
    }
}

monitorfire( var_0, var_1 )
{
    self endon( "death" );
    self endon( "non_temp_weapon_switch" );
    self endon( "round_ended" );
    self notify( "warmachine_monitor_fire" );
    self endon( "warmachine_monitor_fire" );

    for (;;)
    {
        self waittill( "grenade_fire", var_2 );
        var_3 = self _meth_8126();

        if ( var_3 != var_1 )
            continue;

        if ( isdefined( var_2 ) )
            var_2._id_EA0E = var_0;
    }
}

_id_10A8C( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "non_temp_weapon_switch" );
    self endon( "warmachine_ended" );
    var_1 = self _meth_818E( var_0 );
    var_2 = 0;
    var_3 = 0;

    while ( var_1 > 0 )
    {
        waitframe;
        var_1 = self _meth_818E( var_0 );

        if ( var_1 == 3 && !var_2 )
        {
            if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "trySayLocalSound" ) )
                level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "trySayLocalSound" ) ]]( self, "warmachine_low" );

            var_2 = 1;
            continue;
        }

        if ( var_1 == 0 && !var_3 )
        {
            if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "trySayLocalSound" ) )
                level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "trySayLocalSound" ) ]]( self, "warmachine_deplete" );

            var_3 = 1;
        }
    }
}
