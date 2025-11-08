
_id_0970( var_0 )
{
    return _func_00BA( "mp/attachmentTable.csv", 4, var_0, 2 );
}

_id_21FD()
{
    level._id_3360 = 1;
    level._id_3361 = 1;
    level._id_27EA = _func_0049( _id_0454::_id_1CF4( "scr_maxPerPlayerExplosives", 2 ), 1 );
    level._id_329E = _id_0454::_id_1CF4( "scr_riotShieldXPBullets", 15 );
    _func_0145( "DogsDontAttack" );
    _func_0145( "Dogs" );
    _func_014A( "DogsDontAttack", "Dogs" );

    switch ( _id_0454::_id_1CF4( "perk_scavengerMode", 0 ) )
    {
        case 1:
            level._id_3360 = 0;
            break;
        case 2:
            level._id_3361 = 0;
            break;
        case 3:
            level._id_3360 = 0;
            level._id_3361 = 0;
            break;
    }

    var_0 = _func_001C( "g_gametype" );
    var_1 = _id_0454::getattachmentlistbasenames();
    var_1 = _id_0362::_id_07EF( var_1 );
    var_2 = 149;
    level._id_4481 = [];

    for ( var_3 = 0; var_3 <= var_2; var_3++ )
    {
        if ( var_0 == "aliens" )
            var_4 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_3, 4 );
        else
            var_4 = _func_00BA( "mp/statstable.csv", 0, var_3, 4 );

        if ( var_4 == "" )
            continue;

        if ( var_0 == "aliens" )
        {
            if ( !_func_006C( _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_3, 2 ), "weapon_" ) )
                continue;
        }
        else if ( !_func_006C( _func_00BA( "mp/statsTable.csv", 0, var_3, 2 ), "weapon_" ) )
            continue;

        if ( _func_006C( var_4, "iw5" ) || _func_006C( var_4, "iw6" ) )
        {
            var_5 = _func_0070( var_4, "_" );
            var_4 = var_5[0] + "_" + var_5[1] + "_mp";
            level._id_4481[level._id_4481.size] = var_4;
            continue;
        }
        else
            level._id_4481[level._id_4481.size] = var_4 + "_mp";

        var_6 = [];

        for ( var_7 = 0; var_7 < 10; var_7++ )
        {
            if ( var_0 == "aliens" )
                var_8 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_3, var_7 + 11 );
            else
                var_8 = _func_00BA( "mp/statStable.csv", 0, var_3, var_7 + 11 );

            if ( var_8 == "" )
                break;

            var_6[var_8] = 1;
        }

        var_9 = [];
        var_10 = var_1;

        for ( var_11 = _func_00B7( var_10 ); _func_0012( var_11 ); var_11 = _func_00B8( var_10, var_11 ) )
        {
            var_8 = var_10[var_11];

            if ( !_func_0012( var_6[var_8] ) )
                continue;

            level._id_4481[level._id_4481.size] = var_4 + "_" + var_8 + "_mp";
            var_9[var_9.size] = var_8;
        }

        __asm_var_clear( 8 )
        __asm_var_clear( 7 )
        var_12 = [];

        for ( var_13 = 0; var_13 < var_9.size - 1; var_13++ )
        {
            var_14 = _func_00BE( "mp/attachmentCombos.csv", 0, var_9[var_13] );

            for ( var_15 = var_13 + 1; var_15 < var_9.size; var_15++ )
            {
                if ( _func_00BA( "mp/attachmentCombos.csv", 0, var_9[var_15], var_14 ) == "no" )
                    continue;

                var_12[var_12.size] = var_9[var_13] + "_" + var_9[var_15];
            }
        }

        var_16 = var_12;

        for ( var_18 = _func_00B7( var_16 ); _func_0012( var_18 ); var_18 = _func_00B8( var_16, var_18 ) )
        {
            var_17 = var_16[var_18];
            level._id_4481[level._id_4481.size] = var_4 + "_" + var_17 + "_mp";
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_19 = level._id_4481;

    for ( var_22 = _func_00B7( var_19 ); _func_0012( var_22 ); var_22 = _func_00B8( var_19, var_22 ) )
    {
        var_20 = var_19[var_22];
        _func_0076( var_20 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _func_0076( "flare_mp" );
    _func_0076( "scavenger_bag_mp" );
    _func_0076( "frag_grenade_short_mp" );
    _func_0076( "c4death_mp" );
    _func_0076( "destructible_car" );
    _func_0076( "destructible_toy" );
    _func_0076( "bouncingbetty_mp" );
    _func_0076( "scrambler_mp" );
    _func_0076( "portable_radar_mp" );
    thread _id_0443::_id_275E();
    thread _id_0440::_id_21FD();
    thread _id_043F::_id_21FD();
    _id_0454::buildattachmentmaps();
    var_23 = 70;
    level._id_0EFB = _func_0040( var_23 );
    level._id_0EFD = 20;
    level._id_0EFC = 0.75;
    level._id_0EFF = 192;
    level._id_28CF = 0.3;
    level._id_28D1 = 100;
    level._id_28D0 = 20;
    level._id_28CD = 256;
    level._id_28CB = 70;
    level._id_28CA = 210;
    level._id_28C8 = 46;
    level._id_28DA = 120;
    level._id_28C0 = _func_007D( "fx/impacts/bouncing_betty_launch_dirt" );
    level._id_28C3 = _func_007D( "fx/dust/bouncing_betty_swirl" );
    level._id_28BE = _func_007D( "fx/explosions/bouncing_betty_explosion" );
    level._id_28BC["enemy"] = _func_007D( "fx/misc/light_c4_blink" );
    level._id_28BC["friendly"] = _func_007D( "fx/misc/light_mine_blink_friendly" );
    level._id_1691 = _func_007D( "fx/explosions/emp_grenade" );
    level._id_12FF = 3.0;
    level._id_358E = _func_007D( "fx/muzzleflashes/shotgunflash" );
    level._id_3BE1 = _func_007D( "fx/explosions/aerial_explosion_large" );
    level._id_2FBC = [];
    level._id_38FA = [];
    level._id_1F00 = [];
    level._id_28F3 = [];
    level._id_2337 = [];
    level._id_28D8 = [];
    level._id_0514["equipment_explode"] = _func_007D( "fx/explosions/sparks_a" );
    level._id_0514["sniperDustLarge"] = _func_007D( "fx/dust/sniper_dust_kickup" );
    level._id_0514["sniperDustSmall"] = _func_007D( "fx/dust/sniper_dust_kickup_minimal" );
    level._id_0514["sniperDustLargeSuppress"] = _func_007D( "fx/dust/sniper_dust_kickup_accum_suppress" );
    level._id_0514["sniperDustSmallSuppress"] = _func_007D( "fx/dust/sniper_dust_kickup_accum_supress_minimal" );
    level thread _id_2C54();
    level._id_0D55 = 0;
    _id_0362::_id_0908( _func_00E0( "misc_turret", "classname" ), ::_id_3FD4 );
}

_id_162F()
{
    wait 5.0;
}

_id_0B6B()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "c4_mp" )
        {
            var_0 thread _id_10E8( "weapon_c4_bombsquad", "tag_origin", self );
            continue;
        }

        if ( var_1 == "claymore_mp" )
        {
            var_0 thread _id_10E8( "weapon_claymore_bombsquad", "tag_origin", self );
            continue;
        }

        if ( var_1 == "frag_grenade_mp" )
        {
            var_0 thread _id_10E8( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
            continue;
        }

        if ( var_1 == "frag_grenade_short_mp" )
        {
            var_0 thread _id_10E8( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
            continue;
        }

        if ( var_1 == "semtex_mp" )
        {
            var_0 thread _id_10E8( "projectile_semtex_grenade_bombsquad", "tag_weapon", self );
            continue;
        }

        if ( var_1 == "thermobaric_grenade_mp" )
            var_0 thread _id_10E8( "projectile_m67fraggrenade_bombsquad", "tag_weapon", self );
    }
}

_id_10E8( var_0, var_1, var_2 )
{
    var_3 = _func_002D( "script_model", ( 0, 0, 0 ) );
    var_3 _meth_82E8();
    wait 0.05;

    if ( !_func_0012( self ) )
        return;

    self._id_0B69 = var_3;
    var_3 thread _id_0B6A( var_2 );
    var_3 _meth_802C( var_0 );
    var_3 _meth_800F( self, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 _meth_803A( 0 );
    _id_0362::_id_435E( "death", "trap_death" );

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    var_3 _meth_802B();
}

_id_0B6A( var_0 )
{
    self endon( "death" );
    self endon( "trap_death" );

    if ( !_func_0012( var_0 ) )
        return;

    var_1 = var_0._id_0278;
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( level._id_3D7E )
        {
            if ( var_3._id_0278 == "spectator" )
                continue;

            if ( var_3._id_0278 != var_1 && var_3 _id_0454::_id_0536( "specialty_detectexplosive" ) )
                self _meth_8328( var_3 );

            continue;
        }

        if ( _func_0012( var_0 ) && var_3 == var_0 )
            continue;

        if ( !var_3 _id_0454::_id_0536( "specialty_detectexplosive" ) )
            continue;

        self _meth_8328( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for (;;)
    {
        level _id_0362::_id_435E( "joined_team", "player_spawned", "changed_kit", "update_bombsquad" );
        self _meth_82E8();
        var_5 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];

            if ( level._id_3D7E )
            {
                if ( var_3._id_0278 == "spectator" )
                    continue;

                if ( var_3._id_0278 != var_1 && var_3 _id_0454::_id_0536( "specialty_detectexplosive" ) )
                    self _meth_8328( var_3 );

                continue;
            }

            if ( _func_0012( var_0 ) && var_3 == var_0 )
                continue;

            if ( !var_3 _id_0454::_id_0536( "specialty_detectexplosive" ) )
                continue;

            self _meth_8328( var_3 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_210B = 0;
        _id_0476::_id_36CC( var_0, 0 );
        var_0 _meth_80DC( "remotemissile_projectile_mp" );
        var_0 thread _id_2C5C();
        var_0 thread _id_0B6B();
        var_0 thread _id_442A();
        var_0 thread _id_395D();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        self._id_11BE = self _meth_80F3();
        self._id_168D = 0;
        self._id_0FE2 = 0;
        self._id_210B = 0;
        _id_0476::_id_36CC( self, 0 );

        if ( !_func_0012( self._id_3E60 ) )
        {
            self._id_3E60 = "";
            self._id_3E60 = "none";
            self._id_3E61 = 0;
            self._id_3E5F = 0;
            self._id_3E5E = 0;
            self._id_3E5D = 0;
            self._id_3E5C = 0;
        }

        if ( !_id_0454::is_aliens() )
            thread _id_4459();

        thread _id_441E();
        thread _id_4457();
        thread _id_4446();
        thread _id_4420();
        thread _id_443F();
        thread _id_4458();
        thread _id_4425();
        thread _id_046E::_id_3E6C();
        thread _id_0474::_id_4450();
        thread _id_3AF6();
        self._id_25A9 = [];
        self._id_160F = undefined;
        self._id_3E1E = [];
        thread _id_4106();
        thread _id_2983();
        self._id_11BE = undefined;
        self._id_3F28 = undefined;
    }
}

_id_395D()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 = undefined;

    for (;;)
    {
        self waittill( "weapon_fired" );

        if ( _id_0454::_id_1E5B( self _meth_80F3() ) != "weapon_sniper" )
            continue;

        if ( self _meth_806A() != "prone" )
            continue;

        var_1 = _func_0066( self._id_002F );

        if ( !_func_0012( var_0 ) || _func_0020() - var_0 > 2000 )
        {
            _func_007E( level._id_0514["sniperDustLarge"], self._id_01A8 + ( 0, 0, 10 ) + var_1 * 50, var_1 );
            var_0 = _func_0020();
            continue;
        }

        _func_007E( level._id_0514["sniperDustLargeSuppress"], self._id_01A8 + ( 0, 0, 10 ) + var_1 * 50, var_1 );
    }
}

_id_4446()
{
    _id_0453::_id_3BE8();
}

_id_4420()
{
    _id_0448::_id_24AC();
}

weaponattachmentperkupdate( var_0, var_1 )
{
    var_2 = _func_0025( var_0 );
    var_3 = undefined;
    var_4 = undefined;

    if ( _func_0012( var_1 ) )
        var_3 = _func_0025( var_1 );

    if ( _func_0012( var_2 ) )
    {
        var_4 = [];
        var_5 = var_2;

        for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
        {
            var_6 = var_5[var_8];
            var_7 = _id_0454::attachmentperkmap( var_6 );

            if ( !_func_0012( var_7 ) )
                continue;

            var_4[var_4.size] = var_7;

            if ( !_id_0454::_id_0536( var_7 ) )
                _id_0454::_id_1EA8( var_7, 0 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( var_3 ) )
    {
        var_9 = var_3;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];
            var_7 = _id_0454::attachmentperkmap( var_10 );

            if ( !_func_0012( var_7 ) )
                continue;

            if ( ( !_func_0012( var_4 ) || !_id_0362::_id_08E4( var_4, var_7 ) ) && _id_0454::_id_0536( var_7 ) )
                _id_0454::_id_057A( var_7 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }
}

_id_4457()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    thread _id_4444();
    self._id_2599 = self._id_11BE;
    self._id_210D = [];
    var_0 = undefined;
    var_1 = self _meth_80F3();

    if ( _id_0454::_id_23AA( var_1 ) && !_func_0012( self._id_210D[var_1] ) )
        self._id_210D[var_1] = _func_0093( var_1 );

    self._id_0C74 = undefined;

    if ( _func_006C( var_1, "ranger" ) )
        thread _id_4435( var_1 );

    weaponattachmentperkupdate( var_1, var_0 );

    for (;;)
    {
        var_0 = var_1;
        var_1 = undefined;
        self waittill( "weapon_change", var_1 );

        if ( var_1 == "none" )
            continue;

        if ( var_1 == "briefcase_bomb_mp" || var_1 == "briefcase_bomb_defuse_mp" )
            continue;

        if ( _id_0454::_id_2401( var_1 ) )
        {
            if ( _id_0454::_id_23F6() && !_id_049E::_id_2390( var_1 ) )
                self._id_0E69 = undefined;

            continue;
        }

        var_2 = _func_0070( var_1, "_" );
        self._id_0C74 = undefined;

        if ( _func_006C( var_1, "ranger" ) )
            thread _id_4435( var_1 );

        if ( var_2[0] == "alt" )
        {
            var_3 = _func_006E( var_1, 4 );
            var_1 = var_3;
            var_2 = _func_0070( var_1, "_" );
        }
        else if ( var_2[0] != "iw5" && var_2[0] != "iw6" )
            var_1 = var_2[0];

        if ( var_1 != "none" && var_2[0] != "iw5" && var_2[0] != "iw6" )
        {
            if ( _id_0454::_id_23AA( var_1 ) && !_func_0012( self._id_210D[var_1 + "_mp"] ) )
                self._id_210D[var_1 + "_mp"] = _func_0093( var_1 + "_mp" );
        }
        else if ( var_1 != "none" && ( var_2[0] == "iw5" || var_2[0] == "iw6" ) )
        {
            if ( _id_0454::_id_23AA( var_1 ) && !_func_0012( self._id_210D[var_1] ) )
                self._id_210D[var_1] = _func_0093( var_1 );
        }

        self._id_0E69 = undefined;

        if ( var_2[0] == "iw5" || var_2[0] == "iw6" )
            self._id_2599 = var_1;
        else if ( var_1 != "none" && _id_27FA( var_1 + "_mp" ) )
            self._id_2599 = var_1 + "_mp";

        if ( _func_0012( self._id_0EF1 ) )
        {
            if ( var_2[0] != "iw5" && var_2[0] != "iw6" )
                var_1 += "_mp";

            weaponattachmentperkupdate( var_1, var_0 );

            if ( _func_0012( self._id_26CD ) && self._id_26CD != "specialty_null" )
            {
                if ( var_1 == self._id_2FC7 && !_id_0454::_id_0536( self._id_26CD ) )
                    _id_0454::_id_1EA8( self._id_26CD, 1 );

                if ( var_1 != self._id_2FC7 && _id_0454::_id_0536( self._id_26CD ) )
                    _id_0454::_id_057A( self._id_26CD );
            }

            if ( _func_0012( self._id_26D4 ) && self._id_26D4 != "specialty_null" )
            {
                if ( var_1 == self._id_3556 && !_id_0454::_id_0536( self._id_26D4 ) )
                    _id_0454::_id_1EA8( self._id_26D4, 1 );

                if ( var_1 != self._id_3556 && _id_0454::_id_0536( self._id_26D4 ) )
                {
                    if ( var_1 == self._id_2FC7 )
                    {
                        if ( self._id_26CD != self._id_26D4 )
                            _id_0454::_id_057A( self._id_26D4 );

                        continue;
                    }

                    _id_0454::_id_057A( self._id_26D4 );
                }
            }
        }
    }
}

_id_4444()
{
    self endon( "death" );
    self endon( "disconnect" );
    self._id_0E69 = undefined;

    for (;;)
    {
        self waittill( "weapon_switch_started", var_0 );
        thread _id_2784( self _meth_80F3() );
        self._id_0E69 = var_0;

        if ( var_0 == "none" && _func_0012( self._id_23B0 ) && self._id_23B0 )
        {
            while ( self._id_23B0 )
                wait 0.05;

            self._id_0E69 = undefined;
        }
    }
}

_id_2784( var_0 )
{
    self endon( "weapon_switch_started" );
    self endon( "weapon_change" );
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );

    if ( _id_0454::_id_2401( var_0 ) )
        return;

    wait 1.0;
    self._id_0E69 = undefined;
}

_id_4458()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "reload" );
        var_0 = self _meth_80F3();
        self._id_0C74 = undefined;

        if ( !_func_006C( var_0, "ranger" ) )
            continue;

        thread _id_4435( var_0 );
    }
}

