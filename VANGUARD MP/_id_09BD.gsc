
init()
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "uav", "init" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "uav", "init" ) ]]();

    var_0 = _func_0097( "minimap_corner", "targetname" );

    if ( var_0.size )
    {
        var_1 = var_0[0].origin;
        var_2 = var_0[1].origin;
        var_3 = ( 0, 0, 0 );
        var_3 = var_2 - var_1;
        var_3 = ( var_3[0] / 2, var_3[1] / 2, var_3[2] / 2 ) + var_1;
        level._id_F901 = var_3;
    }
    else
        level._id_F901 = ( 0, 0, 0 );

    level._id_F8FF = spawn( "script_model", level._id_F901 );
    level._id_F8FF setmodel( "tag_origin" );
    level._id_F8FF.angles = ( 0, 115, 0 );
    level._id_F8FF _meth_81A5();
    level._id_F8FF._id_0481 = "uavrig_script_model";
    level._id_F8FF thread _id_C929( 60 );
    level._id_F900 = spawn( "script_model", level._id_F901 );
    level._id_F900 setmodel( "tag_origin" );
    level._id_F900.angles = ( 0, 115, 0 );
    level._id_F900 _meth_81A5();
    level._id_F900._id_0481 = "uavrig_script_model";
    level._id_F900 thread _id_C929( 90 );
    level._id_3DA7 = spawn( "script_model", level._id_F901 );
    level._id_3DA7 setmodel( "tag_origin" );
    level._id_3DA7.angles = ( 0, 115, 0 );
    level._id_3DA7 _meth_81A5();
    level._id_3DA7._id_0481 = "counteruavrig_script_model";
    level._id_3DA7 thread _id_C929( 60 );
    level._id_11D9 = spawn( "script_model", level._id_F901 );
    level._id_11D9 setmodel( "tag_origin" );
    level._id_11D9.angles = ( 0, 115, 0 );
    level._id_11D9 _meth_81A5();
    level._id_11D9._id_0481 = "advanceduavrig_script_model";
    level._id_11D9 thread _id_C929( 200 );
    level._id_F905 = _func_00E4();
    level._id_F8F2 = _func_00E3();
    level._id_F8F4 = _func_00E1();
    level._id_F8F9 = _func_00E0();
    level._id_F8F5 = _func_00E2();
    level._id_0BCE["plane_propellor"] = _func_013A( "vfx/s4/vehicle/vfx_propeller_01.vfx" );
    _id_0847::_id_DEEC();

    if ( level._id_EF65 )
    {
        for ( var_4 = 0; var_4 < level.teamnamelist.size; var_4++ )
        {
            level._id_0356[level.teamnamelist[var_4]] = "normal_radar";
            level._id_0F66[level.teamnamelist[var_4]] = 0;
            level._id_0F3D[level.teamnamelist[var_4]] = 0;
            level._id_0F37[level.teamnamelist[var_4]] = 0;
            level._id_F8F8[level.teamnamelist[var_4]] = [];
        }
    }
    else
    {
        level._id_0356 = [];
        level._id_0F66 = [];
        level._id_0F3D = [];
        level._id_0F37 = [];
        level._id_F8F8 = [];
    }

    level._id_F36F = 0;
    level._id_F36E = 0;
    level._id_0F36 = 0;
    level thread onplayerconnect();
    level thread onloadoutchange();
    level thread _id_F903();
    game["dialog"]["uav_destroyed"] = "uav_destroyed";
    game["dialog"]["esp_destroyed"] = "mp_glob_kill_bchr_sped";
}

onloadoutchange()
{
    for (;;)
    {
        level waittill( "player_class_change", var_0 );
        level notify( "uav_update" );
    }
}

onplayerconnect()
{
    var_0 = _func_00E0();

    for (;;)
    {
        level waittill( "connected", var_1 );
        scripts\cp_mp\utility\killstreak_utility::_id_FD71();
        level._id_0F66[var_1._id_725C] = 0;
        level._id_0F66[var_1._id_725C + "_radarStrength"] = var_0;
        level._id_0F3D[var_1._id_725C] = 0;
        level._id_0356[var_1._id_725C] = "normal_radar";
        var_1._id_0358 = var_0;
    }
}

onplayerspawned()
{
    level notify( "uav_update" );
}

_id_C929( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
        self endon( var_2 );

    if ( !isdefined( var_0 ) )
        var_0 = 60;

    if ( !isdefined( var_1 ) )
        var_1 = -360;

    self._id_C925 = var_0;
    self._id_C922 = var_1;

    for (;;)
    {
        self _meth_82A8( var_1, var_0 );
        wait(var_0);
    }
}

_id_F7A4( var_0 )
{
    var_1 = scripts\cp_mp\utility\killstreak_utility::_id_4056( var_0, self );
    return _id_F7A6( var_1 );
}

