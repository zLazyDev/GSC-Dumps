
_id_21FD()
{
    level._id_3FFE = [];
    level._id_3FFE["mg_turret"] = "remote_mg_turret";
    level._id_252A["remote_mg_turret"] = ::_id_3F82;
    level._id_3FFB = [];
    level._id_3FFB["mg_turret"] = _func_00E3();
    level._id_3FFB["mg_turret"]._id_35AC = "manual";
    level._id_3FFB["mg_turret"]._id_35AB = "sentry_offline";
    level._id_3FFB["mg_turret"]._id_3DFD = 60.0;
    level._id_3FFB["mg_turret"]._id_010C = 999999;
    level._id_3FFB["mg_turret"]._id_0163 = 1000;
    level._id_3FFB["mg_turret"]._id_3C23 = "remote_mg_turret";
    level._id_3FFB["mg_turret"]._id_02EC = "remote_turret_mp";
    level._id_3FFB["mg_turret"]._id_2925 = "mp_remote_turret";
    level._id_3FFB["mg_turret"]._id_2938 = "mp_remote_turret_placement";
    level._id_3FFB["mg_turret"]._id_2939 = "mp_remote_turret_placement_failed";
    level._id_3FFB["mg_turret"]._id_2928 = "mp_remote_turret";
    level._id_3FFB["mg_turret"]._id_3D94 = "used_remote_mg_turret";
    level._id_3FFB["mg_turret"]._id_20F7 = &"KILLSTREAKS_ENTER_REMOTE_TURRET";
    level._id_3FFB["mg_turret"]._id_20F8 = &"KILLSTREAKS_EARLY_EXIT";
    level._id_3FFB["mg_turret"]._id_20FC = &"KILLSTREAKS_DOUBLE_TAP_TO_CARRY";
    level._id_3FFB["mg_turret"]._id_2DB3 = &"KILLSTREAKS_TURRET_PLACE";
    level._id_3FFB["mg_turret"]._id_0DEB = &"KILLSTREAKS_TURRET_CANNOT_PLACE";
    level._id_3FFB["mg_turret"]._id_42DB = "remote_sentry_destroyed";
    level._id_3FFB["mg_turret"]._id_254C = "killstreak_remote_turret_laptop_mp";
    level._id_3FFB["mg_turret"]._id_3165 = "killstreak_remote_turret_remote_mp";
    level._id_0514["sentry_explode_mp"] = _func_007D( "fx/explosions/sentry_gun_explosion" );
    level._id_0514["sentry_smoke_mp"] = _func_007D( "fx/smoke/car_damage_blacksmoke" );
    level._id_0514["antenna_light_mp"] = _func_007D( "fx/lights/light_detonator_blink" );
}

_id_3F82( var_0, var_1 )
{
    var_2 = _id_3F85( var_0, "mg_turret" );

    if ( var_2 )
        _id_044A::_id_26FD( level._id_3FFB["mg_turret"]._id_3C23, self._id_01A8 );

    self._id_23B1 = 0;
    return var_2;
}

_id_3D1E( var_0 )
{
    self _meth_80F1( level._id_3FFB[var_0]._id_254C );
    self _meth_80F1( level._id_3FFB[var_0]._id_3165 );
}

_id_3F85( var_0, var_1 )
{
    if ( _id_0454::_id_246D() )
        return 0;

    var_2 = _id_113B( var_1, self );
    _id_31EC();
    _id_3693( var_2, 1 );
    thread _id_3261();

    if ( _func_0012( var_2 ) )
        return 1;
    else
        return 0;
}

