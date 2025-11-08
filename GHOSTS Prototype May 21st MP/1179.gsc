
_id_21FD()
{
    level._id_05D8 = 40;
    level._id_05D5 = 2;
    _id_0819();
    level._id_0514["cloud"] = _func_007D( "fx/misc/ac130_cloud" );
    level._id_0514["beacon"] = _func_007D( "fx/misc/ir_beacon_coop" );
    level._id_0514["ac130_explode"] = _func_007D( "fx/explosions/aerial_explosion_ac130_coop" );
    level._id_0514["ac130_flare"] = _func_007D( "fx/misc/flares_cobra" );
    level._id_0514["ac130_light_red"] = _func_007D( "fx/misc/aircraft_light_wingtip_red" );
    level._id_0514["ac130_light_white_blink"] = _func_007D( "fx/misc/aircraft_light_white_blink" );
    level._id_0514["ac130_light_red_blink"] = _func_007D( "fx/misc/aircraft_light_red_blink" );
    level._id_0514["ac130_engineeffect"] = _func_007D( "fx/fire/jet_engine_ac130" );
    level._id_0514["coop_muzzleflash_105mm"] = _func_007D( "fx/muzzleflashes/ac130_105mm" );
    level._id_0514["coop_muzzleflash_40mm"] = _func_007D( "fx/muzzleflashes/ac130_40mm" );
    level._id_308B = [];
    level._id_1725 = 0;
    level._id_25BF = _func_0020();
    level._id_0067["white"] = ( 1, 1, 1 );
    level._id_0067["red"] = ( 1, 0, 0 );
    level._id_0067["blue"] = ( 0.1, 0.3, 1 );
    level._id_1031 = [];
    level._id_1031["45"] = _func_0040( 45 );
    level._id_1031["5"] = _func_0040( 5 );
    level._id_2D88["ac130_25mm_mp"] = 60;
    level._id_2D88["ac130_40mm_mp"] = 600;
    level._id_2D88["ac130_105mm_mp"] = 1000;
    level._id_2D87["ac130_25mm_mp"] = 0;
    level._id_2D87["ac130_40mm_mp"] = 3.0;
    level._id_2D87["ac130_105mm_mp"] = 6.0;
    level._id_448D["ac130_25mm_mp"] = 1.5;
    level._id_448D["ac130_40mm_mp"] = 3.0;
    level._id_448D["ac130_105mm_mp"] = 5.0;
    level._id_05D7["move"] = 250;
    level._id_05D7["rotate"] = 70;
    _id_0362::_id_1943( "allow_context_sensative_dialog" );
    _id_0362::_id_1945( "allow_context_sensative_dialog" );
    var_0 = _func_00E0( "minimap_corner", "targetname" );
    var_1 = ( 0, 0, 0 );

    if ( var_0.size )
        var_1 = _id_0492::_id_18D7( var_0[0]._id_01A8, var_0[1]._id_01A8 );

    level._id_05D2 = _func_002D( "script_model", var_1 );
    level._id_05D2 _meth_802C( "c130_zoomrig" );
    level._id_05D2._id_002F = ( 0, 115, 0 );
    level._id_05D2._id_01AB = undefined;
    level._id_05D2._id_3DC6 = "ac130_thermal_mp";
    level._id_05D2._id_174C = "ac130_enhanced_mp";
    level._id_05D2._id_0277 = "ac130rig_script_model";
    level._id_05D2 _meth_82E8();
    level._id_05DA = 0;
    _id_2268();
    thread _id_32B0( "on" );
    thread _id_05D6();
    thread _id_2C54();
    thread _id_1F8F();
    thread _id_1F8E();
    level._id_252A["ac130"] = ::_id_3F49;
    level._id_05DC = [];
}

_id_3F49( var_0, var_1 )
{
    if ( _func_0012( level._id_05DB ) || level._id_05DA )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    if ( _id_0454::_id_246D() )
        return 0;

    if ( _id_0454::iskillstreakdenied() )
        return 0;

    _id_0454::_id_37A8( "ac130" );
    var_2 = _id_04B6::_id_22C7();

    if ( var_2 != "success" )
    {
        if ( var_2 != "disconnect" )
            _id_0454::_id_0F50();

        return 0;
    }

    var_2 = _id_3675( self );

    if ( _func_0012( var_2 ) && var_2 )
    {
        _id_044A::_id_26FD( "ac130", self._id_01A8 );
        level._id_05D2._id_2DB9._id_1087 = undefined;
        level._id_05DA = 1;
    }
    else
        _id_0454::_id_0F50();

    return _func_0012( var_2 ) && var_2;
}

