
_id_21FD()
{
    level._id_317E["hit"] = _func_007D( "fx/impacts/large_metal_painted_hit" );
    level._id_317E["smoke"] = _func_007D( "fx/smoke/remote_heli_damage_smoke_runner" );
    level._id_317E["explode"] = _func_007D( "fx/explosions/bouncing_betty_explosion" );
    level._id_317E["missile_explode"] = _func_007D( "fx/explosions/stinger_explosion" );
    level._id_3177["launch"][0] = "ac130_plt_yeahcleared";
    level._id_3177["launch"][1] = "ac130_plt_rollinin";
    level._id_3177["launch"][2] = "ac130_plt_scanrange";
    level._id_3177["out_of_range"][0] = "ac130_plt_cleanup";
    level._id_3177["out_of_range"][1] = "ac130_plt_targetreset";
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
    level._id_3183 = 0;
    level._id_3188 = _func_00E0( "no_vehicles", "targetname" );
    level._id_252A["remote_uav"] = ::_id_4174;
    level._id_315F = [];
}

_id_4174( var_0, var_1 )
{
    return _id_3F86( var_0, "remote_uav" );
}

_id_17CC( var_0 )
{
    if ( level._id_1AD1 == "dm" )
    {
        if ( _func_0012( level._id_315F[var_0] ) || _func_0012( level._id_315F[level._id_2CB8[var_0]] ) )
            return 1;
        else
            return 0;
    }
    else if ( _func_0012( level._id_315F[var_0] ) )
        return 1;
    else
        return 0;
}

