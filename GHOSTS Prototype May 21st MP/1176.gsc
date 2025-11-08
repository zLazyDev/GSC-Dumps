
_id_21FD()
{
    _func_007B( "map_artillery_selector" );
    _func_0074( "vehicle_a10_warthog_player" );
    var_0 = _func_00E3();
    var_0._id_2937 = [];
    var_0._id_2937["allies"] = "vehicle_a10_warthog_player";
    var_0._id_2937["axis"] = "vehicle_a10_warthog_player";
    var_0._id_41D5 = "a10_warthog_mp";
    var_0._id_21C9 = "veh_mig29_dist_loop";
    var_0._id_0217 = 3000;
    var_0._id_1F6B = 12500;
    var_0._id_201A = 500;
    var_0.inboundflightanim = "MP_A10_strafing_run";
    var_0._id_2CB9 = "airstrike_mp";
    var_0.choosedirection = 1;
    var_0.selectlocationvo = "KS_hqr_airstrike";
    var_0.inboundvo = "KS_ast_inbound";
    var_0.divedist = 10000;
    var_0.diveheight = 2000;
    var_0.divetime = 4;
    var_0.strafestartheight = 0;
    var_0.strafedist = 4000;
    var_0.strafetime = 2;
    var_0.climbdist = 10000;
    var_0.climbheight = 2000;
    var_0.climbtime = 3.5;
    var_0.climbreturncontroltime = 2.0;
    var_0._id_4486 = "a10_30mm_mp";
    var_0.rocketmodelname = "maverick_projectile_mp";
    var_0.numrockets = 6;
    var_0.delaybetweenrockets = 0.125;
    level._id_2DB8["a10_strafe"] = var_0;
    level._id_252A["a10_strafe"] = ::_id_2C70;
}