_id_F7A6( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    var_1 = var_0._id_EA12;
    var_2 = self.pers["team"];
    var_3 = self._id_725C;
    var_4 = var_3;

    if ( level._id_EF65 )
        var_4 = var_2;

    var_5 = undefined;

    switch ( var_1 )
    {
        case "uav":
            if ( getdvarint( "#x35ff4106e4998209e", 1 ) == 0 )
                var_5 = "KILLSTREAKS/UNAVAILABLE";
            else if ( isdefined( level._id_0F66[var_4] ) && level._id_0F66[var_4] > 2 )
                var_5 = "KILLSTREAKS/SPY_PLANE_CANNOT_BE_USED";

            break;
        case "directional_uav":
            if ( getdvarint( "#x377f6e388981433d2", 1 ) == 0 )
                var_5 = "KILLSTREAKS/UNAVAILABLE";
            else if ( isdefined( level._id_0F37[var_4] ) && level._id_0F37[var_4] > 0 )
                var_5 = "KILLSTREAKS/LOCAL_INFORMANTS_CANNOT_BE_USED";

            break;
        case "counter_spy_plane":
            if ( getdvarint( "#x3bdb9ac688c17ee5a", 1 ) == 0 )
                var_5 = "KILLSTREAKS/UNAVAILABLE";
            else if ( isdefined( level._id_0F3D[var_4] ) && level._id_0F3D[var_4] > 0 )
                var_5 = "KILLSTREAKS/COUNTER_SPY_PLANE_CANNOT_BE_USED";

            break;
    }

    if ( isdefined( var_5 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( var_5 );

        return 0;
    }

    if ( isdefined( level._id_8DEB ) )
    {
        if ( !level [[ level._id_8DEB ]]( var_0 ) )
            return 0;
    }

    var_6 = _id_09B9::_id_EA01( var_0, makeweapon( "s4_ks_gesture_generic_mp" ) );

    if ( !istrue( var_6 ) )
        return 0;

    if ( isdefined( level._id_8DC6 ) )
    {
        if ( !level [[ level._id_8DC6 ]]( var_0 ) )
            return 0;
    }

    var_7 = _id_FEEE( var_0._id_EA12, var_0 );
    return istrue( var_7 );
}

_id_FEEE( var_0, var_1 )
{
    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "logKillstreakEvent" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "logKillstreakEvent" ) ]]( var_0, self.origin );

    var_2 = self.pers["team"];
    var_3 = level._id_F902[var_0]._id_F224;
    var_4 = 0;
    level thread _id_9103( self, var_0, var_1, var_4 );

    switch ( var_0 )
    {
        case "counter_spy_plane":
            self notify( "used_counter_uav" );
            break;
        case "directional_uav":
            self._id_0357 = 1;

            if ( level._id_EF65 )
            {
                foreach ( var_6 in level.players )
                {
                    if ( var_6.pers["team"] == var_2 )
                        var_6._id_0357 = 1;
                }
            }

            self notify( "used_directional_uav" );
            break;
        default:
            self notify( "used_uav" );

            if ( level._id_EF65 )
                var_8 = _id_0C08( var_2 );

            break;
    }

    return 1;
}

counterspyplane_watchkills( var_0 )
{
    self endon( "death" );
    var_0 endon( "uav_finished" );

    for (;;)
    {
        level waittill( "player_killed", var_1, var_2 );

        if ( var_2.team == var_0.team )
            var_0 thread scripts\mp\killstreaks\_killstreaks::givescoreforalliedkillsduringcounterspyplane();

        waitframe;
    }
}

_id_5D45( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_3 = 1800;

    switch ( self._id_F904 )
    {
        case "counter_spy_plane":
            var_3 = 1500;
            break;
    }

    var_4 = 20000 / var_3;
    var_5 = ( 0, var_1 - 90, 0 );
    var_6 = var_0 _meth_817B( "tag_origin" ) + var_2;
    var_7 = var_6 - anglestoforward( var_5 ) * 20000;
    self.origin = var_7;
    self.angles = var_5;
    self _meth_823B( var_6, var_4, 0, 1 );
    wait(var_4 - 3);
    self _meth_82A4( 45, 3 );
    wait 3;
    self _meth_820B( var_0, "tag_origin" );
}