_id_3F86( var_0, var_1 )
{
    _id_0362::_id_0510();

    if ( _id_0454::_id_246D() || self _meth_810B() || _func_0012( level._id_2B6A ) )
    {
        _id_0362::_id_0517();
        return 0;
    }

    var_2 = 1;

    if ( _id_17CC( self._id_0278 ) || level._id_26B2.size >= 4 )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        _id_0362::_id_0517();
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        _id_0362::_id_0517();
        return 0;
    }

    self _meth_80B7( "reconDroneState", "staticAlpha", 0 );
    self _meth_80B7( "reconDroneState", "incomingMissile", 0 );
    _id_0454::_id_21DB();
    var_3 = _id_1E94( var_0, var_1 );

    if ( var_3 )
    {
        _id_044A::_id_26FD( var_1, self._id_01A8 );
        thread _id_0454::_id_3D8C( "used_remote_uav", self );
    }
    else
        _id_0454::_id_12B3();

    self._id_23B1 = 0;
    return var_3;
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
    var_3._id_30C2 = _func_00DF( "remote_uav_range", "targetname" );

    if ( !_func_0012( var_3._id_30C2 ) )
    {
        var_4 = _func_00DF( "airstrikeheight", "targetname" );
        var_3._id_27DE = var_4._id_01A8[2];
        var_3._id_27D5 = 3600;
    }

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
        var_1 = _id_26D8( "place_carryRemoteUAV", "cancel_carryRemoteUAV", "weapon_switch_started", "force_cancel_placement", "death", "disconnect" );
        self _meth_8040();

        if ( var_1 != "place_carryRemoteUAV" )
        {
            _id_0E2C( var_0 );
            break;
        }

        if ( !var_0._id_0DBC )
        {
            if ( self._id_0278 != "spectator" )
                self _meth_803F( &"KILLSTREAKS_REMOTE_UAV_CANNOT_PLACE" );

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

_id_26D8( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( ( !_func_0012( var_0 ) || var_0 != "death" ) && ( !_func_0012( var_1 ) || var_1 != "death" ) && ( !_func_0012( var_2 ) || var_2 != "death" ) && ( !_func_0012( var_3 ) || var_3 != "death" ) && ( !_func_0012( var_4 ) || var_4 != "death" ) )
        self endon( "death" );

    var_6 = _func_00E3();

    if ( _func_0012( var_0 ) )
        thread _id_0362::_id_4390( var_0, var_6 );

    if ( _func_0012( var_1 ) )
        thread _id_0362::_id_4390( var_1, var_6 );

    if ( _func_0012( var_2 ) )
        thread _id_0362::_id_4390( var_2, var_6 );

    if ( _func_0012( var_3 ) )
        thread _id_0362::_id_4390( var_3, var_6 );

    if ( _func_0012( var_4 ) )
        thread _id_0362::_id_4390( var_4, var_6 );

    if ( _func_0012( var_5 ) )
        thread _id_0362::_id_4390( var_5, var_6 );

    var_6 waittill( "returned", var_7 );
    var_6 notify( "die" );
    return var_7;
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

_id_23F0()
{
    if ( _func_0012( level._id_3188 ) && level._id_3188.size )
    {
        var_0 = level._id_3188;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( self _meth_8024( var_1 ) )
                return 1;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    return 0;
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
        var_0._id_0DBC = self _meth_810A() && var_3["result"] && var_0 _id_3182() && !var_0 _id_23F0();

        if ( var_0._id_0DBC != var_1 )
        {
            if ( var_0._id_0DBC )
            {
                if ( self._id_0278 != "spectator" )
                    self _meth_803F( &"KILLSTREAKS_REMOTE_UAV_PLACE" );

                if ( self _meth_8106() )
                    self notify( "place_carryRemoteUAV" );
            }
            else if ( self._id_0278 != "spectator" )
                self _meth_803F( &"KILLSTREAKS_REMOTE_UAV_CANNOT_PLACE" );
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

_id_3175()
{
    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 0 );
    else
        self _meth_8147( "", 0 );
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
        var_5 = _func_00E4( var_1, var_3, var_4, "remote_uav_mp", "vehicle_remote_uav" );
    else
        var_5 = _func_00E4( var_1, var_3, var_4, "remote_uav_mp_pc", "vehicle_remote_uav" );

    if ( !_func_0012( var_5 ) )
        return undefined;

    var_5 _id_04AE::_id_06CE();
    var_5 thread _id_04AE::_id_31DB();
    var_5 _meth_8092( 18, -9, 18 );
    var_5._id_266D = var_0;
    var_5._id_0278 = var_1._id_0278;
    var_5._id_01BC["team"] = var_1._id_0278;
    var_5._id_01AB = var_1;
    var_5 _meth_8372( var_1 );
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
    var_5._id_2799 = [];
    var_5 thread _id_3186();
    var_5 thread _id_317B();
    var_5 thread _id_3179();
    var_5 thread _id_317A();
    var_5 thread _id_3172();
    var_5 thread _id_3185();
    var_5 thread _id_3193();
    var_5 thread _id_3194();
    var_5 thread _id_317F();
    var_5._id_2B82 = 2;
    var_5._id_1FE4 = 0;
    var_5._id_21CF = [];
    var_5 thread _id_3173();
    var_5 thread _id_3181();
    var_5 thread _id_3180();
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
    thread _id_318A( var_1 );
    thread _id_3190( var_1 );
    thread _id_317C( var_1 );
    self._id_3160 = var_0;
    self._id_316F = var_1;
    thread _id_3176( var_1 );
    self _meth_8147( "black_bw", 0.0 );

    if ( _func_0012( level._id_2B64 ) )
        self _meth_8147( level._id_2B72, 1 );
    else
        self _meth_8147( "", 1 );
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

_id_3178( var_0 )
{
    if ( _func_0012( var_0 ) )
    {
        var_0._id_2EE7 = 0;
        var_0 notify( "end_remote" );
        _id_0454::_id_0F50();

        if ( _func_001D( "camera_thirdPerson" ) )
            _id_0454::_id_3750( 1 );

        self _meth_808F( var_0 );
        self _meth_8097( var_0 );
        self _meth_8033();
        self _meth_8103( self._id_325B );
        var_1 = _id_0362::_id_1D1D();

        if ( !self _meth_80F6( var_1 ) )
            var_1 = _id_04B6::_id_1CC2();

        self _meth_80F7( var_1 );
        self _meth_80F1( "uav_remote_mp" );
        thread _id_317D();
    }

    self._id_316F = undefined;
}

_id_317D()
{
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    _id_0454::_id_1A08( 1 );
    wait 0.5;
    _id_0454::_id_1A08( 0 );
}

_id_318A( var_0 )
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
                var_0 thread _id_3184();
                return;
            }

            wait 0.05;
        }

        wait 0.05;
    }
}

_id_3190( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    var_0 endon( "end_remote" );
    var_0._id_25F1 = 0;
    self._id_26EC = undefined;
    self _meth_8159();
    wait 1;

    for (;;)
    {
        var_1 = var_0 _meth_806E( "tag_turret" );
        var_2 = _func_0066( self _meth_8104() );
        var_3 = var_1 + var_2 * 1024;
        var_4 = _func_0030( var_1, var_3, 1, var_0 );

        if ( _func_0012( var_4["position"] ) )
            var_5 = var_4["position"];
        else
        {
            var_5 = var_3;
            var_4["endpos"] = var_3;
        }

        var_0._id_3E41 = var_4;
        var_6 = _id_3191( var_0, level._id_2EEE, var_5 );
        var_7 = _id_3191( var_0, level._id_3FFA, var_5 );
        var_8 = undefined;

        if ( level._id_2A31 )
        {
            var_9 = [];
            var_10 = level._id_3D88;

            for ( var_15 = _func_00B7( var_10 ); _func_0012( var_15 ); var_15 = _func_00B8( var_10, var_15 ) )
            {
                var_11 = var_10[var_15];

                if ( var_11 != self._id_0278 )
                {
                    var_12 = level._id_401C[var_11];

                    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
                    {
                        var_13 = var_12[var_14];
                        var_9[var_9.size] = var_13;
                    }

                    __asm_var_clear( 2 )
                    __asm_var_clear( 0 )
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            var_8 = _id_3191( var_0, var_9, var_5 );
        }
        else if ( level._id_3D7E )
            var_8 = _id_3191( var_0, level._id_401C[level._id_2CB8[self._id_0278]], var_5 );
        else
            var_8 = _id_3191( var_0, level._id_401C, var_5 );

        var_16 = undefined;

        if ( _func_0012( var_6 ) )
            var_16 = var_6;
        else if ( _func_0012( var_7 ) )
            var_16 = var_7;
        else if ( _func_0012( var_8 ) )
            var_16 = var_8;

        if ( _func_0012( var_16 ) )
        {
            if ( !_func_0012( self._id_26EC ) || _func_0012( self._id_26EC ) && self._id_26EC != var_16 )
            {
                self _meth_8158( var_16 );
                self._id_26EC = var_16;

                if ( _func_0012( var_6 ) )
                {
                    var_0 notify( "end_launch_dialog" );
                    _id_3177( "track" );
                }
            }
        }
        else
        {
            self _meth_8159();
            self._id_26EC = undefined;
        }

        wait 0.05;
    }
}

_id_3191( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    var_3 = undefined;
    var_4 = var_1;

    for ( var_14 = _func_00B7( var_4 ); _func_0012( var_14 ); var_14 = _func_00B8( var_4, var_14 ) )
    {
        var_5 = var_4[var_14];

        if ( level._id_3D7E && ( !_func_0012( var_5._id_0278 ) || var_5._id_0278 == self._id_0278 ) )
            continue;

        if ( _func_00F1( var_5 ) )
        {
            if ( !_id_0454::_id_2430( var_5 ) )
                continue;

            if ( var_5 == self )
                continue;

            var_6 = var_5._id_1F28;
        }
        else
            var_6 = var_5._id_004E;

        if ( _func_0012( var_5._id_35AE ) || _func_0012( var_5._id_3FFE ) )
        {
            var_7 = ( 0, 0, 32 );
            var_8 = "hud_fofbox_hostile_vehicle";
        }
        else if ( _func_0012( var_5._id_4021 ) )
        {
            var_7 = ( 0, 0, -52 );
            var_8 = "hud_fofbox_hostile_vehicle";
        }
        else
        {
            var_7 = ( 0, 0, 26 );
            var_8 = "veh_hud_target_unmarked";
        }

        if ( _func_0012( var_5._id_401D ) )
        {
            if ( !_func_0012( var_0._id_2799[var_6] ) )
            {
                var_0._id_2799[var_6] = [];
                var_0._id_2799[var_6]["player"] = var_5;
                var_0._id_2799[var_6]["icon"] = var_5 _id_0440::_id_36CD( self, "veh_hud_target_marked", var_7, 10, 10, 0, 0.05, 0, 0, 0, 0 );
                var_0._id_2799[var_6]["icon"]._id_382B = "veh_hud_target_marked";

                if ( !_func_0012( var_5._id_35AE ) || !_func_0012( var_5._id_3FFE ) )
                    var_0._id_2799[var_6]["icon"] _meth_82AE( var_5 );
            }
            else if ( _func_0012( var_0._id_2799[var_6] ) && _func_0012( var_0._id_2799[var_6]["icon"] ) && _func_0012( var_0._id_2799[var_6]["icon"]._id_382B ) && var_0._id_2799[var_6]["icon"]._id_382B != "veh_hud_target_marked" )
            {
                var_0._id_2799[var_6]["icon"]._id_382B = "veh_hud_target_marked";
                var_0._id_2799[var_6]["icon"] _meth_82AD( "veh_hud_target_marked", 10, 10 );
                var_0._id_2799[var_6]["icon"] _meth_82B9( 0, 0, 0, 0 );
            }

            continue;
        }

        if ( _func_00F1( var_5 ) )
        {
            var_9 = _func_0012( var_5._id_3A7B ) && ( _func_0020() - var_5._id_3A7B ) / 1000 <= 5;
            var_10 = var_5 _id_0454::_id_0536( "specialty_blindeye" );
            var_11 = 0;
            var_12 = 0;
        }
        else
        {
            var_9 = 0;
            var_10 = 0;
            var_11 = _func_0012( var_5._id_0E20 );
            var_12 = _func_0012( var_5._id_2406 ) && var_5._id_2406 == 1;
        }

        if ( !_func_0012( var_0._id_2799[var_6] ) && !var_9 && !var_10 && !var_11 && !var_12 )
        {
            var_0._id_2799[var_6] = [];
            var_0._id_2799[var_6]["player"] = var_5;
            var_0._id_2799[var_6]["icon"] = var_5 _id_0440::_id_36CD( self, var_8, var_7, 10, 10, 0, 0.05, 0, 0, 0, 0 );
            var_0._id_2799[var_6]["icon"]._id_382B = var_8;

            if ( !_func_0012( var_5._id_35AE ) || !_func_0012( var_5._id_3FFE ) )
                var_0._id_2799[var_6]["icon"] _meth_82AE( var_5 );
        }

        if ( ( !_func_0012( var_3 ) || var_3 != var_5 ) && ( _func_0012( var_0._id_3E41["entity"] ) && var_0._id_3E41["entity"] == var_5 && !var_11 && !var_12 ) || _func_0055( var_5._id_01A8, var_2 ) < 200 * var_0._id_3E41["fraction"] && !var_9 && !var_11 && !var_12 || !var_12 && _id_3170( var_0, var_5 ) )
        {
            var_13 = _func_0030( var_0._id_01A8, var_5._id_01A8 + ( 0, 0, 32 ), 1, var_0 );

            if ( _func_0012( var_13["entity"] ) && var_13["entity"] == var_5 || var_13["fraction"] == 1 )
            {
                self _meth_812A( "recondrone_lockon" );
                var_3 = var_5;
            }
        }
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    return var_3;
}

_id_3170( var_0, var_1 )
{
    if ( _func_0012( var_1._id_4021 ) )
    {
        var_2 = _func_0066( self _meth_8104() );
        var_3 = _func_005F( var_1._id_01A8 - var_0 _meth_806E( "tag_turret" ) );
        var_4 = _func_005D( var_2, var_3 );

        if ( var_4 > 0.985 )
            return 1;
    }

    return 0;
}

_id_317C( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "end_remote" );
    wait 1;
    self _meth_8150( "remoteUAV_tag", "+attack" );
    self _meth_8150( "remoteUAV_tag", "+attack_akimbo_accessible" );

    for (;;)
    {
        self waittill( "remoteUAV_tag" );

        if ( _func_0012( self._id_26EC ) )
        {
            self _meth_812A( "recondrone_tag" );
            _id_0471::_id_40C6( "" );
            thread _id_3187( self._id_26EC );
            thread _id_318E( var_0, 3 );
            wait 0.25;
            continue;
        }

        wait 0.05;
    }
}

_id_318E( var_0, var_1 )
{
    self endon( "disconnect" );
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "end_remote" );
    var_0 notify( "end_rumble" );
    var_0 endon( "end_rumble" );

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        self _meth_8028( "damage_heavy" );
        wait 0.05;
    }
}

_id_3187( var_0 )
{
    level endon( "game_ended" );
    var_0._id_401D = self;

    if ( _func_00F1( var_0 ) && !var_0 _id_0454::_id_246D() )
    {
        var_0 _meth_812A( "player_hit_while_ads_hurt" );
        var_0 thread _id_0443::_id_08BE( 2.0, 1.0 );
        var_0 thread _id_048D::_id_44DC( &"SPLASHES_MARKED_BY_REMOTE_UAV" );
    }
    else if ( _func_0012( var_0._id_4021 ) )
        var_0._id_0B0E = var_0._id_004E;
    else if ( _func_0012( var_0._id_01AB ) && _func_00E5( var_0._id_01AB ) )
        var_0._id_01AB thread _id_048D::_id_44DC( &"SPLASHES_TURRET_MARKED_BY_REMOTE_UAV" );

    _id_3177( "tag" );
    thread _id_048D::_id_44DC( &"SPLASHES_REMOTE_UAV_MARKED" );

    if ( level._id_1AD1 != "dm" )
    {
        if ( _func_00F1( var_0 ) )
        {
            _id_0478::_id_1EAC( "kill", self, undefined, 1 );
            thread _id_048D::_id_1EAD( "kill" );
        }
    }

    if ( _func_00F1( var_0 ) )
        var_0 _meth_815E( "specialty_radarblip", 1, 0 );
    else
    {
        if ( _func_0012( var_0._id_4021 ) )
            var_1 = "compassping_enemy_uav";
        else
            var_1 = "compassping_sentry_enemy";

        if ( level._id_3D7E )
        {
            var_2 = _id_0477::_id_1D54();
            _func_00CD( var_2, "invisible", ( 0, 0, 0 ) );
            _func_00D3( var_2, var_0 );
            _func_00CF( var_2, "active" );
            _func_00D4( var_2, self._id_0278 );
            _func_00D0( var_2, var_1 );
            var_0._id_3195 = var_2;
        }
        else
        {
            var_2 = _id_0477::_id_1D54();
            _func_00CD( var_2, "invisible", ( 0, 0, 0 ) );
            _func_00D3( var_2, var_0 );
            _func_00CF( var_2, "active" );
            _func_00D4( var_2, level._id_2CB8[self._id_0278] );
            _func_00D0( var_2, var_1 );
            var_0._id_3196 = var_2;
            var_2 = _id_0477::_id_1D54();
            _func_00CD( var_2, "invisible", ( 0, 0, 0 ) );
            _func_00D3( var_2, var_0 );
            _func_00CF( var_2, "active" );
            _func_00D4( var_2, self._id_0278 );
            _func_00D0( var_2, var_1 );
            var_0._id_3197 = var_2;
        }
    }

    var_0 thread _id_3192( self._id_316F );
}

_id_318B( var_0 )
{
    _id_3177( "assist" );
    thread _id_048D::_id_44DC( &"SPLASHES_REMOTE_UAV_ASSIST" );

    if ( level._id_1AD1 != "dm" )
    {
        self._id_3D09 = 1;

        if ( _func_0012( var_0 ) )
            thread _id_0478::_id_2FF6( var_0 );
        else
        {
            _id_0478::_id_1EAC( "assist", self, undefined, 1 );
            thread _id_048D::_id_1EAD( "assist" );
        }
    }
}

_id_3192( var_0 )
{
    level endon( "game_ended" );
    var_1 = _id_0362::_id_4364( "death", "disconnect", "carried", "leaving" );

    if ( var_1 == "leaving" || !_func_0012( self._id_4021 ) )
        self._id_401D = undefined;

    if ( _func_0012( var_0 ) )
    {
        if ( _func_00F1( self ) )
            var_2 = self._id_1F28;
        else if ( _func_0012( self._id_004E ) )
            var_2 = self._id_004E;
        else
            var_2 = self._id_0B0E;

        if ( var_1 == "carried" || var_1 == "leaving" )
        {
            var_0._id_2799[var_2]["icon"] _meth_82C1();
            var_0._id_2799[var_2]["icon"] = undefined;
        }

        if ( _func_0012( var_2 ) && _func_0012( var_0._id_2799[var_2] ) )
        {
            var_0._id_2799[var_2] = undefined;
            var_0._id_2799 = _id_0362::_id_08FD( var_0._id_2799 );
        }
    }

    if ( _func_00F1( self ) )
        self _meth_8161( "specialty_radarblip", 1 );
    else
    {
        if ( _func_0012( self._id_3195 ) )
            _id_0454::_id_0550( self._id_3195 );

        if ( _func_0012( self._id_3196 ) )
            _id_0454::_id_0550( self._id_3196 );

        if ( _func_0012( self._id_3197 ) )
            _id_0454::_id_0550( self._id_3197 );
    }
}

_id_3174()
{
    var_0 = self._id_2799;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0012( var_1["icon"] ) )
        {
            var_1["icon"] _meth_82C1();
            var_1["icon"] = undefined;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    self._id_2799 = undefined;
}

_id_3189( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "end_remote" );

    for (;;)
    {
        self _meth_8028( "damage_light" );
        wait 0.5;
    }
}