_id_2C70( var_0, var_1 )
{
    if ( _func_0012( level.a10strafeactive ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( _id_0454::_id_246D() || _id_0454::iskillstreakdenied() )
        return 0;
    else
    {
        var_2 = _id_04BC::_id_3567( var_0, "a10_strafe", ::_id_1572 );

        if ( _func_0012( var_2 ) && var_2 )
        {
            thread _id_0454::_id_3C0A( 0, "used" );
            return 1;
        }
        else
            return 0;
    }
}

_id_1572( var_0, var_1, var_2, var_3 )
{
    level.a10strafeactive = 1;
    self.using_remote_a10 = 1;
    level thread _id_0454::_id_3D8C( "used_" + var_3, self, self._id_0278 );
    var_4 = _id_04BC::_id_1D98();
    var_5 = _func_0066( ( 0, var_2, 0 ) );
    _id_1549( var_3, var_0, var_1, var_5, 0.5 * var_4 );
    level.a10strafeactive = undefined;
    self.using_remote_a10 = undefined;
}

createplane( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = level._id_2DB8[var_0];
    var_6 = ( var_2[0], var_2[1], var_4 + var_5.strafestartheight );
    var_7 = var_6 - 1.5 * var_5.divedist * var_3 + ( 0, 0, var_5.diveheight );
    var_8 = ( var_2[0], var_2[1], var_4 ) + var_5.strafedist * var_3;
    var_9 = var_8 + var_5.climbdist * var_3 + ( 0, 0, var_5.climbheight );
    var_10 = var_6 - var_7;
    var_11 = _func_005F( var_10 );
    var_12 = _func_00E4( self, var_7, _func_0060( var_11 ), var_5._id_41D5, var_5._id_2937[self._id_0278] );
    var_12 _meth_8092( 18, -9, 18 );
    var_12._id_01AB = self;
    var_12 _meth_8372( self );
    var_12._id_0278 = self._id_0278;
    var_12 _id_0362::_id_2776( var_12._id_0278 );
    var_12 _meth_81A3( 32 );
    var_12._id_09B6 = 10000;
    var_12._id_09B5 = 150;
    var_12._id_09B7 = _func_00E7( var_12, var_12._id_09B6, var_12._id_09B5 );
    var_12 thread _id_04BC::_id_1F87();
    var_12 thread _id_04BC::_id_1F8B( self );
    _id_04BC::_id_3B95( var_12 );
    var_12 thread _id_04BC::_id_2F2F();
    var_12 _meth_82DE( var_5._id_21C9 );
    return var_12;
}

_id_1549( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = level._id_2DB8[var_0];
    var_6 = ( var_2[0], var_2[1], var_4 + var_5.strafestartheight );
    var_7 = var_6 - 1.5 * var_5.divedist * var_3 + ( 0, 0, var_5.diveheight );
    var_8 = ( var_2[0], var_2[1], var_4 ) + var_5.strafedist * var_3;
    var_9 = var_8 + var_5.climbdist * var_3 + ( 0, 0, var_5.climbheight );
    var_10 = var_6 - var_7;
    var_11 = _func_005F( var_10 );
    var_12 = 600;
    var_13 = _id_04BC::_id_2DBC( var_1, self, var_7, var_11, var_0 );
    var_13 _meth_817F( var_5.inboundflightanim );
    thread startpilot( var_0, var_13 );
    wait 20;
    stoppilot( var_13 );
    wait 5;
    var_13 notify( "delete" );
    var_13 _meth_802B();
}

startpilot( var_0, var_1 )
{
    level endon( "game_ended" );
    var_1 endon( "death" );
    _id_0454::_id_37A8( "a10_strafe" );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    self._id_325B = self._id_002F;
    _id_0454::_id_1A08( 1 );
    var_2 = _id_04B6::_id_22C7( "a10_strafe" );

    if ( var_2 != "success" )
    {
        if ( var_2 != "disconnect" )
            _id_0454::_id_0F50();

        if ( _func_0012( self._id_1458 ) && self._id_1458 )
            _id_0362::_id_0518();

        self notify( "death" );
        return 0;
    }

    if ( _id_0454::_id_23F6() && _func_0012( self._id_24C3 ) )
        self._id_24C3._id_0028 = 0;

    _id_0454::_id_1A08( 0 );
    self _meth_8016( var_1, "tag_player", 1.0, 30, 30, 35, 35, 1 );
    self _meth_8103( var_1 _meth_806F( "tag_player" ) );
    var_3 = level._id_2DB8[var_0];
    _id_0454::_id_0532( var_3._id_4486 );
    self _meth_80F7( var_3._id_4486 );
    self _meth_8113();
    thread watchintrocleared( var_0, var_1 );
}

stoppilot( var_0 )
{
    if ( _func_0012( var_0 ) )
    {
        self _meth_8131( "ui_a10", 0 );
        var_0 notify( "end_remote" );
        self _meth_8035();
        _id_0454::_id_0F50();

        if ( _func_001D( "camera_thirdPerson" ) )
            _id_0454::_id_3750( 1 );

        if ( _id_0454::_id_23F6() && _func_0012( self._id_24C3 ) )
            self._id_24C3._id_0028 = 1;

        self _meth_8011();
        self _meth_8103( self._id_325B );
        self _meth_80F1( "a10_30mm_mp" );
    }
}

monitorrocketfire( var_0, var_1 )
{
    var_1 endon( "end_remote" );
    var_1 endon( "death" );
    self endon( "death" );
    level endon( "game_ended" );
    var_2 = level._id_2DB8[var_0];
    var_1.numrocketsleft = var_2.numrockets;
    self _meth_8150( "rocket_fire_pressed", "+speed_throw" );
    self _meth_8150( "rocket_fire_pressed", "+ads_akimbo_accessible" );
    self _meth_8131( "ui_a10_rocket", var_1.numrocketsleft );

    while ( var_1.numrocketsleft > 0 )
    {
        self waittill( "rocket_fire_pressed" );
        var_1 onfirerocket( var_2.rocketmodelname );
        wait( var_2.delaybetweenrockets );
    }
}

onfirerocket( var_0 )
{
    var_1 = "TAG_MISSLE_" + self.numrocketsleft;
    var_2 = self _meth_806E( var_1 );

    if ( _func_0012( var_2 ) )
    {
        var_3 = self._id_01AB;
        var_4 = var_3 _meth_8023();
        var_5 = _func_0066( var_3 _meth_8104() );
        var_6 = _func_0030( var_4 + var_5 * 360, var_4 + var_5 * 15000, 0, self );
        var_7 = _func_0049( 1000, var_6["fraction"] * 15000 );
        var_8 = _func_00C1( var_0, var_2, var_2 + var_7 * var_5, self._id_01AB );
        self.numrocketsleft--;
        self._id_01AB _meth_8131( "ui_a10_rocket", self.numrocketsleft );
    }
}

monitorweaponfire( var_0, var_1 )
{
    var_1 endon( "end_remote" );
    var_1 endon( "death" );
    self endon( "death" );
    level endon( "game_ended" );
    var_2 = level._id_2DB8[var_0];
    self _meth_8131( "ui_a10_cannon", 10 * self _meth_812E( var_2._id_4486 ) );
    var_1.quaketimestamp = -1.0;

    for (;;)
    {
        self waittill( "weapon_fired" );
        self _meth_8131( "ui_a10_cannon", 10 * self _meth_812E( var_2._id_4486 ) );
        _func_008F( 0.25, 0.15, var_1._id_01A8, 2000 );
    }
}

monitoraltitude( var_0, var_1 )
{
    var_1 endon( "end_remote" );
    var_1 endon( "death" );
    self endon( "death" );
    level endon( "game_ended" );
    self _meth_8131( "ui_a10_alt_warn", 0 );

    for (;;)
    {
        var_2 = _func_0045( _func_0047( var_1._id_01A8[1] ) );
        self _meth_8131( "ui_a10_alt", var_2 );

        if ( var_2 <= 1000 && !_func_0012( var_1.altwarning ) )
        {
            var_1.altwarning = 1;
            self _meth_8131( "ui_a10_alt_warn", 1 );
        }
        else if ( var_2 > 1000 && _func_0012( var_1.altwarning ) )
        {
            var_1.altwarning = undefined;
            self _meth_8131( "ui_a10_alt_warn", 0 );
        }

        wait 0.1;
    }
}

watchintrocleared( var_0, var_1 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "intro_cleared" );
    self _meth_8131( "ui_a10", 1 );
    self _meth_8114();
    thread monitoraltitude( var_0, var_1 );
    thread monitorrocketfire( var_0, var_1 );
    thread monitorweaponfire( var_0, var_1 );
    self _meth_8034();
}

init_old()
{
    _func_0074( "vehicle_a10_warthog_iw6" );
    _func_0076( "a10_30mm_mp" );
    _func_0105( "MP_A10_strafing_run" );
    _func_0077( "compass_objpoint_a10_friendly" );
    _func_0077( "compass_objpoint_a10_enemy" );
    _func_0104( "compass_objpoint_a10_friendly" );
    _func_0104( "compass_objpoint_a10_enemy" );
    level._id_0591["bullet_rain"] = _func_007D( "fx/misc/warthog_volley_runner" );
    level._id_0591["bullet_impacts"] = _func_007D( "fx/impacts/warthog_volley_runner" );
    level._id_0591["bullet_dust"] = _func_007D( "fx/dust/wing_drop_dust" );
    level._id_0591["afterburner"] = _func_007D( "fx/fire/jet_afterburner" );
    level._id_0591["contrail"] = _func_007D( "fx/smoke/jet_contrail" );
    level._id_0591["wingtip_light_green"] = _func_007D( "fx/misc/aircraft_light_wingtip_green" );
    level._id_0591["wingtip_light_red"] = _func_007D( "fx/misc/aircraft_light_wingtip_red" );
    level._id_252A["a10_strafe"] = ::_id_3F46;
    level._id_2534["a10_strafe"] = ::_id_05A8;
    level._id_059F = 350;
    level._id_05A3 = 100;
    level._id_05A4 = 75;
    level._id_05A6 = 5000;
    level._id_059E = 0.5;
    level._id_0594 = 200;
    level._id_0596 = 384;
    level._id_0595 = 0.5;
    level._id_0593 = 0.5;
    level._id_0592 = 0.5;
    level._id_059C = 0.1;
    level._id_059B = 0.5;
    level._id_059A = 0.5;
    level._id_0598 = 350;
    level._id_05A1 = 0.1;
    level._id_05A7 = 2000;
}

_id_05A8()
{
    self._id_415C = 0;
}

_id_3F46( var_0 )
{
    var_1 = undefined;
    var_2 = "a10_strafe";

    if ( !self._id_415C )
    {
        self._id_415C = 1;
        _id_04C6::_id_4182( "uav" );
    }

    var_1 = _id_3566( var_0, var_2 );

    if ( !_func_0012( var_1 ) || !var_1 )
        return 0;

    return 1;
}

_id_3566( var_0, var_1 )
{
    _id_0454::_id_04F3( var_1, "map_artillery_selector", 1, 500 );
    self endon( "stop_location_selection" );
    self waittill( "confirm_location", var_2, var_3 );
    thread _id_18E8( var_0, var_2, ::_id_0D80, var_3 );
    self _meth_814C( 0, 0.3 );
    return 1;
}

_id_18E8( var_0, var_1, var_2, var_3 )
{
    self notify( "used" );
    wait 0.05;
    thread _id_0454::_id_3C0A( 0 );
    self thread [[ var_2 ]]( var_0, var_1, var_3 );
    return 1;
}

_id_0D80( var_0, var_1, var_2 )
{
    if ( !_func_0012( self ) )
        return;

    if ( level._id_3D7E )
    {
        var_3 = level._id_2EEE;
        var_4 = level._id_2EEE;

        for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
        {
            var_5 = var_4[var_7];
            var_6 = var_5._id_01BC["team"];

            if ( _func_0012( var_6 ) )
            {
                if ( var_6 == self._id_0278 )
                    var_5 _meth_80C9( &"KILLSTREAKS_WAR_AIRSTRIKE_INBOUND", self );
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }

    var_8 = ( 0, var_2, 0 );
    var_9 = 12000;
    var_10 = var_1 + _func_0066( var_8 ) * ( -1 * var_9 );
    var_11 = var_1 + _func_0066( var_8 ) * ( var_9 * 2 );
    var_10 *= ( 1, 1, 0 );
    var_11 *= ( 1, 1, 0 );
    var_12 = _id_1C5C( var_10, var_11 );
    var_11 += ( 0, 0, var_12 );
    var_10 += ( 0, 0, var_12 );
    self endon( "disconnect" );
    var_13 = self._id_266D;
    level thread _id_149E( var_0, self, var_13, var_1, var_10, var_11, var_8, 0 );
}

_id_1C5C( var_0, var_1 )
{
    var_2 = _func_00DF( "airstrikeheight", "targetname" );
    var_3 = level._id_3A73;
    var_4 = var_3[0];
    var_5 = var_3;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];

        if ( var_6._id_01A8[2] < var_4._id_01A8[2] )
            var_4 = var_6;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( _func_0012( var_2 ) )
        var_8 = var_2._id_01A8[2];
    else if ( _func_0012( level._id_075D ) )
        var_8 = 850 * level._id_075D;
    else
        var_8 = 850;

    var_9 = var_8;
    var_10 = var_8;
    var_11 = var_4._id_01A8[2];
    var_12 = undefined;
    var_13 = 0;

    for (;;)
    {
        var_14 = ( var_10 - var_11 ) / 2 + var_11;
        var_15 = _func_0030( var_0 + ( 0, 0, var_14 ), var_1 + ( 0, 0, var_14 ), 0, undefined );

        if ( var_15["surfacetype"] != "none" )
        {
            var_11 = var_14;
            var_13++;

            if ( var_13 > 4 && _func_0012( var_12 ) )
            {
                var_8 = var_12;
                break;
            }
            else if ( var_13 > 6 )
            {
                var_8 = var_9;
                break;
            }
        }
        else
        {
            var_12 = var_14;
            var_10 = var_14;

            if ( var_14 < var_4._id_01A8[2] + 512 )
            {
                var_8 = var_4._id_01A8[2] + 512;
                break;
            }
        }

        wait 0.05;
    }

    var_13 = 0;

    for (;;)
    {
        wait 0.05;
        var_16 = _func_0030( var_0 + ( 0, 0, var_8 ), var_1 + ( 0, 0, var_8 ), 0, undefined );
        var_17 = _func_0030( var_0 + ( 50, 50, var_8 + 50 ), var_1 + ( 50, 50, var_8 + 50 ), 0, undefined );
        wait 0.05;
        var_18 = _func_0030( var_0 + ( -50, -50, var_8 - 50 ), var_1 + ( -50, -50, var_8 - 50 ), 0, undefined );
        var_19 = _func_0030( var_0 + ( 50, 50, var_8 - 50 ), var_1 + ( 50, 50, var_8 - 50 ), 0, undefined );
        wait 0.05;
        var_20 = _func_0030( var_0 + ( -50, -50, var_8 + 50 ), var_1 + ( -50, -50, var_8 + 50 ), 0, undefined );

        if ( var_16["surfacetype"] != "none" || var_17["surfacetype"] != "none" || var_18["surfacetype"] != "none" || var_19["surfacetype"] != "none" || var_20["surfacetype"] != "none" )
        {
            var_13++;
            var_8 += 200;

            if ( var_13 > 5 )
            {
                var_8 = var_9;
                break;
            }
        }
        else
            break;
    }

    return var_8 + 175;
}

_id_149E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !_func_0012( var_1 ) )
        return;

    var_8 = _id_3A29( var_1, var_4, var_5, var_3, var_7 );
    var_8._id_266D = var_0;
    var_8 _meth_82DE( "veh_mig29_dist_loop" );
    var_9 = level._id_3A73;
    var_10 = var_9[0];
    var_11 = var_9;

    for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
    {
        var_12 = var_11[var_13];

        if ( var_12._id_01A8[2] > var_10._id_01A8[2] )
            var_10 = var_12;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_8._id_250A = _func_002D( "script_model", ( var_8._id_01A8[0], var_8._id_01A8[1], var_10._id_01A8[2] + 5000 ) );
    var_8._id_250A _meth_800F( var_8 );
    var_1._id_0590 = var_8;
    var_8 thread _id_444F();
    var_8 thread _id_4404();
    var_8 endon( "death" );
    var_8 thread _id_05A5();
}

_id_444F()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self endon( "death" );
    _id_047D::_id_4349( 35.0 );
    self notify( "death" );
}

