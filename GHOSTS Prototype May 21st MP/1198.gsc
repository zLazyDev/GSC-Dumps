
_id_21FD()
{
    var_0 = _func_00E0( "heli_start", "targetname" );
    var_1 = _func_00E0( "heli_loop_start", "targetname" );

    if ( !var_0.size && !var_1.size )
        return;

    level._id_208C = [];
    _id_2F80( "vehicle_apache_mp", "cobra" );
    _id_2F80( "vehicle_mi24p_hind_mp", "hind" );
    _id_2F80( "vehicle_pavelow", "pavelow" );
    _id_2F80( "vehicle_pavelow_opfor", "pavelow" );
    level._id_0ECD = undefined;
    level._id_207D = _func_00E0( "heli_start", "targetname" );
    level._id_2057 = _func_00E0( "heli_loop_start", "targetname" );
    level._id_2058 = _func_00E0( "heli_loop_start2", "targetname" );
    level._id_3C1F = _id_0362::_id_1E09( "strafe_path", "targetname" );
    level._id_2050 = _func_00E0( "heli_leave", "targetname" );
    level._id_2025 = _func_00E0( "heli_crash_start", "targetname" );
    level._id_205D = 5;
    level._id_205B = 2000;
    level._id_2029 = 0;
    level._id_2085 = 0.5;
    level._id_208A = 1.5;
    level._id_2089 = 60;
    level._id_208D = 3700;
    level._id_2083 = 5;
    level._id_2082 = 0.5;
    level._id_205C = 256;
    level._id_205E = 0.3;
    level._id_201D = 0.3;
    level._id_201F = 1000;
    level._id_201E = 4096;
    level._id_201C = 90;
    level._id_2043 = 0;
    level._id_0ECE["explode"]["death"] = [];
    level._id_0ECE["explode"]["large"] = _func_007D( "fx/explosions/helicopter_explosion_secondary_small" );
    level._id_0ECE["explode"]["medium"] = _func_007D( "fx/explosions/aerial_explosion" );
    level._id_0ECE["smoke"]["trail"] = _func_007D( "fx/smoke/smoke_trail_white_heli" );
    level._id_0ECE["fire"]["trail"]["medium"] = _func_007D( "fx/fire/fire_smoke_trail_L_emitter" );
    level._id_0ECE["fire"]["trail"]["large"] = _func_007D( "fx/fire/fire_smoke_trail_L" );
    level._id_0ECE["damage"]["light_smoke"] = _func_007D( "fx/smoke/smoke_trail_white_heli_emitter" );
    level._id_0ECE["damage"]["heavy_smoke"] = _func_007D( "fx/smoke/smoke_trail_black_heli_emitter" );
    level._id_0ECE["damage"]["on_fire"] = _func_007D( "fx/fire/fire_smoke_trail_L_emitter" );
    level._id_0ECE["light"]["left"] = _func_007D( "fx/misc/aircraft_light_wingtip_green" );
    level._id_0ECE["light"]["right"] = _func_007D( "fx/misc/aircraft_light_wingtip_red" );
    level._id_0ECE["light"]["belly"] = _func_007D( "fx/misc/aircraft_light_red_blink" );
    level._id_0ECE["light"]["tail"] = _func_007D( "fx/misc/aircraft_light_white_blink" );
    level._id_1A7E = _func_007D( "fx/treadfx/heli_dust_default" );
    level._id_1A7F = _func_007D( "fx/treadfx/heli_water" );
    _id_277D( "cobra", "fx/explosions/helicopter_explosion_cobra_low", ::_id_12CF );
    _id_066D( "cobra", "fx/explosions/aerial_explosion_cobra_low_mp" );
    _id_277D( "pavelow", "fx/explosions/helicopter_explosion_pavelow", ::_id_2D55 );
    _id_066D( "pavelow", "fx/explosions/aerial_explosion_pavelow_mp" );
    _id_277D( "mi28", "fx/explosions/helicopter_explosion_mi28_flying", ::_id_12CF );
    _id_066D( "mi28", "fx/explosions/aerial_explosion_mi28_flying_mp" );
    _id_277D( "hind", "fx/explosions/helicopter_explosion_hind_chernobyl", ::_id_12CF );
    _id_066D( "hind", "fx/explosions/aerial_explosion_hind_chernobyl_mp" );
    _id_277D( "apache", "fx/explosions/helicopter_explosion_apache", ::_id_12CF );
    _id_066D( "apache", "fx/explosions/aerial_explosion_apache_mp" );
    _id_277D( "littlebird", "fx/explosions/aerial_explosion_littlebird_mp", ::_id_12CF );
    _id_066D( "littlebird", "fx/explosions/aerial_explosion_littlebird_mp" );
    level._id_252A["helicopter"] = ::_id_4160;
    level._id_252A["helicopter_blackbox"] = ::_id_4161;
    level._id_252A["helicopter_flares"] = ::_id_4162;
    level._id_252A["helicopter_minigun"] = ::_id_4163;
    level._id_252A["helicopter_mk19"] = ::_id_4164;
    level._id_20A4["tracking"][0] = "ac130_fco_moreenemy";
    level._id_20A4["tracking"][1] = "ac130_fco_getthatguy";
    level._id_20A4["tracking"][2] = "ac130_fco_guyrunnin";
    level._id_20A4["tracking"][3] = "ac130_fco_gotarunner";
    level._id_20A4["tracking"][4] = "ac130_fco_personnelthere";
    level._id_20A4["tracking"][5] = "ac130_fco_rightthere";
    level._id_20A4["tracking"][6] = "ac130_fco_tracking";
    level._id_20A4["locked"][0] = "ac130_fco_lightemup";
    level._id_20A4["locked"][1] = "ac130_fco_takehimout";
    level._id_20A4["locked"][2] = "ac130_fco_nailthoseguys";
    level._id_25A8 = 0;
    _id_0454::_id_3050( "helicopter" );
}

_id_277D( var_0, var_1, var_2 )
{
    level._id_0ECE["explode"]["death"][var_0] = _func_007D( var_1 );
    level._id_267B[var_0] = var_2;
}

_id_066D( var_0, var_1 )
{
    level._id_0ECE["explode"]["air_death"][var_0] = _func_007D( var_1 );
}

_id_2D55()
{
    _func_007F( level._id_0ECE["light"]["left"], self, "tag_light_L_wing1" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["right"], self, "tag_light_R_wing1" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail2" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_cockpit01" );
}

