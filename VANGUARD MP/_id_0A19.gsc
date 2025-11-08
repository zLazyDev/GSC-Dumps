
_id_ECAC()
{
    level._id_0BCC["tac_cover_destroyed"] = _func_013A( "vfx/s4/props_destp/vfx_s4_vm_equip_gen_deployable_cover.vfx" );

    if ( !isdefined( level._id_ECE6 ) )
    {
        var_0 = _func_0097( "tactical_cover_col", "targetname" );

        if ( isdefined( var_0 ) )
            level._id_ECE6 = var_0[0];
    }

    level._id_ECEB = _func_0097( "dcover_blocker", "targetname" );
}

_id_ECAF( var_0, var_1 )
{
    self notify( "tac_cover_given" );
}

_id_ECB0( var_0, var_1, var_2 )
{
    self notify( "tac_cover_taken" );
    self._id_ECE9 = undefined;
}

_id_ECB9( var_0 )
{
    waitframe;

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_ECAD( var_0, var_1, var_2, var_3 )
{
    if ( self._id_41F5 == "prone" )
    {
        _id_ECA3( undefined, 1 );
        return 0;
    }

    var_4 = tac_cover_check_for_placement( var_0, var_1, var_2, var_3, 0 );

    if ( !var_4 )
        return 0;

    scripts\cp_mp\challenges::createfieldupgradechallengeevent( "activate" );
    self _meth_8529( makeweapon( "s4_tac_cover_mp" ) );
    wait 0.725;
    return tac_cover_check_for_placement( var_0, var_1, var_2, var_3, 1 );
}

tac_cover_check_for_placement( var_0, var_1, var_2, var_3, var_4 )
{
    self._id_ECE9 = 1;
    var_5 = _func_02C8( [ "physicscontents_characterproxy", "physicscontents_playerclip", "physicscontents_water", "physicscontents_vehicle" ] );
    var_6 = _id_ECAB( self );
    var_7 = anglestoforward( self.angles );
    var_8 = self.origin + var_7 * 32;
    var_9 = self _meth_816B() * ( 0, 1, 0 );
    var_10 = self.origin + ( 0, 0, 24 );
    var_11 = anglestoforward( var_9 );
    var_12 = 29.5;
    var_13 = var_10 + var_11 * var_12;
    var_14 = _func_02C0( var_10, var_13, var_5, var_6, 0, "physicsquery_closest", 1 );
    var_15 = _id_09C7::_id_CEE7( var_8, 110, 20 );
    var_16 = undefined;
    var_17 = 0;

    foreach ( var_19 in var_15 )
    {
        var_20 = distancesquared( var_19.origin, var_8 );

        if ( isdefined( var_16 ) && var_17 <= var_20 )
            continue;

        var_16 = var_19;
        var_17 = var_20;
    }

    if ( isdefined( var_16 ) )
    {
        var_22 = self _meth_817B( "j_spinelower" );
        var_23 = var_16._id_39D7 + ( 0, 0, 24 );
        var_14 = _func_02C0( var_22, var_23, var_5, var_6, 0, "physicsquery_any", 1 );

        if ( isdefined( var_14 ) && var_14 > 0 )
        {
            _id_ECA3( 1 );
            return 0;
        }

        var_24 = var_16 _meth_872F();
        var_25 = abs( var_24 ) > 65;
        var_26 = undefined;

        foreach ( var_28 in var_15 )
        {
            if ( var_16 _id_09C7::_id_CEEB( var_28 ) )
            {
                var_26 = var_28;
                break;
            }
        }

        var_30 = 1;

        if ( isdefined( var_26 ) )
        {
            var_31 = var_26 _meth_872F();
            var_30 = abs( var_31 ) > 65;
        }

        if ( var_17 < 2500 && var_25 && var_30 )
        {
            var_16._id_8782 = 1;
            self._id_ECE9 = undefined;

            if ( isdefined( var_4 ) && var_4 )
            {
                thread _id_ECB7( var_16, var_26, var_3, var_5 );
                scripts\mp\utility\_stats::incpersstat( "deployableCoverUsed", 1 );
            }

            return 1;
        }
        else if ( var_17 < 2500 )
        {
            _id_ECA3( 1 );
            return 0;
        }
    }

    var_32 = undefined;
    var_33 = undefined;
    var_10 = var_13;
    var_11 = _func_000F( var_9 );
    var_12 = 55.5;
    var_34 = var_10 + var_11 * var_12;
    var_14 = _func_02C1( var_10, var_34, 2.5, var_5, var_6, "physicsquery_closest" );

    if ( isdefined( var_14 ) && var_14.size > 0 )
    {
        var_35 = var_14[0]["shape_position"];
        var_32 = var_14[0]["fraction"];
    }
    else
        var_32 = 1;

    var_10 = var_13;
    var_11 = -1 * _func_000F( var_9 );
    var_12 = 55.5;
    var_34 = var_10 + var_11 * var_12;
    var_14 = _func_02C1( var_10, var_34, 2.5, var_5, var_6, "physicsquery_closest" );

    if ( isdefined( var_14 ) && var_14.size > 0 )
    {
        var_35 = var_14[0]["shape_position"];
        var_33 = var_14[0]["fraction"];
    }
    else
        var_33 = 1;

    if ( var_33 + var_32 < 1 )
    {
        _id_ECA3();
        return 0;
    }
    else if ( var_32 < 0.5 )
        var_13 += var_11 * var_12 * ( 0.5 - var_32 );
    else if ( var_33 < 0.5 )
        var_13 += var_11 * var_12 * ( 0.5 - var_33 ) * -1;

    var_36 = var_9;
    var_10 = var_13;
    var_11 = ( 0, 0, -1 );
    var_12 = 60;
    var_34 = var_10 + var_11 * var_12;
    var_37 = _func_0047( var_36, ( 0, 0, 90 ) );
    var_14 = _func_02C2( var_10, var_34, 2.5, 16.8, var_37, var_5, var_6, "physicsquery_closest" );

    if ( !isdefined( var_14 ) || var_14.size <= 0 )
    {
        _id_ECA3();
        return 0;
    }

    var_38 = var_14[0]["entity"];

    if ( isdefined( var_38 ) && !_id_EC95( var_38 ) )
    {
        _id_ECA3();
        return 0;
    }

    var_39 = var_14[0]["shape_position"];
    var_35 = var_14[0]["position"];
    var_40 = var_39 - ( 0, 0, 2.5 );
    var_41 = 25.025;
    var_42 = _func_01A5( var_41 * 0.14, 2 );
    var_43 = var_39;
    var_44 = distance2dsquared( var_43, var_35 );
    var_45 = var_39 + _func_000F( var_9 ) * 14.3 * 1.75;
    var_46 = distance2dsquared( var_45, var_35 );
    var_47 = var_39 + _func_000F( var_9 ) * 14.3 * 1.75 * -1;
    var_48 = distance2dsquared( var_47, var_35 );
    var_49 = [];
    var_50 = 0;

    if ( var_46 <= var_42 && var_46 < var_44 && var_46 < var_48 )
    {
        var_50++;
        var_49 = [ var_43, var_47 ];
    }
    else if ( var_48 <= var_42 && var_48 < var_44 && var_48 < var_46 )
    {
        var_50++;
        var_49 = [ var_43, var_45 ];
    }
    else if ( var_44 <= var_42 )
    {
        var_50++;
        var_49 = [ var_47, var_45 ];
    }
    else
        var_49 = [ var_43, var_47, var_45 ];

    var_11 = ( 0, 0, -1 );
    var_12 = 8.5;

    foreach ( var_10 in var_49 )
    {
        var_34 = var_10 + var_11 * var_12;
        var_14 = _func_02C0( var_10, var_34, var_5, var_6, 0, "physicsquery_closest", 1 );

        if ( !isdefined( var_14 ) || var_14.size <= 0 )
            continue;

        var_38 = var_14[0]["entity"];

        if ( isdefined( var_38 ) && !_id_EC95( var_38 ) )
        {
            _id_ECA3();
            return 0;
        }

        var_50++;

        if ( var_50 >= 3 )
            break;
    }

    if ( var_50 < 3 )
    {
        _id_ECA3();
        return 0;
    }

    self._id_ECE9 = undefined;

    if ( isdefined( var_4 ) && var_4 )
    {
        thread _id_ECB4( var_40, var_36, undefined, var_3, var_5 );
        scripts\mp\utility\_stats::incpersstat( "deployableCoverUsed", 1 );
    }

    return 1;
}

tac_cover_check_for_ground_removed()
{
    self endon( "death" );
    var_0 = _func_02C8( [ "physicscontents_characterproxy", "physicscontents_playerclip", "physicscontents_water", "physicscontents_vehicle" ] );

    for (;;)
    {
        var_1 = self.origin + ( 0, 0, 24 );
        var_2 = self.origin + ( 0, 0, -0.5 );
        var_3 = _func_0047( self.angles, ( 0, 0, 90 ) );
        var_4 = _func_02C2( var_1, var_2, 2.5, 16.8, var_3, var_0, self._id_3A5F, "physicsquery_closest" );

        if ( !isdefined( var_4 ) || var_4.size <= 0 )
        {
            _id_EC9C( undefined, 0 );
            return;
        }

        waitframe;
    }
}

_id_EC93( var_0, var_1, var_2 )
{
    var_3 = _id_ECA6( 1, var_0, var_1, var_2, 32 );

    if ( !isdefined( var_3 ) )
        return var_0;

    var_4 = _id_ECA6( 0, var_0, var_1, var_2, 32 );

    if ( !isdefined( var_4 ) )
        return var_0;

    var_5 = _func_0149( var_3, 15 );
    var_6 = anglestoforward( var_1 );
    var_7 = var_0 + var_6 * var_5;

    foreach ( var_9 in level._id_ECEB )
    {
        if ( _func_0119( var_7 + ( 0, 0, 20 ), var_9 ) )
        {
            var_7 += ( 0, 0, -6 );
            break;
        }
    }

    return var_7;
}

_id_ECA6( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _func_0305( var_2 );
    var_6 = anglestoforward( var_2 );
    var_7 = -1 * var_6;
    var_8 = undefined;

    if ( var_0 )
        var_8 = var_6 * var_4;
    else
        var_8 = var_7 * var_4;

    var_9 = var_1 + ( 0, 0, 48 );
    var_10 = var_9;
    var_11 = var_9 + var_8;
    var_12 = 2.5;
    var_13 = 29.0 + var_4;
    var_14 = _func_0047( var_2, ( 0, 0, 90 ) );
    var_3 = var_3;
    var_15 = [ self ];
    var_16 = "physicsquery_closest";
    var_17 = _func_02C2( var_10, var_11, var_12, var_13, var_14, var_3, var_15, var_16 );
    var_18 = var_17.size == 0;

    if ( var_18 )
        return undefined;

    var_25 = var_17[0]["shape_position"];
    var_26 = _func_0057( var_25, var_9 );
    return var_26;
}

_id_ECA3( var_0, var_1 )
{
    var_2 = "MP/TAC_COVER_CANNOT_PLACE";

    if ( istrue( var_0 ) )
        var_2 = "MP/TAC_COVER_PLACE_IN_DOORWAY";
    else if ( istrue( var_1 ) )
        var_2 = "MP/TAC_COVER_PRONE_BLOCKS_USE";

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
        self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( var_2 );

    if ( scripts\mp\_equipment::_id_755B( "equip_tac_cover" ) )
        scripts\mp\_equipment::_id_7DED( "equip_tac_cover", 1 );
}

_id_ECA2()
{
    thread _id_EC99( 0 );
}

_id_ECB7( var_0, var_1, var_2, var_3 )
{
    self endon( "death_or_disconnect" );
    self endon( "tac_cover_taken" );
    level endon( "game_ended" );
    var_4 = anglestoforward( self.angles );
    var_5 = var_0._id_39D6 + ( 0, 90, 0 );
    var_6 = anglestoforward( var_5 );
    var_7 = _func_025B( var_4, var_6 );
    var_8 = var_7 > 0;
    var_9 = var_0 _meth_872F();
    var_0 _id_09C7::_id_4E11( 1, "tac_cover_door" );

    if ( isdefined( var_1 ) )
        var_1 _id_09C7::_id_4E11( 1, "tac_cover_door" );

    var_10 = scripts\engine\_utility::_id_F082( var_8, ( 0, 90, 0 ), ( 0, -90, 0 ) );
    var_11 = ( 0, 0, -1 );
    var_12 = var_0._id_39D7 + var_11;
    var_13 = _func_0047( var_0._id_39D6, var_10 );
    var_14 = undefined;
    _id_ECB4( var_12, var_13, var_14, var_2, var_3, var_0, var_1 );
}

_id_0BA9()
{
    if ( isdefined( self._id_A3E7 ) )
        _func_02B0( self._id_A3E7 );

    var_0 = _func_02AE( self.origin, ( 20, 20, 64 ), self.angles );
    self._id_A3E7 = var_0;
    return var_0;
}

_id_0BBB()
{
    if ( isdefined( self._id_A3E7 ) )
        _func_02B0( self._id_A3E7 );

    self._id_A3E7 = undefined;
}

_id_ECB4( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "death_or_disconnect" );
    self endon( "tac_cover_taken" );
    level endon( "game_ended" );
    var_0 = _id_EC93( var_0, var_1, var_4 );
    self notify( "tac_cover_spawned" );
    var_3 = istrue( var_3 );
    var_7 = spawn( "script_model", var_0 );
    var_7.angles = var_1;
    var_7.owner = self;
    var_7.team = self.team;
    var_7._id_DDEF = scripts\mp\_equipment::_id_5AEA( "equip_tac_cover" );
    var_7._id_57CE = 1;
    var_7._id_8A74 = scripts\engine\_utility::_id_F082( var_3, 1, undefined );
    var_7._id_EB31 = level._id_EB2B._id_E76D["super_tac_cover"]._id_7C8C;
    var_7._id_10D08 = "s4_tac_cover_mp";
    var_7 _id_078E::_id_C2B5( 2, ::_id_ECA2 );
    var_7 _id_0812::_id_C2B2( "Tactical_Static", self );
    var_7 _meth_8312( self );
    var_7 _meth_835F( self );
    var_7 setmodel( "wm_equip_gen_deployable_cover_00" );
    var_7 _meth_8850( 3, self.team );

    if ( isdefined( var_2 ) )
    {
        var_7 _meth_820B( var_2 );
        var_7 thread _id_ECA1();
    }

    var_8 = _id_ECB5( var_7 );
    var_7 _meth_8747( var_8, level._id_ECE6 );
    var_7._id_3A5F = var_8;
    var_8._id_011B = var_7;
    var_8._id_A257 = 1;
    var_7 _id_0BA9();

    if ( isdefined( var_5 ) )
    {
        if ( isdefined( var_5._id_2598 ) )
            var_5._id_2598 _id_EC9C();

        var_7._id_258D = var_5;
        var_5._id_2598 = var_7;
    }

    if ( isdefined( var_6 ) )
    {
        var_7._id_258E = var_6;
        var_6._id_2598 = var_7;
    }

    scripts\mp\_weapons::_id_AACF( var_7, "equip_tac_cover", ::_id_EC9C );
    thread scripts\mp\_weapons::_id_A105( self, var_7 );

    if ( var_3 )
    {
        var_7 thread _id_EC9E( self );
        var_7 thread _id_ECA0();
    }

    var_7 thread _id_EC9F();
    var_7 thread tac_cover_check_for_ground_removed();

    if ( istrue( level.map_uses_gondolas ) )
        var_7 thread tac_cover_destroy_on_gondola_collision();

    thread _id_ECB6( var_7 );
    thread scripts\mp\_weapons::_id_ACD8( var_7 );
    var_7 _meth_86FD( "equipment" );

    if ( level._id_EF65 )
        var_7 _meth_8705( self.team );
    else
        var_7 _meth_8705( self );

    var_7 thread _id_0A69::_id_CA34();
}

