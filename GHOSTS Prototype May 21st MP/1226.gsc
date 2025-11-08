
_id_36FF()
{

}

_id_406B()
{

}

_id_36B3()
{

}

_id_4057()
{

}

_id_3684()
{
    if ( !_func_00F1( self ) )
        return;

    _id_0A0F();
    _id_0A10();
}

_id_0A10()
{
    self waittill( "death" );
    self endon( "disconnect" );
    self endon( "endAutoSpotAdsWatcher" );
    level endon( "game_ended" );
    self _meth_8037();
}

_id_4048()
{
    if ( !_func_00F1( self ) )
        return;

    self notify( "endAutoSpotAdsWatcher" );
    self _meth_8037();
}

_id_0A0F()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "endAutoSpotAdsWatcher" );
    level endon( "game_ended" );
    var_0 = 0;

    for (;;)
    {
        wait 0.05;

        if ( self _meth_810B() )
        {
            self _meth_8037();
            continue;
        }

        var_1 = self _meth_8109();

        if ( var_1 < 1 && var_0 )
        {
            var_0 = 0;
            self _meth_8037();
        }

        if ( var_1 < 1 && !var_0 )
            continue;

        if ( var_1 == 1 && !var_0 )
        {
            var_0 = 1;
            self _meth_8036();
        }
    }
}

_id_3722()
{

}

_id_4075()
{

}

_id_3DFF()
{
    self._id_1FEA = undefined;
    _id_0454::_id_057A( "specialty_regenfaster" );
    self _meth_8132( "ui_regen_faster_end_milliseconds", 0 );
    self notify( "timeOutRegenFaster" );
}

_id_36CB()
{
    self._id_384F = 0.25;
}

_id_405E()
{
    self._id_384F = 0;
}

_id_372B()
{
    self _meth_813D( 0.15 );
}

_id_407A()
{
    self _meth_813D( 1 );
}

_id_36B0()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "endDoubleLoad" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "reload" );
        var_0 = self _meth_8144( "primary" );
        var_1 = var_0;

        for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
        {
            var_2 = var_1[var_7];
            var_3 = self _meth_812E( var_2 );
            var_4 = _func_0093( var_2 );
            var_5 = var_4 - var_3;
            var_6 = self _meth_812F( var_2 );

            if ( var_3 != var_4 && var_6 > 0 )
            {
                if ( var_3 + var_6 >= var_4 )
                {
                    self _meth_812C( var_2, var_4 );
                    self _meth_812D( var_2, var_6 - var_5 );
                    continue;
                }

                self _meth_812C( var_2, var_3 + var_6 );

                if ( var_6 - var_5 > 0 )
                {
                    self _meth_812D( var_2, var_6 - var_5 );
                    continue;
                }

                self _meth_812D( var_2, 0 );
            }
        }

        __asm_var_clear( 6 )
        __asm_var_clear( 0 )
    }
}

_id_4056()
{
    self notify( "endDoubleLoad" );
}

_id_36E6( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 10;
    else
        var_0 = _func_0045( var_0 ) * 2;

    _id_0454::_id_371F( var_0 );
    self._id_3103 = var_0;
}

_id_4069()
{
    _id_0454::_id_371F( 0 );
    self._id_3103 = 0;
}

setrshieldradar()
{
    if ( !_func_0012( self.entrshieldradar ) )
    {
        self.entrshieldradar = _func_002D( "script_model", self._id_01A8 );
        self.entrshieldradar _meth_832C( self );
        thread setrshieldradar_updatepos();
    }
}

setrshieldradar_updatepos()
{
    self endon( "unsetRShieldRadar" );
    thread setrshieldradar_cleanup();

    for (;;)
    {
        _id_0362::_id_4341();
        self.entrshieldradar._id_01A8 = self._id_01A8;
    }
}

setrshieldradar_cleanup()
{
    self endon( "unsetRShieldRadar" );
    _id_0362::_id_435E( "disconnect", "death" );
    unsetrshieldradar();
}

unsetrshieldradar()
{
    self notify( "unsetRShieldRadar" );

    if ( _func_0012( self.entrshieldradar ) )
        self.entrshieldradar _meth_802B();
}

setrshieldscrambler()
{
    if ( !_func_0012( self.entrshieldscrambler ) )
    {
        self.entrshieldscrambler = _func_002D( "script_model", self._id_01A8 );
        self.entrshieldscrambler _meth_832B( self );
        thread setrshieldscrambler_updatepos();
    }
}

setrshieldscrambler_updatepos()
{
    self endon( "unsetRShieldScrambler" );
    thread setrshieldscrambler_cleanup();

    for (;;)
    {
        _id_0362::_id_4341();
        self.entrshieldscrambler._id_01A8 = self._id_01A8;
    }
}

setrshieldscrambler_cleanup()
{
    self endon( "unsetRShieldScrambler" );
    _id_0362::_id_435E( "disconnect", "death" );
    unsetrshieldscrambler();
}

unsetrshieldscrambler()
{
    self notify( "unsetRShieldScrambler" );

    if ( _func_0012( self.entrshieldscrambler ) )
        self.entrshieldscrambler _meth_802B();
}

