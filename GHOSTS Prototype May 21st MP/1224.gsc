
_id_21FD()
{
    _id_3797();
    _id_3793();
    _id_3798();
    level._id_315F = [];
    level._id_252A["vanguard"] = ::_id_3F9C;
    level._id_3183 = 0;
}

_id_3797()
{
    level._id_317E["hit"] = _func_007D( "fx/impacts/large_metal_painted_hit" );
    level._id_317E["smoke"] = _func_007D( "fx/smoke/remote_heli_damage_smoke_runner" );
    level._id_317E["explode"] = _func_007D( "fx/explosions/bouncing_betty_explosion" );
    level._id_317E["missile_explode"] = _func_007D( "fx/explosions/stinger_explosion" );
    level._id_317E["target_marker_circle"] = _func_007D( "fx/misc/target_marker_circle" );
}

_id_3793()
{
    level._id_3177["out_of_range"][0] = "ac130_plt_cleanup";
    level._id_3177["out_of_range"][1] = "ac130_plt_targetreset";
    level._id_3177["launch"][0] = "ac130_plt_yeahcleared";
    level._id_3177["launch"][1] = "ac130_plt_rollinin";
    level._id_3177["launch"][2] = "ac130_plt_scanrange";
    level._id_3177["track"][0] = "ac130_fco_moreenemy";
    level._id_3177["track"][1] = "ac130_fco_getthatguy";
    level._id_3177["track"][2] = "ac130_fco_guymovin";
    level._id_3177["track"][3] = "ac130_fco_getperson";
    level._id_3177["track"][4] = "ac130_fco_guyrunnin";
    level._id_3177["track"][5] = "ac130_fco_gotarunner";
    level._id_3177["track"][6] = "ac130_fco_backonthose";
    level._id_3177["track"][7] = "ac130_fco_gonnagethim";
    level._id_3177["track"][8] = "ac130_fco_personnelthere";
    level._id_3177["track"][9] = "ac130_fco_rightthere";
    level._id_3177["track"][10] = "ac130_fco_tracking";
    level._id_3177["tag"][0] = "ac130_fco_nice";
    level._id_3177["tag"][1] = "ac130_fco_yougothim";
    level._id_3177["tag"][2] = "ac130_fco_yougothim2";
    level._id_3177["tag"][3] = "ac130_fco_okyougothim";
    level._id_3177["assist"][0] = "ac130_fco_goodkill";
    level._id_3177["assist"][1] = "ac130_fco_thatsahit";
    level._id_3177["assist"][2] = "ac130_fco_directhit";
    level._id_3177["assist"][3] = "ac130_fco_rightontarget";
}

_id_3798()
{
    level._id_41CB = _func_00DF( "remote_heli_range", "targetname" );
    level._id_41CA = _func_00DF( "airstrikeheight", "targetname" );

    if ( _func_0012( level._id_41CA ) )
    {
        level._id_41C9 = level._id_41CA._id_01A8[2];
        level._id_41CC = 163840000;
    }
}

_id_3F9C( var_0, var_1 )
{
    return _id_4184( var_0, "remote_uav" );
}

_id_4184( var_0, var_1 )
{
    if ( _id_0454::_id_246D() || self _meth_810B() || _func_0012( level._id_2B6A ) )
        return 0;

    if ( _func_0012( self._id_4027 ) && self._id_4027 )
        return 0;

    if ( _id_17CC( self._id_0278 ) || level._id_26B2.size >= 4 )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    var_2 = _id_1E94( var_0, var_1 );

    if ( var_2 )
    {
        if ( !_id_0454::is_aliens() )
            _id_044A::_id_26FD( var_1, self._id_01A8 );

        thread _id_0454::_id_3D8C( "used_remote_uav", self );
    }
    else
        _id_0454::_id_12B3();

    self._id_23B1 = 0;
    return var_2;
}

_id_17CC( var_0 )
{
    if ( level._id_3D7E )
    {
        if ( _func_0012( level._id_315F[var_0] ) )
            return 1;
    }
    else if ( _func_0012( level._id_315F[var_0] ) || _func_0012( level._id_315F[level._id_2CB8[var_0]] ) )
        return 1;

    return 0;
}