_id_05A5()
{
    self endon( "death" );
    wait( self._id_22A9 );
    var_0 = self._id_3B85;
    var_1 = self._id_09AC;
    var_2 = self._id_1702;
    var_1 = ( var_1[0], var_1[1], var_0[2] - level._id_05A6 );
    var_3 = _func_0055( var_0, var_1 ) * 0.5;
    var_4 = _func_0046( level._id_05A3 );
    var_5 = var_3 / var_4 / 60.0;
    var_6 = var_0 + _func_005F( var_1 - var_0 ) * var_3;
    self _meth_8165( var_6, var_5 );
    wait( var_5 );
    var_3 = _func_0055( var_0, var_1 ) * 0.5;
    var_4 = _func_0046( level._id_05A3 - level._id_05A4 );
    var_5 = var_3 / var_4 / 60.0;
    self _meth_8165( var_1, var_5 );
    wait( var_5 );
    self notify( "stopShooting" );
    var_3 = _func_0056( var_1, var_2 );
    var_4 = level._id_05A3;
    var_5 = var_3 / var_4 / 60;
    self _meth_8165( var_2, var_5 );
    var_7 = _func_0060( var_2 - var_1 );
    self waittill( "movedone" );
    self notify( "gone" );
    wait 0.5;
    _id_31BE();
}