_id_2268()
{
    _func_0139( "ambient_ac130_int1" );
    level._id_3376["foo"]["bar"] = "";
    _id_0624( "ai", "in_sight", 0, "ac130_fco_moreenemy" );
    _id_0624( "ai", "in_sight", 1, "ac130_fco_getthatguy" );
    _id_0624( "ai", "in_sight", 2, "ac130_fco_guymovin" );
    _id_0624( "ai", "in_sight", 3, "ac130_fco_getperson" );
    _id_0624( "ai", "in_sight", 4, "ac130_fco_guyrunnin" );
    _id_0624( "ai", "in_sight", 5, "ac130_fco_gotarunner" );
    _id_0624( "ai", "in_sight", 6, "ac130_fco_backonthose" );
    _id_0624( "ai", "in_sight", 7, "ac130_fco_gonnagethim" );
    _id_0624( "ai", "in_sight", 8, "ac130_fco_personnelthere" );
    _id_0624( "ai", "in_sight", 9, "ac130_fco_nailthoseguys" );
    _id_0624( "ai", "in_sight", 11, "ac130_fco_lightemup" );
    _id_0624( "ai", "in_sight", 12, "ac130_fco_takehimout" );
    _id_0624( "ai", "in_sight", 14, "ac130_plt_yeahcleared" );
    _id_0624( "ai", "in_sight", 15, "ac130_plt_copysmoke" );
    _id_0624( "ai", "in_sight", 16, "ac130_fco_rightthere" );
    _id_0624( "ai", "in_sight", 17, "ac130_fco_tracking" );
    _id_0624( "ai", "wounded_crawl", 0, "ac130_fco_movingagain" );
    _id_0625( "ai", "wounded_crawl", undefined, 6 );
    _id_0624( "ai", "wounded_pain", 0, "ac130_fco_doveonground" );
    _id_0624( "ai", "wounded_pain", 1, "ac130_fco_knockedwind" );
    _id_0624( "ai", "wounded_pain", 2, "ac130_fco_downstillmoving" );
    _id_0624( "ai", "wounded_pain", 3, "ac130_fco_gettinbackup" );
    _id_0624( "ai", "wounded_pain", 4, "ac130_fco_yepstillmoving" );
    _id_0624( "ai", "wounded_pain", 5, "ac130_fco_stillmoving" );
    _id_0625( "ai", "wounded_pain", undefined, 12 );
    _id_0624( "weapons", "105mm_ready", 0, "ac130_gnr_gunready1" );
    _id_0624( "weapons", "105mm_fired", 0, "ac130_gnr_shot1" );
    _id_0624( "plane", "rolling_in", 0, "ac130_plt_rollinin" );
    _id_0624( "explosion", "secondary", 0, "ac130_nav_secondaries1" );
    _id_0624( "explosion", "secondary", 1, "ac130_tvo_directsecondary1" );
    _id_0624( "explosion", "secondary", 1, "ac130_tvo_directsecondary2" );
    _id_0625( "explosion", "secondary", undefined, 7 );
    _id_0624( "kill", "single", 0, "ac130_plt_gottahurt" );
    _id_0624( "kill", "single", 1, "ac130_fco_iseepieces" );
    _id_0624( "kill", "single", 2, "ac130_fco_oopsiedaisy" );
    _id_0624( "kill", "single", 3, "ac130_fco_goodkill" );
    _id_0624( "kill", "single", 4, "ac130_fco_yougothim" );
    _id_0624( "kill", "single", 5, "ac130_fco_yougothim2" );
    _id_0624( "kill", "single", 6, "ac130_fco_thatsahit" );
    _id_0624( "kill", "single", 7, "ac130_fco_directhit" );
    _id_0624( "kill", "single", 8, "ac130_fco_rightontarget" );
    _id_0624( "kill", "single", 9, "ac130_fco_okyougothim" );
    _id_0624( "kill", "single", 10, "ac130_fco_within2feet" );
    _id_0624( "kill", "small_group", 0, "ac130_fco_nice" );
    _id_0624( "kill", "small_group", 1, "ac130_fco_directhits" );
    _id_0624( "kill", "small_group", 2, "ac130_fco_iseepieces" );
    _id_0624( "kill", "small_group", 3, "ac130_fco_goodkill" );
    _id_0624( "kill", "small_group", 4, "ac130_fco_yougothim" );
    _id_0624( "kill", "small_group", 5, "ac130_fco_yougothim2" );
    _id_0624( "kill", "small_group", 6, "ac130_fco_thatsahit" );
    _id_0624( "kill", "small_group", 7, "ac130_fco_directhit" );
    _id_0624( "kill", "small_group", 8, "ac130_fco_rightontarget" );
    _id_0624( "kill", "small_group", 9, "ac130_fco_okyougothim" );
    _id_0624( "misc", "action", 0, "ac130_plt_scanrange" );
    _id_0625( "misc", "action", 0, 70 );
    _id_0624( "misc", "action", 1, "ac130_plt_cleanup" );
    _id_0625( "misc", "action", 1, 80 );
    _id_0624( "misc", "action", 2, "ac130_plt_targetreset" );
    _id_0625( "misc", "action", 2, 55 );
    _id_0624( "misc", "action", 3, "ac130_plt_azimuthsweep" );
    _id_0625( "misc", "action", 3, 100 );
}

_id_0624( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0495::_id_1E2E( "allies" ) + var_3;
    var_4 = _id_0495::_id_1E2E( "axis" ) + var_3;

    if ( !_func_0012( level._id_3376[var_0] ) || !_func_0012( level._id_3376[var_0][var_1] ) || !_func_0012( level._id_3376[var_0][var_1][var_2] ) )
    {
        level._id_3376[var_0][var_1][var_2] = _func_00E3();
        level._id_3376[var_0][var_1][var_2]._id_2DF5 = 0;
        level._id_3376[var_0][var_1][var_2]._id_39D3 = [];
    }

    var_5 = level._id_3376[var_0][var_1][var_2]._id_39D3.size;
    level._id_3376[var_0][var_1][var_2]._id_39D3[var_5] = var_3;
}

_id_0625( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( level._id_1005 ) )
        level._id_1005 = [];

    var_4 = 0;

    if ( !_func_0012( level._id_1005[var_0] ) )
        var_4 = 1;
    else if ( !_func_0012( level._id_1005[var_0][var_1] ) )
        var_4 = 1;

    if ( var_4 )
        level._id_1005[var_0][var_1] = _func_00E3();

    if ( _func_0012( var_2 ) )
    {
        level._id_1005[var_0][var_1]._id_1F24 = [];
        level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )] = _func_00E3();
        level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )]._id_41B2["timeoutDuration"] = var_3 * 1000;
        level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )]._id_41B2["lastPlayed"] = var_3 * -1000;
    }
    else
    {
        level._id_1005[var_0][var_1]._id_41B2["timeoutDuration"] = var_3 * 1000;
        level._id_1005[var_0][var_1]._id_41B2["lastPlayed"] = var_3 * -1000;
    }
}

_id_2DD6( var_0 )
{
    _id_0454::_id_2DD7( var_0 );
}

_id_08F9( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( var_0[var_3] != var_1 )
            var_2[var_2.size] = var_0[var_3];
    }

    return var_2;
}

_id_08F8( var_0, var_1 )
{
    var_2 = [];
    var_3 = _func_00B6( var_0 );

    for ( var_4 = var_3.size - 1; var_4 >= 0; var_4-- )
    {
        if ( var_3[var_4] != var_1 )
            var_2[var_2.size] = var_0[var_3[var_4]];
    }

    return var_2;
}

_id_3C2C( var_0 )
{
    return "" + var_0;
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
        self waittill( "spawned_player" );
}

_id_1329()
{
    level waittill( "ac130player_removed" );
    self _meth_802B();
}