_id_1E94( var_0, var_1 )
{
    var_2 = _id_10EB( var_1, self );
    self _meth_80F1( "killstreak_uav_mp" );
    _id_0454::_id_0532( "killstreak_remote_uav_mp" );
    self _meth_80F8( "killstreak_remote_uav_mp" );
    _id_3690( var_2 );

    if ( _func_00E5( self ) && _func_0012( var_2 ) )
    {
        var_3 = var_2._id_01A8;
        var_4 = self._id_002F;
        var_2._id_39D0 _meth_802B();
        var_2 _meth_802B();
        var_5 = _id_3B8E( var_0, var_1, var_3, var_4 );
    }
    else
    {
        var_5 = 0;

        if ( _func_00E5( self ) )
        {
            self _meth_80F1( "killstreak_remote_uav_mp" );
            _id_0454::_id_0532( "killstreak_uav_mp" );
        }
    }

    return var_5;
}

_id_10EB( var_0, var_1 )
{
    var_2 = var_1._id_01A8 + _func_0066( var_1._id_002F ) * 4 + _func_0064( var_1._id_002F ) * 50;
    var_3 = _func_000D( "misc_turret", var_2, "sentry_minigun_mp" );
    var_3._id_01A8 = var_2;
    var_3._id_002F = var_1._id_002F;
    var_3._id_35AE = "sentry_minigun";
    var_3._id_0DBC = 1;
    var_3 _meth_8068( 1 );
    var_3 _meth_82FB( "sentry_offline" );
    var_3 _meth_803C();
    var_3 _meth_805D();
    var_3._id_01AB = var_1;
    var_3 _meth_804E( var_3._id_01AB );
    var_3._id_335E = 3;
    var_3._id_21FC = 0;
    var_3 thread _id_0E2D();
    var_3._id_39D0 = _func_002D( "script_origin", var_3._id_01A8 );
    var_3._id_39D0._id_002F = var_3._id_002F;
    var_3._id_39D0._id_01A8 = var_3._id_01A8;
    var_3._id_39D0 _meth_800F( var_3 );
    var_3._id_39D0 _meth_82DE( "recondrone_idle_high" );
    return var_3;
}

_id_3690( var_0 )
{
    var_0 thread _id_0E2E( self );
    self _meth_8150( "place_carryRemoteUAV", "+attack" );
    self _meth_8150( "place_carryRemoteUAV", "+attack_akimbo_accessible" );
    self _meth_8150( "cancel_carryRemoteUAV", "+actionslot 4" );

    if ( !level._id_0FEF )
    {
        self _meth_8150( "cancel_carryRemoteUAV", "+actionslot 5" );
        self _meth_8150( "cancel_carryRemoteUAV", "+actionslot 6" );
        self _meth_8150( "cancel_carryRemoteUAV", "+actionslot 7" );
    }

    for (;;)
    {
        if ( level._id_1AD1 == "aliens" )
        {
            self _meth_8117();
            var_1 = _id_0362::_id_4364( "place_carryRemoteUAV", "death", "last_stand", "stop_using_remote" );
            self _meth_8118();
        }
        else
            var_1 = _id_0362::_id_4364( "place_carryRemoteUAV", "cancel_carryRemoteUAV", "weapon_switch_started", "force_cancel_placement", "killstreak_disowned", "death" );

        self _meth_8040();

        if ( var_1 != "place_carryRemoteUAV" )
        {
            _id_0E2C( var_0 );
            break;
        }

        if ( !var_0._id_0DBC )
        {
            if ( self._id_0278 != "spectator" )
            {
                if ( !_id_0454::is_aliens() )
                    self _meth_803F( &"KILLSTREAKS_VANGUARD_CANNOT_PLACE" );
                else
                    self _meth_803F( &"ALIEN_COLLECTIBLES_VANGUARD_CANNOT_PLACE" );
            }

            continue;
        }

        if ( _func_0012( level._id_2B6A ) || _id_0454::_id_23C6() || _id_17CC( self._id_0278 ) || _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
        {
            if ( _func_0012( level._id_2B6A ) || _id_0454::_id_23C6() )
                self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_FOR_N_WHEN_EMP", level._id_1696 );
            else
                self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );

            _id_0E2C( var_0 );
            break;
        }

        self._id_23B1 = 0;
        var_0._id_0E20 = undefined;
        var_0 _meth_82D3( "sentry_gun_plant" );
        var_0 notify( "placed" );
        break;
    }
}

