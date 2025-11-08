
init()
{
    level._id_0BCC["vehicle_flares"] = _func_013A( "vfx/iw8_mp/killstreak/vfx_apache_angel_flares.vfx" );
    level._id_0BCC["jet_flares"] = _func_013A( "vfx/iw8_mp/killstreak/vfx_harrier_angel_flares.vfx" );

    if ( level.gametype != "br" )
        level thread _id_68F0();
}

_id_68F0()
{
    var_0 = scripts\mp\_spawnlogic::_id_6D4E( "mp_tdm_spawn_allies_start" );
    var_1 = 0;
    var_2 = 0;

    foreach ( var_4 in var_0 )
    {
        var_1++;
        var_2 += var_4.origin[2];
    }

    if ( var_1 > 0 )
        level._id_1F9C = var_2 / var_1;
    else
        level._id_1F9C = 0;
}

_id_99F2( var_0, var_1, var_2 )
{
    level._id_364B["explode"]["death"][var_0] = _func_013A( var_1 );
    level._id_9460[var_0] = var_2;
}

_id_108A( var_0, var_1 )
{
    level._id_364B["explode"]["air_death"][var_0] = _func_013A( var_1 );
}

_id_45B8()
{
    _func_019B( level._id_364B["light"]["left"], self, "tag_light_L_wing" );
    wait 0.05;
    _func_019B( level._id_364B["light"]["right"], self, "tag_light_R_wing" );
    wait 0.05;
    _func_019B( level._id_364B["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_019B( level._id_364B["light"]["tail"], self, "tag_light_tail" );
}

_id_FE78( var_0, var_1 )
{
    return _id_F785( var_0, "helicopter" );
}

_id_F785( var_0, var_1 )
{
    var_2 = 1;

    if ( isdefined( level._id_3643 ) )
        var_3 = 1;
    else
        var_3 = 0;

    if ( isdefined( level._id_3643 ) && var_3 )
    {
        self iprintlnbold( &"KILLSTREAKS_HELI_IN_QUEUE" );

        if ( isdefined( var_1 ) && var_1 != "helicopter" )
            var_4 = "helicopter_" + var_1;
        else
            var_4 = "helicopter";

        var_5 = spawn( "script_origin", ( 0, 0, 0 ) );
        var_5 _meth_81A5();
        var_5 thread _id_4778( self, "disconnect" );
        var_5._id_032F = self;
        var_5._id_936C = var_0;
        var_5._id_77E7 = var_1;
        var_5._id_EA12 = var_4;
        scripts\mp\utility\_script::_id_BEC7( "helicopter", var_5 );
        return 0;
    }
    else if ( scripts\mp\utility\_killstreak::_id_41B0() >= scripts\mp\utility\_killstreak::_id_9CB9() || level._id_59E1 + var_2 >= scripts\mp\utility\_killstreak::_id_9CB9() )
    {
        self iprintlnbold( &"KILLSTREAKS/TOO_MANY_VEHICLES" );
        return 0;
    }

    var_2 = 1;
    _id_E6B7( var_0, var_1 );
    return 1;
}

_id_4778( var_0, var_1 )
{
    self endon( "death" );
    var_0 waittill( var_1 );
    self delete();
}

_id_E6B7( var_0, var_1 )
{
    scripts\mp\utility\_killstreak::_id_7DEF();
    var_2 = undefined;

    if ( !isdefined( var_1 ) )
        var_1 = "";

    var_3 = "helicopter";
    var_4 = self.pers["team"];
    var_2 = level._id_7743[randomint( level._id_7743.size )];
    scripts\common\utility::_id_F73A( level._id_9BB4, var_3, self.origin );
    thread _id_7750( var_0, self, var_2, self.pers["team"], var_1 );
}

_id_BB68()
{
    level._id_7729["allies"]["hit"] = "veh_chopper_support_hit";
    level._id_7729["allies"]["hitsecondary"] = "cobra_helicopter_secondary_exp";
    level._id_7729["allies"]["spinloop"] = "cobra_helicopter_dying_loop";
    level._id_7729["allies"]["spinstart"] = "cobra_helicopter_dying_layer";
    level._id_7729["allies"]["crash"] = "exp_helicopter_fuel";
    level._id_7729["allies"]["missilefire"] = "weap_cobra_missile_fire";
    level._id_7729["axis"]["hit"] = "veh_chopper_support_hit";
    level._id_7729["axis"]["hitsecondary"] = "cobra_helicopter_secondary_exp";
    level._id_7729["axis"]["spinloop"] = "cobra_helicopter_dying_loop";
    level._id_7729["axis"]["spinstart"] = "cobra_helicopter_dying_layer";
    level._id_7729["axis"]["crash"] = "exp_helicopter_fuel";
    level._id_7729["axis"]["missilefire"] = "weap_cobra_missile_fire";
}

_id_76CA()
{
    var_0 = self.team;

    if ( level._id_A2FC )
        var_0 = "axis";

    return var_0;
}

_id_E15A( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_020D( var_0, var_1, var_2, var_3, var_4 );

    if ( !isdefined( var_5 ) )
        return undefined;

    if ( var_4 == "vehicle_battle_hind" )
        var_5._id_7756 = "cobra";
    else
        var_5._id_7756 = level._id_7757[var_4];

    var_5 thread [[ level._id_9460[var_5._id_7756] ]]();
    var_5 scripts\mp\utility\_killstreak::_id_115E( var_5 _meth_8130() );
    var_5._id_11012 = ( 0, 0, var_5 _meth_817B( "tag_origin" )[2] - var_5 _meth_817B( "tag_ground" )[2] );
    var_5._id_1E2E = _func_014A( var_5, level._id_767C, level._id_767B );
    return var_5;
}

_id_779E( var_0 )
{
    if ( gettime() - level._id_8FEB < 6000 )
        return;

    level._id_8FEB = gettime();
    var_1 = randomint( level._id_779E[var_0].size );
    var_2 = level._id_779E[var_0][var_1];
    var_3 = scripts\mp\utility\_teams::_id_6DDF( self.team ) + "tl" + var_2;
    self _meth_8275( var_3 );
}

_id_FC02( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        var_3._id_FF63 = [];
        var_3._id_A57A = 0;
    }

    foreach ( var_6 in level.players )
    {
        if ( !isalive( var_6 ) )
            continue;

        if ( var_6.team == self.team )
            continue;

        foreach ( var_3 in var_0 )
        {
            if ( distancesquared( var_6.origin, var_3.origin ) > 1048576 )
                continue;

            var_3._id_FF63[var_3._id_FF63.size] = var_6;
        }
    }

    var_10 = var_0[0];

    foreach ( var_3 in var_0 )
    {
        var_12 = _func_0096( var_3._id_047E, "targetname" );

        foreach ( var_6 in var_3._id_FF63 )
        {
            var_3._id_A57A += 1;

            if ( scripts\engine\_trace::_id_0B76( var_6.origin + ( 0, 0, 32 ), var_12.origin, 0, var_6 ) )
                var_3._id_A57A += 3;
        }

        if ( var_3._id_A57A > var_10._id_A57A )
            var_10 = var_3;
    }

    return _func_0096( var_10._id_047E, "targetname" );
}

_id_7750( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_2.origin;
    var_6 = var_2.angles;
    var_7 = "cobra_mp";
    var_8 = "vehicle_battle_hind";
    var_9 = _id_E15A( var_1, var_5, var_6, var_7, var_8 );

    if ( !isdefined( var_9 ) )
        return;

    level._id_3643 = var_9;

    if ( var_3 == "allies" )
        level._id_150F = var_9;
    else
        level._id_1FE4 = var_9;

    var_9._id_77E7 = var_4;
    var_9._id_936C = var_0;
    var_9.team = var_3;
    var_9.pers["team"] = var_3;
    var_9.owner = var_1;
    var_9 _meth_835F( var_1 );
    var_9._id_E6FB = var_2;
    var_9._id_029D = level._id_76ED;
    var_9._id_EEAC = level._id_774F;
    var_9._id_BCDD = undefined;
    var_9._id_CFE9 = undefined;
    var_9._id_0073 = undefined;
    var_9._id_41F6 = "ok";
    var_9 _id_0812::_id_C2B2( "Killstreak_Air", var_1 );
    var_9._id_51B3 = 0;

    if ( var_4 == "flares" || var_4 == "minigun" )
        var_9 thread scripts\mp\killstreaks\_flares::_id_5C81( 1 );

    var_9 thread _id_76E3( var_1 );
    var_9 thread _id_76E2( var_1 );
    var_9 thread _id_76E4( var_1 );
    var_9 thread _id_7699( var_4 );
    var_9 thread _id_7760();
    var_9 thread _id_775F();
    var_9 thread _id_76B4();
    var_9 endon( "helicopter_done" );
    var_9 endon( "crashing" );
    var_9 endon( "leaving" );
    var_9 endon( "death" );
    var_10 = _func_0097( "heli_attack_area", "targetname" );
    var_11 = undefined;
    var_11 = level._id_76EB[randomint( level._id_76EB.size )];
    var_9 _id_76BF( var_2 );
    var_9 thread _id_774E();
    var_9 thread _id_76E6( 60.0 );
    var_9 thread _id_76BE( var_11 );
}

_id_76B4()
{
    var_0 = self _meth_8130();
    scripts\engine\_utility::_id_10881( "death", "crashing", "leaving" );
    scripts\mp\utility\_killstreak::_id_C4A9( var_0 );
    self notify( "helicopter_done" );
    self notify( "helicopter_removed" );
    var_1 = undefined;
    var_2 = scripts\mp\utility\_script::_id_BED5( "helicopter" );

    if ( !isdefined( var_2 ) )
        level._id_3643 = undefined;
    else
    {
        var_1 = var_2._id_032F;
        var_3 = var_2._id_936C;
        var_4 = var_2._id_EA12;
        var_5 = var_2._id_77E7;
        var_2 delete();

        if ( isdefined( var_1 ) && ( var_1._id_03B8 == "playing" || var_1._id_03B8 == "dead" ) )
        {
            var_1 _id_E6B7( var_3, var_5 );
            return;
        }

        level._id_3643 = undefined;
    }
}

_id_774E()
{
    self notify( "heli_targeting" );
    self endon( "heli_targeting" );
    self endon( "death" );
    self endon( "helicopter_done" );

    for (;;)
    {
        var_0 = [];
        self._id_BCDD = undefined;
        self._id_CFE9 = undefined;

        foreach ( var_2 in level._id_33FD )
        {
            wait 0.05;

            if ( !_id_31F2( var_2 ) )
                continue;

            var_0[var_0.size] = var_2;
        }

        if ( var_0.size )
        {
            for ( var_4 = _id_6913( var_0 ); !isdefined( var_4 ); var_4 = _id_6913( var_0 ) )
                waitframe;

            self._id_BCDD = var_4;
            self notify( "primary acquired" );
        }

        if ( isdefined( self._id_BCDD ) )
        {
            _id_5B84( self._id_BCDD );
            continue;
        }

        wait 0.25;
    }
}

_id_31F2( var_0 )
{
    var_1 = 1;

    if ( !isalive( var_0 ) || isdefined( var_0._id_03B8 ) && var_0._id_03B8 != "playing" )
        return 0;

    if ( _func_0057( var_0.origin, self.origin ) > level._id_775B )
        return 0;

    if ( !self.owner scripts\mp\utility\_player::_id_881D( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_E393 ) && ( gettime() - var_0._id_E393 ) / 1000 <= 5 )
        return 0;

    if ( var_0 scripts\mp\utility\_perk::_hasperk( "specialty_blindeye" ) )
        return 0;

    var_2 = self.origin + ( 0, 0, -160 );
    var_3 = anglestoforward( self.angles );
    var_4 = var_2 + 144 * var_3;

    if ( var_0 _meth_83CC( var_4, self ) < level._id_774D )
        return 0;

    return var_1;
}

_id_6913( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        _id_FBB2( var_2 );
    }

    var_4 = 0;
    var_5 = undefined;
    var_6 = _func_0097( "minimap_corner", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        if ( var_6.size == 2 )
        {
            var_8 = var_6[0].origin;
            var_9 = var_6[0].origin;

            if ( var_6[1].origin[0] > var_9[0] )
                var_9 = ( var_6[1].origin[0], var_9[1], var_9[2] );
            else
                var_8 = ( var_6[1].origin[0], var_8[1], var_8[2] );

            if ( var_6[1].origin[1] > var_9[1] )
                var_9 = ( var_9[0], var_6[1].origin[1], var_9[2] );
            else
                var_8 = ( var_8[0], var_6[1].origin[1], var_8[2] );

            if ( var_2.origin[0] < var_8[0] || var_2.origin[0] > var_9[0] || var_2.origin[1] < var_8[1] || var_2.origin[1] > var_9[1] )
                continue;
        }

        if ( var_2._id_F168 < var_4 )
            continue;

        if ( !scripts\engine\_trace::_id_0B76( var_2.origin + ( 0, 0, 32 ), self.origin, 0, self ) )
        {
            wait 0.05;
            continue;
        }

        var_4 = var_2._id_F168;
        var_5 = var_2;
    }

    return var_5;
}