_id_3740( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    var_0 = _func_0045( var_0 );

    if ( var_0 == 10 )
        self._id_3C51 = 0;
    else
        self._id_3C51 = var_0 / 10;
}

_id_407E()
{
    self._id_3C51 = 1;
}

applystunresistence( var_0 )
{
    if ( _func_0012( self._id_3C51 ) )
        return self._id_3C51 * var_0;
    else
        return var_0;
}

_id_373C()
{
    self _meth_813B( 0.5 );
}

_id_407B()
{
    self notify( "end_SteadyAimPro" );
    self _meth_813B( 1.0 );
}

_id_0B1A( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "end_perkUseTracker" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "empty_offhand" );

        if ( !_id_0362::_id_2419() )
            continue;

        self [[ var_1 ]]( _id_0454::_id_0536( "_specialty_blastshield" ) );
    }
}

_id_2D66()
{
    self endon( "disconnect" );
    self waittill( "death" );
    self._id_057D = undefined;
}

_id_371E()
{

}

_id_4072()
{
    self notify( "end_perkUseTracker" );
}

_id_36B5()
{
    if ( _func_0012( self._id_16F0 ) )
        return;

    self._id_0163 = _id_0496::_id_1E43( "player", "maxhealth" ) * 4;
    self._id_010C = self._id_0163;
    self._id_16F0 = 1;
    self._id_0997[0] = "";
    self _meth_8147( "end_game", 5 );
    thread _id_16F1( 7 );
    _id_0476::_id_36CC( self, 1 );
}

_id_4058()
{
    self notify( "stopEndGame" );
    self._id_16F0 = undefined;
    _id_3281();

    if ( !_func_0012( self._id_16F6 ) )
        return;

    self._id_16F6 _id_0480::_id_1382();
    self._id_16F3 _id_0480::_id_1382();
}

_id_3281()
{
    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 1 );
    else
        self _meth_8147( "", 1 );
}

_id_16F1( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    level endon( "game_ended" );
    self endon( "stopEndGame" );
    wait( var_0 + 1 );
    _id_0454::_id_0571();
}

_id_3694()
{
    if ( !level._id_1FB0 )
    {
        self._id_0163 = _id_0496::_id_1E43( "player", "maxhealth" );

        if ( _func_0012( self._id_44E8 ) && self._id_44E8 == 1 && self._id_0163 > 30 )
            self._id_44E8 = 2;
    }
}

_id_404E()
{
    self._id_44E8 = 1;
}

_id_3725()
{
    self._id_2B9E = 1.2;
}

_id_4077()
{
    self._id_2B9E = 1;
}

_id_3699()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "unsetCombatSpeed" );
    self._id_21CD = 0;
    _id_4053();

    for (;;)
    {
        self waittill( "damage", var_0, var_1 );

        if ( !_func_0012( var_1._id_0278 ) )
            continue;

        if ( level._id_3D7E && var_1._id_0278 == self._id_0278 )
            continue;

        if ( self._id_21CD )
            continue;

        _id_369A();
        self._id_21CD = 1;
        thread _id_16FF();
    }
}

_id_16FF()
{
    self notify( "endOfSpeedWatcher" );
    self endon( "endOfSpeedWatcher" );
    self endon( "death" );
    self endon( "disconnect" );
    self waittill( "healed" );
    _id_4053();
    self._id_21CD = 0;
}

_id_369A()
{
    if ( _func_0012( self._id_23F6 ) && self._id_23F6 )
        return;

    if ( self._id_4493 <= 0.8 )
        self._id_0FB0 = 1.4;
    else if ( self._id_4493 <= 0.9 )
        self._id_0FB0 = 1.3;
    else
        self._id_0FB0 = 1.2;

    _id_0497::_id_40ED();
}

_id_4053()
{
    self._id_0FB0 = 1;
    _id_0497::_id_40ED();
}

_id_4052()
{
    _id_4053();
    self notify( "unsetCombatSpeed" );
}

_id_36E1( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    self._id_29D3 = _id_0454::_id_268C( var_0 );
    _id_0497::_id_40ED();
}

_id_4066()
{
    self._id_29D3 = 1;
    _id_0497::_id_40ED();
}

_id_3687()
{
    self._id_2532 = 1.5;
}

_id_404A()
{
    self._id_2532 = 1;
}

_id_373D()
{
    _id_0454::_id_1EA8( "specialty_bulletaccuracy", 1 );
    _id_0454::_id_1EA8( "specialty_holdbreath", 0 );
}

_id_407C()
{
    _id_0454::_id_057A( "specialty_bulletaccuracy" );
    _id_0454::_id_057A( "specialty_holdbreath" );
}

_id_36A6()
{

}

_id_4054()
{

}

_id_3686()
{
    self _meth_8001( "weapon_riot_shield_mp", "tag_shield_back" );
}

_id_4049()
{
    self _meth_8003( "weapon_riot_shield_mp", "tag_shield_back" );
}

_id_36E3()
{
    if ( !_id_0454::_id_23C6() )
        self _meth_80A2();
}

_id_4068()
{
    self _meth_80A3();
}

_id_3674()
{
    thread _id_2537( "ac130", 7, "end_ac130Think" );
}