_id_0E2E( var_0 )
{
    self _meth_8177( 0 );
    self _meth_804F( var_0 );
    self _meth_803A( 0 );
    self._id_0E20 = var_0;
    var_0._id_23B1 = 1;
    var_0 thread _id_40BC( self );
    self notify( "carried" );
}

_id_0E2C( var_0 )
{
    self._id_23B1 = 0;

    if ( _func_0012( var_0 ) )
    {
        if ( _func_0012( var_0._id_39D0 ) )
            var_0._id_39D0 _meth_802B();

        var_0 _meth_802B();
    }
}

_id_40BC( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "placed" );
    var_0 endon( "death" );
    var_0._id_0DBC = 1;
    var_1 = -1;
    _id_0362::_id_0517();

    for (;;)
    {
        var_2 = 18;

        switch ( self _meth_806A() )
        {
            case "stand":
                var_2 = 40;
                break;
            case "crouch":
                var_2 = 25;
                break;
            case "prone":
                var_2 = 10;
                break;
        }

        var_3 = self _meth_8146( 22, 22, 50, var_2, 0, 0 );
        var_0._id_01A8 = var_3["origin"] + _func_0064( self._id_002F ) * 27;
        var_0._id_002F = var_3["angles"];
        var_0._id_0DBC = self _meth_810A() && var_3["result"];

        if ( var_0._id_0DBC != var_1 )
        {
            if ( var_0._id_0DBC )
            {
                if ( self._id_0278 != "spectator" )
                {
                    if ( !_id_0454::is_aliens() )
                        self _meth_803F( &"KILLSTREAKS_VANGUARD_PLACE" );
                    else
                        self _meth_803F( &"ALIEN_COLLECTIBLES_VANGUARD_PLACE" );
                }

                if ( self _meth_8106() )
                    self notify( "place_carryRemoteUAV" );
            }
            else if ( self._id_0278 != "spectator" )
            {
                if ( !_id_0454::is_aliens() )
                    self _meth_803F( &"KILLSTREAKS_VANGUARD_CANNOT_PLACE" );
                else
                    self _meth_803F( &"ALIEN_COLLECTIBLES_VANGUARD_CANNOT_PLACE" );
            }
        }

        var_1 = var_0._id_0DBC;
        wait 0.05;
    }
}

_id_0E2D()
{
    level endon( "game_ended" );
    self._id_01AB endon( "place_carryRemoteUAV" );
    self._id_01AB endon( "cancel_carryRemoteUAV" );
    self._id_01AB _id_0362::_id_435E( "death", "disconnect", "joined_team", "joined_spectators" );

    if ( _func_0012( self ) )
    {
        if ( _func_0012( self._id_39D0 ) )
            self._id_39D0 _meth_802B();

        self _meth_802B();
    }
}

_id_31F1()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    wait 0.7;
}

_id_3B8E( var_0, var_1, var_2, var_3 )
{
    _id_26F3();
    _id_0454::_id_37A8( var_1 );
    _id_0454::_id_0532( "uav_remote_mp" );
    self _meth_80F8( "uav_remote_mp" );
    self _meth_8147( "black_bw", 0.0 );
    var_4 = _id_04B6::_id_22C7( "remote_uav" );

    if ( var_4 != "success" )
    {
        if ( var_4 != "disconnect" )
        {
            self notify( "remoteuav_unlock" );
            self _meth_80F1( "uav_remote_mp" );
            _id_0454::_id_0F50();
        }

        return 0;
    }

    if ( _id_17CC( self._id_0278 ) || _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        self notify( "remoteuav_unlock" );
        self _meth_80F1( "uav_remote_mp" );
        _id_0454::_id_0F50();
        return 0;
    }

    self notify( "remoteuav_unlock" );
    var_5 = _id_1129( var_0, self, var_1, var_2, var_3 );

    if ( _func_0012( var_5 ) )
    {
        thread _id_318D( var_0, var_5, var_1 );
        return 1;
    }
    else
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        self _meth_80F1( "uav_remote_mp" );
        _id_0454::_id_0F50();
        return 0;
    }
}

