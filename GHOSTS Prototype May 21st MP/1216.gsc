
_id_21FD()
{
    level._id_252A["remote_tank"] = ::_id_3F84;
    level._id_3D51 = [];
    level._id_3D51["remote_tank"] = _func_00E3();
    level._id_3D51["remote_tank"]._id_3DFD = 60.0;
    level._id_3D51["remote_tank"]._id_010C = 99999;
    level._id_3D51["remote_tank"]._id_0163 = 1000;
    level._id_3D51["remote_tank"]._id_3C23 = "remote_tank";
    level._id_3D51["remote_tank"]._id_28A8 = "ugv_turret_mp";
    level._id_3D51["remote_tank"]._id_28FC = "remote_tank_projectile_mp";
    level._id_3D51["remote_tank"]._id_35AB = "sentry_offline";
    level._id_3D51["remote_tank"]._id_4271 = "remote_ugv_mp";
    level._id_3D51["remote_tank"]._id_2925 = "vehicle_ugv_talon_mp";
    level._id_3D51["remote_tank"]._id_2936 = "vehicle_ugv_talon_gun_mp";
    level._id_3D51["remote_tank"]._id_2938 = "vehicle_ugv_talon_obj";
    level._id_3D51["remote_tank"]._id_2939 = "vehicle_ugv_talon_obj_red";
    level._id_3D51["remote_tank"]._id_2928 = "vehicle_ugv_talon_mp";
    level._id_3D51["remote_tank"]._id_3C34 = &"KILLSTREAKS_REMOTE_TANK_PLACE";
    level._id_3D51["remote_tank"]._id_3C33 = &"KILLSTREAKS_REMOTE_TANK_CANNOT_PLACE";
    level._id_3D51["remote_tank"]._id_254C = "killstreak_remote_tank_laptop_mp";
    level._id_3D51["remote_tank"]._id_3165 = "killstreak_remote_tank_remote_mp";
    level._id_0514["remote_tank_dying"] = _func_007D( "fx/explosions/killstreak_explosion_quick" );
    level._id_0514["remote_tank_explode"] = _func_007D( "fx/explosions/bouncing_betty_explosion" );
    level._id_0514["remote_tank_spark"] = _func_007D( "fx/impacts/large_metal_painted_hit" );
    level._id_0514["remote_tank_antenna_light_mp"] = _func_007D( "fx/misc/aircraft_light_red_blink" );
    level._id_0514["remote_tank_camera_light_mp"] = _func_007D( "fx/misc/aircraft_light_wingtip_green" );
    level._id_3158 = 0.5;
}

_id_3F84( var_0, var_1 )
{
    var_2 = 1;

    if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    var_3 = _id_1EB5( var_0, "remote_tank" );

    if ( var_3 )
    {
        _id_044A::_id_26FD( "remote_tank", self._id_01A8 );
        thread _id_0454::_id_3D8C( "used_remote_tank", self );
        _id_3D1E( "remote_tank" );
    }
    else
        _id_0454::_id_12B3();

    self._id_23B1 = 0;
    return var_3;
}

_id_3D1E( var_0 )
{
    var_1 = _id_0454::_id_1D18( level._id_3D51[var_0]._id_3C23 );
    _id_04B6::_id_3D1D( var_1 );
    self _meth_80F1( level._id_3D51[var_0]._id_254C );
    self _meth_80F1( level._id_3D51[var_0]._id_3165 );
}

_id_31EC()
{
    if ( _id_0454::_id_0536( "specialty_explosivebullets" ) )
    {
        self._id_3260 = "specialty_explosivebullets";
        _id_0454::_id_057A( "specialty_explosivebullets" );
    }
}

_id_3261()
{
    if ( _func_0012( self._id_3260 ) )
    {
        _id_0454::_id_1EA8( self._id_3260, 0 );
        self._id_3260 = undefined;
    }
}

_id_434E()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait 0.05;
    _id_3261();
}