_id_4435( var_0 )
{
    var_1 = self _meth_812E( var_0, "right" );
    var_2 = self _meth_812E( var_0, "left" );
    self endon( "reload" );
    self endon( "weapon_change" );

    for (;;)
    {
        self waittill( "weapon_fired", var_3 );

        if ( var_3 != var_0 )
            continue;

        self._id_0C74 = undefined;

        if ( _func_006C( var_0, "akimbo" ) )
        {
            var_4 = self _meth_812E( var_0, "left" );
            var_5 = self _meth_812E( var_0, "right" );

            if ( var_2 != var_4 && var_1 != var_5 )
                self._id_0C74 = 1;

            if ( !var_4 || !var_5 )
                return;

            var_2 = var_4;
            var_1 = var_5;
            continue;
        }

        if ( var_1 == 2 && !self _meth_812E( var_0, "right" ) )
        {
            self._id_0C74 = 1;
            return;
        }
    }
}

_id_23DD( var_0 )
{
    if ( var_0 == "radar_mp" || var_0 == "airstrike_mp" || var_0 == "helicopter_mp" )
        return 1;

    if ( var_0 == "briefcase_bomb_mp" )
        return 1;

    return 0;
}

_id_27FA( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    if ( _func_006C( var_0, "ac130" ) )
        return 0;

    if ( _func_006C( var_0, "uav" ) )
        return 0;

    if ( _func_006C( var_0, "killstreak" ) )
        return 0;

    var_1 = _func_009B( var_0 );

    if ( var_1 != "primary" )
        return 0;

    return 1;
}

_id_161A( var_0, var_1 )
{
    if ( _func_0012( level._id_0B2F ) )
        return;

    if ( _func_0012( self._id_160F ) )
        return;

    if ( level._id_21FB )
        return;

    var_2 = self._id_2599;

    if ( !_func_0012( var_2 ) )
        return;

    if ( var_2 == "none" )
        return;

    if ( !self _meth_80F6( var_2 ) )
        return;

    if ( _id_0454::_id_23F6() )
        return;

    var_3 = _func_0070( var_2, "_" );

    if ( var_3[0] == "alt" )
    {
        for ( var_4 = 1; var_4 < var_3.size; var_4++ )
        {
            if ( var_4 > 1 )
                var_2 += "_";

            var_2 += var_3[var_4];
        }
    }

    if ( var_2 != "iw6_riotshield_mp" )
    {
        if ( !self _meth_8130( var_2 ) )
            return;

        var_5 = self _meth_812E( var_2, "right" );
        var_6 = self _meth_812E( var_2, "left" );

        if ( !var_5 && !var_6 )
            return;

        var_7 = self _meth_812F( var_2 );
        var_8 = _func_009D( var_2 );

        if ( var_7 > var_8 )
            var_7 = var_8;

        var_9 = self _meth_80C4( var_2 );

        if ( !_func_0012( var_9 ) )
            return;

        if ( var_1 == "MOD_MELEE" )
            var_9._id_01A8 = ( var_9._id_01A8[0], var_9._id_01A8[1], var_9._id_01A8[2] - 5 );

        var_9 _meth_806C( var_5, var_7, var_6 );
    }
    else
    {
        var_9 = self _meth_80C4( var_2 );

        if ( !_func_0012( var_9 ) )
            return;

        var_9 _meth_806C( 1, 1, 0 );
    }

    self._id_160F = 1;
    var_9._id_01AB = self;
    var_9._id_2CDB = var_0;
    var_9._id_0277 = "dropped_weapon";
    var_9 thread _id_4430();
    var_9 thread _id_132F();
}

_id_13D0( var_0, var_1 )
{
    var_2 = self _meth_8006();

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = self _meth_8007( var_3 );

        if ( var_4 != var_0 )
            continue;

        var_5 = self _meth_8008( var_3 );
        self _meth_8002( var_0, var_5 );

        if ( var_5 != var_1 )
        {
            var_2 = self _meth_8006();

            for ( var_3 = 0; var_3 < var_2; var_3++ )
            {
                var_5 = self _meth_8008( var_3 );

                if ( var_5 != var_1 )
                    continue;

                var_0 = self _meth_8007( var_3 );
                self _meth_8002( var_0, var_5 );
                break;
            }
        }

        return 1;
    }

    return 0;
}

_id_132F()
{
    self endon( "death" );
    wait 60;

    if ( !_func_0012( self ) )
        return;

    self _meth_802B();
}

_id_1CF5()
{
    var_0 = self._id_0061;
    var_1 = _func_006E( var_0, 7 );
    return var_1;
}

_id_4430()
{
    self endon( "death" );
    var_0 = _id_1CF5();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( _func_0012( var_2 ) )
            break;
    }

    var_3 = var_2 _id_1CF5();

    if ( _func_0012( var_1._id_2FC7 ) && var_1._id_2FC7 == var_3 )
        var_1._id_2FC7 = var_0;

    if ( _func_0012( var_1._id_3556 ) && var_1._id_3556 == var_3 )
        var_1._id_3556 = var_0;

    if ( _func_0012( var_1._id_3E1E[var_3] ) )
    {
        var_2._id_01AB = var_1._id_3E1E[var_3];
        var_2._id_2CDB = var_1;
        var_1._id_3E1E[var_3] = undefined;
    }

    var_2._id_0277 = "dropped_weapon";
    var_2 thread _id_4430();

    if ( _func_0012( self._id_2CDB ) && self._id_2CDB == var_1 )
        var_1._id_3E1E[var_0] = self._id_01AB;
    else
        var_1._id_3E1E[var_0] = undefined;
}

_id_249B()
{
    var_0 = _id_1CF5();
    var_1 = _func_009E( var_0 );

    for ( var_2 = 1; var_1 != "none" && var_1 != var_0; var_2++ )
    {
        self _meth_806C( 0, 0, 0, var_2 );
        var_1 = _func_009E( var_1 );
    }
}