_id_3675( var_0 )
{
    self endon( "ac130player_removed" );

    if ( _func_0012( level._id_05DB ) )
        return 0;

    level._id_05DB = var_0;
    level._id_05D2._id_01AB = var_0;
    level._id_05D2._id_2DB9 _meth_82E7();
    level._id_05D2._id_2DB9 thread _id_2DDB();
    level._id_05D2._id_21CE = 0;
    level._id_05D2._id_2DB9 _meth_82DE( "veh_ac130_ext_dist" );
    level._id_05D2._id_2DB9 thread _id_1222();
    var_1 = _func_00E2( var_0, "script_model", level._id_05D2._id_2DB9._id_01A8, "compass_objpoint_ac130_friendly", "compass_objpoint_ac130_enemy" );
    var_1 _meth_8176();
    var_1 _meth_800F( level._id_05D2, "tag_player", ( 0, 80, 32 ), ( 0, -90, 0 ) );
    var_1 thread _id_1329();
    var_0 _meth_8339();
    level._id_05D2._id_2B82 = level._id_05D5;
    thread _id_0454::_id_3D8C( "used_ac130", var_0 );
    var_0 thread _id_4352( 1.0 );
    var_0 thread _id_0454::_id_314F( level._id_05D2._id_2DB9 );

    if ( _func_001D( "camera_thirdPerson" ) )
        var_0 _id_0454::_id_3750( 0 );

    var_0 _id_0454::_id_0532( "ac130_105mm_mp" );
    var_0 _id_0454::_id_0532( "ac130_40mm_mp" );
    var_0 _id_0454::_id_0532( "ac130_25mm_mp" );
    var_0 _meth_80F7( "ac130_105mm_mp" );
    var_0 _meth_8132( "ui_ac130_105mm_ammo", var_0 _meth_812E( "ac130_105mm_mp" ) );
    var_0 _meth_8132( "ui_ac130_40mm_ammo", var_0 _meth_812E( "ac130_40mm_mp" ) );
    var_0 _meth_8132( "ui_ac130_25mm_ammo", var_0 _meth_812E( "ac130_25mm_mp" ) );
    var_0 _meth_8132( "ui_ac130", 1 );
    var_0 _meth_8132( "ui_ac130_thermal", 0 );
    var_0 thread _id_2CC9();
    var_0 _meth_814C( 1.2, 0 );
    var_0 thread _id_0973( var_0 );
    var_0 thread _id_0E64();
    var_0 thread _id_447C();
    var_0 thread _id_0FF7();
    var_0 thread _id_3881();
    var_0 thread _id_0F68();
    var_0 thread _id_31C1( level._id_05D8 * var_0._id_2532 );
    var_0 thread _id_31C5();
    var_0 thread _id_31C2();
    var_0 thread _id_31C8();
    var_0 thread _id_31C3();
    var_0 thread _id_31C6();
    thread _id_05D3();
    return 1;
}

_id_4352( var_0 )
{
    self endon( "disconnect" );
    level endon( "ac130player_removed" );
    wait( var_0 );
    self _meth_814A( game["thermal_vision"], 0 );
    self _meth_8034();
    thread _id_3DC8();
}

_id_2DDB()
{
    wait 0.05;
    _func_007F( level._id_0514["ac130_light_red_blink"], self, "tag_light_belly" );
    _func_007F( level._id_0514["ac130_engineeffect"], self, "tag_body" );
    wait 0.5;
    _func_007F( level._id_0514["ac130_light_white_blink"], self, "tag_light_tail" );
    _func_007F( level._id_0514["ac130_light_red"], self, "tag_light_top" );
}

_id_05D3()
{
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( var_1 != level._id_05DB && var_1._id_0278 == level._id_05DB._id_0278 )
            var_1 thread _id_0454::_id_367C( level._id_05D2._id_0DA3, "tag_origin", 20 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_31C7()
{
    self endon( "ac130player_removed" );
    level waittill( "game_ended" );
    level thread _id_31C0( self, 0 );
}

_id_31C6()
{
    self endon( "ac130player_removed" );
    level waittill( "game_cleanup" );
    level thread _id_31C0( self, 0 );
}

_id_31C4()
{
    self endon( "ac130player_removed" );
    self waittill( "death" );
    level thread _id_31C0( self, 0 );
}

_id_31C3()
{
    self endon( "ac130player_removed" );
    level._id_05D2._id_2DB9 waittill( "crashing" );
    level thread _id_31C0( self, 0 );
}

_id_31C5()
{
    self endon( "ac130player_removed" );
    self waittill( "disconnect" );
    level thread _id_31C0( self, 1 );
}

_id_31C2()
{
    self endon( "ac130player_removed" );
    self waittill( "joined_team" );
    level thread _id_31C0( self, 0 );
}

_id_31C8()
{
    self endon( "ac130player_removed" );
    _id_0362::_id_435E( "joined_spectators", "spawned" );
    level thread _id_31C0( self, 0 );
}

_id_31C1( var_0 )
{
    self endon( "ac130player_removed" );
    var_1 = var_0;
    self _meth_8132( "ui_ac130_use_time", var_1 * 1000 + _func_0020() );
    _id_047D::_id_4349( var_1 );
    self _meth_8132( "ui_ac130_use_time", 0 );
    level thread _id_31C0( self, 0 );
}

_id_31C0( var_0, var_1 )
{
    var_0 notify( "ac130player_removed" );
    level notify( "ac130player_removed" );
    level._id_05D2._id_0DA3 notify( "death" );
    waittillframeend;

    if ( !var_1 )
    {
        var_0 _id_0454::_id_0F50();
        var_0 _meth_812B( "missile_incoming" );
        var_0 _meth_82E7();
        var_0 _meth_8011();
        var_0 _meth_8033();
        var_0 _meth_8035();
        var_0 _meth_814A( level._id_05D2._id_3DC6, 0 );
        var_0._id_25F8 = level._id_05D2._id_3DC6;
        var_0 _meth_814C( 0, 0 );
        var_0 _meth_833A();

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 1 );

        var_2 = _id_0454::_id_1D18( "ac130" );
        var_0 _meth_80F1( var_2 );
        var_0 _meth_80F1( "ac130_105mm_mp" );
        var_0 _meth_80F1( "ac130_40mm_mp" );
        var_0 _meth_80F1( "ac130_25mm_mp" );
        var_0 _meth_8132( "ui_ac130", 0 );
    }

    wait 0.5;
    level._id_05D2._id_2DB9 _meth_82D3( "veh_ac130_ext_dist_fade" );
    wait 0.5;
    level._id_05DB = undefined;
    level._id_05D2._id_2DB9 _meth_82E8();
    level._id_05D2._id_2DB9 _meth_8026();

    if ( _func_0012( level._id_05D2._id_2DB9._id_1087 ) )
    {
        level._id_05DA = 0;
        return;
    }

    var_3 = _func_002D( "script_model", level._id_05D2._id_2DB9 _meth_806E( "tag_origin" ) );
    var_3._id_002F = level._id_05D2._id_2DB9._id_002F;
    var_3 _meth_802C( "vehicle_ac130_coop" );
    var_4 = var_3._id_01A8 + _func_0065( var_3._id_002F ) * 20000;
    var_3 thread _id_2DDB();
    var_3 _meth_8165( var_4, 40.0, 0.0, 0.0 );
    var_3 thread _id_1343( 1 );
    wait 5.0;
    var_3 thread _id_1343( 1 );
    wait 5.0;
    var_3 thread _id_1343( 1 );
    level._id_05DA = 0;
    wait 30.0;
    var_3 _meth_802B();
}

_id_1222()
{
    self endon( "death" );
    self endon( "crashing" );
    level endon( "game_ended" );
    level endon( "ac130player_removed" );
    self._id_010C = 999999;
    self._id_0163 = 1000;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( _func_0012( level._id_05DB ) && level._id_3D7E && _func_00F1( var_1 ) && var_1._id_0278 == level._id_05DB._id_0278 && !_func_0012( level._id_2B64 ) )
            continue;

        if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" || var_4 == "MOD_EXPLOSIVE_BULLET" )
            continue;

        self._id_43D8 = 1;
        var_10 = var_0;

        if ( _func_00F1( var_1 ) )
            var_1 _id_0471::_id_40C6( "ac130" );

        _id_04B6::_id_252B( var_1, var_9, level._id_05D2 );

        if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
            var_1._id_01AB _id_0471::_id_40C6( "ac130" );

        self._id_008D += var_10;

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_00F1( var_1 ) )
            {
                thread _id_0485::_id_4273( level._id_05DB, self, undefined, var_1, var_0, var_4, var_9 );
                thread _id_0454::_id_3D8C( "callout_destroyed_ac130", var_1 );
                var_1 thread _id_048D::_id_1EAD( "kill", 400, var_9, var_4 );
                var_1 notify( "destroyed_killstreak" );
            }

            level thread _id_1089( 10.0 );
        }
    }
}