_id_9103( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0.team;
    var_5 = _id_6E1D( var_1 );

    if ( scripts\cp_mp\utility\game_utility::_id_88FE() )
    {
        if ( level.gametype == "arm" )
        {
            if ( isdefined( level._id_7B20 ) )
                var_5.origin = level._id_7B20;
        }
        else
            var_5.origin = var_0.origin;
    }

    var_6 = undefined;

    if ( istrue( var_3 ) )
    {
        var_6 = spawnstruct();
        var_6._id_014E = 0;
    }
    else
    {
        var_6 = spawn( "script_model", var_5 _meth_817B( "tag_origin" ) + ( 0, 0, 10000 ) );
        var_6._id_DEC8 = spawn( "script_model", var_6.origin );
        var_6._id_DEC8 setmodel( "tag_origin" );
        thread _id_084C::_id_F8EB( var_6._id_DEC8, var_1 );
    }

    var_7 = level._id_F902[var_1]._id_9FD0;

    if ( scripts\cp_mp\utility\player_utility::_id_6C67( var_0 ) && isdefined( level._id_F902[var_1]._id_9FD1 ) )
        var_7 = level._id_F902[var_1]._id_9FD1;

    var_8 = level._id_F902[var_1]._id_F224;

    if ( var_0 scripts\cp_mp\utility\killstreak_utility::_id_0C44( "specialty_reaper" ) && var_0 scripts\cp_mp\utility\killstreak_utility::_id_C0B7( var_1 ) )
    {
        var_8 *= 1.5;

        foreach ( var_11, var_10 in var_0._id_E9FF._id_EA14 )
        {
            if ( var_10._id_EA12 == var_1 && istrue( var_0._id_E9FF._id_EA14[var_11]._id_C0B4 ) )
                var_0._id_E9FF._id_EA14[var_11]._id_C0B4 = undefined;
        }
    }

    var_13 = level._id_F902[var_1]._id_029D;
    var_14 = level._id_F902[var_1]._id_EFAC;
    var_15 = undefined;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "playKillstreakDeployDialog" ) )
    {
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "playKillstreakDeployDialog" ) ]]( var_0, var_2._id_EA12 );
        var_15 = 2.0;
    }

    if ( level.gametype == "br" )
        var_0 _id_F8EA( var_4, 15000, var_1 );

    var_0 thread scripts\cp_mp\utility\killstreak_utility::_id_B86F( "use_" + var_2._id_EA12, 1, var_15 );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "teamPlayerCardSplash" ) )
        level thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "teamPlayerCardSplash" ) ]]( var_14, var_0 );

    if ( _func_02DF( var_6 ) )
        var_6 setmodel( var_7 );

    var_6.team = var_4;
    var_6.owner = var_0;
    var_6._id_F27E = 0;
    var_6._id_F904 = var_1;
    var_6._id_0219 = level._id_F902[var_1]._id_0219;
    var_6._id_029D = var_13;
    var_6._id_EA0E = var_2;
    var_6._id_41BE = 0;
    var_16 = undefined;

    switch ( var_1 )
    {
        case "uav":
            var_16 = "v_ui_icon_hud_minimap_killstreak04";
            break;
        case "counter_spy_plane":
            var_16 = "v_ui_icon_hud_minimap_killstreak02";
            break;
    }

    if ( isdefined( var_16 ) && scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "createObjective" ) )
        var_6._id_9F26 = var_6 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "createObjective" ) ]]( var_16, var_6.team, undefined, 1, 1 );

    if ( var_1 == "counter_spy_plane" )
    {
        var_17 = spawn( "script_model", var_6 _meth_817B( "tag_turbine_l_fx" ) );
        var_17 setmodel( "tag_origin" );
        var_17 _meth_820B( var_6, "tag_turbine_l_fx" );
        var_6.propellorfx[0] = var_17;
        _func_019B( level._id_0BCE["plane_propellor"], var_6.propellorfx[0], "tag_origin" );
        var_18 = spawn( "script_model", var_6 _meth_817B( "tag_turbine_r_fx" ) );
        var_18 setmodel( "tag_origin" );
        var_18 _meth_820B( var_6, "tag_turbine_r_fx" );
        var_6.propellorfx[1] = var_18;
        _func_019B( level._id_0BCE["plane_propellor"], var_6.propellorfx[1], "tag_origin" );
    }
    else if ( var_1 == "uav" )
    {
        var_17 = spawn( "script_model", var_6 _meth_817B( "tag_prop_00" ) );
        var_17 setmodel( "tag_origin" );
        var_17 _meth_820B( var_6, "tag_prop_00" );
        var_6.propellorfx[0] = var_17;
        _func_019B( level._id_0BCE["plane_propellor"], var_6.propellorfx[0], "tag_origin" );
    }

    foreach ( var_20 in level.players )
    {
        if ( uav_isfriendlyteam( var_20, var_6 ) )
        {
            var_6 _meth_847B( var_20 );

            if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "Objective_PlayerMask_HideFrom" ) && isdefined( var_6._id_9F26 ) )
                [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "Objective_PlayerMask_HideFrom" ) ]]( var_6._id_9F26, var_20 );

            if ( isdefined( var_6.propellorfx ) )
            {
                foreach ( var_22 in var_6.propellorfx )
                    var_22 _meth_847B( var_20 );
            }
        }
    }

    var_6 thread _id_A12D();
    var_6 thread _id_C712();
    var_6 thread _id_10B64();

    if ( _func_02DF( var_6 ) )
    {
        var_6 _meth_835F( var_0 );
        var_6 _meth_856C();
        var_6 _meth_85AE();
        var_6 _meth_8850( 3, var_0.team );

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "addToActiveKillstreakList" ) )
            var_6 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "addToActiveKillstreakList" ) ]]( var_1, "Killstreak_Air", var_0 );

        var_6 thread _id_4331();
        var_6 thread _id_0A2D::_id_745A();
        var_6 thread _id_AFCB();
        var_6 thread _id_F43C();
        var_25 = 6500;

        if ( var_6._id_F904 == "counter_spy_plane" )
            var_25 = 6500;

        if ( isdefined( level._id_E34D ) )
            var_26 = level._id_E34D;
        else
            var_26 = level._id_E726;

        if ( !isdefined( var_26 ) )
        {
            var_27 = spawnstruct();
            var_27.origin = ( var_0.origin[0], var_0.origin[1], 6969 );
            var_26 = [ var_27 ];
        }

        var_28 = var_26[0];

        foreach ( var_27 in var_26 )
        {
            if ( var_27.origin[2] < var_28.origin[2] )
                var_28 = var_27;
        }

        var_31 = var_28.origin[2];
        var_32 = var_5.origin[2];

        if ( var_31 < 0 )
        {
            var_32 += var_31 * -1;
            var_31 = 0;
        }

        var_33 = randomint( 360 );
        var_34 = randomint( 1000 );

        if ( var_6._id_F904 == "directional_uav" )
            var_34 = randomintrange( 20000, 22000 );

        var_35 = var_34 + 4000;
        var_36 = _func_004B( var_33 ) * var_35;
        var_37 = _func_0202( var_33 ) * var_35;
        var_38 = vectornormalize( ( var_36, var_37, var_25 ) );
        var_38 *= var_25;

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) )
        {
            var_39 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]();

            if ( var_39 == "br" )
                var_38 += ( 0, 0, 2000 );
        }

        var_6 thread _id_5D45( var_5, var_33, var_38 );
    }

    var_6 [[ level._id_F902[var_1]._id_10AF ]]();

    if ( var_1 == "uav" || var_1 == "directional_uav" )
    {
        var_6 _id_C7B1( 1 );
        var_6 thread _id_19DC();
    }
    else if ( var_1 == "counter_spy_plane" )
        var_6 thread counterspyplane_watchkills( var_0 );

    if ( isdefined( level._id_0F66[var_4] ) && level._id_0F66[var_4] > 0 )
    {
        if ( _func_02DF( var_6 ) )
        {
            foreach ( var_41 in level._id_F8F8[var_4] )
            {
                if ( var_41 == var_6 )
                    continue;

                if ( isdefined( var_41._id_F27E ) )
                    var_41._id_F27E += 5;
            }
        }
        else
            var_6._id_F27E = 5 * ( level._id_0F66[var_4] - 1 );
    }

    level notify( "uav_update" );
    var_6 _id_0794::_id_7AA7( "death", var_8 );

    if ( isdefined( var_6._id_9F26 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "returnObjectiveID" ) )
            [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "returnObjectiveID" ) ]]( var_6._id_9F26 );
    }

    if ( isdefined( var_6.propellorfx ) )
    {
        foreach ( var_17 in var_6.propellorfx )
            _func_021C( level._id_0BCE["plane_propellor"], var_17, "tag_origin" );
    }

    if ( var_6._id_014E < var_6._id_029D )
    {
        if ( _func_02DF( var_6 ) )
        {
            var_6 _meth_8415();
            var_6 _meth_82A4( -44, 3 );
            var_6._id_482B = var_6.origin + anglestoforward( var_6.angles ) * 20000;
            var_45 = 1800;

            switch ( var_6._id_F904 )
            {
                case "counter_spy_plane":
                    var_45 = 1500;
                    break;
            }

            var_46 = 20000 / var_45;
            var_6 _meth_823B( var_6._id_482B, var_46, 1 );

            if ( isdefined( level._id_F902[var_1]._id_6091 ) && isdefined( level._id_F902[var_1]._id_606B ) )
                _func_019B( level._id_F902[var_1]._id_6091, var_6, level._id_F902[var_1]._id_606B );
        }

        if ( isdefined( var_0 ) && !istrue( level._id_60BA ) )
        {
            if ( getdvarint( "#x3356440afeaa4319", 0 ) )
            {
                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "sound", "playKillstreakDialogOnPlayer" ) )
                    var_0 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "sound", "playKillstreakDialogOnPlayer" ) ]]( level._id_F902[var_6._id_F904]._id_106B4, undefined, undefined, var_0.origin );
            }
            else
                var_0 scripts\cp_mp\utility\killstreak_utility::_id_B86F( level._id_F902[var_6._id_F904]._id_106B4, 1 );
        }

        var_6 _id_0794::_id_7AA7( "death", 3 );

        if ( var_6._id_014E < var_6._id_029D )
        {
            var_6 notify( "leaving" );
            var_6._id_DEC8 notify( "leaving" );
            thread _id_084C::_id_F8EC( var_6._id_DEC8, var_1 );
            var_6._id_8908 = 1;

            if ( _func_02DF( var_6 ) )
                var_6 _meth_823B( var_6._id_482B, 15 );
        }

        var_6 _id_0794::_id_7AA7( "death", 15 );

        if ( var_6._id_014E < var_6._id_029D )
            var_6._id_919D = 1;
    }

    var_6.owner notify( "uav_finished" );

    if ( var_1 == "uav" || var_1 == "directional_uav" )
        var_6 _id_C7B1( level._id_9F28 );

    var_6 [[ level._id_F902[var_1]._id_C4C5 ]]();

    if ( isdefined( level._id_8DD3 ) )
        level thread [[ level._id_8DD3 ]]( var_2 );

    if ( isdefined( var_6._id_5423 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "returnObjectiveID" ) )
            [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "returnObjectiveID" ) ]]( var_6._id_5423 );

        var_6 notify( "uav_deleteObjective" );
    }

    var_6._id_EA0E._id_57A7 = !istrue( var_6._id_919D );

    if ( !istrue( self._id_C143 ) )
        var_6.owner scripts\cp_mp\utility\killstreak_utility::_id_C14A( var_6._id_EA0E );

    if ( isdefined( var_6 ) )
    {
        if ( _func_02DF( var_6 ) )
            var_6 delete();
        else
            var_6 notify( "death" );
    }

    if ( var_1 == "directional_uav" )
    {
        var_0._id_0357 = 0;

        if ( level._id_EF65 )
        {
            foreach ( var_20 in level.players )
            {
                if ( isdefined( var_20 ) && var_20.pers["team"] == var_4 )
                    var_20._id_0357 = 0;
            }
        }
    }

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "printGameAction" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "printGameAction" ) ]]( "killstreak ended - " + var_1, var_0 );

    level notify( "uav_update" );
}