_id_1F9D( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    self waittill( "scavenger", var_1 );
    var_1 notify( "scavenger_pickup" );
    var_2 = var_1 _meth_8141();
    var_3 = var_2;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];

        if ( var_4 != "throwingknife_mp" )
            continue;

        var_5 = var_1 _meth_812E( var_4 );
        var_1 _meth_812C( var_4, var_5 + 1 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_7 = var_1 _meth_8140();
    var_8 = var_7;

    for ( var_12 = _func_00B7( var_8 ); _func_0012( var_12 ); var_12 = _func_00B8( var_8, var_12 ) )
    {
        var_9 = var_8[var_12];

        if ( !_id_0454::_id_23AA( var_9 ) && !level._id_3361 )
            continue;

        if ( _func_006C( var_9, "alt" ) && ( _func_006C( var_9, "m320" ) || _func_006C( var_9, "gl" ) || _func_006C( var_9, "gp25" ) || _func_006C( var_9, "hybrid" ) ) )
            continue;

        if ( _id_0454::_id_1E5B( var_9 ) == "weapon_projectile" )
            continue;

        var_10 = var_1 _meth_812F( var_9 );
        var_11 = _func_0093( var_9 );
        var_1 _meth_812D( var_9, var_10 + var_11 );
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_1 _id_0471::_id_40C6( "scavenger" );
}

_id_1614( var_0 )
{
    if ( level._id_21FB )
        return;

    if ( !_func_0012( var_0 ) )
        return;

    if ( var_0 == self )
        return;

    var_1 = self _meth_80C5( "scavenger_bag_mp" );
    var_1 thread _id_1F9D( self );

    if ( _func_0012( level._id_0BDE["bots_add_scavenger_bag"] ) )
        [[ level._id_0BDE["bots_add_scavenger_bag"] ]]( var_1 );
}

_id_1E58( var_0 )
{
    return 2;
}

_id_1E59( var_0 )
{
    return 1;
}

_id_1CCB()
{
    var_0 = "frag_grenade_mp";
    var_1 = self _meth_806D( var_0 );
    return var_1;
}

_id_1DDF()
{
    var_0 = "smoke_grenade_mp";
    var_1 = self _meth_806D( var_0 );
    return var_1;
}

_id_37AD( var_0, var_1, var_2 )
{
    _id_0476::_id_37AD( var_0, var_1, var_2 );
}

_id_4459( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    level endon( "game_ended" );

    if ( _func_0161( self ) )
        return;

    for (;;)
    {
        self waittill( "weapon_fired", var_1 );
        _id_0476::_id_36CC( self, 1 );
        self._id_25C6 = _func_0020();

        if ( !_id_0454::_id_23AA( var_1 ) && !_id_0454::_id_23AB( var_1 ) )
            continue;

        if ( _func_0012( self._id_210D[var_1] ) )
            thread _id_40E3( var_1 );

        var_2 = _id_0488::_id_3BA8( "totalShots" ) + 1;
        var_3 = _id_0488::_id_3BA8( "hits" );
        var_4 = _func_0050( _func_0046( var_3 ) / _func_0046( var_2 ), 0.0, 1.0 ) * 10000.0;
        _id_0488::_id_3BB1( "totalShots", var_2 );
        _id_0488::_id_3BB1( "accuracy", _func_0045( var_4 ) );
        _id_0488::_id_3BB1( "misses", _func_0045( var_2 - var_3 ) );

        if ( _func_0012( self._id_25D6 ) && self._id_25D6._id_25DA == _func_0020() )
        {
            self._id_210B = 0;
            return;
        }

        var_5 = 1;
        _id_37AD( var_1, var_5, "shots" );
        _id_37AD( var_1, self._id_210B, "hits" );
        self._id_210B = 0;
    }
}

_id_40E3( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "updateMagShots_" + var_0 );
    self._id_210D[var_0]--;
    wait 0.05;
    self._id_210D[var_0] = _func_0093( var_0 );
}

_id_0EAD( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self notify( "updateMagShots_" + var_0 );
    waittillframeend;

    if ( _func_0012( self._id_210D[var_0] ) && self._id_210D[var_0] == 0 )
    {
        var_1 = _id_0454::_id_1E5B( var_0 );
        _id_0485::_id_1AEE( var_1 );
        self._id_210D[var_0] = _func_0093( var_0 );
    }
}

_id_0EAC( var_0, var_1 )
{
    self endon( "disconnect" );

    if ( _id_0454::_id_2453( var_0, "alt_" ) )
    {
        var_2 = _func_0070( var_0, "_" );
        var_3 = var_2;

        for ( var_7 = _func_00B7( var_3 ); _func_0012( var_7 ); var_7 = _func_00B8( var_3, var_7 ) )
        {
            var_4 = var_3[var_7];

            if ( var_4 == "shotgun" )
            {
                var_5 = _func_006E( var_0, 0, 4 );

                if ( !_id_242D( var_5 ) && !_id_2443( var_5 ) )
                    self._id_210B = 1;

                continue;
            }

            if ( var_4 == "hybrid" )
            {
                var_6 = _func_006E( var_0, 4 );
                var_0 = var_6;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( !_id_242D( var_0 ) && !_id_2443( var_0 ) )
        return;

    if ( self _meth_8108() )
        return;

    switch ( _func_009A( var_0 ) )
    {
        case "smg":
        case "mg":
        case "pistol":
        case "rifle":
        case "sniper":
            self._id_210B++;
            break;
        case "spread":
            self._id_210B = 1;
            break;
        default:
            break;
    }

    if ( _func_006C( var_0, "riotshield" ) )
    {
        thread _id_0476::_id_3DCD( var_0, self._id_210B, "hits" );
        self._id_210B = 0;
    }

    waittillframeend;

    if ( _func_0012( self._id_210D[var_0] ) )
        thread _id_0EAD( var_0 );

    if ( !_func_0012( self._id_25A9[var_0] ) )
        self._id_25A9[var_0] = 0;

    if ( self._id_25A9[var_0] == _func_0020() )
        return;

    self._id_25A9[var_0] = _func_0020();
    var_8 = _id_0488::_id_3BA8( "totalShots" );
    var_9 = _id_0488::_id_3BA8( "hits" ) + 1;

    if ( var_9 <= var_8 )
    {
        _id_0488::_id_3BB1( "hits", var_9 );
        _id_0488::_id_3BB1( "misses", _func_0045( var_8 - var_9 ) );
        var_10 = _func_0050( _func_0046( var_9 ) / _func_0046( var_8 ), 0.0, 1.0 ) * 10000.0;
        _id_0488::_id_3BB1( "accuracy", _func_0045( var_10 ) );
    }
}

_id_098C( var_0, var_1 )
{
    return _id_1A3E( var_1, var_0 );
}

_id_1A3E( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_0 ) )
        return 1;

    if ( !level._id_3D7E )
        return 1;

    var_3 = var_1._id_0278;
    var_4 = level._id_1A35;

    if ( _func_0012( var_2 ) )
        var_4 = var_2;

    if ( var_4 != 0 )
        return 1;

    if ( var_1 == var_0 )
    {
        if ( _id_0454::is_aliens() )
            return 0;
        else
            return 1;
    }

    if ( !_func_0012( var_3 ) )
        return 1;

    if ( var_3 != var_0._id_0278 )
        return 1;

    return 0;
}

_id_441E()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self._id_3DE8 = undefined;
    self._id_1EF3 = 0;

    if ( _id_0454::_id_1CF4( "scr_deleteexplosivesonspawn", 1 ) == 1 )
    {
        if ( _func_0012( self._id_1531 ) )
            self._id_1531 = undefined;
        else
            _id_1306();
    }
    else
    {
        if ( !_func_0012( self._id_0D4D ) )
            self._id_0D4D = [];

        if ( !_func_0012( self._id_0EFA ) )
            self._id_0EFA = [];

        if ( !_func_0012( self._id_0C88 ) )
            self._id_0C88 = [];
    }

    thread _id_43FC();
    thread _id_43FF();
    thread _id_43FE();
    thread _id_4401();
    thread _id_1320();
    thread _id_4417();

    for (;;)
    {
        self waittill( "grenade_pullback", var_0 );

        if ( !_id_0454::is_aliens() )
            _id_37AD( var_0, 1, "shots" );

        _id_0476::_id_36CC( self, 1 );
        thread _id_442B();

        if ( var_0 == "claymore_mp" )
            continue;

        self._id_3DE8 = var_0;
        self._id_1EF3 = 1;

        if ( var_0 == "c4_mp" )
            _id_0AE7();
        else
            _id_0AEB();

        self._id_3DE8 = undefined;
    }
}

_id_0AEB()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "offhand_end" );
    self endon( "weapon_change" );
    var_0 = _func_0020();
    self waittill( "grenade_fire", var_1, var_2 );
    self._id_0E69 = undefined;
    var_1._id_01AB = self;

    switch ( var_2 )
    {
        case "frag_grenade_mp":
            if ( _func_0020() - var_0 > 1000 )
                var_1._id_23BA = 1;
        case "semtex_mp":
            var_1 thread _id_0490::_id_1F06();
            var_1._id_2CAF = self;
            break;
        case "flash_grenade_mp":
            var_3 = _func_0020() - var_0;
            var_1._id_2A9B = 1;

            if ( var_3 > 1000 )
            {
                var_1._id_23BA = 1;
                var_1._id_2A9B += _func_0048( _func_0045( var_3 / 1000 ), 5 );
            }

            var_1 thread _id_2A99();
            break;
        case "concussion_grenade_mp":
            var_1 thread _id_168E();
            break;
        case "smoke_grenadejugg_mp":
        case "smoke_grenade_mp":
            var_1 thread _id_4442();
            break;
    }
}

_id_442B()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self endon( "grenade_fire" );
    self waittill( "offhand_end" );

    if ( _func_0012( self._id_0E69 ) && self._id_0E69 != self _meth_80F3() )
        self._id_0E69 = undefined;
}

_id_4442()
{
    level endon( "smokeTimesUp" );
    var_0 = self._id_01AB;
    var_0 endon( "disconnect" );
    self waittill( "explode", var_1 );
    var_2 = 128;
    var_3 = 8;
    level thread _id_4354( var_3, var_2, var_1 );

    for (;;)
    {
        if ( !_func_0012( var_0 ) )
            break;

        var_4 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( !_func_0012( var_5 ) )
                continue;

            if ( level._id_3D7E && var_5._id_0278 == var_0._id_0278 )
                continue;

            if ( _func_0057( var_5._id_01A8, var_1 ) < var_2 * var_2 )
            {
                var_5._id_22DD = var_0;
                continue;
            }

            var_5._id_22DD = undefined;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}

_id_4354( var_0, var_1, var_2 )
{
    _id_047D::_id_4349( var_0 );
    level notify( "smokeTimesUp" );
    waittillframeend;
    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0012( var_4 ) )
            var_4._id_22DD = undefined;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_442A()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "missile_fire", var_0, var_1 );

        if ( _func_006C( var_1, "gl_" ) )
        {
            var_0._id_2FC7 = self _meth_80F4();
            var_0 thread _id_0490::_id_1F06();
        }

        switch ( var_1 )
        {
            case "at4_mp":
            case "iw5_smaw_mp":
            case "stinger_mp":
                level notify( "stinger_fired", self, var_0, self._id_3BE6 );
                thread _id_0454::_id_367C( var_0, "tag_origin", 65 );
                break;
            case "lasedStrike_missile_mp":
            case "javelin_mp":
            case "remote_mortar_missile_mp":
                level notify( "stinger_fired", self, var_0, self._id_24A9 );
                thread _id_0454::_id_367C( var_0, "tag_origin", 65 );
                break;
            default:
                break;
        }

        switch ( var_1 )
        {
            case "lasedStrike_missile_mp":
            case "at4_mp":
            case "javelin_mp":
            case "iw5_smaw_mp":
            case "remotemissile_projectile_mp":
            case "ac130_40mm_mp":
            case "ac130_105mm_mp":
            case "remote_mortar_missile_mp":
            case "rpg_mp":
                var_0 thread _id_0490::_id_1F06();
            default:
                break;
        }
    }
}