_id_05D6()
{
    wait 0.05;
    var_0 = _func_002D( "script_model", level._id_05D2 _meth_806E( "tag_player" ) );
    var_0 _meth_802C( "vehicle_ac130_coop" );
    var_0._id_0277 = "vehicle_ac130_coop";
    var_0 _meth_8177( 1 );
    var_0._id_0163 = 1000;
    var_0._id_010C = var_0._id_0163;
    var_0 _meth_800F( level._id_05D2, "tag_player", ( 0, 80, 32 ), ( -25, 0, 0 ) );
    level._id_05D2._id_2DB9 = var_0;
    level._id_05D2._id_2DB9 _meth_82E8();
    var_1 = _func_002D( "script_model", level._id_05D2 _meth_806E( "tag_player" ) );
    var_1 _meth_802C( "tag_origin" );
    var_1 _meth_82E8();
    var_1._id_0277 = "ac130CameraModel";
    var_1 _meth_800F( level._id_05D2, "tag_player", ( 0, 0, 32 ), ( -25, 0, 0 ) );
    level._id_05D2._id_0DA3 = var_1;
    level._id_05DB = level._id_2EEE[0];
}

_id_2CC9()
{
    self endon( "ac130player_removed" );
    wait 0.05;
    thread _id_40F5();
    thread _id_40F9();
    thread _id_40B1();
}

_id_40F5()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        self _meth_8132( "ui_ac130_coord1_posx", _func_0047( level._id_05D2._id_2DB9._id_01A8[0] ) );
        self _meth_8132( "ui_ac130_coord1_posy", _func_0047( level._id_05D2._id_2DB9._id_01A8[1] ) );
        self _meth_8132( "ui_ac130_coord1_posz", _func_0047( level._id_05D2._id_2DB9._id_01A8[2] ) );
        wait 0.5;
    }
}

_id_40F9()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        self _meth_8132( "ui_ac130_coord2_posx", _func_0047( self._id_01A8[0] ) );
        self _meth_8132( "ui_ac130_coord2_posy", _func_0047( self._id_01A8[1] ) );
        self _meth_8132( "ui_ac130_coord2_posz", _func_0047( self._id_01A8[2] ) );
        wait 0.3;
    }
}

_id_40B1()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        var_0 = self _meth_8023();
        var_1 = self _meth_8104();
        var_2 = _func_0066( var_1 );
        var_3 = var_0 + var_2 * 15000;
        var_4 = _func_0033( var_0, var_3 );
        self _meth_8132( "ui_ac130_coord3_posx", _func_0047( var_4[0] ) );
        self _meth_8132( "ui_ac130_coord3_posy", _func_0047( var_4[1] ) );
        self _meth_8132( "ui_ac130_coord3_posz", _func_0047( var_4[2] ) );
        wait 0.1;
    }
}

_id_05DD()
{
    self endon( "ac130player_removed" );
    level endon( "post_effects_disabled" );
    var_0 = 5;

    for (;;)
    {
        self _meth_8070( "ac130", var_0 );
        wait( var_0 );
    }
}

_id_32B0( var_0 )
{
    level notify( "stop_rotatePlane_thread" );
    level endon( "stop_rotatePlane_thread" );

    if ( var_0 == "on" )
    {
        var_1 = 10;
        var_2 = level._id_05D7["rotate"] / 360 * var_1;
        level._id_05D2 _meth_816E( level._id_05D2._id_002F[2] + var_1, var_2, var_2, 0 );

        for (;;)
        {
            level._id_05D2 _meth_816E( 360, level._id_05D7["rotate"] );
            wait( level._id_05D7["rotate"] );
        }
    }
    else if ( var_0 == "off" )
    {
        var_3 = 10;
        var_2 = level._id_05D7["rotate"] / 360 * var_3;
        level._id_05D2 _meth_816E( level._id_05D2._id_002F[2] + var_3, var_2, 0, var_2 );
    }
}

_id_0973( var_0 )
{
    self _meth_8016( level._id_05D2, "tag_player", 1.0, 35, 35, 35, 35 );
    self _meth_8103( level._id_05D2 _meth_806F( "tag_player" ) );
}