_id_12CF()
{
    _func_007F( level._id_0ECE["light"]["left"], self, "tag_light_L_wing" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["right"], self, "tag_light_R_wing" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail" );
}

_id_4160( var_0, var_1 )
{
    return _id_3F6A( var_0, "helicopter" );
}

_id_4161( var_0, var_1 )
{
    return _id_3F6A( var_0, "blackbox" );
}

_id_4162( var_0, var_1 )
{
    return _id_3F6A( var_0, "flares" );
}

_id_4163( var_0, var_1 )
{
    if ( _func_0012( self._id_0148 ) && !_id_0454::_id_0536( "specialty_finalstand" ) )
    {
        self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_IN_LASTSTAND" );
        return 0;
    }

    return _id_3F6A( var_0, "minigun" );
}

_id_4164( var_0, var_1 )
{
    if ( _func_0012( self._id_0148 ) && !_id_0454::_id_0536( "specialty_finalstand" ) )
    {
        self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_IN_LASTSTAND" );
        return 0;
    }

    return _id_3F6A( var_0, "mk19" );
}

_id_3F6A( var_0, var_1 )
{
    var_2 = 1;

    if ( !level._id_3D7E )
    {
        if ( _func_0012( level._id_0A28 ) && _func_0012( level._id_07C4 ) )
            var_3 = 1;
        else if ( _func_0012( level._id_0A28 ) && level._id_0A28._id_01AB == self )
            var_3 = 1;
        else if ( _func_0012( level._id_07C4 ) && level._id_07C4._id_01AB == self )
            var_3 = 1;
        else
            var_3 = 0;
    }
    else if ( self._id_0278 == "allies" )
    {
        if ( _func_0012( level._id_07C4 ) )
            var_3 = 1;
        else
            var_3 = 0;
    }
    else if ( _func_0012( level._id_0A28 ) )
        var_3 = 1;
    else
        var_3 = 0;

    if ( _func_0012( level._id_0ECD ) && var_3 )
    {
        self _meth_80CA( &"KILLSTREAKS_HELI_IN_QUEUE" );

        if ( _func_0012( var_1 ) && var_1 != "helicopter" )
            var_4 = "helicopter_" + var_1;
        else
            var_4 = "helicopter";

        thread _id_04B6::_id_40DE();
        var_5 = _func_002D( "script_origin", ( 0, 0, 0 ) );
        var_5 _meth_82E8();
        var_5 thread _id_132B( self, "disconnect" );
        var_5._id_01C2 = self;
        var_5._id_266D = var_0;
        var_5._id_20C3 = var_1;
        var_5._id_3C23 = var_4;
        _id_0454::_id_304E( "helicopter", var_5 );
        var_6 = undefined;

        if ( !self _meth_80F6( _id_0362::_id_1D1D() ) )
            var_6 = _id_04B6::_id_1CC2();
        else
            var_6 = _id_0362::_id_1D1D();

        var_7 = _id_0454::_id_1D18( "helicopter_flares" );
        thread _id_04B6::_id_4358( var_7, var_6 );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    var_2 = 1;

    if ( _func_0012( var_1 ) && var_1 == "minigun" )
    {
        _id_0454::_id_37A8( "helicopter_" + var_1 );
        var_8 = _id_04B6::_id_22C7();

        if ( var_8 != "success" )
        {
            if ( var_8 != "disconnect" )
                _id_0454::_id_0F50();

            return 0;
        }

        if ( _func_0012( level._id_0ECD ) )
        {
            _id_0454::_id_0F50();
            self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
            return 0;
        }
        else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
        {
            _id_0454::_id_0F50();
            self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
            return 0;
        }
    }

    _id_3B7A( var_0, var_1 );
    return 1;
}

_id_132B( var_0, var_1 )
{
    self endon( "death" );
    var_0 waittill( var_1 );
    self _meth_802B();
}

_id_3B7A( var_0, var_1 )
{
    _id_0454::_id_21DB();
    var_2 = undefined;
    var_3 = undefined;

    if ( !_func_0012( var_1 ) )
        var_1 = "";

    switch ( var_1 )
    {
        case "flares":
            thread _id_2D56();
            var_4 = "helicopter_flares";
            break;
        case "minigun":
            var_4 = "helicopter_minigun";
            break;
        default:
            var_4 = "helicopter";
            break;
    }

    var_5 = self._id_01BC["team"];

    if ( self._id_01BC["team"] == "allies" )
    {
        if ( _func_0012( level._id_0A28 ) && level._id_0A28._id_008D < level._id_0A28._id_0163 )
            var_2 = level._id_0A28._id_3B83;
    }

    if ( _func_0012( var_2 ) )
    {
        while ( !_func_0012( var_3 ) || var_3 != var_2 )
            var_3 = level._id_207D[_func_003B( level._id_207D.size )];
    }
    else
        var_3 = level._id_207D[_func_003B( level._id_207D.size )];

    _id_044A::_id_26FD( var_4, self._id_01A8 );
    thread _id_2086( var_0, self, var_3, self._id_01BC["team"], var_1 );
}

_id_2F80( var_0, var_1 )
{
    level._id_208C[var_0] = var_1;
    level._id_0F6B = [];
    level._id_0F6B["cobra_Hellfire"] = "projectile_hellfire_missile";
    level._id_2069["allies"]["hit"] = "cobra_helicopter_hit";
    level._id_2069["allies"]["hitsecondary"] = "cobra_helicopter_secondary_exp";
    level._id_2069["allies"]["damaged"] = "cobra_helicopter_damaged";
    level._id_2069["allies"]["spinloop"] = "cobra_helicopter_dying_loop";
    level._id_2069["allies"]["spinstart"] = "cobra_helicopter_dying_layer";
    level._id_2069["allies"]["crash"] = "cobra_helicopter_crash";
    level._id_2069["allies"]["missilefire"] = "weap_cobra_missile_fire";
    level._id_2069["axis"]["hit"] = "cobra_helicopter_hit";
    level._id_2069["axis"]["hitsecondary"] = "cobra_helicopter_secondary_exp";
    level._id_2069["axis"]["damaged"] = "cobra_helicopter_damaged";
    level._id_2069["axis"]["spinloop"] = "cobra_helicopter_dying_loop";
    level._id_2069["axis"]["spinstart"] = "cobra_helicopter_dying_layer";
    level._id_2069["axis"]["crash"] = "cobra_helicopter_crash";
    level._id_2069["axis"]["missilefire"] = "weap_cobra_missile_fire";
}

_id_2047()
{
    var_0 = self._id_0278;

    if ( level._id_2A31 )
        var_0 = "axis";

    return var_0;
}

_id_39F7( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_00E4( var_0, var_1, var_2, var_3, var_4 );

    if ( !_func_0012( var_5 ) )
        return undefined;

    var_5._id_208B = level._id_208C[var_4];
    var_5 thread [[ level._id_267B[var_5._id_208B] ]]();
    var_5 _id_06CC();
    var_5._id_44F7 = ( 0, 0, var_5 _meth_806E( "tag_origin" )[2] - var_5 _meth_806E( "tag_ground" )[2] );
    var_5._id_09B7 = _func_00E7( var_5, level._id_201F, level._id_201E );
    return var_5;
}

_id_20BD( var_0, var_1 )
{
    self endon( "disconnect" );
    var_1 endon( "helicopter_done" );
    thread _id_0454::_id_3D8C( "used_helicopter_minigun", self );
    self _meth_814A( "black_bw", 0 );
    _id_0454::_id_0532( "heli_remote_mp" );
    self _meth_80F7( "heli_remote_mp" );
    self _meth_814A( game["thermal_vision"], 6 );
    self _meth_8031();
    self _meth_8034();
    thread _id_3DC8( var_1 );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    var_1 _meth_81B2( self );
    self _meth_8016( var_1, "tag_player", 1.0, 180, 180, 0, 180, 1 );
    var_1._id_1F37 = self;
    self._id_20BE = var_0;
    thread _id_1705( var_1 );
    thread _id_4482( var_1 );

    for (;;)
    {
        var_1 waittill( "turret_fire" );
        var_1 _meth_81B1();
        _func_008F( 0.2, 1, var_1._id_01A8, 1000 );
    }
}

_id_3DC8( var_0 )
{
    var_0 endon( "helicopter_done" );

    if ( _id_0454::_id_1CF4( "ac130_thermal_enabled", 1 ) == 0 )
        return;

    var_1 = 0;
    self _meth_814A( level._id_05D2._id_174C, 1 );
    self._id_25F8 = level._id_05D2._id_174C;
    self _meth_8033();
    self _meth_8150( "switch thermal", "+usereload" );
    self _meth_8150( "switch thermal", "+activate" );

    for (;;)
    {
        self waittill( "switch thermal" );

        if ( !var_1 )
        {
            self _meth_814A( level._id_05D2._id_3DC6, 0.62 );
            self._id_25F8 = level._id_05D2._id_3DC6;
            self _meth_8031();
        }
        else
        {
            self _meth_814A( level._id_05D2._id_174C, 0.51 );
            self._id_25F8 = level._id_05D2._id_174C;
            self _meth_8033();
        }

        var_1 = !var_1;
    }
}

_id_4482( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "helicopter_done" );

    if ( !_func_0012( level._id_20C2 ) )
    {
        level._id_20C2 = _func_002D( "script_origin", ( 0, 0, 0 ) );
        level._id_20C2 _meth_82E8();
    }

    for (;;)
    {
        var_1 = _func_0030( self _meth_8023(), self _meth_8023() + _func_0066( self _meth_8104() ) * 100000, 1, self );
        level._id_20C2._id_01A8 = var_1["position"];
        var_2 = [];
        var_3 = [];
        var_4 = level._id_2EEE;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];

            if ( !_func_00E5( var_5 ) )
                continue;

            if ( level._id_3D7E && var_5._id_0278 == self._id_0278 )
                continue;

            if ( var_5 == self )
                continue;

            if ( var_5 _id_0454::_id_0536( "specialty_blindeye" ) )
                continue;

            if ( _func_0012( var_5._id_3A7B ) && ( _func_0020() - var_5._id_3A7B ) / 1000 <= 5 )
                continue;

            var_5._id_3164 = 1;

            if ( !_func_0031( self _meth_8023(), var_5._id_01A8 + ( 0, 0, 32 ), 0, var_0 ) )
            {
                var_3[var_3.size] = var_5;
                continue;
            }

            var_2[var_2.size] = var_5;
        }

        __asm_var_clear( 6 )
        __asm_var_clear( 4 )
        var_7 = [];
        var_7 = var_2;
        var_8 = var_3;

        for ( var_10 = _func_00B7( var_8 ); _func_0012( var_10 ); var_10 = _func_00B8( var_8, var_10 ) )
        {
            var_9 = var_8[var_10];
            var_2[var_2.size] = var_9;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_7.size != 0 )
        {
            var_11 = _func_00B9( var_7, var_1["position"] );

            if ( _func_0055( var_11[0]._id_01A8, var_1["position"] ) < 384 && var_11[0] _meth_8083( var_1["position"] ) )
            {
                self _meth_8158( var_11[0] );
                _id_20A4( "locked" );
            }
            else
            {
                self _meth_8157( var_11[0] );
                _id_20A4( "tracking" );
            }
        }
        else
            self _meth_8159();

        wait 0.05;
    }
}