_id_ECB6( var_0 )
{
    var_0 endon( "death" );

    if ( 1 && 0 )
        var_0 _id_ECB3( 1 );

    wait(_id_ECA4());

    if ( 1 && !0 )
        var_0 _id_ECB3( 1 );
}

_id_ECB5( var_0 )
{
    if ( !isdefined( level._id_ECE6 ) )
        return;

    var_1 = spawn( "script_model", var_0.origin );
    var_1 _meth_80BF();
    var_1.angles = var_0.angles;
    var_1 _meth_820B( var_0 );
    var_1 _meth_8312( self );
    var_1 thread tac_cover_delayed_collision_setup();
    return var_1;
}

tac_cover_delayed_collision_setup()
{
    waitframe;
    self _meth_808D( level._id_ECE6 );
}

_id_EC9C( var_0, var_1 )
{
    var_2 = 0;

    if ( !istrue( var_0 ) )
        var_2 = 0.2 + _id_ECA5();

    var_3 = self._id_029D;

    if ( isdefined( self._id_014E ) && self._id_014E < self._id_029D )
        var_3 = self._id_014E;

    self.owner scripts\cp_mp\challenges::_id_AAE7( "super_tac_cover", int( var_3 ) );
    scripts\mp\_analyticslog::_id_9768( self.owner, self._id_EB31, int( var_3 ), istrue( var_1 ) );
    _func_019A( level._id_0BCC["tac_cover_destroyed"], self.origin );
    _id_0BBB();
    thread _id_EC9D( var_2 );
    thread _id_EC99( var_2 );
}