_id_0E64()
{
    self endon( "ac130player_removed" );
    wait 0.05;
    self _meth_8114();

    for (;;)
    {
        self waittill( "weapon_change", var_0 );
        thread _id_2DD6( "ac130_weapon_switch" );

        switch ( var_0 )
        {
            case "ac130_105mm_mp":
                self _meth_8132( "ui_ac130_weapon", 0 );
                break;
            case "ac130_40mm_mp":
                self _meth_8132( "ui_ac130_weapon", 1 );
                break;
            case "ac130_25mm_mp":
                self _meth_8132( "ui_ac130_weapon", 2 );
                break;
        }
    }
}

_id_447C()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        var_0 = self _meth_80F3();

        switch ( var_0 )
        {
            case "ac130_105mm_mp":
                thread _id_1F29();
                _func_008F( 0.2, 1, level._id_05D2._id_2DB9._id_01A8, 1000 );
                self _meth_8132( "ui_ac130_105mm_ammo", self _meth_812E( var_0 ) );
                break;
            case "ac130_40mm_mp":
                _func_008F( 0.1, 0.5, level._id_05D2._id_2DB9._id_01A8, 1000 );
                self _meth_8132( "ui_ac130_40mm_ammo", self _meth_812E( var_0 ) );
                break;
            case "ac130_25mm_mp":
                self _meth_8132( "ui_ac130_25mm_ammo", self _meth_812E( var_0 ) );
                break;
        }

        if ( self _meth_812E( var_0 ) )
            continue;

        thread _id_448C( var_0 );
    }
}

_id_448C( var_0 )
{
    self endon( "ac130player_removed" );
    wait( level._id_448D[var_0] );
    self _meth_812C( var_0, 9999 );

    switch ( var_0 )
    {
        case "ac130_105mm_mp":
            self _meth_8132( "ui_ac130_105mm_ammo", self _meth_812E( var_0 ) );
            break;
        case "ac130_40mm_mp":
            self _meth_8132( "ui_ac130_40mm_ammo", self _meth_812E( var_0 ) );
            break;
        case "ac130_25mm_mp":
            self _meth_8132( "ui_ac130_25mm_ammo", self _meth_812E( var_0 ) );
            break;
    }

    if ( self _meth_80F3() == var_0 )
    {
        self _meth_80F1( var_0 );
        _id_0454::_id_0532( var_0 );
        self _meth_80F7( var_0 );
    }
}

_id_3DC8()
{
    self endon( "ac130player_removed" );

    if ( _id_0454::_id_1CF4( "ac130_thermal_enabled", 1 ) == 0 )
        return;

    var_0 = 0;
    self _meth_8033();
    self _meth_814A( level._id_05D2._id_174C, 1 );
    self._id_25F8 = level._id_05D2._id_174C;
    self _meth_8150( "switch thermal", "+usereload" );
    self _meth_8150( "switch thermal", "+activate" );

    for (;;)
    {
        self waittill( "switch thermal" );

        if ( !var_0 )
        {
            self _meth_8031();
            self _meth_814A( level._id_05D2._id_3DC6, 0.62 );
            self._id_25F8 = level._id_05D2._id_3DC6;
            self _meth_8132( "ui_ac130_thermal", 1 );
        }
        else
        {
            self _meth_8033();
            self _meth_814A( level._id_05D2._id_174C, 0.51 );
            self._id_25F8 = level._id_05D2._id_174C;
            self _meth_8132( "ui_ac130_thermal", 0 );
        }

        var_0 = !var_0;
    }
}

_id_0F68()
{
    self endon( "ac130player_removed" );
    wait 6;
    _id_0F69();

    for (;;)
    {
        wait( _func_003E( 40, 80 ) );
        _id_0F69();
    }
}

_id_0F69()
{
    if ( _func_0012( level._id_2F0C ) && _func_006C( _func_006F( level._id_2F0C ), "25" ) )
        return;

    _func_0085( level._id_0514["cloud"], level._id_05D2, "tag_player", level._id_05DB );
}

_id_1F29()
{
    self endon( "ac130player_removed" );
    level notify( "gun_fired_and_ready_105mm" );
    level endon( "gun_fired_and_ready_105mm" );
    wait 0.5;

    if ( _func_003B( 2 ) == 0 )
        thread _id_1002( "weapons", "105mm_fired" );

    wait 5.0;
    thread _id_1002( "weapons", "105mm_ready" );
}

_id_3881()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        self waittill( "projectile_impact", var_0, var_1, var_2 );

        if ( _func_006C( _func_006F( var_0 ), "105" ) )
        {
            _func_008F( 0.4, 1.0, var_1, 3500 );
            self _meth_8132( "ui_ac130_darken", 1 );
        }
        else if ( _func_006C( _func_006F( var_0 ), "40" ) )
            _func_008F( 0.2, 0.5, var_1, 2000 );

        if ( _id_0454::_id_1CF4( "ac130_ragdoll_deaths", 0 ) )
            thread _id_3882( var_1, var_0 );

        wait 0.05;
    }
}

_id_3882( var_0, var_1 )
{
    wait 0.1;
    _func_0086( var_0, level._id_2D88[var_1], level._id_2D88[var_1] / 2, level._id_2D87[var_1] );
}

_id_061E()
{
    self endon( "death" );
    var_0 = 0.75;
    wait( _func_003C( 3.0 ) );

    for (;;)
    {
        if ( level._id_05DB )
            _func_0085( level._id_0514["beacon"], self, "j_spine4", level._id_05DB );

        wait( var_0 );
    }
}

_id_0FF7()
{
    thread _id_172F();
    thread _id_0FFA();
    thread _id_0FF9();
    thread _id_0FFC();
    thread _id_1003();
    thread _id_0FFE();
    thread _id_0FFF();
    thread _id_0FF8();
}

_id_0FFA()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        if ( _id_0FFB() )
            thread _id_1002( "ai", "in_sight" );

        wait( _func_003E( 1, 3 ) );
    }
}

_id_0FFB()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( !_func_0012( var_0[var_1] ) )
            continue;

        if ( !_func_00E5( var_0[var_1] ) )
            continue;

        if ( _id_0362::_id_44B6( level._id_05DB _meth_8023(), level._id_05DB _meth_8104(), var_0[var_1]._id_01A8, level._id_1031["5"] ) )
            return 1;

        wait 0.05;
    }

    return 0;
}