_id_20A4( var_0 )
{
    if ( _func_0020() - level._id_25A8 < 6000 )
        return;

    level._id_25A8 = _func_0020();
    var_1 = _func_003B( level._id_20A4[var_0].size );
    var_2 = level._id_20A4[var_0][var_1];
    var_3 = _id_0495::_id_1E2E( self._id_0278 ) + var_2;
    self _meth_812A( var_3 );
}

_id_1703( var_0 )
{
    self _meth_80A1();
    self _meth_8033();
    self _meth_8035();
    self _meth_8011();
    self _meth_80F7( _id_0362::_id_1D1D() );
    _id_0454::_id_0F50();

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 1 );

    self _meth_814A( game["thermal_vision"], 0 );

    if ( _func_0012( var_0 ) )
    {
        var_1 = _id_0454::_id_1D18( "helicopter_minigun" );
        self _meth_80F1( var_1 );
        var_0 _meth_81B3( self );
    }

    self notify( "heliPlayer_removed" );
}

_id_1705( var_0 )
{
    self endon( "disconnect" );
    var_0 waittill( "helicopter_done" );
    _id_1703( var_0 );
}

_id_40B6( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_3._id_41B9 = [];
        var_3._id_2ABC = 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_5 = level._id_2EEE;

    for ( var_9 = _func_00B7( var_5 ); _func_0012( var_9 ); var_9 = _func_00B8( var_5, var_9 ) )
    {
        var_6 = var_5[var_9];

        if ( !_func_00E5( var_6 ) )
            continue;

        if ( var_6._id_0278 == self._id_0278 )
            continue;

        var_7 = var_0;

        for ( var_8 = _func_00B7( var_7 ); _func_0012( var_8 ); var_8 = _func_00B8( var_7, var_8 ) )
        {
            var_3 = var_7[var_8];

            if ( _func_0057( var_6._id_01A8, var_3._id_01A8 ) > 1048576 )
                continue;

            var_3._id_41B9[var_3._id_41B9.size] = var_6;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_10 = var_0[0];
    var_11 = var_0;

    for ( var_15 = _func_00B7( var_11 ); _func_0012( var_15 ); var_15 = _func_00B8( var_11, var_15 ) )
    {
        var_3 = var_11[var_15];
        var_12 = _func_00DF( var_3._id_0275, "targetname" );
        var_13 = var_3._id_41B9;

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_6 = var_13[var_14];
            var_3._id_2ABC += 1;

            if ( _func_0031( var_6._id_01A8 + ( 0, 0, 32 ), var_12._id_01A8, 0, var_6 ) )
                var_3._id_2ABC += 3;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 1 )

        if ( var_3._id_2ABC > var_10._id_2ABC )
            var_10 = var_3;
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    return _func_00DF( var_10._id_0275, "targetname" );
}

_id_2086( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_2._id_01A8;
    var_6 = var_2._id_002F;

    switch ( var_4 )
    {
        case "minigun":
            var_7 = "cobra_minigun_mp";

            if ( var_1._id_0278 == "allies" )
                var_8 = "vehicle_apache_mp";
            else
                var_8 = "vehicle_mi-28_mp";

            break;
        case "flares":
            var_7 = "pavelow_mp";

            if ( var_1._id_0278 == "allies" )
                var_8 = "vehicle_pavelow";
            else
                var_8 = "vehicle_pavelow_opfor";

            break;
        default:
            var_7 = "cobra_mp";

            if ( var_1._id_0278 == "allies" )
                var_8 = "vehicle_apache_mp";
            else
                var_8 = "vehicle_apache_mp";

            break;
    }

    var_9 = _id_39F7( var_1, var_5, var_6, var_7, var_8 );

    if ( !_func_0012( var_9 ) )
        return;

    level._id_0ECD = var_9;

    if ( var_3 == "allies" )
        level._id_07C4 = var_9;
    else
        level._id_0A28 = var_9;

    var_9._id_20C3 = var_4;
    var_9._id_266D = var_0;
    var_9._id_0278 = var_3;
    var_9._id_01BC["team"] = var_3;
    var_9._id_01AB = var_1;
    var_9 _meth_8372( var_1 );
    var_9._id_3557 = undefined;
    var_9._id_3B83 = var_2;
    var_9._id_337D = 0;

    if ( var_4 == "flares" )
        var_9._id_0163 = level._id_205B * 2;
    else
        var_9._id_0163 = level._id_205B;

    var_9._id_3D6B = level._id_2085;
    var_9._id_2FC5 = undefined;
    var_9._id_3555 = undefined;
    var_9._id_0989 = undefined;
    var_9._id_11BA = "ok";
    var_9 _id_0362::_id_2776( var_3 );
    var_9._id_168F = 0;

    if ( var_4 == "flares" || var_4 == "minigun" )
        var_9 thread _id_203A();

    var_9 thread _id_2052( var_1 );
    var_9 thread _id_2051( var_1 );
    var_9 thread _id_2053( var_1 );
    var_9 thread _id_2026();
    var_9 thread _id_204C();
    var_9 thread _id_2031();
    var_9 endon( "helicopter_done" );
    var_9 endon( "crashing" );
    var_9 endon( "leaving" );
    var_9 endon( "death" );

    if ( var_4 == "minigun" )
    {
        var_1 thread _id_20BD( var_0, var_9 );
        var_9 thread _id_2054( var_1 );
    }

    var_10 = _func_00E0( "heli_attack_area", "targetname" );
    var_11 = undefined;

    if ( var_9._id_0278 == "axis" && level._id_2058.size )
    {
        if ( _func_0012( level._id_07C4 ) )
            var_11 = level._id_2058[_func_003B( level._id_2058.size )];
        else
            var_11 = level._id_2057[_func_003B( level._id_2057.size )];
    }
    else if ( var_9._id_0278 == "allies" && level._id_2058.size )
    {
        if ( _func_0012( level._id_0A28 ) )
            var_11 = level._id_2058[_func_003B( level._id_2058.size )];
        else
            var_11 = level._id_2057[_func_003B( level._id_2057.size )];
    }
    else
        var_11 = level._id_2057[_func_003B( level._id_2057.size )];

    switch ( var_4 )
    {
        case "minigun":
            var_9 thread _id_2084();
            var_9 _id_203E( var_2 );
            var_9 thread _id_2055( 40.0 );

            if ( var_10.size )
                var_9 thread _id_203F( var_10 );
            else
                var_9 thread _id_203D( var_11 );

            break;
        case "flares":
            var_9 thread _id_277C();
            thread _id_0454::_id_3D8C( "used_helicopter_flares", var_1 );
            var_9 _id_203E( var_2 );
            var_9 thread _id_2055( 60.0 );
            var_9 thread _id_203D( var_11 );
            break;
        default:
            var_9 thread _id_0982();
            var_9 thread _id_2084();
            var_9 thread _id_205A();
            var_9 _id_203E( var_2 );
            var_9 thread _id_2055( 60.0 );
            var_9 thread _id_203D( var_11 );
            break;
    }
}

_id_277C()
{
    self endon( "death" );
    self endon( "helicopter_done" );
    wait 0.5;
    var_0 = _func_000D( "misc_turret", self._id_01A8, "pavelow_minigun_mp" );
    var_0._id_266D = self._id_266D;
    var_0 _meth_800F( self, "tag_gunner_left", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 _meth_802C( "weapon_minigun" );
    var_0._id_01AB = self._id_01AB;
    var_0._id_0278 = self._id_0278;
    var_0 _meth_805D();
    var_0._id_01BC["team"] = self._id_0278;
    var_0._id_250A = self;
    self._id_28A9 = var_0;
    self._id_28A9 _meth_8064( 0 );
    var_0 = _func_000D( "misc_turret", self._id_01A8, "pavelow_minigun_mp" );
    var_0._id_266D = self._id_266D;
    var_0 _meth_800F( self, "tag_gunner_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_0 _meth_802C( "weapon_minigun" );
    var_0._id_01AB = self._id_01AB;
    var_0._id_0278 = self._id_0278;
    var_0 _meth_805D();
    var_0._id_01BC["team"] = self._id_0278;
    var_0._id_250A = self;
    self._id_28AA = var_0;
    self._id_28AA _meth_8064( 0 );

    if ( level._id_3D7E )
    {
        self._id_28A9 _meth_805A( self._id_0278 );
        self._id_28AA _meth_805A( self._id_0278 );
    }

    self._id_28A9 _meth_82FB( "auto_nonai" );
    self._id_28AA _meth_82FB( "auto_nonai" );
    self._id_28A9 _meth_804E( self._id_01AB );
    self._id_28AA _meth_804E( self._id_01AB );
    self._id_28A9 _meth_8050( 0 );
    self._id_28AA _meth_8050( 0 );
    self._id_28A9._id_0ECD = self;
    self._id_28AA._id_0ECD = self;
    self._id_28A9 thread _id_3588();
    self._id_28AA thread _id_3588();
    thread _id_1339();
}

_id_1339()
{
    self waittill( "helicopter_done" );
    self._id_28AA _meth_802B();
    self._id_28A9 _meth_802B();
}

_id_3588()
{
    self endon( "death" );
    self endon( "helicopter_done" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "turretstatechange" );

        if ( self _meth_8046() && !self._id_0ECD._id_168F )
        {
            thread _id_358B();
            continue;
        }

        thread _id_358C();
    }
}

_id_358B()
{
    self endon( "death" );
    self endon( "stop_shooting" );
    self endon( "leaving" );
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

            if ( _func_0012( var_7 ) && ( !_func_0012( var_7._id_3A7B ) || ( _func_0020() - var_7._id_3A7B ) / 1000 > 5 ) )
                self _meth_804C();

            wait( var_0 );
        }

        wait( _func_003E( var_3, var_4 ) );
    }
}

_id_358C()
{
    self notify( "stop_shooting" );
}

_id_2031()
{
    var_0 = self _meth_807B();
    _id_0362::_id_435E( "death", "crashing", "leaving" );
    _id_31D8( var_0 );
    self notify( "helicopter_done" );
    self notify( "helicopter_removed" );
    var_1 = undefined;
    var_2 = _id_0454::_id_3052( "helicopter" );

    if ( !_func_0012( var_2 ) )
        level._id_0ECD = undefined;
    else
    {
        var_1 = var_2._id_01C2;
        var_3 = var_2._id_266D;
        var_4 = var_2._id_3C23;
        var_5 = var_2._id_20C3;
        var_2 _meth_802B();

        if ( _func_0012( var_1 ) && ( var_1._id_0201 == "playing" || var_1._id_0201 == "dead" ) )
        {
            var_1 _id_04B6::_id_4158( var_4, 1 );
            var_1 _id_3B7A( var_3, var_5 );
            return;
        }

        level._id_0ECD = undefined;
    }
}

_id_2084()
{
    self notify( "heli_targeting" );
    self endon( "heli_targeting" );
    self endon( "death" );
    self endon( "helicopter_done" );

    for (;;)
    {
        var_0 = [];
        self._id_2FC5 = undefined;
        self._id_3555 = undefined;
        var_1 = level._id_2EEE;
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];
            wait 0.05;

            if ( !_id_0E03( var_3 ) )
                continue;

            var_0[var_0.size] = var_3;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_0.size )
        {
            for ( var_5 = _id_1C60( var_0 ); !_func_0012( var_5 ); var_5 = _id_1C60( var_0 ) )
                wait 0.05;

            self._id_2FC5 = var_5;
            self notify( "primary acquired" );
        }

        if ( !level._id_3D7E )
        {
            if ( _func_0012( level._id_07C4 ) && level._id_07C4 != self )
            {
                self notify( "secondary acquired" );
                self._id_3555 = level._id_07C4;
            }
            else if ( _func_0012( level._id_0A28 ) && level._id_0A28 != self )
            {
                self notify( "secondary acquired" );
                self._id_3555 = level._id_07C4;
            }
        }
        else if ( self._id_0278 == "axis" )
        {
            if ( _func_0012( level._id_07C4 ) && level._id_07C4 != self )
            {
                self notify( "secondary acquired" );
                self._id_3555 = level._id_07C4;
            }
        }
        else if ( self._id_0278 == "allies" )
        {
            if ( _func_0012( level._id_0A28 ) && level._id_0A28 != self )
            {
                self notify( "secondary acquired" );
                self._id_3555 = level._id_0A28;
            }
        }

        if ( _func_0012( self._id_2FC5 ) )
        {
            _id_1910( self._id_2FC5 );
            continue;
        }

        wait 0.25;
    }
}

