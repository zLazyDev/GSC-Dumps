
_id_3E0C( var_0 )
{
    if ( !self._id_1FEE )
        return 0;

    var_1 = _func_0020() + var_0 * 1000;
    var_2 = level._id_25F9[self._id_01BC["team"]];
    var_3 = level._id_446E[self._id_01BC["team"]] * 1000;
    var_4 = ( var_1 - var_2 ) / var_3;
    var_5 = _func_004B( var_4 );
    var_6 = var_2 + var_5 * var_3;

    if ( _func_0012( self._id_3244 ) )
    {
        var_7 = ( _func_0020() - self._id_3244 ) / 1000.0;

        if ( self._id_3244 < var_2 )
            return 0;
    }

    if ( _func_0012( self._id_4471 ) )
        var_6 += 50 * self._id_4471;

    return ( var_6 - _func_0020() ) / 1000;
}

_id_3D85()
{
    var_0 = self._id_01BC["teamkills"];

    if ( level._id_27CB < 0 || var_0 <= level._id_27CB )
        return 0;

    var_1 = var_0 - level._id_27CB;
    return _id_0496::_id_1E43( "team", "teamkillspawndelay" ) * var_1;
}

_id_3E0B( var_0 )
{
    if ( level._id_21FB && !self._id_1FEE || level._id_1ABD )
        return 0;

    var_1 = 0;

    if ( self._id_1FEE )
    {
        var_2 = self [[ level._id_2C5F ]]();

        if ( _func_0012( var_2 ) )
            var_1 = var_2;
        else
            var_1 = _func_001D( "scr_" + level._id_1AD1 + "_playerrespawndelay" );

        if ( var_0 && _func_0012( self._id_01BC["teamKillPunish"] ) && self._id_01BC["teamKillPunish"] )
            var_1 += _id_3D85();

        if ( _func_0012( self._id_3244 ) )
        {
            var_3 = ( _func_0020() - self._id_3244 ) / 1000.0;
            var_1 -= var_3;

            if ( var_1 < 0 )
                var_1 = 0;
        }

        if ( _func_0012( self._id_3735 ) )
            var_1 += level._id_3E0D;
    }

    var_4 = _func_001D( "scr_" + level._id_1AD1 + "_waverespawndelay" ) > 0;

    if ( var_4 )
        return _id_3E0C( var_1 );

    return var_1;
}

_id_27FE()
{
    if ( _id_0454::_id_1CD2() || _func_0012( level._id_1466 ) )
    {
        if ( _func_0012( level._id_1466 ) && level._id_1466 )
            return 0;

        if ( _func_0012( self._id_01BC["teamKillPunish"] ) && self._id_01BC["teamKillPunish"] )
            return 0;

        if ( !self._id_01BC["lives"] && _id_0454::_id_1AC5() )
            return 0;
        else if ( _id_0454::_id_1AC5() )
        {
            if ( !level._id_21FB && !self._id_1FEE && !( _func_0012( level._id_07D2 ) && level._id_07D2 ) )
                return 0;
        }
    }

    return 1;
}

_id_3A2F()
{
    if ( _func_0012( self._id_4345 ) && self._id_4345 )
        self waittill( "okToSpawn" );

    if ( _func_0012( self._id_06D5 ) )
    {
        _id_0484::_id_06D5( self._id_06D5 );
        self._id_06D5 = undefined;
    }

    if ( !_id_27FE() )
    {
        var_0 = self._id_01A8;
        var_1 = self._id_002F;
        self notify( "attempted_spawn" );

        if ( _func_0012( self._id_01BC["teamKillPunish"] ) && self._id_01BC["teamKillPunish"] )
        {
            self._id_01BC["teamkills"] = _func_0049( self._id_01BC["teamkills"] - 1, 0 );
            _id_0454::_id_36E4( "friendly_fire", &"MP_FRIENDLY_FIRE_WILL_NOT" );

            if ( !self._id_1FEE && self._id_01BC["teamkills"] <= level._id_27CB )
                self._id_01BC["teamKillPunish"] = 0;
        }
        else if ( _id_0454::_id_2439() && !_id_0454::_id_2405() )
        {
            if ( _func_0012( self._id_3D03 ) && self._id_3D03 )
                _id_0454::_id_36E4( "spawn_info", game["strings"]["spawn_tag_wait"] );
            else
                _id_0454::_id_36E4( "spawn_info", game["strings"]["spawn_next_round"] );

            thread _id_31F5( 3.0 );
        }

        if ( self._id_0201 != "spectator" )
            var_0 += ( 0, 0, 60 );

        thread _id_3A79( var_0, var_1 );
        return;
    }

    if ( self._id_4346 )
        return;

    self._id_4346 = 1;
    _id_431C();

    if ( _func_0012( self ) )
        self._id_4346 = 0;
}

_id_431C()
{
    self endon( "disconnect" );
    self endon( "end_respawn" );
    level endon( "game_ended" );
    self notify( "attempted_spawn" );
    var_0 = 0;

    if ( _func_0012( self._id_01BC["teamKillPunish"] ) && self._id_01BC["teamKillPunish"] )
    {
        var_1 = _id_3D85();

        if ( var_1 > 0 )
        {
            _id_0454::_id_36E4( "friendly_fire", &"MP_FRIENDLY_FIRE_WILL_NOT", var_1, 1, 1 );
            thread _id_323B( self._id_01A8 + ( 0, 0, 60 ), self._id_002F );
            var_0 = 1;
            wait( var_1 );
            _id_0454::_id_0F41( "friendly_fire" );
            self._id_3244 = _func_0020();
        }

        self._id_01BC["teamKillPunish"] = 0;
    }
    else if ( _id_3D85() )
        self._id_01BC["teamkills"] = _func_0049( self._id_01BC["teamkills"] - 1, 0 );

    if ( _id_0454::_id_246D() )
    {
        self._id_3A66 = 1;
        self waittill( "stopped_using_remote" );
    }

    if ( !_func_0012( self._id_4471 ) && _func_0012( level._id_446F[self._id_0278] ) )
    {
        self._id_4471 = level._id_446F[self._id_0278];
        level._id_446F[self._id_0278]++;
    }

    var_2 = _id_3E0B( 0 );
    thread _id_2F8A( var_2 );

    if ( var_2 > 0 )
    {
        _id_0454::_id_36E4( "spawn_info", game["strings"]["waiting_to_spawn"], var_2, 1, 1 );

        if ( !var_0 )
            thread _id_323B( self._id_01A8 + ( 0, 0, 60 ), self._id_002F );

        var_0 = 1;
        _id_0454::_id_433F( var_2, "force_spawn" );
        self notify( "stop_wait_safe_spawn_button" );
    }

    var_3 = _func_001D( "scr_" + level._id_1AD1 + "_waverespawndelay" ) > 0;

    if ( _id_0496::_id_1E43( "player", "forcerespawn" ) == 0 && self._id_1FEE && !var_3 && !self._id_43C7 )
    {
        _id_0454::_id_36E4( "spawn_info", game["strings"]["press_to_spawn"], undefined, undefined, undefined, undefined, undefined, undefined, 1 );

        if ( !var_0 )
            thread _id_323B( self._id_01A8 + ( 0, 0, 60 ), self._id_002F );

        var_0 = 1;
        _id_434D();
    }

    self._id_4346 = 0;
    _id_0454::_id_0F41( "spawn_info" );
    self._id_4471 = undefined;
    thread _id_3A6F();
}