_id_FBB2( var_0 )
{
    var_0._id_F168 = 0;
    var_1 = _func_0057( var_0.origin, self.origin );
    var_0._id_F168 += ( level._id_775B - var_1 ) / level._id_775B * 100;

    if ( isdefined( self._id_0073 ) && var_0 == self._id_0073 )
        var_0._id_F168 += 100;

    if ( isplayer( var_0 ) )
        var_0._id_F168 += var_0._id_038F * 4;

    if ( isdefined( var_0._id_1903 ) )
        var_0._id_F168 -= var_0._id_1903;

    if ( var_0._id_F168 <= 0 )
        var_0._id_F168 = 1;
}

_id_770D()
{
    self _meth_8087();
    self _meth_807D();
    self _meth_8436( 80, 35 );
    self _meth_83BA( 75, 45, 45 );
    self _meth_834A( 30, 30 );
    self _meth_8356( 256 );
    self _meth_8395( 0.9 );
}

_id_1120( var_0 )
{
    self endon( "death" );
    self._id_C0EE += var_0;
    wait 4.0;
    self._id_C0EE -= var_0;
}

_id_A007( var_0 )
{
    var_1 = var_0._id_0073;
    var_2 = var_0._id_A91E;
    var_3 = var_0._id_9CD6;
    var_4 = var_0._id_0145;
    var_5 = var_0._id_7C97;
    var_6 = var_4;
    var_7 = 2;
    var_8 = 3;
    var_9 = 4;

    if ( isdefined( self._id_77E7 ) && self._id_77E7 == "dronedrop" )
    {
        var_7 = 1;
        var_8 = 1;
        var_9 = 2;
    }

    var_6 = scripts\mp\utility\_killstreak::_id_6B66( var_1, var_2, var_3, var_6, self._id_029D, var_7, var_8, var_9 );
    thread _id_1120( var_6 );
    self notify( "heli_damage_fx" );
    return var_6;
}