_id_0FF9()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        level waittill( "ai_crawling", var_0 );
        thread _id_1002( "ai", "wounded_crawl" );
    }
}

_id_0FFC()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        level waittill( "ai_pain", var_0 );
        thread _id_1002( "ai", "wounded_pain" );
    }
}

_id_1003()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        level waittill( "player_destroyed_car", var_0, var_1 );
        wait 1;
        thread _id_1002( "explosion", "secondary" );
    }
}

_id_172F()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        level waittill( "ai_killed", var_0 );
        thread _id_0FFD( var_0, level._id_05DB );
    }
}

_id_0FFD( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        return;

    if ( !_func_00F1( var_1 ) )
        return;

    level._id_1725++;
    level notify( "enemy_killed" );
}

_id_0FFE()
{
    self endon( "ac130player_removed" );
    var_0 = 1;

    for (;;)
    {
        level waittill( "enemy_killed" );
        wait( var_0 );
        var_1 = "kill";
        var_2 = undefined;

        if ( level._id_1725 >= 2 )
            var_2 = "small_group";
        else
        {
            var_2 = "single";

            if ( _func_003B( 3 ) != 1 )
            {
                level._id_1725 = 0;
                continue;
            }
        }

        level._id_1725 = 0;
        thread _id_1002( var_1, var_2, 1 );
    }
}

_id_0FFF()
{
    _id_0362::_id_0908( _func_00E0( "context_dialog_car", "targetname" ), ::_id_1000, "car" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_truck", "targetname" ), ::_id_1000, "truck" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_building", "targetname" ), ::_id_1000, "building" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_wall", "targetname" ), ::_id_1000, "wall" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_field", "targetname" ), ::_id_1000, "field" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_road", "targetname" ), ::_id_1000, "road" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_church", "targetname" ), ::_id_1000, "church" );
    _id_0362::_id_0908( _func_00E0( "context_dialog_ditch", "targetname" ), ::_id_1000, "ditch" );
    thread _id_1001();
}

_id_1001()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        level waittill( "context_location", var_0 );

        if ( !_func_0012( var_0 ) )
            continue;

        if ( !_id_0362::_id_1939( "allow_context_sensative_dialog" ) )
            continue;

        thread _id_1002( "location", var_0 );
        wait( 5 + _func_003C( 10 ) );
    }
}

_id_1000( var_0 )
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        self waittill( "trigger", var_1 );

        if ( !_func_0012( var_1 ) )
            continue;

        if ( !_func_0012( var_1._id_0278 ) || var_1._id_0278 != "axis" )
            continue;

        level notify( "context_location", var_0 );
        wait 5;
    }
}

_id_1007( var_0 )
{
    if ( var_0._id_3505 != "axis" )
        return;

    thread _id_1006( var_0 );
    var_0 endon( "death" );

    while ( !_id_0362::_id_44B6( level._id_05DB _meth_8023(), level._id_05DB _meth_8104(), var_0._id_01A8, level._id_1031["45"] ) )
        wait 0.5;

    _id_1002( "vehicle", "incoming" );
}

_id_1006( var_0 )
{
    var_0 waittill( "death" );
    thread _id_1002( "vehicle", "death" );
}

_id_0FF8()
{
    self endon( "ac130player_removed" );

    for (;;)
    {
        if ( _func_0012( level._id_3089 ) && level._id_3089 == 1 )
            level waittill( "radio_not_in_use" );

        var_0 = _func_0020();

        if ( var_0 - level._id_25BF >= 3000 )
        {
            level._id_25BF = var_0;
            thread _id_1002( "misc", "action" );
        }

        wait 0.25;
    }
}

_id_1002( var_0, var_1, var_2 )
{
    level endon( "ac130player_removed" );

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_id_0362::_id_1939( "allow_context_sensative_dialog" ) )
    {
        if ( var_2 )
            _id_0362::_id_194A( "allow_context_sensative_dialog" );
        else
            return;
    }

    var_3 = undefined;
    var_4 = _func_003B( level._id_3376[var_0][var_1].size );

    if ( level._id_3376[var_0][var_1][var_4]._id_2DF5 == 1 )
    {
        for ( var_5 = 0; var_5 < level._id_3376[var_0][var_1].size; var_5++ )
        {
            var_4++;

            if ( var_4 >= level._id_3376[var_0][var_1].size )
                var_4 = 0;

            if ( level._id_3376[var_0][var_1][var_4]._id_2DF5 == 1 )
                continue;

            var_3 = var_4;
            break;
        }

        if ( !_func_0012( var_3 ) )
        {
            for ( var_5 = 0; var_5 < level._id_3376[var_0][var_1].size; var_5++ )
                level._id_3376[var_0][var_1][var_5]._id_2DF5 = 0;

            var_3 = _func_003B( level._id_3376[var_0][var_1].size );
        }
    }
    else
        var_3 = var_4;

    if ( _id_1004( var_0, var_1, var_3 ) )
        return;

    level._id_3376[var_0][var_1][var_3]._id_2DF5 = 1;
    var_6 = _func_003B( level._id_3376[var_0][var_1][var_3].size );
    _id_2F3A( level._id_3376[var_0][var_1][var_3]._id_39D3[var_6], var_2 );
}

_id_1004( var_0, var_1, var_2 )
{
    if ( !_func_0012( level._id_1005 ) )
        return 0;

    if ( !_func_0012( level._id_1005[var_0] ) )
        return 0;

    if ( !_func_0012( level._id_1005[var_0][var_1] ) )
        return 0;

    if ( _func_0012( level._id_1005[var_0][var_1]._id_1F24 ) && _func_0012( level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )] ) )
    {
        var_3 = _func_0020();

        if ( var_3 - level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )]._id_41B2["lastPlayed"] < level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )]._id_41B2["timeoutDuration"] )
            return 1;

        level._id_1005[var_0][var_1]._id_1F24[_id_3C2C( var_2 )]._id_41B2["lastPlayed"] = var_3;
    }
    else if ( _func_0012( level._id_1005[var_0][var_1]._id_41B2 ) )
    {
        var_3 = _func_0020();

        if ( var_3 - level._id_1005[var_0][var_1]._id_41B2["lastPlayed"] < level._id_1005[var_0][var_1]._id_41B2["timeoutDuration"] )
            return 1;

        level._id_1005[var_0][var_1]._id_41B2["lastPlayed"] = var_3;
    }

    return 0;
}