_id_26F3()
{
    var_0 = _func_002D( "script_origin", self._id_01A8 );
    var_0 _meth_82E8();
    self _meth_8014( var_0 );
    thread _id_0F45( var_0 );
}

_id_0F45( var_0 )
{
    level endon( "game_ended" );
    var_1 = _id_0362::_id_4364( "disconnect", "death", "remoteuav_unlock" );

    if ( var_1 != "disconnect" )
        self _meth_8011();

    var_0 _meth_802B();
}

_id_1129( var_0, var_1, var_2, var_3, var_4 )
{
    if ( level._id_0FEF )
        var_5 = _func_00E4( var_1, var_3, var_4, "remote_uav_mp", "vehicle_drone_tricopter" );
    else
        var_5 = _func_00E4( var_1, var_3, var_4, "remote_uav_mp_pc", "vehicle_remote_uav" );

    if ( !_func_0012( var_5 ) )
        return undefined;

    var_5 _id_04AE::_id_06CE();
    var_5 thread _id_04AE::_id_31DB();
    var_5 _meth_8092( 18, -9, 18 );
    var_5._id_0985 = _func_002D( "script_model", ( 0, 0, 0 ) );
    var_5._id_0985 _meth_802C( "tag_origin" );
    var_5._id_0985._id_002F = ( -90, 0, 0 );
    var_5._id_0985._id_2BB8 = 4;
    var_5._id_0985 _meth_82E8();
    var_6 = level._id_2EEE;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];

        if ( var_7._id_0278 != var_1._id_0278 )
            var_5._id_0985 _meth_8328( var_7 );

        if ( var_7 == var_1 )
            var_5._id_0985 _meth_8328( var_7 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_5._id_266D = var_0;
    var_5._id_0278 = var_1._id_0278;
    var_5._id_01BC["team"] = var_1._id_0278;
    var_5._id_01AB = var_1;
    var_5 _id_0362::_id_2776( var_1._id_0278 );
    var_5._id_010C = 999999;
    var_5._id_0163 = 250;
    var_5._id_008D = 0;
    var_5._id_137D = 0;
    var_5 _meth_8177( 1 );
    var_5._id_3A85 = ::_id_0D8E;
    var_5._id_337E = _func_002D( "script_model", var_3 );
    var_5._id_337E _meth_800F( var_5, "tag_origin", ( 0, 0, -160 ), ( 0, 0, 0 ) );
    var_5._id_337E _meth_832B( var_1 );
    var_5._id_3947 = 0;
    var_5._id_21FC = 0;
    var_5._id_20C3 = "remote_uav";
    level thread _id_41C2( var_5 );
    level thread _id_41C4( var_5 );
    level thread _id_41C0( var_5 );
    var_5 thread _id_3193();
    var_5 thread _id_3194();
    var_5 thread _id_317F();
    level._id_315F[var_5._id_0278] = var_5;
    return var_5;
}

_id_318D( var_0, var_1, var_2 )
{
    var_1._id_2EE7 = 1;
    self._id_325B = self._id_002F;

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    self _meth_808E( var_1, "tag_origin" );
    self _meth_8096( var_1 );
    var_1._id_0815 = 100;
    thread _id_41C8( var_1 );
    thread _id_41C1( var_1 );
    thread _id_41C3( var_1 );
    self._id_3160 = var_0;
    self._id_316F = var_1;
    thread _id_3176( var_1 );
    self _meth_8147( "black_bw", 0.0 );
    restorevisionset();
}

_id_3176( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    var_0 endon( "end_launch_dialog" );
    wait 3;
    _id_3177( "launch" );
}

_id_41C3( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    wait 2;

    for (;;)
    {
        var_1 = 0;

        while ( self _meth_8105() )
        {
            var_1 += 0.05;

            if ( var_1 > 0.75 )
            {
                var_0 notify( "death" );
                return;
            }

            wait 0.05;
        }

        _id_0362::_id_4341();
    }
}

_id_41C8( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    wait 1;
    self _meth_8034();

    for (;;)
    {
        self._id_26EB = _id_41C7( var_0 );
        _id_0362::_id_4341();
    }
}