_id_7433( var_0 )
{
    var_1 = var_0._id_0073;
    var_2 = var_0._id_A91E;
    var_3 = var_0._id_9CD6;
    var_4 = var_0._id_0145;
    var_5 = var_0._id_7C97;

    if ( isdefined( var_1 ) )
    {
        var_6 = level._id_776D[self._id_EA12];
        var_7 = scripts\mp\_damage::_id_AB18( self._id_EA12, var_1, var_2, var_3, var_4, var_6._id_CC16, var_6._id_484C, var_6._id_2F66 );

        if ( var_7 )
        {
            var_1 notify( "destroyed_helicopter" );
            self._id_8D87 = var_1;
        }
    }
}

_id_7699( var_0, var_1, var_2 )
{
    self endon( "crashing" );
    self endon( "leaving" );
    self._id_EA12 = var_0;
    self._id_C0EE = 0;

    if ( !istrue( var_2 ) )
        thread _id_76D2();

    scripts\mp\_damage::_id_A0FF( self._id_029D, "helicopter", ::_id_7433, ::_id_A007, 1, var_1 );
}

_id_7760()
{
    self endon( "death" );
    self endon( "leaving" );
    self endon( "crashing" );
    self.owner endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "emp_damage", var_0, var_1 );
        self._id_51B3 = 1;

        if ( isdefined( self._id_9E71 ) )
            self._id_9E71 notify( "stop_shooting" );

        if ( isdefined( self._id_9E74 ) )
            self._id_9E74 notify( "stop_shooting" );

        wait(var_1);
        self._id_51B3 = 0;

        if ( isdefined( self._id_9E71 ) )
            self._id_9E71 notify( "turretstatechange" );

        if ( isdefined( self._id_9E74 ) )
            self._id_9E74 notify( "turretstatechange" );
    }
}