_id_441F()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "hit_by_missile", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );

        if ( !_func_0012( var_0 ) || !_func_0012( var_1 ) )
            continue;

        if ( level._id_3D7E && self._id_0278 == var_0._id_0278 )
        {
            self _meth_83BE( var_1, var_3, var_4, var_5, var_6, var_7 );
            continue;
        }

        if ( var_2 != "rpg_mp" )
        {
            self _meth_83BE( var_1, var_3, var_4, var_5, var_6, var_7 );
            continue;
        }

        if ( _func_003D( 0, 100 ) < 99 )
        {
            self _meth_83BE( var_1, var_3, var_4, var_5, var_6, var_7 );
            continue;
        }

        var_8 = _func_001E( "rocket_corpse_max_air_time", 0.5 );
        var_9 = _func_001E( "rocket_corpse_view_offset_up", 100 );
        var_10 = _func_001E( "rocket_corpse_view_offset_forward", 35 );
        self._id_2438 = 1;
        self _meth_803A( 0 );
        var_11 = self _meth_83A8( 1 );
        var_12 = var_11 / 1000.0;
        self._id_250A = _func_002D( "script_model", var_1._id_01A8 );
        self._id_250A._id_002F = var_1._id_002F;
        self._id_250A _meth_800F( var_1 );
        self._id_250A _meth_833C( "rocket_corpse" );
        self._id_250A _meth_803A( 0 );
        self _meth_82E5( 1000, self._id_01A8, var_0, var_1 );
        self._id_0B48 = self _meth_80CD( var_11 );
        self._id_0B48._id_01A8 = var_1._id_01A8;
        self._id_0B48._id_002F = var_1._id_002F;
        self._id_0B48 _meth_83A9( 0 );
        self._id_0B48 _meth_8013();
        self._id_0B48 _meth_800F( var_1 );
        self._id_0B48 _meth_803A( 0 );

        if ( !_func_0012( self._id_3CE2 ) )
            thread _id_0472::_id_067B( self._id_0B48, self, self._id_0278, 5.0 );

        self _meth_8327();
        var_13 = _func_005F( _func_0064( var_1._id_002F ) );
        var_14 = _func_005F( _func_0066( var_1._id_002F ) );
        var_15 = var_14 * var_9 + var_13 * var_10;
        var_16 = var_1._id_01A8 + var_15;
        var_17 = _func_002D( "script_model", var_16 );
        var_17 _meth_802C( "tag_origin" );
        var_17._id_002F = _func_0060( var_1._id_01A8 - var_17._id_01A8 );
        var_17 _meth_800F( var_1 );
        var_17 _meth_803A( 0 );
        self _meth_808E( var_17, "tag_origin" );

        if ( var_8 > var_12 )
            var_8 = var_12;

        var_18 = var_1 _id_0362::_id_4387( "death", var_8 );

        if ( _func_0012( var_18 ) && var_18 == "timeout" && _func_0012( var_1 ) )
            var_1 _meth_8082();

        self notify( "final_rocket_corpse_death" );
        self._id_0B48 _meth_8011();
        self._id_0B48 _meth_83A9( 1 );
        self._id_0B48 _meth_831A();
        var_17 _meth_800F( self._id_0B48 );
        self._id_2438 = undefined;
        self waittill( "death_delay_finished" );
        self _meth_808F();
        self._id_250A _meth_802B();
        var_17 _meth_802B();
    }
}

_id_443F()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "sentry_placement_finished", var_0 );
        thread _id_0454::_id_367C( var_0, "tag_flash", 65 );
    }
}

_id_168E()
{
    thread _id_0490::_id_1700();
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    var_1 = _id_1CAF( var_0, 512, 0 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_01AB ) && !_id_1A3E( self._id_01AB, var_3._id_01AB ) )
            continue;

        var_3 notify( "emp_damage", self._id_01AB, 8.0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2A99()
{
    thread _id_0490::_id_1700();
    self endon( "end_explode" );
    self waittill( "explode", var_0 );
    level thread _id_151C( var_0, self._id_01AB, self._id_2A9B );
    var_1 = _id_1CAF( var_0, 512, 0 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_01AB ) && !_id_1A3E( self._id_01AB, var_3._id_01AB ) )
            continue;

        var_3 notify( "emp_damage", self._id_01AB, 8.0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_151C( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    var_3 = 800;
    var_4 = 200;
    var_5 = var_3 * var_3;
    var_6 = var_4 * var_4;
    var_7 = 60;
    var_8 = 40;
    var_9 = 11;

    for ( var_10 = 0; var_10 < var_2; var_10++ )
    {
        if ( var_10 > 0 )
        {
            _func_00EC( var_0, "flashbang_explode_default" );
            var_11 = level._id_2EEE;

            for ( var_21 = _func_00B7( var_11 ); _func_0012( var_21 ); var_21 = _func_00B8( var_11, var_21 ) )
            {
                var_12 = var_11[var_21];

                if ( !_id_0454::_id_2430( var_12 ) || var_12._id_0201 != "playing" )
                    continue;

                var_13 = _func_0057( var_0, var_12._id_01A8 );

                if ( var_13 > var_5 )
                    continue;

                var_14 = var_12 _meth_806A();
                var_15 = var_12._id_01A8;

                switch ( var_14 )
                {
                    case "stand":
                        var_15 = ( var_15[0], var_15[1], var_15[2] + var_7 );
                        break;
                    case "crouch":
                        var_15 = ( var_15[0], var_15[1], var_15[2] + var_8 );
                        break;
                    case "prone":
                        var_15 = ( var_15[0], var_15[1], var_15[2] + var_9 );
                        break;
                }

                if ( !_func_0031( var_0, var_15, 0, var_12 ) )
                    continue;

                if ( var_13 <= var_6 )
                    var_16 = 1.0;
                else
                    var_16 = 1.0 - ( var_13 - var_6 ) / ( var_5 - var_6 );

                var_17 = _func_0066( var_12 _meth_8104() );
                var_18 = var_0 - var_15;
                var_18 = _func_005F( var_18 );
                var_19 = 0.5 * ( 1.0 + _func_005D( var_17, var_18 ) );
                var_20 = 1;
                var_12 notify( "flashbang", var_0, var_16, var_19, var_1, var_20 );
            }

            __asm_var_clear( 10 )
            __asm_var_clear( 0 )
        }

        var_22 = _id_1CAF( var_0, 512, 0 );
        var_23 = var_22;

        for ( var_25 = _func_00B7( var_23 ); _func_0012( var_25 ); var_25 = _func_00B8( var_23, var_25 ) )
        {
            var_24 = var_23[var_25];

            if ( _func_0012( var_24._id_01AB ) && !_id_1A3E( self._id_01AB, var_24._id_01AB ) )
                continue;

            var_24 notify( "emp_damage", self._id_01AB, 8.0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait( _func_003E( 0.25, 0.5 ) );
    }
}

_id_0AE7()
{
    self endon( "death" );
    self endon( "disconnect" );
    _id_0362::_id_435E( "grenade_fire", "weapon_change", "offhand_end" );
    self._id_0E69 = undefined;
}

_id_4417()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( self._id_1EF3 )
        {
            self._id_1EF3 = 0;
            continue;
        }

        if ( !_func_006C( var_1, "frag_" ) && !_func_006C( var_1, "semtex_" ) )
            continue;

        var_0._id_3DE0 = 1;
        thread _id_0454::_id_21D3( "throwbacks", 1 );
        var_0 thread _id_0490::_id_1F06();
        var_0._id_2CAF = self;
    }
}

_id_43FC()
{
    self endon( "spawned_player" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "c4" || var_1 == "c4_mp" )
        {
            if ( !self._id_0D4D.size )
                thread _id_43FD();

            if ( self._id_0D4D.size )
            {
                self._id_0D4D = _id_0362::_id_08FD( self._id_0D4D );

                if ( self._id_0D4D.size >= level._id_27EA )
                    self._id_0D4D[0] _meth_8082();
            }

            self._id_0D4D[self._id_0D4D.size] = var_0;
            var_0._id_01AB = self;
            var_0 _meth_8372( self );
            var_0._id_0278 = self._id_0278;
            var_0._id_0608 = 0;
            var_0._id_4486 = var_1;
            var_0 thread _id_0490::_id_0D4B();
            var_0 thread _id_0D4C();
            var_0 thread _id_0D4E();
            var_0 thread _id_0D53();
            var_0 thread _id_0D54();
            var_0 thread _id_4400();
        }
    }
}

_id_4400()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    self._id_028B = _func_002D( "script_origin", self._id_01A8 );
    self._id_028B._id_01AB = self;
    thread _id_1788( self._id_01AB, 1 );
    _id_0362::_id_2776( self._id_01AB._id_0278 );

    if ( _func_0163( self ) )
        self _meth_8247( "DogsDontAttack" );
}

_id_0D53()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "emp_damage", var_0, var_1 );
        _func_007F( _id_0362::_id_1CD0( "sentry_explode_mp" ), self, "tag_origin" );
        self._id_1453 = 1;
        self notify( "disabled" );
        wait( var_1 );
        self._id_1453 = undefined;
        self notify( "enabled" );
    }
}

_id_0D54()
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "emp_update" );

        if ( level._id_3D7E && level._id_3D81[self._id_0278] || !level._id_3D7E && _func_0012( level._id_1692 ) && level._id_1692 != self._id_01AB )
        {
            self._id_1453 = 1;
            self notify( "disabled" );
            continue;
        }

        self._id_1453 = undefined;
        self notify( "enabled" );
    }
}

_id_3697( var_0 )
{
    self endon( "death" );
    wait 0.05;

    if ( level._id_3D7E )
        _id_0440::_id_3749( var_0, ( 0, 0, 20 ) );
    else if ( _func_0012( self._id_01AB ) )
        _id_0440::_id_370C( self._id_01AB, ( 0, 0, 20 ) );
}

_id_4401()
{
    self endon( "spawned_player" );
    self endon( "disconnect" );
    var_0 = _func_001C( "g_gametype" );
    self._id_0EFA = [];

    for (;;)
    {
        self waittill( "grenade_fire", var_1, var_2 );

        if ( var_2 == "claymore" || var_2 == "claymore_mp" || var_2 == "alienclaymore_mp" )
        {
            if ( !_func_00E5( self ) )
            {
                var_1 _meth_802B();
                return;
            }

            var_1 _meth_82E8();
            var_1 _id_0362::_id_4365( 0.05, "missile_stuck" );

            if ( !_func_0012( self ) || !_func_00E5( self ) )
            {
                var_1 _meth_802B();
                return;
            }

            var_3 = 60;
            var_4 = ( 0, 0, 4 );
            var_5 = _func_0057( self._id_01A8, var_1._id_01A8 );
            var_6 = _func_0057( self _meth_8023(), var_1._id_01A8 );
            var_5 += 600;
            var_7 = var_1 _meth_83B2();

            if ( _func_0012( var_7 ) )
                var_1 _meth_8011();

            if ( var_5 < var_6 )
            {
                if ( var_3 * var_3 < _func_0057( var_1._id_01A8, self._id_01A8 ) )
                {
                    var_8 = _func_0030( self._id_01A8, self._id_01A8 - ( 0, 0, var_3 ), 0, self );

                    if ( var_8["fraction"] == 1 )
                    {
                        var_1 _meth_802B();

                        if ( var_0 == "aliens" )
                            self _meth_812D( "alienclaymore_mp", self _meth_812F( "alienclaymore_mp" ) + 1 );
                        else
                            self _meth_812D( "claymore_mp", self _meth_812F( "claymore_mp" ) + 1 );

                        continue;
                    }
                    else
                    {
                        var_1._id_01A8 = var_8["position"];
                        var_7 = var_8["entity"];
                    }
                }
                else
                {

                }
            }
            else if ( var_3 * var_3 < _func_0057( var_1._id_01A8, self _meth_8023() ) )
            {
                var_8 = _func_0030( self._id_01A8, self._id_01A8 - ( 0, 0, var_3 ), 0, self );

                if ( var_8["fraction"] == 1 )
                {
                    var_1 _meth_802B();

                    if ( var_0 == "aliens" )
                        self _meth_812D( "alienclaymore_mp", self _meth_812F( "alienclaymore_mp" ) + 1 );
                    else
                        self _meth_812D( "claymore_mp", self _meth_812F( "claymore_mp" ) + 1 );

                    continue;
                }
                else
                {
                    var_1._id_01A8 = var_8["position"];
                    var_7 = var_8["entity"];
                }
            }
            else
            {
                var_4 = ( 0, 0, -5 );
                var_1._id_002F += ( 0, 180, 0 );
            }

            var_1._id_002F *= ( 0, 1, 1 );
            var_1._id_01A8 += var_4;

            if ( _func_0012( var_7 ) )
                var_1 _meth_800F( var_7 );

            var_1 _meth_82E7();
            var_1 _id_0362::_id_2776( self._id_0278 );

            if ( _func_0163( var_1 ) )
                var_1 _meth_8247( "DogsDontAttack" );

            self._id_0EFA = _id_0362::_id_08FD( self._id_0EFA );

            if ( self._id_0EFA.size >= level._id_27EA )
                self._id_0EFA[0] _meth_8082();

            self._id_0EFA[self._id_0EFA.size] = var_1;
            var_1._id_01AB = self;
            var_1 _meth_8372( self );
            var_1._id_0278 = self._id_0278;
            var_1._id_4486 = var_2;
            var_1._id_028B = _func_002D( "script_origin", var_1._id_01A8 );
            var_1._id_028B._id_01AB = var_1;
            level._id_28D8[level._id_28D8.size] = var_1;
            var_1 thread _id_0D4E();
            var_1 thread _id_0D53();
            var_1 thread _id_0D54();
            var_1 thread _id_0F00();
            var_1 thread _id_1788( self, 1 );

            if ( !_id_0454::is_aliens() )
                var_1 thread _id_3697( self._id_01BC["team"] );

            self._id_0E69 = undefined;
        }
    }
}