_id_A12D()
{
    self endon( "death" );
    self.owner scripts\engine\_utility::_id_10880( "disconnect", "joined_team" );

    if ( _func_02DF( self ) )
    {
        self _meth_81A5();
        var_0 = _func_000F( self.angles ) * 200;
        _func_019A( level._id_F902[self._id_F904]._id_6090, self.origin, var_0 );
        playsoundatpos( self.origin, level._id_F902[self._id_F904]._id_E053 );
        self._id_014E = self._id_029D;
    }

    self notify( "death" );
}

_id_C712()
{
    self endon( "death" );

    for (;;)
    {
        level waittill( "host_migration_end" );

        if ( level._id_EF65 )
        {
            foreach ( var_1 in level.teamnamelist )
            {
                var_2 = _id_0C08( var_1 );
                _id_0CF1( var_1, var_2 );
            }
        }
    }
}

_id_FD70()
{
    self endon( "death" );

    for (;;)
    {
        level scripts\engine\_utility::_id_108C5( "joined_team", "uav_update" );
        self _meth_81A5();

        foreach ( var_1 in level.players )
        {
            if ( level._id_EF65 )
            {
                if ( var_1.team != self.team )
                    self _meth_83CA( var_1 );

                continue;
            }

            if ( isdefined( self.owner ) && var_1 == self.owner )
                continue;

            self _meth_83CA( var_1 );
        }
    }
}

