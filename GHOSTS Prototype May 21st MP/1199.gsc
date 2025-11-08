
_id_21FD()
{
    _func_00A6( "attack_littlebird_mp" );
    _func_0074( "vehicle_apache_mp" );
    _func_0074( "vehicle_apache_mg" );
    _func_000B( "apache_minigun_mp" );
    _func_00A6( "apache_strafe_mp" );
    level._id_252A["littlebird_flock"] = ::_id_3F73;
    level._id_203B = [];
}

_id_3F73( var_0, var_1 )
{
    var_2 = 5;

    if ( _id_20A5() || _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    _id_0454::_id_21DB();
    _id_0454::_id_21DB();
    _id_0454::_id_21DB();
    _id_0454::_id_21DB();
    var_3 = _id_3579( var_0, "littlebird_flock" );

    if ( !_func_0012( var_3 ) || !var_3 )
    {
        _id_0454::_id_12B3();
        _id_0454::_id_12B3();
        _id_0454::_id_12B3();
        _id_0454::_id_12B3();
        _id_0454::_id_12B3();
        return 0;
    }

    level thread _id_0454::_id_3D8C( "used_littlebird_flock", self, self._id_0278 );
    return 1;
}

_id_20A5()
{
    var_0 = 0;

    for ( var_1 = 0; var_1 < level._id_203B.size; var_1++ )
    {
        if ( _func_0012( level._id_203B[var_1] ) )
        {
            var_0 = 1;
            break;
        }
    }

    return var_0;
}

_id_3579( var_0, var_1 )
{
    self _meth_812A( game["voice"][self._id_0278] + "KS_lbd_inposition" );
    _id_0454::_id_04F3( var_1, "map_artillery_selector", 1, 500 );
    self endon( "stop_location_selection" );
    self waittill( "confirm_location", var_2, var_3 );

    if ( _id_20A5() || _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        self notify( "cancel_location" );
        return 0;
    }

    level._id_203B = [];
    level._id_203C = [];
    thread _id_26B1();
    thread _id_18EF( var_0, var_2, ::_id_0D9E, var_3 );
    self _meth_814C( 0, 0.3 );
    return 1;
}

_id_26B1()
{
    self endon( "death" );
    self endon( "disconnect" );
    self _meth_812A( game["voice"][self._id_0278] + "KS_hqr_littlebird" );
    wait 3.0;
    self _meth_812A( game["voice"][self._id_0278] + "KS_lbd_inbound" );
}

_id_18EF( var_0, var_1, var_2, var_3 )
{
    self notify( "used" );
    wait 0.05;
    thread _id_0454::_id_3C0A( 0 );

    if ( _func_0012( self ) )
        self thread [[ var_2 ]]( var_0, var_1, var_3 );
}

_id_0D9E( var_0, var_1, var_2 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    thread _id_1F98();
    var_3 = _id_1CC6( var_1, var_2, 0 );
    var_4 = _id_1CC6( var_1, var_2, -520 );
    var_5 = _id_1CC6( var_1, var_2, 520 );
    var_6 = _id_1CC6( var_1, var_2, -1040 );
    var_7 = _id_1CC6( var_1, var_2, 1040 );
    level thread _id_150A( var_0, self, var_3, 0 );
    wait 0.3;
    level thread _id_150A( var_0, self, var_4, 1 );
    level thread _id_150A( var_0, self, var_5, 2 );
    wait 0.3;
    level thread _id_150A( var_0, self, var_6, 3 );
    level thread _id_150A( var_0, self, var_7, 4 );
    _id_044A::_id_26FD( "littlebird_flock", var_1 );
}

_id_1CC6( var_0, var_1, var_2 )
{
    var_0 *= ( 1, 1, 0 );
    var_3 = ( 0, var_1, 0 );
    var_4 = 12000;
    var_5 = [];

    if ( _func_0012( var_2 ) && var_2 != 0 )
        var_0 = var_0 + _func_0065( var_3 ) * var_2 + ( 0, 0, _func_003B( 300 ) );

    var_6 = var_0 + _func_0066( var_3 ) * ( -1 * var_4 );
    var_7 = var_0 + _func_0066( var_3 ) * var_4;
    var_8 = _id_049E::_id_1CC8( var_0 ) + 256;
    var_5["start"] = var_6 + ( 0, 0, var_8 );
    var_5["end"] = var_7 + ( 0, 0, var_8 );
    return var_5;
}

_id_150A( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );

    if ( !_func_0012( var_1 ) )
        return;

    var_4 = _func_0060( var_2["end"] - var_2["start"] );
    var_5 = _id_3A2C( var_1, var_2["start"], var_4, var_3 );
    var_5._id_266D = var_0;
    var_5._id_07F3 = 0;
    var_5 thread _id_444F();
    var_5 thread _id_4404();
    var_5 thread _id_1995();
    var_5 thread _id_3B7D();
    var_5 thread _id_2975();
    var_5 endon( "death" );
    var_5 _meth_8198( 120, 60 );
    var_5 _meth_8187( 48, 48 );
    var_5 _meth_81A4( var_2["end"], 0 );
    var_5 waittill( "goal" );
    var_5 _meth_8198( 30, 40 );
    var_5 _meth_8187( 32, 32 );
    var_5 _meth_81A4( var_2["start"], 0 );
    wait 2;
    var_5 _meth_8198( 100, 60 );
    var_5 _meth_8187( 64, 64 );
    var_5 waittill( "goal" );
    var_5 notify( "gone" );
    var_5 _id_31E8();
}

