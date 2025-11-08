
_id_21FD()
{
    level._id_252A["littlebird_support"] = ::_id_3F74;
    level._id_20A6 = [];
    level._id_20A6["littlebird_support"] = _func_00E3();
    level._id_20A6["littlebird_support"]._id_3DFD = 60.0;
    level._id_20A6["littlebird_support"]._id_010C = 999999;
    level._id_20A6["littlebird_support"]._id_0163 = 2000;
    level._id_20A6["littlebird_support"]._id_3C23 = "littlebird_support";
    level._id_20A6["littlebird_support"]._id_4271 = "attack_littlebird_mp";
    level._id_20A6["littlebird_support"]._id_02EC = "littlebird_guard_minigun_mp";
    level._id_20A6["littlebird_support"]._id_4484 = "vehicle_little_bird_minigun_left";
    level._id_20A6["littlebird_support"]._id_4485 = "vehicle_little_bird_minigun_right";
    level._id_20A6["littlebird_support"]._id_4497 = "tag_flash";
    level._id_20A6["littlebird_support"]._id_4498 = "tag_flash_2";
    level._id_20A6["littlebird_support"]._id_35AA = "auto_nonai";
    level._id_20A6["littlebird_support"]._id_2925 = level._id_26AD;
    level._id_20A6["littlebird_support"]._id_3D94 = "used_littlebird_support";
    _id_2618();
    _id_2617();
}

