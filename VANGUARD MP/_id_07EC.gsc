
_id_028F()
{
    if ( isdefined( level._id_0C53 ) )
        return;

    level._id_6016 = [];
    level._id_0C53 = 1;
    level._id_3FD9 = getdvar( "#x3ae2cde154e196de" ) != "";
    level._id_B786 = [];
    level._id_EA71 = ::_id_5A57;
    scripts\engine\_utility::_id_80CB();
    scripts\mp\_flags::_id_819E();
    scripts\mp\_flags::_id_820E();
    thread scripts\mp\_playerlogic::_id_BECC();
    scripts\mp\_flags::_id_9353( "scriptables_ready", 0 );
    _id_0810::_id_CF0B();
    level.generic_index = 0;
    level.flag_struct = spawnstruct();
    level.flag_struct _id_079E::assign_unique_id();

    if ( !isdefined( level.flag ) )
    {
        level.flag = [];
        level.flags_lock = [];
    }

    level._id_3FB0 = scripts\mp\_hud_util::_id_3FCF;
    level._id_7B93 = scripts\mp\_hud_util::_id_D681;

    if ( !isdefined( level._id_F8D5 ) )
        thread _id_0824::init();

    if ( !isdefined( level._id_6016 ) )
        level._id_6016 = [];

    level._id_6016["precacheMpAnim"] = ::_func_01AE;
    level._id_6016["scriptModelPlayAnim"] = ::_meth_82CA;
    level._id_6016["scriptModelClearAnim"] = ::_meth_82C9;

    if ( !level._id_3FD9 )
    {
        thread _id_07F3::_id_9EDE();
        thread scripts\mp\_movers::init();
        thread _id_07C6::init();
        thread _id_06D3::init();
        level notify( "interactive_start" );
    }

    game["thermal_vision"] = "thermal_mp";
    visionsetnaked( "", 0 );
    scripts\mp\utility\_player::_id_8108();
    _func_0266( "missilecam" );
    _func_026A( game["thermal_vision"] );
    _func_0269( scripts\engine\_utility::_id_F082( scripts\cp_mp\utility\game_utility::_id_8940(), "pain_mp_night", "pain_mp" ), 0 );
    var_0 = _func_0097( "lantern_glowFX_origin", "targetname" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] thread _id_8EB3();

    _id_07B0::_id_7EF6();
    _id_07AF::_id_028F();
    thread _id_06D6::_id_819D();
    _id_06D4::_id_D86A();
    scripts\mp\_anim::init();

    if ( level._id_3FD9 )
    {
        scripts\mp\_spawnlogic::_id_D5ED();
        _id_07C2::_id_3FD1();
    }

    if ( getdvar( "#x3a8fb0620196c6263" ) == "1" )
    {
        _id_07C9::_id_C19A();
        _id_07C9::_id_C199();
        scripts\mp\_spawnlogic::_id_D5ED();
        _id_07D9::_id_028F();
        level waittill( "eternity" );
    }

    thread _id_07D9::_id_028F();

    for ( var_2 = 0; var_2 < 7; var_2++ )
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
            case 5:
                var_3 = "trigger_multiple_arbitrary_up";
                break;
            default:
                var_3 = "trigger_damage";
                break;
        }

        var_4 = _func_0097( var_3, "classname" );

        for ( var_1 = 0; var_1 < var_4.size; var_1++ )
        {
            if ( isdefined( var_4[var_1]._id_CE28 ) )
                var_4[var_1]._id_0397 = var_4[var_1]._id_CE28;

            if ( isdefined( var_4[var_1]._id_0397 ) )
                level thread _id_57C4( var_4[var_1] );

            if ( var_3 == "trigger_multiple_arbitrary_up" )
            {
                var_5 = var_4[var_1];
                var_5 _meth_84E7( 1 );

                if ( isdefined( var_5._id_047E ) )
                {
                    var_6 = _func_0096( var_5._id_047E, "targetname" );
                    var_5 _meth_80DB();
                    var_5 _meth_820B( var_6 );
                }
            }
        }
    }

    thread _id_07AB::_id_028F();
    level._id_6016["damagefeedback"] = scripts\mp\_damagefeedback::_id_FC47;
    level._id_8F02 = ::_meth_8202;
    level._id_8F01 = ::_meth_8201;
    level._id_3B85 = ::_meth_8093;
    level._id_4B18 = ::_meth_80B5;
    level._id_5D69 = scripts\mp\_class::_id_2D11;
    level._id_5D91 = scripts\mp\utility\_weapon::_id_6E89;
    setdvar( "#x34c469068b0b444ae", 1 );
    setdvar( "#x32e12905a139aa445", 1 );
    _id_D861();
    level._id_59E1 = 0;
    level thread _id_07A2::_id_EC4C();
    level thread _id_0828::init();
    level thread scripts\mp\s4_elf_poi.gsc::init();
    scripts\common\utility::_id_E28D();
    _id_09E9::_id_7B3F();
    thread _id_06D5::init();
    thread scripts\common\base_infil_prompts.gsc::init_base_infil_prompts();
    thread scripts\common\base_warnings.gsc::init_base_warnings();
    thread scripts\common\infil_ftue.gsc::init_infil_ftue();

    if ( getdvarint( "#x3965a86c0b17996d3" ) == 1 && !scripts\mp\utility\_game::isanymlgmatch() )
    {
        var_7 = scripts\mp\agents\krampus\think.gsc::getkrampusspawnchance();
        var_8 = randomint( 100 );

        if ( var_8 < var_7 )
            thread scripts\mp\agents\krampus\think.gsc::_id_028F();
    }
}