_id_76D2()
{
    self endon( "leaving" );
    self endon( "crashing" );
    self._id_41F6 = "ok";
    self._id_9097 = "ok";
    self _meth_8306( 3 );
    var_0 = 3;
    self _meth_8306( var_0 );
    var_1 = level._id_776D[self._id_EA12];

    for (;;)
    {
        self waittill( "heli_damage_fx" );

        if ( var_0 > 0 && self._id_014E >= self._id_029D )
        {
            var_0 = 0;
            self _meth_8306( var_0 );
            _func_021C( level._id_364B["damage"]["heavy_smoke"], self, var_1._id_5463 );
            self notify( "death" );
            break;
        }
        else
        {
            if ( var_0 > 1 && self._id_014E >= self._id_029D * 0.66 )
            {
                var_0 = 1;
                self _meth_8306( var_0 );
                self._id_41F6 = "heavy smoke";
                _func_021C( level._id_364B["damage"]["light_smoke"], self, var_1._id_5463 );
                _func_019B( level._id_364B["damage"]["heavy_smoke"], self, var_1._id_5463 );
                continue;
            }

            if ( var_0 > 2 && self._id_014E >= self._id_029D * 0.33 )
            {
                var_0 = 2;
                self _meth_8306( var_0 );
                self._id_41F6 = "light smoke";
                _func_019B( level._id_364B["damage"]["light_smoke"], self, var_1._id_5463 );
            }
        }
    }
}

_id_775F()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self waittill( "death" );

    if ( isdefined( self._id_8EE2 ) && self._id_8EE2 )
        thread _id_76B5( 1 );
    else
    {
        var_0 = level._id_776D[self._id_EA12];
        _func_019B( level._id_364B["damage"]["on_fire"], self, var_0._id_5463 );
        thread _id_7688();
    }
}

_id_7688()
{
    self notify( "crashing" );
    self _meth_807E();
    var_0 = level._id_7691[randomint( level._id_7691.size )];

    if ( isdefined( self._id_9E71 ) )
        self._id_9E71 notify( "stop_shooting" );

    if ( isdefined( self._id_9E74 ) )
        self._id_9E74 notify( "stop_shooting" );

    thread _id_772E( 180 );
    thread _id_7719();
    _id_76BF( var_0 );
    thread _id_76B5();
}

_id_7719()
{
    var_0 = _id_76CA();
    var_1 = level._id_776D[self._id_EA12];
    _func_019B( level._id_364B["explode"]["large"], self, var_1._id_5463 );
    self _meth_827B( level._id_7729[var_0]["hitsecondary"] );
    wait 3.0;

    if ( !isdefined( self ) )
        return;

    _func_019B( level._id_364B["explode"]["large"], self, var_1._id_5463 );
    self _meth_827B( level._id_7729[var_0]["hitsecondary"] );
}