_id_434D()
{
    self endon( "disconnect" );
    self endon( "end_respawn" );

    for (;;)
    {
        if ( self _meth_8105() )
            break;

        wait 0.05;
    }
}

_id_31F5( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    waittillframeend;
    self endon( "end_respawn" );
    wait( var_0 );
    _id_0454::_id_0F41( "spawn_info" );
}

_id_25D7()
{
    self _meth_80DD();

    if ( _id_0454::_id_0536( "specialty_finalstand" ) && !level._id_1410 )
        _id_0454::_id_057A( "specialty_finalstand" );

    if ( level._id_1410 )
        self._id_010A = "";

    self _meth_806B( "crouch" );
    self._id_3285 = 1;
    self notify( "revive" );

    if ( _func_0012( self._id_3AF8 ) )
        self._id_0163 = self._id_3AF8;

    self._id_010C = self._id_0163;
    _id_0362::_id_0517();

    if ( game["state"] == "postgame" )
        _id_0476::_id_1A09();
}

_id_1C99()
{
    var_0 = _func_002D( "script_origin", self._id_01A8 );
    var_0 _meth_82E8();
    var_0._id_002F = self._id_002F;
    return var_0;
}

_id_38E7()
{
    if ( _func_0012( game["defcon"] ) )
        thread _id_047F::_id_12D9( game["defcon"], 0 );

    if ( _id_0454::_id_2435() )
        thread _id_047F::_id_3AA9( "rested" );
}

_id_2F8A( var_0 )
{
    if ( !0 )
        return;

    self endon( "disconnect" );
    self endon( "spawned" );
    self endon( "used_predicted_spawnpoint" );
    self notify( "predicting_about_to_spawn_player" );
    self endon( "predicting_about_to_spawn_player" );

    if ( var_0 <= 0 )
        return;

    if ( var_0 > 1.0 )
        wait( var_0 - 1.0 );

    _id_2F89();
    self _meth_80D4( self._id_2F8B._id_01A8 + ( 0, 0, 60 ), self._id_2F8B._id_002F );
    self._id_2F8C = _func_0020();

    for ( var_1 = 0; var_1 < 30; var_1++ )
    {
        wait 0.4;
        var_2 = self._id_2F8B;
        _id_2F89();

        if ( self._id_2F8B != var_2 )
        {
            self _meth_80D4( self._id_2F8B._id_01A8 + ( 0, 0, 60 ), self._id_2F8B._id_002F );
            self._id_2F8C = _func_0020();
        }
    }
}

_id_2F89()
{
    if ( _id_3E0B( 1 ) > 1.0 )
    {
        var_0 = "mp_global_intermission";
        var_1 = _func_00E0( var_0, "classname" );
        self._id_2F8B = _id_0492::_id_1DE8( var_1 );
        return;
    }

    if ( _func_0012( self._id_3735 ) )
    {
        self._id_2F8B = self._id_3735;
        return;
    }

    var_2 = self [[ level._id_1DE3 ]]();
    self._id_2F8B = var_2;
}

_id_0EB7( var_0 )
{
    self notify( "used_predicted_spawnpoint" );
    self._id_2F8B = undefined;
}

_id_2D5A( var_0, var_1 )
{
    return var_0 + " (" + _func_0045( var_0 / var_1 * 100 ) + "%)";
}

_id_2FE1()
{

}

_id_1DE2( var_0 )
{
    if ( !_func_00FF( var_0._id_01A8 ) )
        return var_0._id_01A8;

    if ( !_func_0012( var_0._id_07F4 ) )
        return var_0._id_01A8;

    var_1 = var_0._id_07F4;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_00FF( var_2 ) )
            return var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0._id_01A8;
}

_id_3E13()
{
    if ( !_func_0012( self._id_3735 ) )
        return 0;

    var_0 = _func_00E0( "care_package", "targetname" );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0055( var_2._id_01A8, self._id_3735._id_2EF7 ) > 64 )
            continue;

        if ( _func_0012( var_2._id_01AB ) )
            _id_047F::_id_2EC5( "destroyed_insertion", var_2._id_01AB );

        _id_04CA::_id_1338( self._id_3735 );
        return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 1;
}