_id_3F74( var_0, var_1 )
{
    var_2 = "littlebird_support";
    var_3 = 1;

    if ( _func_0012( level._id_26B0 ) || _id_04AE::_id_17CB( var_2 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( !level._id_073D.size )
    {
        self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_IN_LEVEL" );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_3 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    var_4 = _id_1119( var_2 );

    if ( !_func_0012( var_4 ) )
    {
        _id_0454::_id_12B3();
        return 0;
    }

    thread _id_3B7E( var_4 );
    level thread _id_0454::_id_3D8C( level._id_20A6[var_2]._id_3D94, self, self._id_0278 );
    return 1;
}

_id_1119( var_0 )
{
    var_1 = _id_2611( self._id_01A8 );

    if ( _func_0012( var_1._id_002F ) )
        var_2 = var_1._id_002F;
    else
        var_2 = ( 0, 0, 0 );

    var_3 = _id_049E::_id_1CC8( self._id_01A8 );
    var_4 = _id_2610( self._id_01A8 );
    var_5 = _func_0066( self._id_002F );
    var_6 = var_4._id_01A8 * ( 1, 1, 0 ) + ( 0, 0, 1 ) * var_3 + var_5 * -100;
    var_7 = var_1._id_01A8;
    var_8 = _func_00E4( self, var_7, var_2, level._id_20A6[var_0]._id_4271, level._id_20A6[var_0]._id_2925 );

    if ( !_func_0012( var_8 ) )
        return;

    var_8 _id_04AE::_id_06CE();
    var_8 thread _id_04AE::_id_31DB();
    var_8._id_010C = level._id_20A6[var_0]._id_010C;
    var_8._id_0163 = level._id_20A6[var_0]._id_0163;
    var_8._id_008D = 0;
    var_8._id_0217 = 100;
    var_8._id_19C4 = 40;
    var_8._id_01AB = self;
    var_8 _meth_8372( self );
    var_8._id_0278 = self._id_0278;
    var_8 _meth_8198( 45, 45 );
    var_8 _meth_8187( var_8._id_0217, 100, 40 );
    var_8 _meth_8196( 120, 60 );
    var_8 _meth_81A3( 512 );
    var_8._id_250E = 0;
    var_8._id_20C3 = "littlebird";
    var_8._id_20A7 = "littlebird_support";
    var_8._id_3D73 = 2000;
    var_8 _id_0362::_id_2776( var_8._id_0278 );
    var_8._id_3D70 = var_6;
    var_8._id_11B9 = var_4;
    var_9 = _func_000D( "misc_turret", var_8._id_01A8, level._id_20A6[var_0]._id_02EC );
    var_9 _meth_800F( var_8, level._id_20A6[var_0]._id_4497, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_9 _meth_802C( level._id_20A6[var_0]._id_4484 );
    var_9._id_002F = var_8._id_002F;
    var_9._id_01AB = var_8._id_01AB;
    var_9._id_0278 = self._id_0278;
    var_9 _meth_805D();
    var_9._id_41D5 = var_8;
    var_8._id_28A9 = var_9;
    var_8._id_28A9 _meth_8064( 0 );
    var_10 = var_8._id_01A8 + ( _func_0066( var_8._id_002F ) * -100 + _func_0065( var_8._id_002F ) * -100 ) + ( 0, 0, 50 );
    var_9._id_250A = _func_002D( "script_model", var_10 );
    var_9._id_250A _meth_833C( "explosive" );
    var_9._id_250A _meth_800F( var_8, "tag_origin" );
    var_9 = _func_000D( "misc_turret", var_8._id_01A8, level._id_20A6[var_0]._id_02EC );
    var_9 _meth_800F( var_8, level._id_20A6[var_0]._id_4498, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_9 _meth_802C( level._id_20A6[var_0]._id_4485 );
    var_9._id_002F = var_8._id_002F;
    var_9._id_01AB = var_8._id_01AB;
    var_9._id_0278 = self._id_0278;
    var_9 _meth_805D();
    var_9._id_41D5 = var_8;
    var_8._id_28AA = var_9;
    var_8._id_28AA _meth_8064( 0 );
    var_10 = var_8._id_01A8 + ( _func_0066( var_8._id_002F ) * -100 + _func_0065( var_8._id_002F ) * 100 ) + ( 0, 0, 50 );
    var_9._id_250A = _func_002D( "script_model", var_10 );
    var_9._id_250A _meth_833C( "explosive" );
    var_9._id_250A _meth_800F( var_8, "tag_origin" );

    if ( level._id_3D7E )
    {
        var_8._id_28A9 _meth_805A( self._id_0278 );
        var_8._id_28AA _meth_805A( self._id_0278 );
    }

    var_8._id_28A9 _meth_82FB( level._id_20A6[var_0]._id_35AA );
    var_8._id_28AA _meth_82FB( level._id_20A6[var_0]._id_35AA );
    var_8._id_28A9 _meth_804E( self );
    var_8._id_28AA _meth_804E( self );
    var_8._id_28A9 thread _id_260A();
    var_8._id_28AA thread _id_260A();
    var_8._id_09B6 = 10000;
    var_8._id_09B5 = 150;
    var_8._id_09B7 = _func_00E7( var_8, var_8._id_09B6, var_8._id_09B5 );
    var_8._id_1FDB = 0;
    var_8._id_168F = 0;
    var_8 thread _id_2613();
    var_8 thread _id_2619();
    var_8 thread _id_261F();
    var_8 thread _id_261B();
    var_8 thread _id_261A();
    var_8 thread _id_261C();
    var_8 thread _id_2615();
    level._id_26B0 = var_8;
    var_8._id_01AB _id_044A::_id_26FD( level._id_20A6[var_8._id_20A7]._id_3C23, var_8._id_3D70 );
    return var_8;
}

_id_2615()
{
    _func_007F( level._id_0ECE["light"]["left"], self, "tag_light_nose" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail1" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail2" );
}

_id_3B7E( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 _meth_81AE( self );
    var_0 _meth_81A4( var_0._id_3D70 );
    var_0 waittill( "near_goal" );
    var_0 _meth_8187( var_0._id_0217, 60, 30 );
    var_0 waittill( "goal" );
    var_0 _meth_81A4( var_0._id_11B9._id_01A8, 1 );
    var_0 waittill( "goal" );
    var_0 thread _id_260E();
    var_0 thread _id_04AE::_id_1F8E( ::_id_261D );
    var_0 thread _id_04AE::_id_1F8F( ::_id_261E );
}

_id_260E()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );

    if ( !_func_0012( self._id_01AB ) )
    {
        thread _id_2614();
        return;
    }

    self._id_01AB endon( "disconnect" );
    self endon( "owner_gone" );
    self _meth_8187( self._id_19C4, 20, 20 );

    for (;;)
    {
        if ( _func_0012( self._id_01AB ) && _func_00E5( self._id_01AB ) )
        {
            var_0 = _id_260F( self._id_01AB._id_01A8 );

            if ( _func_0012( var_0 ) && var_0 != self._id_11B9 )
            {
                self._id_11B9 = var_0;
                _id_2616();
                continue;
            }
        }

        wait 1;
    }
}

_id_2616()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "owner_gone" );
    self notify( "lbSupport_moveToPlayer" );
    self endon( "lbSupport_moveToPlayer" );
    self._id_231C = 1;
    self _meth_81A4( self._id_11B9._id_01A8 + ( 0, 0, 100 ), 1 );
    self waittill( "goal" );
    self._id_231C = 0;
    self notify( "hit_goal" );
}

_id_2619()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self waittill( "death" );
    thread _id_20A3();
}