_id_1788( var_0, var_1 )
{
    if ( !_id_0454::is_aliens() )
    {
        self notify( "equipmentWatchUse" );
        self endon( "spawned_player" );
        self endon( "disconnect" );
        self endon( "equipmentWatchUse" );
        self._id_028B _meth_803D( "HINT_NOICON" );

        if ( self._id_4486 == "c4_mp" )
            self._id_028B _meth_803E( &"MP_PICKUP_C4" );
        else if ( self._id_4486 == "claymore_mp" )
            self._id_028B _meth_803E( &"MP_PICKUP_CLAYMORE" );
        else if ( self._id_4486 == "bouncingbetty_mp" )
            self._id_028B _meth_803E( &"MP_PICKUP_BOUNCING_BETTY" );
        else if ( self._id_4486 == "motion_sensor_mp" )
            self._id_028B _meth_803E( &"MP_PICKUP_MOTION_SENSOR" );

        self._id_028B _id_0454::_id_3729( var_0 );
        self._id_028B thread _id_0454::_id_2B56( var_0 );

        if ( _func_0012( var_1 ) && var_1 )
            thread _id_4123();

        for (;;)
        {
            self._id_028B waittill( "trigger", var_0 );
            var_0 _meth_812A( "scavenger_pack_pickup" );
            var_0 _meth_812D( self._id_4486, var_0 _meth_812F( self._id_4486 ) + 1 );
            self._id_028B _meth_802B();
            self _meth_802B();
            self notify( "death" );
        }
    }
}

_id_4123()
{
    self endon( "death" );

    for (;;)
    {
        if ( _func_0012( self ) && _func_0012( self._id_028B ) )
        {
            self._id_028B._id_01A8 = self._id_01A8;

            if ( _func_0012( self._id_0B69 ) )
                self._id_0B69._id_01A8 = self._id_01A8;
        }
        else
            return;

        wait 0.05;
    }
}

_id_0F00()
{
    self endon( "death" );
    var_0 = _func_002D( "trigger_radius", self._id_01A8 + ( 0, 0, 0 - level._id_0EFF ), 0, level._id_0EFF, level._id_0EFF * 2 );
    thread _id_132A( var_0 );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( _func_001D( "scr_claymoredebug" ) != 1 )
        {
            if ( _func_0012( self._id_01AB ) )
            {
                if ( var_1 == self._id_01AB )
                    continue;

                if ( _func_0012( var_1._id_01AB ) && var_1._id_01AB == self._id_01AB )
                    continue;
            }

            if ( !_id_1A3E( self._id_01AB, var_1, 0 ) )
                continue;
        }

        if ( _func_005A( var_1 _meth_807C() ) < 10 )
            continue;

        var_2 = _func_0047( var_1._id_01A8[2] - self._id_01A8[2] );

        if ( var_2 > 128 )
            continue;

        if ( !var_1 _id_389C( self ) )
            continue;

        if ( var_1 _meth_8083( self._id_01A8, self ) > 0 )
            break;
    }

    self _meth_82D3( "claymore_activated" );

    if ( _func_00F1( var_1 ) && var_1 _id_0454::_id_0536( "specialty_delaymine" ) )
    {
        var_1 notify( "triggered_claymore" );
        wait( level._id_12FF );
    }
    else
        wait( level._id_0EFC );

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    if ( _func_0012( self._id_01AB ) && _func_0012( level._id_262E ) )
        self._id_01AB thread [[ level._id_262E ]]( "claymore_destroyed", undefined, undefined, self._id_01A8 );

    self _meth_8082();
}

_id_389C( var_0 )
{
    if ( _func_0012( var_0._id_1453 ) )
        return 0;

    var_1 = self._id_01A8 + ( 0, 0, 32 );
    var_2 = var_1 - var_0._id_01A8;
    var_3 = _func_0066( var_0._id_002F );
    var_4 = _func_005D( var_2, var_3 );

    if ( var_4 < level._id_0EFD )
        return 0;

    var_2 = _func_005F( var_2 );
    var_5 = _func_005D( var_2, var_3 );
    return var_5 > level._id_0EFB;
}

_id_132A( var_0 )
{
    self waittill( "death" );
    wait 0.05;

    if ( _func_0012( var_0 ) )
    {
        if ( _func_0012( var_0._id_028B ) )
            var_0._id_028B _meth_802B();

        var_0 _meth_802B();
    }
}

_id_0D4C()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    wait 0.05;
    self notify( "activated" );
    self._id_0608 = 1;
}

_id_43FD()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "detonated" );
    level endon( "game_ended" );
    var_0 = 0;

    for (;;)
    {
        if ( self _meth_8105() )
        {
            var_0 = 0;

            while ( self _meth_8105() )
            {
                var_0 += 0.05;
                wait 0.05;
            }

            if ( var_0 >= 0.5 )
                continue;

            var_0 = 0;

            while ( !self _meth_8105() && var_0 < 0.5 )
            {
                var_0 += 0.05;
                wait 0.05;
            }

            if ( var_0 >= 0.5 )
                continue;

            if ( !self._id_0D4D.size )
                return;

            self notify( "alt_detonate" );
        }

        wait 0.05;
    }
}

_id_43FF()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittillmatch( "detonate", "c4_mp" );
        var_0 = [];

        for ( var_1 = 0; var_1 < self._id_0D4D.size; var_1++ )
        {
            var_2 = self._id_0D4D[var_1];

            if ( _func_0012( self._id_0D4D[var_1] ) )
                var_2 thread _id_431A( 0.1 );
        }

        self._id_0D4D = var_0;
        self notify( "detonated" );
    }
}

_id_43FE()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "alt_detonate" );
        var_0 = self _meth_80F3();

        if ( var_0 != "c4_mp" )
        {
            var_1 = [];

            for ( var_2 = 0; var_2 < self._id_0D4D.size; var_2++ )
            {
                var_3 = self._id_0D4D[var_2];

                if ( _func_0012( self._id_0D4D[var_2] ) )
                    var_3 thread _id_431A( 0.1 );
            }

            self._id_0D4D = var_1;
            self notify( "detonated" );
        }
    }
}

_id_431A( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    _id_43A6();
    self _meth_8082();
}

_id_1320()
{
    self endon( "death" );
    self waittill( "disconnect" );
    var_0 = self._id_0D4D;
    var_1 = self._id_0EFA;
    wait 0.05;

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( _func_0012( var_0[var_2] ) )
            var_0[var_2] _meth_802B();
    }

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( _func_0012( var_1[var_2] ) )
            var_1[var_2] _meth_802B();
    }
}

_id_0D4E()
{
    self endon( "death" );
    self _meth_8177( 1 );
    self._id_0163 = 100000;
    self._id_010C = self._id_0163;
    var_0 = undefined;

    for (;;)
    {
        self waittill( "damage", var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_func_00F1( var_0 ) && !_func_01E9( var_0 ) )
            continue;

        if ( !_id_1A3E( self._id_01AB, var_0 ) )
            continue;

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        break;
    }

    if ( level._id_0D55 )
        wait( 0.1 + _func_003C( 0.4 ) );
    else
        wait 0.05;

    if ( !_func_0012( self ) )
        return;

    level._id_0D55 = 1;
    thread _id_321B();

    if ( _func_0012( var_4 ) && ( _func_006C( var_4, "MOD_GRENADE" ) || _func_006C( var_4, "MOD_EXPLOSIVE" ) ) )
        self._id_43D5 = 1;

    if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
        self._id_43DA = 1;

    self._id_43D8 = 1;

    if ( _func_00F1( var_0 ) )
        var_0 _id_0471::_id_40C6( "c4" );

    if ( level._id_3D7E )
    {
        if ( _func_0012( var_0 ) && _func_0012( var_0._id_01BC["team"] ) && _func_0012( self._id_01AB ) && _func_0012( self._id_01AB._id_01BC["team"] ) )
        {
            if ( var_0._id_01BC["team"] != self._id_01AB._id_01BC["team"] )
                var_0 notify( "destroyed_explosive" );
        }
    }
    else if ( _func_0012( self._id_01AB ) && _func_0012( var_0 ) && var_0 != self._id_01AB )
        var_0 notify( "destroyed_explosive" );

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    self _meth_8082( var_0 );
}

_id_321B()
{
    wait 0.05;
    level._id_0D55 = 0;
}

_id_3358( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 60; var_2++ )
        wait 0.05;
}

_id_43A6()
{
    if ( !_func_0012( self._id_1453 ) )
        return;

    self waittill( "enabled" );
}

_id_0D52( var_0 )
{
    self waittill( "activated" );
    var_1 = _func_002D( "trigger_radius", self._id_01A8 - ( 0, 0, 128 ), 0, 512, 256 );
    var_1._id_13DD = "trigger" + _func_0020() + _func_003B( 1000000 );
    var_1._id_01AB = self;
    var_1 thread _id_13DC( level._id_2CB8[var_0] );
    self waittill( "death" );
    var_1 notify( "end_detection" );

    if ( _func_0012( var_1._id_0B66 ) )
        var_1._id_0B66 _meth_82C1();

    var_1 _meth_802B();
}

_id_0EFE( var_0 )
{
    var_1 = _func_002D( "trigger_radius", self._id_01A8 - ( 0, 0, 128 ), 0, 512, 256 );
    var_1._id_13DD = "trigger" + _func_0020() + _func_003B( 1000000 );
    var_1._id_01AB = self;
    var_1 thread _id_13DC( level._id_2CB8[var_0] );
    self waittill( "death" );
    var_1 notify( "end_detection" );

    if ( _func_0012( var_1._id_0B66 ) )
        var_1._id_0B66 _meth_82C1();

    var_1 _meth_802B();
}

_id_13DC( var_0 )
{
    self endon( "end_detection" );
    level endon( "game_ended" );

    while ( !level._id_1ABD )
    {
        self waittill( "trigger", var_1 );

        if ( !var_1._id_13DA )
            continue;

        if ( level._id_3D7E && var_1._id_0278 != var_0 )
            continue;
        else if ( !level._id_3D7E && var_1 == self._id_01AB._id_01AB )
            continue;

        if ( _func_0012( var_1._id_0B68[self._id_13DD] ) )
            continue;

        var_1 thread _id_38DB( self );
    }
}

_id_378D()
{
    self._id_0B68 = [];

    if ( self._id_13DA && !self._id_0B67.size )
    {
        for ( var_0 = 0; var_0 < 4; var_0++ )
        {
            self._id_0B67[var_0] = _func_00EE( self );
            self._id_0B67[var_0]._id_02D0 = 0;
            self._id_0B67[var_0]._id_02D1 = 0;
            self._id_0B67[var_0]._id_02D2 = 0;
            self._id_0B67[var_0]._id_0028 = 0;
            self._id_0B67[var_0]._id_0035 = 1;
            self._id_0B67[var_0] _meth_82AD( "waypoint_bombsquad", 14, 14 );
            self._id_0B67[var_0] _meth_82B9( 0, 0 );
            self._id_0B67[var_0]._id_13DD = "";
        }
    }
    else if ( !self._id_13DA )
    {
        for ( var_0 = 0; var_0 < self._id_0B67.size; var_0++ )
            self._id_0B67[var_0] _meth_82C1();

        self._id_0B67 = [];
    }
}

_id_38DB( var_0 )
{
    var_1 = var_0._id_13DD;
    var_2 = -1;

    for ( var_3 = 0; var_3 < 4; var_3++ )
    {
        var_4 = self._id_0B67[var_3]._id_13DD;

        if ( var_4 == var_1 )
            return;

        if ( var_4 == "" )
            var_2 = var_3;
    }

    if ( var_2 < 0 )
        return;

    self._id_0B68[var_1] = 1;
    self._id_0B67[var_2]._id_02D0 = var_0._id_01A8[0];
    self._id_0B67[var_2]._id_02D1 = var_0._id_01A8[1];
    self._id_0B67[var_2]._id_02D2 = var_0._id_01A8[2] + 24 + 128;
    self._id_0B67[var_2] _meth_82BD( 0.25 );
    self._id_0B67[var_2]._id_0028 = 1;
    self._id_0B67[var_2]._id_13DD = var_0._id_13DD;

    while ( _func_00E5( self ) && _func_0012( var_0 ) && self _meth_8024( var_0 ) )
        wait 0.05;

    if ( !_func_0012( self ) )
        return;

    self._id_0B67[var_2]._id_13DD = "";
    self._id_0B67[var_2] _meth_82BD( 0.25 );
    self._id_0B67[var_2]._id_0028 = 0;
    self._id_0B68[var_1] = undefined;
}