_id_31FF()
{
    var_0 = self _meth_8140();
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = _func_0070( var_2, "_" );

        if ( var_3[0] == "alt" )
        {
            self._id_3266[var_2] = self _meth_812E( var_2 );
            self._id_3268[var_2] = self _meth_812F( var_2 );
            continue;
        }

        self._id_3266[var_2] = self _meth_812E( var_2 );
        self._id_3268[var_2] = self _meth_812F( var_2 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    self._id_4494 = [];
    var_5 = var_0;

    for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
    {
        var_2 = var_5[var_6];
        var_3 = _func_0070( var_2, "_" );
        self._id_4494[self._id_4494.size] = var_2;

        if ( var_3[0] == "alt" )
            continue;

        self _meth_80F1( var_2 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_3267()
{
    if ( !_func_0012( self._id_3266 ) || !_func_0012( self._id_3268 ) || !_func_0012( self._id_4494 ) )
        return;

    var_0 = [];
    var_1 = self._id_4494;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = _func_0070( var_2, "_" );

        if ( var_3[0] == "alt" )
        {
            var_0[var_0.size] = var_2;
            continue;
        }

        _id_0454::_id_0532( var_2 );

        if ( _func_0012( self._id_3266[var_2] ) )
            self _meth_812C( var_2, self._id_3266[var_2] );

        if ( _func_0012( self._id_3268[var_2] ) )
            self _meth_812D( var_2, self._id_3268[var_2] );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_5 = var_0;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];

        if ( _func_0012( self._id_3266[var_6] ) )
            self _meth_812C( var_6, self._id_3266[var_6] );

        if ( _func_0012( self._id_3268[var_6] ) )
            self _meth_812D( var_6, self._id_3268[var_6] );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    self._id_3266 = undefined;
    self._id_3268 = undefined;
}

_id_434F()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait 0.05;
    _id_3267();
}

_id_1EB5( var_0, var_1 )
{
    var_2 = _id_1134( var_1, self );
    var_2._id_266D = var_0;
    _id_31EC();
    _id_31FF();
    var_3 = _id_3692( var_2, 1 );
    thread _id_3261();
    thread _id_3267();

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    return var_3;
}

_id_1134( var_0, var_1 )
{
    var_2 = _func_000D( "misc_turret", var_1._id_01A8 + ( 0, 0, 25 ), level._id_3D51[var_0]._id_28A8 );
    var_2._id_002F = var_1._id_002F;
    var_2._id_3D55 = var_0;
    var_2._id_01AB = var_1;
    var_2 _meth_802C( level._id_3D51[var_0]._id_2925 );
    var_2 _meth_805D();
    var_2 _meth_8068( 1 );
    var_2 _meth_82FB( "sentry_offline" );
    var_2 _meth_803C();
    var_2 _meth_804E( var_1 );
    return var_2;
}

_id_3692( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 thread _id_3D3C( self );
    _id_0362::_id_0511();
    self _meth_8150( "place_tank", "+attack" );
    self _meth_8150( "place_tank", "+attack_akimbo_accessible" );
    self _meth_8150( "cancel_tank", "+actionslot 4" );

    if ( !level._id_0FEF )
    {
        self _meth_8150( "cancel_tank", "+actionslot 5" );
        self _meth_8150( "cancel_tank", "+actionslot 6" );
        self _meth_8150( "cancel_tank", "+actionslot 7" );
    }

    for (;;)
    {
        var_2 = _id_0362::_id_4364( "place_tank", "cancel_tank", "force_cancel_placement" );

        if ( var_2 == "cancel_tank" || var_2 == "force_cancel_placement" )
        {
            if ( !var_1 && var_2 == "cancel_tank" )
                continue;

            if ( level._id_0FEF )
            {
                var_3 = _id_0454::_id_1D18( level._id_3D51[var_0._id_3D55]._id_3C23 );

                if ( _func_0012( self._id_252C ) && var_3 == _id_0454::_id_1D18( self._id_01BC["killstreaks"][self._id_252C]._id_3C23 ) && !self _meth_8142().size )
                {
                    _id_0454::_id_0532( var_3, 0 );
                    _id_0454::_id_0563( 4, "weapon", var_3 );
                }
            }

            var_0 _id_3D3B();
            _id_0362::_id_0518();
            return 0;
        }

        if ( !var_0._id_0DBC )
            continue;

        var_0 thread _id_3D3E();
        _id_0362::_id_0518();
        return 1;
    }
}

_id_3D3C( var_0 )
{
    self _meth_802C( level._id_3D51[self._id_3D55]._id_2938 );
    self _meth_804F( var_0 );
    self _meth_803A( 0 );
    self _meth_8177( 0 );
    self._id_0E20 = var_0;
    var_0._id_23B1 = 1;
    var_0 thread _id_4115( self );
    thread _id_3D35( var_0 );
    thread _id_3D36( var_0 );
    thread _id_3D37();
    self notify( "carried" );
}

_id_4115( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "placed" );
    var_0 endon( "death" );
    var_0._id_0DBC = 1;
    var_1 = -1;

    for (;;)
    {
        var_2 = self _meth_8146( 25.0, 25.0, 50.0, 40.0, 80.0, 0.7 );
        var_0._id_01A8 = var_2["origin"];
        var_0._id_002F = var_2["angles"];
        var_0._id_0DBC = self _meth_810A() && var_2["result"] && _func_0047( var_2["origin"][2] - self._id_01A8[2] ) < 20;

        if ( var_0._id_0DBC != var_1 )
        {
            if ( var_0._id_0DBC )
            {
                var_0 _meth_802C( level._id_3D51[var_0._id_3D55]._id_2938 );

                if ( self._id_0278 != "spectator" )
                    self _meth_803F( level._id_3D51[var_0._id_3D55]._id_3C34 );
            }
            else
            {
                var_0 _meth_802C( level._id_3D51[var_0._id_3D55]._id_2939 );

                if ( self._id_0278 != "spectator" )
                    self _meth_803F( level._id_3D51[var_0._id_3D55]._id_3C33 );
            }
        }

        var_1 = var_0._id_0DBC;
        wait 0.05;
    }
}

_id_3D35( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 waittill( "death" );
    _id_3D3B();
}

_id_3D36( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 waittill( "disconnect" );
    _id_3D3B();
}

_id_3D37( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    level waittill( "game_ended" );
    _id_3D3B();
}

_id_3D3B()
{
    if ( _func_0012( self._id_0E20 ) )
        self._id_0E20 _meth_8040();

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB._id_23B1 = 0;

    self _meth_802B();
}

_id_3D3E()
{
    self endon( "death" );
    level endon( "game_ended" );
    self notify( "placed" );
    self._id_0E20 _meth_8040();
    self._id_0E20 = undefined;

    if ( !_func_0012( self._id_01AB ) )
        return 0;

    var_0 = self._id_01AB;
    var_0._id_23B1 = 0;
    var_1 = _id_1133( self );

    if ( !_func_0012( var_1 ) )
        return 0;

    var_1 _meth_82D3( "sentry_gun_plant" );
    var_1 notify( "placed" );
    var_1 thread _id_3D3A();
    self _meth_802B();
}

_id_3D2D()
{
    self endon( "death" );
    level endon( "game_ended" );

    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;
    var_0 endon( "death" );
    self waittill( "placed" );
    var_0 _id_3D1E( self._id_3D55 );
    var_0 _id_0454::_id_0532( level._id_3D51[self._id_3D55]._id_254C );
    var_0 _meth_80F8( level._id_3D51[self._id_3D55]._id_254C );
}

_id_1133( var_0 )
{
    var_1 = var_0._id_01AB;
    var_2 = var_0._id_3D55;
    var_3 = var_0._id_266D;
    var_4 = _func_00A7( level._id_3D51[var_2]._id_2925, var_2, level._id_3D51[var_2]._id_4271, var_0._id_01A8, var_0._id_002F, var_1 );

    if ( !_func_0012( var_4 ) )
        return undefined;

    var_5 = var_4 _meth_806E( "tag_turret_attach" );
    var_6 = _func_000D( "misc_turret", var_5, level._id_3D51[var_2]._id_28A8, 0 );
    var_6 _meth_800F( var_4, "tag_turret_attach", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_6 _meth_802C( level._id_3D51[var_2]._id_2936 );
    var_6._id_010C = level._id_3D51[var_2]._id_010C;
    var_6._id_01AB = var_1;
    var_6._id_002F = var_1._id_002F;
    var_6._id_3A85 = ::_id_0D8E;
    var_6._id_3D25 = var_4;
    var_6 _meth_803C();
    var_6 _meth_8064( 0 );
    var_6 _meth_8177( 0 );
    var_4._id_3A85 = ::_id_0D8E;
    var_4._id_266D = var_3;
    var_4._id_0278 = var_1._id_0278;
    var_4._id_01AB = var_1;
    var_4 _meth_8372( var_1 );
    var_4._id_28A5 = var_6;
    var_4._id_010C = level._id_3D51[var_2]._id_010C;
    var_4._id_0163 = level._id_3D51[var_2]._id_0163;
    var_4._id_008D = 0;
    var_4._id_137D = 0;
    var_4 _meth_8177( 0 );
    var_4._id_3D55 = var_2;
    var_4 _id_0362::_id_2776( var_4._id_0278 );
    var_6 _meth_8068( 1 );
    var_4 _id_3D3D();
    var_6 _meth_804E( var_1 );
    var_1._id_4189 = 0;
    var_4._id_168F = 0;
    var_4._id_1210 = 1.0;
    var_4 thread _id_3D34();
    var_4 thread _id_3D41();
    var_4 thread _id_3D2D();
    return var_4;
}

_id_3D3A()
{
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    level endon( "game_ended" );
    self _meth_803C();
    self._id_28A5 _meth_805B();
    self _meth_8092( 23, 23, 23 );

    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;
    var_1 = ( 0, 0, 20 );

    if ( level._id_3D7E )
    {
        self._id_0278 = var_0._id_0278;
        self._id_28A5._id_0278 = var_0._id_0278;
        self._id_28A5 _meth_805A( var_0._id_0278 );
        var_2 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
        {
            var_3 = var_2[var_5];

            if ( var_3 != var_0 && var_3._id_0278 == var_0._id_0278 )
            {
                var_4 = self._id_28A5 _id_0440::_id_36CD( var_3, _id_0495::_id_1E24( self._id_0278 ), var_1, 10, 10, 0, 0.05, 0, 1, 0, 1 );

                if ( _func_0012( var_4 ) )
                    var_4 _meth_82AE( self );
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    thread _id_3D32();
    thread tank_handlestopusing();
    thread _id_3D2F();
    thread _id_3D31();
    thread _id_3D33();
    thread _id_3D26();
    thread _id_3D27();
    _id_3B98();
}

_id_3B98()
{
    var_0 = self._id_01AB;
    var_0 _id_0454::_id_37A8( self._id_3D55 );

    if ( _id_0454::is_aliens() )
    {
        var_0 _meth_814A( "black_bw", 0 );
        var_0 _meth_814A( game["thermal_vision"], 1.5 );
        var_0 _meth_8031();
        var_0 _meth_8034();
        var_0 _id_0454::_id_36E4( "Minelayer", &"ALIEN_COLLECTIBLES_TANK_CONTROLS", 8 );
    }

    if ( _func_001D( "camera_thirdPerson" ) )
        var_0 _id_0454::_id_3750( 0 );

    var_0._id_325B = var_0._id_002F;
    var_0 _id_0454::_id_1A08( 1 );
    var_1 = var_0 _id_04B6::_id_22C7();

    if ( var_1 != "success" )
    {
        if ( var_1 != "disconnect" )
            var_0 _id_0454::_id_0F50();

        if ( _func_0012( var_0._id_1458 ) && var_0._id_1458 )
            var_0 _id_0362::_id_0518();

        self notify( "death" );
        return 0;
    }

    var_0 _id_0454::_id_1A08( 0 );
    self._id_28A5 _meth_8177( 1 );
    self _meth_8177( 1 );
    thread _id_3D2C();
    var_0 _meth_8096( self );
    var_0 _meth_804A( self._id_28A5 );
    var_0 thread _id_3D40( self );

    if ( _id_0454::is_aliens() )
        var_0 thread tank_dropmines( self );
    else
        var_0 thread _id_3D2A( self );

    thread _id_3D28();
    thread _id_3D38();
    var_0._id_4189 = 1;
    var_0 _id_0454::_id_0532( level._id_3D51[self._id_3D55]._id_3165 );
    var_0 _meth_80F8( level._id_3D51[self._id_3D55]._id_3165 );
    thread _id_3D30();
    self._id_28A5 thread _id_3D3F();
}

_id_3D26()
{
    self endon( "death" );

    for (;;)
    {
        _func_007F( _id_0362::_id_1CD0( "remote_tank_antenna_light_mp" ), self._id_28A5, "tag_headlight_right" );
        wait 1.0;
        _func_0080( _id_0362::_id_1CD0( "remote_tank_antenna_light_mp" ), self._id_28A5, "tag_headlight_right" );
    }
}

_id_3D27()
{
    self endon( "death" );

    for (;;)
    {
        _func_007F( _id_0362::_id_1CD0( "remote_tank_camera_light_mp" ), self._id_28A5, "tag_tail_light_right" );
        wait 2.0;
        _func_0080( _id_0362::_id_1CD0( "remote_tank_camera_light_mp" ), self._id_28A5, "tag_tail_light_right" );
    }
}

_id_3D3D()
{
    self._id_28A5 _meth_82FB( level._id_3D51[self._id_3D55]._id_35AB );

    if ( level._id_3D7E )
        _id_0440::_id_3749( "none", ( 0, 0, 0 ) );
    else if ( _func_0012( self._id_01AB ) )
        _id_0440::_id_370C( undefined, ( 0, 0, 0 ) );

    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;

    if ( _func_0012( var_0._id_4189 ) && var_0._id_4189 )
    {
        var_0 notify( "end_remote" );

        if ( _id_0454::is_aliens() )
        {
            var_0 _meth_8033();
            var_0 _meth_8035();
        }

        var_0 _meth_8097( self );
        var_0 _meth_804B( self._id_28A5 );
        var_0 _meth_80F7( var_0 _id_0362::_id_1D1D() );
        var_0 _id_0454::_id_0F50();
        var_0 _meth_8103( var_0._id_325B );

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 1 );

        if ( _id_0454::is_aliens() )
            var_0 _meth_814A( game["thermal_vision"], 0 );

        if ( _func_0012( var_0._id_1457 ) && var_0._id_1457 )
            var_0 _id_0362::_id_0517();

        var_0 _id_3D1E( level._id_3D51[self._id_3D55]._id_3C23 );
        var_0._id_4189 = 0;
        var_0 thread _id_3D2B();
    }
}

_id_3D2B()
{
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    _id_0454::_id_1A08( 1 );
    wait 0.5;
    _id_0454::_id_1A08( 0 );
}

_id_3D32()
{
    self endon( "death" );
    self._id_01AB waittill( "disconnect" );

    if ( _func_0012( self._id_28A5 ) )
        self._id_28A5 notify( "death" );

    self notify( "death" );
}

tank_handlestopusing()
{
    self endon( "death" );
    self._id_01AB waittill( "stop_using_remote" );
    self notify( "death" );
}

_id_3D2F()
{
    self endon( "death" );
    self._id_01AB _id_0362::_id_435E( "joined_team", "joined_spectators" );
    self notify( "death" );
}

_id_3D33()
{
    self endon( "death" );
    var_0 = level._id_3D51[self._id_3D55]._id_3DFD;
    _id_047D::_id_4349( var_0 );
    self notify( "death" );
}

_id_3D2C()
{
    _id_044E::_id_348D( 0 );
    self notify( "death" );
}

_id_3D31()
{
    level endon( "game_ended" );
    var_0 = self _meth_807B();
    _id_06D8( var_0 );
    self waittill( "death" );
    self _meth_82D3( "talon_destroyed" );
    _id_31E3( var_0 );
    self _meth_802C( level._id_3D51[self._id_3D55]._id_2928 );

    if ( _func_0012( self._id_01AB ) && ( self._id_01AB._id_4189 || self._id_01AB _id_0454::_id_246D() ) )
    {
        _id_3D3D();
        self._id_01AB._id_4189 = 0;
    }

    self._id_28A5 _meth_8064( 40 );
    self._id_28A5 _meth_804E( undefined );
    self _meth_82D3( "sentry_explode" );
    _func_007F( level._id_0514["remote_tank_dying"], self._id_28A5, "tag_aim" );
    wait 2.0;
    _func_007E( level._id_0514["remote_tank_explode"], self._id_01A8 );
    self._id_28A5 _meth_802B();
    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self;

    if ( _func_0012( self._id_3D25 ) )
        var_12 = self._id_3D25;

    if ( _func_0012( var_12._id_07F3 ) && var_12._id_07F3 )
        return;

    if ( !_id_0497::_id_1A3E( var_12._id_01AB, var_1 ) )
        return;

    if ( _func_0012( var_3 ) && var_3 & level._id_2170 )
        var_12._id_43DA = 1;

    var_12._id_43D8 = 1;
    var_12._id_1210 = 0.0;
    _func_0085( level._id_0514["remote_tank_spark"], var_12, "tag_player", var_12._id_01AB );

    if ( _func_0012( var_5 ) )
    {
        switch ( var_5 )
        {
            case "stealth_bomb_mp":
            case "artillery_mp":
                var_2 *= 4;
                break;
        }
    }

    if ( var_4 == "MOD_MELEE" )
        var_2 = var_12._id_0163 * 0.5;

    var_13 = var_2;

    if ( _func_00F1( var_1 ) )
    {
        var_1 _id_0471::_id_40C6( "remote_tank" );

        if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
        {
            if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                var_13 += var_2 * level._id_08D0;
        }

        if ( _func_008B( var_4 ) )
            var_13 += var_2;
    }

    if ( _func_008B( var_4 ) && ( _func_0012( var_5 ) && var_5 == "destructible_car" ) )
        var_13 = var_12._id_0163;

    if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
        var_1._id_01AB _id_0471::_id_40C6( "remote_tank" );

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
                var_12._id_254D = 1;
                var_13 = var_12._id_0163 + 1;
                break;
            case "stealth_bomb_mp":
            case "artillery_mp":
                var_12._id_254D = 0;
                var_13 = var_12._id_0163 * 0.5;
                break;
            case "bomb_site_mp":
                var_12._id_254D = 0;
                var_13 = var_12._id_0163 + 1;
                break;
            case "emp_grenade_mp":
                var_13 = 0;
                var_12 thread _id_3D29();
                break;
            case "ims_projectile_mp":
                var_12._id_254D = 1;
                var_13 = var_12._id_0163 * 0.5;
                break;
        }

        _id_04B6::_id_252B( var_1, var_5, self );
    }

    var_12._id_008D += var_13;
    var_12 _meth_82D3( "talon_damaged" );

    if ( var_12._id_008D >= var_12._id_0163 )
    {
        if ( _func_00F1( var_1 ) && ( !_func_0012( var_12._id_01AB ) || var_1 != var_12._id_01AB ) )
        {
            var_12._id_07F3 = 1;
            var_1 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_remote_tank", var_1 );
            var_1 thread _id_048D::_id_1EAD( "kill", 300, var_5, var_4 );
            var_1 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_REMOTE_TANK" );
            thread _id_0485::_id_4273( var_12._id_01AB, var_12, undefined, var_1, var_2, var_4, var_5 );
        }

        var_12 notify( "death" );
    }
}

_id_3D29()
{
    self notify( "tank_EMPGrenaded" );
    self endon( "tank_EMPGrenaded" );
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    level endon( "game_ended" );
    self._id_168F = 1;
    self._id_28A5 _meth_8066();
    wait 3.5;
    self._id_168F = 0;
    self._id_28A5 _meth_8067();
}

_id_3D34()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 0;

    for (;;)
    {
        if ( !self._id_168F )
        {
            if ( self._id_1210 < 1.0 )
            {
                self._id_1210 += 0.1;
                var_0 = 1;
            }
            else if ( var_0 )
            {
                self._id_1210 = 1.0;
                var_0 = 0;
            }
        }

        wait 0.1;
    }
}

_id_3D41()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 0.1;
    var_1 = 1;
    var_2 = 1;

    for (;;)
    {
        if ( var_2 )
        {
            if ( self._id_008D > 0 )
            {
                var_2 = 0;
                var_1++;
            }
        }
        else if ( self._id_008D >= self._id_0163 * ( var_0 * var_1 ) )
            var_1++;

        wait 0.05;
    }
}