_id_0E03( var_0 )
{
    var_1 = 1;

    if ( !_func_00E5( var_0 ) || var_0._id_0201 != "playing" )
        return 0;

    if ( self._id_20C3 == "remote_mortar" )
    {
        if ( var_0 _meth_8084( self._id_01A8, self ) < 1 )
            return 0;
    }

    if ( _func_0055( var_0._id_01A8, self._id_01A8 ) > level._id_208D && ( !_func_0012( self._id_337D ) || !self._id_337D ) )
        return 0;

    if ( level._id_3D7E && var_0._id_01BC["team"] == self._id_0278 && ( !_func_0012( self._id_337D ) || !self._id_337D ) )
        return 0;

    if ( var_0 == self._id_01AB )
        return 0;

    if ( _func_0012( var_0._id_3A7B ) && ( _func_0020() - var_0._id_3A7B ) / 1000 <= 5 )
        return 0;

    if ( var_0 _id_0454::_id_0536( "specialty_blindeye" ) )
        return 0;

    var_2 = self._id_01A8 + ( 0, 0, -160 );
    var_3 = _func_0066( self._id_002F );
    var_4 = var_2 + 144 * var_3;

    if ( var_0 _meth_8084( var_4, self ) < level._id_2082 )
        return 0;

    return var_1;
}

_id_1C60( var_0 )
{
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2 ) )
            continue;

        _id_409F( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = 0;
    var_5 = undefined;
    var_6 = _func_00E0( "minimap_corner", "targetname" );
    var_7 = var_0;

    for ( var_10 = _func_00B7( var_7 ); _func_0012( var_10 ); var_10 = _func_00B8( var_7, var_10 ) )
    {
        var_2 = var_7[var_10];

        if ( !_func_0012( var_2 ) )
            continue;

        if ( var_6.size == 2 )
        {
            var_8 = var_6[0]._id_01A8;
            var_9 = var_6[0]._id_01A8;

            if ( var_6[1]._id_01A8[0] > var_9[0] )
                var_9 = ( var_6[1]._id_01A8[0], var_9[1], var_9[2] );
            else
                var_8 = ( var_6[1]._id_01A8[0], var_8[1], var_8[2] );

            if ( var_6[1]._id_01A8[1] > var_9[1] )
                var_9 = ( var_9[0], var_6[1]._id_01A8[1], var_9[2] );
            else
                var_8 = ( var_8[0], var_6[1]._id_01A8[1], var_8[2] );

            if ( var_2._id_01A8[0] < var_8[0] || var_2._id_01A8[0] > var_9[0] || var_2._id_01A8[1] < var_8[1] || var_2._id_01A8[1] > var_9[1] )
                continue;
        }

        if ( var_2._id_3DDA < var_4 )
            continue;

        if ( !_func_0031( var_2._id_01A8 + ( 0, 0, 32 ), self._id_01A8, 0, self ) )
        {
            wait 0.05;
            continue;
        }

        var_4 = var_2._id_3DDA;
        var_5 = var_2;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_5;
}

_id_409F( var_0 )
{
    var_0._id_3DDA = 0;
    var_1 = _func_0055( var_0._id_01A8, self._id_01A8 );
    var_0._id_3DDA += ( level._id_208D - var_1 ) / level._id_208D * 100;

    if ( _func_0012( self._id_0989 ) && var_0 == self._id_0989 )
        var_0._id_3DDA += 100;

    var_0._id_3DDA += var_0._id_01EF * 4;

    if ( _func_0012( var_0._id_08AB ) )
        var_0._id_3DDA -= var_0._id_08AB;

    if ( var_0._id_3DDA <= 0 )
        var_0._id_3DDA = 1;
}

_id_2065()
{
    self _meth_81A8();
    self _meth_81A6();
    self _meth_8187( 60, 25 );
    self _meth_8196( 75, 45, 45 );
    self _meth_8198( 30, 30 );
    self _meth_81A3( 256 );
    self _meth_819A( 0.9 );
}

_id_06AE( var_0 )
{
    self endon( "death" );
    self._id_30F8 += var_0;
    wait 4.0;
    self._id_30F8 -= var_0;
}

_id_2026( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self._id_010C = 999999;
    self._id_008D = 0;
    self._id_30F8 = 0;

    if ( !_func_0012( var_0 ) )
        var_0 = "generic";

    for (;;)
    {
        self waittill( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

        if ( !_func_0012( var_2 ) )
            var_2 = self._id_0989;

        if ( _func_0012( self._id_01AB ) && var_2 == self._id_01AB && var_0 == "heli_sniper" )
            continue;

        if ( _func_0012( var_2._id_0EF0 ) && var_2._id_0EF0 == "worldspawn" )
            continue;
        else if ( var_2 == self )
            continue;

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_2 ) )
            continue;

        self._id_0989 = var_2;
        var_11 = var_1;

        if ( _func_00F1( var_2 ) )
        {
            var_2 _id_0471::_id_40C6( "" );

            if ( var_5 == "MOD_RIFLE_BULLET" || var_5 == "MOD_PISTOL_BULLET" )
            {
                if ( self._id_20C3 == "flares" )
                    var_11 *= level._id_201D;

                if ( var_2 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                    var_11 += var_1 * level._id_08D0;
            }
        }

        if ( _func_0012( var_2._id_01AB ) && _func_00F1( var_2._id_01AB ) )
            var_2._id_01AB _id_0471::_id_40C6( "helicopter" );

        if ( _func_0012( var_10 ) )
        {
            switch ( var_10 )
            {
                case "javelin_mp":
                case "stinger_mp":
                case "remotemissile_projectile_mp":
                case "ac130_40mm_mp":
                case "ac130_105mm_mp":
                case "remote_mortar_missile_mp":
                    self._id_254D = 1;
                    var_11 = self._id_0163 + 1;
                    break;
                case "sam_projectile_mp":
                    self._id_254D = 1;

                    switch ( self._id_20C3 )
                    {
                        case "osprey":
                        case "flares":
                        case "osprey_gunner":
                            var_11 = self._id_0163 * 0.07;
                            break;
                        case "littlebird":
                        case "helicopter":
                            var_11 = self._id_0163 * 0.09;
                            break;
                    }

                    break;
                case "emp_grenade_mp":
                    var_11 = 0;
                    thread _id_202E();
                    break;
                case "osprey_player_minigun_mp":
                    self._id_254D = 0;
                    var_11 *= 2;
                    break;
            }

            _id_04B6::_id_252B( var_2, var_10, self );
        }

        self._id_008D += var_11;
        thread _id_06AE( var_11 );

        if ( self._id_008D >= self._id_0163 )
        {
            if ( level._id_3D7E && self._id_0278 != var_2._id_0278 || !level._id_3D7E )
            {
                var_12 = undefined;

                if ( _func_0012( var_2._id_01AB ) && ( !_func_0012( self._id_01AB ) || var_2._id_01AB != self._id_01AB ) )
                    var_12 = var_2._id_01AB;
                else if ( !_func_0012( var_2._id_01AB ) && var_2._id_0061 == "script_vehicle" )
                    return;
                else if ( !_func_0012( self._id_01AB ) || var_2 != self._id_01AB )
                    var_12 = var_2;

                if ( _func_0012( var_12 ) )
                {
                    var_12 notify( "destroyed_helicopter" );

                    switch ( self._id_20C3 )
                    {
                        case "flares":
                            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_PAVELOW" );
                            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter_flares", var_12 );
                            var_13 = 400;
                            break;
                        case "minigun":
                            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_MINIGUNNER" );
                            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter_minigun", var_12 );
                            var_13 = 300;
                            break;
                        case "osprey":
                        case "osprey_gunner":
                            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_OSPREY" );
                            thread _id_0454::_id_3D8C( "callout_destroyed_osprey", var_12 );
                            var_13 = 300;
                            break;
                        case "littlebird":
                            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_LITTLE_BIRD" );
                            thread _id_0454::_id_3D8C( "callout_destroyed_little_bird", var_12 );
                            var_13 = 200;
                        default:
                            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_HELICOPTER" );
                            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter", var_12 );
                            var_13 = 200;
                            break;
                    }

                    var_12 thread _id_048D::_id_1EAD( "kill", var_13, var_10, var_5 );
                    thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_12, var_1, var_5, var_10 );
                }
            }
        }
    }
}

