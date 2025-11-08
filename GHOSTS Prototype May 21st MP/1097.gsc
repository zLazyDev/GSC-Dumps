
_id_275E()
{
    if ( _func_0012( level._id_0543 ) )
        return;

    level._id_0543 = 1;
    level._id_1102 = _func_001C( "createfx" ) != "";
    _id_0362::_id_3C41();
    _id_0454::_id_22A1();
    _id_0454::_id_22B5();
    _id_0454::_id_22A3();
    level._id_1AEA = 0;
    level._id_1946 = _func_00E3();
    level._id_1946 _id_0362::_id_0958();

    if ( !_func_0012( level._id_1939 ) )
    {
        level._id_1939 = [];
        level._id_1957 = [];
    }

    level._id_320A = _func_001E( "scr_RequiredMapAspectratio", 1 );
    level._id_10F0 = _id_0480::_id_10FA;
    level._id_214C = _id_0480::_id_3713;
    level._id_262E = _id_0454::_id_262D;
    thread _id_0496::_id_21FD();

    if ( !_func_0012( level._id_1A56 ) )
        level._id_1A56 = [];

    level._id_1A56["precacheMpAnim"] = ::_func_0105;
    level._id_1A56["scriptModelPlayAnim"] = ::_meth_817D;
    level._id_1A56["scriptModelClearAnim"] = ::_meth_817E;

    if ( !level._id_1102 )
    {
        thread _id_044D::_id_28D6();
        thread _id_044F::_id_307A();
        thread _id_0451::_id_275E();
        thread _id_043E::_id_21FD();
        thread _id_035F::_id_21FD();
        thread _id_035E::_id_21FD();
        thread _id_035C::_id_21FD();
    }

    if ( _func_013A( "thermal" ) == "invert" )
    {
        game["thermal_vision"] = "thermal_snowlevel_mp";
        _func_00B5( "thermalbody_snowlevel" );
    }
    else
        game["thermal_vision"] = "thermal_mp";

    _func_0133( "", 0 );
    _func_0134( "default_night_mp" );
    _func_0135( "missilecam" );
    _func_0136( game["thermal_vision"] );
    _func_0137( "near_death_mp", 0 );
    var_0 = _func_00E0( "lantern_glowFX_origin", "targetname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] thread _id_254B();

    _id_0438::_id_222B();
    _id_0437::_id_275E();
    _id_3794();
    thread _id_0360::_id_22A0();

    if ( level._id_1102 )
    {
        _id_0492::_id_36E5();
        _id_043B::_id_10FB();
    }

    if ( _func_001C( "r_reflectionProbeGenerate" ) == "1" )
    {
        _id_0492::_id_36E5();
        _id_0445::_id_275E();
        level waittill( "eternity" );
    }

    thread _id_0445::_id_275E();

    for ( var_2 = 0; var_2 < 6; var_2++ )
    {
        switch ( var_2 )
        {
            case 0:
                var_3 = "trigger_multiple";
                break;
            case 1:
                var_3 = "trigger_once";
                break;
            case 2:
                var_3 = "trigger_use";
                break;
            case 3:
                var_3 = "trigger_radius";
                break;
            case 4:
                var_3 = "trigger_lookat";
                break;
            default:
                var_3 = "trigger_damage";
                break;
        }

        var_4 = _func_00E0( var_3, "classname" );

        for ( var_1 = 0; var_1 < var_4.size; var_1++ )
        {
            if ( _func_0012( var_4[var_1]._id_34CA ) )
                var_4[var_1]._id_340D = var_4[var_1]._id_34CA;

            if ( _func_0012( var_4[var_1]._id_340D ) )
                level thread _id_1808( var_4[var_1] );
        }
    }

    thread _id_0435::_id_275E();
    level._id_1A56["damagefeedback"] = _id_0471::_id_40C6;
    level._id_1A56["setTeamHeadIcon"] = _id_0440::_id_3749;
    level._id_255B = ::_meth_802D;
    level._id_2559 = ::_meth_802E;
    level._id_0FE9 = ::_meth_82EE;
    level._id_146E = ::_meth_82ED;
    _func_0017( "sm_sunShadowScale", 1 );
    _func_0017( "sm_spotLightScoreModelScale", 0 );
    _func_0017( "r_specularcolorscale", 2.5 );
    _func_0017( "r_diffusecolorscale", 1 );
    _func_0017( "r_lightGridEnableTweaks", 0 );
    _func_0017( "r_lightGridIntensity", 1 );
    _func_0017( "r_lightGridContrast", 0 );
    _func_0017( "ui_showInfo", 1 );
    _func_0017( "ui_showMinimap", 1 );
    _id_3792();
    _func_0076( "bomb_site_mp" );
    level._id_1889 = 0;
    level._id_26AD = "vehicle_aas_72x_mp";
}

_id_1808( var_0 )
{
    level endon( "killexplodertridgers" + var_0._id_340D );
    var_0 waittill( "trigger" );

    if ( _func_0012( var_0._id_33C9 ) && _func_003C( 1 ) > var_0._id_33C9 )
    {
        if ( _func_0012( var_0._id_02E3 ) )
            wait( var_0._id_02E3 );
        else
            wait 4;

        level thread _id_1808( var_0 );
        return;
    }

    _id_0362::_id_1800( var_0._id_340D );
    level notify( "killexplodertridgers" + var_0._id_340D );
}

_id_3794()
{
    var_0 = _func_00E0( "script_brushmodel", "classname" );
    var_1 = _func_00E0( "script_model", "classname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_0[var_0.size] = var_1[var_2];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( _func_0012( var_0[var_2]._id_34CA ) )
            var_0[var_2]._id_340D = var_0[var_2]._id_34CA;

        if ( _func_0012( var_0[var_2]._id_340D ) )
        {
            if ( var_0[var_2]._id_0182 == "fx" && ( !_func_0012( var_0[var_2]._id_0277 ) || var_0[var_2]._id_0277 != "exploderchunk" ) )
            {
                var_0[var_2] _meth_82E8();
                continue;
            }

            if ( _func_0012( var_0[var_2]._id_0277 ) && var_0[var_2]._id_0277 == "exploder" )
            {
                var_0[var_2] _meth_82E8();
                var_0[var_2] _meth_8176();
                continue;
            }

            if ( _func_0012( var_0[var_2]._id_0277 ) && var_0[var_2]._id_0277 == "exploderchunk" )
            {
                var_0[var_2] _meth_82E8();
                var_0[var_2] _meth_8176();
            }
        }
    }

    var_3 = [];
    var_4 = _func_00E0( "script_brushmodel", "classname" );

    for ( var_2 = 0; var_2 < var_4.size; var_2++ )
    {
        if ( _func_0012( var_4[var_2]._id_34CA ) )
            var_4[var_2]._id_340D = var_4[var_2]._id_34CA;

        if ( _func_0012( var_4[var_2]._id_340D ) )
            var_3[var_3.size] = var_4[var_2];
    }

    var_4 = _func_00E0( "script_model", "classname" );

    for ( var_2 = 0; var_2 < var_4.size; var_2++ )
    {
        if ( _func_0012( var_4[var_2]._id_34CA ) )
            var_4[var_2]._id_340D = var_4[var_2]._id_34CA;

        if ( _func_0012( var_4[var_2]._id_340D ) )
            var_3[var_3.size] = var_4[var_2];
    }

    var_4 = _func_00E0( "item_health", "classname" );

    for ( var_2 = 0; var_2 < var_4.size; var_2++ )
    {
        if ( _func_0012( var_4[var_2]._id_34CA ) )
            var_4[var_2]._id_340D = var_4[var_2]._id_34CA;

        if ( _func_0012( var_4[var_2]._id_340D ) )
            var_3[var_3.size] = var_4[var_2];
    }

    if ( !_func_0012( level._id_110B ) )
        level._id_110B = [];

    var_5 = [];
    var_5["exploderchunk visible"] = 1;
    var_5["exploderchunk"] = 1;
    var_5["exploder"] = 1;

    for ( var_2 = 0; var_2 < var_3.size; var_2++ )
    {
        var_6 = var_3[var_2];
        var_7 = _id_0362::_id_10F8( var_6._id_343A );
        var_7._id_41B2 = [];
        var_7._id_41B2["origin"] = var_6._id_01A8;
        var_7._id_41B2["angles"] = var_6._id_002F;
        var_7._id_41B2["delay"] = var_6._id_02E3;
        var_7._id_41B2["firefx"] = var_6._id_3418;
        var_7._id_41B2["firefxdelay"] = var_6._id_3419;
        var_7._id_41B2["firefxsound"] = var_6._id_341A;
        var_7._id_41B2["firefxtimeout"] = var_6._id_341B;
        var_7._id_41B2["earthquake"] = var_6._id_3404;
        var_7._id_41B2["damage"] = var_6._id_33D8;
        var_7._id_41B2["damage_radius"] = var_6._id_34CE;
        var_7._id_41B2["soundalias"] = var_6._id_34E4;
        var_7._id_41B2["repeat"] = var_6._id_34D2;
        var_7._id_41B2["delay_min"] = var_6._id_33E5;
        var_7._id_41B2["delay_max"] = var_6._id_33E4;
        var_7._id_41B2["target"] = var_6._id_0275;
        var_7._id_41B2["ender"] = var_6._id_3406;
        var_7._id_41B2["type"] = "exploder";

        if ( !_func_0012( var_6._id_343A ) )
            var_7._id_41B2["fxid"] = "No FX";
        else
            var_7._id_41B2["fxid"] = var_6._id_343A;

        var_7._id_41B2["exploder"] = var_6._id_340D;

        if ( !_func_0012( var_7._id_41B2["delay"] ) )
            var_7._id_41B2["delay"] = 0;

        if ( _func_0012( var_6._id_0275 ) )
        {
            var_8 = _func_00DF( var_7._id_41B2["target"], "targetname" )._id_01A8;
            var_7._id_41B2["angles"] = _func_0060( var_8 - var_7._id_41B2["origin"] );
        }

        if ( var_6._id_0061 == "script_brushmodel" || _func_0012( var_6._id_0182 ) )
        {
            var_7._id_0182 = var_6;
            var_7._id_0182._id_146B = var_6._id_33EF;
        }

        if ( _func_0012( var_6._id_0277 ) && _func_0012( var_5[var_6._id_0277] ) )
            var_7._id_41B2["exploder_type"] = var_6._id_0277;
        else
            var_7._id_41B2["exploder_type"] = "normal";

        var_7 _id_0359::_id_2F6A();
    }
}

_id_254B()
{
    if ( !_func_0012( level._id_0514["lantern_light"] ) )
        level._id_0514["lantern_light"] = _func_007D( "fx/props/glow_latern" );

    _id_0360::_id_2724( "lantern_light", self._id_01A8, 0.3, self._id_01A8 + ( 0, 0, 1 ) );
}

_id_3792()
{
    var_0 = _func_00E0( "scriptable_destructible_vehicle", "targetname" );
    var_1 = var_0;

    for ( var_6 = _func_00B7( var_1 ); _func_0012( var_6 ); var_6 = _func_00B8( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];
        var_3 = var_2._id_01A8 + ( 0, 0, 5 );
        var_4 = var_2._id_01A8 + ( 0, 0, 128 );
        var_5 = _func_0030( var_3, var_4, 0, var_2 );
        var_2._id_250A = _func_002D( "script_model", var_5["position"] );
        var_2._id_250A._id_0277 = "killCamEnt_destructible_vehicle";
        var_2._id_250A _meth_833C( "explosive" );
        var_2 thread _id_1324();
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    var_7 = _func_00E0( "scriptable_destructible_barrel", "targetname" );
    var_8 = var_7;

    for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
    {
        var_2 = var_8[var_9];
        var_3 = var_2._id_01A8 + ( 0, 0, 5 );
        var_4 = var_2._id_01A8 + ( 0, 0, 128 );
        var_5 = _func_0030( var_3, var_4, 0, var_2 );
        var_2._id_250A = _func_002D( "script_model", var_5["position"] );
        var_2._id_250A._id_0277 = "killCamEnt_explodable_barrel";
        var_2._id_250A _meth_833C( "explosive" );
        var_2 thread _id_1324();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_1324()
{
    level endon( "game_ended" );
    var_0 = self._id_250A;
    var_0 endon( "death" );
    self waittill( "death" );
    wait 10;

    if ( _func_0012( var_0 ) )
        var_0 _meth_802B();
}