_id_4331()
{
    level endon( "game_ended" );
    self _meth_82F0( 1 );
    self._id_014E = 0;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 );

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "weapons", "mapWeapon" ) )
            var_9 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "weapons", "mapWeapon" ) ]]( var_9, var_13 );

        if ( !isplayer( var_1 ) )
        {
            if ( !isdefined( self ) )
                return;
        }
        else
        {
            if ( self._id_F904 == "directional_uav" && ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" || var_4 == "MOD_EXPLOSIVE_BULLET" ) )
                continue;

            if ( uav_isfriendlyteam( var_1, self ) && getdvarint( "#x3e0ef8627be45090a", 0 ) == 0 )
                continue;

            if ( isdefined( var_8 ) && var_8 & level._id_7CA1 )
                self._id_10A0F = 1;

            if ( isdefined( var_8 ) && var_8 & level._id_7CA3 )
                self._id_10A10 = 1;

            self._id_10A0C = 1;
            var_14 = var_0;

            if ( isplayer( var_1 ) )
            {
                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "damage", "updateDamageFeedback" ) )
                    var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "damage", "updateDamageFeedback" ) ]]( "hitequip" );

                if ( var_4 == "MOD_RIFLE_BULLET" || var_4 == "MOD_PISTOL_BULLET" )
                {
                    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "hasPerk" ) )
                    {
                        if ( var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "hasPerk" ) ]]( "specialty_armorpiercing" ) )
                            var_14 += var_0 * level._id_1B5C;
                    }
                }
            }

            var_15 = 1;
            var_16 = 1;
            var_17 = 1;

            if ( self._id_F904 == "directional_uav" )
            {
                var_15 = 5;
                var_16 = 6;
                var_17 = 7;
            }

            if ( isdefined( var_9 ) )
            {
                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "getModifiedAntiKillstreakDamage" ) )
                    var_14 = self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "getModifiedAntiKillstreakDamage" ) ]]( var_1, var_9, var_4, var_14, self._id_029D, var_15, var_16, var_17 );

                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "killstreakHit" ) )
                    [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "killstreakHit" ) ]]( var_1, var_9, self, var_4, var_14 );

                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "damage", "logAttackerKillstreak" ) )
                    self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "damage", "logAttackerKillstreak" ) ]]( self, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, _func_0351( var_9 ) );
            }

            self._id_014E += var_14;

            if ( isdefined( level._id_F902[self._id_F904].fxid_damaged ) && self._id_014E > self._id_029D / 2.0 && self._id_41BE == 0 )
            {
                self._id_41BE = 1;
                var_18 = self _meth_817B( "tag_body" );
                self.damagedfxent = spawn( "script_model", var_18 );
                self.damagedfxent setmodel( "tag_origin" );
                self.damagedfxent.angles = self.angles;
                self.damagedfxent _meth_820B( self, "tag_body", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                _func_019B( level._id_F902[self._id_F904].fxid_damaged, self.damagedfxent, "tag_origin" );

                foreach ( var_20 in level.players )
                {
                    if ( uav_isfriendlyteam( var_20, self ) )
                    {
                        self.damagedfxent _meth_847B( var_20 );
                        self _meth_847B( var_20 );
                    }
                }
            }

            if ( self._id_014E >= self._id_029D )
            {
                if ( isplayer( var_1 ) && ( !isdefined( self.owner ) || var_1 != self.owner ) )
                {
                    var_22 = level._id_F902[self._id_F904]._id_2F7B;
                    var_23 = "destroyed_" + self._id_F904;

                    if ( self._id_F904 == "uav" )
                    {
                        var_23 = undefined;
                        self.owner scripts\cp_mp\utility\killstreak_utility::_id_B86F( "uav_destroyed", 1 );
                        thread scripts\mp\utility\_dialog::_id_9136( "esp_destroyed", var_1.team );
                    }

                    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "damage", "onKillstreakKilled" ) )
                        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "damage", "onKillstreakKilled" ) ]]( self._id_F904, var_1, var_9, var_4, var_0, "destroyed_" + self._id_F904, var_23, var_22 );

                    if ( isdefined( self._id_F8FE ) && self._id_F8FE != var_1 )
                    {
                        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "uav", "remoteUAV_processTaggedAssist" ) )
                            self._id_F8FE thread [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "uav", "remoteUAV_processTaggedAssist" ) ]]();
                    }
                }

                self _meth_81A5();
                var_24 = _func_000F( self.angles ) * 200;
                var_25 = _func_020B( level._id_F902[self._id_F904]._id_6090, self.origin, var_24 );
                _func_024F( var_25 );
                var_25 thread scripts\mp\utility\_script::_id_46C7( 5 );

                foreach ( var_20 in level.players )
                {
                    if ( uav_isfriendlyteam( var_20, self ) )
                        var_25 _meth_847B( var_20 );
                }

                _func_021C( level._id_F902[self._id_F904].fxid_damaged, self.damagedfxent, "tag_origin" );
                playsoundatpos( self.origin, level._id_F902[self._id_F904]._id_E053 );
                self notify( "death" );
                return;
            }
        }
    }
}

_id_F903()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "uav_update" );

        if ( level._id_EF65 )
        {
            foreach ( var_1 in level.teamnamelist )
                _id_FD5F( var_1 );

            continue;
        }

        _id_FD05();
    }
}

_id_74B6()
{
    foreach ( var_1 in level.players )
    {
        if ( isdefined( self._id_EA12 ) && ( self._id_EA12 == "directional_uav" || self._id_EA12 == "counter_spy_plane" ) )
            return;

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "hasPerk" ) )
        {
            if ( !var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "hasPerk" ) ]]( "specialty_expanded_minimap" ) )
                continue;
        }

        if ( var_1.team == self.team )
            continue;

        thread _id_56F0( var_1 );
    }
}

_id_56F0( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    _func_0252( var_0 );
    self waittill( "death" );
    _func_0252( var_0 );
}

_id_0C08( var_0 )
{
    var_1 = level._id_0F66[var_0];
    var_2 = level._id_0F37[var_0];
    var_3 = level._id_F36E - level._id_0F3D[var_0];
    var_4 = _func_00E4();
    var_5 = _func_00E3();

    if ( var_2 )
        var_1 = var_5 - _func_00E0();

    if ( var_3 > 0 )
        var_6 = var_4;
    else if ( var_2 > 0 )
        var_6 = var_5;
    else if ( level.gametype == "br" )
        var_6 = int( clamp( var_1 + _func_00E0(), _func_00E0(), _func_00E1() ) );
    else
        var_6 = int( clamp( var_1 + _func_00E0(), _func_00E0(), var_5 ) );

    var_6 = int( clamp( var_6, var_4, var_5 ) );
    return var_6;
}

_id_0CF1( var_0, var_1 )
{
    _id_FD5F( var_0, var_1 );
}