_id_202E()
{
    self notify( "heli_EMPGrenaded" );
    self endon( "heli_EMPGrenaded" );
    self endon( "death" );
    self endon( "leaving" );
    self endon( "crashing" );
    self._id_01AB endon( "disconnect" );
    level endon( "game_ended" );
    self._id_168F = 1;

    if ( _func_0012( self._id_28A9 ) )
        self._id_28A9 notify( "stop_shooting" );

    if ( _func_0012( self._id_28AA ) )
        self._id_28AA notify( "stop_shooting" );

    wait 3.5;
    self._id_168F = 0;

    if ( _func_0012( self._id_28A9 ) )
        self._id_28A9 notify( "turretstatechange" );

    if ( _func_0012( self._id_28AA ) )
        self._id_28AA notify( "turretstatechange" );
}

_id_204C()
{
    self endon( "death" );
    self endon( "leaving" );
    self endon( "crashing" );
    self._id_11BA = "ok";
    self._id_25E5 = "ok";
    self _meth_8324( 3 );
    var_0 = 3;
    self _meth_8324( var_0 );

    for (;;)
    {
        if ( self._id_008D >= self._id_0163 * 0.33 && var_0 == 3 )
        {
            var_0 = 2;
            self _meth_8324( var_0 );
            self._id_11BA = "light smoke";
            _func_007F( level._id_0ECE["damage"]["light_smoke"], self, "tag_engine_left" );
        }
        else if ( self._id_008D >= self._id_0163 * 0.66 && var_0 == 2 )
        {
            var_0 = 1;
            self _meth_8324( var_0 );
            self._id_11BA = "heavy smoke";
            _func_0080( level._id_0ECE["damage"]["light_smoke"], self, "tag_engine_left" );
            _func_007F( level._id_0ECE["damage"]["heavy_smoke"], self, "tag_engine_left" );
        }
        else if ( self._id_008D > self._id_0163 )
        {
            var_0 = 0;
            self _meth_8324( var_0 );
            _func_0080( level._id_0ECE["damage"]["heavy_smoke"], self, "tag_engine_left" );

            if ( _func_0012( self._id_254D ) && self._id_254D )
                thread _id_2033( 1 );
            else
            {
                _func_007F( level._id_0ECE["damage"]["on_fire"], self, "tag_engine_left" );
                thread _id_2022();
            }
        }

        wait 0.05;
    }
}

_id_2022()
{
    self notify( "crashing" );
    self _meth_81AF();
    var_0 = level._id_2025[_func_003B( level._id_2025.size )];

    if ( _func_0012( self._id_28A9 ) )
        self._id_28A9 notify( "stop_shooting" );

    if ( _func_0012( self._id_28AA ) )
        self._id_28AA notify( "stop_shooting" );

    thread _id_206C( 180 );
    thread _id_2066();
    _id_203E( var_0 );
    thread _id_2033();
}

_id_2066()
{
    var_0 = _id_2047();
    _func_007F( level._id_0ECE["explode"]["large"], self, "tag_engine_left" );
    self _meth_82D3( level._id_2069[var_0]["hitsecondary"] );
    wait 3.0;

    if ( !_func_0012( self ) )
        return;

    _func_007F( level._id_0ECE["explode"]["large"], self, "tag_engine_left" );
    self _meth_82D3( level._id_2069[var_0]["hitsecondary"] );
}