_id_41C7( var_0 )
{
    var_1 = _id_1E13( var_0._id_01AB, var_0 );

    if ( _func_0012( var_1 ) )
    {
        if ( !_func_0012( var_0._id_28F2 ) )
        {
            var_0._id_0985._id_01A8 = var_1[0] + ( 0, 0, 4 );
            var_0._id_0985._id_002F = _func_0060( var_1[1] );
        }

        _func_0080( level._id_317E["target_marker_circle"], var_0._id_0985, "tag_origin" );
        _func_007F( level._id_317E["target_marker_circle"], var_0._id_0985, "tag_origin" );
        return var_1[0];
    }

    return undefined;
}

_id_1E13( var_0, var_1 )
{
    var_2 = var_1 _meth_806E( "tag_turret" );
    var_3 = var_0 _meth_8104();
    var_4 = _func_0066( var_3 );
    var_5 = var_2 + var_4 * 15000;
    var_6 = _func_0030( var_2, var_5, 0, var_1 );

    if ( var_6["surfacetype"] == "none" )
        return undefined;

    if ( var_6["surfacetype"] == "default" )
        return undefined;

    var_7 = var_6["entity"];

    if ( _func_0012( var_7 ) )
    {
        if ( var_7 == level._id_05D2._id_2DB9 )
            return undefined;
    }

    var_8 = [];
    var_8[0] = var_6["position"];
    var_8[1] = var_6["normal"];
    return var_8;
}

_id_41C1( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    wait 1;
    self _meth_8150( "vanguard_fire", "+attack" );
    self _meth_8150( "vanguard_fire", "+attack_akimbo_accessible" );

    for (;;)
    {
        self waittill( "vanguard_fire" );

        if ( _func_0012( self._id_26EB ) )
            _id_41BE( var_0, self._id_26EB );
    }
}

_id_41C6( var_0, var_1 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    var_0 notify( "end_rumble" );
    var_0 endon( "end_rumble" );

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        self _meth_8028( "damage_heavy" );
        _id_0362::_id_4341();
    }
}

_id_41BE( var_0, var_1 )
{
    level endon( "game_ended" );

    if ( var_0._id_0815 <= 0 )
        return;

    var_0._id_0815--;
    self _meth_812A( "recondrone_tag" );
    thread _id_41C6( var_0, 1 );
    var_2 = _id_1DFA( var_0, var_1 );
    var_0._id_28F2 = _func_00C1( "remote_tank_projectile_mp", var_2, var_1, self );
    var_0._id_28F2 waittill( "death" );
    thread _id_41C6( var_0, 12 );
    _func_008F( 0.3, 0.75, var_0._id_01A8, 128 );

    if ( var_0._id_0815 == 0 )
    {
        wait 0.75;
        var_0 notify( "death" );
    }
    else
        wait 0.35;
}

_id_1DFA( var_0, var_1 )
{
    var_2 = ( 3000, 3000, 3000 );
    var_3 = _func_005F( var_0._id_01A8 - var_1 + ( 0, 0, -400 ) );
    var_4 = _func_006A( var_3, ( 0, 25, 0 ) );
    var_5 = var_1 + var_4 * var_2;

    if ( _id_2481( var_5, var_1 ) )
        return var_5;

    var_4 = _func_006A( var_3, ( 0, -25, 0 ) );
    var_5 = var_1 + var_4 * var_2;

    if ( _id_2481( var_5, var_1 ) )
        return var_5;

    var_5 = var_1 + var_3 * var_2;

    if ( _id_2481( var_5, var_1 ) )
        return var_5;

    return var_1 + ( 0, 0, 3000 );
}

_id_2481( var_0, var_1 )
{
    var_2 = _func_0030( var_0, var_1, 0 );

    if ( var_2["fraction"] > 0.99 )
        return 1;

    return 0;
}