_id_3A2C( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00E4( var_0, var_1, var_2, "apache_strafe_mp", "vehicle_apache_mp" );

    if ( !_func_0012( var_4 ) )
        return;

    var_4 _id_04AE::_id_06CE();
    var_4 thread _id_04AE::_id_31DB();
    var_4._id_010C = 999999;
    var_4._id_0163 = 2000;
    var_4._id_008D = 0;
    var_4 _meth_8177( 1 );
    var_4._id_01AB = var_0;
    var_4._id_0278 = var_0._id_0278;
    var_4._id_250E = 0;
    var_4._id_3C23 = "littlebird_flock";
    var_4._id_20C3 = "littlebird";
    var_4._id_3A85 = ::_id_0D8E;
    var_5 = _func_000D( "misc_turret", var_4._id_01A8, "apache_minigun_mp" );
    var_5 _meth_800F( var_4, "tag_turret", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_5 _meth_802C( "vehicle_apache_mg" );
    var_5._id_002F = var_4._id_002F;
    var_5._id_01AB = var_4._id_01AB;
    var_5._id_0278 = var_5._id_01AB._id_0278;
    var_5 _meth_805D();
    var_5._id_41D5 = var_4;
    var_6 = var_4._id_01A8 + ( _func_0066( var_4._id_002F ) * -200 + _func_0065( var_4._id_002F ) * -200 ) + ( 0, 0, 50 );
    var_5._id_250A = _func_002D( "script_model", var_6 );
    var_5._id_250A _meth_833C( "explosive" );
    var_5._id_250A _meth_800F( var_4, "tag_origin" );
    var_4._id_28A6 = var_5;
    var_4._id_28A6 _meth_8064( 0 );
    var_4._id_28A6 _meth_82FB( "auto_nonai" );
    var_4._id_28A6 _meth_804E( var_4._id_01AB );

    if ( level._id_3D7E )
        var_4._id_28A6 _meth_805A( var_4._id_01AB._id_0278 );

    level._id_203B[var_3] = var_4;
    return var_4;
}

_id_444F()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self endon( "death" );
    _id_047D::_id_4349( 60.0 );
    self notify( "death" );
}

_id_2975()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self endon( "death" );
    self endon( "stopFiring" );

    for (;;)
    {
        self waittill( "killedPlayer", var_0 );
        self._id_250E++;
        level._id_203C[level._id_203C.size] = var_0;
    }
}

_id_3B7D()
{
    self endon( "gone" );
    self endon( "death" );
    self endon( "stopFiring" );

    for (;;)
    {
        self._id_28A6 waittill( "turret_on_target" );
        var_0 = 1;
        var_1 = self._id_28A6 _meth_8054( 0 );
        var_2 = level._id_203C;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_1 == var_3 )
            {
                self._id_28A6 _meth_8053();
                var_0 = 0;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_0 )
            self._id_28A6 _meth_804C();
    }
}