_id_05A0()
{
    self endon( "death" );
    wait 0.5;
    _func_007F( level._id_0591["afterburner"], self, "tag_engine_right" );
    wait 0.5;
    _func_007F( level._id_0591["afterburner"], self, "tag_engine_left" );
    wait 0.5;
    _func_007F( level._id_0591["contrail"], self, "tag_right_wingtip" );
    wait 0.5;
    _func_007F( level._id_0591["contrail"], self, "tag_left_wingtip" );
    wait 0.5;
    _func_007F( level._id_0591["wingtip_light_red"], self, "tag_right_wingtip" );
    wait 0.5;
    _func_007F( level._id_0591["wingtip_light_green"], self, "tag_left_wingtip" );
}

_id_2975()
{
    level endon( "game_ended" );
    self endon( "gone" );
    self endon( "death" );
    self endon( "stopShooting" );

    for (;;)
    {
        self waittill( "killedPlayer" );
        self._id_250E++;
    }
}

_id_3A29( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 += ( 0, 0, level._id_05A6 );
    var_5 = _func_0060( var_2 - var_1 );
    var_6 = _func_002D( "script_model", var_1 );
    var_7 = _func_00E2( var_0, "script_model", var_1, "compass_objpoint_a10_friendly", "compass_objpoint_a10_enemy" );

    if ( !_func_0012( var_6 ) )
        return;

    var_7 _meth_800F( var_6 );
    var_6._id_1869 = var_7;
    var_6 _meth_802C( "vehicle_a10_warthog_iw6" );
    var_6._id_010C = 999999;
    var_6._id_0163 = level._id_059F;
    var_6._id_008D = 0;
    var_6._id_01AB = var_0;
    var_6._id_0278 = var_0._id_0278;
    var_6._id_250E = 0;
    var_6._id_3B85 = var_1;
    var_6._id_1702 = var_2;
    var_6._id_09AC = var_3;
    var_6._id_22A9 = var_4;
    var_6._id_002F = var_5;
    return var_6;
}