_id_3A6F( var_0 )
{
    self endon( "disconnect" );
    self endon( "joined_spectators" );
    self notify( "spawned" );
    self notify( "end_respawn" );

    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    var_1 = undefined;
    self._id_3DEE = 0;
    self _meth_8132( "ui_options_menu", 0 );

    if ( _func_0012( self._id_19EE ) )
    {
        var_2 = self._id_19EE;
        self._id_19EE = undefined;

        if ( _func_0012( self._id_19ED ) )
        {
            var_3 = self._id_19ED;
            self._id_19ED = undefined;
        }
        else
            var_3 = ( 0, _func_003E( 0, 360 ), 0 );
    }
    else if ( _func_0012( self._id_3735 ) && ( _func_0012( self._id_3735._id_2B54 ) || _id_3E13() ) )
    {
        var_1 = self._id_3735;

        if ( !_func_0012( self._id_3735._id_2B54 ) )
        {
            self._id_3DEE = 1;
            self _meth_812A( "tactical_spawn" );

            if ( level._id_2A31 )
            {
                var_4 = level._id_3D88;

                for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
                {
                    var_5 = var_4[var_6];

                    if ( var_5 != self._id_0278 )
                        self _meth_8325( "tactical_spawn", var_5 );
                }

                __asm_var_clear( 2 )
                __asm_var_clear( 0 )
            }
            else if ( level._id_3D7E )
                self _meth_8325( "tactical_spawn", level._id_2CB8[self._id_0278] );
            else
                self _meth_82D3( "tactical_spawn" );
        }

        var_7 = level._id_4023;

        for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
        {
            var_8 = var_7[var_9];

            if ( _func_0057( var_8._id_01A8, var_1._id_2EF7 ) < 1024 )
                var_8 notify( "damage", 5000, var_8._id_01AB, ( 0, 0, 0 ), ( 0, 0, 0 ), "MOD_EXPLOSIVE", "", "", "", undefined, "killstreak_emp_mp" );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_2 = self._id_3735._id_2EF7;
        var_3 = self._id_3735._id_002F;

        if ( _func_0012( self._id_3735._id_1742 ) )
            self._id_3735._id_1742 _meth_802B();

        self._id_3735 _meth_802B();
        var_1 = undefined;
    }
    else if ( _func_0012( self._id_2449 ) && _func_0012( self._id_0AA1 ) )
    {
        var_2 = undefined;
        var_3 = undefined;
        var_10 = _id_046B::_id_0E9A();

        if ( var_10._id_3BB4 == 0 )
        {
            var_2 = var_10._id_01A8;
            var_3 = var_10._id_002F;
        }
        else
        {

        }

        _id_046B::_id_0F0B();
    }
    else if ( _func_0012( self._id_20C1 ) && ( !_func_0012( self._id_1931 ) || _func_0012( self._id_1931 ) && self._id_1931 ) && level._id_2F96 > 0 && self._id_0278 == "allies" )
    {
        while ( !_func_0012( level._id_07C4 ) )
            wait 0.1;

        var_2 = level._id_07C4._id_01A8;
        var_3 = level._id_07C4._id_002F;
        self._id_1931 = 0;
    }
    else if ( _func_0012( self._id_20C1 ) && ( !_func_0012( self._id_1931 ) || _func_0012( self._id_1931 ) && self._id_1931 ) && level._id_2F96 > 0 && self._id_0278 == "axis" )
    {
        while ( !_func_0012( level._id_0A28 ) )
            wait 0.1;

        var_2 = level._id_0A28._id_01A8;
        var_3 = level._id_0A28._id_002F;
        self._id_1931 = 0;
    }
    else
    {
        var_1 = self [[ level._id_1DE3 ]]();
        var_2 = var_1._id_01A8;
        var_3 = var_1._id_002F;
    }

    _id_3736();
    var_11 = self._id_1FEE;
    self._id_1887 = undefined;

    if ( !var_0 )
    {
        self._id_2522 = [];
        _id_0454::_id_410A( "playing" );
        _id_0454::_id_0F3D();
        self._id_0DC2 = 1;
        self._id_0163 = _id_0496::_id_1E43( "player", "maxhealth" );
        self._id_010C = self._id_0163;
        self._id_1A33 = undefined;
        self._id_1FEE = 1;
        self._id_3A7B = _func_0020();
        self._id_43E1 = !_func_0012( var_1 );
        self._id_06EA = 0;
        self._id_120E = [];
        self._id_2532 = 1;
        self._id_44E8 = 1;
        self._id_2B9E = 1;
        self._id_0EEE = undefined;
        self._id_3852 = 0;
        self._id_3851 = 0;
        self._id_30FD = 0;
    }

    self._id_29D3 = 1;
    self._id_22D9 = 0;
    self._id_0148 = undefined;
    self._id_21F0 = undefined;
    self._id_21CB = undefined;
    self._id_1458 = 0;
    self._id_1459 = 0;
    self._id_1455 = 0;
    _id_0362::_id_3238();

    if ( !var_0 )
    {
        self._id_0A1A = 5.0;

        if ( self._id_01BC["lives"] == _id_0454::_id_1CD2() )
            _id_06CF();

        if ( self._id_01BC["lives"] )
            self._id_01BC["lives"]--;

        _id_06C8();

        if ( !var_11 || _id_0454::_id_1AC5() || _id_0454::_id_1AC5() && level._id_21FB && self._id_1FDD )
            _id_31DC();

        if ( !self._id_43D3 )
        {
            var_12 = 20;

            if ( _id_0454::_id_1E35() > 0 && var_12 < _id_0454::_id_1E35() * 60 / 4 )
                var_12 = _id_0454::_id_1E35() * 60 / 4;

            if ( level._id_21FB || _id_0454::_id_1E36() < var_12 * 1000 )
                self._id_43D3 = 1;
        }
    }

    self _meth_8074( 0, 0, 512, 512, 4, 0 );
    self _meth_8132( "cg_fov", "65" );
    _id_3236();

    if ( _func_0012( var_1 ) )
    {
        _id_0492::_id_18AF( var_1 );
        var_2 = _id_1DE2( var_1 );
        var_3 = var_1._id_002F;
    }
    else
        self._id_25CB = _func_0020();

    self._id_3A76 = var_2;
    self _meth_80CB( var_2, var_3 );

    if ( var_0 && _func_0012( self._id_1886 ) )
    {
        self _meth_806B( self._id_1886 );
        self._id_1886 = undefined;
    }

    [[ level._id_2C66 ]]();

    if ( _func_0012( var_1 ) )
        _id_0EB7( var_1._id_01A8 );

    if ( !var_0 )
    {
        _id_0485::_id_2EF6();

        if ( _func_0161( self ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["player_spawned"] ) )
            self [[ level._id_0BDE["player_spawned"] ]]();
    }

    _id_046E::_id_3696( self._id_0EF0 );
    _id_046E::_id_1EA2( self._id_0278, self._id_0EF0 );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 1 );

    if ( !_id_0454::_id_1AC0( "prematch_done" ) )
        _id_0454::_id_1A08( 1 );
    else
        _id_0454::_id_1A08( 0 );

    if ( !_id_0454::_id_1AC0( "prematch_done" ) || !var_11 && game["state"] == "playing" )
    {
        self _meth_8132( "scr_objectiveText", _id_0454::_id_1D68( self._id_01BC["team"] ) );
        var_13 = self._id_01BC["team"];

        if ( !_id_0454::is_aliens() )
        {
            if ( game["status"] == "overtime" )
                thread _id_047F::_id_2BF3( game["strings"]["overtime"], game["strings"]["overtime_hint"], undefined, ( 1, 0, 0 ), "mp_last_stand" );
            else if ( _id_0454::_id_1CF4( "useRelativeTeamColors", 0 ) )
                thread _id_047F::_id_2BF3( game["strings"][var_13 + "_name"], undefined, game["icons"][var_13] + "_blue", game["colors"]["blue"] );
            else
                thread _id_047F::_id_2BF3( game["strings"][var_13 + "_name"], undefined, game["icons"][var_13], game["colors"][var_13] );
        }

        thread _id_38E7();
    }

    if ( _id_0454::_id_1CF4( "scr_showperksonspawn", 1 ) == 1 && game["state"] != "postgame" )
    {

    }

    waittillframeend;
    self._id_3A66 = undefined;
    self notify( "spawned_player" );
    level notify( "player_spawned", self );

    if ( game["state"] == "postgame" )
        _id_0476::_id_1A09();
}