_id_FD5F( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        var_2 = var_1;
    else
        var_2 = _id_0C08( var_0 );

    var_2 = int( max( _func_0149( var_2, level._id_F8F2 ), level._id_F905 ) );
    var_3 = var_2 == level._id_F905;
    var_4 = !var_3;
    var_5 = var_2 >= level._id_F8F4;
    var_6 = !var_3;

    if ( var_2 == level._id_F8F9 )
    {
        var_7 = "normal_radar";
        var_4 = 0;
    }
    else if ( var_2 == level._id_F8F2 || var_5 )
        var_7 = "constant_radar";
    else if ( var_2 == level._id_F8F5 )
        var_7 = "fast_radar";
    else
        var_7 = "normal_radar";

    var_8 = level.players;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getTeamData" ) )
        var_8 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getTeamData" ) ]]( var_0, "players" );

    foreach ( var_10 in var_8 )
    {
        if ( !isdefined( var_10 ) )
            continue;

        var_10._id_0358 = scripts\engine\_utility::_id_F082( var_10 scripts\mp\utility\_perk::_hasperk( "specialty_engineer" ) && var_2 == 0, 3, var_2 );
        var_10._id_024A = scripts\engine\_utility::_id_F082( var_10 scripts\mp\utility\_perk::_hasperk( "specialty_engineer" ), 0, var_3 );
        var_10._id_0217 = var_4;
        var_10._id_0357 = var_5;

        if ( var_10._id_0357 )
            var_10._id_0356 = "constant_radar";
        else
            var_10._id_0356 = var_7;

        var_10 setclientomnvar( "ui_show_hardcore_minimap", scripts\engine\_utility::_id_F082( var_10 scripts\mp\utility\_perk::_hasperk( "specialty_engineer" ), 1, var_6 ) );
    }
}

_id_FD05()
{
    foreach ( var_1 in level.players )
    {
        var_2 = level._id_0F66[var_1._id_725C + "_radarStrength"];
        var_3 = level._id_F36E - level._id_0F3D[var_1._id_725C];

        if ( var_3 > 0 )
            var_2 = level._id_F905;

        var_2 = int( max( _func_0149( var_2, level._id_F8F2 ), level._id_F905 ) );
        var_1._id_0358 = var_2;
        var_1._id_024A = var_2 == level._id_F905;
        var_4 = var_1.team == "spectator" || var_1.team == "follower" || var_1.team == "free";

        if ( var_2 <= level._id_F8F9 || var_4 )
        {
            var_1._id_0217 = 0;
            var_1._id_0357 = 0;

            if ( isdefined( var_1._id_0356 ) && var_1._id_0356 == "constant_radar" )
                var_1._id_0356 = "normal_radar";

            var_1 setclientomnvar( "ui_show_hardcore_minimap", 0 );
            continue;
        }

        if ( var_2 >= level._id_F8F5 )
            var_1._id_0356 = "fast_radar";
        else
            var_1._id_0356 = "normal_radar";

        var_1._id_0357 = var_2 >= level._id_F8F4;

        if ( istrue( var_1._id_0357 ) )
            var_1._id_0356 = "constant_radar";

        var_1._id_0217 = 1;
        var_1 setclientomnvar( "ui_show_hardcore_minimap", 1 );
    }
}

_id_745C()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        level waittill( "stinger_fired", var_0, var_1, var_2 );

        if ( !isdefined( var_2 ) || var_2 != self )
            continue;

        var_1 thread _id_E85A( var_2, var_0 );
    }
}

_id_F43C()
{
    level endon( "game_ended" );
    self endon( "death" );
    self._id_04DF = ( 0, 0, 0 );

    for (;;)
    {
        self._id_9023 = self.origin;
        wait 0.05;
        self._id_04DF = ( self.origin - self._id_9023 ) / 0.05;
    }
}

_id_10B64()
{
    self endon( "death" );
    self.owner endon( "uav_finished" );
    level waittill( "game_ended" );
    self._id_C143 = 1;
    self.owner scripts\cp_mp\utility\killstreak_utility::_id_C14A( self._id_EA0E );
}

_id_E85A( var_0, var_1 )
{
    self endon( "death" );
    var_2 = _func_0057( self.origin, var_0 _meth_8174( 0, 0, 0 ) );
    var_3 = var_0 _meth_8174( 0, 0, 0 );

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            var_4 = var_3;
        else
            var_4 = var_0 _meth_8174( 0, 0, 0 );

        var_3 = var_4;
        var_5 = _func_0057( self.origin, var_4 );

        if ( var_5 < var_2 )
            var_2 = var_5;

        if ( var_5 > var_2 )
        {
            if ( var_5 > 1536 )
                return;

            _func_01B9( self.origin, 1536, 600, 600, var_1, "MOD_EXPLOSIVE", "iw8_la_gromeo_mp" );
            self _meth_81A5();
            self notify( "deleted" );
            waitframe;
            self delete();
            var_1 notify( "killstreak_destroyed" );
        }

        waitframe;
    }
}

_id_1182()
{
    if ( level._id_EF65 )
        level._id_F8F8[self.team][level._id_F8F8[self.team].size] = self;
    else
        level._id_F8F8[self.owner._id_725C + "_" + gettime()] = self;
}

_id_C539()
{
    var_0 = [];

    if ( level._id_EF65 )
    {
        var_1 = self.team;

        foreach ( var_3 in level._id_F8F8[var_1] )
        {
            if ( !isdefined( var_3 ) )
                continue;

            var_0[var_0.size] = var_3;
        }

        level._id_F8F8[var_1] = var_0;
    }
    else
    {
        foreach ( var_3 in level._id_F8F8 )
        {
            if ( !isdefined( var_3 ) )
                continue;

            var_0[var_0.size] = var_3;
        }

        level._id_F8F8 = var_0;
    }
}

_id_1088()
{
    level._id_F36F++;

    if ( level._id_EF65 )
    {
        level._id_0F66[self.team]++;

        if ( self._id_F904 == "directional_uav" )
        {
            level._id_0F37[self.team]++;
            level._id_0F36++;
        }
    }
    else
    {
        level._id_0F66[self.owner._id_725C]++;
        level._id_0F66[self.owner._id_725C + "_radarStrength"]++;

        if ( self._id_F904 == "directional_uav" )
        {
            level._id_0F66[self.owner._id_725C + "_radarStrength"] = level._id_0F66[self.owner._id_725C + "_radarStrength"] + 2;

            if ( !isdefined( level._id_0F37[self.owner._id_725C] ) )
                level._id_0F37[self.owner._id_725C] = 0;

            level._id_0F37[self.owner._id_725C]++;
            level._id_0F36++;
        }
    }
}

_id_1087()
{
    if ( level._id_EF65 )
        level._id_0F3D[self.team]++;
    else
        level._id_0F3D[self.owner._id_725C]++;

    level._id_F36E++;
}