_id_3B6A( var_0 )
{
    self endon( "gone" );
    self endon( "death" );
    self endon( "stopShooting" );
    var_1 = level._id_3A73;
    var_2 = var_1[0];
    var_3 = _func_005F( self._id_01A8 - self._id_09AC ) * level._id_05A7;
    var_3 = self._id_09AC + ( var_3[0], var_3[1], 0 );
    var_4 = _func_005F( self._id_01A8 - self._id_09AC ) * ( -1 * level._id_05A7 );
    var_4 = self._id_09AC + ( var_4[0], var_4[1], 0 );
    var_5 = _func_005F( var_4 - var_3 );
    var_6 = _func_0056( var_3, var_4 ) / ( var_0 / 0.05 );
    self._id_05A2 = ( var_3[0], var_3[1], var_2._id_01A8[2] - 128 );
    var_7 = var_5 * var_6;
    thread _id_0599();

    while ( var_0 > 0 )
    {
        var_8 = level._id_2EEE;

        for ( var_11 = _func_00B7( var_8 ); _func_0012( var_11 ); var_11 = _func_00B8( var_8, var_11 ) )
        {
            var_9 = var_8[var_11];

            if ( level._id_3D7E )
            {
                if ( var_9._id_0278 != self._id_01AB._id_0278 )
                {
                    var_10 = _func_0054( self._id_01A8, self._id_05A2, var_9._id_01A8 );

                    if ( _func_0057( var_10, var_9._id_01A8 ) < level._id_0596 * level._id_0596 )
                        _func_008C( var_10, level._id_0596, level._id_0594, level._id_0594, self, "MOD_RIFLE_BULLET", "a10_30mm_mp" );
                }

                continue;
            }

            var_10 = _func_0054( self._id_01A8, self._id_05A2, var_9._id_01A8 );

            if ( _func_0057( var_10, var_9._id_01A8 ) < level._id_0596 * level._id_0596 )
                _func_008C( var_10, level._id_0596, level._id_0594, level._id_0594, self, "MOD_RIFLE_BULLET", "a10_30mm_mp" );
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 2 )
        var_12 = self _meth_806E( "tag_gun" );

        for ( var_13 = 0; var_13 < 1; var_13++ )
            _func_00C1( "a10_30mm_mp", var_12, self._id_05A2 + ( _func_003D( -100, 100 ), _func_003D( -100, 100 ), 0 ), self._id_01AB );

        self._id_05A2 += ( var_7[0], var_7[1], 0 );
        var_0 -= 0.05;
        wait 0.05;
    }
}