_id_3D30()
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

_id_3D3F()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( _func_0012( self._id_3A85 ) && _func_0012( self._id_3D25 ) && ( !_func_008B( var_4 ) || _func_0012( var_9 ) && _func_008B( var_4 ) && ( var_9 == "stealth_bomb_mp" || var_9 == "artillery_mp" ) ) )
            self._id_3D25 [[ self._id_3A85 ]]( undefined, var_1, var_0, var_8, var_4, var_9, var_3, var_2, undefined, undefined, var_5, var_7 );
    }
}

_id_3D40( var_0 )
{
    self endon( "disconnect" );
    self endon( "end_remote" );
    var_0 endon( "death" );
    var_1 = 50;
    var_2 = var_1;
    var_3 = _func_0092( level._id_3D51[var_0._id_3D55]._id_28A8 );

    for (;;)
    {
        if ( var_0._id_28A5 _meth_8098() )
        {
            var_2--;

            if ( var_2 <= 0 )
            {
                var_0._id_28A5 _meth_8066();
                wait 2.5;
                var_0 _meth_82D3( "talon_reload" );
                self _meth_812A( "talon_reload_plr" );
                var_2 = var_1;
                var_0._id_28A5 _meth_8067();
            }
        }

        wait( var_3 );
    }
}

_id_3D2A( var_0 )
{
    self endon( "disconnect" );
    self endon( "end_remote" );
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_1 = 0;

    for (;;)
    {
        if ( self _meth_80E9() && !var_0._id_168F )
        {
            var_2 = var_0._id_28A5._id_01A8;
            var_3 = var_0._id_28A5._id_002F;

            switch ( var_1 )
            {
                case 0:
                    var_2 = var_0._id_28A5 _meth_806E( "tag_missile1" );
                    var_3 = var_0._id_28A5 _meth_806F( "tag_player" );
                    break;
                case 1:
                    var_2 = var_0._id_28A5 _meth_806E( "tag_missile2" );
                    var_3 = var_0._id_28A5 _meth_806F( "tag_player" );
                    break;
            }

            var_0 _meth_82D3( "talon_missile_fire" );
            self _meth_812A( "talon_missile_fire_plr" );
            var_4 = var_2 + _func_0066( var_3 ) * 100;
            var_5 = _func_00C1( level._id_3D51[var_0._id_3D55]._id_28FC, var_2, var_4, self );
            var_1 = ( var_1 + 1 ) % 2;
            wait 5.0;
            var_0 _meth_82D3( "talon_rocket_reload" );
            self _meth_812A( "talon_rocket_reload_plr" );
            continue;
        }

        wait 0.05;
    }
}