_id_EC9D( var_0 )
{
    if ( isdefined( self._id_258D ) )
    {
        self._id_258D _id_09C7::_id_4E11( 0, "tac_cover_door" );
        self._id_258D._id_2598 = undefined;
    }

    if ( isdefined( self._id_258E ) )
    {
        self._id_258E _id_09C7::_id_4E11( 0, "tac_cover_door" );
        self._id_258E._id_2598 = undefined;
    }

    if ( var_0 > 0 )
    {

    }

    if ( isdefined( self._id_3A5F ) )
        self._id_3A5F delete();
}

_id_EC99( var_0 )
{
    self notify( "death" );
    level._id_9EE2[self _meth_8130()] = undefined;
    var_1 = self.owner;

    if ( isdefined( var_1 ) )
        var_1 scripts\mp\_weapons::_id_C498( self );

    if ( 1 )
    {
        scripts\mp\_damage::_id_A100();
        self _meth_8405();
    }

    if ( isdefined( self._id_3A5F ) )
        self._id_3A5F delete();

    wait(var_0);
    self delete();
}

_id_ECA0()
{
    self endon( "death" );
    wait 150;
    _id_EC9C( undefined, 0 );
}

tac_cover_destroy_on_gondola_collision()
{
    self endon( "death" );
    self waittill( "gondola_moving_plateform_destroy" );
    _id_EC9C( undefined, 0 );
}