_id_57C4( var_0 )
{
    level endon( "killexplodertridgers" + var_0._id_0397 );
    var_0 waittill( "trigger" );

    if ( isdefined( var_0._id_CCD7 ) && randomfloat( 1 ) > var_0._id_CCD7 )
    {
        if ( isdefined( var_0._id_0393 ) )
            wait(var_0._id_0393);
        else
            wait 4;

        level thread _id_57C4( var_0 );
        return;
    }

    scripts\engine\_utility::_id_57BA( var_0._id_0397 );
    level notify( "killexplodertridgers" + var_0._id_0397 );
}

_id_8EB3()
{
    if ( !isdefined( level._id_0BCC["lantern_light"] ) )
        level._id_0BCC["lantern_light"] = _func_013A( "vfx/props/glow_latern" );

    _id_06D6::_id_9836( "lantern_light", self.origin, 0.3, self.origin + ( 0, 0, 1 ) );
}

_id_D861()
{
    var_0 = _func_0097( "scriptable_destructible_vehicle", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = var_2.origin + ( 0, 0, 5 );
        var_4 = var_2.origin + ( 0, 0, 128 );
        var_5 = scripts\engine\_trace::_id_0B75( var_3, var_4, 0, var_2 );
        var_2._id_8D62 = spawn( "script_model", var_5["position"] );
        var_2._id_8D62._id_0481 = "killCamEnt_destructible_vehicle";
        var_2._id_8D62 _meth_8374( "explosive" );
        var_2 thread _id_4764();
    }

    var_7 = _func_0097( "scriptable_destructible_barrel", "targetname" );

    foreach ( var_2 in var_7 )
    {
        var_3 = var_2.origin + ( 0, 0, 5 );
        var_4 = var_2.origin + ( 0, 0, 128 );
        var_5 = scripts\engine\_trace::_id_0B75( var_3, var_4, 0, var_2 );
        var_2._id_8D62 = spawn( "script_model", var_5["position"] );
        var_2._id_8D62._id_0481 = "killCamEnt_explodable_barrel";
        var_2._id_8D62 _meth_8374( "explosive" );
        var_2 thread _id_4764();
    }
}

_id_4764()
{
    level endon( "game_ended" );
    var_0 = self._id_8D62;
    var_0 endon( "death" );
    self waittill( "death" );
    wait 10;

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_5A57( var_0 )
{
    if ( _id_09E4::_id_1027C() && _id_09E4::_id_1027D() )
    {
        if ( var_0 _id_09E4::_id_1027E() )
            return 1;
    }

    if ( isdefined( var_0._id_CD69 ) )
    {
        var_1 = var_0._id_CD69;
        var_2 = 0;

        if ( _func_00D6( var_1, 0, 1 ) == "!" )
        {
            var_1 = _func_00D6( var_1, 1 );
            var_2 = 1;
        }

        if ( var_2 )
        {
            if ( scripts\mp\utility\_game::_id_F0D8( var_0._id_CD69, scripts\mp\utility\_game::getgametype() ) )
                return 0;
        }
        else if ( !scripts\mp\utility\_game::_id_F0D8( var_0._id_CD69, scripts\mp\utility\_game::getgametype() ) )
            return 0;
    }

    return 1;
}