_id_772E( var_0 )
{
    self endon( "death" );
    var_1 = _id_76CA();
    self _meth_827B( level._id_7729[var_1]["hit"] );
    thread _id_E40F();
    self _meth_83BA( var_0, var_0, var_0 );

    while ( isdefined( self ) )
    {
        self _meth_8389( self.angles[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_E40F()
{
    self endon( "death" );
    wait 0.25;
    var_0 = _id_76CA();
    self _meth_83F0();
    wait 0.05;
    self _meth_8276( level._id_7729[var_0]["spinloop"] );
    wait 0.05;
    self _meth_8276( level._id_7729[var_0]["spinstart"] );
}

_id_76B5( var_0 )
{
    self notify( "death" );

    if ( isdefined( var_0 ) && isdefined( level._id_364B["explode"]["air_death"][self._id_7756] ) )
    {
        var_1 = self _meth_817A( "tag_deathfx" );
        _func_019A( level._id_364B["explode"]["air_death"][self._id_7756], self _meth_817B( "tag_deathfx" ), anglestoforward( var_1 ), _func_0010( var_1 ) );
    }
    else
    {
        var_2 = self.origin;
        var_3 = self.origin + ( 0, 0, 1 ) - self.origin;
        _func_019A( level._id_364B["explode"]["death"][self._id_7756], var_2, var_3 );
    }

    var_4 = _id_76CA();
    self _meth_827B( level._id_7729[var_4]["crash"] );
    waitframe;

    if ( isdefined( self._id_8D62 ) )
        self._id_8D62 delete();

    scripts\mp\utility\_killstreak::_id_455A();
    self delete();
}

_id_34A0()
{
    if ( !isdefined( self.owner ) || !isdefined( self.owner.pers["team"] ) || self.owner.pers["team"] != self.team )
    {
        thread _id_76E0();
        return 0;
    }

    return 1;
}

_id_76E3( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 waittill( "disconnect" );
    thread _id_76E0();
}

_id_76E2( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 scripts\engine\_utility::_id_10880( "joined_team", "joined_spectators" );
    thread _id_76E0();
}

_id_76E5( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 waittill( "spawned" );
    thread _id_76E0();
}

_id_76E4( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    level waittill( "game_ended" );
    thread _id_76E0();
}

_id_76E6( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    scripts\mp\_hostmigration::_id_1084F( var_0 );
    thread _id_76E0();
}

_id_5B84( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    var_1 = 15;
    var_2 = 0;
    var_3 = 0;

    foreach ( var_5 in level._id_76EB )
    {
        var_2++;
        var_3 += var_5.origin[2];
    }

    var_7 = var_3 / var_2;
    self notify( "newTarget" );

    if ( isdefined( self._id_CFE9 ) && self._id_CFE9._id_014E < self._id_CFE9._id_029D )
        return;

    if ( isdefined( self._id_8978 ) && self._id_8978 )
        return;

    var_8 = self._id_BCDD;
    var_8._id_1903 = 0;
    var_9 = self._id_BCDD.origin * ( 1, 1, 0 );
    var_10 = self.origin * ( 0, 0, 1 );
    var_11 = var_9 + var_10;
    var_12 = _func_0058( self.origin, var_8.origin );

    if ( var_12 < 1000 )
        var_1 = 600;

    var_13 = anglestoforward( var_8.angles );
    var_13 *= ( 1, 1, 0 );
    var_14 = var_11 + var_1 * var_13;
    var_15 = var_14 - var_11;
    var_16 = vectortoangles( var_15 );
    var_16 *= ( 1, 1, 0 );
    thread _id_1DE4( var_8 );
    self _meth_8436( 80 );

    if ( _func_0058( self.origin, var_14 ) < 1000 )
        var_14 *= 1.5;

    var_14 *= ( 1, 1, 0 );
    var_14 += ( 0, 0, var_7 );
    _id_0CF5( var_14, 1, 1 );
    self waittill( "near_goal" );

    if ( !isdefined( var_8 ) || !isalive( var_8 ) )
        return;

    self _meth_8344( var_8 );
    thread _id_8849( 10, var_8 );
    scripts\engine\_utility::_id_108A7( 4, "facing" );

    if ( !isdefined( var_8 ) || !isalive( var_8 ) )
        return;

    self _meth_807E();
    var_17 = var_11 + var_1 * anglestoforward( var_16 );
    self _meth_834A( 40, 30 );
    _id_0CF5( var_17, 1, 1 );
    self _meth_834A( 30, 30 );

    if ( isdefined( var_8 ) && isalive( var_8 ) )
    {
        if ( isdefined( var_8._id_1903 ) )
            var_8._id_1903 += 100;
        else
            var_8._id_1903 = 100;
    }

    scripts\engine\_utility::_id_108A7( 3, "near_goal" );
}

_id_1DE4( var_0 )
{
    self notify( "attackGroundTarget" );
    self endon( "attackGroundTarget" );
    self _meth_83F0();
    self._id_8772 = 1;
    self _meth_839D( var_0 );
    _id_10857( var_0, 3.0 );

    if ( !isalive( var_0 ) )
        self._id_8772 = 0;
    else
    {
        var_1 = distance2dsquared( self.origin, var_0.origin );

        if ( var_1 < 640000 )
        {
            thread _id_5012( var_0 );
            self._id_8772 = 0;
            return;
        }
        else
        {
            if ( _id_3522( 50, var_0 ) && scripts\engine\_utility::_id_3A26() )
            {
                thread _id_5B81( var_0 );
                self._id_8772 = 0;
                return;
                return;
            }

            var_2 = _func_0271( "cobra_20mm_mp" );
            var_3 = 0;
            var_4 = 0;

            for ( var_5 = 0; var_5 < level._id_7755; var_5++ )
            {
                if ( !isdefined( self ) )
                    break;

                if ( self._id_51B3 )
                    break;

                if ( !isdefined( var_0 ) )
                    break;

                if ( !isalive( var_0 ) )
                    break;

                if ( self._id_014E >= self._id_029D )
                    continue;

                if ( !_id_3522( 55, var_0 ) )
                {
                    self _meth_83F0();
                    var_4 = 0;
                    wait(var_2);
                    var_5--;
                    continue;
                }

                if ( var_5 < level._id_7755 - 1 )
                    wait(var_2);

                if ( !isdefined( var_0 ) || !isalive( var_0 ) )
                    break;

                if ( !var_4 )
                {
                    self _meth_8276( "weap_hind_20mm_fire_npc" );
                    var_4 = 1;
                }

                self _meth_83A6( "cobra_20mm_mp" );
                self _meth_80F3( "tag_flash", var_0 );
            }

            if ( !isdefined( self ) )
                return;

            self _meth_83F0();
            var_4 = 0;
            self._id_8772 = 0;
        }
    }
}

_id_3522( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !isdefined( var_0 ) )
        var_0 = 10;

    var_2 = anglestoforward( self.angles );
    var_3 = var_1.origin - self.origin;
    var_2 *= ( 1, 1, 0 );
    var_3 *= ( 1, 1, 0 );
    var_3 = vectornormalize( var_3 );
    var_2 = vectornormalize( var_2 );
    var_4 = _func_025B( var_3, var_2 );
    var_5 = _func_004B( var_0 );

    if ( var_4 >= var_5 )
        return 1;
    else
        return 0;
}

_id_8849( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !isdefined( var_0 ) )
        var_0 = 10;

    while ( isalive( var_1 ) )
    {
        var_2 = anglestoforward( self.angles );
        var_3 = var_1.origin - self.origin;
        var_2 *= ( 1, 1, 0 );
        var_3 *= ( 1, 1, 0 );
        var_3 = vectornormalize( var_3 );
        var_2 = vectornormalize( var_2 );
        var_4 = _func_025B( var_3, var_2 );
        var_5 = _func_004B( var_0 );

        if ( var_4 >= var_5 )
        {
            self notify( "facing" );
            break;
        }

        wait 0.1;
    }
}

_id_10857( var_0, var_1 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 endon( "death_or_disconnect" );
    scripts\engine\_utility::waittill_notify_or_timeout( "turret_on_target", var_1 );
}

_id_5B81( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    var_1 = 2;

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        if ( !isdefined( var_0 ) )
            return;

        if ( scripts\engine\_utility::_id_3A26() )
        {
            var_3 = _id_09CB::_id_0C56( makeweapon( "hind_missile_mp" ), self _meth_817B( "tag_missile_right" ) - ( 0, 0, 64 ), var_0.origin, self.owner );
            var_3._id_100A9 = self;
        }
        else
        {
            var_3 = _id_09CB::_id_0C56( makeweapon( "hind_missile_mp" ), self _meth_817B( "tag_missile_left" ) - ( 0, 0, 64 ), var_0.origin, self.owner );
            var_3._id_100A9 = self;
        }

        var_3 _meth_8232( var_0 );
        var_3.owner = self;
        var_3 _meth_8230();
        wait(0.5 / var_1);
    }
}

_id_5012( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    if ( !isdefined( var_0 ) )
        return;

    for ( var_1 = 0; var_1 < randomintrange( 2, 5 ); var_1++ )
    {
        if ( scripts\engine\_utility::_id_3A26() )
        {
            var_2 = _id_09CB::_id_0C56( makeweapon( "hind_bomb_mp" ), self _meth_817B( "tag_missile_left" ) - ( 0, 0, 45 ), var_0.origin, self.owner );
            var_2._id_100A9 = self;
        }
        else
        {
            var_2 = _id_09CB::_id_0C56( makeweapon( "hind_bomb_mp" ), self _meth_817B( "tag_missile_right" ) - ( 0, 0, 45 ), var_0.origin, self.owner );
            var_2._id_100A9 = self;
        }

        wait(randomfloatrange( 0.35, 0.65 ));
    }
}

_id_6BE0( var_0 )
{
    var_1 = self.origin;
    var_2 = var_0.origin;
    var_3 = 0;
    var_4 = 40;
    var_5 = ( 0, 0, -196 );

    for ( var_6 = scripts\engine\_trace::_id_0B75( var_1 + var_5, var_2 + var_5, 0, self ); distancesquared( var_6["position"], var_2 + var_5 ) > 10 && var_3 < var_4; var_6 = scripts\engine\_trace::_id_0B75( var_1 + var_5, var_2 + var_5, 0, self ) )
    {
        if ( var_1[2] < var_2[2] )
            var_1 += ( 0, 0, 128 );
        else if ( var_1[2] > var_2[2] )
            var_2 += ( 0, 0, 128 );
        else
        {
            var_1 += ( 0, 0, 128 );
            var_2 += ( 0, 0, 128 );
        }

        var_3++;
    }

    var_7 = [];
    var_7["start"] = var_1;
    var_7["end"] = var_2;
    return var_7;
}

_id_F4C4( var_0 )
{
    var_1 = _id_6BE0( var_0 );

    if ( var_1["start"] != self.origin )
    {
        self _meth_8436( 75, 35 );
        _id_0CF5( var_1["start"] + ( 0, 0, 30 ), 0 );
        self _meth_8328( var_0.angles[1] + level._id_766F );
        self waittill( "goal" );
    }

    if ( var_1["end"] != var_0.origin )
    {
        if ( isdefined( var_0._id_CC90 ) && isdefined( var_0._id_CC89 ) )
        {
            var_2 = var_0._id_CC90;
            var_3 = var_0._id_CC89;
        }
        else
        {
            var_2 = 30 + randomint( 20 );
            var_3 = 15 + randomint( 15 );
        }

        self _meth_8436( 75, 35 );
        _id_0CF5( var_1["end"] + ( 0, 0, 30 ), 0 );
        self _meth_8328( var_0.angles[1] + level._id_766F );
        self waittill( "goal" );
    }
}

_id_0CF5( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 = 0;

    if ( var_2 )
        thread _id_0CF7( var_0, var_1 );
    else
        self _meth_83A3( var_0, var_1 );
}

_id_0CF7( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );
    self endon( "crashing" );
    var_2 = var_0;

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        if ( scripts\engine\_utility::_id_4B8C( self.origin, var_2 ) < 65536 )
        {
            self _meth_83A3( var_2, var_1 );
            break;
        }

        var_3 = vectortoangles( var_2 - self.origin );
        var_4 = anglestoforward( var_3 );
        var_5 = self.origin + var_4 * ( 1, 1, 0 ) * 250;
        var_6 = ( 0, 0, 2500 );
        var_7 = var_5 + ( scripts\mp\utility\_killstreak::_id_6A98() + var_6 );
        var_8 = var_5 + scripts\mp\utility\_killstreak::_id_6A98() - var_6;
        var_9 = scripts\engine\_trace::_id_0B75( var_7, var_8, 0, self, 0, 0, 1 );
        var_10 = var_9;

        if ( isdefined( var_9["entity"] ) && var_9["entity"] == self && var_9["normal"][2] > 0.1 )
        {
            var_11 = var_9["position"][2] - 4400;
            var_12 = var_11 - self.origin[2];

            if ( var_12 > 256 )
            {
                var_9["position"] *= ( 1, 1, 0 );
                var_9["position"] += ( 0, 0, self.origin[2] + 256 );
            }
            else if ( var_12 < -256 )
            {
                var_9["position"] *= ( 1, 1, 0 );
                var_9["position"] += ( 0, 0, self.origin[2] - 256 );
            }

            var_10 = var_9["position"] - scripts\mp\utility\_killstreak::_id_6A98() + ( 0, 0, 600 );
        }
        else
            var_10 = var_2;

        self _meth_83A3( var_10, 0 );
        wait 0.15;
    }
}