_id_3193()
{
    self endon( "death" );
    self._id_30C2 = _func_00DF( "remote_uav_range", "targetname" );

    if ( !_func_0012( self._id_30C2 ) )
    {
        var_0 = _func_00DF( "airstrikeheight", "targetname" );
        self._id_27DE = var_0._id_01A8[2];
        self._id_27D5 = 12800;
    }

    self._id_0E40 = _func_002D( "script_model", level._id_2797 );
    var_1 = self._id_01A8;
    self._id_30C1 = 0;

    for (;;)
    {
        if ( !_id_3182() )
        {
            var_2 = 0;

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
                    var_3 = _func_0055( self._id_01A8, self._id_20AA._id_01A8 );
                    var_2 = 1 - ( var_3 - 150 ) / 150;
                }
                else
                {
                    var_3 = _func_0055( self._id_01A8, var_1 );
                    var_2 = _func_0048( 1, var_3 / 200 );
                }

                self._id_01AB _meth_80B7( "reconDroneState", "staticAlpha", var_2 );
                wait 0.05;
            }

            self notify( "in_range" );
            self._id_30C1 = 0;
            thread _id_318F( var_2 );
        }

        var_1 = self._id_01A8;
        wait 0.05;
    }
}

_id_3182()
{
    if ( _func_0012( self._id_30C2 ) )
    {
        if ( !self _meth_8024( self._id_30C2 ) && !self._id_21FC )
            return 1;
    }
    else if ( _func_0056( self._id_01A8, level._id_2797 ) < self._id_27D5 && self._id_01A8[2] < self._id_27DE && !self._id_21FC )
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
        wait 0.05;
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

_id_317B()
{
    self endon( "death" );
    self._id_01AB waittill( "disconnect" );
    self notify( "death" );
}

_id_3179()
{
    self endon( "death" );
    self._id_01AB _id_0362::_id_435E( "joined_team", "joined_spectators" );
    self notify( "death" );
}

_id_3172()
{
    self endon( "death" );
    level waittill( "game_ended" );
    _id_3174();
}

_id_3185()
{
    self endon( "death" );
    var_0 = 60.0;
    _id_047D::_id_4349( var_0 );
    thread _id_3184();
}

_id_3184()
{
    level endon( "game_ended" );
    self endon( "death" );
    self notify( "leaving" );
    self._id_01AB _id_3178( self );
    self notify( "death" );
}

_id_317A()
{
    level endon( "game_ended" );
    self waittill( "death" );
    self _meth_82D3( "recondrone_destroyed" );
    _func_007E( level._id_317E["explode"], self._id_01A8 );
    _id_3171();
}

_id_3171()
{
    if ( self._id_2EE7 == 1 && _func_0012( self._id_01AB ) )
        self._id_01AB _id_3178( self );

    if ( _func_0012( self._id_337E ) )
        self._id_337E _meth_802B();

    if ( _func_0012( self._id_0E40 ) )
        self._id_0E40 _meth_802B();

    _id_3174();
    _func_0080( level._id_317E["smoke"], self, "tag_origin" );
    level._id_315F[self._id_0278] = undefined;
    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_3186()
{
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_nose" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail1" );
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

_id_3181()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "end_remote" );

    for (;;)
    {
        level waittill( "stinger_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_1 ) || !_func_0012( var_2 ) || var_2 != self )
            continue;

        self._id_01AB _meth_812A( "javelin_clu_lock" );
        self._id_01AB _meth_80B7( "reconDroneState", "incomingMissile", 1 );
        self._id_1FE4 = 1;
        self._id_21CF[self._id_21CF.size] = var_1;
        var_1._id_01AB = var_0;
        var_1 thread _id_4445( var_2 );
    }
}

_id_3180()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "end_remote" );

    for (;;)
    {
        level waittill( "sam_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_2 ) || var_2 != self )
            continue;

        var_3 = 0;
        var_4 = var_1;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( _func_0012( var_5 ) )
            {
                self._id_21CF[self._id_21CF.size] = var_5;
                var_5._id_01AB = var_0;
                var_3++;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_3 )
        {
            self._id_01AB _meth_812A( "javelin_clu_lock" );
            self._id_01AB _meth_80B7( "reconDroneState", "incomingMissile", 1 );
            self._id_1FE4 = 1;
            level thread _id_443D( var_2, var_1 );
        }
    }
}

