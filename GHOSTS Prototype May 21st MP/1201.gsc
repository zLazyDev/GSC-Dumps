
_id_21FD()
{
    level._id_252A["heli_pilot"] = ::_id_3F6B;
    level._id_2061 = [];
    level._id_20BA = [];
    level._id_20BA["heli_pilot"] = _func_00E3();
    level._id_20BA["heli_pilot"]._id_3DFD = 60.0;
    level._id_20BA["heli_pilot"]._id_010C = 999999;
    level._id_20BA["heli_pilot"]._id_0163 = 2000;
    level._id_20BA["heli_pilot"]._id_3C23 = "heli_pilot";
    level._id_20BA["heli_pilot"]._id_4271 = "heli_pilot_mp";
    level._id_20BA["heli_pilot"]._id_2925 = level._id_26AD;
    level._id_20BA["heli_pilot"]._id_3D94 = "used_heli_pilot";
    _id_20B5();
    level._id_2062 = _func_00DF( "heli_pilot_mesh", "targetname" );

    if ( !_func_0012( level._id_2062 ) )
        return;

    level._id_2062._id_01A8 += _id_0454::_id_1CDF();
    return;
}

_id_3F6B( var_0, var_1 )
{
    var_2 = "heli_pilot";
    var_3 = 1;

    if ( _id_17CA( self._id_0278 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_3 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    var_4 = _id_1110( var_2 );

    if ( !_func_0012( var_4 ) )
    {
        _id_0454::_id_12B3();
        return 0;
    }

    level._id_2061[self._id_0278] = var_4;
    thread _id_3B7B( var_4 );
    level thread _id_0454::_id_3D8C( level._id_20BA[var_2]._id_3D94, self, self._id_0278 );
    return 1;
}

_id_17CA( var_0 )
{
    if ( level._id_1AD1 == "dm" )
    {
        if ( _func_0012( level._id_2061[var_0] ) || _func_0012( level._id_2061[level._id_2CB8[var_0]] ) )
            return 1;
        else
            return 0;
    }
    else if ( _func_0012( level._id_2061[var_0] ) )
        return 1;
    else
        return 0;
}

_id_1110( var_0 )
{
    var_1 = _id_20B0( self._id_01A8 );
    var_2 = _id_20B1( var_1 );
    var_3 = _func_0060( var_2._id_01A8 - var_1._id_01A8 );
    var_4 = _func_0066( self._id_002F );
    var_5 = var_2._id_01A8 + var_4 * -100;
    var_6 = var_1._id_01A8;
    var_7 = _func_00E4( self, var_6, var_3, level._id_20BA[var_0]._id_4271, level._id_20BA[var_0]._id_2925 );

    if ( !_func_0012( var_7 ) )
        return;

    var_7 _meth_8092( 18, -9, 18 );
    var_7 _id_04AE::_id_06CE();
    var_7 thread _id_04AE::_id_31DB();
    var_7._id_010C = level._id_20BA[var_0]._id_010C;
    var_7._id_0163 = level._id_20BA[var_0]._id_0163;
    var_7._id_008D = 0;
    var_7._id_0217 = 40;
    var_7._id_01AB = self;
    var_7 _meth_8372( self );
    var_7._id_0278 = self._id_0278;
    var_7._id_20C3 = "littlebird";
    var_7._id_20BB = "heli_pilot";
    var_7 _meth_8198( 45, 45 );
    var_7 _meth_8187( var_7._id_0217, 40, 40 );
    var_7 _meth_8196( 120, 60 );
    var_7 _meth_81A3( 32 );
    var_7 _meth_819C( 100, 100, 100 );
    var_7 _id_0362::_id_2776( var_7._id_0278 );
    var_7._id_3D70 = var_5;
    var_7._id_11B9 = var_2;
    var_7._id_09B6 = 10000;
    var_7._id_09B5 = 150;
    var_7._id_09B7 = _func_00E7( var_7, var_7._id_09B6, var_7._id_09B5 );
    var_7 thread _id_20B2();
    var_7 thread _id_20B4();
    var_7 thread _id_20B6();
    var_7 thread _id_20B9();
    var_7 thread _id_20B7();
    var_7 thread _id_20B8();
    var_7._id_01AB _id_044A::_id_26FD( level._id_20BA[var_7._id_20BB]._id_3C23, var_7._id_3D70 );
    return var_7;
}

_id_20B4()
{
    _func_007F( level._id_0ECE["light"]["left"], self, "tag_light_nose" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail1" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail2" );
}

_id_3B7B( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    _id_0454::_id_37A8( var_0._id_20BB );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    self._id_325B = self._id_002F;
    thread watchintrocleared( var_0 );
    _id_0454::_id_1A08( 1 );
    var_1 = _id_04B6::_id_22C7( var_0._id_20BB );

    if ( var_1 != "success" )
    {
        if ( var_1 != "disconnect" )
            _id_0454::_id_0F50();

        if ( _func_0012( self._id_1458 ) && self._id_1458 )
            _id_0362::_id_0518();

        self notify( "death" );
        return 0;
    }

    _id_0454::_id_1A08( 0 );
    var_2 = ( 0, 0, 2500 );
    var_3 = var_0._id_11B9._id_01A8 + ( _id_0454::_id_1CDF() + var_2 );
    var_4 = var_0._id_11B9._id_01A8 + _id_0454::_id_1CDF() - var_2;
    var_5 = _func_0030( var_3, var_4, 0, undefined, 0, 0, 1 );

    if ( !_func_0012( var_5["entity"] ) )
    {

    }

    var_6 = var_5["position"] - _id_0454::_id_1CDF() + ( 0, 0, 250 );
    var_7 = _func_002D( "script_origin", var_6 );
    self _meth_8096( var_0 );
    var_0 _meth_8099( var_7 );
    var_0 waittill( "goal_reached" );
    var_0 _meth_809A();
    var_7 _meth_802B();
}

watchintrocleared( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "intro_cleared" );
    self _meth_8131( "ui_heli_pilot", 1 );
    var_0 thread _id_04B6::allowridekillstreakplayerexit();
}

_id_20B6()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self waittill( "death" );
    thread _id_20A3();

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB _id_20AE( self );
}