_id_1C95( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    var_5 = var_1 * var_1;
    var_6 = level._id_2EEE;

    for ( var_7 = 0; var_7 < var_6.size; var_7++ )
    {
        if ( !_func_00E5( var_6[var_7] ) || var_6[var_7]._id_0201 != "playing" )
            continue;

        var_8 = _id_0454::_id_1B48( var_6[var_7] );
        var_9 = _func_0057( var_0, var_8 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_8, var_3, var_6[var_7] ) ) )
            var_4[var_4.size] = _id_0454::_id_1B47( var_6[var_7], var_8 );
    }

    var_10 = _func_00E0( "grenade", "classname" );

    for ( var_7 = 0; var_7 < var_10.size; var_7++ )
    {
        var_11 = _id_0454::_id_1B45( var_10[var_7] );
        var_9 = _func_0057( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_11, var_3, var_10[var_7] ) ) )
            var_4[var_4.size] = _id_0454::_id_1B44( var_10[var_7], var_11 );
    }

    var_12 = _func_00E0( "destructible", "targetname" );

    for ( var_7 = 0; var_7 < var_12.size; var_7++ )
    {
        var_11 = var_12[var_7]._id_01A8;
        var_9 = _func_0057( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_11, var_3, var_12[var_7] ) ) )
        {
            var_13 = _func_00E3();
            var_13._id_2426 = 0;
            var_13._id_2389 = 0;
            var_13._id_00BA = var_12[var_7];
            var_13._id_120C = var_11;
            var_4[var_4.size] = var_13;
        }
    }

    var_14 = _func_00E0( "destructable", "targetname" );

    for ( var_7 = 0; var_7 < var_14.size; var_7++ )
    {
        var_11 = var_14[var_7]._id_01A8;
        var_9 = _func_0057( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_11, var_3, var_14[var_7] ) ) )
        {
            var_13 = _func_00E3();
            var_13._id_2426 = 0;
            var_13._id_2389 = 1;
            var_13._id_00BA = var_14[var_7];
            var_13._id_120C = var_11;
            var_4[var_4.size] = var_13;
        }
    }

    var_15 = _func_00E0( "misc_turret", "classname" );
    var_16 = var_15;

    for ( var_18 = _func_00B7( var_16 ); _func_0012( var_18 ); var_18 = _func_00B8( var_16, var_18 ) )
    {
        var_17 = var_16[var_18];
        var_11 = var_17._id_01A8 + ( 0, 0, 32 );
        var_9 = _func_0057( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_11, var_3, var_17 ) ) )
        {
            switch ( var_17._id_0182 )
            {
                case "vehicle_ugv_talon_gun_mp":
                case "mp_remote_turret":
                case "mp_scramble_turret":
                case "mp_sam_turret":
                case "sentry_minigun_weak":
                    var_4[var_4.size] = _id_0454::_id_1B49( var_17, var_11 );
                    break;
            }
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_19 = _func_00E0( "script_model", "classname" );
    var_20 = var_19;

    for ( var_22 = _func_00B7( var_20 ); _func_0012( var_22 ); var_22 = _func_00B8( var_20, var_22 ) )
    {
        var_21 = var_20[var_22];

        if ( var_21._id_0182 != "projectile_bouncing_betty_grenade" && var_21._id_0182 != "ims_scorpion_body" )
            continue;

        var_11 = var_21._id_01A8 + ( 0, 0, 32 );
        var_9 = _func_0057( var_0, var_11 );

        if ( var_9 < var_5 && ( !var_2 || _id_447B( var_0, var_11, var_3, var_21 ) ) )
            var_4[var_4.size] = _id_0454::_id_1B46( var_21, var_11 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_4;
}

_id_1CAF( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    var_5 = _func_00E0( "grenade", "classname" );
    var_6 = var_5;

    for ( var_10 = _func_00B7( var_6 ); _func_0012( var_10 ); var_10 = _func_00B8( var_6, var_10 ) )
    {
        var_7 = var_6[var_10];
        var_8 = var_7._id_01A8;
        var_9 = _func_0055( var_0, var_8 );

        if ( var_9 < var_1 && ( !var_2 || _id_447B( var_0, var_8, var_3, var_7 ) ) )
            var_4[var_4.size] = var_7;
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_11 = _func_00E0( "misc_turret", "classname" );
    var_12 = var_11;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];
        var_8 = var_13._id_01A8;
        var_9 = _func_0055( var_0, var_8 );

        if ( var_9 < var_1 && ( !var_2 || _id_447B( var_0, var_8, var_3, var_13 ) ) )
            var_4[var_4.size] = var_13;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_4;
}

_id_447B( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = var_1 - var_0;

    if ( _func_005A( var_5 ) < var_2 * var_2 )
        return 1;

    var_6 = _func_005F( var_5 );
    var_4 = var_0 + ( var_6[0] * var_2, var_6[1] * var_2, var_6[2] * var_2 );
    var_7 = _func_0030( var_4, var_1, 0, var_3 );

    if ( _func_001D( "scr_damage_debug" ) != 0 || _func_001D( "scr_debugMines" ) != 0 )
    {
        thread _id_12A1( var_0, ".dmg" );

        if ( _func_0012( var_3 ) )
            thread _id_12A1( var_1, "." + var_3._id_0061 );
        else
            thread _id_12A1( var_1, ".undefined" );

        if ( var_7["fraction"] == 1 )
            thread _id_129A( var_4, var_1, ( 1, 1, 1 ) );
        else
        {
            thread _id_129A( var_4, var_7["position"], ( 1, 0.9, 0.8 ) );
            thread _id_129A( var_7["position"], var_1, ( 1, 0.4, 0.3 ) );
        }
    }

    return var_7["fraction"] == 1;
}

_id_120F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( self._id_2426 )
    {
        self._id_121B = var_5;
        self._id_00BA thread [[ level._id_0D92 ]]( var_0, var_1, var_2, 0, var_3, var_4, var_5, var_6, "none", 0 );
    }
    else
    {
        if ( self._id_2389 && ( var_4 == "artillery_mp" || var_4 == "claymore_mp" || var_4 == "stealth_bomb_mp" || var_4 == "alienclaymore_mp" ) )
            return;

        self._id_00BA notify( "damage", var_2, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ), "MOD_EXPLOSIVE", "", "", "", undefined, var_4 );
    }
}

_id_129A( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < 600; var_3++ )
        wait 0.05;
}

_id_1293( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = 16;

    var_4 = 360 / var_3;
    var_5 = [];

    for ( var_6 = 0; var_6 < var_3; var_6++ )
    {
        var_7 = var_4 * var_6;
        var_8 = _func_0040( var_7 ) * var_1;
        var_9 = _func_003F( var_7 ) * var_1;
        var_10 = var_0[0] + var_8;
        var_11 = var_0[1] + var_9;
        var_12 = var_0[2];
        var_5[var_5.size] = ( var_10, var_11, var_12 );
    }

    for ( var_6 = 0; var_6 < var_5.size; var_6++ )
    {
        var_13 = var_5[var_6];

        if ( var_6 + 1 >= var_5.size )
            var_14 = var_5[0];
        else
            var_14 = var_5[var_6 + 1];

        thread _id_129A( var_13, var_14, var_2 );
    }
}

_id_12A1( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 600; var_2++ )
        wait 0.05;
}

_id_2C78( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "death" );
    self endon( "disconnect" );

    switch ( var_1 )
    {
        case "concussion_grenade_mp":
            if ( !_func_0012( var_0 ) )
                return;
            else if ( var_2 == "MOD_IMPACT" )
                return;

            var_5 = 1;

            if ( _func_0012( var_0._id_01AB ) && var_0._id_01AB == var_4 )
                var_5 = 0;

            var_6 = 512;
            var_7 = 1 - _func_0055( self._id_01A8, var_0._id_01A8 ) / var_6;

            if ( var_7 < 0 )
                var_7 = 0;

            var_8 = 2 + 4 * var_7;
            var_8 = _id_04CA::applystunresistence( var_8 );
            wait 0.05;
            var_4 notify( "stun_hit" );
            self notify( "concussed", var_4 );

            if ( var_4 != self )
                var_4 _id_0485::_id_2FF7( "ch_alittleconcussed" );

            self _meth_8070( "concussion_grenade_mp", var_8 );
            self._id_0FE2 = _func_0020() + var_8 * 1000;

            if ( var_5 )
                var_4 thread _id_0471::_id_40C6( "stun" );

            break;
        case "weapon_cobra_mk19_mp":
            break;
        default:
            _id_0490::_id_384E( var_2, var_3 );
            break;
    }
}

_id_242D( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    if ( _func_009B( var_0 ) != "primary" )
        return 0;

    switch ( _func_009A( var_0 ) )
    {
        case "rocketlauncher":
        case "smg":
        case "mg":
        case "pistol":
        case "rifle":
        case "sniper":
        case "spread":
            return 1;
        default:
            return 0;
    }
}

_id_23A9( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    switch ( _func_009A( var_0 ) )
    {
        case "smg":
        case "mg":
        case "pistol":
        case "rifle":
        case "sniper":
        case "spread":
            return 1;
        default:
            return 0;
    }
}

_id_2395( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    return _func_009B( var_0 ) == "altmode";
}

_id_23F3( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    return _func_009B( var_0 ) == "item";
}

_id_2437( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    return _func_0099( var_0 ) == "riotshield";
}

_id_2418( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    return _func_009B( var_0 ) == "offhand";
}

_id_2443( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    if ( _func_009B( var_0 ) != "primary" )
        return 0;

    return _func_009A( var_0 ) == "pistol";
}

_id_23DC( var_0 )
{
    var_1 = _func_009A( var_0 );
    var_2 = _func_009B( var_0 );

    if ( var_1 != "grenade" )
        return 0;

    if ( var_2 != "offhand" )
        return 0;

    return 1;
}

_id_4106()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    var_0 = self._id_11BE;

    if ( _func_0012( self._id_334B ) )
        var_0 = self._id_334B;

    self._id_334A = var_0;

    for (;;)
    {
        self waittill( "weapon_change", var_1 );

        if ( var_1 == "none" )
        {
            self._id_334A = var_0;
            continue;
        }

        var_2 = _func_009B( var_1 );

        if ( var_2 != "primary" && var_2 != "altmode" )
        {
            self._id_334A = var_0;
            continue;
        }

        _id_40ED();
        self._id_334A = var_0;
        var_0 = var_1;
    }
}

_id_1692( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    thread _id_0F38();
}

_id_0F38()
{
    self endon( "disconnect" );
    self waittill( "death" );
}

_id_1E5E()
{
    var_0 = 1000;
    self._id_4481 = self _meth_8140();

    if ( self._id_4481.size )
    {
        var_1 = self._id_4481;

        for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
        {
            var_2 = var_1[var_4];
            var_3 = _id_1E66( var_2 );

            if ( var_3 == 0 )
                continue;

            if ( var_3 < var_0 )
                var_0 = var_3;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }
    else
        var_0 = 8;

    var_0 = _id_0EEF( var_0 );
    return var_0;
}

_id_1E66( var_0 )
{
    var_1 = undefined;
    var_2 = _id_0454::_id_1C59( var_0 );

    if ( _id_0454::is_aliens() )
        var_1 = _func_0045( _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 4, var_2, 8 ) );
    else
        var_1 = _func_0045( _func_00BA( "mp/statstable.csv", 4, var_2, 8 ) );

    return var_1;
}

_id_0EEF( var_0 )
{
    return _func_0050( var_0, 0.0, 10.0 );
}

_id_40ED()
{
    var_0 = undefined;
    self._id_4481 = self _meth_8140();

    if ( !self._id_4481.size )
        var_0 = 8;
    else if ( _id_0454::is_aliens() )
        var_0 = _id_1E5E();
    else
    {
        var_1 = self _meth_80F3();
        var_2 = _func_009B( var_1 );

        if ( var_2 != "primary" && var_2 != "altmode" )
        {
            if ( _func_0012( self._id_334A ) )
                var_1 = self._id_334A;
            else
                var_1 = undefined;
        }

        if ( !_func_0012( var_1 ) || !self _meth_80F6( var_1 ) )
            var_0 = _id_1E5E();
        else
        {
            var_0 = _id_1E66( var_1 );
            var_0 = _id_0EEF( var_0 );
        }
    }

    var_3 = var_0 / 10;
    self._id_4493 = var_3;

    if ( !_func_0012( self._id_0FB0 ) )
        self._id_0FB0 = 1;

    self _meth_808D( var_3 * self._id_29D3 * self._id_0FB0 );
}