_id_206C( var_0 )
{
    self endon( "death" );
    var_1 = _id_2047();
    self _meth_82D3( level._id_2069[var_1]["hit"] );
    thread _id_3AA0();
    self _meth_8196( var_0, var_0, var_0 );

    while ( _func_0012( self ) )
    {
        self _meth_81A7( self._id_002F[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_3AA0()
{
    self endon( "death" );
    wait 0.25;
    var_0 = _id_2047();
    self _meth_8026();
    wait 0.05;
    self _meth_82DE( level._id_2069[var_0]["spinloop"] );
    wait 0.05;
    self _meth_82DE( level._id_2069[var_0]["spinstart"] );
}

_id_2033( var_0 )
{
    self notify( "death" );

    if ( _func_0012( var_0 ) && _func_0012( level._id_0ECE["explode"]["air_death"][self._id_208B] ) )
    {
        var_1 = self _meth_806F( "tag_deathfx" );
        _func_007E( level._id_0ECE["explode"]["air_death"][self._id_208B], self _meth_806E( "tag_deathfx" ), _func_0066( var_1 ), _func_0064( var_1 ) );
    }
    else
    {
        var_2 = self._id_01A8;
        var_3 = self._id_01A8 + ( 0, 0, 1 ) - self._id_01A8;
        _func_007E( level._id_0ECE["explode"]["death"][self._id_208B], var_2, var_3 );
    }

    var_4 = _id_2047();
    self _meth_82D3( level._id_2069[var_4]["crash"] );
    wait 0.05;

    if ( _func_0012( self._id_250A ) )
        self._id_250A _meth_802B();

    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_18F9( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    var_3 = undefined;
    var_4 = undefined;
    var_5 = "cobra_20mm_mp";
    var_6 = [];

    switch ( var_0 )
    {
        case "ffar":
            var_3 = "cobra_FFAR_mp";
            var_6[0] = "tag_flash";
            break;
        default:
            break;
    }

    var_7 = 4;
    var_8 = 2;
    self _meth_81B0( var_3 );
    var_9 = -1;

    for ( var_10 = 0; var_10 < var_1; var_10++ )
    {
        var_9++;

        if ( var_9 >= var_6.size )
            var_9 = 0;

        if ( var_2._id_008D >= var_2._id_0163 )
            break;

        self _meth_81B0( "cobra_FFAR_mp" );

        if ( _func_0012( var_2 ) )
        {
            var_11 = self _meth_81B1( var_6[var_9], var_2 );
            var_11 _meth_8088();
            var_11 _meth_8085( var_2 );
        }
        else
        {
            var_11 = self _meth_81B1( var_6[var_9] );
            var_11 _meth_8088();
            var_11 _meth_8085( var_2 );
        }

        if ( var_10 < var_1 - 1 )
            wait( _func_003D( var_8, var_7 ) );
    }
}

_id_0E8A()
{
    if ( !_func_0012( self._id_01AB ) || !_func_0012( self._id_01AB._id_01BC["team"] ) || self._id_01AB._id_01BC["team"] != self._id_0278 )
    {
        thread _id_204F();
        return 0;
    }

    return 1;
}

_id_2052( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 waittill( "disconnect" );
    thread _id_204F();
}

_id_2051( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );

    if ( _id_0454::_id_0BF7() )
        return;

    var_0 _id_0362::_id_435E( "joined_team", "joined_spectators" );
    thread _id_204F();
}

_id_2054( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 waittill( "spawned" );
    thread _id_204F();
}

_id_2053( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    level waittill( "game_ended" );
    thread _id_204F();
}

_id_2055( var_0 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    _id_047D::_id_4349( var_0 );
    thread _id_204F();
}

_id_0982()
{
    thread _id_0980();
}

_id_0980()
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    for (;;)
    {
        if ( _func_0012( self._id_3555 ) )
        {
            self._id_3555._id_08AB = undefined;
            self._id_2902 = self._id_3555;
            var_0 = 0;

            while ( _func_0012( self._id_2902 ) && _func_00E5( self._id_2902 ) && self._id_2902._id_008D < self._id_2902._id_0163 )
            {
                if ( _id_28F9( self._id_2902 ) )
                    thread _id_28F8( self._id_2902, level._id_205D );
                else
                    break;

                self waittill( "missile ready" );

                if ( !_func_0012( self._id_3555 ) || _func_0012( self._id_3555 ) && self._id_2902 != self._id_3555 || self._id_2902._id_008D > self._id_2902._id_0163 )
                    break;
            }

            if ( _func_0012( self._id_2902 ) )
                self._id_2902._id_08AB = undefined;
        }

        self waittill( "secondary acquired" );
        _id_0E8A();
    }
}

_id_28F9( var_0 )
{
    var_1 = _func_005F( var_0._id_01A8 - self._id_01A8 );
    var_2 = _func_0066( self._id_002F );
    var_3 = _func_005F( var_2 );
    var_4 = _func_005D( var_1, var_3 );

    if ( var_4 >= level._id_205E )
    {
        _id_1287( "Missile sight: " + var_4, self, ( 0, 0, -40 ), 40 );
        return 1;
    }

    return 0;
}

_id_28F8( var_0, var_1 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    if ( _func_0012( var_0 ) )
    {
        if ( level._id_3D7E )
        {
            if ( _func_0012( var_0._id_01AB ) && var_0._id_0278 != self._id_0278 )
            {
                _id_18F9( "ffar", 1, var_0 );
                self notify( "missile fired" );
            }
        }
        else if ( _func_0012( var_0._id_01AB ) && var_0._id_01AB != self._id_01AB )
        {
            _id_18F9( "farr", 1, var_0 );
            self notify( "missile fired" );
        }
    }

    wait( var_1 );
    self notify( "missile ready" );
    return;
}

_id_1910( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    var_1 = 15;
    var_2 = 0;
    var_3 = 0;
    var_4 = level._id_2057;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        var_2++;
        var_3 += var_5._id_01A8[2];
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_7 = var_3 / var_2;
    self notify( "newTarget" );

    if ( _func_0012( self._id_3555 ) && self._id_3555._id_008D < self._id_3555._id_0163 )
        return;

    if ( _func_0012( self._id_2421 ) && self._id_2421 )
        return;

    var_8 = self._id_2FC5;
    var_8._id_08AB = 0;
    var_9 = self._id_2FC5._id_01A8 * ( 1, 1, 0 );
    var_10 = self._id_01A8 * ( 0, 0, 1 );
    var_11 = var_9 + var_10;
    var_12 = _func_0056( self._id_01A8, var_8._id_01A8 );

    if ( var_12 < 1000 )
        var_1 = 50;
    else
        var_1 = 40;

    var_13 = _func_0066( var_8._id_002F );
    var_13 *= ( 1, 1, 0 );
    var_14 = var_11 + var_1 * var_13;
    var_15 = var_14 - var_11;
    var_16 = _func_0060( var_15 );
    var_16 *= ( 1, 1, 0 );
    self _meth_8187( 75 );
    thread _id_0998( var_8 );

    if ( _func_0056( self._id_01A8, var_14 ) < 1000 )
        var_14 *= 1.5;

    var_14 *= ( 1, 1, 0 );
    var_14 += ( 0, 0, var_7 );
    _id_056C( var_14 );
    self waittill( "near_goal" );

    if ( !_func_00E5( var_8 ) )
        return;

    self _meth_81AE( var_8 );
    thread _id_23CC( 10, var_8 );
    _id_0362::_id_4365( 4, "facing" );

    if ( !_func_00E5( var_8 ) )
        return;

    self _meth_81AF();
    var_17 = var_11 + var_1 * _func_0066( var_16 );
    self _meth_8198( 40, 30 );
    _id_056C( var_17, 1 );
    self _meth_8198( 30, 30 );

    if ( _func_00E5( var_8 ) )
        var_8._id_08AB += 100;

    _id_0362::_id_4365( 3, "near_goal" );
}

_id_0998( var_0 )
{
    self notify( "attackGroundTarget" );
    self endon( "attackGroundTarget" );
    self _meth_8026();
    self._id_23A1 = 1;

    if ( _func_003B( 5 ) < 3 )
        var_1 = var_0._id_002F[1] + _func_003E( -30, 30 );
    else
        var_1 = _func_003B( 360 );

    var_2 = 96;
    var_3 = _func_0040( var_1 ) * var_2;
    var_4 = _func_003F( var_1 ) * var_2;
    self _meth_81AB( var_0, ( var_3, var_4, 40 ) );
    _id_434A( var_0, 3.0 );

    if ( !_func_00E5( var_0 ) )
    {
        self._id_23A1 = 0;
        return;
    }

    if ( _func_003D( 1, 100 ) > 75 )
        _id_190D( var_0 );

    var_5 = _func_0092( "cobra_20mm_mp" );
    var_6 = 1;
    var_7 = 0;
    var_8 = 0;

    for ( var_9 = 0; var_9 < level._id_2089; var_9++ )
    {
        if ( !_func_0012( self ) )
            break;

        if ( self._id_168F )
            break;

        if ( !_func_0012( var_0 ) )
            break;

        if ( !_func_00E5( var_0 ) )
            break;

        if ( !_id_0EAE( 25, var_0 ) )
        {
            self _meth_8026();
            var_8 = 0;
            wait( var_5 );
            var_9--;
            continue;
        }

        if ( self._id_008D >= self._id_0163 )
            continue;

        if ( _func_0056( self._id_01A8, var_0._id_01A8 ) < 600 )
        {
            self _meth_8026();
            var_8 = 0;
            wait( var_5 );
            var_9--;
            continue;
        }

        if ( var_9 < level._id_2089 - 1 )
            wait( var_5 );

        if ( !_func_0012( var_0 ) || !_func_00E5( var_0 ) )
            break;

        if ( !var_8 )
        {
            self _meth_82DE( "weap_cobra_20mm_fire_npc" );
            var_8 = 1;
        }

        self _meth_81B0( "cobra_20mm_mp" );
        self _meth_81B1( "tag_flash" );

        if ( self _meth_81AD( var_0._id_01A8 + ( 0, 0, 40 ), 1, self ) )
        {
            var_6 = _func_0049( var_6 - 0.05, 0 );
            var_7 = 0;
        }
        else
            var_7++;

        var_10 = ( var_3 * var_6 + _func_003E( -6, 6 ), var_4 * var_6 + _func_003E( -6, 6 ), 40 + _func_003E( -6, 6 ) );
        self _meth_81AB( var_0, var_10 );
    }

    if ( !_func_0012( self ) )
        return;

    self _meth_8026();
    var_8 = 0;
    self._id_23A1 = 0;
}

_id_0EAE( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    var_2 = _func_0066( self._id_002F );
    var_3 = var_1._id_01A8 - self._id_01A8;
    var_2 *= ( 1, 1, 0 );
    var_3 *= ( 1, 1, 0 );
    var_3 = _func_005F( var_3 );
    var_2 = _func_005F( var_2 );
    var_4 = _func_005D( var_3, var_2 );
    var_5 = _func_0040( var_0 );

    if ( var_4 >= var_5 )
        return 1;
    else
        return 0;
}

_id_23CC( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    while ( _func_00E5( var_1 ) )
    {
        var_2 = _func_0066( self._id_002F );
        var_3 = var_1._id_01A8 - self._id_01A8;
        var_2 *= ( 1, 1, 0 );
        var_3 *= ( 1, 1, 0 );
        var_3 = _func_005F( var_3 );
        var_2 = _func_005F( var_2 );
        var_4 = _func_005D( var_3, var_2 );
        var_5 = _func_0040( var_0 );

        if ( var_4 >= var_5 )
        {
            self notify( "facing" );
            break;
        }

        wait 0.1;
    }
}

_id_434A( var_0, var_1 )
{
    self endon( "death" );
    self endon( "helicopter_done" );
    var_0 endon( "death" );
    var_0 endon( "disconnect" );
    _id_0362::_id_4385( "turret_on_target", var_1 );
}

_id_190D( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    if ( !_func_0012( var_0 ) )
        return;

    if ( _func_0056( self._id_01A8, var_0._id_01A8 ) < 512 )
        return;

    self _meth_81B0( "cobra_FFAR_mp" );
    var_1 = self _meth_81B1( "tag_flash", var_0 );
    var_1._id_01AB = self;
    var_1 _meth_8088();
    var_1 _meth_8085( var_0 );
}

_id_1629( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self _meth_81B0( "cobra_FFAR_mp" );
    var_1 = self _meth_81B1( var_0 );
}

_id_1D70( var_0 )
{
    var_1 = self._id_01A8;
    var_2 = var_0._id_01A8;
    var_3 = 0;
    var_4 = 40;
    var_5 = ( 0, 0, -196 );

    for ( var_6 = _func_0030( var_1 + var_5, var_2 + var_5, 0, self ); _func_0057( var_6["position"], var_2 + var_5 ) > 10 && var_3 < var_4; var_6 = _func_0030( var_1 + var_5, var_2 + var_5, 0, self ) )
    {
        if ( var_1[2] < var_2[2] )
            var_1 += ( 0, 0, 128 );
        else if ( var_1[2] > var_2[2] )
            var_2 += ( 0, 0, 128 );
        else
        {
            var_1 += ( 0, 0, 128 );
            var_2 += ( 0, 0, 128 );
        }

        var_3++;
    }

    var_7 = [];
    var_7["start"] = var_1;
    var_7["end"] = var_2;
    return var_7;
}

_id_3E95( var_0 )
{
    var_1 = _id_1D70( var_0 );

    if ( var_1["start"] != self._id_01A8 )
    {
        if ( _func_0012( var_0._id_3393 ) && _func_0012( var_0._id_338C ) )
        {
            var_2 = var_0._id_3393;
            var_3 = var_0._id_338C;
        }
        else
        {
            var_2 = 30 + _func_003B( 20 );
            var_3 = 15 + _func_003B( 15 );
        }

        self _meth_8187( var_2, var_3 );
        _id_056C( var_1["start"] + ( 0, 0, 30 ), 0 );
        self _meth_81A5( var_0._id_002F[1] + level._id_201C );
        self waittill( "goal" );
    }

    if ( var_1["end"] != var_0._id_01A8 )
    {
        if ( _func_0012( var_0._id_3393 ) && _func_0012( var_0._id_338C ) )
        {
            var_2 = var_0._id_3393;
            var_3 = var_0._id_338C;
        }
        else
        {
            var_2 = 30 + _func_003B( 20 );
            var_3 = 15 + _func_003B( 15 );
        }

        self _meth_8187( var_2, var_3 );
        _id_056C( var_1["end"] + ( 0, 0, 30 ), 0 );
        self _meth_81A5( var_0._id_002F[1] + level._id_201C );
        self waittill( "goal" );
    }
}

_id_205A()
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !_func_0012( level._id_3C1F ) || !level._id_3C1F.size )
        return;

    var_0 = undefined;

    for (;;)
    {
        wait 1;
        var_1 = self._id_01A8 * ( 1, 1, 0 );
        var_2 = level._id_3C1F[0]._id_01A8 * ( 1, 1, 0 );

        if ( _func_0057( var_1, var_2 ) < 1048576 && !_func_0012( var_0 ) )
        {
            if ( _func_0031( self._id_01A8, level._id_3C1F[0]._id_01A8, 0, self ) )
            {
                self._id_2421 = 1;
                self waittill( "newTarget" );
                _id_1571();
                var_0 = 1;
                self._id_2421 = 0;
            }
        }
    }
}

_id_1571()
{
    var_0 = level._id_3C1F[0]._id_01A8;
    var_1 = _id_0362::_id_1E07( level._id_3C1F[0]._id_0275, "targetname" );
    var_0 += ( 0, 0, 200 );
    var_1 = var_1._id_01A8 + ( 0, 0, 200 );
    var_2 = _func_002D( "script_origin", var_1 + ( 0, 0, -200 ) );
    _id_056C( var_0, 1 );
    self _meth_81AA( var_1 );
    self _meth_81AE( var_2 );
    self waittill( "goal" );
    self _meth_81AC();
    self _meth_8198( 60, 30 );
    wait 0.35;
    _id_056C( var_1, 1 );
    wait 0.1;
    thread _id_3C20();
    self waittill( "near_goal" );
    self notify( "stopMissiles" );
    self waittill( "goal" );
    _id_056C( self._id_01A8 + ( 0, 0, 1000 ) );
    self _meth_81AC();
    self _meth_81AF();
    self _meth_8198( 30, 30 );
    self waittill( "near_goal" );
}

_id_056C( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 0;

    self _meth_81A4( var_0, var_1 );
}

_id_3C20()
{
    self endon( "death" );
    self endon( "leaving" );
    self endon( "stopMissiles" );
    wait 0.25;

    for ( var_0 = 0; var_0 < 14; var_0++ )
    {
        if ( var_0 % 2 )
            var_1 = "tag_flash_22";
        else
            var_1 = "tag_flash_3";

        wait 0.2;
        _id_1629( var_1 );
    }
}

_id_203E( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );
    self notify( "flying" );
    self endon( "flying" );
    _id_2065();
    var_1 = var_0;

    while ( _func_0012( var_1._id_0275 ) )
    {
        var_2 = _func_00DF( var_1._id_0275, "targetname" );

        if ( _func_0012( var_1._id_3393 ) && _func_0012( var_1._id_338C ) )
        {
            var_3 = var_1._id_3393;
            var_4 = var_1._id_338C;
        }
        else
        {
            var_3 = 30 + _func_003B( 20 );
            var_4 = 15 + _func_003B( 15 );
        }

        if ( _func_0012( self._id_23A1 ) && self._id_23A1 )
        {
            wait 0.05;
            continue;
        }

        if ( _func_0012( self._id_2421 ) && self._id_2421 )
        {
            wait 0.05;
            continue;
        }

        self _meth_8187( var_3, var_4 );

        if ( !_func_0012( var_2._id_0275 ) )
        {
            _id_056C( var_2._id_01A8 + self._id_44F7, 1 );
            self waittill( "near_goal" );
        }
        else
        {
            _id_056C( var_2._id_01A8 + self._id_44F7, 0 );
            self waittill( "near_goal" );
            self _meth_81A5( var_2._id_002F[1] );
            self waittillmatch( "goal" );
        }

        var_1 = var_2;
    }
}