_id_EC9F()
{
    self endon( "death" );
    level waittill( "game_ended" );
    _id_EC9C( undefined, 0 );
}

_id_ECA1()
{
    self endon( "death" );

    while ( isdefined( self _meth_8151() ) )
        waitframe;

    _id_EC9C( undefined, 0 );
}

_id_ECB3( var_0 )
{
    if ( 1 )
    {
        if ( var_0 )
        {
            var_1 = scripts\mp\utility\_perk::_hasperk( "specialty_rugged_eqp" );
            var_2 = scripts\engine\_utility::_id_F082( var_1, 1250, 1000 );
            var_3 = "hitequip";
            var_4 = "hitequip";
            thread scripts\mp\_damage::_id_A0FF( var_2, var_3, ::_id_ECAA, ::_id_ECA9, 0, undefined, undefined, var_4 );
            self _meth_8406();
        }
        else
        {
            scripts\mp\_damage::_id_A100();
            self _meth_8405();
        }
    }
}

_id_ECA9( var_0 )
{
    var_1 = _id_EC92( var_0 );

    if ( isdefined( self.owner ) )
    {
        var_2 = max( self._id_029D - self._id_014E, 0 );
        var_3 = _func_0149( var_2, var_1 );
        self.owner scripts\mp\_supers::_id_3AC1( "super_tac_cover", var_3 );
    }

    return var_1;
}