_id_C468()
{
    if ( level._id_EF65 )
    {
        level._id_0F66[self.team]--;
        level._id_F36F--;

        if ( self._id_F904 == "directional_uav" )
        {
            level._id_0F37[self.team]--;
            level._id_0F36--;
        }
    }
    else if ( isdefined( self.owner ) )
    {
        level._id_0F66[self.owner._id_725C]--;
        level._id_F36F--;
        level._id_0F66[self.owner._id_725C + "_radarStrength"]--;

        if ( self._id_F904 == "directional_uav" )
        {
            level._id_0F66[self.owner._id_725C + "_radarStrength"] = level._id_0F66[self.owner._id_725C + "_radarStrength"] - 2;
            level._id_0F37[self.owner._id_725C]--;
            level._id_0F36--;
        }
    }
}

_id_C466()
{
    if ( level._id_EF65 )
        level._id_0F3D[self.team]--;
    else if ( isdefined( self.owner ) )
        level._id_0F3D[self.owner._id_725C]--;

    level._id_F36E--;
}

_id_10B7E( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_3 ) )
        var_3 endon( "death" );

    self endon( "disconnect" );
    level endon( "game_ended" );
    scripts\engine\_utility::_id_108AE( var_2, "leave" );

    if ( isdefined( var_1 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "outline", "outlineDisable" ) )
            [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "outline", "outlineDisable" ) ]]( var_0, var_1 );
    }
}

_id_6E1D( var_0 )
{
    var_1 = undefined;

    switch ( var_0 )
    {
        case "uav":
            var_1 = level._id_F8FF;
            break;
        case "counter_spy_plane":
            var_1 = level._id_3DA7;
            break;
        case "directional_uav":
            var_1 = level._id_11D9;
            break;
        case "default":
            break;
    }

    return var_1;
}

_id_AFCB()
{
    self.owner endon( "disconnect" );
    self endon( "uav_deleteObjective" );

    switch ( self._id_F904 )
    {
        case "uav":
            var_0 = "icon_minimap_uav";
            break;
        case "counter_spy_plane":
            var_0 = "icon_minimap_uav";
            break;
        case "directional_uav":
            var_0 = "icon_minimap_auav";
            break;
        default:
            var_0 = "icon_minimap_uav";
    }

    var_1 = undefined;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "createObjective" ) )
        var_1 = scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "createObjectiveEngineer" );

    if ( isdefined( var_1 ) )
        self._id_5423 = self [[ var_1 ]]( var_0, 1, 1 );

    var_2 = 0;

    for (;;)
    {
        var_3 = level.players.size;

        for ( var_4 = 0; var_4 < 10; var_4++ )
        {
            if ( var_2 >= level.players.size )
                var_2 = 0;

            var_5 = level.players[var_2];
            var_2++;

            if ( !isdefined( var_5 ) )
                continue;

            if ( self._id_5423 != -1 )
            {
                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "hasPerk" ) && scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "objectivePlayerMaskAddShowPlayer" ) && scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "objectivePlayerMaskHideFrom" ) )
                {
                    if ( var_5 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "hasPerk" ) ]]( "specialty_engineer" ) && istrue( scripts\cp_mp\utility\player_utility::_id_B78C( var_5, self.owner ) ) )
                    {
                        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "objectivePlayerMaskAddShowPlayer" ) ]]( self._id_5423, var_5 );
                        continue;
                    }

                    [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "objectivePlayerMaskHideFrom" ) ]]( self._id_5423, var_5 );
                }
            }
        }

        waitframe;
    }
}

_id_E729()
{
    level endon( "game_ended" );

    foreach ( var_1 in level.players )
    {
        if ( !var_1 scripts\cp_mp\utility\player_utility::_id_0C3D() )
            continue;

        if ( level._id_EF65 && var_1.team == self.owner.team )
            continue;

        if ( !level._id_EF65 && var_1 == self.owner )
            continue;

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "hasPerk" ) )
        {
            if ( !var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "hasPerk" ) ]]( "specialty_empimmune" ) )
                var_1 thread _id_DD0E( self );
        }
    }

    thread _id_19E9();
}

_id_6F9B( var_0 )
{
    self endon( "death_or_disconnect" );
    level endon( "game_ended" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "givePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "givePerk" ) ]]( "specialty_coldblooded" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "givePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "givePerk" ) ]]( "specialty_tracker_jammer" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "givePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "givePerk" ) ]]( "specialty_noscopeoutline" );

    var_0 waittill( "death" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "removePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "removePerk" ) ]]( "specialty_coldblooded" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "removePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "removePerk" ) ]]( "specialty_tracker_jammer" );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "perk", "removePerk" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "perk", "removePerk" ) ]]( "specialty_noscopeoutline" );
}

_id_DD0E( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self _meth_8618( 1 );
    var_0 waittill( "death" );
    self _meth_8618( 0 );
}

_id_19E9()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = self.owner;
    var_1 = var_0.team;

    for (;;)
    {
        level waittill( "player_spawned", var_2 );

        if ( var_2 == var_0 )
            continue;

        if ( level._id_EF65 && var_2.team == var_1 )
            continue;

        var_2 thread _id_DD0E( self );
    }
}

_id_E6A5()
{
    self endon( "death" );
    level endon( "game_ended" );
    wait 2;
    self _meth_827B( "jammer_drone_charge" );
    _func_019B( scripts\engine\_utility::_id_6A5F( "jammer_drone_charge" ), self, "tag_origin" );
    wait 1.5;
    _func_021C( scripts\engine\_utility::_id_6A5F( "jammer_drone_charge" ), self, "tag_origin" );
    _func_019B( scripts\engine\_utility::_id_6A5F( "jammer_drone_shockwave" ), self, "tag_origin" );
    self _meth_827B( "jammer_drone_shockwave" );

    foreach ( var_1 in level.players )
    {
        if ( !var_1 scripts\cp_mp\utility\player_utility::_id_0C3D() )
            continue;

        var_1 thread _id_19F1();
    }

    var_3 = undefined;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getEnemyTeams" ) )
        var_3 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getEnemyTeams" ) ]]( self.team );

    foreach ( var_5 in var_3 )
        _id_483E( var_5, self.owner );
}