_id_3693( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 _id_3FDF( self );
    _id_0362::_id_0511();
    self _meth_8150( "place_turret", "+attack" );
    self _meth_8150( "place_turret", "+attack_akimbo_accessible" );
    self _meth_8150( "cancel_turret", "+actionslot 4" );

    if ( !level._id_0FEF )
    {
        self _meth_8150( "cancel_turret", "+actionslot 5" );
        self _meth_8150( "cancel_turret", "+actionslot 6" );
        self _meth_8150( "cancel_turret", "+actionslot 7" );
    }

    for (;;)
    {
        var_2 = _id_0362::_id_4364( "place_turret", "cancel_turret", "force_cancel_placement" );

        if ( var_2 == "cancel_turret" || var_2 == "force_cancel_placement" )
        {
            if ( var_2 == "cancel_turret" && !var_1 )
                continue;

            if ( level._id_0FEF )
            {
                var_3 = _id_0454::_id_1D18( level._id_3FFB[var_0._id_3FFE]._id_3C23 );

                if ( _func_0012( self._id_252C ) && var_3 == _id_0454::_id_1D18( self._id_01BC["killstreaks"][self._id_252C]._id_3C23 ) && !self _meth_8142().size )
                {
                    _id_0454::_id_0532( var_3, 0 );
                    _id_0454::_id_0563( 4, "weapon", var_3 );
                }
            }

            var_0 _id_3FDE();
            _id_0362::_id_0518();
            return 0;
        }

        if ( !var_0._id_0DBC )
            continue;

        var_0 _id_3FE1();
        _id_0362::_id_0518();
        return 1;
    }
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
    var_0 = self._id_4481;

    for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
    {
        var_1 = var_0[var_3];
        var_2 = _func_0070( var_1, "_" );

        if ( var_2[0] == "alt" )
        {
            self._id_3266[var_1] = self _meth_812E( var_1 );
            self._id_3268[var_1] = self _meth_812F( var_1 );
            continue;
        }

        self._id_3266[var_1] = self _meth_812E( var_1 );
        self._id_3268[var_1] = self _meth_812F( var_1 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    self._id_4494 = [];
    var_4 = self._id_4481;

    for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
    {
        var_1 = var_4[var_5];
        var_2 = _func_0070( var_1, "_" );

        if ( var_2[0] == "alt" )
            continue;

        self._id_4494[self._id_4494.size] = var_1;
        self _meth_80F1( var_1 );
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

_id_3FE1()
{
    self _meth_802C( level._id_3FFB[self._id_3FFE]._id_2925 );
    self _meth_804F( undefined );
    self _meth_8177( 1 );
    self._id_0E20 _meth_8040();
    self._id_0E20 = undefined;

    if ( _func_0012( self._id_01AB ) )
    {
        self._id_01AB._id_23B1 = 0;
        _id_0362::_id_2776( self._id_01AB._id_0278 );
    }

    self _meth_82D3( "sentry_gun_plant" );
    thread _id_3FDD();
    self notify( "placed" );
}

_id_3FDE()
{
    self._id_0E20 _meth_8040();

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB._id_23B1 = 0;

    self _meth_802B();
}

_id_3FDF( var_0 )
{
    self _meth_802C( level._id_3FFB[self._id_3FFE]._id_2938 );
    self _meth_8177( 0 );
    self _meth_804F( var_0 );
    self _meth_803A( 0 );
    self._id_0E20 = var_0;
    var_0._id_23B1 = 1;
    var_0 thread _id_4124( self );
    thread _id_3FD7( var_0 );
    thread _id_3FD8( var_0 );
    thread _id_3FD6( var_0 );
    thread _id_3FD9();
    self _meth_8064( -89.0 );
    _id_3FE0();
    self notify( "carried" );
}

_id_4124( var_0 )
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
        var_2 = self _meth_8145();
        var_0._id_01A8 = var_2["origin"];
        var_0._id_002F = var_2["angles"];
        var_0._id_0DBC = self _meth_810A() && var_2["result"] && _func_0047( var_0._id_01A8[2] - self._id_01A8[2] ) < 10;

        if ( var_0._id_0DBC != var_1 )
        {
            if ( var_0._id_0DBC )
            {
                var_0 _meth_802C( level._id_3FFB[var_0._id_3FFE]._id_2938 );
                self _meth_803F( level._id_3FFB[var_0._id_3FFE]._id_2DB3 );
            }
            else
            {
                var_0 _meth_802C( level._id_3FFB[var_0._id_3FFE]._id_2939 );
                self _meth_803F( level._id_3FFB[var_0._id_3FFE]._id_0DEB );
            }
        }

        var_1 = var_0._id_0DBC;
        wait 0.05;
    }
}

_id_3FD7( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 waittill( "death" );

    if ( self._id_0DBC )
        _id_3FE1();
    else
        self _meth_802B();
}

_id_3FD8( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 waittill( "disconnect" );
    self _meth_802B();
}

_id_3FD6( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 _id_0362::_id_435E( "joined_team", "joined_spectators" );
    self _meth_802B();
}

_id_3FD9( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    level waittill( "game_ended" );
    self _meth_802B();
}

_id_113B( var_0, var_1 )
{
    var_2 = _func_000D( "misc_turret", var_1._id_01A8, level._id_3FFB[var_0]._id_02EC );
    var_2._id_002F = var_1._id_002F;
    var_2 _meth_802C( level._id_3FFB[var_0]._id_2925 );
    var_2._id_01AB = var_1;
    var_2._id_010C = level._id_3FFB[var_0]._id_010C;
    var_2._id_0163 = level._id_3FFB[var_0]._id_0163;
    var_2._id_008D = 0;
    var_2._id_3FFE = var_0;
    var_2._id_3C4E = 0;
    var_2._id_3C50 = 5.0;
    var_2 _meth_8068( 1 );
    var_2 _id_3FE0();
    var_2 _meth_804E( var_1 );
    var_2 _meth_8050( 1, var_0 );
    var_2 _meth_8064( -89.0 );
    var_2 thread _id_3FCB();
    var_2._id_1210 = 1.0;
    var_2 thread _id_3FD0();
    var_2 thread _id_3FEC();
    return var_2;
}

_id_3FDD()
{
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    self _meth_8064( 0.0 );
    self _meth_803C();
    self _meth_805B();

    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;

    if ( _func_0012( var_0._id_316E ) )
    {
        var_1 = var_0._id_316E;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            var_2 notify( "death" );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_0._id_316E = [];
    var_0._id_316E[0] = self;
    var_0._id_418A = 0;
    var_0._id_2D8E = 0;
    var_0._id_1762 = 1;

    if ( _func_00E5( var_0 ) )
        var_0 _id_0454::_id_36E4( "pickup_remote_turret", level._id_3FFB[self._id_3FFE]._id_20FC, undefined, undefined, undefined, undefined, undefined, undefined, 1 );

    var_0 thread _id_442E( self );

    if ( level._id_3D7E )
    {
        self._id_0278 = var_0._id_0278;
        self _meth_805A( var_0._id_0278 );
        _id_0440::_id_3749( self._id_0278, ( 0, 0, 65 ) );
    }
    else
        _id_0440::_id_370C( self._id_01AB, ( 0, 0, 65 ) );

    self._id_2CE0 = _func_002D( "trigger_radius", self._id_01A8 + ( 0, 0, 1 ), 0, 32, 64 );
    var_0 thread _id_3FCC( self );
    thread _id_4409();
    thread _id_3FCA();
    thread _id_3FC9();
    thread _id_3FE8();
    thread _id_3FBF();
}

_id_3B97()
{
    var_0 = self._id_01AB;
    var_0 _id_0454::_id_37A8( self._id_3FFE );
    var_0 _id_0454::_id_1A08( 1 );
    var_1 = var_0 _id_04B6::_id_22C7();

    if ( var_1 != "success" )
    {
        if ( var_1 != "disconnect" )
            var_0 _id_0454::_id_0F50();

        return 0;
    }

    var_0 _id_0454::_id_0532( level._id_3FFB[self._id_3FFE]._id_3165 );
    var_0 _meth_80F8( level._id_3FFB[self._id_3FFE]._id_3165 );
    var_0 _id_0454::_id_1A08( 0 );
    var_0 thread _id_4352( 1.0, self );

    if ( _func_0012( level._id_2146["thermal_mode"] ) )
        level._id_2146["thermal_mode"] _meth_82AB( "" );

    if ( _func_001D( "camera_thirdPerson" ) )
        var_0 _id_0454::_id_3750( 0 );

    var_0 _meth_8016( self, "tag_player", 0, 180, 180, 50, 25, 0 );
    var_0 _meth_801B( 0 );
    var_0 _meth_801C( 1 );
    var_0 _meth_804A( self );
    var_0 _id_0454::_id_0F41( "enter_remote_turret" );
    var_0 _id_0454::_id_0F41( "pickup_remote_turret" );
    var_0 _id_0454::_id_36E4( "early_exit", level._id_3FFB[self._id_3FFE]._id_20F8, undefined, undefined, undefined, undefined, undefined, undefined, 1 );
}

_id_4352( var_0, var_1 )
{
    self endon( "disconnect" );
    var_1 endon( "death" );
    wait( var_0 );
    self _meth_814A( game["thermal_vision"], 1.5 );
    self _meth_8031();
    self _meth_8034();
}

_id_3C17()
{
    var_0 = self._id_01AB;

    if ( var_0 _id_0454::_id_246D() )
    {
        var_0 _meth_8033();
        var_0 _meth_8035();
        var_0 _meth_804B( self );
        var_0 _meth_8011();
        var_0 _meth_80F7( var_0 _id_0362::_id_1D1D() );
        var_0 _id_0454::_id_0F50();

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 1 );

        var_0 _meth_814A( game["thermal_vision"], 0 );
        var_1 = _id_0454::_id_1D18( level._id_3FFB[self._id_3FFE]._id_3C23 );
        var_0 _id_04B6::_id_3D1D( var_1 );
    }

    if ( self._id_3C4E )
        var_0 _meth_8072();

    var_0 _id_0454::_id_0F41( "early_exit" );

    if ( !_func_0012( var_0._id_418B ) || !var_0._id_418B )
        var_0 _id_0454::_id_36E4( "enter_remote_turret", level._id_3FFB[self._id_3FFE]._id_20F7, undefined, undefined, undefined, 1, 0.25, 1.5, 1 );

    self notify( "exit" );
}

_id_442E( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "death" );
    self._id_418B = 0;

    for (;;)
    {
        if ( _func_00E5( self ) )
            self waittill( "death" );

        _id_0454::_id_0F41( "enter_remote_turret" );
        _id_0454::_id_0F41( "pickup_remote_turret" );

        if ( self._id_418A )
            self._id_418B = 1;
        else
            self._id_418B = 0;

        self waittill( "spawned_player" );

        if ( !self._id_418B )
        {
            _id_0454::_id_36E4( "enter_remote_turret", level._id_3FFB[var_0._id_3FFE]._id_20F7, undefined, undefined, undefined, 1, 0.25, 1.5, 1 );
            continue;
        }

        var_0 notify( "death" );
    }
}

_id_4409()
{
    self endon( "death" );
    self endon( "carried" );
    level endon( "game_ended" );
    var_0 = self._id_01AB;

    for (;;)
    {
        var_1 = var_0 _meth_80F3();

        if ( _id_0454::_id_2401( var_1 ) && var_1 != level._id_3FFB[self._id_3FFE]._id_02EC && var_1 != level._id_3FFB[self._id_3FFE]._id_254C && var_1 != level._id_3FFB[self._id_3FFE]._id_3165 && var_1 != "none" && ( !var_0 _id_0454::_id_23F6() || var_0 _id_0454::_id_246D() ) )
        {
            if ( !_func_0012( var_0._id_1762 ) || !var_0._id_1762 )
            {
                var_0._id_1762 = 1;
                var_0 _id_0454::_id_0F41( "enter_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( var_0 _meth_8024( self._id_2CE0 ) )
        {
            if ( !_func_0012( var_0._id_1762 ) || !var_0._id_1762 )
            {
                var_0._id_1762 = 1;
                var_0 _id_0454::_id_0F41( "enter_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( _func_0012( var_0._id_168F ) && var_0._id_168F )
        {
            if ( !_func_0012( var_0._id_1762 ) || !var_0._id_1762 )
            {
                var_0._id_1762 = 1;
                var_0 _id_0454::_id_0F41( "enter_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( var_0 _meth_8012() && !var_0._id_418A )
        {
            if ( !_func_0012( var_0._id_1762 ) || !var_0._id_1762 )
            {
                var_0._id_1762 = 1;
                var_0 _id_0454::_id_0F41( "enter_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( _func_0012( var_0._id_1762 ) && var_0._id_1762 && var_1 != "none" )
        {
            var_0 _id_0454::_id_36E4( "enter_remote_turret", level._id_3FFB[self._id_3FFE]._id_20F7, undefined, undefined, undefined, 1, 0.25, 1.5, 1 );
            var_0._id_1762 = 0;
        }

        var_2 = 0;

        while ( var_0 _meth_8105() && !var_0 _meth_80E9() && !_func_0012( var_0._id_3DE8 ) && !var_0 _meth_80EA() && !var_0 _meth_810B() && var_0 _meth_810A() && !var_0 _meth_8024( self._id_2CE0 ) && ( !_func_0012( var_0._id_168F ) || !var_0._id_168F ) )
        {
            if ( _func_0012( var_0._id_23B1 ) && var_0._id_23B1 )
                break;

            if ( _func_0012( var_0._id_23B0 ) && var_0._id_23B0 )
                break;

            if ( !_func_00E5( var_0 ) )
                break;

            if ( !var_0._id_418A && var_0 _id_0454::_id_246D() )
                break;

            if ( var_0 _meth_8012() && !var_0._id_418A )
                break;

            var_2 += 0.05;

            if ( var_2 > 0.75 )
            {
                var_0._id_418A = !var_0._id_418A;

                if ( var_0._id_418A )
                {
                    var_0 _id_31FF();
                    var_0 _id_3D1E( self._id_3FFE );
                    var_0 _id_0454::_id_0532( level._id_3FFB[self._id_3FFE]._id_254C );
                    var_0 _meth_80F8( level._id_3FFB[self._id_3FFE]._id_254C );
                    _id_3B97();
                    var_0 _id_3267();
                }
                else
                {
                    var_0 _id_3D1E( self._id_3FFE );
                    _id_3C17();
                }

                wait 2.0;
                break;
            }

            wait 0.05;
        }

        wait 0.05;
    }
}

_id_3FCC( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "death" );

    if ( !_func_0012( var_0._id_2CE0 ) )
        return;

    if ( _func_0012( self._id_01BC["isBot"] ) && self._id_01BC["isBot"] )
        return;

    var_1 = 0;

    for (;;)
    {
        var_2 = self _meth_80F3();

        if ( _id_0454::_id_2401( var_2 ) && var_2 != "killstreak_remote_turret_mp" && var_2 != level._id_3FFB[var_0._id_3FFE]._id_02EC && var_2 != level._id_3FFB[var_0._id_3FFE]._id_254C && var_2 != level._id_3FFB[var_0._id_3FFE]._id_3165 && var_2 != "none" && ( !_id_0454::_id_23F6() || _id_0454::_id_246D() ) )
        {
            if ( !_func_0012( self._id_2D8E ) || !self._id_2D8E )
            {
                self._id_2D8E = 1;
                _id_0454::_id_0F41( "pickup_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( !self _meth_8024( var_0._id_2CE0 ) )
        {
            if ( !_func_0012( self._id_2D8E ) || !self._id_2D8E )
            {
                self._id_2D8E = 1;
                _id_0454::_id_0F41( "pickup_remote_turret" );
            }

            wait 0.05;
            continue;
        }

        if ( _id_0454::_id_2430( self ) && self _meth_8024( var_0._id_2CE0 ) && !_func_0012( var_0._id_0E20 ) && self _meth_810A() )
        {
            if ( _func_0012( self._id_2D8E ) && self._id_2D8E && var_2 != "none" )
            {
                _id_0454::_id_36E4( "pickup_remote_turret", level._id_3FFB[var_0._id_3FFE]._id_20FC, undefined, undefined, undefined, undefined, undefined, undefined, 1 );
                self._id_2D8E = 0;
            }

            if ( self _meth_8105() )
            {
                if ( _func_0012( self._id_418A ) && self._id_418A )
                    continue;

                var_1 = 0;

                while ( self _meth_8105() )
                {
                    var_1 += 0.05;
                    wait 0.05;
                }

                if ( var_1 >= 0.5 )
                    continue;

                var_1 = 0;

                while ( !self _meth_8105() && var_1 < 0.5 )
                {
                    var_1 += 0.05;
                    wait 0.05;
                }

                if ( var_1 >= 0.5 )
                    continue;

                if ( !_id_0454::_id_2430( self ) )
                    continue;

                if ( _func_0012( self._id_418A ) && self._id_418A )
                    continue;

                var_0 _meth_82FB( level._id_3FFB[var_0._id_3FFE]._id_35AB );
                thread _id_3693( var_0, 0 );
                var_0._id_2CE0 _meth_802B();
                self._id_316E = undefined;
                _id_0454::_id_0F41( "pickup_remote_turret" );
                return;
            }
        }

        wait 0.05;
    }
}

_id_3FBF()
{
    self endon( "death" );
    self endon( "carried" );

    for (;;)
    {
        _func_007F( _id_0362::_id_1CD0( "antenna_light_mp" ), self, "tag_fx" );
        wait 1.0;
        _func_0080( _id_0362::_id_1CD0( "antenna_light_mp" ), self, "tag_fx" );
    }
}

_id_3FE0()
{
    self _meth_82FB( level._id_3FFB[self._id_3FFE]._id_35AB );

    if ( level._id_3D7E )
        _id_0440::_id_3749( "none", ( 0, 0, 0 ) );
    else if ( _func_0012( self._id_01AB ) )
        _id_0440::_id_370C( undefined, ( 0, 0, 0 ) );

    if ( !_func_0012( self._id_01AB ) )
        return;

    var_0 = self._id_01AB;

    if ( _func_0012( var_0._id_418A ) && var_0._id_418A )
    {
        var_0 _meth_8033();
        var_0 _meth_8035();
        var_0 _meth_804B( self );
        var_0 _meth_8011();
        var_0 _meth_80F7( var_0 _id_0362::_id_1D1D() );
        var_0 _id_0454::_id_0F50();

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 1 );

        var_0 _id_04B6::_id_0F48();
        var_0 _meth_814A( game["thermal_vision"], 0 );

        if ( _func_0012( var_0._id_1457 ) && var_0._id_1457 )
            var_0 _id_0362::_id_0517();

        var_0 _id_3D1E( self._id_3FFE );
    }
}

_id_3FCB()
{
    self endon( "death" );
    level endon( "game_ended" );
    self notify( "turret_handleOwner" );
    self endon( "turret_handleOwner" );
    self._id_01AB _id_0362::_id_435E( "disconnect", "joined_team", "joined_spectators" );
    self notify( "death" );
}

_id_3FE8()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = level._id_3FFB[self._id_3FFE]._id_3DFD;

    while ( var_0 )
    {
        wait 1.0;
        _id_047D::_id_43A9();

        if ( !_func_0012( self._id_0E20 ) )
            var_0 = _func_0049( 0, var_0 - 1.0 );
    }

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB thread _id_0454::_id_262D( "sentry_gone" );

    self notify( "death" );
}

_id_3FCA()
{
    self endon( "carried" );
    var_0 = self _meth_807B();
    _id_04A0::_id_06D7( var_0 );
    self waittill( "death" );
    _id_04A0::_id_31E2( var_0 );

    if ( !_func_0012( self ) )
        return;

    self _meth_802C( level._id_3FFB[self._id_3FFE]._id_2928 );
    _id_3FE0();
    self _meth_8064( 40 );
    self _meth_804E( undefined );
    self _meth_8050( 0 );

    if ( _func_0012( self._id_2CE0 ) )
        self._id_2CE0 _meth_802B();

    var_1 = self._id_01AB;

    if ( _func_0012( var_1 ) )
    {
        var_1._id_418A = 0;
        var_1 _id_0454::_id_0F41( "enter_remote_turret" );
        var_1 _id_0454::_id_0F41( "early_exit" );
        var_1 _id_0454::_id_0F41( "pickup_remote_turret" );
        var_1 _id_3261();
        var_1 _id_3267();

        if ( var_1 _meth_80F3() == "none" )
            var_1 _meth_80F7( var_1 _id_0362::_id_1D1D() );

        if ( self._id_3C4E )
            var_1 _meth_8072();
    }

    self _meth_82D3( "sentry_explode" );
    _func_007F( _id_0362::_id_1CD0( "sentry_explode_mp" ), self, "tag_aim" );
    wait 1.5;
    self _meth_82D3( "sentry_explode_smoke" );

    for ( var_2 = 8; var_2 > 0; var_2 -= 0.4 )
    {
        _func_007F( _id_0362::_id_1CD0( "sentry_smoke_mp" ), self, "tag_aim" );
        wait 0.4;
    }

    self notify( "deleting" );

    if ( _func_0012( self._id_3D5E ) )
        self._id_3D5E _meth_802B();

    self _meth_802B();
}

_id_3FC9()
{
    self endon( "death" );
    self endon( "carried" );
    self _meth_8177( 1 );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
            continue;

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "concussion_grenade_mp":
                case "flash_grenade_mp":
                    if ( var_4 == "MOD_GRENADE_SPLASH" && self._id_01AB._id_418A )
                    {
                        self._id_3C4E = 1;
                        thread _id_3FE5();
                    }
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                    continue;
            }
        }

        if ( !_func_0012( self ) )
            return;

        if ( var_4 == "MOD_MELEE" )
            self._id_008D += self._id_0163;

        if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        self._id_1210 = 0.0;
        var_10 = var_0;

        if ( _func_00F1( var_1 ) )
        {
            var_1 _id_0471::_id_40C6( "remote_turret" );

            if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                var_10 = var_0 * level._id_08D0;
        }

        if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
            var_1._id_01AB _id_0471::_id_40C6( "remote_turret" );

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "javelin_mp":
                case "stinger_mp":
                case "remotemissile_projectile_mp":
                case "ac130_40mm_mp":
                case "ac130_105mm_mp":
                case "remote_mortar_missile_mp":
                    self._id_254D = 1;
                    var_10 = self._id_0163 + 1;
                    break;
                case "stealth_bomb_mp":
                case "artillery_mp":
                    self._id_254D = 0;
                    var_10 += var_0 * 4;
                    break;
                case "bomb_site_mp":
                case "emp_grenade_mp":
                    self._id_254D = 0;
                    var_10 = self._id_0163 + 1;
                    break;
            }

            _id_04B6::_id_252B( var_1, var_9, self );
        }

        self._id_008D += var_10;

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
            {
                var_1 thread _id_048D::_id_1EAD( "kill", 100, var_9, var_4 );
                var_1 notify( "destroyed_killstreak" );
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_01AB thread _id_0454::_id_262D( level._id_3FFB[self._id_3FFE]._id_42DB, undefined, undefined, self._id_01A8 );

            self notify( "death" );
            return;
        }
    }
}

_id_3FD0()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = 0;

    for (;;)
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

        wait 0.1;
    }
}

_id_3FEC()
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

_id_3FE5()
{
    self notify( "stunned" );
    self endon( "stunned" );
    self endon( "death" );

    while ( self._id_3C4E )
    {
        self._id_01AB _meth_8070( "concussion_grenade_mp", self._id_3C50 );
        _func_007F( _id_0362::_id_1CD0( "sentry_explode_mp" ), self, "tag_origin" );
        var_0 = 0;

        while ( var_0 < self._id_3C50 )
        {
            var_0 += 0.05;
            wait 0.05;
        }

        self._id_3C4E = 0;
    }
}