_id_4445( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self _meth_8085( var_0 );
    var_1 = _func_005F( var_0._id_01A8 - self._id_01A8 );

    while ( _func_0012( var_0 ) )
    {
        var_2 = var_0 _meth_80A8( 0, 0, 0 );
        var_3 = _func_0055( self._id_01A8, var_2 );

        if ( var_0._id_2B82 > 0 && var_3 < 4000 )
        {
            var_4 = var_0 _id_1343();
            self _meth_8085( var_4 );
            return;
        }
        else
        {
            var_5 = _func_005F( var_0._id_01A8 - self._id_01A8 );

            if ( _func_005D( var_5, var_1 ) < 0 )
            {
                self _meth_82D3( "exp_stinger_armor_destroy" );
                _func_007E( level._id_317E["missile_explode"], self._id_01A8 );

                if ( _func_0012( self._id_01AB ) )
                    _func_008C( self._id_01A8, 400, 1000, 1000, self._id_01AB, "MOD_EXPLOSIVE", "stinger_mp" );
                else
                    _func_008C( self._id_01A8, 400, 1000, 1000, undefined, "MOD_EXPLOSIVE", "stinger_mp" );

                self _meth_82E8();
                wait 0.05;
                self _meth_802B();
            }
            else
                var_1 = var_5;
        }

        wait 0.05;
    }
}