_id_EC92( var_0 )
{
    var_1 = var_0._id_0073;
    var_2 = var_0._id_A91E;
    var_3 = var_0._id_9CD6;
    var_4 = var_0._id_0145;
    var_5 = var_0._id_033D;

    if ( var_2.basename == "thermite_av_mp" )
        return 200.0;

    if ( var_2.basename == "thermite_bolt_radius_mp" )
        return 83.3333;

    if ( var_2.basename == "s4_throwing_knife_mp" )
        return 0;

    if ( var_2.basename == "s4_ar_stango44" && var_3 != "MOD_MELEE" )
        return 0;

    if ( var_3 == "MOD_IMPACT" && var_2._id_00E8 == "grenade" )
        return var_4;

    if ( var_3 == "MOD_CRUSH" && isdefined( var_0._id_7E93 ) && var_0._id_7E93._id_00E8 == "script_vehicle" )
    {
        if ( isdefined( var_1 ) && !scripts\mp\_weapons::_id_5FB2( self.owner, var_1 ) )
            return var_4;
    }

    if ( _func_010E( var_0._id_9CD6 ) )
        return 700.0;

    if ( var_3 == "MOD_MELEE" || var_3 == "MOD_IMPACT" )
        return 333.333;

    var_4 = scripts\mp\_damage::_id_741D( var_2, var_3, var_4 );
    var_4 = scripts\mp\_damage::_id_7492( var_2, var_3, var_4 );
    return var_4;
}