_id_2F3A( var_0, var_1, var_2 )
{
    if ( !_func_0012( level._id_3089 ) )
        level._id_3089 = 0;

    if ( !_func_0012( var_1 ) )
        var_1 = 0;

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    var_2 *= 1000;
    var_3 = _func_0020();
    var_4 = 0;
    var_4 = _id_2DDC( var_0 );

    if ( var_4 )
        return;

    if ( !var_1 )
        return;

    level._id_308B[level._id_308B.size] = var_0;

    while ( !var_4 )
    {
        if ( level._id_3089 )
            level waittill( "radio_not_in_use" );

        if ( var_2 > 0 && _func_0020() - var_3 > var_2 )
            break;

        if ( !_func_0012( level._id_05DB ) )
            break;

        var_4 = _id_2DDC( level._id_308B[0] );

        if ( !level._id_3089 && _func_0012( level._id_05DB ) && !var_4 )
        {

        }
    }

    level._id_308B = _id_08F8( level._id_308B, 0 );
}

_id_2DDC( var_0 )
{
    if ( level._id_3089 )
        return 0;

    if ( !_func_0012( level._id_05DB ) )
        return 0;

    level._id_3089 = 1;

    if ( self._id_0278 == "allies" || self._id_0278 == "axis" )
    {
        var_0 = _id_0495::_id_1E2E( self._id_0278 ) + var_0;
        level._id_05DB _meth_812A( var_0 );
    }

    wait 4.0;
    level._id_3089 = 0;
    level._id_25BF = _func_0020();
    level notify( "radio_not_in_use" );
    return 1;
}

_id_1269( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = 16;
    var_7 = 360 / var_6;
    var_8 = [];

    for ( var_9 = 0; var_9 < var_6; var_9++ )
    {
        var_10 = var_7 * var_9;
        var_11 = _func_0040( var_10 ) * var_1;
        var_12 = _func_003F( var_10 ) * var_1;
        var_13 = var_0[0] + var_11;
        var_14 = var_0[1] + var_12;
        var_15 = var_0[2];
        var_8[var_8.size] = ( var_13, var_14, var_15 );
    }

    if ( _func_0012( var_4 ) )
        wait( var_4 );

    thread _id_126A( var_8, var_2, var_3, var_5, var_0 );
}

_id_126A( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    if ( !_func_0012( var_4 ) )
        var_3 = 0;

    for ( var_5 = 0; var_5 < var_0.size; var_5++ )
    {
        var_6 = var_0[var_5];

        if ( var_5 + 1 >= var_0.size )
            var_7 = var_0[0];
        else
            var_7 = var_0[var_5 + 1];

        thread _id_127E( var_6, var_7, var_1, var_2 );

        if ( var_3 )
            thread _id_127E( var_4, var_6, var_1, var_2 );
    }
}

_id_127E( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = ( 1, 1, 1 );

    for ( var_4 = 0; var_4 < var_2 * 20; var_4++ )
        wait 0.05;
}

_id_1F8F()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "stinger_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_2 ) || var_2 != level._id_05D2._id_2DB9 )
            continue;

        var_1 thread _id_3BE4( var_0, var_0._id_0278 );
    }
}

_id_131F( var_0 )
{
    wait( var_0 );
    self _meth_802B();
}

_id_3BE4( var_0, var_1 )
{
    self endon( "death" );

    if ( _func_0012( level._id_05DB ) )
        level._id_05DB _meth_812A( "missile_incoming" );

    level._id_05D2._id_21CE = 1;
    var_2 = level._id_05D2._id_2DB9;
    self _meth_8085( var_2 );
    var_3 = 0;
    var_4 = var_2 _meth_80A8( 0, 0, 0 );
    var_5 = _func_0055( self._id_01A8, var_4 );
    var_6 = _func_005F( var_4 - self._id_01A8 );

    for (;;)
    {
        if ( !_func_0012( level._id_05DB ) || _func_0012( level._id_05D2._id_2DB9._id_1087 ) && level._id_05D2._id_2DB9._id_1087 == 1 )
        {
            self _meth_8086( level._id_05D2._id_01A8 + ( 0, 0, 100000 ) );
            return;
        }

        var_4 = var_2 _meth_80A8( 0, 0, 0 );
        var_7 = _func_0055( self._id_01A8, var_4 );

        if ( var_7 < 3000 && var_2 == level._id_05D2._id_2DB9 && level._id_05D2._id_2B82 > 0 )
        {
            level._id_05D2._id_2B82--;
            var_8 = var_2 _id_1343();
            self _meth_8085( var_8 );
            var_2 = var_8;

            if ( _func_0012( level._id_05DB ) )
                level._id_05DB _meth_812B( "missile_incoming" );

            return;
        }

        if ( var_7 < var_5 )
        {
            var_9 = ( var_5 - var_7 ) * 20;
            var_10 = var_7 / var_9;

            if ( var_10 < 1.5 && !var_3 && var_2 == level._id_05D2._id_2DB9 )
            {
                if ( _func_0012( level._id_05DB ) )
                    level._id_05DB _meth_812A( "fasten_seatbelts" );

                var_3 = 1;
            }

            var_5 = var_7;
        }

        var_11 = _func_005F( var_4 - self._id_01A8 );

        if ( _func_005D( var_11, var_6 ) < 0 )
        {
            if ( _func_0012( level._id_05DB ) )
            {
                level._id_05DB _meth_812B( "missile_incoming" );

                if ( level._id_05DB._id_0278 != var_1 )
                    _func_008C( self._id_01A8, 1000, 1000, 1000, var_0, "MOD_EXPLOSIVE", "stinger_mp" );
            }

            self _meth_82E8();
            wait 0.05;
            self _meth_802B();
        }
        else
            var_6 = var_11;

        wait 0.05;
    }
}

_id_1F8E()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "sam_fired", var_0, var_1, var_2 );

        if ( !_func_0012( var_2 ) || var_2 != level._id_05D2._id_2DB9 )
            continue;

        level thread _id_3328( var_0, var_0._id_0278, var_1 );
    }
}