_id_443D( var_0, var_1 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3 ) )
        {
            var_3 _meth_8085( var_0 );
            var_3._id_25F7 = _func_005F( var_0._id_01A8 - var_3._id_01A8 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    while ( var_1.size && _func_0012( var_0 ) )
    {
        var_5 = var_0 _meth_80A8( 0, 0, 0 );
        var_6 = var_1;

        for ( var_13 = _func_00B7( var_6 ); _func_0012( var_13 ); var_13 = _func_00B8( var_6, var_13 ) )
        {
            var_3 = var_6[var_13];

            if ( _func_0012( var_3 ) )
            {
                if ( _func_0012( self._id_279D ) )
                {
                    self _meth_802B();
                    continue;
                }

                if ( var_0._id_2B82 > 0 )
                {
                    var_7 = _func_0055( var_3._id_01A8, var_5 );

                    if ( var_7 < 4000 )
                    {
                        var_8 = var_0 _id_1343();
                        var_9 = var_1;

                        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
                        {
                            var_10 = var_9[var_11];

                            if ( _func_0012( var_10 ) )
                                var_10 _meth_8085( var_8 );
                        }

                        __asm_var_clear( 2 )
                        __asm_var_clear( 0 )
                        return;
                    }

                    continue;
                }

                var_12 = _func_005F( var_0._id_01A8 - var_3._id_01A8 );

                if ( _func_005D( var_12, var_3._id_25F7 ) < 0 )
                {
                    var_3 _meth_82D3( "exp_stinger_armor_destroy" );
                    _func_007E( level._id_317E["missile_explode"], var_3._id_01A8 );

                    if ( _func_0012( var_3._id_01AB ) )
                        _func_008C( var_3._id_01A8, 400, 1000, 1000, var_3._id_01AB, "MOD_EXPLOSIVE", "stinger_mp" );
                    else
                        _func_008C( var_3._id_01A8, 400, 1000, 1000, undefined, "MOD_EXPLOSIVE", "stinger_mp" );

                    var_3 _meth_82E8();
                    var_3._id_279D = 1;
                }
                else
                    var_3._id_25F7 = var_12;
            }
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        var_1 = _id_0362::_id_08FD( var_1 );
        wait 0.05;
    }
}

_id_1343()
{
    self._id_2B82--;
    self._id_01AB thread _id_318E( self, 6 );
    self _meth_82D3( "WEAP_SHOTGUNATTACH_FIRE_NPC" );
    thread _id_2F12();
    var_0 = self._id_01A8 + ( 0, 0, -100 );
    var_1 = _func_002D( "script_origin", var_0 );
    var_1._id_002F = self._id_002F;
    var_1 _meth_8169( ( 0, 0, -1 ), 5.0 );
    var_1 thread _id_131F( 5.0 );
    return var_1;
}

_id_2F12()
{
    for ( var_0 = 0; var_0 < 5; var_0++ )
    {
        if ( !_func_0012( self ) )
            return;

        _func_007F( level._id_0514["ac130_flare"], self, "TAG_FLARE" );
        wait 0.15;
    }
}

_id_131F( var_0 )
{
    wait( var_0 );
    self _meth_802B();
}

_id_3173()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "end_remote" );

    for (;;)
    {
        var_0 = 0;

        for ( var_1 = 0; var_1 < self._id_21CF.size; var_1++ )
        {
            if ( _func_0012( self._id_21CF[var_1] ) && _id_28F6( self._id_21CF[var_1], self ) )
                var_0++;
        }

        if ( self._id_1FE4 && !var_0 )
        {
            self._id_1FE4 = 0;
            self._id_01AB _meth_80B7( "reconDroneState", "incomingMissile", 0 );
        }

        self._id_21CF = _id_0362::_id_08FD( self._id_21CF );
        wait 0.05;
    }
}