_id_3AF6()
{
    if ( !_func_00F1( self ) )
        return;

    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self _meth_8150( "adjustedStance", "+stance" );
    self _meth_8150( "adjustedStance", "+goStand" );

    for (;;)
    {
        _id_0362::_id_435E( "adjustedStance", "sprint_begin", "weapon_change" );
        wait 0.5;
        self._id_3AF1 = self _meth_806A();
        var_0 = self _meth_80F4();
        var_1 = _id_0454::_id_1E5B( var_0 );

        if ( _func_0012( self._id_2C43 ) )
            continue;

        if ( self._id_3AF1 == "prone" )
        {
            if ( var_1 == "weapon_lmg" )
                _id_0454::_id_371F( 0, 40 );
            else if ( var_1 == "weapon_sniper" )
            {
                if ( _func_006C( var_0, "barrelbored" ) )
                    _id_0454::_id_371F( 0, 20 );
                else
                    _id_0454::_id_371F( 0, 60 );
            }
            else
                _id_0454::_id_371F();

            continue;
        }

        if ( self._id_3AF1 == "crouch" )
        {
            if ( var_1 == "weapon_lmg" )
                _id_0454::_id_371F( 0, 10 );
            else if ( var_1 == "weapon_sniper" )
            {
                if ( _func_006C( var_0, "barrelbored" ) )
                    _id_0454::_id_371F( 0, 10 );
                else
                    _id_0454::_id_371F( 0, 30 );
            }
            else
                _id_0454::_id_371F();

            continue;
        }

        _id_0454::_id_371F();
    }
}

_id_0D21( var_0 )
{
    var_1 = _id_0454::getattachmentlistbasenames();
    var_1 = _id_0362::_id_07EF( var_1 );
    var_2 = 149;
    var_3 = [];

    for ( var_4 = 0; var_4 <= var_2; var_4++ )
    {
        var_5 = _func_001C( "g_gametype" );

        if ( var_5 == "aliens" )
            var_6 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_4, 4 );
        else
            var_6 = _func_00BA( "mp/statstable.csv", 0, var_4, 4 );

        if ( var_6 == "" )
            continue;

        var_7 = var_6 + "_mp";

        if ( var_5 == "aliens" )
        {
            if ( !_func_006C( _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_4, 2 ), "weapon_" ) )
                continue;
        }
        else if ( !_func_006C( _func_00BA( "mp/statsTable.csv", 0, var_4, 2 ), "weapon_" ) )
            continue;

        if ( _func_009B( var_7 ) != "primary" )
            continue;

        var_8 = _func_00E3();
        var_8._id_0A9C = var_6;
        var_8._id_094F = var_7;
        var_8._id_41D1 = [];
        var_8._id_41D1[0] = var_7;
        var_9 = [];

        for ( var_10 = 0; var_10 < 6; var_10++ )
        {
            if ( var_5 == "aliens" )
                var_11 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 0, var_4, var_10 + 11 );
            else
                var_11 = _func_00BA( "mp/statStable.csv", 0, var_4, var_10 + 11 );

            if ( var_0 )
            {
                switch ( var_11 )
                {
                    case "xmags":
                    case "rof":
                    case "fmj":
                        continue;
                }
            }

            if ( var_11 == "" )
                break;

            var_9[var_11] = 1;
        }

        var_12 = [];
        var_13 = var_1;

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_11 = var_13[var_14];

            if ( !_func_0012( var_9[var_11] ) )
                continue;

            var_8._id_41D1[var_8._id_41D1.size] = var_6 + "_" + var_11 + "_mp";
            var_12[var_12.size] = var_11;
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 3 )

        for ( var_15 = 0; var_15 < var_12.size - 1; var_15++ )
        {
            var_16 = _func_00BE( "mp/attachmentCombos.csv", 0, var_12[var_15] );

            for ( var_17 = var_15 + 1; var_17 < var_12.size; var_17++ )
            {
                if ( _func_00BA( "mp/attachmentCombos.csv", 0, var_12[var_17], var_16 ) == "no" )
                    continue;

                var_8._id_41D1[var_8._id_41D1.size] = var_6 + "_" + var_12[var_15] + "_" + var_12[var_17] + "_mp";
            }
        }

        var_3[var_6] = var_8;
    }

    return var_3;
}

_id_2983()
{
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( !_func_0012( var_0 ) )
            continue;

        if ( !_func_0012( var_1 ) )
            continue;

        if ( !_func_006C( var_1, "semtex" ) )
            continue;

        var_0 waittill( "missile_stuck", var_2 );

        if ( !_func_00F1( var_2 ) && !_func_01E9( var_2 ) )
            continue;

        if ( level._id_3D7E && _func_0012( var_2._id_0278 ) && var_2._id_0278 == self._id_0278 )
        {
            var_0._id_2454 = "friendly";
            continue;
        }

        var_0._id_2454 = "enemy";
        var_0._id_3C4A = var_2;

        if ( _func_00F1( var_2 ) )
            var_2 _id_047F::_id_2EC5( "semtex_stuck", self );

        thread _id_047F::_id_3AA9( "stuck_semtex", 100 );
        self notify( "process", "ch_bullseye" );
    }
}

_id_3FD4()
{
    for (;;)
    {
        self waittill( "trigger", var_0 );
        thread _id_3FDB( var_0 );
    }
}

_id_3FDB( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_0 notify( "weapon_change", "none" );
    self waittill( "turret_deactivate" );
    var_0 notify( "weapon_change", var_0 _meth_80F3() );
}

_id_3A6A( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = ( 0, _func_003C( 360 ), 0 );

    var_4 = "projectile_bouncing_betty_grenade";
    var_5 = _func_002D( "script_model", var_0 );
    var_5._id_002F = var_3;
    var_5 _meth_802C( var_4 );
    var_5._id_01AB = var_1;
    var_5 _meth_8372( var_1 );
    var_5._id_4486 = var_2;
    level._id_28D8[level._id_28D8.size] = var_5;
    var_5._id_250D = ( 0, 0, 4 );
    var_5._id_250A = _func_002D( "script_model", var_5._id_01A8 + var_5._id_250D );
    var_5._id_250A _meth_833C( "explosive" );

    if ( !_func_0012( var_2 ) || var_2 == "bouncingbetty_mp" || var_2 == "motion_sensor_mp" || var_2 == "alienbetty_mp" )
    {
        var_1._id_1787 = _id_0362::_id_08FD( var_1._id_1787 );

        if ( var_1._id_1787.size >= level._id_27EA * 2 )
            var_1._id_1787[0] _meth_802B();

        var_1._id_1787[var_1._id_1787.size] = var_5;
    }
    else
        var_1._id_252D[var_1._id_252D.size] = var_5;

    var_5 thread _id_10E8( "projectile_bouncing_betty_grenade_bombsquad", "tag_origin", var_1 );
    var_5 thread _id_28C4();

    if ( !_id_0454::is_aliens() )
        var_5 thread _id_3697( var_1._id_01BC["team"] );

    var_5 thread _id_28CC();
    var_5 thread _id_28D7();

    if ( self != level )
    {
        var_6 = self _meth_83B2();

        if ( _func_0012( var_6 ) )
            var_5 _meth_800F( var_6 );
    }

    var_5 _id_0362::_id_2776( var_1._id_0278 );

    if ( _func_0163( var_5 ) )
    {
        if ( !_id_0454::is_aliens() )
            var_5 _meth_8247( "DogsDontAttack" );
        else
        {
            var_5 _meth_8247( "deployable_ammo" );
            var_5._id_0280 = -10000;
        }
    }

    return var_5;
}

_id_28CC()
{
    self endon( "mine_triggered" );
    self endon( "mine_selfdestruct" );
    self endon( "death" );
    self _meth_8177( 1 );
    self._id_0163 = 100000;
    self._id_010C = self._id_0163;
    var_0 = undefined;

    for (;;)
    {
        self waittill( "damage", var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_func_00F1( var_0 ) && !_func_01E9( var_0 ) )
            continue;

        if ( _func_0012( var_9 ) && var_9 == "bouncingbetty_mp" )
            continue;

        if ( _id_0454::is_aliens() && _func_0012( var_9 ) && var_9 == "alienbetty_mp" )
            continue;

        if ( !_id_1A3E( self._id_01AB, var_0 ) )
            continue;

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                    continue;
            }
        }

        break;
    }

    self notify( "mine_destroyed" );

    if ( _func_0012( var_4 ) && ( _func_006C( var_4, "MOD_GRENADE" ) || _func_006C( var_4, "MOD_EXPLOSIVE" ) ) )
        self._id_43D5 = 1;

    if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
        self._id_43DA = 1;

    self._id_43D8 = 1;

    if ( _func_00F1( var_0 ) )
        var_0 _id_0471::_id_40C6( "bouncing_betty" );

    if ( level._id_3D7E )
    {
        if ( _func_0012( var_0 ) && _func_0012( var_0._id_01BC["team"] ) && _func_0012( self._id_01AB ) && _func_0012( self._id_01AB._id_01BC["team"] ) )
        {
            if ( var_0._id_01BC["team"] != self._id_01AB._id_01BC["team"] )
                var_0 notify( "destroyed_explosive" );
        }
    }
    else if ( _func_0012( self._id_01AB ) && _func_0012( var_0 ) && var_0 != self._id_01AB )
        var_0 notify( "destroyed_explosive" );

    if ( _func_0012( self ) && self._id_4486 == "motion_sensor_mp" )
        thread minesensor( var_0 );
    else
        thread _id_28D2( var_0 );
}

_id_28D7()
{
    self endon( "mine_destroyed" );
    self endon( "mine_selfdestruct" );
    self endon( "death" );
    wait 2;
    var_0 = _func_002D( "trigger_radius", self._id_01A8, 0, level._id_28D1, level._id_28D0 );
    var_0._id_01AB = self;
    thread _id_28CE( var_0 );
    var_1 = undefined;

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !_func_0012( var_1 ) )
            continue;

        if ( _func_001D( "scr_minesKillOwner" ) != 1 )
        {
            if ( _func_0012( self._id_01AB ) )
            {
                if ( var_1 == self._id_01AB )
                    continue;

                if ( _func_0012( var_1._id_01AB ) && var_1._id_01AB == self._id_01AB )
                    continue;
            }

            if ( !_id_1A3E( self._id_01AB, var_1, 0 ) )
                continue;
        }

        if ( _func_005A( var_1 _meth_807C() ) < 10 )
            continue;

        if ( var_1 _meth_8083( self._id_01A8, self ) > 0 )
            break;
    }

    self notify( "mine_triggered" );
    self _meth_82D3( "mine_betty_click" );

    if ( _func_00F1( var_1 ) && var_1 _id_0454::_id_0536( "specialty_delaymine" ) )
    {
        var_1 notify( "triggered_mine" );
        wait( level._id_12FF );
    }
    else
        wait( level._id_28CF );

    thread _id_28C6();
}

_id_28CE( var_0 )
{
    _id_0362::_id_435E( "mine_triggered", "mine_destroyed", "mine_selfdestruct", "death" );
    var_0 _meth_802B();
}

_id_28D9()
{
    self endon( "mine_triggered" );
    self endon( "mine_destroyed" );
    self endon( "death" );
    wait( level._id_28DA );
    wait( _func_003C( 0.4 ) );
    self notify( "mine_selfdestruct" );
    thread _id_28D2();
}

_id_28C6()
{
    self _meth_82D3( "mine_betty_spin" );
    _func_007E( level._id_28C0, self._id_01A8 );

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    var_0 = self._id_01A8 + ( 0, 0, 64 );
    self _meth_8165( var_0, 0.7, 0, 0.65 );
    self._id_250A _meth_8165( var_0 + self._id_250D, 0.7, 0, 0.65 );
    self _meth_8174( ( 0, 750, 32 ), 0.7, 0, 0.65 );
    thread _id_2F3B();
    wait 0.65;

    if ( _func_0012( self ) && self._id_4486 == "motion_sensor_mp" )
        thread minesensor();
    else
        thread _id_28D2();
}

_id_28D2( var_0 )
{
    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    if ( !_func_0012( var_0 ) )
        var_0 = self._id_01AB;

    self _meth_82D3( "grenade_explode_metal" );
    var_1 = self _meth_806E( "tag_fx" );
    _func_007E( level._id_28BE, var_1 );
    wait 0.05;

    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    self _meth_82E8();

    if ( !_id_0454::is_aliens() )
        self _meth_8081( self._id_01A8, level._id_28CD, level._id_28CA, level._id_28CB, var_0, "MOD_EXPLOSIVE", "bouncingbetty_mp" );
    else
        self _meth_8081( self._id_01A8, level._id_28CD, level._id_28CA, level._id_28CB, var_0, "MOD_EXPLOSIVE", "alienbetty_mp" );

    if ( _func_0012( self._id_01AB ) && _func_0012( level._id_262E ) )
        self._id_01AB thread [[ level._id_262E ]]( "mine_destroyed", undefined, undefined, self._id_01A8 );

    wait 0.2;

    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    self._id_250A _meth_802B();
    self _meth_802B();
}