_id_2DED()
{
    self endon( "gone" );
    self endon( "death" );
    self endon( "stopShooting" );

    for (;;)
    {
        var_0 = self _meth_806E( "tag_gun" );
        var_1 = self._id_05A2 - var_0;
        var_2 = _func_0064( var_1 );
        _func_007E( level._id_0591["bullet_rain"], var_0, var_1, var_2 );
        wait( level._id_0593 );
    }
}

_id_2788()
{
    var_0 = _func_002D( "script_origin", self _meth_806E( "tag_gun" ) );

    if ( !_func_0012( var_0 ) )
        return;

    var_0 _meth_800F( self, "tag_gun" );
    var_0 _meth_82DE( "pavelow_mg_loop" );
    _id_0362::_id_435E( "stopShooting", "gone", "death" );
    var_0 _meth_8026( "pavelow_mg_loop" );
    wait 0.5;
    var_0 _meth_802B();
}

_id_2787()
{
    self endon( "death" );
    self endon( "gone" );
    self endon( "stopShooting" );

    for (;;)
    {
        level thread _id_0362::_id_2DD4( "bullet_a10warthog_default", self._id_05A2 );
        wait( level._id_05A1 );
    }
}

_id_0599()
{
    self endon( "death" );
    self endon( "gone" );
    self endon( "stopShooting" );

    for (;;)
    {
        _func_00AA( "grenade_rumble", self._id_05A2 );
        _func_008F( level._id_059C, level._id_059B, self._id_05A2, level._id_0596 );
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( var_1 _id_0454::_id_246D() )
                continue;

            if ( _func_0055( self._id_05A2, var_1._id_01A8 ) > level._id_0598 )
                continue;

            if ( var_1 _meth_8083( self._id_05A2 ) )
                var_1 thread _id_0490::_id_141C( self._id_05A2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait( level._id_059A );
    }
}

_id_4404()
{
    self endon( "gone" );
    self waittill( "death" );
    thread _id_0597();
}

_id_0597()
{
    self endon( "gone" );

    if ( !_func_0012( self ) )
        return;

    wait( _func_003E( 0.5, 1.5 ) );
    _id_059D();
}

_id_059D()
{
    self notify( "explode" );
    _id_31BE();
}

_id_31BE()
{
    if ( _func_0012( self._id_250A ) )
        self._id_250A _meth_802B();

    if ( _func_0012( self._id_1869 ) )
        self._id_1869 _meth_802B();

    self _meth_802B();
}