_id_261F()
{
    level endon( "game_ended" );
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "owner_gone" );
    var_0 = level._id_20A6[self._id_20A7]._id_3DFD;
    _id_047D::_id_4349( var_0 );
    thread _id_2614();
}

_id_261B()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB waittill( "killstreak_disowned" );
    self notify( "owner_gone" );
    thread _id_2614();
}

_id_261A()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB endon( "disconnect" );
    self endon( "owner_gone" );

    for (;;)
    {
        self._id_01AB waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( _func_00F1( var_1 ) )
        {
            if ( var_1 != self._id_01AB && _func_0056( var_1._id_01A8, self._id_01A8 ) <= self._id_3D73 && !var_1 _id_0454::_id_0536( "specialty_blindeye" ) && !( level._id_1FB0 && level._id_3D7E && var_1._id_0278 == self._id_0278 ) )
            {
                self _meth_81AE( var_1 );

                if ( _func_0012( self._id_28A9 ) )
                    self._id_28A9 _meth_8051( var_1 );

                if ( _func_0012( self._id_28AA ) )
                    self._id_28AA _meth_8051( var_1 );
            }
        }
    }
}

_id_261C()
{
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB endon( "disconnect" );
    self endon( "owner_gone" );
    level _id_0362::_id_435E( "round_end_finished", "game_ended" );
    thread _id_2614();
}

_id_2614()
{
    self endon( "death" );
    self notify( "leaving" );
    level._id_26B0 = undefined;
    self _meth_81AF();
    var_0 = _id_049E::_id_1CC8( self._id_01A8 );
    var_1 = self._id_01A8 + ( 0, 0, var_0 );
    self _meth_8187( self._id_0217, 60 );
    self _meth_8198( 45, 180 );
    self _meth_81A4( var_1 );
    self waittill( "goal" );
    var_1 += _func_0066( self._id_002F ) * 15000;
    var_2 = _func_002D( "script_origin", var_1 );

    if ( _func_0012( var_2 ) )
    {
        self _meth_81AE( var_2 );
        var_2 thread _id_42EF( 3.0 );
    }

    self _meth_81A4( var_1 );
    self waittill( "goal" );
    self notify( "gone" );
    _id_31E8();
}

_id_42EF( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_0 );
    self _meth_802B();
}

_id_2613()
{
    self endon( "death" );
    level endon( "game_ended" );
    self _meth_8177( 1 );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
            continue;

        if ( !_func_0012( self ) )
            return;

        if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        var_10 = var_0;

        if ( _func_00F1( var_1 ) )
        {
            if ( var_1 != self._id_01AB && _func_0056( var_1._id_01A8, self._id_01A8 ) <= self._id_3D73 && !var_1 _id_0454::_id_0536( "specialty_blindeye" ) && !( level._id_1FB0 && level._id_3D7E && var_1._id_0278 == self._id_0278 ) )
            {
                self _meth_81AE( var_1 );

                if ( _func_0012( self._id_28A9 ) )
                    self._id_28A9 _meth_8051( var_1 );

                if ( _func_0012( self._id_28AA ) )
                    self._id_28AA _meth_8051( var_1 );
            }

            var_1 _id_0471::_id_40C6( "helicopter" );

            if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
            {
                if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                    var_10 += var_0 * level._id_08D0;
            }
        }

        if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
            var_1._id_01AB _id_0471::_id_40C6( "helicopter" );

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
                case "sam_projectile_mp":
                    self._id_254D = 1;
                    var_10 = self._id_0163 * 0.25;
                    break;
                case "emp_grenade_mp":
                    var_10 = 0;
                    thread _id_260D();
                    break;
                case "osprey_player_minigun_mp":
                    self._id_254D = 0;
                    var_10 *= 2;
                    break;
            }

            _id_04B6::_id_252B( var_1, var_9, self );
        }

        self._id_008D += var_10;

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
            {
                var_1 notify( "destroyed_helicopter" );
                var_1 notify( "destroyed_killstreak", var_9 );
                thread _id_0454::_id_3D8C( "callout_destroyed_little_bird", var_1 );
                var_1 thread _id_048D::_id_1EAD( "kill", 300, var_9, var_4 );
                var_1 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_LITTLE_BIRD" );
                thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_0, var_4, var_9 );
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_01AB thread _id_0454::_id_262D( "lbguard_destroyed" );

            self notify( "death" );
            return;
        }
    }
}