_id_76BF( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );
    self notify( "flying" );
    self endon( "flying" );
    _id_770D();
    var_1 = var_0;

    while ( isdefined( var_1._id_047E ) )
    {
        var_2 = _func_0096( var_1._id_047E, "targetname" );

        if ( isdefined( var_1._id_CC90 ) && isdefined( var_1._id_CC89 ) )
        {
            var_3 = var_1._id_CC90;
            var_4 = var_1._id_CC89;
        }
        else
        {
            var_3 = 30 + randomint( 20 );
            var_4 = 15 + randomint( 15 );
        }

        if ( isdefined( self._id_8772 ) && self._id_8772 )
        {
            waitframe;
            continue;
        }

        if ( isdefined( self._id_8978 ) && self._id_8978 )
        {
            waitframe;
            continue;
        }

        self _meth_8436( 75, 35 );

        if ( !isdefined( var_2._id_047E ) )
        {
            _id_0CF5( var_2.origin + self._id_11012, 1 );
            self waittill( "near_goal" );
        }
        else
        {
            _id_0CF5( var_2.origin + self._id_11012, 0 );
            self waittill( "near_goal" );
            self _meth_8328( var_2.angles[1] );
            self waittillmatch( "goal" );
        }

        var_1 = var_2;
    }
}