_id_ECAA( var_0 )
{
    var_1 = var_0._id_0073;

    if ( istrue( scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_1 ) ) )
    {
        var_1 notify( "destroyed_equipment" );
        var_1 thread scripts\mp\utility\_points::_id_7003( "destroyed_equipment" );
        var_1 thread scripts\mp\_battlechatter_mp::_id_555B( self );
        self.owner thread scripts\mp\utility\_dialog::_id_9137( "dc_destroyed_s" );
    }

    var_2 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_A91E ), var_0._id_A91E, "" );

    if ( var_0._id_0073.team != self.team && isdefined( self._id_014E ) && self._id_014E >= self._id_029D )
        var_0._id_0073 thread scripts\cp_mp\challenges::createfieldupgradechallengeevent( "destroy", var_2 );

    thread _id_EC9C( undefined, 1 );
}

_id_EC9A()
{
    if ( !isdefined( self._id_ECE8 ) )
    {
        var_0 = scripts\mp\_equipment::_id_5AEA( "equip_tac_cover" );
        scripts\mp\_equipment::_id_153B( var_0, 0, "equip_tac_cover" );
        scripts\common\utility::_id_158A( 0 );
        scripts\mp\utility\_player::_id_1543( 0 );
        self._id_ECE8 = var_0;
    }
}

_id_EC9B()
{
    if ( isdefined( self._id_ECE8 ) )
    {
        var_0 = self._id_ECE8;
        scripts\mp\_equipment::_id_153B( var_0, 1, "equip_tac_cover" );
        scripts\common\utility::_id_158A( 1 );
        scripts\mp\utility\_player::_id_1543( 1 );
        self._id_ECE8 = undefined;
    }
}

_id_ECAB( var_0 )
{
    var_1 = [ var_0 ];

    if ( isdefined( level._id_7177 ) )
    {
        foreach ( var_3 in level._id_7177 )
        {
            if ( isdefined( var_3 ) )
                var_1[var_1.size] = var_3;
        }
    }

    if ( isdefined( level._id_9F7E ) )
    {
        foreach ( var_6 in level._id_9F7E )
        {
            if ( isdefined( var_6 ) )
                var_1[var_1.size] = var_6;
        }
    }

    if ( isdefined( level._id_9EE2 ) )
    {
        foreach ( var_9 in level._id_9EE2 )
        {
            if ( !isdefined( var_9 ) )
                continue;

            var_10 = isdefined( var_9.owner ) && var_9.owner == var_0;
            var_11 = isdefined( var_9._id_5562 ) && var_9._id_5562 == "equip_tac_cover";
            var_12 = isdefined( var_9._id_5562 ) && var_9._id_5562 == "equip_ammo_box";

            if ( !var_10 && ( var_11 || var_12 ) )
                continue;

            var_1[var_1.size] = var_9;

            if ( isdefined( var_9._id_3A5F ) )
                var_1[var_1.size] = var_9._id_3A5F;
        }
    }

    return var_1;
}

_id_EC95( var_0 )
{
    if ( isplayer( var_0 ) )
        return 0;

    if ( var_0 _meth_8163() )
        return 0;

    if ( istrue( var_0._id_A1C0 ) )
        return 0;

    if ( isdefined( var_0._id_011B ) && isdefined( var_0._id_011B._id_5562 ) && var_0._id_011B._id_5562 == "equip_tac_cover" )
        return 0;

    if ( var_0._id_00E8 == "misc_turret" )
        return 0;

    if ( var_0._id_00E8 == "script_vehicle" )
        return 0;

    return 1;
}
#using_animtree("scriptables");

_id_ECA4()
{
    return _func_0079( %wm_deployable_cover_deploy );
}

_id_ECA5()
{
    return 0;
}

_id_ECAE()
{
    return _id_ECAD( undefined, undefined, undefined, 1 );
}

_id_ECB1()
{
    _id_ECB0( undefined, undefined, 1 );
}

_id_EC9E( var_0 )
{
    self endon( "death" );
    var_0 endon( "tac_cover_taken" );
    var_0 scripts\engine\_utility::_id_10880( "joined_team", "disconnect" );
    thread _id_EC9C( undefined, 0 );
}