_id_4047()
{
    self notify( "end_ac130Think" );
}

_id_372A()
{
    thread _id_2537( "airdrop_sentry_minigun", 2, "end_sentry_minigunThink" );
}

_id_4079()
{
    self notify( "end_sentry_minigunThink" );
}

_id_3746()
{
    thread _id_2537( "tank", 6, "end_tankThink" );
}

_id_4082()
{
    self notify( "end_tankThink" );
}

_id_371A()
{
    thread _id_2537( "precision_airstrike", 6, "end_precision_airstrike" );
}

_id_406F()
{
    self notify( "end_precision_airstrike" );
}

_id_371B()
{
    thread _id_2537( "predator_missile", 4, "end_predator_missileThink" );
}

_id_4070()
{
    self notify( "end_predator_missileThink" );
}

_id_36CF()
{
    thread _id_2537( "helicopter_minigun", 5, "end_helicopter_minigunThink" );
}

_id_405F()
{
    self notify( "end_helicopter_minigunThink" );
}

_id_2537( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( var_2 );

    for (;;)
    {
        self waittill( "killed_enemy" );

        if ( self._id_01BC["cur_kill_streak"] != var_1 )
            continue;

        thread _id_04B6::_id_1E9F( var_0 );
        thread _id_047F::_id_2536( var_0, var_1 );
        return;
    }
}

_id_374F()
{
    self _meth_8031();
}

_id_4083()
{
    self _meth_8033();
}

_id_36FD()
{
    thread _id_2C20();
}

_id_406A()
{
    self notify( "stop_oneManArmyTracker" );
}

_id_2C20()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "stop_oneManArmyTracker" );

    for (;;)
    {
        self waittill( "weapon_change", var_0 );

        if ( var_0 != "onemanarmy_mp" )
            continue;

        thread _id_357A();
    }
}

_id_241B( var_0 )
{
    if ( var_0 == game["menu_onemanarmy"] )
        return 1;

    if ( _func_0012( game["menu_onemanarmy_defaults_splitscreen"] ) && var_0 == game["menu_onemanarmy_defaults_splitscreen"] )
        return 1;

    if ( _func_0012( game["menu_onemanarmy_custom_splitscreen"] ) && var_0 == game["menu_onemanarmy_custom_splitscreen"] )
        return 1;

    return 0;
}

_id_357A()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    _id_0362::_id_0512();
    _id_0362::_id_050F();
    _id_0362::_id_0510();
    self _meth_8119( game["menu_onemanarmy"] );
    thread _id_0F61();
    self waittill( "menuresponse", var_0, var_1 );
    _id_0362::_id_0519();
    _id_0362::_id_0516();
    _id_0362::_id_0517();

    if ( var_1 == "back" || !_id_241B( var_0 ) || _id_0454::_id_246D() )
    {
        if ( self _meth_80F3() == "onemanarmy_mp" )
        {
            _id_0362::_id_0512();
            _id_0362::_id_050F();
            _id_0362::_id_0510();
            self _meth_80F7( _id_0362::_id_1D1D() );
            self waittill( "weapon_change" );
            _id_0362::_id_0519();
            _id_0362::_id_0516();
            _id_0362::_id_0517();
        }

        return;
    }

    thread _id_1EA6( var_1 );
}

_id_0F61()
{
    self endon( "menuresponse" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "death" );
    _id_0362::_id_0519();
    _id_0362::_id_0516();
    _id_0362::_id_0517();
}

_id_1EA6( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    if ( _id_0454::_id_0536( "specialty_omaquickchange" ) )
    {
        var_1 = 3.0;
        self _meth_812A( "foly_onemanarmy_bag3_plr" );
        self _meth_8325( "foly_onemanarmy_bag3_npc", "allies", self );
        self _meth_8325( "foly_onemanarmy_bag3_npc", "axis", self );
    }
    else
    {
        var_1 = 6.0;
        self _meth_812A( "foly_onemanarmy_bag6_plr" );
        self _meth_8325( "foly_onemanarmy_bag6_npc", "allies", self );
        self _meth_8325( "foly_onemanarmy_bag6_npc", "axis", self );
    }

    thread _id_2BF8( var_1 );
    _id_0362::_id_0511();
    _id_0362::_id_050F();
    _id_0362::_id_0510();
    wait( var_1 );
    _id_0362::_id_0518();
    _id_0362::_id_0516();
    _id_0362::_id_0517();
    self._id_2BF7 = 1;
    _id_046E::_id_1EA2( self._id_01BC["team"], var_0 );

    if ( _func_0012( self._id_0E24 ) )
        self _meth_8000( self._id_0E24, "J_spine4", 1 );

    self notify( "changed_kit" );
    level notify( "changed_kit" );
}

_id_2BF8( var_0 )
{
    self endon( "disconnect" );
    var_1 = _id_0480::_id_1126( 0, -25 );
    var_2 = _id_0480::_id_1127( 0, -25 );
    var_2 _meth_82AB( &"MPUI_CHANGING_KIT" );
    var_1 _id_0480::_id_40B8( 0, 1 / var_0 );

    for ( var_3 = 0; var_3 < var_0 && _func_00E5( self ) && !level._id_1ABD; var_3 += 0.05 )
        wait 0.05;

    var_1 _id_0480::_id_1382();
    var_2 _id_0480::_id_1382();
}