_id_76BE( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self notify( "flying" );
    self endon( "flying" );
    _id_770D();
    thread _id_76EC( var_0 );
    var_1 = var_0;

    while ( isdefined( var_1._id_047E ) )
    {
        var_2 = _func_0096( var_1._id_047E, "targetname" );

        if ( isdefined( self._id_8978 ) && self._id_8978 )
        {
            wait 0.25;
            continue;
        }

        if ( isdefined( self._id_8772 ) && self._id_8772 )
        {
            wait 0.1;
            continue;
        }

        if ( isdefined( var_1._id_CC90 ) && isdefined( var_1._id_CC89 ) )
        {
            self._id_4817 = var_1._id_CC90;
            self._id_4811 = var_1._id_CC89;
        }
        else
        {
            self._id_4817 = 30 + randomint( 20 );
            self._id_4811 = 15 + randomint( 15 );
        }

        if ( self._id_77E7 == "flares" )
        {
            self._id_4817 *= 0.5;
            self._id_4811 *= 0.5;
        }

        if ( isdefined( var_2._id_0393 ) && isdefined( self._id_BCDD ) && !_id_76DD() )
        {
            _id_0CF5( var_2.origin + self._id_11012, 1, 1 );
            self waittill( "near_goal" );
            wait(var_2._id_0393);
        }
        else
        {
            _id_0CF5( var_2.origin + self._id_11012, 0, 1 );
            self waittill( "near_goal" );
            self _meth_8328( var_2.angles[1] );
            self waittillmatch( "goal" );
        }

        var_1 = var_2;
    }
}

_id_76EC( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    if ( isdefined( var_0._id_CC90 ) && isdefined( var_0._id_CC89 ) )
    {
        self._id_4817 = var_0._id_CC90;
        self._id_4811 = var_0._id_CC89;
    }
    else
    {
        self._id_4817 = 30 + randomint( 20 );
        self._id_4811 = 15 + randomint( 15 );
    }

    var_1 = 0;
    var_2 = 0;

    for (;;)
    {
        var_3 = self._id_4817;
        var_4 = self._id_4811;

        if ( isdefined( self._id_8772 ) && self._id_8772 )
        {
            waitframe;
            continue;
        }

        if ( self._id_77E7 != "flares" && isdefined( self._id_BCDD ) && !_id_76DD() )
            var_3 *= 0.25;

        if ( var_1 != var_3 || var_2 != var_4 )
        {
            self _meth_8436( 75, 35 );
            var_1 = var_3;
            var_2 = var_4;
        }

        wait 0.05;
    }
}

_id_76DD()
{
    if ( self._id_C0EE > 50 )
        return 1;

    if ( self._id_41F6 == "heavy smoke" )
        return 1;

    return 0;
}