_id_203D( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self notify( "flying" );
    self endon( "flying" );
    _id_2065();
    thread _id_2059( var_0 );
    var_1 = var_0;

    while ( _func_0012( var_1._id_0275 ) )
    {
        var_2 = _func_00DF( var_1._id_0275, "targetname" );

        if ( _func_0012( self._id_2421 ) && self._id_2421 )
        {
            wait 0.25;
            continue;
        }

        if ( _func_0012( self._id_23A1 ) && self._id_23A1 )
        {
            wait 0.1;
            continue;
        }

        if ( _func_0012( var_1._id_3393 ) && _func_0012( var_1._id_338C ) )
        {
            self._id_1366 = var_1._id_3393;
            self._id_1364 = var_1._id_338C;
        }
        else
        {
            self._id_1366 = 30 + _func_003B( 20 );
            self._id_1364 = 15 + _func_003B( 15 );
        }

        if ( self._id_20C3 == "flares" )
        {
            self._id_1366 *= 0.5;
            self._id_1364 *= 0.5;
        }

        if ( _func_0012( var_2._id_02E3 ) && _func_0012( self._id_2FC5 ) && !_id_204D() )
        {
            _id_056C( var_2._id_01A8 + self._id_44F7, 1 );
            self waittill( "near_goal" );
            wait( var_2._id_02E3 );
        }
        else
        {
            _id_056C( var_2._id_01A8 + self._id_44F7, 0 );
            self waittill( "near_goal" );
            self _meth_81A5( var_2._id_002F[1] );
            self waittillmatch( "goal" );
        }

        var_1 = var_2;
    }
}

_id_2059( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    if ( _func_0012( var_0._id_3393 ) && _func_0012( var_0._id_338C ) )
    {
        self._id_1366 = var_0._id_3393;
        self._id_1364 = var_0._id_338C;
    }
    else
    {
        self._id_1366 = 30 + _func_003B( 20 );
        self._id_1364 = 15 + _func_003B( 15 );
    }

    var_1 = 0;
    var_2 = 0;

    for (;;)
    {
        var_3 = self._id_1366;
        var_4 = self._id_1364;

        if ( _func_0012( self._id_23A1 ) && self._id_23A1 )
        {
            wait 0.05;
            continue;
        }

        if ( self._id_20C3 != "flares" && _func_0012( self._id_2FC5 ) && !_id_204D() )
            var_3 *= 0.25;

        if ( var_1 != var_3 || var_2 != var_4 )
        {
            self _meth_8187( var_3, var_4 );
            var_1 = var_3;
            var_2 = var_4;
        }

        wait 0.05;
    }
}

