
_id_21FD()
{
    if ( level._id_2A31 )
    {
        var_0 = level._id_3D88;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            level._id_2467[var_1] = 0;
            level._id_3A7E[var_1] = [];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        level._id_2467["allies"] = 0;
        level._id_2467["axis"] = 0;
        level._id_3A7E["allies"] = [];
        level._id_3A7E["axis"] = [];
    }

    level._id_0ADE = [];
    level._id_0ADE["reload"] = "inform_reloading_generic";
    level._id_0ADE["frag_out"] = "inform_attack_grenade";
    level._id_0ADE["flash_out"] = "inform_attack_flashbang";
    level._id_0ADE["smoke_out"] = "inform_attack_smoke";
    level._id_0ADE["conc_out"] = "inform_attack_stun";
    level._id_0ADE["c4_plant"] = "inform_attack_thwc4";
    level._id_0ADE["claymore_plant"] = "inform_plant_claymore";
    level._id_0ADE["semtex_out"] = "semtex_use";
    level._id_0ADE["kill"] = "inform_killfirm_infantry";
    level._id_0ADE["casualty"] = "reaction_casualty_generic";
    level._id_0ADE["suppressing_fire"] = "cmd_suppressfire";
    level._id_0ADE["moving"] = "order_move_combat";
    level._id_0ADE["callout_generic"] = "threat_infantry_generic";
    level._id_0ADE["callout_response_generic"] = "response_ack_yes";
    level._id_0ADE["damage"] = "inform_taking_fire";
    level._id_0ADE["semtex_incoming"] = "semtex_incoming";
    level._id_0ADE["c4_incoming"] = "c4_incoming";
    level._id_0ADE["flash_incoming"] = "flash_incoming";
    level._id_0ADE["stun_incoming"] = "stun_incoming";
    level._id_0ADE["grenade_incoming"] = "grenade_incoming";
    level._id_0ADE["rpg_incoming"] = "rpg_incoming";
    level._id_0AC6 = [];
    level._id_0AC6["timeout"]["suppressing_fire"] = 5000;
    level._id_0AC6["timeout"]["moving"] = 45000;
    level._id_0AC6["timeout"]["callout_generic"] = 15000;
    level._id_0AC6["timeout"]["callout_location"] = 3000;
    level._id_0AC6["timeout_player"]["suppressing_fire"] = 10000;
    level._id_0AC6["timeout_player"]["moving"] = 120000;
    level._id_0AC6["timeout_player"]["callout_generic"] = 5000;
    level._id_0AC6["timeout_player"]["callout_location"] = 5000;
    var_3 = level._id_3A7E;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        level._id_0AC6["last_say_time"][var_5]["suppressing_fire"] = -99999;
        level._id_0AC6["last_say_time"][var_5]["moving"] = -99999;
        level._id_0AC6["last_say_time"][var_5]["callout_generic"] = -99999;
        level._id_0AC6["last_say_time"][var_5]["callout_location"] = -99999;
        level._id_0AC6["last_say_pos"][var_5]["suppressing_fire"] = ( 0, 0, -9000 );
        level._id_0AC6["last_say_pos"][var_5]["moving"] = ( 0, 0, -9000 );
        level._id_0AC6["last_say_pos"][var_5]["callout_generic"] = ( 0, 0, -9000 );
        level._id_0AC6["last_say_pos"][var_5]["callout_location"] = ( 0, 0, -9000 );
    }

    __asm_var_clear( 2 )
    _id_0358::_id_0ACF();
    var_6 = _func_001C( "g_gametype" );
    level._id_245C = 1;

    if ( var_6 == "war" || var_6 == "kc" || var_6 == "dom" )
        level._id_245C = 0;

    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        self._id_0AC6 = [];
        self._id_0AC6["last_say_time"]["suppressing_fire"] = -99999;
        self._id_0AC6["last_say_time"]["moving"] = -99999;
        self._id_0AC6["last_say_time"]["callout_generic"] = -99999;
        self._id_0AC6["last_say_time"]["callout_location"] = -99999;
        var_0 = _id_0495::_id_1E2E( self._id_0278 );
        self._id_01BC["voiceNum"] = _func_003D( 0, 3 );
        self._id_01BC["voiceNum"] = 0;
        self._id_01BC["voicePrefix"] = var_0 + self._id_01BC["voiceNum"] + "_";

        if ( level._id_3AB2 )
            continue;

        if ( !level._id_3D7E )
            continue;

        thread _id_0F04();
        thread _id_3153();
        thread _id_1F16();
        thread _id_1F0F();
        thread _id_3C88();
        thread _id_0E30();

        if ( var_0 == "US_" || var_0 == "SP_" )
        {
            thread _id_1223();
            thread _id_3ACF();
            thread _id_3DD2();
        }
    }
}