_id_3A79( var_0, var_1 )
{
    self notify( "spawned" );
    self notify( "end_respawn" );
    self notify( "joined_spectators" );
    _id_21C4( var_0, var_1 );
}

_id_323B( var_0, var_1 )
{
    _id_21C4( var_0, var_1 );
}

_id_21C4( var_0, var_1 )
{
    _id_3736();

    if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "spectator" && !level._id_1ABD )
        _id_0454::_id_0F41( "spawn_info" );

    _id_0454::_id_410A( "spectator" );
    _id_0454::_id_0F3D();
    self._id_1A33 = undefined;
    _id_3237();

    if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "spectator" )
        self._id_0221 = "";
    else
        self._id_0221 = "hud_status_dead";

    _id_0494::_id_3739();
    _id_2C67( var_0, var_1 );

    if ( level._id_3D7E && !level._id_3AB2 && !self _meth_80E2() )
        self _meth_8074( 0, 128, 512, 4000, 6, 1.8 );
}

_id_1D9C( var_0 )
{
    if ( var_0 < 0 )
        return undefined;

    for ( var_1 = 0; var_1 < level._id_2EEE.size; var_1++ )
    {
        if ( level._id_2EEE[var_1] _meth_807B() == var_0 )
            return level._id_2EEE[var_1];
    }

    return undefined;
}

_id_2C67( var_0, var_1 )
{
    if ( _func_0012( var_0 ) && _func_0012( var_1 ) )
    {
        self _meth_80DE( var_0, var_1 );
        self _meth_80CB( var_0, var_1 );
        _id_0EB7( var_0 );
        return;
    }

    var_2 = "mp_global_intermission";
    var_3 = _func_00E0( var_2, "classname" );
    var_4 = _id_0492::_id_1DE8( var_3 );
    self _meth_80DE( var_4._id_01A8, var_4._id_002F );
    self _meth_80CB( var_4._id_01A8, var_4._id_002F );
    _id_0EB7( var_4._id_01A8 );
}

_id_3A67()
{
    self endon( "disconnect" );
    self notify( "spawned" );
    self notify( "end_respawn" );
    _id_3736();
    _id_0454::_id_0F42();
    _id_0454::_id_1A08( 1 );
    self _meth_8132( "cg_everyoneHearsEveryone", 1 );

    if ( level._id_30C3 && ( self._id_2F70 || _func_0012( self._id_01BC["postGameChallenges"] ) && self._id_01BC["postGameChallenges"] ) )
    {
        if ( self._id_2F70 )
            self _meth_812A( "mp_level_up" );
        else if ( _func_0012( self._id_01BC["postGameChallenges"] ) )
            self _meth_812A( "mp_challenge_complete" );

        if ( self._id_2F70 > level._id_2F6F )
            level._id_2F6F = 1;

        if ( _func_0012( self._id_01BC["postGameChallenges"] ) && self._id_01BC["postGameChallenges"] > level._id_2F6F )
            level._id_2F6F = self._id_01BC["postGameChallenges"];

        self _meth_811C( game["menu_endgameupdate"] );
        var_0 = 7.0;

        if ( _func_0012( self._id_01BC["postGameChallenges"] ) )
            var_0 = 4.0 + _func_0048( self._id_01BC["postGameChallenges"], 3 );

        while ( var_0 )
        {
            wait 0.25;
            var_0 -= 0.25;
            self _meth_811C( game["menu_endgameupdate"] );
        }

        self _meth_811D( game["menu_endgameupdate"] );
    }

    _id_0454::_id_410A( "intermission" );
    _id_0454::_id_0F3D();
    self._id_1A33 = undefined;
    var_1 = _func_00E0( "mp_global_intermission", "classname" );
    var_2 = var_1[0];
    self _meth_80CB( var_2._id_01A8, var_2._id_002F );
    _id_0EB7( var_2._id_01A8 );
    self _meth_8074( 0, 128, 512, 4000, 6, 1.8 );
}

_id_3A37()
{
    if ( 1 )
    {
        _id_0454::_id_1A08( 1 );
        _id_3A79();
        _id_0454::_id_1A08( 1 );
        return;
    }

    self notify( "spawned" );
    self notify( "end_respawn" );
    _id_3736();
    _id_0454::_id_0F42();
    self _meth_8132( "cg_everyoneHearsEveryone", 1 );
    _id_0454::_id_410A( "dead" );
    _id_0454::_id_0F3D();
    self._id_1A33 = undefined;
    var_0 = _func_00E0( "mp_global_intermission", "classname" );
    var_1 = _id_0492::_id_1DE8( var_0 );
    self _meth_80CB( var_1._id_01A8, var_1._id_002F );
    _id_0EB7( var_1._id_01A8 );
    var_1 _meth_802C( "tag_origin" );
    self _meth_8014( var_1 );
    self _meth_8327();
    _id_0454::_id_1A08( 1 );
    self _meth_8074( 0, 128, 512, 4000, 6, 1.8 );
}