_id_260D()
{
    self notify( "lbSupport_EMPGrenaded" );
    self endon( "lbSupport_EMPGrenaded" );
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    level endon( "game_ended" );
    self._id_168F = 1;

    if ( _func_0012( self._id_28AA ) )
        self._id_28AA notify( "stop_shooting" );

    if ( _func_0012( self._id_28A9 ) )
        self._id_28A9 notify( "stop_shooting" );

    if ( _func_0012( level._id_0514["ims_sensor_explode"] ) )
    {
        if ( _func_0012( self._id_28AA ) )
            _func_007F( _id_0362::_id_1CD0( "ims_sensor_explode" ), self._id_28AA, "tag_aim" );

        if ( _func_0012( self._id_28A9 ) )
            _func_007F( _id_0362::_id_1CD0( "ims_sensor_explode" ), self._id_28A9, "tag_aim" );
    }

    wait 3.5;
    self._id_168F = 0;

    if ( _func_0012( self._id_28AA ) )
        self._id_28AA notify( "turretstatechange" );

    if ( _func_0012( self._id_28A9 ) )
        self._id_28A9 notify( "turretstatechange" );
}

_id_20A3()
{
    level._id_26B0 = undefined;

    if ( !_func_0012( self ) )
        return;

    self _meth_8187( 25, 5 );
    thread _id_2607( _func_003D( 180, 220 ) );
    wait( _func_003E( 0.5, 1.5 ) );
    _id_2605();
}

_id_2605()
{
    var_0 = self._id_01A8 + ( 0, 0, 1 ) - self._id_01A8;
    var_1 = self _meth_806F( "tag_deathfx" );
    _func_007E( level._id_0ECE["explode"]["air_death"]["littlebird"], self _meth_806E( "tag_deathfx" ), _func_0066( var_1 ), _func_0064( var_1 ) );
    self _meth_82D3( "cobra_helicopter_crash" );
    self notify( "explode" );
    _id_31E8();
}