tank_dropmines( var_0 )
{
    self endon( "disconnect" );
    self endon( "end_remote" );
    level endon( "game_ended" );
    var_0 endon( "death" );

    for (;;)
    {
        if ( self _meth_80EA() )
        {
            var_1 = _func_0030( var_0._id_01A8 + ( 0, 0, 4 ), var_0._id_01A8 - ( 0, 0, 4 ), 0, var_0 );
            var_2 = _func_005F( var_1["normal"] );
            var_3 = _func_0060( var_2 );
            var_3 += ( 90, 0, 0 );
            var_4 = _id_0497::_id_3A6A( var_0._id_01A8, self, "equipment", var_3 );
            var_0 _meth_82D3( "item_blast_shield_on" );
            wait 8.0;
            continue;
        }

        wait 0.05;
    }
}

_id_3D28()
{
    self endon( "death" );
    self._id_01AB endon( "end_remote" );

    for (;;)
    {
        _func_008F( 0.1, 0.25, self._id_28A5 _meth_806E( "tag_player" ), 50 );
        wait 0.25;
    }
}

_id_06D8( var_0 )
{
    level._id_4023[var_0] = self;
}

_id_31E3( var_0 )
{
    level._id_4023[var_0] = undefined;
}

_id_3D38()
{
    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_0 endon( "end_remote" );
    self endon( "death" );

    for (;;)
    {
        var_1 = 0;

        while ( var_0 _meth_8105() )
        {
            var_1 += 0.05;

            if ( var_1 > 0.75 )
            {
                self notify( "death" );
                return;
            }

            wait 0.05;
        }

        wait 0.05;
    }
}