_id_76C0( var_0 )
{
    self notify( "flying" );
    self endon( "flying" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    for (;;)
    {
        if ( isdefined( self._id_8772 ) && self._id_8772 )
        {
            waitframe;
            continue;
        }

        var_1 = _id_6389( var_0 );
        _id_F4C4( var_1 );

        if ( isdefined( var_1._id_CC90 ) && isdefined( var_1._id_CC89 ) )
        {
            var_2 = var_1._id_CC90;
            var_3 = var_1._id_CC89;
        }
        else
        {
            var_2 = 30 + randomint( 20 );
            var_3 = 15 + randomint( 15 );
        }

        self _meth_8436( 75, 35 );
        _id_0CF5( var_1.origin + self._id_11012, 1 );
        self _meth_8328( var_1.angles[1] + level._id_766F );

        if ( level._id_76C2 != 0 )
        {
            self waittill( "near_goal" );
            wait(level._id_76C2);
            continue;
        }

        if ( !isdefined( var_1._id_0393 ) )
        {
            self waittill( "near_goal" );
            wait(5 + randomint( 5 ));
            continue;
        }

        self waittillmatch( "goal" );
        wait(var_1._id_0393);
    }
}

_id_6389( var_0 )
{
    return _id_FC02( var_0 );
}

_id_76E0( var_0 )
{
    self notify( "leaving" );
    self _meth_807E();

    if ( isdefined( self._id_77E7 ) && self._id_77E7 == "osprey" && isdefined( self._id_AEDC ) )
    {
        _id_0CF5( self._id_AEDC, 1 );
        scripts\engine\_utility::_id_108A7( 5, "goal" );
    }

    if ( !isdefined( var_0 ) )
    {
        var_1 = level._id_76E1[randomint( level._id_76E1.size )];
        var_0 = var_1.origin;
    }

    var_2 = spawn( "script_origin", var_0 );

    if ( isdefined( var_2 ) )
    {
        self _meth_8344( var_2 );
        var_2 thread _id_106C5( 3.0 );
    }

    var_3 = ( var_0 - self.origin ) * 2000;
    _id_770D();
    self _meth_8436( 180, 45 );
    _id_0CF5( var_3, 1 );
    scripts\engine\_utility::_id_108A7( 12, "goal" );
    self notify( "gone" );
    self notify( "death" );
    waitframe;

    if ( isdefined( self._id_8D62 ) )
        self._id_8D62 delete();

    scripts\mp\utility\_killstreak::_id_455A();
    self delete();
}

_id_106C5( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    wait(var_0);
    self delete();
}

_id_4478( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( level._id_769E ) && level._id_769E == 1.0 )
        thread _id_4F2C( var_0, var_1, var_2, var_3, var_4 );
}

_id_4479( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( level._id_769E ) && level._id_769E == 1.0 )
    {
        if ( isdefined( var_3 ) )
            thread _id_4F2C( var_0, ( 0.8, 0.8, 0.8 ), var_1, var_2, var_3 );
        else
            thread _id_4F2C( var_0, ( 0.8, 0.8, 0.8 ), var_1, var_2, 0 );
    }
}

_id_445C( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( level._id_769E ) && level._id_769E == 1.0 && !isdefined( var_3 ) )
        thread _id_4F12( var_0, var_1, var_2 );
    else if ( isdefined( level._id_769E ) && level._id_769E == 1.0 )
        thread _id_4F12( var_0, var_1, var_2, var_3 );
}

_id_4F2C( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_4 == 0 )
    {
        while ( isdefined( var_2 ) )
            wait 0.05;
    }
    else
    {
        for ( var_5 = 0; var_5 < var_4; var_5++ )
        {
            if ( !isdefined( var_2 ) )
                break;

            wait 0.05;
        }
    }
}

_id_4F12( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_3 ) )
    {
        for ( var_4 = 0; var_4 < var_3; var_4++ )
            wait 0.05;
    }
    else
    {
        for (;;)
            wait 0.05;
    }
}

_id_56D0( var_0 )
{
    if ( level._id_9593.size >= 4 || level._id_9593.size >= 2 && var_0 == "littlebird_flock" )
        return 1;
    else
        return 0;
}

_id_AF79()
{
    self endon( "death_or_disconnect" );
    self _meth_8275( game["voice"][self.team] + "KS_hqr_pavelow" );
    wait 3.5;
    self _meth_8275( game["voice"][self.team] + "KS_pvl_inbound" );
}

_id_9122()
{
    self endon( "gone" );

    if ( !isdefined( self ) )
        return;

    self notify( "crashing" );

    if ( isdefined( self._id_8EE2 ) && self._id_8EE2 )
        waitframe;
    else
    {
        self _meth_8436( 25, 5 );
        thread _id_912C( randomintrange( 180, 220 ) );
        wait(randomfloatrange( 1.0, 2.0 ));
    }

    _id_9121();
}

_id_912C( var_0 )
{
    self endon( "explode" );
    _func_019B( level._id_364B["explode"]["medium"], self, "tail_rotor_jnt" );
    thread _id_F449( level._id_364B["smoke"]["trail"], "tail_rotor_jnt", "stop tail smoke" );
    self _meth_83BA( var_0, var_0, var_0 );

    while ( isdefined( self ) )
    {
        self _meth_8389( self.angles[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_9121()
{
    var_0 = self.origin + ( 0, 0, 1 ) - self.origin;
    var_1 = self _meth_817A( "tag_deathfx" );
    _func_019A( level._id_364B["explode"]["air_death"]["littlebird"], self _meth_817B( "tag_deathfx" ), anglestoforward( var_1 ), _func_0010( var_1 ) );
    self _meth_827B( "exp_helicopter_fuel" );
    self notify( "explode" );
    _id_C4DF();
}

_id_F449( var_0, var_1, var_2 )
{
    self notify( var_2 );
    self endon( var_2 );
    self endon( "death" );

    for (;;)
    {
        _func_019B( var_0, self, var_1 );
        wait 0.05;
    }
}

_id_C4DF()
{
    if ( isdefined( self._id_9E71 ) )
    {
        if ( isdefined( self._id_9E71._id_8D62 ) )
            self._id_9E71._id_8D62 delete();

        self._id_9E71 delete();
    }

    if ( isdefined( self._id_9E74 ) )
    {
        if ( isdefined( self._id_9E74._id_8D62 ) )
            self._id_9E74._id_8D62 delete();

        self._id_9E74 delete();
    }

    if ( isdefined( self._id_9B4D ) )
        self._id_9B4D delete();

    if ( isdefined( level._id_76FF[self.team] ) && level._id_76FF[self.team] == self )
        level._id_76FF[self.team] = undefined;

    scripts\mp\utility\_killstreak::_id_455A();
    self delete();
}