minesensor( var_0 )
{
    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    if ( !_func_0012( var_0 ) )
        var_0 = self._id_01AB;

    self _meth_82D3( "grenade_explode_metal" );
    var_1 = self _meth_806E( "tag_fx" );
    _func_007E( level._id_28BE, var_1 );
    _id_0362::_id_4341();

    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    self _meth_82E8();
    var_0 thread _id_0471::_id_40C6( "hitmotionsensor" );
    var_2 = [];
    var_3 = level._id_2D14;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4._id_0278 == self._id_01AB._id_0278 )
            continue;

        if ( !_id_0454::_id_2430( var_4 ) )
            continue;

        if ( _func_0056( self._id_01A8, var_4._id_01A8 ) < 300 )
            var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_6 = var_2;

    for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
    {
        var_4 = var_6[var_7];
        level thread markplayer( var_4, self._id_01AB );
        level thread sensorscreeneffects( var_4, self._id_01AB );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )

    if ( _func_0012( self._id_01AB ) && _func_0012( level._id_262E ) )
        self._id_01AB thread [[ level._id_262E ]]( "mine_destroyed", undefined, undefined, self._id_01A8 );

    wait 0.2;

    if ( !_func_0012( self ) || !_func_0012( self._id_01AB ) )
        return;

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    self._id_250A _meth_802B();
    self _meth_802B();
}

markplayer( var_0, var_1 )
{
    if ( var_0 == var_1 )
        return;

    var_0 endon( "death" );
    var_0 _meth_83C2( 1 );
    var_2 = var_0 _id_0440::_id_36CD( var_1._id_0278, "waypoint_kill", ( 0, 0, 72 ), 4, 4, undefined, undefined, undefined, 1, undefined, 0 );
    wait 8;

    if ( _func_0012( var_0 ) )
        var_0 _meth_83C3();

    if ( _func_0012( var_2 ) )
        var_2 _meth_82C1();
}

sensorscreeneffects( var_0, var_1 )
{
    if ( var_0 == var_1 )
        return;

    if ( _func_0161( var_0 ) )
        return;

    var_2 = "coup_sunblind";
    var_0 _meth_8132( "ui_hud_shake", 1 );
    var_0 _meth_8147( var_2, 0.05 );
    wait 0.05;
    var_0 _meth_8147( var_2, 0 );

    if ( _func_0012( level._id_2B64 ) )
        var_0 _meth_8147( level._id_2B72, 0.15 );
    else
        var_0 _meth_8147( "", 0.5 );
}

_id_2F3B()
{
    self endon( "death" );
    var_0 = _func_0020() + 1000;

    while ( _func_0020() < var_0 )
    {
        wait 0.05;
        _func_007F( level._id_28C3, self, "tag_fx_spin1" );
        _func_007F( level._id_28C3, self, "tag_fx_spin3" );
        wait 0.05;
        _func_007F( level._id_28C3, self, "tag_fx_spin2" );
        _func_007F( level._id_28C3, self, "tag_fx_spin4" );
    }
}

_id_28C7( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6[0] = ( 1, 0, 0 );
    var_6[1] = ( 0, 1, 0 );

    if ( var_1[2] < var_5 )
        var_7 = 0;
    else
        var_7 = 1;

    var_8 = ( var_0[0], var_0[1], var_5 );
    var_9 = ( var_1[0], var_1[1], var_5 );
    thread _id_1293( var_8, level._id_28CD, var_6[var_7], 32 );
    var_10 = _func_0057( var_0, var_1 );

    if ( var_10 > var_2 )
        var_7 = 0;
    else
        var_7 = 1;

    thread _id_129A( var_8, var_9, var_6[var_7] );
}

_id_28C9( var_0, var_1 )
{
    if ( _func_00F1( var_1 ) && _func_00E5( var_1 ) && var_1._id_0201 == "playing" )
        var_2 = var_1 _id_0454::_id_1DF2();
    else if ( var_1._id_0061 == "misc_turret" )
        var_2 = var_1._id_01A8 + ( 0, 0, 32 );
    else
        var_2 = var_1._id_01A8;

    var_3 = 0;
    var_4 = var_0._id_01A8[2] + var_3 + level._id_28C8;
    var_5 = var_0._id_01A8[2] + var_3 - level._id_28C8;

    if ( var_2[2] > var_4 || var_2[2] < var_5 )
        return 0;

    return 1;
}

_id_4425()
{
    self endon( "disconnect" );
    self endon( "spawned_player" );

    if ( _func_0012( self._id_1787 ) )
    {
        if ( _id_0454::_id_1CF4( "scr_deleteexplosivesonspawn", 1 ) == 1 )
        {
            if ( _func_0012( self._id_1532 ) )
                self._id_1532 = undefined;
            else
                _id_1307();
        }
    }
    else
        self._id_1787 = [];

    if ( !_func_0012( self._id_252D ) )
        self._id_252D = [];

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "bouncingbetty" || var_1 == "bouncingbetty_mp" || var_1 == "motion_sensor_mp" || var_1 == "alienbetty_mp" )
        {
            if ( !_func_00E5( self ) )
            {
                var_0 _meth_802B();
                return;
            }

            _id_0476::_id_36CC( self, 1 );
            var_0 thread _id_28DB( self, var_1 );
        }
    }
}

_id_28DB( var_0, var_1 )
{
    self._id_01AB = var_0;
    self waittill( "missile_stuck" );

    if ( !_func_0012( var_0 ) )
        return;

    var_2 = _func_0030( self._id_01A8 + ( 0, 0, 4 ), self._id_01A8 - ( 0, 0, 4 ), 0, self );
    var_3 = var_2["position"];

    if ( var_2["fraction"] == 1 )
    {
        var_3 = _func_0035( self._id_01A8, 12, 0, 32 );
        var_2["normal"] *= -1;
    }

    var_4 = _func_005F( var_2["normal"] );
    var_5 = _func_0060( var_4 );
    var_5 += ( 90, 0, 0 );
    var_6 = _id_3A6A( var_3, var_0, var_1, var_5 );
    var_6._id_028B = _func_002D( "script_origin", var_6._id_01A8 + ( 0, 0, 25 ) );
    var_6._id_028B._id_01AB = var_6;
    var_6 thread _id_1788( var_0 );
    var_0 thread _id_28DD( var_6 );
    var_0 thread _id_28DC( var_6 );
    self _meth_802B();
}

_id_28DD( var_0 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    self waittill( "disconnect" );

    if ( _func_0012( var_0._id_028B ) )
        var_0._id_028B _meth_802B();

    var_0 _meth_802B();
}

_id_28DC( var_0 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );

    if ( _id_0454::_id_0BF7() )
        return;

    _id_0362::_id_4373( "joined_team", "joined_spectators" );

    if ( _func_0012( var_0._id_028B ) )
        var_0._id_028B _meth_802B();

    var_0 _meth_802B();
}

_id_28C4()
{
    var_0["friendly"] = _func_0083( level._id_28BC["friendly"], self _meth_806E( "tag_fx" ) );
    var_0["enemy"] = _func_0083( level._id_28BC["enemy"], self _meth_806E( "tag_fx" ) );
    thread _id_28C5( var_0 );
    self waittill( "death" );
    var_0["friendly"] _meth_802B();
    var_0["enemy"] _meth_802B();
}

_id_28C5( var_0 )
{
    self endon( "death" );
    var_1 = self._id_01AB._id_0278;
    wait 0.05;
    _func_0084( var_0["friendly"] );
    _func_0084( var_0["enemy"] );

    for (;;)
    {
        var_0["friendly"] _meth_82E8();
        var_0["enemy"] _meth_82E8();
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( level._id_3D7E )
            {
                if ( var_3._id_0278 == var_1 )
                    var_0["friendly"] _meth_8328( var_3 );
                else
                    var_0["enemy"] _meth_8328( var_3 );

                continue;
            }

            if ( var_3 == self._id_01AB )
            {
                var_0["friendly"] _meth_8328( var_3 );
                continue;
            }

            var_0["enemy"] _meth_8328( var_3 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level _id_0362::_id_4373( "joined_team", "player_spawned" );
    }
}

_id_1306()
{
    if ( _func_0012( self._id_0D4D ) )
    {
        for ( var_0 = 0; var_0 < self._id_0D4D.size; var_0++ )
        {
            if ( _func_0012( self._id_0D4D[var_0] ) )
            {
                if ( _func_0012( self._id_0D4D[var_0]._id_028B ) )
                    self._id_0D4D[var_0]._id_028B _meth_802B();

                self._id_0D4D[var_0] _meth_802B();
            }
        }
    }

    self._id_0D4D = [];

    if ( _func_0012( self._id_0EFA ) )
    {
        for ( var_0 = 0; var_0 < self._id_0EFA.size; var_0++ )
        {
            if ( _func_0012( self._id_0EFA[var_0] ) )
            {
                if ( _func_0012( self._id_0EFA[var_0]._id_028B ) )
                    self._id_0EFA[var_0]._id_028B _meth_802B();

                self._id_0EFA[var_0] _meth_802B();
            }
        }
    }

    self._id_0EFA = [];

    if ( _func_0012( self._id_0C88 ) )
    {
        for ( var_0 = 0; var_0 < self._id_0C88.size; var_0++ )
        {
            if ( _func_0012( self._id_0C88[var_0] ) )
            {
                if ( _func_0012( self._id_0C88[var_0]._id_028B ) )
                    self._id_0C88[var_0]._id_028B _meth_802B();

                self._id_0C88[var_0] _meth_802B();
            }
        }
    }

    self._id_0C88 = [];
}

_id_1307()
{
    if ( _func_0012( self._id_1787 ) )
    {
        self._id_1787 = _id_0362::_id_08FD( self._id_1787 );
        var_0 = self._id_1787;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( _func_0012( var_1._id_028B ) )
                var_1._id_028B _meth_802B();

            var_1 _meth_802B();
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_3E76( var_0 )
{
    var_0 _id_1306();
    var_0 _id_1307();

    if ( _func_0012( self._id_0D4D ) )
        var_0._id_0D4D = _id_0362::_id_08FD( self._id_0D4D );
    else
        var_0._id_0D4D = undefined;

    if ( _func_0012( self._id_0EFA ) )
        var_0._id_0EFA = _id_0362::_id_08FD( self._id_0EFA );
    else
        var_0._id_0EFA = undefined;

    if ( _func_0012( self._id_0C88 ) )
        var_0._id_0C88 = _id_0362::_id_08FD( self._id_0C88 );
    else
        var_0._id_0C88 = undefined;

    if ( _func_0012( self._id_1787 ) )
        var_0._id_1787 = _id_0362::_id_08FD( self._id_1787 );
    else
        var_0._id_1787 = undefined;

    if ( _func_0012( self._id_252D ) )
        var_0._id_252D = _id_0362::_id_08FD( self._id_252D );
    else
        var_0._id_252D = undefined;

    if ( _func_0012( var_0._id_0D4D ) )
    {
        var_1 = var_0._id_0D4D;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            var_2._id_01AB = var_0;
            var_2 thread _id_1788( var_0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( var_0._id_0EFA ) )
    {
        var_4 = var_0._id_0EFA;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];
            var_5._id_01AB = var_0;
            var_5 thread _id_1788( var_0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( var_0._id_0C88 ) )
    {
        var_7 = var_0._id_0C88;

        for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
        {
            var_8 = var_7[var_9];
            var_8._id_01AB = var_0;
            var_8 thread _id_1788( var_0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( var_0._id_1787 ) )
    {
        var_10 = var_0._id_1787;

        for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
        {
            var_11 = var_10[var_12];
            var_11._id_01AB = var_0;
            var_11 thread _id_1788( var_0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( var_0._id_252D ) )
    {
        var_13 = var_0._id_252D;

        for ( var_15 = _func_00B7( var_13 ); _func_0012( var_15 ); var_15 = _func_00B8( var_13, var_15 ) )
        {
            var_14 = var_13[var_15];
            var_14._id_01AB = var_0;
            var_14 thread _id_1788( var_0 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    self._id_0D4D = [];
    self._id_0EFA = [];
    self._id_0C88 = [];
    self._id_1787 = [];
    self._id_252D = [];
    self._id_1531 = 1;
    self._id_1532 = 1;
}