_id_1F0F()
{
    self endon( "disconnect" );
    self endon( "death" );
    var_0 = self._id_01A8;
    var_1 = 147456;

    for (;;)
    {
        if ( !_func_0012( level._id_1F10 ) || level._id_1F10.size < 1 || !_id_0454::_id_2430( self ) )
        {
            wait 0.05;
            continue;
        }

        var_2 = _id_0454::_id_0FB4( level._id_1F10, level._id_2901 );
        var_3 = var_2;

        for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
        {
            var_4 = var_3[var_6];
            wait 0.05;

            if ( !_func_0012( var_4 ) )
                continue;

            if ( _func_0012( var_4._id_4486 ) )
            {
                switch ( var_4._id_4486 )
                {
                    case "claymore_mp":
                        continue;
                }
            }

            switch ( var_4._id_0182 )
            {
                case "weapon_parabolic_knife":
                case "weapon_jammer":
                case "weapon_radar":
                case "mp_trophy_system":
                    continue;
            }

            if ( !_func_0012( var_4._id_01AB ) )
                var_4._id_01AB = _func_00C0( var_4 );

            if ( _func_0012( var_4._id_01AB ) && level._id_3D7E && var_4._id_01AB._id_0278 == self._id_0278 )
                continue;

            var_5 = _func_0057( var_4._id_01A8, self._id_01A8 );

            if ( var_5 < var_1 )
            {
                if ( _id_0362::_id_0F7C() )
                {
                    wait 5;
                    continue;
                }

                if ( _func_0031( var_4._id_01A8, self._id_01A8, 0, self ) )
                {
                    if ( var_4._id_0182 == "projectile_concussion_grenade" )
                    {
                        level thread _id_335A( self, "stun_incoming" );
                        wait 5;
                        continue;
                    }

                    if ( var_4._id_0182 == "projectile_m84_flashbang_grenade" )
                    {
                        level thread _id_335A( self, "flash_incoming" );
                        wait 5;
                        continue;
                    }

                    if ( var_4._id_0182 == "projectile_rocket" )
                    {
                        level thread _id_335A( self, "rpg_incoming" );
                        wait 5;
                        continue;
                    }

                    if ( var_4._id_0182 == "weapon_c4" )
                    {
                        level thread _id_335A( self, "c4_incoming" );
                        wait 5;
                        continue;
                    }

                    if ( var_4._id_0182 == "projectile_m203grenade" )
                    {
                        level thread _id_335A( self, "rpg_incoming" );
                        wait 5;
                        continue;
                    }

                    if ( var_4._id_0182 == "projectile_semtex_grenade" )
                    {
                        level thread _id_335A( self, "semtex_incoming" );
                        wait 5;
                        continue;
                    }

                    level thread _id_335A( self, "grenade_incoming" );
                    wait 5;
                }
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }
}

_id_3C88()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    var_0 = undefined;

    for (;;)
    {
        self waittill( "begin_firing" );
        thread _id_3C8D();
        thread _id_3C8C();
        self waittill( "stoppedFiring" );
    }
}

_id_3C8C()
{
    thread _id_4357();
    self endon( "begin_firing" );
    self waittill( "end_firing" );
    wait 0.3;
    self notify( "stoppedFiring" );
}

_id_4357()
{
    self endon( "stoppedFiring" );
    self waittill( "begin_firing" );
    thread _id_3C8C();
}

_id_3C8D()
{
    self notify( "suppressWaiter" );
    self endon( "suppressWaiter" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "stoppedFiring" );
    wait 1;

    if ( _id_0DF3( "suppressing_fire" ) )
        level thread _id_335A( self, "suppressing_fire" );
}

_id_0F04()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "begin_firing" );
        var_0 = self _meth_80F3();

        if ( var_0 == "claymore_mp" )
            level thread _id_335A( self, "claymore_plant" );
    }
}