_id_2607( var_0 )
{
    self endon( "explode" );
    self _meth_8196( var_0, var_0, var_0 );

    while ( _func_0012( self ) )
    {
        self _meth_81A7( self._id_002F[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_3E70( var_0, var_1, var_2 )
{
    self notify( var_2 );
    self endon( var_2 );
    self endon( "death" );

    for (;;)
    {
        _func_007F( var_0, self, var_1 );
        wait 0.05;
    }
}

_id_31E8()
{
    level._id_2608 = 0;

    if ( _func_0012( self._id_28A9 ) )
    {
        if ( _func_0012( self._id_28A9._id_250A ) )
            self._id_28A9._id_250A _meth_802B();

        self._id_28A9 _meth_802B();
    }

    if ( _func_0012( self._id_28AA ) )
    {
        if ( _func_0012( self._id_28AA._id_250A ) )
            self._id_28AA._id_250A _meth_802B();

        self._id_28AA _meth_802B();
    }

    if ( _func_0012( self._id_279B ) )
        self._id_279B _meth_802B();

    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_261D( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );
    var_2 endon( "death" );

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        if ( _func_0012( var_3[var_4] ) && !var_2._id_1FDB )
        {
            var_2._id_1FDB = 1;
            var_5 = _func_002D( "script_origin", var_2._id_01A8 );
            var_5._id_002F = var_2._id_002F;
            var_5 _meth_8169( _func_0065( var_3[var_4]._id_002F ) * -1000, 0.05 );
            var_5 thread _id_04AE::_id_131F( 5.0 );

            for ( var_6 = 0; var_6 < var_3.size; var_6++ )
            {
                if ( _func_0012( var_3[var_6] ) )
                    var_3[var_6] _meth_8085( var_5 );
            }

            var_7 = var_2._id_01A8 + _func_0065( var_3[var_4]._id_002F ) * 200;
            var_2 _meth_8187( var_2._id_0217, 100, 40 );
            var_2 _meth_81A4( var_7, 1 );
            wait 2.0;
            var_2 _meth_8187( var_2._id_19C4, 20, 20 );
            break;
        }
    }
}

_id_261E( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    var_2 endon( "death" );

    if ( _func_0012( self ) && !var_2._id_1FDB )
    {
        var_2._id_1FDB = 1;
        var_3 = _func_002D( "script_origin", var_2._id_01A8 );
        var_3._id_002F = var_2._id_002F;
        var_3 _meth_8169( _func_0065( self._id_002F ) * -1000, 0.05 );
        var_3 thread _id_04AE::_id_131F( 5.0 );
        self _meth_8085( var_3 );
        var_4 = var_2._id_01A8 + _func_0065( self._id_002F ) * 200;
        var_2 _meth_8187( var_2._id_0217, 100, 40 );
        var_2 _meth_81A4( var_4, 1 );
        wait 2.0;
        var_2 _meth_8187( var_2._id_19C4, 20, 20 );
    }
}

_id_2611( var_0 )
{
    var_1 = undefined;
    var_2 = 999999;
    var_3 = level._id_073E;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = _func_0055( var_4._id_01A8, var_0 );

        if ( var_5 < var_2 )
        {
            var_1 = var_4;
            var_2 = var_5;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_2610( var_0 )
{
    var_1 = undefined;
    var_2 = 999999;
    var_3 = level._id_073D;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = _func_0055( var_4._id_01A8, var_0 );

        if ( var_5 < var_2 )
        {
            var_1 = var_4;
            var_2 = var_5;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_260F( var_0 )
{
    var_1 = undefined;
    var_2 = _func_0056( self._id_11B9._id_01A8, var_0 );
    var_3 = var_2;
    var_4 = self._id_11B9._id_2A5B;

    for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
    {
        var_5 = var_4[var_7];
        var_6 = _func_0056( var_5._id_01A8, var_0 );

        if ( var_6 < var_2 && var_6 < var_3 )
        {
            var_1 = var_5;
            var_3 = var_6;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_2609( var_0, var_1 )
{
    if ( var_0.size <= 0 )
        return 0;

    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == var_1 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_2612()
{
    var_0 = [];

    if ( _func_0012( self._id_3469 ) )
    {
        var_1 = _id_0362::_id_1B93();

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        {
            var_3 = _id_0362::_id_1E07( var_1[var_2], "script_linkname" );

            if ( _func_0012( var_3 ) )
                var_0[var_0.size] = var_3;
        }
    }

    return var_0;
}

_id_2618()
{
    level._id_073E = _id_0362::_id_1E09( "chopper_boss_path_start", "targetname" );
    var_0 = level._id_073E;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1._id_2A5B = var_1 _id_2612();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2617()
{
    level._id_073D = _id_0362::_id_1E09( "so_chopper_boss_path_struct", "script_noteworthy" );
    var_0 = level._id_073D;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];
        var_1._id_2A5B = var_1 _id_2612();
        var_2 = level._id_073D;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_1 == var_3 )
                continue;

            if ( !_id_2609( var_1._id_2A5B, var_3 ) && _id_2609( var_3 _id_2612(), var_1 ) )
                var_1._id_2A5B[var_1._id_2A5B.size] = var_3;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_260A()
{
    self._id_41D5 endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "turretstatechange" );

        if ( self _meth_8046() && !self._id_41D5._id_168F )
        {
            thread _id_260B();
            continue;
        }

        thread _id_260C();
    }
}

_id_260B()
{
    self._id_41D5 endon( "death" );
    self._id_41D5 endon( "leaving" );
    self endon( "stop_shooting" );
    level endon( "game_ended" );
    var_0 = 0.1;
    var_1 = 40;
    var_2 = 80;
    var_3 = 1.0;
    var_4 = 2.0;

    for (;;)
    {
        var_5 = _func_003D( var_1, var_2 + 1 );

        for ( var_6 = 0; var_6 < var_5; var_6++ )
        {
            var_7 = self _meth_8054( 0 );

            if ( _func_0012( var_7 ) && ( !_func_0012( var_7._id_3A7B ) || ( _func_0020() - var_7._id_3A7B ) / 1000 > 5 ) && ( _func_0012( var_7._id_0278 ) && var_7._id_0278 != "spectator" ) && _id_0454::_id_2430( var_7 ) )
            {
                self._id_41D5 _meth_81AE( var_7 );
                self _meth_804C();
            }

            wait( var_0 );
        }

        wait( _func_003E( var_3, var_4 ) );
    }
}

_id_260C()
{
    self notify( "stop_shooting" );

    if ( _func_0012( self._id_41D5._id_01AB ) )
        self._id_41D5 _meth_81AE( self._id_41D5._id_01AB );
}