_id_3688()
{
    self _meth_80AD( "primaryoffhand", "specialty_blastshield" );
}

_id_404B()
{
    self _meth_80AD( "primaryoffhand", "none" );
}

_id_36C1()
{

}

_id_405C()
{

}

_id_3745()
{
    self _meth_810F( "flash" );
    _id_0454::_id_0532( "flare_mp", 0 );
    self _meth_80FA( "flare_mp" );
    thread _id_2991();
}

_id_4081()
{
    self notify( "end_monitorTIUse" );
}

_id_0F46()
{
    _id_0362::_id_435E( "disconnect", "joined_team", "joined_spectators" );

    if ( _func_0012( self._id_3735 ) )
        _id_1338( self._id_3735 );
}

_id_4121()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "end_monitorTIUse" );

    while ( _id_0454::_id_2430( self ) )
    {
        if ( _id_2483() )
            self._id_3E0E = self._id_01A8;

        wait 0.05;
    }
}

_id_2483()
{
    if ( _func_0100( self._id_01A8 ) && self _meth_810A() )
        return 1;
    else
        return 0;
}

_id_2991()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "end_monitorTIUse" );
    thread _id_4121();
    thread _id_0F46();

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 != "flare_mp" )
            continue;

        if ( _func_0012( self._id_3735 ) )
            _id_1338( self._id_3735 );

        if ( !_func_0012( self._id_3E0E ) )
            continue;

        if ( _id_0454::_id_3E3A() )
            continue;

        var_2 = _func_0034( self._id_3E0E + ( 0, 0, 16 ), self._id_3E0E - ( 0, 0, 2048 ) ) + ( 0, 0, 1 );
        var_3 = _func_002D( "script_model", var_2 );
        var_3._id_002F = self._id_002F;
        var_3._id_0278 = self._id_0278;
        var_3._id_01AB = self;
        var_3._id_1742 = _func_002D( "script_origin", var_2 );
        var_3 thread _id_1ECB( self );
        var_3._id_2EF7 = self._id_3E0E;
        var_3 thread _id_0497::_id_10E8( "weapon_light_stick_tactical_bombsquad", "tag_fire_fx", self );
        self._id_3735 = var_3;
        return;
    }
}

_id_1ECB( var_0 )
{
    self _meth_802C( level._id_3A64["enemy"] );

    if ( level._id_3D7E )
        _id_0440::_id_3749( self._id_0278, ( 0, 0, 20 ) );
    else
        _id_0440::_id_370C( var_0, ( 0, 0, 20 ) );

    thread _id_1EC9( var_0 );
    thread _id_1ECA( var_0 );
    thread _id_1ECD( var_0 );
    thread _id_1ECC( self._id_0278, level._id_3A63["enemy"], var_0 );
    var_1 = _func_002D( "script_model", self._id_01A8 + ( 0, 0, 0 ) );
    var_1._id_002F = self._id_002F;
    var_1 _meth_802C( level._id_3A64["friendly"] );
    var_1 _meth_803A( 0 );
    var_1 thread _id_1ECC( self._id_0278, level._id_3A63["friendly"], var_0 );
    var_1 _meth_82DE( "emt_road_flare_burn" );
    self waittill( "death" );
    var_1 _meth_8026();
    var_1 _meth_802B();
}

_id_1ECC( var_0, var_1, var_2 )
{
    self endon( "death" );
    wait 0.05;
    var_3 = self _meth_806F( "tag_fire_fx" );
    var_4 = _func_0083( var_1, self _meth_806E( "tag_fire_fx" ), _func_0066( var_3 ), _func_0064( var_3 ) );
    _func_0084( var_4 );
    thread _id_132A( var_4 );

    for (;;)
    {
        self _meth_82E8();
        var_4 _meth_82E8();
        var_5 = level._id_2EEE;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];

            if ( var_6._id_0278 == var_0 && level._id_3D7E && var_1 == level._id_3A63["friendly"] )
            {
                self _meth_8328( var_6 );
                var_4 _meth_8328( var_6 );
                continue;
            }

            if ( var_6._id_0278 != var_0 && level._id_3D7E && var_1 == level._id_3A63["enemy"] )
            {
                self _meth_8328( var_6 );
                var_4 _meth_8328( var_6 );
                continue;
            }

            if ( !level._id_3D7E && var_6 == var_2 && var_1 == level._id_3A63["friendly"] )
            {
                self _meth_8328( var_6 );
                var_4 _meth_8328( var_6 );
                continue;
            }

            if ( !level._id_3D7E && var_6 != var_2 && var_1 == level._id_3A63["enemy"] )
            {
                self _meth_8328( var_6 );
                var_4 _meth_8328( var_6 );
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level _id_0362::_id_4373( "joined_team", "player_spawned" );
    }
}

_id_132A( var_0 )
{
    self waittill( "death" );

    if ( _func_0012( var_0 ) )
        var_0 _meth_802B();
}