_id_3193()
{
    self endon( "death" );
    var_0 = self._id_01A8;
    self._id_30C1 = 0;

    for (;;)
    {
        if ( !_id_3182() )
        {
            var_1 = 0;

            while ( !_id_3182() )
            {
                self._id_01AB _id_3177( "out_of_range" );

                if ( !self._id_30C1 )
                {
                    self._id_30C1 = 1;
                    thread _id_318C();
                }

                if ( _func_0012( self._id_20AA ) )
                {
                    var_2 = _func_0055( self._id_01A8, self._id_20AA._id_01A8 );
                    var_1 = 1 - ( var_2 - 150 ) / 150;
                }
                else
                {
                    var_2 = _func_0055( self._id_01A8, var_0 );
                    var_1 = _func_0048( 1, var_2 / 200 );
                }

                self._id_01AB _meth_8132( "ui_predator_missile", 1 );
                self._id_01AB _meth_8132( "ui_predator_missile_static", 1 );
                _id_0362::_id_4341();
            }

            self notify( "in_range" );
            self._id_30C1 = 0;
            self._id_01AB _meth_8132( "ui_predator_missile", 0 );
            self._id_01AB _meth_8132( "ui_predator_missile_static", 0 );
        }

        var_0 = self._id_01A8;
        wait 0.05;
    }
}

_id_3182()
{
    if ( self._id_21FC )
        return 0;

    if ( _func_0012( level._id_41CB ) )
    {
        if ( !self _meth_8024( level._id_41CB ) )
            return 1;
    }
    else if ( _func_020C( self._id_01A8, level._id_2797 ) < level._id_41CC && self._id_01A8[2] < level._id_41C9 )
        return 1;

    return 0;
}

_id_318F( var_0 )
{
    self endon( "death" );

    while ( _id_3182() )
    {
        var_0 -= 0.05;

        if ( var_0 < 0 )
        {
            self._id_01AB _meth_80B7( "reconDroneState", "staticAlpha", 0 );
            break;
        }

        self._id_01AB _meth_80B7( "reconDroneState", "staticAlpha", var_0 );
        _id_0362::_id_4341();
    }
}

_id_318C()
{
    self endon( "death" );
    self endon( "in_range" );

    if ( _func_0012( self._id_20AA ) )
        var_0 = 3;
    else
        var_0 = 6;

    _id_047D::_id_4349( var_0 );
    self notify( "death" );
}

_id_41C2( var_0 )
{
    var_0 endon( "death" );
    var_0._id_01AB _id_0362::_id_435E( "killstreak_disowned" );
    var_0 notify( "death" );
}

_id_41C4( var_0 )
{
    var_0 endon( "death" );
    _id_047D::_id_4349( 60 );
    var_0 notify( "death" );
}

_id_41C0( var_0 )
{
    level endon( "game_ended" );
    var_0 waittill( "death" );
    var_0 _meth_82D3( "recondrone_destroyed" );
    _func_007E( level._id_317E["explode"], var_0._id_01A8 );
    _id_41BD( var_0._id_01AB, var_0 );
}

_id_41BD( var_0, var_1 )
{
    var_1 notify( "end_remote" );
    var_1._id_2EE7 = 0;
    _id_41C5( var_0, var_1 );

    if ( _func_0012( var_1._id_337E ) )
        var_1._id_337E _meth_802B();

    _func_0080( level._id_317E["smoke"], var_1, "tag_origin" );
    level._id_315F[var_1._id_0278] = undefined;
    _id_0454::_id_12B3();
    var_1._id_0985 _meth_802B();
    var_1 _meth_802B();
}

restorevisionset()
{
    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 1 );
    else
        self _meth_8147( "", 1 );
}

_id_41C5( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_0 _id_0454::_id_0F50();
    var_0 restorevisionset();
    var_0 _meth_8132( "ui_predator_missile", 0 );
    var_0 _meth_8132( "ui_predator_missile_static", 0 );

    if ( _func_001D( "camera_thirdPerson" ) )
        var_0 _id_0454::_id_3750( 1 );

    var_0 _meth_808F( var_1 );
    var_0 _meth_8097( var_1 );
    var_0 _meth_8035();
    var_0 _meth_8103( var_0._id_325B );
    var_0._id_316F = undefined;

    if ( var_0._id_0278 == "spectator" )
        return;

    var_2 = var_0 _id_0362::_id_1D1D();

    if ( !var_0 _meth_80F6( var_2 ) )
        var_2 = var_0 _id_04B6::_id_1CC2();

    var_0 _meth_80F7( var_2 );
    var_0 _meth_80F1( "uav_remote_mp" );
    level thread _id_41BF( var_0 );
}

_id_41BF( var_0 )
{
    var_0 endon( "disconnect" );
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 _id_0454::_id_1A08( 1 );
    _id_0362::_id_4341();
    var_0 _id_0454::_id_1A08( 0 );
}