_id_3153()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "reload_start" );
        level thread _id_335A( self, "reload" );
    }
}

_id_1F16()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "frag_grenade_mp" )
        {
            level thread _id_335A( self, "frag_out" );
            continue;
        }

        if ( var_1 == "semtex_mp" )
        {
            level thread _id_335A( self, "semtex_out" );
            continue;
        }

        if ( var_1 == "flash_grenade_mp" )
        {
            level thread _id_335A( self, "flash_out" );
            continue;
        }

        if ( var_1 == "concussion_grenade_mp" )
        {
            level thread _id_335A( self, "conc_out" );
            continue;
        }

        if ( var_1 == "smoke_grenade_mp" )
        {
            level thread _id_335A( self, "smoke_out" );
            continue;
        }

        if ( var_1 == "c4_mp" )
            level thread _id_335A( self, "c4_plant" );
    }
}

_id_3ACF()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "sprint_begin" );

        if ( _id_0DF3( "moving" ) )
            level thread _id_335A( self, "moving", 0, 0 );
    }
}

_id_1223()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1 );

        if ( !_func_0012( var_1 ) )
            continue;

        if ( !_func_0012( var_1._id_0061 ) )
            continue;

        if ( var_1 != self && var_1._id_0061 != "worldspawn" )
        {
            wait 1.5;
            level thread _id_335A( self, "damage" );
            wait 3;
        }
    }
}

_id_0E30()
{
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self waittill( "death" );
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !_func_0012( var_1 ) )
            continue;

        if ( var_1 == self )
            continue;

        if ( !_id_0454::_id_2430( var_1 ) )
            continue;

        if ( var_1._id_0278 != self._id_0278 )
            continue;

        if ( _func_0057( self._id_01A8, var_1._id_01A8 ) <= 262144 )
        {
            level thread _id_335B( var_1, "casualty", 0.75 );
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3DD2()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );

    for (;;)
    {
        self waittill( "enemy_sighted" );

        if ( _func_001D( "ui_inprematch" ) )
        {
            level waittill( "prematch_over" );
            continue;
        }

        if ( !_id_0DF3( "callout_location" ) && !_id_0DF3( "callout_generic" ) )
            continue;

        var_0 = self _meth_80E6();

        if ( !_func_0012( var_0 ) )
            continue;

        var_1 = 0;
        var_2 = var_0;

        for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
        {
            var_3 = var_2[var_5];

            if ( _func_0012( var_3 ) && _id_0454::_id_2430( var_3 ) && !_id_0454::_id_0536( "specialty_coldblooded" ) )
            {
                var_4 = var_3 _id_1E4A( self );
                var_1 = 1;

                if ( _func_0012( var_4 ) && _id_0DF3( "callout_location" ) )
                {
                    level thread _id_335A( self, var_4._id_26DF[0], 1 );
                    break;
                }
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_1 && _id_0DF3( "callout_generic" ) )
            level thread _id_335A( self, "callout_generic" );
    }
}

_id_335B( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    wait( var_2 );
    _id_335A( var_0, var_1, var_3, var_4 );
}

_id_335A( var_0, var_1, var_2, var_3 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    if ( _id_244A( var_0 ) )
        return;

    if ( var_0._id_0278 != "spectator" )
    {
        var_4 = var_0._id_01BC["voicePrefix"];

        if ( _func_0012( level._id_0ADE[var_1] ) )
            var_5 = var_4 + level._id_0ADE[var_1];
        else
        {
            _id_26DA( var_1 );
            var_5 = var_4 + "co_loc_" + var_1;
            var_0 thread _id_1576( var_5, var_1 );
            var_1 = "callout_location";
        }

        var_0 _id_40BE( var_1 );
        var_0 thread _id_156E( var_5, var_2, var_3 );
    }
}