_id_1EC9( var_0 )
{
    self endon( "death" );
    self _meth_8177( 1 );
    self._id_010C = 999999;
    self._id_0163 = 100;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_2 ) )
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

        if ( !_func_0012( self ) )
            return;

        if ( var_5 == "MOD_MELEE" )
            self._id_008D += self._id_0163;

        if ( _func_0012( var_9 ) && var_9 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        self._id_008D += var_1;

        if ( _func_00F1( var_2 ) )
            var_2 _id_0471::_id_40C6( "tactical_insertion" );

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_0012( var_0 ) && var_2 != var_0 )
            {
                var_2 notify( "destroyed_insertion", var_0 );
                var_2 notify( "destroyed_explosive" );
                var_0 thread _id_0454::_id_262D( "ti_destroyed", undefined, undefined, self._id_01A8 );
            }

            var_2 thread _id_1338( self );
        }
    }
}

_id_1ECD( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    self _meth_803D( "HINT_NOICON" );
    self _meth_803E( &"MP_PATCH_PICKUP_TI" );
    thread _id_40CD( var_0 );

    for (;;)
    {
        self waittill( "trigger", var_1 );
        var_1 _meth_82D3( "chemlight_pu" );

        if ( !var_1 _id_0454::_id_23F6() )
            var_1 thread _id_3745();

        var_1 thread _id_1338( self );
    }
}

_id_40CD( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        _id_0454::_id_3729( var_0 );
        level _id_0362::_id_4373( "joined_team", "player_spawned" );
    }
}

_id_1338( var_0 )
{
    if ( _func_0012( var_0._id_1742 ) )
        var_0._id_1742 _meth_802B();

    var_1 = var_0._id_01A8;
    var_2 = var_0._id_002F;
    var_0 _meth_802B();
    var_3 = _func_002D( "script_model", var_1 );
    var_3._id_002F = var_2;
    var_3 _meth_802C( level._id_3A64["friendly"] );
    var_3 _meth_803A( 0 );
    thread _id_162C( var_3 );
}

_id_162C( var_0 )
{
    wait 2.5;
    var_0 _meth_802B();
}

_id_1ECA( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    self._id_1742 _meth_803D( "HINT_NOICON" );
    self._id_1742 _meth_803E( &"MP_PATCH_DESTROY_TI" );
    self._id_1742 _id_0454::_id_277A( var_0 );

    for (;;)
    {
        self._id_1742 waittill( "trigger", var_1 );
        var_1 notify( "destroyed_insertion", var_0 );
        var_1 notify( "destroyed_explosive" );

        if ( _func_0012( var_0 ) && var_1 != var_0 )
            var_0 thread _id_0454::_id_262D( "ti_destroyed", undefined, undefined, self._id_01A8 );

        var_1 thread _id_1338( self );
    }
}

_id_36E2()
{
    thread _id_2537( "littlebird_support", 2, "end_littlebird_support_think" );
}

_id_4067()
{
    self notify( "end_littlebird_support_think" );
}

_id_3703()
{
    if ( _func_00F1( self ) )
    {
        var_0 = 10.0;
        self._id_2CF2 = 1;
        self _meth_815E( "specialty_radararrow", 1, 0 );
        thread _id_406C( var_0 );
        thread _id_442F();
    }
}

_id_442F()
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "death" );
    self._id_2CF2 = 0;
}

_id_406C( var_0 )
{
    self notify( "painted_again" );
    self endon( "painted_again" );
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_0 );
    self._id_2CF2 = 0;
    self _meth_8161( "specialty_radararrow", 1 );
}

_id_241C()
{
    return _func_0012( self._id_2CF2 ) && self._id_2CF2;
}

_id_3721()
{
    if ( _func_0012( self._id_2FBD ) )
        self _meth_80FB( self._id_2FBD );

    if ( _func_0012( self._id_3554 ) )
        self _meth_80FB( self._id_3554 );
}

_id_4074()
{

}

_id_3720()
{
    if ( _func_0012( self._id_2FC7 ) )
        self _meth_80FB( self._id_2FC7 );

    if ( _func_0012( self._id_3556 ) )
        self _meth_80FB( self._id_3556 );
}

_id_4073()
{

}

setgambler()
{
    thread setgamblerinternal();
}