_id_3177( var_0 )
{
    if ( var_0 == "tag" )
        var_1 = 1000;
    else
        var_1 = 5000;

    if ( _func_0020() - level._id_3183 < var_1 )
        return;

    level._id_3183 = _func_0020();
    var_2 = _func_003B( level._id_3177[var_0].size );
    var_3 = level._id_3177[var_0][var_2];
    var_4 = _id_0495::_id_1E2E( self._id_0278 ) + var_3;
    self _meth_812A( var_4 );
}

_id_3194()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "end_remote" );

    for (;;)
    {
        var_0 = 0;
        var_1 = level._id_20BF;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( _func_0055( var_2._id_01A8, self._id_01A8 ) < 300 )
            {
                var_0 = 1;
                self._id_20AA = var_2;
            }
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 3 )
        var_4 = level._id_26B2;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( var_5 != self && ( !_func_0012( var_5._id_20C3 ) || var_5._id_20C3 != "remote_uav" ) && _func_0055( var_5._id_01A8, self._id_01A8 ) < 300 )
            {
                var_0 = 1;
                self._id_20AA = var_5;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( !self._id_21FC && var_0 )
            self._id_21FC = 1;
        else if ( self._id_21FC && !var_0 )
        {
            self._id_21FC = 0;
            self._id_20AA = undefined;
        }

        wait 0.05;
    }
}

_id_317F()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "end_remote" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( _func_0012( self._id_3A85 ) )
            self [[ self._id_3A85 ]]( undefined, var_1, var_0, var_8, var_4, var_9, var_3, var_2, undefined, undefined, var_5, var_7 );
    }
}

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( self._id_137D == 1 )
        return;

    if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
        return;

    var_12 = var_2;

    if ( _func_00F1( var_1 ) )
    {
        var_1 _id_0471::_id_40C6( "remote_uav" );

        if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
            var_12 = var_2 * level._id_08D0;
    }

    if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
        var_1._id_01AB _id_0471::_id_40C6( "remote_uav" );

    if ( _func_0012( var_5 ) )
    {
        switch ( var_5 )
        {
            case "remote_tank_projectile_mp":
            case "javelin_mp":
            case "stinger_mp":
            case "remotemissile_projectile_mp":
            case "ac130_40mm_mp":
            case "ac130_105mm_mp":
            case "remote_mortar_missile_mp":
            case "bomb_site_mp":
                var_12 *= 1.5;
                break;
            case "emp_grenade_mp":
                var_12 = self._id_0163 + 1;
                break;
            default:
                break;
        }

        _id_04B6::_id_252B( var_1, var_5, self );
    }

    if ( _func_0012( var_4 ) && var_4 == "MOD_MELEE" )
        var_12 = self._id_0163 + 1;

    self._id_008D += var_12;
    _func_0085( level._id_317E["hit"], self, "tag_origin", self._id_01AB );
    self _meth_82D3( "recondrone_damaged" );

    if ( self._id_3947 == 0 && self._id_008D >= self._id_0163 / 2 )
    {
        self._id_3947 = 1;
        _func_007F( level._id_317E["smoke"], self, "tag_origin" );
    }

    if ( self._id_008D >= self._id_0163 )
    {
        self._id_137D = 1;
        var_13 = undefined;

        if ( _func_0012( var_1._id_01AB ) && ( !_func_0012( self._id_01AB ) || var_1._id_01AB != self._id_01AB ) )
            var_13 = var_1._id_01AB;
        else if ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB )
            var_13 = var_1;

        if ( !_func_0012( var_1._id_01AB ) && var_1._id_0061 == "script_vehicle" )
            var_13 = undefined;

        if ( _func_0012( var_1._id_0EF0 ) && var_1._id_0EF0 == "worldspawn" )
            var_13 = undefined;

        if ( var_1._id_0061 == "trigger_hurt" )
            var_13 = undefined;

        if ( _func_0012( var_13 ) )
        {
            var_13 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_remote_uav", var_13 );
            var_13 thread _id_048D::_id_1EAD( "kill", 50, var_5, var_4 );
            var_13 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_REMOTE_UAV" );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_13, var_2, var_4, var_5 );
        }

        self notify( "death" );
    }
}