_id_3736()
{
    self _meth_8072();
    self _meth_802A( "damage_heavy" );
}

_id_2B41()
{
    waittillframeend;

    if ( _func_0012( self ) )
        level notify( "connecting", self );
}

_id_0D88()
{
    if ( !_func_0012( self._id_0FE6 ) )
        return;

    var_0 = _func_0120( "gameLength" );
    var_0 += _func_0045( _id_0454::_id_1DDB() );
    _func_011F( "players", self._id_0F51, "disconnectTime", var_0 );

    if ( _func_0012( self._id_01BC["confirmed"] ) )
        _id_044A::_id_26FB();

    if ( _func_0012( self._id_01BC["denied"] ) )
        _id_044A::_id_26FC();

    _id_31EE();
    _id_0492::_id_31DD();
    var_1 = self _meth_807B();
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_3 _meth_8132( "ui_obituary_disconnected", var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !level._id_3D7E )
        game["roundsWon"][self._id_1F28] = undefined;

    if ( level._id_3AB2 )
    {
        var_5 = level._id_2EEE;

        if ( var_5.size <= 1 )
            level thread _id_0476::_id_19E5();
    }

    if ( _func_0012( self._id_01EF ) && _func_0012( self._id_01BC["team"] ) )
    {
        var_6 = self._id_01EF;

        if ( _id_0454::_id_1D3F() )
            var_6 = self._id_01EF / _id_0454::_id_1D3F();

        _func_0110( self, self._id_0F51, _func_0045( var_6 ) );
    }

    var_7 = self _meth_807B();
    var_8 = self._id_1F28;
    _func_00FC( "Q;" + var_8 + ";" + var_7 + ";" + self._id_0186 + "\\n" );
    thread _id_0441::_id_146D();

    if ( level._id_1ABD )
        _id_0478::_id_31D3();

    if ( _func_0012( self._id_0278 ) )
        _id_31E1();

    if ( self._id_0201 == "playing" )
        _id_31D5( 1 );
    else if ( self._id_0201 == "spectator" || self._id_0201 == "dead" )
        level thread _id_0476::_id_40D6();
}

_id_31EE()
{
    var_0 = 0;

    for ( var_1 = 0; var_1 < level._id_2EEE.size; var_1++ )
    {
        if ( level._id_2EEE[var_1] == self )
        {
            for ( var_0 = 1; var_1 < level._id_2EEE.size - 1; var_1++ )
                level._id_2EEE[var_1] = level._id_2EEE[var_1 + 1];

            level._id_2EEE[var_1] = undefined;
            break;
        }
    }
}

_id_228F()
{
    if ( level._id_3AB2 || self _meth_80E2() )
        self _meth_8133( "cg_hudGrenadeIconHeight", "37.5", "cg_hudGrenadeIconWidth", "37.5", "cg_hudGrenadeIconOffset", "75", "cg_hudGrenadePointerHeight", "18", "cg_hudGrenadePointerWidth", "37.5", "cg_hudGrenadePointerPivot", "18 40.5", "cg_fovscale", "0.75" );
    else
        self _meth_8133( "cg_hudGrenadeIconHeight", "25", "cg_hudGrenadeIconWidth", "25", "cg_hudGrenadeIconOffset", "50", "cg_hudGrenadePointerHeight", "12", "cg_hudGrenadePointerWidth", "25", "cg_hudGrenadePointerPivot", "12 27", "cg_fovscale", "1" );
}

_id_228E()
{
    _func_0017( "cg_drawTalk", 1 );
    _func_0017( "cg_drawCrosshair", 1 );
    _func_0017( "cg_drawCrosshairNames", 1 );
    _func_0017( "cg_hudGrenadeIconMaxRangeFrag", 250 );

    if ( level._id_1FB0 )
    {
        _func_0017( "cg_drawTalk", 3 );
        _func_0017( "cg_drawCrosshair", 0 );
        _func_0017( "cg_drawCrosshairNames", 1 );
        _func_0017( "cg_hudGrenadeIconMaxRangeFrag", 0 );
    }

    if ( _func_0012( level._id_07F8 ) && level._id_07F8 )
        _func_0017( "cg_drawFriendlyNamesAlways", 1 );
    else
        _func_0017( "cg_drawFriendlyNamesAlways", 0 );

    self _meth_8133( "cg_drawSpectatorMessages", 1, "cg_scoreboardPingGraph", 1 );
    _id_228F();

    if ( _id_0454::_id_1CD2() )
        self _meth_8133( "cg_deadChatWithDead", 1, "cg_deadChatWithTeam", 0, "cg_deadHearTeamLiving", 0, "cg_deadHearAllLiving", 0 );
    else
        self _meth_8133( "cg_deadChatWithDead", 0, "cg_deadChatWithTeam", 1, "cg_deadHearTeamLiving", 1, "cg_deadHearAllLiving", 0 );

    if ( level._id_3D7E )
        self _meth_8133( "cg_everyonehearseveryone", 0 );

    self _meth_8132( "ui_altscene", 0 );

    if ( _func_001D( "scr_hitloc_debug" ) )
    {
        for ( var_0 = 0; var_0 < 6; var_0++ )
            self _meth_8132( "ui_hitloc_" + var_0, "" );

        self._id_2109 = 1;
    }
}

_id_1D2E()
{
    var_0 = 0;

    for ( var_1 = 0; var_1 < 30; var_1++ )
    {
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( !_func_0012( var_3 ) )
                continue;

            if ( var_3._id_0F51 == var_1 )
            {
                var_0 = 1;
                break;
            }

            var_0 = 0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( !var_0 )
            return var_1;
    }
}

_id_37A1()
{
    self._id_3349 = [];

    for ( var_0 = 1; var_0 <= 4; var_0++ )
    {
        self._id_3349[var_0] = _func_00E3();
        self._id_3349[var_0]._id_029D = "";
        self._id_3349[var_0]._id_012A = undefined;
    }

    if ( !level._id_0FEF )
    {
        for ( var_0 = 5; var_0 <= 8; var_0++ )
        {
            self._id_3349[var_0] = _func_00E3();
            self._id_3349[var_0]._id_029D = "";
            self._id_3349[var_0]._id_012A = undefined;
        }
    }
}