setgamblerinternal()
{
    level.abilitymaxval = [];
    level.abilitymaxval["sum"] = 0;
    var_0 = _id_046E::getnumabilitycategories();
    var_1 = _id_046E::getnumsubability();
    var_2 = [];
    var_3 = 0;

    for ( var_4 = 0; var_4 < var_0; var_4++ )
    {
        for ( var_5 = 0; var_5 < var_1; var_5++ )
        {
            var_6 = self _meth_80BC( self._id_0EF1, "abilitiesPicked", var_4, var_5 );

            if ( var_6 )
                continue;

            var_7 = _func_00BA( "mp/cacAbilityTable.csv", 0, var_4 + 1, 4 + var_5 );

            for ( var_8 = 0; _func_00BB( "mp/perktable.csv", var_8, 0 ) != ""; var_8++ )
            {
                if ( var_7 == _func_00BB( "mp/perktable.csv", var_8, 1 ) )
                {
                    var_9 = _func_00BB( "mp/perktable.csv", var_8, 10 );

                    switch ( var_9 )
                    {
                        case "1":
                            var_3 = 10;
                            break;
                        case "2":
                            var_3 = 50;
                            break;
                        case "3":
                            var_3 = 40;
                            break;
                        case "4":
                            var_3 = 30;
                            break;
                        case "5":
                            var_3 = 20;
                            break;
                        case "6":
                            var_3 = 10;
                            break;
                        case "7":
                            var_3 = 5;
                            break;
                        default:
                            break;
                    }

                    if ( var_7 == "specialty_hardline" && self._id_3C28 == "support" )
                        continue;

                    var_2[var_2.size] = _func_00E3();
                    var_2[var_2.size - 1].row = var_8;
                    var_2[var_2.size - 1]._id_2168 = var_7;
                    var_2[var_2.size - 1]._id_1033 = var_9;
                    var_2[var_2.size - 1]._id_449C = var_3;
                }
            }
        }
    }

    var_10 = getrandomability( var_2 );
    self _meth_812A( "mp_suitcase_pickup" );
    _id_0454::_id_1EA8( var_10._id_2168, 0 );
    var_11 = self _meth_80F4();
    var_12 = self._id_26C7;
    var_13 = self._id_26C8;

    switch ( var_10._id_2168 )
    {
        case "specialty_extraammo":
            self _meth_80FB( var_11 );
            break;
        case "specialty_extra_equipment":
            self _meth_812C( var_13, 2 );
            break;
        case "specialty_extra_deadly":
            self _meth_812C( var_12, 2 );
            break;
    }

    self _meth_8131( "ui_gambler_show", var_10.row );
}