_id_28F6( var_0, var_1 )
{
    var_2 = _func_005F( var_1._id_01A8 - var_0._id_01A8 );
    var_3 = _func_0066( var_0._id_002F );
    return _func_005D( var_2, var_3 ) > 0;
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

    var_12 = self._id_0278;

    if ( _func_0012( var_1._id_0278 ) )
        var_13 = var_1._id_0278;
    else
        var_13 = "none";

    if ( !_func_0012( var_1 ) || var_1 != self._id_01AB && level._id_3D7E && var_13 == var_12 )
        return;

    if ( _func_0012( var_3 ) && var_3 & level._id_2170 )
        self._id_43DA = 1;

    var_14 = var_2;

    if ( _func_00F1( var_1 ) )
    {
        var_1 _id_0471::_id_40C6( "remote_uav" );

        if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
            var_14 = var_2 * level._id_08D0;
    }

    if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
        var_1._id_01AB _id_0471::_id_40C6( "remote_uav" );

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
                var_14 = self._id_0163 + 1;
                break;
            case "bomb_site_mp":
            case "emp_grenade_mp":
                self._id_254D = 0;
                var_14 = self._id_0163 + 1;
                break;
        }

        _id_04B6::_id_252B( var_1, var_5, self );
    }

    if ( _func_0012( var_4 ) && var_4 == "MOD_MELEE" )
        var_14 = self._id_0163 + 1;

    self._id_008D += var_14;
    _func_0085( level._id_317E["hit"], self, "tag_origin", self._id_01AB );
    self _meth_82D3( "recondrone_damaged" );

    if ( self._id_3947 == 0 && self._id_008D >= self._id_0163 / 2 )
    {
        self._id_3947 = 1;
        _func_007F( level._id_317E["smoke"], self, "tag_origin" );
    }

    if ( self._id_008D >= self._id_0163 && ( level._id_3D7E && var_12 != var_13 || !level._id_3D7E ) )
    {
        self._id_137D = 1;
        var_15 = undefined;

        if ( _func_0012( var_1._id_01AB ) && ( !_func_0012( self._id_01AB ) || var_1._id_01AB != self._id_01AB ) )
            var_15 = var_1._id_01AB;
        else if ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB )
            var_15 = var_1;

        if ( !_func_0012( var_1._id_01AB ) && var_1._id_0061 == "script_vehicle" )
            var_15 = undefined;

        if ( _func_0012( var_1._id_0EF0 ) && var_1._id_0EF0 == "worldspawn" )
            var_15 = undefined;

        if ( var_1._id_0061 == "trigger_hurt" )
            var_15 = undefined;

        if ( _func_0012( var_15 ) )
        {
            var_15 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_remote_uav", var_15 );
            var_15 thread _id_048D::_id_1EAD( "kill", 50, var_5, var_4 );
            var_15 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_REMOTE_UAV" );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_15, var_2, var_4, var_5 );
        }

        self notify( "death" );
    }
}