_id_0D85()
{
    thread _id_2B41();
    self._id_0221 = "hud_status_connecting";
    self waittill( "begin" );
    self._id_0221 = "";
    var_0 = undefined;
    level notify( "connected", self );
    self._id_0FE6 = 1;

    if ( self _meth_80D2() )
        level._id_01C2 = self;

    if ( !level._id_3AB2 && !_func_0012( self._id_01BC["score"] ) )
    {
        var_1 = self _meth_807B();
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];
            var_3 _meth_8132( "ui_obituary_connected", var_1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    self._id_4192 = self _meth_8333();
    _id_228E();
    _id_22C5();

    if ( _func_001C( "r_reflectionProbeGenerate" ) == "1" )
        level waittill( "eternity" );

    self._id_1F28 = self _meth_80D0();
    var_5 = 0;

    if ( !_func_0012( self._id_01BC["clientid"] ) )
    {
        if ( game["clientid"] >= 30 )
            self._id_01BC["clientid"] = _id_1D2E();
        else
            self._id_01BC["clientid"] = game["clientid"];

        if ( game["clientid"] < 30 )
            game["clientid"]++;

        var_5 = 1;
    }

    if ( var_5 )
        _id_04B6::_id_3217();

    self._id_0F51 = self._id_01BC["clientid"];
    self._id_01BC["teamKillPunish"] = 0;
    _func_00FC( "J;" + self._id_1F28 + ";" + self _meth_807B() + ";" + self._id_0186 + "\\n" );

    if ( game["clientid"] <= 30 && game["clientid"] != _func_0120( "playerCount" ) )
    {
        var_6 = 0;
        var_7 = 0;
        _func_011F( "playerCount", game["clientid"] );
        _func_011F( "players", self._id_0F51, "xuid", self _meth_80D1() );
        _func_011F( "players", self._id_0F51, "gamertag", self._id_0186 );
        var_7 = self _meth_80B6( "connectionIDChunkLow" );
        var_6 = self _meth_80B6( "connectionIDChunkHigh" );
        _func_011F( "players", self._id_0F51, "connectionIDChunkLow", var_7 );
        _func_011F( "players", self._id_0F51, "connectionIDChunkHigh", var_6 );
        _func_0124( self, self._id_0F51 );
        var_8 = _func_0120( "gameLength" );
        var_8 += _func_0045( _id_0454::_id_1DDB() );
        _func_011F( "players", self._id_0F51, "connectTime", var_8 );
        _func_011F( "players", self._id_0F51, "startXp", self _meth_80B2( "experience" ) );

        if ( _func_0012( self._id_01BC["isBot"] ) && self._id_01BC["isBot"] || _func_0161( self ) )
            var_9 = 1;
        else
            var_9 = 0;

        if ( _id_0454::_id_27B1() && _id_0454::_id_07D7() && !var_9 )
            _func_011F( "players", self._id_0F51, "team", self._id_0202 );
    }

    if ( !level._id_3D7E )
        game["roundsWon"][self._id_1F28] = 0;

    self._id_2630 = [];
    self._id_262C = [];
    self._id_2627 = "";
    self._id_262A = [];
    self._id_2629 = "";

    if ( !_func_0012( self._id_01BC["cur_kill_streak"] ) )
        self._id_01BC["cur_kill_streak"] = 0;

    if ( !_func_0012( self._id_01BC["cur_death_streak"] ) )
        self._id_01BC["cur_death_streak"] = 0;

    if ( !_func_0012( self._id_01BC["assistsToKill"] ) )
        self._id_01BC["assistsToKill"] = 0;

    if ( !_func_0012( self._id_01BC["cur_kill_streak_for_nuke"] ) )
        self._id_01BC["cur_kill_streak_for_nuke"] = 0;

    self._id_2503 = _id_0488::_id_3BA7( "killStreak" );
    self._id_25A5 = -1;
    self._id_3D86 = 0;
    self._id_1FEE = 0;
    self._id_4346 = 0;
    self._id_43C7 = 0;
    self._id_43D3 = 0;
    self._id_29D3 = 1;
    self._id_2532 = 1;
    self._id_44E8 = 1;
    self._id_2B9E = 1;
    self._id_2445 = 0;
    _id_3723();
    _id_37A1();
    thread _id_0443::_id_296E();
    _id_3235();
    waittillframeend;
    level._id_2EEE[level._id_2EEE.size] = self;
    _id_0492::_id_06D1();

    if ( level._id_3D7E )
        self _meth_80D5();

    if ( game["state"] == "postgame" )
    {
        self._id_0FE8 = 1;
        self _meth_8133( "cg_drawSpectatorMessages", 0 );
        _id_3A67();
    }
    else
    {
        if ( _func_0161( self ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["think"] ) )
            self thread [[ level._id_0BDE["think"] ]]();

        level endon( "game_ended" );

        if ( _func_0012( level._id_2118 ) )
            thread _id_047D::_id_2119();

        if ( _func_0012( level._id_2C55 ) )
            [[ level._id_2C55 ]]();

        if ( _id_0454::_id_0BF7() && !_func_0161( self ) )
        {
            thread _id_3A79();
            self _meth_8132( "ui_options_menu", 0 );
        }
        else if ( !_func_0012( self._id_01BC["team"] ) )
        {
            if ( _id_0454::_id_27B1() && self._id_0202 != "none" )
            {
                thread _id_3A79();
                thread _id_0484::_id_3747( self._id_0202 );
                self _meth_8132( "ui_options_menu", 2 );
                thread _id_24EF();
                return;
            }
            else if ( !_id_0454::_id_27B1() && _id_0454::_id_07D7() )
            {
                _id_0484::_id_2880();
                self _meth_8132( "ui_options_menu", 1 );
            }
            else
            {
                thread _id_3A79();
                _id_0484::_id_09ED();
                self _meth_8132( "ui_options_menu", 2 );
                return;
            }
        }
        else
        {
            _id_0484::_id_06D5( self._id_01BC["team"], 1 );

            if ( _id_0454::_id_2473( self._id_01BC["class"] ) )
            {
                thread _id_3A2F();
                return;
            }

            thread _id_3A79();

            if ( self._id_01BC["team"] == "spectator" )
            {
                if ( _id_0454::_id_07D7() )
                {
                    _id_0484::_id_0AF1();
                    return;
                }

                self [[ level._id_09ED ]]();
                return;
                return;
            }

            _id_0484::_id_0AE8();
        }
    }
}

_id_0D8C()
{
    if ( _func_0012( self._id_0FE6 ) && self._id_0FE6 )
    {
        _id_0454::_id_40EF();
        _id_0454::_id_40E4();

        if ( level._id_3D7E )
            self _meth_80D5();
    }

    if ( self _meth_80D2() )
        _id_228F();

    var_0 = 0;
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2._id_01BC["isBot"] ) || var_2._id_01BC["isBot"] == 0 )
            var_0++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_func_0012( self._id_01BC["isBot"] ) || self._id_01BC["isBot"] == 0 )
    {
        level._id_2117++;

        if ( level._id_2117 >= var_0 * 2 / 3 )
            level notify( "hostmigration_enoughplayers" );
    }
}