_id_20B9()
{
    level endon( "game_ended" );
    self endon( "death" );
    self._id_01AB endon( "disconnect" );
    self._id_01AB endon( "joined_team" );
    self._id_01AB endon( "joined_spectators" );
    var_0 = level._id_20BA[self._id_20BB]._id_3DFD;
    _id_047D::_id_4349( var_0 );
    thread _id_20B3();
}

_id_20B7()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB _id_0362::_id_435E( "disconnect", "joined_team", "joined_spectators" );
    thread _id_20B3();
}

_id_20B8()
{
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB endon( "disconnect" );
    self._id_01AB endon( "joined_team" );
    self._id_01AB endon( "joined_spectators" );
    level _id_0362::_id_435E( "round_end_finished", "game_ended" );
    thread _id_20B3();
}

_id_20B3()
{
    self endon( "death" );
    self notify( "leaving" );

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB _id_20AE( self );

    var_0 = _id_049E::_id_1CC8( self._id_01A8 );
    var_1 = self._id_01A8 + ( 0, 0, var_0 );
    self _meth_8187( 140, 60 );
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

_id_20AE( var_0 )
{
    if ( _func_0012( var_0 ) )
    {
        self _meth_8131( "ui_heli_pilot", 0 );
        var_0 notify( "end_remote" );
        _id_0454::_id_0F50();

        if ( _func_001D( "camera_thirdPerson" ) )
            _id_0454::_id_3750( 1 );

        self _meth_8097( var_0 );
        self _meth_8103( self._id_325B );
        thread _id_20AF();
    }
}

_id_20AF()
{
    self endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    _id_0454::_id_1A08( 1 );
    wait 0.5;
    _id_0454::_id_1A08( 0 );
}

_id_20B2()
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

_id_20A3()
{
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
    _id_0454::_id_12B3();
    level._id_2061[self._id_0278] = undefined;
    self _meth_802B();
}

_id_20B5()
{
    level._id_073E = _id_0362::_id_1E09( "chopper_boss_path_start", "targetname" );
}

_id_20B1( var_0 )
{
    if ( _func_0012( var_0._id_3469 ) )
    {
        var_1 = var_0 _id_0362::_id_1B93();

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        {
            var_3 = _id_0362::_id_1E07( var_1[var_2], "script_linkname" );

            if ( _func_0012( var_3 ) )
                return var_3;
        }
    }

    return undefined;
}

_id_20B0( var_0 )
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