getrandomability( var_0 )
{
    var_1 = [];
    var_1 = thread sortbyweight( var_0 );
    var_1 = thread setbucketval( var_1 );
    var_2 = _func_003B( level.abilitymaxval["sum"] );
    var_3 = undefined;
    var_4 = var_1;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( !var_5._id_449C || var_5._id_2168 == "specialty_gambler" )
            continue;

        if ( var_5._id_449C > var_2 )
        {
            var_3 = var_5;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_3;
}

sortbyweight( var_0 )
{
    var_1 = [];
    var_2 = [];

    for ( var_3 = 1; var_3 < var_0.size; var_3++ )
    {
        var_4 = var_0[var_3]._id_449C;
        var_1 = var_0[var_3];

        for ( var_5 = var_3 - 1; var_5 >= 0 && is_weight_a_less_than_b( var_0[var_5]._id_449C, var_4 ); var_5-- )
        {
            var_2 = var_0[var_5];
            var_0[var_5] = var_1;
            var_0[var_5 + 1] = var_2;
        }
    }

    return var_0;
}

is_weight_a_less_than_b( var_0, var_1 )
{
    return var_0 < var_1;
}

setbucketval( var_0 )
{
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( level.abilitymaxval["sum"] ) )
            level.abilitymaxval["sum"] = 0;

        if ( !var_2._id_449C )
            continue;

        level.abilitymaxval["sum"] += var_2._id_449C;
        var_2._id_449C = level.abilitymaxval["sum"];
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

unsetgambler()
{

}

setcomexp()
{

}

unsetcomexp()
{

}

_id_36B9()
{
    _id_0454::_id_1EA8( "specialty_pistoldeath", 0 );
}

_id_4059()
{
    _id_0454::_id_057A( "specialty_pistoldeath" );
}

_id_368B()
{
    thread _id_04B6::_id_1E9F( "airdrop_assault", 0, 0, self );
}

_id_404D()
{

}

_id_3754()
{
    thread _id_04B6::_id_1E9F( "uav", 0, 0, self );
}

_id_4084()
{

}

_id_373E()
{
    _id_0454::_id_1EA8( "specialty_bulletdamage", 0 );
    thread _id_4447();
}

_id_4447()
{
    self notify( "watchStoppingPowerKill" );
    self endon( "watchStoppingPowerKill" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "killed_enemy" );
    _id_407D();
}

_id_407D()
{
    _id_0454::_id_057A( "specialty_bulletdamage" );
    self notify( "watchStoppingPowerKill" );
}

_id_3689()
{
    if ( !_id_0454::_id_0536( "specialty_pistoldeath" ) )
        _id_0454::_id_1EA8( "specialty_pistoldeath", 0 );
}

_id_404C()
{
    if ( _id_0454::_id_0536( "specialty_pistoldeath" ) )
        _id_0454::_id_057A( "specialty_pistoldeath" );
}

_id_36D9( var_0 )
{
    self endon( "death" );
    self endon( "faux_spawn" );
    self endon( "disconnect" );
    self endon( "unset_juiced" );
    level endon( "game_ended" );
    self._id_23FD = 1;
    self._id_29D3 = 1.25;
    _id_0497::_id_40ED();
    _id_0454::_id_1EA8( "specialty_fastreload", 0 );
    _id_0454::_id_1EA8( "specialty_quickdraw", 0 );
    _id_0454::_id_1EA8( "specialty_stalker", 0 );
    _id_0454::_id_1EA8( "specialty_fastoffhand", 0 );
    _id_0454::_id_1EA8( "specialty_fastsprintrecovery", 0 );
    _id_0454::_id_1EA8( "specialty_quickswap", 0 );
    thread _id_4062();
    thread _id_4064();
    thread _id_4063();

    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    var_1 = var_0 * 1000 + _func_0020();

    if ( !_func_0161( self ) )
        self _meth_8132( "ui_juiced_end_milliseconds", var_1 );

    wait( var_0 );
    _id_4061();
}

_id_4061( var_0 )
{
    if ( !_func_0012( var_0 ) )
    {
        if ( _id_0454::_id_23F6() )
        {
            if ( _func_0012( self._id_24C5 ) )
                self._id_29D3 = self._id_24C5;
            else
                self._id_29D3 = 0.7;
        }
        else
        {
            self._id_29D3 = 1;

            if ( _id_0454::_id_0536( "specialty_lightweight" ) )
                self._id_29D3 = _id_0454::_id_268C();
        }

        _id_0497::_id_40ED();
    }

    _id_0454::_id_057A( "specialty_fastreload" );
    _id_0454::_id_057A( "specialty_quickdraw" );
    _id_0454::_id_057A( "specialty_stalker" );
    _id_0454::_id_057A( "specialty_fastoffhand" );
    _id_0454::_id_057A( "specialty_fastsprintrecovery" );
    _id_0454::_id_057A( "specialty_quickswap" );

    if ( _func_0012( self._id_01BC["loadoutPerks"] ) )
        _id_04C9::_id_1EAB( self._id_01BC["loadoutPerks"] );

    self._id_23FD = undefined;

    if ( !_func_0161( self ) )
        self _meth_8132( "ui_juiced_end_milliseconds", 0 );

    self notify( "unset_juiced" );
}

_id_4064()
{
    self endon( "disconnect" );
    self endon( "unset_juiced" );

    for (;;)
    {
        wait 0.05;

        if ( _id_0454::_id_246D() )
        {
            thread _id_4061();
            break;
        }
    }
}

_id_4062()
{
    self endon( "disconnect" );
    self endon( "unset_juiced" );
    _id_0362::_id_435E( "death", "faux_spawn" );
    thread _id_4061( 1 );
}

_id_4063()
{
    self endon( "disconnect" );
    self endon( "unset_juiced" );
    level _id_0362::_id_435E( "round_end_finished", "game_ended" );
    thread _id_4061();
}

hasjuiced()
{
    return _func_0012( self._id_23FD );
}

_id_3698()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "unset_combathigh" );
    level endon( "end_game" );
    self._id_120A = 0;

    if ( level._id_3AB2 )
    {
        var_0 = 56;
        var_1 = 21;
    }
    else
    {
        var_0 = 112;
        var_1 = 32;
    }

    if ( _func_0012( self._id_24CA ) )
        self._id_24CA _meth_82C1();

    if ( _func_0012( self._id_24C9 ) )
        self._id_24C9 _meth_82C1();

    self._id_0FAA = _func_00EE( self );
    self._id_0FAA._id_02D0 = 0;
    self._id_0FAA._id_02D1 = 0;
    self._id_0FAA._id_0020 = "left";
    self._id_0FAA._id_0021 = "top";
    self._id_0FAA._id_0115 = "fullscreen";
    self._id_0FAA._id_02B5 = "fullscreen";
    self._id_0FAA _meth_82AD( "combathigh_overlay", 640, 480 );
    self._id_0FAA._id_020F = -10;
    self._id_0FAA._id_0035 = 1;
    self._id_0FAB = _id_0480::_id_1138( "hudsmall", 1.0 );
    self._id_0FAB _id_0480::_id_3713( "CENTER", "CENTER", 0, var_0 );
    self._id_0FAB _meth_82B0( 10.0 );
    self._id_0FAB._id_0067 = ( 0.8, 0.8, 0 );
    self._id_0FAB._id_0035 = 0;
    self._id_0FAB._id_00E2 = 1;
    self._id_0FA9 = _id_0480::_id_1111( "specialty_painkiller", var_1, var_1 );
    self._id_0FA9._id_0028 = 0;
    self._id_0FA9 _id_0480::_id_3704( self._id_0FAB );
    self._id_0FA9 _id_0480::_id_3713( "BOTTOM", "TOP" );
    self._id_0FA9._id_0035 = 1;
    self._id_0FA9._id_020F = 1;
    self._id_0FA9._id_00E2 = 1;
    self._id_0FAA._id_0028 = 0.0;
    self._id_0FAA _meth_82BD( 1.0 );
    self._id_0FA9 _meth_82BD( 1.0 );
    self._id_0FAA._id_0028 = 1.0;
    self._id_0FA9._id_0028 = 0.85;
    thread _id_4050();
    thread _id_4051();
    wait 8;
    self._id_0FA9 _meth_82BD( 2.0 );
    self._id_0FA9._id_0028 = 0.0;
    self._id_0FAA _meth_82BD( 2.0 );
    self._id_0FAA._id_0028 = 0.0;
    self._id_0FAB _meth_82BD( 2.0 );
    self._id_0FAB._id_0028 = 0.0;
    wait 2;
    self._id_120A = undefined;
    _id_0454::_id_057A( "specialty_combathigh" );
}