_id_068A( var_0, var_1 )
{
    var_2 = _id_048D::_id_1DBA( var_0 );
    var_3 = _id_048D::_id_1DC0( var_2 );
    var_4 = _id_048D::_id_1DBF( var_2 );
    var_2 += ( var_0 - var_3 ) / ( var_4 - var_3 );
    var_2 += var_1;

    if ( var_2 < 0 )
    {
        var_2 = 0;
        var_5 = 0.0;
    }
    else if ( var_2 >= level._id_27EE + 1.0 )
    {
        var_2 = level._id_27EE;
        var_5 = 1.0;
    }
    else
    {
        var_5 = var_2 - _func_004A( var_2 );
        var_2 = _func_0045( _func_004A( var_2 ) );
    }

    var_3 = _id_048D::_id_1DC0( var_2 );
    var_4 = _id_048D::_id_1DBF( var_2 );
    return _func_0045( var_5 * ( var_4 - var_3 ) ) + var_3;
}

_id_1DCE( var_0 )
{
    var_1 = _func_001E( "scr_restxp_cap" );
    return _id_068A( var_0, var_1 );
}

_id_3723()
{
    if ( !_func_001D( "scr_restxp_enable" ) )
    {
        self _meth_80B7( "restXPGoal", 0 );
        return;
    }

    var_0 = self _meth_8334();
    var_1 = var_0 / 3600;
    var_2 = self _meth_80B2( "experience" );
    var_3 = _func_001E( "scr_restxp_minRestTime" );
    var_4 = _func_001E( "scr_restxp_levelsPerDay" ) / 24.0;
    var_5 = _id_1DCE( var_2 );
    var_6 = self _meth_80B2( "restXPGoal" );

    if ( var_6 < var_2 )
        var_6 = var_2;

    var_7 = var_6;
    var_8 = 0;

    if ( var_1 > var_3 )
    {
        var_8 = var_4 * var_1;
        var_6 = _id_068A( var_6, var_8 );
    }

    var_9 = "";

    if ( var_6 >= var_5 )
    {
        var_6 = var_5;
        var_9 = " (hit cap)";
    }

    self _meth_80B7( "restXPGoal", var_6 );
}

_id_19EC()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "spawned" );
    wait 60.0;

    if ( self._id_1FEE )
        return;

    if ( self._id_01BC["team"] == "spectator" )
        return;

    if ( !_id_0454::_id_2473( self._id_01BC["class"] ) )
    {
        self._id_01BC["class"] = "CLASS_CUSTOM1";
        self._id_0EF0 = self._id_01BC["class"];
    }

    thread _id_3A2F();
}

_id_24EF()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "spawned" );
    self endon( "attempted_spawn" );
    var_0 = _func_001E( "scr_kick_time", 90 );
    var_1 = _func_001E( "scr_kick_mintime", 45 );
    var_2 = _func_0020();

    if ( self _meth_80D2() )
        _id_24F0( 120 );
    else
        _id_24F0( var_0 );

    var_3 = ( _func_0020() - var_2 ) / 1000;

    if ( var_3 < var_0 - 0.1 && var_3 < var_1 )
        return;

    if ( self._id_1FEE )
        return;

    if ( self._id_01BC["team"] == "spectator" )
        return;

    _func_012F( self _meth_807B(), "EXE_PLAYERKICKED_INACTIVE" );
    level thread _id_0476::_id_40D6();
}

_id_24F0( var_0 )
{
    level endon( "game_ended" );
    _id_047D::_id_4349( var_0 );
}