_id_1F98()
{
    level endon( "game_ended" );
    self endon( "flock_done" );
    thread _id_2B4B();
    self waittill( "killstreak_disowned" );

    for ( var_0 = 0; var_0 < level._id_203B.size; var_0++ )
    {
        if ( _func_0012( level._id_203B[var_0] ) )
            level._id_203B[var_0] notify( "stopFiring" );
    }

    for ( var_0 = 0; var_0 < level._id_203B.size; var_0++ )
    {
        if ( _func_0012( level._id_203B[var_0] ) )
        {
            level._id_203B[var_0] notify( "death" );
            wait 0.1;
        }
    }
}

_id_2B4B()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( !_id_0454::_id_0BF7() )
    {
        self endon( "joined_team" );
        self endon( "joined_spectators" );
    }

    while ( _id_20A5() )
        wait 0.5;

    self notify( "flock_done" );
}

_id_1995()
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

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( _func_0012( self._id_07F3 ) && self._id_07F3 )
        return;

    if ( !_func_0012( var_1 ) || var_1 == self )
        return;

    if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
        return;

    if ( _func_0012( var_3 ) && var_3 & level._id_2170 )
        self._id_43DA = 1;

    self._id_43D8 = 1;
    var_12 = var_2;

    if ( _func_00F1( var_1 ) )
    {
        var_1 _id_0471::_id_40C6( "helicopter" );

        if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
        {
            if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                var_12 += var_2 * level._id_08D0;
        }
    }

    if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
        var_1._id_01AB _id_0471::_id_40C6( "helicopter" );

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
                var_12 = self._id_0163 + 1;
                break;
            case "sam_projectile_mp":
                self._id_254D = 1;
                var_12 = self._id_0163 * 0.25;
                break;
            case "emp_grenade_mp":
                self._id_254D = 0;
                var_12 = self._id_0163 + 1;
                break;
        }

        _id_04B6::_id_252B( var_1, var_5, self );
    }

    self._id_008D += var_12;

    if ( self._id_008D >= self._id_0163 )
    {
        if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
        {
            self._id_07F3 = 1;
            var_1 notify( "destroyed_helicopter" );
            var_1 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter", var_1 );
            var_1 thread _id_048D::_id_1EAD( "kill", 300, var_5, var_4 );
            var_1 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_HELICOPTER" );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_2, var_4, var_5 );
        }

        self notify( "death" );
    }
}

_id_4404()
{
    self endon( "gone" );
    self waittill( "death" );
    thread _id_20A3();
}

_id_20A3()
{
    self endon( "gone" );

    if ( !_func_0012( self ) )
        return;

    self _meth_8187( 25, 5 );
    thread _id_2607( _func_003D( 180, 220 ) );
    wait( _func_003E( 0.5, 1.5 ) );
    _id_2605();
}

_id_2607( var_0 )
{
    self endon( "explode" );
    _func_007F( level._id_0ECE["explode"]["medium"], self, "tail_rotor_jnt" );
    thread _id_3E70( level._id_0ECE["smoke"]["trail"], "tail_rotor_jnt", "stop tail smoke" );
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

_id_2605()
{
    var_0 = self._id_01A8 + ( 0, 0, 1 ) - self._id_01A8;
    var_1 = self _meth_806F( "tag_deathfx" );
    _func_007E( level._id_0ECE["explode"]["air_death"]["littlebird"], self _meth_806E( "tag_deathfx" ), _func_0066( var_1 ), _func_0064( var_1 ) );
    self _meth_82D3( "cobra_helicopter_crash" );
    self notify( "explode" );
    _id_31E8();
}

_id_31E8()
{
    if ( _func_0012( self._id_28A6 ) )
    {
        if ( _func_0012( self._id_28A6._id_250A ) )
            self._id_28A6._id_250A _meth_802B();

        self._id_28A6 _meth_802B();
    }

    _id_0454::_id_12B3();
    self _meth_802B();
}