_id_3328( var_0, var_1, var_2 )
{
    if ( _func_0012( level._id_05DB ) )
        level._id_05DB _meth_812A( "missile_incoming" );

    level._id_05D2._id_21CE = 1;
    var_3 = level._id_05D2._id_2DB9;
    var_4 = 0;
    var_5 = [];
    var_6 = var_3 _meth_80A8( 0, 0, 0 );

    for ( var_7 = 0; var_7 < var_2.size; var_7++ )
    {
        if ( _func_0012( var_2[var_7] ) )
        {
            var_5[var_7] = _func_0055( var_2[var_7]._id_01A8, var_6 );
            var_2[var_7]._id_25F7 = _func_005F( var_6 - var_2[var_7]._id_01A8 );
            continue;
        }

        var_5[var_7] = undefined;
    }

    for (;;)
    {
        if ( !_func_0012( level._id_05DB ) || _func_0012( level._id_05D2._id_2DB9._id_1087 ) && level._id_05D2._id_2DB9._id_1087 == 1 )
        {
            for ( var_7 = 0; var_7 < var_2.size; var_7++ )
            {
                if ( _func_0012( var_2[var_7] ) )
                    var_2[var_7] _meth_8086( level._id_05D2._id_01A8 + ( 0, 0, 100000 ) );
            }

            return;
        }

        var_6 = var_3 _meth_80A8( 0, 0, 0 );
        var_8 = [];

        for ( var_7 = 0; var_7 < var_2.size; var_7++ )
        {
            if ( _func_0012( var_2[var_7] ) )
                var_8[var_7] = _func_0055( var_2[var_7]._id_01A8, var_6 );
        }

        if ( !_func_0012( level._id_05DB ) )
            return;

        for ( var_7 = 0; var_7 < var_8.size; var_7++ )
        {
            if ( _func_0012( var_8[var_7] ) )
            {
                if ( var_8[var_7] < 3000 && var_3 == level._id_05D2._id_2DB9 && level._id_05D2._id_2B82 > 0 )
                {
                    level._id_05D2._id_2B82--;
                    var_9 = var_3 _id_1343();

                    for ( var_10 = 0; var_10 < var_2.size; var_10++ )
                    {
                        if ( _func_0012( var_2[var_10] ) )
                            var_2[var_10] _meth_8085( var_9 );
                    }

                    if ( _func_0012( level._id_05DB ) )
                        level._id_05DB _meth_812B( "missile_incoming" );

                    return;
                }

                if ( var_8[var_7] < var_5[var_7] )
                {
                    var_11 = ( var_5[var_7] - var_8[var_7] ) * 20;
                    var_12 = var_8[var_7] / var_11;

                    if ( var_12 < 1.5 && !var_4 && var_3 == level._id_05D2._id_2DB9 )
                    {
                        if ( _func_0012( level._id_05DB ) )
                            level._id_05DB _meth_812A( "fasten_seatbelts" );

                        var_4 = 1;
                    }

                    var_5[var_7] = var_8[var_7];
                }

                var_13 = _func_005F( var_6 - var_2[var_7]._id_01A8 );

                if ( _func_005D( var_13, var_2[var_7]._id_25F7 ) < 0 )
                {
                    if ( _func_0012( level._id_05DB ) )
                    {
                        level._id_05DB _meth_812B( "missile_incoming" );

                        if ( level._id_3D7E )
                        {
                            if ( level._id_05DB._id_0278 != var_1 )
                                _func_008C( var_2[var_7]._id_01A8, 1000, 1000, 1000, var_0, "MOD_EXPLOSIVE", "sam_projectile_mp" );
                        }
                        else
                            _func_008C( var_2[var_7]._id_01A8, 1000, 1000, 1000, var_0, "MOD_EXPLOSIVE", "sam_projectile_mp" );
                    }

                    var_2[var_7] _meth_82E8();
                    wait 0.05;
                    var_2[var_7] _meth_802B();
                }
            }
        }

        wait 0.05;
    }
}

_id_1089( var_0 )
{
    level._id_05D2._id_2DB9 notify( "crashing" );
    level._id_05D2._id_2DB9._id_1087 = 1;
    _func_007F( level._id_0514["ac130_explode"], level._id_05D2._id_2DB9, "tag_deathfx" );
    wait 0.25;
    level._id_05D2._id_2DB9 _meth_82E8();
}

_id_2F12( var_0 )
{
    for ( var_1 = 0; var_1 < var_0; var_1++ )
    {
        thread _id_0818();
        wait( _func_003E( 0.1, 0.25 ) );
    }
}

_id_1343( var_0 )
{
    self _meth_82D3( "ac130_flare_burst" );

    if ( !_func_0012( var_0 ) )
    {
        var_1 = _func_002D( "script_origin", level._id_05D2._id_2DB9._id_01A8 );
        var_1._id_002F = level._id_05D2._id_2DB9._id_002F;
        var_1 _meth_8169( ( 0, 0, 0 ), 5.0 );
        thread _id_2F12( 10 );
        var_1 thread _id_131F( 5.0 );
        return var_1;
    }
    else
        thread _id_2F12( 5 );
}

_id_0819()
{
    level._id_0514["angel_flare_geotrail"] = _func_007D( "fx/smoke/angel_flare_geotrail" );
    level._id_0514["angel_flare_swirl"] = _func_007D( "fx/smoke/angel_flare_swirl_runner" );
}

_id_0818()
{
    var_0 = _func_002D( "script_model", self._id_01A8 );
    var_0 _meth_802C( "angel_flare_rig" );
    var_0._id_01A8 = self _meth_806E( "tag_flash_flares" );
    var_0._id_002F = self _meth_806F( "tag_flash_flares" );
    var_0._id_002F = ( var_0._id_002F[0], var_0._id_002F[1] + 180, var_0._id_002F[2] + -90 );
    var_1 = level._id_0514["angel_flare_geotrail"];
    var_0 _meth_817D( "ac130_angel_flares0" + ( _func_003B( 3 ) + 1 ) );
    wait 0.1;
    _func_007F( var_1, var_0, "flare_left_top" );
    _func_007F( var_1, var_0, "flare_right_top" );
    wait 0.05;
    _func_007F( var_1, var_0, "flare_left_bot" );
    _func_007F( var_1, var_0, "flare_right_bot" );
    wait 3.0;
    _func_0080( var_1, var_0, "flare_left_top" );
    _func_0080( var_1, var_0, "flare_right_top" );
    _func_0080( var_1, var_0, "flare_left_bot" );
    _func_0080( var_1, var_0, "flare_right_bot" );
    var_0 _meth_802B();
}