_id_22C5()
{
    _id_0488::_id_228B();
    self._id_01BC["lives"] = _id_0454::_id_1CD2();

    if ( !_func_0012( self._id_01BC["deaths"] ) )
    {
        _id_0454::_id_22C1( "deaths" );
        _id_0488::_id_3BB2( "round", "deaths", 0 );
    }

    self._id_0095 = _id_0454::_id_1D94( "deaths" );

    if ( !_func_0012( self._id_01BC["score"] ) )
    {
        _id_0454::_id_22C1( "score" );
        _id_0488::_id_3BB2( "round", "score", 0 );
    }

    self._id_01EF = _id_0454::_id_1D94( "score" );

    if ( !_func_0012( self._id_01BC["suicides"] ) )
        _id_0454::_id_22C1( "suicides" );

    self._id_3C5A = _id_0454::_id_1D94( "suicides" );

    if ( !_func_0012( self._id_01BC["kills"] ) )
    {
        _id_0454::_id_22C1( "kills" );
        _id_0488::_id_3BB2( "round", "kills", 0 );
    }

    self._id_0140 = _id_0454::_id_1D94( "kills" );

    if ( !_func_0012( self._id_01BC["headshots"] ) )
        _id_0454::_id_22C1( "headshots" );

    self._id_2001 = _id_0454::_id_1D94( "headshots" );

    if ( !_func_0012( self._id_01BC["assists"] ) )
    {
        _id_0454::_id_22C1( "assists" );
        _id_0488::_id_3BB2( "round", "assists", 0 );
    }

    self._id_0039 = _id_0454::_id_1D94( "assists" );

    if ( !_func_0012( self._id_01BC["captures"] ) )
    {
        _id_0454::_id_22C1( "captures" );
        _id_0488::_id_3BB2( "round", "captures", 0 );
    }

    self._id_0E16 = _id_0454::_id_1D94( "captures" );

    if ( !_func_0012( self._id_01BC["returns"] ) )
    {
        _id_0454::_id_22C1( "returns" );
        _id_0488::_id_3BB2( "round", "returns", 0 );
    }

    self._id_3278 = _id_0454::_id_1D94( "returns" );

    if ( !_func_0012( self._id_01BC["defends"] ) )
    {
        _id_0454::_id_22C1( "defends" );
        _id_0488::_id_3BB2( "round", "defends", 0 );
    }

    self._id_12E2 = _id_0454::_id_1D94( "defends" );

    if ( !_func_0012( self._id_01BC["plants"] ) )
    {
        _id_0454::_id_22C1( "plants" );
        _id_0488::_id_3BB2( "round", "plants", 0 );
    }

    self._id_2DBD = _id_0454::_id_1D94( "plants" );

    if ( !_func_0012( self._id_01BC["defuses"] ) )
    {
        _id_0454::_id_22C1( "defuses" );
        _id_0488::_id_3BB2( "round", "defuses", 0 );
    }

    self._id_12EB = _id_0454::_id_1D94( "defuses" );

    if ( !_func_0012( self._id_01BC["destructions"] ) )
    {
        _id_0454::_id_22C1( "destructions" );
        _id_0488::_id_3BB2( "round", "destructions", 0 );
    }

    self._id_13C7 = _id_0454::_id_1D94( "destructions" );

    if ( !_func_0012( self._id_01BC["confirmed"] ) )
    {
        _id_0454::_id_22C1( "confirmed" );
        _id_0488::_id_3BB2( "round", "confirmed", 0 );
    }

    self._id_0FE5 = _id_0454::_id_1D94( "confirmed" );

    if ( !_func_0012( self._id_01BC["denied"] ) )
    {
        _id_0454::_id_22C1( "denied" );
        _id_0488::_id_3BB2( "round", "denied", 0 );
    }

    self._id_133C = _id_0454::_id_1D94( "denied" );

    if ( !_func_0012( self._id_01BC["teamkills"] ) )
        _id_0454::_id_22C1( "teamkills" );

    if ( !_func_0012( self._id_01BC["teamKillPunish"] ) )
        self._id_01BC["teamKillPunish"] = 0;

    _id_0454::_id_22C1( "longestStreak" );
    self._id_01BC["lives"] = _id_0454::_id_1CD2();
    _id_0488::_id_3BB2( "round", "killStreak", 0 );
    _id_0488::_id_3BB2( "round", "loss", 0 );
    _id_0488::_id_3BB2( "round", "win", 0 );
    _id_0488::_id_3BB2( "round", "scoreboardType", "none" );
    _id_0488::_id_3BB3( "round", "timePlayed", 0 );
}

_id_06D6()
{
    level._id_3D80[self._id_0278]++;

    if ( !_func_0012( level.teamlist ) )
        level.teamlist = [];

    if ( !_func_0012( level.teamlist[self._id_0278] ) )
        level.teamlist[self._id_0278] = [];

    level.teamlist[self._id_0278][level.teamlist[self._id_0278].size] = self;
    _id_0476::_id_40D6();
}

_id_31E1()
{
    level._id_3D80[self._id_0278]--;

    if ( _func_0012( level.teamlist ) && _func_0012( level.teamlist[self._id_0278] ) )
    {
        var_0 = [];
        var_1 = level.teamlist[self._id_0278];

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( !_func_0012( var_2 ) || var_2 == self )
                continue;

            var_0[var_0.size] = var_2;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level.teamlist[self._id_0278] = var_0;
    }
}

_id_06C8()
{
    level._id_07B1[self._id_0278]++;
    level._id_1FEE[self._id_0278]++;

    if ( level._id_07B1["allies"] + level._id_07B1["axis"] > level._id_27EB )
        level._id_27EB = level._id_07B1["allies"] + level._id_07B1["axis"];
}

_id_31D5( var_0 )
{
    if ( _func_0012( self._id_3CE2 ) || _func_0012( var_0 ) )
    {
        _id_31CC();

        if ( _func_0012( self._id_3CE2 ) )
            self._id_01BC["lives"] = 0;
    }

    level._id_07B1[self._id_0278]--;
    return _id_0476::_id_40D6();
}

_id_06CF()
{
    level._id_26B4[self._id_0278] += self._id_01BC["lives"];
}

_id_31DC()
{
    level._id_26B4[self._id_0278]--;
    level._id_26B4[self._id_0278] = _func_0045( _func_0049( 0, level._id_26B4[self._id_0278] ) );
}

_id_31CC()
{
    level._id_26B4[self._id_0278] -= self._id_01BC["lives"];
    level._id_26B4[self._id_0278] = _func_0045( _func_0049( 0, level._id_26B4[self._id_0278] ) );
}

_id_3236()
{
    self _meth_8131( "ui_carrying_bomb", 0 );
    self _meth_8131( "ui_dom_securing", 0 );
    self _meth_8131( "ui_light_armor", 0 );
    self _meth_8132( "ui_juiced_end_milliseconds", 0 );
    self _meth_8131( "ui_killcam_end_milliseconds", 0 );
    self _meth_8131( "ui_cranked_bomb_timer_end_milliseconds", 0 );
}

_id_3235()
{
    self _meth_8131( "ui_carrying_bomb", 0 );
    self _meth_8131( "ui_dom_securing", 0 );
    self _meth_8131( "ui_light_armor", 0 );
    self _meth_8131( "ui_killcam_end_milliseconds", 0 );
    self _meth_8132( "ui_juiced_end_milliseconds", 0 );
    self _meth_8132( "ui_eyes_on_end_milliseconds", 0 );
    self _meth_8131( "ui_cranked_bomb_timer_end_milliseconds", 0 );
}

_id_3237()
{
    self _meth_8131( "ui_carrying_bomb", 0 );
    self _meth_8131( "ui_dom_securing", 0 );
    self _meth_8131( "ui_light_armor", 0 );
    self _meth_8131( "ui_killcam_end_milliseconds", 0 );
    self _meth_8132( "ui_juiced_end_milliseconds", 0 );
    self _meth_8132( "ui_eyes_on_end_milliseconds", 0 );
    self _meth_8131( "ui_cranked_bomb_timer_end_milliseconds", 0 );
}