_id_19F1()
{
    self _meth_8276( "emp_nade_lp" );
    thread _id_19F2();
    wait 0.5;
    self _meth_827B( "emp_nade_lp_end" );
    self _meth_83F0( "emp_nade_lp" );
}

_id_19F2()
{
    visionsetnaked( "coup_sunblind", 0.05 );
    waitframe;
    visionsetnaked( "coup_sunblind", 0 );
    visionsetnaked( "", 0.5 );
}

_id_483E( var_0, var_1 )
{
    var_2 = "s4_v2_mp";
    var_3 = level._id_0F4C;
    var_4 = [[ level._id_6885 ]]();
    var_5 = undefined;

    if ( isdefined( var_3 ) && isdefined( var_4 ) )
        var_5 = scripts\engine\_utility::_id_1B9D( var_3, var_4 );
    else if ( isdefined( var_3 ) )
        var_5 = var_3;
    else if ( isdefined( var_4 ) )
        var_5 = var_4;

    if ( isdefined( var_5 ) )
    {
        foreach ( var_7 in var_5 )
        {
            if ( isdefined( var_7 ) )
            {
                if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "doDamageToKillstreak" ) )
                    var_7 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "doDamageToKillstreak" ) ]]( 10000, var_1, var_1, var_0, var_7.origin, "MOD_EXPLOSIVE", var_2 );
            }
        }
    }
}

_id_C7B1( var_0 )
{
    var_1 = undefined;

    if ( level._id_EF65 )
        var_1 = self.team;
    else
        var_1 = self.owner._id_725C;

    foreach ( var_3 in level.players )
    {
        if ( isai( var_3 ) )
            continue;

        if ( level._id_EF65 && self.team != var_3.team )
            continue;

        if ( !level._id_EF65 && self.owner != var_3 )
            continue;

        if ( !var_3 scripts\cp_mp\utility\player_utility::_id_0C3D() )
            continue;

        if ( istrue( var_0 ) )
        {
            if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "showMiniMap" ) )
                var_3 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "showMiniMap" ) ]]();

            continue;
        }

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "hideMiniMap" ) )
            var_3 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "hideMiniMap" ) ]]();
    }
}

_id_19DC()
{
    self.owner endon( "disconnect" );
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = self.owner._id_725C;

    if ( level._id_EF65 )
        var_0 = self.team;

    level notify( "uav_show_minimap_" + var_0 );
    level endon( "uav_show_minimap_" + var_0 );

    if ( istrue( level._id_8A88 ) )
        return;

    for (;;)
    {
        level waittill( "player_spawned", var_1 );

        if ( isai( var_1 ) )
            continue;

        if ( level._id_EF65 && self.team != var_1.team )
            continue;

        if ( !level._id_EF65 && self.owner != var_1 )
            continue;

        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "showMiniMap" ) )
            var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "showMiniMap" ) ]]();

        var_1._id_DCF8 = 1;
    }
}

_id_D56A( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait(var_1);

    var_2 = getdvarint( "#x3a93070affbb9fe0d" );
    var_3 = "normal_radar";
    var_4 = 1;
    var_5 = 0;

    switch ( var_2 )
    {
        case 3:
            var_3 = "normal_radar";
            break;
        case 5:
            var_3 = "fast_radar";
            var_4 = 2;
            break;
        case 6:
            var_3 = "constant_radar";
            var_5 = 1;
            break;
        default:
            break;
    }

    if ( level._id_EF65 )
    {
        foreach ( var_7 in level.teamnamelist )
        {
            level._id_0356[var_7] = var_3;
            level._id_0F66[var_7] = var_4;
            level._id_0F37[var_7] = var_5;
            level._id_0F36 = level.teamnamelist.size;
            _id_0CF1( var_7, var_2 );
        }
    }
    else
    {
        var_4 = var_2;
        level._id_0356[var_0._id_725C] = var_3;
        var_0._id_0358 = var_4;
        level._id_0F66[var_0._id_725C + "_radarStrength"] = var_4;
        level._id_0F37[var_0._id_725C] = var_5;
        level._id_0F36 = level.teamnamelist.size;
        _id_FD05();
    }
}

_id_F8EA( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) || var_2 != "uav" )
        return;

    var_3 = _id_F8ED( var_0, var_1 );

    foreach ( var_5 in var_3 )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "killstreak", "dangerNotifyPlayer" ) )
            self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "killstreak", "dangerNotifyPlayer" ) ]]( var_5, var_2, 1 );
    }
}

_id_F8ED( var_0, var_1 )
{
    var_2 = [];
    var_3 = level._id_EF6A[var_0]["players"];

    foreach ( var_5 in var_3 )
    {
        if ( !isdefined( var_5 ) || !var_5 scripts\cp_mp\utility\player_utility::_id_0C3D() || var_5 scripts\cp_mp\utility\player_utility::_id_0C3D() && istrue( var_5._id_7262 ) )
            continue;

        var_6 = scripts\common\utility::_id_B7B6( var_5.origin, var_1, var_3 );

        foreach ( var_8 in var_6 )
        {
            if ( var_2.size > 0 )
            {
                var_9 = _id_F8EE( var_8, var_2 );

                if ( istrue( var_9 ) )
                    continue;
            }

            var_2[var_2.size] = var_8;
        }
    }

    return var_2;
}

_id_F8EE( var_0, var_1 )
{
    var_2 = 0;

    foreach ( var_4 in var_1 )
    {
        if ( isdefined( var_4 ) && var_0 == var_4 )
        {
            var_2 = 1;
            break;
        }
    }

    return var_2;
}

uav_isfriendlyteam( var_0, var_1 )
{
    if ( level.gametype == "dm" )
        return scripts\engine\_utility::_id_85BE( var_0, var_1.owner );

    return scripts\engine\_utility::_id_85BE( var_0.team, var_1.team );
}