_id_156E( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 1;

    var_3 = self._id_01BC["team"];
    level _id_06B6( self, var_3 );

    if ( ( !level._id_245C || !_id_0454::_id_0536( "specialty_coldblooded" ) && self _meth_80E5() ) && level._id_07B1[var_3] > 3 && var_2 )
        thread _id_156F( var_0, var_3 );

    if ( _func_0012( var_1 ) && var_1 )
        self _meth_8325( var_0, var_3 );
    else
        self _meth_8325( var_0, var_3, self );

    thread _id_3DF7( var_0 );
    _id_0362::_id_435E( var_0, "death", "disconnect" );
    level _id_31F6( self, var_3 );
}

_id_156F( var_0, var_1 )
{
    var_2 = _func_002D( "script_origin", self._id_01A8 + ( 0, 0, 256 ) );
    var_3 = var_0 + "_n";

    if ( _func_00AD( var_3 ) )
    {
        var_4 = level._id_3D88;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( var_5 != var_1 )
                var_2 _meth_8325( var_3, var_5 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    wait 3;
    var_2 _meth_802B();
}

_id_1576( var_0, var_1 )
{
    var_2 = _id_0362::_id_4364( var_0, "death", "disconnect" );

    if ( var_2 == var_0 )
    {
        var_3 = level._id_2EEE;

        for ( var_8 = _func_00B7( var_3 ); _func_0012( var_8 ); var_8 = _func_00B8( var_3, var_8 ) )
        {
            var_4 = var_3[var_8];

            if ( !_func_0012( var_4 ) )
                continue;

            if ( var_4 == self )
                continue;

            if ( !_id_0454::_id_2430( var_4 ) )
                continue;

            if ( var_4._id_0278 != self._id_0278 )
                continue;

            if ( _func_0057( self._id_01A8, var_4._id_01A8 ) <= 262144 && !_id_244A( var_4 ) )
            {
                var_5 = var_4._id_01BC["voicePrefix"];
                var_6 = var_5 + "co_loc_" + var_1 + "_echo";

                if ( _func_00AD( var_6 ) && _id_0362::_id_0F7C() )
                    var_7 = var_6;
                else
                    var_7 = var_5 + level._id_0ADE["callout_response_generic"];

                var_4 thread _id_156E( var_7, 1, 1 );
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_3DF7( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    wait 2.0;
    self notify( var_0 );
}

_id_244A( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    var_1 = 1000000;

    if ( _func_0012( var_0 ) && _func_0012( var_0._id_01BC["team"] ) && var_0._id_01BC["team"] != "spectator" )
    {
        for ( var_2 = 0; var_2 < level._id_3A7E[var_0._id_01BC["team"]].size; var_2++ )
        {
            var_3 = level._id_3A7E[var_0._id_01BC["team"]][var_2];

            if ( var_3 == var_0 )
                return 1;

            if ( !_func_0012( var_3 ) )
                continue;

            if ( _func_0057( var_3._id_01A8, var_0._id_01A8 ) < var_1 )
                return 1;
        }
    }

    return 0;
}

_id_06B6( var_0, var_1 )
{
    level._id_3A7E[var_1][level._id_3A7E[var_1].size] = var_0;
}

_id_31F6( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < level._id_3A7E[var_1].size; var_3++ )
    {
        if ( level._id_3A7E[var_1][var_3] == var_0 )
            continue;

        var_2[var_2.size] = level._id_3A7E[var_1][var_3];
    }

    level._id_3A7E[var_1] = var_2;
}

_id_0DF3( var_0 )
{
    var_1 = level._id_0AC6["timeout_player"][var_0];
    var_2 = _func_0020() - self._id_0AC6["last_say_time"][var_0];

    if ( var_1 > var_2 )
        return 0;

    var_1 = level._id_0AC6["timeout"][var_0];
    var_2 = _func_0020() - level._id_0AC6["last_say_time"][self._id_01BC["team"]][var_0];

    if ( var_1 < var_2 )
        return 1;

    return 0;
}

_id_40BE( var_0 )
{
    self._id_0AC6["last_say_time"][var_0] = _func_0020();
    level._id_0AC6["last_say_time"][self._id_01BC["team"]][var_0] = _func_0020();
    level._id_0AC6["last_say_pos"][self._id_01BC["team"]][var_0] = self._id_01A8;
}

_id_40E0( var_0 )
{

}

_id_1D29()
{
    var_0 = _id_1AFE();
    var_0 = _id_0362::_id_08F3( var_0 );

    if ( var_0.size )
    {
        var_1 = var_0;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( !_id_26DB( var_2 ) )
                return var_2;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_4 = var_0;

        for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
        {
            var_2 = var_4[var_5];

            if ( !_id_26DC( var_2 ) )
                return var_2;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }

    return undefined;
}

_id_1E4A( var_0 )
{
    var_1 = _id_1AFE();
    var_1 = _id_0362::_id_08F3( var_1 );

    if ( var_1.size )
    {
        var_2 = var_1;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( !_id_26DB( var_3 ) && var_0 _id_0DBF( var_3 ) )
                return var_3;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_5 = var_1;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_3 = var_5[var_6];

            if ( !_id_26DC( var_3 ) && var_0 _id_0DBF( var_3 ) )
                return var_3;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }

    return undefined;
}

_id_1AFE()
{
    var_0 = anim._id_0AD0;
    var_1 = self _meth_8025( var_0 );
    var_2 = [];
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0012( var_4._id_26DF ) )
            var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_408E()
{
    if ( _func_0012( anim._id_0AD0 ) )
        anim._id_0AD0 = _id_0362::_id_08FD( anim._id_0AD0 );
}

_id_2362()
{
    var_0 = _id_1AFE();
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_id_26DC( var_2 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_26DB( var_0 )
{
    var_1 = _id_26DE( var_0._id_26DF[0] );

    if ( !_func_0012( var_1 ) )
        return 0;

    return 1;
}

_id_26DC( var_0 )
{
    var_1 = _id_26DE( var_0._id_26DF[0] );

    if ( !_func_0012( var_1 ) )
        return 0;

    var_2 = var_1 + 60000;

    if ( _func_0020() < var_2 )
        return 1;

    return 0;
}

_id_26DA( var_0 )
{
    anim._id_26E0[var_0] = _func_0020();
}

_id_26DE( var_0 )
{
    if ( _func_0012( anim._id_26E0[var_0] ) )
        return anim._id_26E0[var_0];

    return undefined;
}

_id_0DBF( var_0 )
{
    var_1 = var_0._id_26DF;

    for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
    {
        var_2 = var_1[var_7];
        var_3 = _id_1D2A( "co_loc_" + var_2 );
        var_4 = _id_1DAD( var_2, 0 );
        var_5 = _id_1D2A( "concat_loc_" + var_2 );
        var_6 = _func_00AD( var_3 ) || _func_00AD( var_4 ) || _func_00AD( var_5 );

        if ( var_6 )
            return var_6;
    }

    __asm_var_clear( 6 )
    __asm_var_clear( 0 )
    return 0;
}

_id_0DCB( var_0 )
{
    var_1 = var_0._id_26DF;
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _id_23AC( var_3, self ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_1C6C( var_0 )
{
    var_1 = undefined;
    var_2 = self._id_26DF;
    var_3 = var_2;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _id_23AD( var_4, var_0 ) && !_func_0012( self._id_3047 ) )
        {
            var_1 = var_4;
            break;
        }

        if ( _id_23AE( var_4 ) )
            var_1 = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_23AE( var_0 )
{
    return _func_006C( var_0, "_report" );
}

_id_23AC( var_0, var_1 )
{
    var_2 = var_1 _id_1D2A( "concat_loc_" + var_0 );

    if ( _func_00AD( var_2 ) )
        return 1;

    return 0;
}

_id_23AD( var_0, var_1 )
{
    if ( _func_006C( var_0, "_qa" ) && _func_00AD( var_0 ) )
        return 1;

    var_2 = var_1 _id_1DAD( var_0, 0 );

    if ( _func_00AD( var_2 ) )
        return 1;

    return 0;
}

_id_1D2A( var_0 )
{
    var_1 = self._id_01BC["voicePrefix"] + var_0;
    return var_1;
}

_id_1DAD( var_0, var_1 )
{
    var_2 = _id_1D2A( var_0 );
    var_2 += ( "_qa" + var_1 );
    return var_2;
}

_id_0AA5()
{
    return 0;
}

_id_0AA6()
{
    return 0;
}

_id_0AAC( var_0 )
{

}

_id_0AAD( var_0 )
{

}

_id_0AA7( var_0 )
{

}

_id_1C3E( var_0 )
{

}

_id_0AAE( var_0, var_1, var_2 )
{

}