_id_4050()
{
    self endon( "disconnect" );
    self endon( "unset_combathigh" );
    self waittill( "death" );
    thread _id_0454::_id_057A( "specialty_combathigh" );
}

_id_4051()
{
    self endon( "disconnect" );
    self endon( "unset_combathigh" );

    for (;;)
    {
        wait 0.05;

        if ( _id_0454::_id_246D() )
        {
            thread _id_0454::_id_057A( "specialty_combathigh" );
            break;
        }
    }
}

_id_404F()
{
    self notify( "unset_combathigh" );
    self._id_0FAA _meth_82C1();
    self._id_0FA9 _meth_82C1();
    self._id_0FAB _meth_82C1();
}

_id_36E0( var_0 )
{
    self notify( "give_light_armor" );

    if ( _func_0012( self._id_2679 ) )
        _id_4065();

    thread _id_31E6();
    thread _id_31E7();
    self._id_2679 = 150;

    if ( _func_0012( var_0 ) )
        self._id_2679 = var_0;

    if ( _func_00F1( self ) )
        self _meth_8131( "ui_light_armor", 1 );
}

_id_31E6()
{
    self endon( "disconnect" );
    self endon( "give_light_armor" );
    self endon( "remove_light_armor" );
    self waittill( "death" );
    _id_4065();
}

_id_4065()
{
    self._id_2679 = undefined;

    if ( _func_00F1( self ) )
        self _meth_8131( "ui_light_armor", 0 );

    self notify( "remove_light_armor" );
}

_id_31E7()
{
    self endon( "disconnect" );
    self endon( "remove_light_armor" );
    level _id_0362::_id_435E( "round_end_finished", "game_ended" );
    thread _id_4065();
}

_id_1FE8()
{
    return _func_0012( self._id_2679 ) && self._id_2679 > 0;
}

hasheavyarmor( var_0 )
{
    return _func_0012( var_0.heavyarmorhp ) && var_0.heavyarmorhp > 0;
}

setheavyarmor( var_0 )
{
    if ( _func_0012( var_0 ) )
        self.heavyarmorhp = var_0;
}

_id_3724()
{
    self notify( "stopRevenge" );
    wait 0.05;

    if ( !_func_0012( self._id_25AC ) )
        return;

    if ( level._id_3D7E && self._id_0278 == self._id_25AC._id_0278 )
        return;

    var_0 = _func_00E3();
    var_0._id_38EE = self;
    var_0._id_2160 = "compassping_revenge";
    var_0._id_2BB8 = ( 0, 0, 64 );
    var_0._id_02CD = 10;
    var_0._id_010D = 10;
    var_0._id_0035 = 0;
    var_0._id_12ED = 1.5;
    var_0._id_0FF1 = 0;
    var_0._id_2D97 = 1;
    var_0._id_185F = 0;
    var_0._id_2343 = 0;
    self._id_327C = var_0;
    self._id_25AC _id_0440::_id_36CD( var_0._id_38EE, var_0._id_2160, var_0._id_2BB8, var_0._id_02CD, var_0._id_010D, var_0._id_0035, var_0._id_12ED, var_0._id_0FF1, var_0._id_2D97, var_0._id_185F, var_0._id_2343 );
    thread _id_4439();
    thread _id_443B();
    thread _id_443A();
    thread _id_443C();
    thread _id_4448();
}

_id_4439()
{
    self endon( "stopRevenge" );
    self endon( "disconnect" );
    var_0 = self._id_25AC;

    for (;;)
    {
        var_0 waittill( "spawned_player" );
        var_0 _id_0440::_id_36CD( self._id_327C._id_38EE, self._id_327C._id_2160, self._id_327C._id_2BB8, self._id_327C._id_02CD, self._id_327C._id_010D, self._id_327C._id_0035, self._id_327C._id_12ED, self._id_327C._id_0FF1, self._id_327C._id_2D97, self._id_327C._id_185F, self._id_327C._id_2343 );
    }
}

_id_443B()
{
    self endon( "stopRevenge" );
    self waittill( "killed_enemy" );
    self notify( "stopRevenge" );
}

_id_443A()
{
    self endon( "stopRevenge" );
    self._id_25AC waittill( "disconnect" );
    self notify( "stopRevenge" );
}

_id_4448()
{
    var_0 = self._id_25AC;
    self waittill( "stopRevenge" );

    if ( !_func_0012( var_0 ) )
        return;

    var_1 = var_0._id_1772;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2 ) )
            continue;

        var_2 _meth_82C1();
    }

    __asm_var_clear( 2 )
}

_id_443C()
{
    var_0 = self._id_2BA3;
    var_1 = self._id_25AC;
    var_1 endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "stopRevenge" );
    self waittill( "disconnect" );

    if ( !_func_0012( var_1 ) )
        return;

    var_2 = var_1._id_1772;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_0012( var_3 ) )
            continue;

        var_3 _meth_82C1();
    }

    __asm_var_clear( 2 )
}

_id_4076()
{
    self notify( "stopRevenge" );
}
