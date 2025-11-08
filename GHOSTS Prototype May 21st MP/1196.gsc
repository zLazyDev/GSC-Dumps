
_id_21FD()
{
    level._id_2CB4 = [];

    if ( level._id_01F0 == "mp_character_room" )
        return;

    level._id_2CB4["escort_airdrop"] = _func_00E3();
    level._id_2CB4["escort_airdrop"]._id_41D5 = "osprey_mp";
    level._id_2CB4["escort_airdrop"]._id_2925 = "vehicle_v22_osprey_body_mp";
    level._id_2CB4["escort_airdrop"]._id_2926 = "vehicle_v22_osprey_blades_mp";
    level._id_2CB4["escort_airdrop"]._id_3D0A = "tag_le_door_attach";
    level._id_2CB4["escort_airdrop"]._id_3D0B = "tag_ri_door_attach";
    level._id_2CB4["escort_airdrop"]._id_3D04 = "tag_turret_attach";
    level._id_2CB4["escort_airdrop"]._id_3008 = &"KILLSTREAKS_DEFEND_AIRDROP_PACKAGES";
    level._id_2CB4["escort_airdrop"]._id_0186 = &"KILLSTREAKS_ESCORT_AIRDROP";
    level._id_2CB4["escort_airdrop"]._id_02EC = "osprey_minigun_mp";
    level._id_2CB4["escort_airdrop"]._id_20C3 = "osprey";
    level._id_2CB4["escort_airdrop"]._id_1619 = "airdrop_escort";
    level._id_2CB4["escort_airdrop"]._id_0163 = level._id_205B * 2;
    level._id_2CB4["escort_airdrop"]._id_3DFD = 60.0;
    level._id_2CB4["osprey_gunner"] = _func_00E3();
    level._id_2CB4["osprey_gunner"]._id_41D5 = "osprey_player_mp";
    level._id_2CB4["osprey_gunner"]._id_2925 = "vehicle_v22_osprey_body_mp";
    level._id_2CB4["osprey_gunner"]._id_2926 = "vehicle_v22_osprey_blades_mp";
    level._id_2CB4["osprey_gunner"]._id_3D0A = "tag_le_door_attach";
    level._id_2CB4["osprey_gunner"]._id_3D0B = "tag_ri_door_attach";
    level._id_2CB4["osprey_gunner"]._id_3D04 = "tag_turret_attach";
    level._id_2CB4["osprey_gunner"]._id_3008 = &"KILLSTREAKS_DEFEND_AIRDROP_PACKAGES";
    level._id_2CB4["osprey_gunner"]._id_0186 = &"KILLSTREAKS_OSPREY_GUNNER";
    level._id_2CB4["osprey_gunner"]._id_02EC = "osprey_player_minigun_mp";
    level._id_2CB4["osprey_gunner"]._id_20C3 = "osprey_gunner";
    level._id_2CB4["osprey_gunner"]._id_1619 = "airdrop_osprey_gunner";
    level._id_2CB4["osprey_gunner"]._id_0163 = level._id_205B * 2;
    level._id_2CB4["osprey_gunner"]._id_3DFD = 75.0;
    var_0 = level._id_2CB4;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        level._id_0ECE["explode"]["death"][var_1._id_2925] = _func_007D( "fx/explosions/helicopter_explosion_osprey" );
        level._id_0ECE["explode"]["air_death"][var_1._id_2925] = _func_007D( "fx/explosions/helicopter_explosion_osprey_air_mp" );
        level._id_0ECE["anim"]["blades_anim_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_blades_anim_up" );
        level._id_0ECE["anim"]["blades_anim_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_blades_anim_down" );
        level._id_0ECE["anim"]["blades_static_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_blades_up" );
        level._id_0ECE["anim"]["blades_static_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_blades_default" );
        level._id_0ECE["anim"]["hatch_left_static_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_left_default" );
        level._id_0ECE["anim"]["hatch_left_anim_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_left_anim_open" );
        level._id_0ECE["anim"]["hatch_left_static_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_left_up" );
        level._id_0ECE["anim"]["hatch_left_anim_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_left_anim_close" );
        level._id_0ECE["anim"]["hatch_right_static_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_right_default" );
        level._id_0ECE["anim"]["hatch_right_anim_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_right_anim_open" );
        level._id_0ECE["anim"]["hatch_right_static_down"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_right_up" );
        level._id_0ECE["anim"]["hatch_right_anim_up"][var_1._id_2925] = _func_007D( "fx/props/osprey_bottom_door_right_anim_close" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level._id_073F = [];
    level._id_252A["escort_airdrop"] = ::_id_3F65;
    level._id_252A["osprey_gunner"] = ::_id_3F79;
}

_id_3F65( var_0, var_1 )
{
    var_2 = 1;

    if ( _func_0012( level._id_0ECD ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    if ( _id_0454::iskillstreakdenied() )
        return 0;

    _id_0454::_id_21DB();
    var_4 = _id_049E::_id_0AE6( var_0, "escort_airdrop" );

    if ( !_func_0012( var_4 ) || !var_4 )
    {
        self notify( "markerDetermined" );
        _id_0454::_id_12B3();
        return 0;
    }

    _id_044A::_id_26FD( "escort_airdrop", self._id_01A8 );
    return 1;
}

_id_3F79( var_0, var_1 )
{
    var_2 = 1;

    if ( _func_0012( level._id_0ECD ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 + var_2 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    _id_0454::_id_21DB();
    var_4 = _id_3569( var_0, "osprey_gunner", "compass_objpoint_osprey_friendly", "compass_objpoint_osprey_enemy", &"KILLSTREAKS_SELECT_MOBILE_MORTAR_LOCATION" );

    if ( !_func_0012( var_4 ) || !var_4 )
    {
        _id_0454::_id_12B3();
        return 0;
    }

    _id_044A::_id_26FD( "osprey_gunner", self._id_01A8 );
    return 1;
}

_id_18F3( var_0, var_1, var_2, var_3 )
{
    self notify( "used" );
    var_4 = ( 0, var_2, 0 );
    var_5 = 12000;
    var_6 = _func_00DF( "airstrikeheight", "targetname" );
    var_7 = var_6._id_01A8[2];
    var_8 = level._id_207D[_func_003B( level._id_207D.size )];
    var_9 = var_8._id_01A8;
    var_10 = ( var_1[0], var_1[1], var_7 );
    var_11 = var_1 + _func_0066( var_4 ) * var_5;
    var_12 = _func_0060( var_10 - var_9 );
    var_13 = var_1;
    var_1 = ( var_1[0], var_1[1], var_7 );
    var_14 = _id_10E4( self, var_0, var_9, var_12, var_1, var_3 );
    var_9 = var_8;
    _id_417B( var_0, var_14, var_9, var_10, var_11, var_7, var_13 );
}

_id_18F1( var_0, var_1, var_2, var_3 )
{
    self notify( "used" );
    var_4 = ( 0, var_2, 0 );
    var_5 = 12000;
    var_6 = _func_00DF( "airstrikeheight", "targetname" );
    var_7 = var_6._id_01A8[2];
    var_8 = level._id_207D[_func_003B( level._id_207D.size )];
    var_9 = var_8._id_01A8;
    var_10 = ( var_1[0], var_1[1], var_7 );
    var_11 = var_1 + _func_0066( var_4 ) * var_5;
    var_12 = _func_0060( var_10 - var_9 );
    var_1 = ( var_1[0], var_1[1], var_7 );
    var_13 = _id_10E4( self, var_0, var_9, var_12, var_1, var_3 );
    var_9 = var_8;
    _id_4170( var_0, var_13, var_9, var_10, var_11, var_7 );
}

_id_3C10()
{
    self waittill( "stop_location_selection", var_0 );

    switch ( var_0 )
    {
        case "emp":
        case "weapon_change":
        case "cancel_location":
        case "disconnect":
        case "death":
            self notify( "customCancelLocation" );
            break;
    }
}

_id_3569( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "customCancelLocation" );
    var_5 = undefined;
    var_6 = level._id_2798 / 6.46875;

    if ( level._id_3AB2 )
        var_6 *= 1.5;

    _id_0454::_id_04F3( var_1, "map_artillery_selector", 0, 500 );
    thread _id_3C10();
    self waittill( "confirm_location", var_7, var_8 );
    _id_0454::_id_3C0A( 0 );
    _id_0454::_id_37A8( var_1 );
    var_9 = _id_04B6::_id_22C7( var_1 );

    if ( var_9 != "success" )
    {
        if ( var_9 != "disconnect" )
            _id_0454::_id_0F50();

        return 0;
    }

    if ( _func_0012( level._id_0ECD ) )
    {
        _id_0454::_id_0F50();
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
    {
        _id_0454::_id_0F50();
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    thread _id_18F1( var_0, var_7, var_8, var_1 );
    return 1;
}

_id_38DD( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0480::_id_10FA( "bigfixed", 0.5 );
    var_4 _id_0480::_id_3713( "CENTER", "CENTER", 0, -150 );
    var_4 _meth_82AB( var_2 );
    self._id_26E1 = [];

    for ( var_5 = 0; var_5 < var_3; var_5++ )
    {
        self._id_26E1[var_5] = _id_0477::_id_1D54();
        _func_00CD( self._id_26E1[var_5], "invisible", ( 0, 0, 0 ) );
        _func_00D1( self._id_26E1[var_5], level._id_073F[level._id_01F0][var_5]["origin"] );
        _func_00CF( self._id_26E1[var_5], "active" );
        _func_00D5( self._id_26E1[var_5], self _meth_807B() );

        if ( level._id_073F[level._id_01F0][var_5]["in_use"] == 1 )
        {
            _func_00D0( self._id_26E1[var_5], var_1 );
            continue;
        }

        _func_00D0( self._id_26E1[var_5], var_0 );
    }

    _id_0362::_id_435E( "cancel_location", "picked_location", "stop_location_selection" );
    var_4 _id_0480::_id_1382();

    for ( var_5 = 0; var_5 < var_3; var_5++ )
        _id_0454::_id_0550( self._id_26E1[var_5] );
}

_id_10E4( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_00E4( var_0, var_2, var_3, level._id_2CB4[var_5]._id_41D5, level._id_2CB4[var_5]._id_2925 );

    if ( !_func_0012( var_6 ) )
        return undefined;

    var_6._id_2CB5 = var_5;
    var_6._id_208B = level._id_2CB4[var_5]._id_2925;
    var_6._id_20C3 = level._id_2CB4[var_5]._id_20C3;
    var_6._id_09B7 = _func_00E7( var_6, level._id_201F, level._id_201E );
    var_6._id_266D = var_1;
    var_6._id_0278 = var_0._id_01BC["team"];
    var_6._id_01BC["team"] = var_0._id_01BC["team"];
    var_6._id_01AB = var_0;
    var_6 _meth_8372( var_0 );
    var_6._id_0163 = level._id_2CB4[var_5]._id_0163;
    var_6._id_44F7 = ( 0, 0, 0 );
    var_6._id_3D6B = level._id_2085;
    var_6._id_2FC5 = undefined;
    var_6._id_3555 = undefined;
    var_6._id_0989 = undefined;
    var_6._id_11BA = "ok";
    var_6._id_1619 = level._id_2CB4[var_5]._id_1619;
    var_6 _id_0362::_id_2776( var_6._id_0278 );
    level._id_0ECD = var_6;
    var_6 _id_04AE::_id_06CC();
    var_6 thread _id_04AE::_id_203A();
    var_6 thread _id_04AE::_id_2052( var_0 );
    var_6 thread _id_04AE::_id_2051( var_0 );
    var_6 thread _id_04AE::_id_2053( var_0 );
    var_7 = level._id_2CB4[var_5]._id_3DFD;
    var_6 thread _id_04AE::_id_2055( var_7 );
    var_6 thread _id_04AE::_id_2026();
    var_6 thread _id_04AE::_id_204C();
    var_6 thread _id_04AE::_id_2031();
    var_6 thread _id_074F();
    var_6 thread _id_0751();

    if ( var_5 == "escort_airdrop" )
    {
        var_8 = var_6._id_01A8 + ( _func_0066( var_6._id_002F ) * -200 + _func_0065( var_6._id_002F ) * -200 ) + ( 0, 0, 200 );
        var_6._id_250A = _func_002D( "script_model", var_8 );
        var_6._id_250A _meth_833C( "explosive" );
        var_6._id_250A _meth_800F( var_6, "tag_origin" );
    }

    return var_6;
}

_id_074F()
{
    self endon( "death" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail" );
    wait 0.05;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.05;
    _func_007F( level._id_0ECE["anim"]["blades_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
    wait 0.05;
    _func_007F( level._id_0ECE["anim"]["hatch_left_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
    wait 0.05;
    _func_007F( level._id_0ECE["anim"]["hatch_right_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
}

_id_0751()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        thread _id_0750( var_0 );
    }
}

_id_0750( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    wait 0.05;
    _func_0085( level._id_0ECE["light"]["tail"], self, "tag_light_tail", var_0 );
    wait 0.05;
    _func_0085( level._id_0ECE["light"]["belly"], self, "tag_light_belly", var_0 );

    if ( _func_0012( self._id_302A ) )
    {
        if ( self._id_302A == "up" )
        {
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["blades_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH", var_0 );
        }
        else
        {
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["blades_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH", var_0 );
        }
    }
    else
    {
        wait 0.05;
        _func_0085( level._id_0ECE["anim"]["blades_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH", var_0 );
    }

    if ( _func_0012( self._id_1FF1 ) )
    {
        if ( self._id_1FF1 == "down" )
        {
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["hatch_left_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A, var_0 );
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["hatch_right_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B, var_0 );
        }
        else
        {
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["hatch_left_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A, var_0 );
            wait 0.05;
            _func_0085( level._id_0ECE["anim"]["hatch_right_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B, var_0 );
        }
    }
    else
    {
        wait 0.05;
        _func_0085( level._id_0ECE["anim"]["hatch_left_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A, var_0 );
        wait 0.05;
        _func_0085( level._id_0ECE["anim"]["hatch_right_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B, var_0 );
    }
}

_id_417B( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_1 thread _id_074D( self, var_2, var_3, var_4, var_5, var_6 );
}

_id_4170( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    thread _id_328A( var_0, var_1 );
    var_1 thread _id_074E( self, var_2, var_3, var_4, var_5 );
}

_id_328A( var_0, var_1 )
{
    self endon( "disconnect" );
    var_1 endon( "helicopter_done" );
    thread _id_0454::_id_3D8C( "used_osprey_gunner", self );
    _id_0454::_id_0532( "heli_remote_mp" );
    self _meth_80F7( "heli_remote_mp" );

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 0 );

    var_1 _meth_81B2( self );
    self _meth_8016( var_1, "tag_player", 1.0, 0, 0, 0, 0, 1 );
    self _meth_8103( var_1 _meth_806F( "tag_player" ) );
    var_1 thread _id_04AE::_id_2084();
    thread _id_04AE::_id_4482( var_1 );
    var_1._id_1F37 = self;
    self._id_20BE = var_0;
    thread _id_1704( var_1 );
    thread _id_4352( 1.0, var_1 );
    thread _id_0454::_id_314F( var_1 );

    for (;;)
    {
        var_1 waittill( "turret_fire" );
        var_1 _meth_81B1();
        _func_008F( 0.2, 1, var_1._id_01A8, 1000 );
    }
}

_id_4352( var_0, var_1 )
{
    self endon( "disconnect" );
    var_1 endon( "death" );
    var_1 endon( "helicopter_done" );
    var_1 endon( "crashing" );
    var_1 endon( "leaving" );
    wait( var_0 );
    self _meth_814A( level._id_05D2._id_174C, 0 );
    self._id_25F8 = level._id_05D2._id_174C;
    self _meth_8031();
    self _meth_8034();
    thread _id_04AE::_id_3DC8( var_1 );
}

_id_38D7( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "helicopter_done" );
    self._id_178B = _id_0480::_id_10FA( "bigfixed", 1.5 );
    self._id_178B _id_0480::_id_3713( "CENTER", "CENTER", 0, -150 );
    self._id_178B _meth_82AB( level._id_2CB4[var_0._id_2CB5]._id_3008 );
    wait 6;

    if ( _func_0012( self._id_178B ) )
        self._id_178B _id_0480::_id_1382();
}

_id_0755()
{
    self endon( "crashing" );
    self endon( "death" );
    _func_0080( level._id_0ECE["anim"]["blades_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
    _func_007F( level._id_0ECE["anim"]["blades_anim_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
    wait 1.0;

    if ( _func_0012( self ) )
    {
        _func_007F( level._id_0ECE["anim"]["blades_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
        self._id_302A = "up";
    }
}

_id_0754()
{
    self endon( "crashing" );
    self endon( "death" );
    _func_0080( level._id_0ECE["anim"]["blades_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
    _func_007F( level._id_0ECE["anim"]["blades_anim_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
    wait 1.0;

    if ( _func_0012( self ) )
    {
        _func_007F( level._id_0ECE["anim"]["blades_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, "TAG_BLADES_ATTACH" );
        self._id_302A = "down";
    }
}

_id_0753()
{
    self endon( "crashing" );
    self endon( "death" );
    _func_0080( level._id_0ECE["anim"]["hatch_left_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
    _func_007F( level._id_0ECE["anim"]["hatch_left_anim_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
    _func_0080( level._id_0ECE["anim"]["hatch_right_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
    _func_007F( level._id_0ECE["anim"]["hatch_right_anim_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
    wait 1.0;

    if ( _func_0012( self ) )
    {
        _func_007F( level._id_0ECE["anim"]["hatch_left_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
        _func_007F( level._id_0ECE["anim"]["hatch_right_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
        self._id_1FF1 = "up";
    }
}

_id_0752()
{
    self endon( "crashing" );
    self endon( "death" );
    _func_0080( level._id_0ECE["anim"]["hatch_left_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
    _func_007F( level._id_0ECE["anim"]["hatch_left_anim_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
    _func_0080( level._id_0ECE["anim"]["hatch_right_static_up"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
    _func_007F( level._id_0ECE["anim"]["hatch_right_anim_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
    wait 1.0;

    if ( _func_0012( self ) )
    {
        _func_007F( level._id_0ECE["anim"]["hatch_left_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0A );
        _func_007F( level._id_0ECE["anim"]["hatch_right_static_down"][level._id_2CB4[self._id_2CB5]._id_2925], self, level._id_2CB4[self._id_2CB5]._id_3D0B );
        self._id_1FF1 = "down";
    }

    self notify( "hatch_down" );
}

_id_1C5C( var_0 )
{
    self endon( "helicopter_removed" );
    self endon( "heightReturned" );
    var_1 = _func_00DF( "airstrikeheight", "targetname" );

    if ( _func_0012( var_1 ) )
        var_2 = var_1._id_01A8[2];
    else if ( _func_0012( level._id_075D ) )
        var_2 = 850 * level._id_075D;
    else
        var_2 = 850;

    self._id_0AF8 = var_2;
    var_3 = 200;
    var_4 = 0;
    var_5 = 0;

    for ( var_6 = 0; var_6 < 125; var_6++ )
    {
        wait 0.05;
        var_7 = var_6 % 8;
        var_8 = var_6 * 3;

        switch ( var_7 )
        {
            case 0:
                var_4 = var_8;
                var_5 = var_8;
                break;
            case 1:
                var_4 = var_8 * -1;
                var_5 = var_8 * -1;
                break;
            case 2:
                var_4 = var_8 * -1;
                var_5 = var_8;
                break;
            case 3:
                var_4 = var_8;
                var_5 = var_8 * -1;
                break;
            case 4:
                var_4 = 0;
                var_5 = var_8 * -1;
                break;
            case 5:
                var_4 = var_8 * -1;
                var_5 = 0;
                break;
            case 6:
                var_4 = var_8;
                var_5 = 0;
                break;
            case 7:
                var_4 = 0;
                var_5 = var_8;
                break;
            default:
                break;
        }

        var_9 = _func_0030( var_0 + ( var_4, var_5, 1000 ), var_0 + ( var_4, var_5, -10000 ), 1, self );

        if ( var_9["position"][2] > var_3 )
            var_3 = var_9["position"][2];
    }

    self._id_0AF8 = var_3 + 300;

    switch ( _func_001C( "mapname" ) )
    {
        case "mp_morningwood":
            self._id_0AF8 += 600;
            break;
        case "mp_overwatch":
            var_10 = level._id_3A73;
            var_11 = var_10[0];
            var_12 = var_10[0];
            var_13 = var_10;

            for ( var_15 = _func_00B7( var_13 ); _func_0012( var_15 ); var_15 = _func_00B8( var_13, var_15 ) )
            {
                var_14 = var_13[var_15];

                if ( var_14._id_01A8[2] < var_11._id_01A8[2] )
                    var_11 = var_14;

                if ( var_14._id_01A8[2] > var_12._id_01A8[2] )
                    var_12 = var_14;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_3 < var_11._id_01A8[2] - 100 )
                self._id_0AF8 = var_12._id_01A8[2] + 900;

            break;
    }
}

_id_074D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self notify( "airshipFlyDefense" );
    self endon( "airshipFlyDefense" );
    self endon( "helicopter_removed" );
    self endon( "death" );
    self endon( "leaving" );
    thread _id_1C5C( var_2 );
    _id_04AE::_id_203E( var_1 );
    self._id_2D32 = var_2;
    var_6 = self._id_002F;
    self _meth_8196( 30, 30, 30, 0.3 );
    var_7 = self._id_01A8;
    var_8 = self._id_002F[1];
    var_9 = self._id_002F[0];
    self._id_3DFD = level._id_2CB4[self._id_2CB5]._id_3DFD;
    self _meth_81A4( var_2, 1 );
    var_10 = _func_0020();
    self waittill( "goal" );
    var_11 = ( _func_0020() - var_10 ) * 0.001;
    self._id_3DFD -= var_11;
    thread _id_0755();
    var_12 = var_2 * ( 1, 1, 0 );
    var_12 += ( 0, 0, self._id_0AF8 );
    self _meth_8187( 25, 10, 10 );
    self _meth_8196( 20, 10, 10, 0.3 );
    self _meth_81A4( var_12, 1 );
    var_10 = _func_0020();
    self waittill( "goal" );
    var_11 = ( _func_0020() - var_10 ) * 0.001;
    self._id_3DFD -= var_11;
    self _meth_819C( 65, 50, 50 );
    _id_2CB3( 1, level._id_2CB4[self._id_2CB5]._id_3D04, var_12 );
    thread _id_2518( var_5 );
    self waittill( "leaving" );
    self notify( "osprey_leaving" );
    thread _id_0754();
}

_id_42EF( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    wait( var_0 );
    self _meth_802B();
}

_id_2518( var_0 )
{
    self endon( "osprey_leaving" );
    self endon( "helicopter_removed" );
    self endon( "death" );
    var_1 = var_0;

    for (;;)
    {
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];
            wait 0.05;

            if ( !_func_0012( self ) )
                return;

            if ( !_func_0012( var_3 ) )
                continue;

            if ( !_id_0454::_id_2430( var_3 ) )
                continue;

            if ( level._id_3D7E && var_3._id_0278 == self._id_0278 )
                continue;

            if ( _func_0012( self._id_01AB ) && var_3 == self._id_01AB )
                continue;

            if ( var_3 _id_0454::_id_0536( "specialty_blindeye" ) )
                continue;

            if ( _func_0057( var_1, var_3._id_01A8 ) > 500000 )
                continue;

            thread _id_0762( var_3, var_1 );
            _id_4326();
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_0762( var_0, var_1 )
{
    self notify( "aiShootPlayer" );
    self endon( "aiShootPlayer" );
    self endon( "helicopter_removed" );
    self endon( "leaving" );
    var_0 endon( "death" );
    self _meth_81AB( var_0 );
    self _meth_81AE( var_0 );
    thread _id_3D66( var_0 );
    var_2 = 6;
    var_3 = 2;

    for (;;)
    {
        var_2--;
        self _meth_81B1( "tag_flash", var_0 );
        wait 0.15;

        if ( var_2 <= 0 )
        {
            var_3--;
            var_2 = 6;

            if ( _func_0057( var_0._id_01A8, var_1 ) > 500000 || var_3 <= 0 || !_id_0454::_id_2430( var_0 ) )
            {
                self notify( "abandon_target" );
                return;
            }

            wait 1;
        }
    }
}

_id_3D66( var_0 )
{
    self endon( "abandon_target" );
    self endon( "leaving" );
    self endon( "helicopter_removed" );
    var_0 waittill( "death" );
    self notify( "target_killed" );
}

_id_4326()
{
    self endon( "helicopter_removed" );
    self endon( "leaving" );
    self endon( "target_killed" );
    self endon( "abandon_target" );

    for (;;)
        wait 0.05;
}

_id_074E( var_0, var_1, var_2, var_3, var_4 )
{
    self notify( "airshipFlyGunner" );
    self endon( "airshipFlyGunner" );
    self endon( "helicopter_removed" );
    self endon( "death" );
    self endon( "leaving" );
    thread _id_1C5C( var_2 );
    _id_04AE::_id_203E( var_1 );
    thread _id_04AE::_id_2055( level._id_2CB4[self._id_2CB5]._id_3DFD );
    var_5 = self._id_002F;
    self _meth_8196( 30, 30, 30, 0.3 );
    var_6 = self._id_01A8;
    var_7 = self._id_002F[1];
    var_8 = self._id_002F[0];
    self._id_3DFD = level._id_2CB4[self._id_2CB5]._id_3DFD;
    self _meth_81A4( var_2, 1 );
    var_9 = _func_0020();
    self waittill( "goal" );
    var_10 = ( _func_0020() - var_9 ) * 0.001;
    self._id_3DFD -= var_10;
    thread _id_0755();
    var_11 = var_2 * ( 1, 1, 0 );
    var_11 += ( 0, 0, self._id_0AF8 );
    self _meth_8187( 25, 10, 10 );
    self _meth_8196( 20, 10, 10, 0.3 );
    self _meth_81A4( var_11, 1 );
    var_9 = _func_0020();
    self waittill( "goal" );
    var_10 = ( _func_0020() - var_9 ) * 0.001;
    self._id_3DFD -= var_10;
    _id_2CB2( 1, level._id_2CB4[self._id_2CB5]._id_3D04, var_11 );
    var_12 = 1.0;

    if ( _func_0012( var_0 ) )
        var_0 _id_0362::_id_4365( var_12, "disconnect" );

    self._id_3DFD -= var_12;
    self _meth_81A4( var_2, 1 );
    var_9 = _func_0020();
    self waittill( "goal" );
    var_10 = ( _func_0020() - var_9 ) * 0.001;
    self._id_3DFD -= var_10;
    var_13 = _func_00E0( "heli_attack_area", "targetname" );
    var_14 = level._id_2057[_func_003B( level._id_2057.size )];

    if ( var_13.size )
        thread _id_04AE::_id_203F( var_13 );
    else
        thread _id_04AE::_id_203D( var_14 );

    self waittill( "leaving" );
    thread _id_0754();
}

_id_2CB3( var_0, var_1, var_2 )
{
    thread _id_0752();
    self waittill( "hatch_down" );
    var_3[0] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 10 ), _func_003B( 10 ), _func_003B( 10 ) ), undefined, var_1 );
    wait 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    var_3[1] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 100 ), _func_003B( 100 ), _func_003B( 100 ) ), var_3, var_1 );
    wait 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    var_3[2] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 50 ), _func_003B( 50 ), _func_003B( 50 ) ), var_3, var_1 );
    wait 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    var_3[3] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003D( -100, 0 ), _func_003D( -100, 0 ), _func_003D( -100, 0 ) ), var_3, var_1 );
    wait 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003D( -50, 0 ), _func_003D( -50, 0 ), _func_003D( -50, 0 ) ), var_3, var_1 );
    wait 0.05;
    self notify( "drop_crate" );
    wait 1.0;
    thread _id_0753();
}

_id_2CB2( var_0, var_1, var_2 )
{
    thread _id_0752();
    self waittill( "hatch_down" );
    var_3[0] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 10 ), _func_003B( 10 ), _func_003B( 10 ) ), undefined, var_1 );
    wait 0.05;
    self._id_3DFD -= 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    self._id_3DFD -= var_0;
    var_3[1] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 100 ), _func_003B( 100 ), _func_003B( 100 ) ), var_3, var_1 );
    wait 0.05;
    self._id_3DFD -= 0.05;
    self notify( "drop_crate" );
    wait( var_0 );
    self._id_3DFD -= var_0;
    var_3[2] = thread _id_049E::_id_1615( undefined, self._id_1619, undefined, 0, undefined, self._id_01A8, ( _func_003B( 50 ), _func_003B( 50 ), _func_003B( 50 ) ), var_3, var_1 );
    wait 0.05;
    self._id_3DFD -= 0.05;
    self notify( "drop_crate" );
    wait 1.0;
    thread _id_0753();
}

_id_1703( var_0 )
{
    if ( _func_0012( self._id_178B ) )
        self._id_178B _id_0480::_id_1382();

    self _meth_80A1();
    self _meth_8033();
    self _meth_8035();
    self _meth_8011();
    _id_0454::_id_0F50();

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 1 );

    self _meth_814A( game["thermal_vision"], 0 );

    if ( _func_0012( var_0 ) )
        var_0 _meth_81B3( self );

    self notify( "heliPlayer_removed" );
    self _meth_80F7( _id_0362::_id_1D1D() );
    self _meth_80F1( "heli_remote_mp" );
}

_id_1704( var_0 )
{
    self endon( "disconnect" );
    var_0 waittill( "helicopter_done" );
    _id_1703( var_0 );
}