_id_204D()
{
    if ( self._id_30F8 > 50 )
        return 1;

    if ( self._id_11BA == "heavy smoke" )
        return 1;

    return 0;
}

_id_203F( var_0 )
{
    self notify( "flying" );
    self endon( "flying" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );

    for (;;)
    {
        if ( _func_0012( self._id_23A1 ) && self._id_23A1 )
        {
            wait 0.05;
            continue;
        }

        var_1 = _id_1B0B( var_0 );
        _id_3E95( var_1 );

        if ( _func_0012( var_1._id_3393 ) && _func_0012( var_1._id_338C ) )
        {
            var_2 = var_1._id_3393;
            var_3 = var_1._id_338C;
        }
        else
        {
            var_2 = 30 + _func_003B( 20 );
            var_3 = 15 + _func_003B( 15 );
        }

        self _meth_8187( var_2, var_3 );
        _id_056C( var_1._id_01A8 + self._id_44F7, 1 );
        self _meth_81A5( var_1._id_002F[1] + level._id_201C );

        if ( level._id_2043 != 0 )
        {
            self waittill( "near_goal" );
            wait( level._id_2043 );
            continue;
        }

        if ( !_func_0012( var_1._id_02E3 ) )
        {
            self waittill( "near_goal" );
            wait( 5 + _func_003B( 5 ) );
            continue;
        }

        self waittillmatch( "goal" );
        wait( var_1._id_02E3 );
    }
}

_id_1B0B( var_0 )
{
    return _id_40B6( var_0 );
}

_id_204F( var_0 )
{
    self notify( "leaving" );
    self _meth_81AF();

    if ( _func_0012( self._id_20C3 ) && self._id_20C3 == "osprey" && _func_0012( self._id_2D32 ) )
    {
        _id_056C( self._id_2D32, 1 );
        _id_0362::_id_4365( 5, "goal" );
    }

    if ( !_func_0012( var_0 ) )
    {
        var_1 = level._id_2050[_func_003B( level._id_2050.size )];
        var_0 = var_1._id_01A8;
    }

    var_2 = _func_002D( "script_origin", var_0 );

    if ( _func_0012( var_2 ) )
    {
        self _meth_81AE( var_2 );
        var_2 thread _id_42EF( 3.0 );
    }

    _id_2065();
    self _meth_8187( 100, 45 );
    _id_056C( var_0, 1 );
    self waittillmatch( "goal" );
    self notify( "death" );
    wait 0.05;

    if ( _func_0012( self._id_250A ) )
        self._id_250A _meth_802B();

    _id_0454::_id_12B3();
    self _meth_802B();
}

_id_42EF( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_0 );
    self _meth_802B();
}

_id_1286( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( level._id_2029 ) && level._id_2029 == 1.0 )
        thread _id_15A1( var_0, var_1, var_2, var_3, var_4 );
}

_id_1287( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( level._id_2029 ) && level._id_2029 == 1.0 )
    {
        if ( _func_0012( var_3 ) )
            thread _id_15A1( var_0, ( 0.8, 0.8, 0.8 ), var_1, var_2, var_3 );
        else
            thread _id_15A1( var_0, ( 0.8, 0.8, 0.8 ), var_1, var_2, 0 );
    }
}

_id_127E( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( level._id_2029 ) && level._id_2029 == 1.0 && !_func_0012( var_3 ) )
        thread _id_1595( var_0, var_1, var_2 );
    else if ( _func_0012( level._id_2029 ) && level._id_2029 == 1.0 )
        thread _id_1595( var_0, var_1, var_2, var_3 );
}

_id_15A1( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_4 == 0 )
    {
        while ( _func_0012( var_2 ) )
            wait 0.05;
    }
    else
    {
        for ( var_5 = 0; var_5 < var_4; var_5++ )
        {
            if ( !_func_0012( var_2 ) )
                break;

            wait 0.05;
        }
    }
}

_id_1595( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_3 ) )
    {
        for ( var_4 = 0; var_4 < var_3; var_4++ )
            wait 0.05;
    }
    else
    {
        for (;;)
            wait 0.05;
    }
}

_id_06CC()
{
    level._id_20BF[self _meth_807B()] = self;
}

_id_31D8( var_0 )
{
    level._id_20BF[var_0] = undefined;
}

_id_06CE( var_0 )
{
    if ( _func_0012( var_0 ) && var_0 == "lbSniper" )
        level._id_2606 = self;

    level._id_26B2[self _meth_807B()] = self;
}

_id_31DB( var_0 )
{
    var_1 = self _meth_807B();
    self waittill( "death" );

    if ( _func_0012( var_0 ) && var_0 == "lbSniper" )
        level._id_2606 = undefined;

    level._id_26B2[var_1] = undefined;
}

_id_17CB( var_0 )
{
    if ( level._id_26B2.size >= 4 || level._id_26B2.size >= 2 && var_0 == "littlebird_flock" )
        return 1;
    else
        return 0;
}

_id_2F12()
{
    for ( var_0 = 0; var_0 < 10; var_0++ )
    {
        if ( !_func_0012( self ) )
            return;

        _func_007F( level._id_0514["ac130_flare"], self, "TAG_FLARE" );
        wait 0.15;
    }
}

_id_1343()
{
    var_0 = _func_002D( "script_origin", self._id_01A8 + ( 0, 0, -256 ) );
    var_0._id_002F = self._id_002F;
    var_0 _meth_8169( ( 0, 0, -1 ), 5.0 );
    var_0 thread _id_131F( 5.0 );
    return var_0;
}

_id_203A()
{
    switch ( self._id_20C3 )
    {
        case "osprey":
        case "osprey_gunner":
            self._id_2B82 = 2;
            break;
        default:
            self._id_2B82 = 1;
            break;
    }

    thread _id_1F8E();
    thread _id_1F8F();
}

_id_1F8F( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self endon( "helicopter_done" );

    for (;;)
    {
        level waittill( "stinger_fired", var_1, var_2, var_3 );

        if ( !_func_0012( var_3 ) || var_3 != self )
            continue;

        if ( _func_0012( var_0 ) )
        {
            var_2 thread [[ var_0 ]]( var_1, var_1._id_0278, var_3 );
            continue;
        }

        var_2 thread _id_4445( var_1, var_1._id_0278, var_3 );
    }
}

_id_4445( var_0, var_1, var_2 )
{
    self endon( "death" );

    for (;;)
    {
        if ( !_func_0012( var_2 ) )
            break;

        var_3 = var_2 _meth_80A8( 0, 0, 0 );
        var_4 = _func_0055( self._id_01A8, var_3 );

        if ( var_4 < 4000 && var_2._id_2B82 > 0 )
        {
            var_2._id_2B82--;
            var_2 thread _id_2F12();
            var_5 = var_2 _id_1343();
            self _meth_8085( var_5 );
            return;
        }

        wait 0.05;
    }
}

_id_1F8E( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self endon( "helicopter_done" );

    for (;;)
    {
        level waittill( "sam_fired", var_1, var_2, var_3 );

        if ( !_func_0012( var_3 ) || var_3 != self )
            continue;

        if ( _func_0012( var_0 ) )
        {
            level thread [[ var_0 ]]( var_1, var_1._id_0278, var_3, var_2 );
            continue;
        }

        level thread _id_443D( var_1, var_1._id_0278, var_3, var_2 );
    }
}

_id_443D( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );
    var_2 endon( "death" );

    for (;;)
    {
        var_4 = var_2 _meth_80A8( 0, 0, 0 );
        var_5 = [];

        for ( var_6 = 0; var_6 < var_3.size; var_6++ )
        {
            if ( _func_0012( var_3[var_6] ) )
                var_5[var_6] = _func_0055( var_3[var_6]._id_01A8, var_4 );
        }

        for ( var_6 = 0; var_6 < var_5.size; var_6++ )
        {
            if ( _func_0012( var_5[var_6] ) )
            {
                if ( var_5[var_6] < 4000 && var_2._id_2B82 > 0 )
                {
                    var_2._id_2B82--;
                    var_2 thread _id_2F12();
                    var_7 = var_2 _id_1343();

                    for ( var_8 = 0; var_8 < var_3.size; var_8++ )
                    {
                        if ( _func_0012( var_3[var_8] ) )
                            var_3[var_8] _meth_8085( var_7 );
                    }

                    return;
                }
            }
        }

        wait 0.05;
    }
}

_id_131F( var_0 )
{
    wait( var_0 );
    self _meth_802B();
}

_id_2D56()
{
    self endon( "death" );
    self endon( "disconnect" );
    self _meth_812A( game["voice"][self._id_0278] + "KS_hqr_pavelow" );
    wait 3.5;
    self _meth_812A( game["voice"][self._id_0278] + "KS_pvl_inbound" );
}
