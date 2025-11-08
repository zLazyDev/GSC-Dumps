
_id_F68D()
{
    var_0 = spawnstruct();
    var_0._id_ED6F = [];
    var_0._id_ED6F[0] = "tag_claymore_fx_00";
    var_0._id_ED6F[1] = "tag_claymore_fx_01";
    var_0._id_ED6F[2] = "tag_claymore_fx_02";
    var_0._id_ED6F[3] = "tag_claymore_fx_03";
    level._id_0BCE["trophy_tracer"] = _func_013A( "vfx/s4/equipment/vfx_trophy_tracer" );
    level._id_0BCE["trophy_launch_expl"] = _func_013A( "vfx/s4/equipment/vfx_trophy_launch" );
    level._id_0BCE["trophy_blocked_throwable_expl"] = _func_013A( "vfx/s4/equipment/vfx_trophy_disable_lethal" );
    level._id_F674 = var_0;
    level._id_F673 = [];
}

_id_F69E( var_0 )
{
    var_0 endon( "death" );
    self endon( "disconnect" );
    thread scripts\mp\_weapons::_id_A105( self, var_0 );
    var_0 _meth_86FD( "equipment" );

    if ( level._id_EF65 )
        var_0 _meth_8705( self.team );
    else
        var_0 _meth_8705( self );

    var_0 waittill( "missile_stuck", var_1 );
    var_0._id_75E9 = var_0 thread _id_078F::_id_D594( 0, 30 );
    thread _id_084C::trophy_plant( var_0 );
    var_0 _meth_835F( self );
    var_0 _meth_8357( 1 );
    var_2 = scripts\mp\utility\_perk::_hasperk( "specialty_rugged_eqp" );

    if ( var_2 )
        var_0._id_75A8 = 1;

    var_0._id_16CC = _id_F698();

    if ( !isdefined( var_0._id_16CC ) )
        var_0._id_16CC = getdvarint( "scr_trophy_maxAmmoBlock", 3 );

    thread scripts\mp\_weapons::_id_A105( self, var_0 );
    var_0._id_57D2 = _id_F67C( var_0 );
    var_3 = scripts\engine\_utility::_id_F082( var_2, 200, getdvarint( "scr_trophy_hp", 100 ) );
    var_4 = scripts\engine\_utility::_id_F082( var_2, "hitequip", "" );
    var_0 thread scripts\mp\_damage::_id_A0FF( var_3, var_4, ::_id_F68B, ::_id_F68A, 0 );
    var_0 thread _id_07CD::_id_C33E( ::_id_F681, 1, 1 );
    var_0 thread trophy_give_to_owner( self );
    var_0 thread _id_F682();
    var_0 thread _id_F683();
    var_0 thread _id_F69F();
    var_0 thread trophy_watchduration();
    var_0 thread scripts\mp\_equipment::equipmentwatchoob( ::_id_F681 );
    var_0 _meth_85B8();
    var_0 _meth_85B9();
    var_0 thread _id_F680();
}

trophy_give_to_owner( var_0 )
{
    var_1 = var_0 _meth_8130();

    if ( !isdefined( level._id_F673[var_1] ) )
        level._id_F673[var_1] = [];

    var_2 = level._id_F673[var_1].size;

    if ( var_2 + 1 > getdvarint( "scr_trophy_maxActive", 2 ) )
    {
        level._id_F673[var_1][0] _id_F681( 0 );
        var_2--;
    }

    level._id_F673[var_1][var_2] = self;
}

trophy_remove_from_owner( var_0 )
{
    var_1 = [];
    var_2 = var_0 _meth_8130();

    for ( var_3 = 0; var_3 < level._id_F673[var_2].size; var_3++ )
    {
        var_4 = level._id_F673[var_2][var_3];

        if ( var_4 != self )
            var_1[var_1.size] = var_4;
    }

    level._id_F673[var_2] = var_1;
}

trophy_watchduration()
{
    self endon( "death" );
    self.owner endon( "disconnect" );
    wait(getdvarint( "scr_trophy_maxDuration", 45 ));
    thread _id_F681( 0 );
}

_id_F681( var_0 )
{
    var_0 = istrue( var_0 );
    var_1 = 0.1;

    if ( var_0 )
        var_1 += 0.5;

    if ( var_0 )
        wait 0.5;

    _func_019A( level._id_0BCC["field_mic_destroyed"], self.origin );
    earthquake( 0.5, 1, self.origin, 512 );
    thread _id_084C::field_mic_explode( self );
    thread _id_F67D( var_1 );
}

_id_F67D( var_0 )
{
    self notify( "death" );
    level._id_9EE2[self _meth_8130()] = undefined;
    self _meth_82F0( 0 );

    if ( isdefined( self.owner ) )
        trophy_remove_from_owner( self.owner );

    if ( !istrue( self._id_8A74 ) )
    {
        self makeunusable();
        scripts\mp\_weapons::_id_99EC();
    }

    self._id_57CE = 1;
    var_1 = self.owner;

    if ( isdefined( self.owner ) && !istrue( self._id_8A74 ) )
    {
        var_1._id_B1D0 = scripts\engine\_utility::_id_1BBE( var_1._id_B1D0, self );
        var_1 notify( "trophy_update", 0 );
    }
    else if ( isdefined( self.owner ) )
    {
        var_1._id_0F61 = scripts\engine\_utility::_id_1BBE( var_1._id_0F61, self );
        var_1 notify( "trophy_update", 0 );
    }

    wait(var_0);
    self delete();
}

_id_F680()
{
    self endon( "death" );
    wait 1.25;
}

_id_F69F()
{
    self endon( "death" );
    self.owner endon( "disconnect" );

    if ( !isdefined( level._id_7177 ) )
        level._id_7177 = [];

    if ( !isdefined( level._id_9F7E ) )
        level._id_9F7E = [];

    if ( !isdefined( level._id_9EE2 ) )
        level._id_9EE2 = [];

    if ( !isdefined( level._id_A194 ) )
        level._id_A194 = [];

    var_0 = _id_F677();

    for (;;)
    {
        var_1 = _id_F678();
        var_2 = [];
        var_2[0] = level._id_7177;
        var_2[1] = level._id_9F7E;
        var_2[2] = level._id_9EE2;
        var_2[3] = level._id_A194;
        var_3 = scripts\engine\_utility::_id_1B9B( var_2 );

        foreach ( var_5 in var_3 )
        {
            if ( !isdefined( var_5 ) )
                continue;

            if ( istrue( var_5._id_57CE ) )
                continue;

            if ( _id_F679( var_5 ) )
                continue;

            var_6 = var_5.owner;

            if ( !isdefined( var_6 ) && isdefined( var_5._id_10D08 ) && weaponclass( var_5._id_10D08 ) == "grenade" )
                var_6 = _func_00AF( var_5 );

            if ( isdefined( var_6 ) && self.owner.team == var_6.team )
                continue;

            if ( distancesquared( var_5.origin, self.origin ) > _id_F690( var_5, 65536 ) )
                continue;

            var_7 = _func_02C0( var_1, var_5.origin, var_0, [ self, var_5 ], 0, "physicsquery_closest" );

            if ( isdefined( var_7 ) && var_7.size > 0 )
                continue;

            _id_F696( var_5 );
        }

        waitframe;
    }
}

_id_F696( var_0 )
{
    var_1 = var_0.origin;
    var_2 = var_0.angles;
    var_3 = _id_F685( var_1 );
    var_4 = self _meth_817B( var_3 );
    var_5 = _func_019A( level._id_0BCE["trophy_tracer"], var_4, var_1 - var_4 );
    thread _id_084C::trophy_fire( var_4, var_5 );
    wait 0.05;
    var_0 _meth_82F0( 0 );
    var_0._id_57CE = 1;
    var_0 _meth_83F7();
    _id_F69B( var_0 );
    _id_F692( var_0, "s4_trophy_mp", self.owner );

    if ( scripts\mp\utility\_weapon::_id_8A7D( var_0._id_10D08 ) )
        var_0 notify( "damage", 999999999, var_0, undefined, undefined, "MOD_PROJECTILE" );
    else if ( scripts\mp\_weapons::_id_8985( var_0 ) )
        var_0 scripts\mp\_weapons::_id_476C();
    else
        var_0 delete();

    _func_019A( level._id_0BCE["trophy_launch_expl"], var_4 );
    _func_019A( level._id_0BCE["trophy_blocked_throwable_expl"], var_1 );
    self._id_57D2 thread _id_F684( var_1, var_2 );
    thread _id_084C::trophy_successful_explosion( var_1 );
    self.owner thread scripts\mp\utility\_points::_id_7003( "trophy_blocked_throwable" );
    self._id_16CC--;

    if ( self._id_16CC <= 0 )
        thread _id_F681( 1 );

    self.owner thread scripts\cp_mp\challenges::createequipmentchallengeevent( self.owner, undefined, "throphy_protection_successful" );
}

_id_F68A( var_0 )
{
    var_1 = var_0._id_0073;
    var_2 = var_0._id_A91E;
    var_3 = var_0._id_9CD6;
    var_4 = var_0._id_0145;
    var_5 = var_4;
    return var_5;
}

_id_F68B( var_0 )
{
    var_1 = var_0._id_0073;

    if ( isdefined( self.owner ) && istrue( scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_1 ) ) )
    {
        var_1 scripts\mp\killstreaks\_killstreaks::_id_6FEA( self );
        var_1 scripts\mp\_battlechatter_mp::_id_555B( self );
    }

    _id_F689( var_1 );
    var_1 thread scripts\cp_mp\challenges::createfieldupgradechallengeevent( "destroy", var_0._id_A91E );
    thread _id_F681();
}

_id_F682()
{
    self endon( "death" );
    self.owner endon( "disconnect" );
    self waittill( "emp_applied", var_0 );
    var_1 = var_0._id_0073;
    _id_F689( var_1 );
    _id_F688( var_1 );
    thread _id_F681( 1 );
}

_id_F683()
{
    self endon( "death" );
    self.owner endon( "disconnect" );
    level scripts\engine\_utility::_id_10880( "game_ended", "bro_shot_start" );
    thread _id_F681();
}

_id_F694()
{
    if ( self.owner scripts\mp\_equipment::_id_755B( "equip_trophy" ) )
        self.owner _id_F675( self._id_16CC );
}

_id_F67C( var_0 )
{
    var_1 = spawn( "script_model", var_0.origin );
    var_1._id_8D62 = var_0;
    var_1.owner = var_0.owner;
    var_1.team = var_0.team;
    var_1._id_5562 = var_0._id_5562;
    var_1._id_10D08 = var_0._id_10D08;
    var_1 _meth_835F( var_1.owner );
    var_1 _meth_8312( var_1.owner );
    var_1 setmodel( "trophy_system_mp_explode" );
    var_1._id_57AF = 1;
    var_1._id_57B0 = 1;
    var_1 thread _id_F67A( var_0, 0.1 );
    return var_1;
}

_id_F684( var_0, var_1 )
{
    self _meth_80BF();
    self.origin = var_0;
    self.angles = var_1;

    if ( self._id_57AF )
        self._id_57AF = 0;
    else if ( self._id_57B0 )
        self._id_57AF = 0;
}

_id_F678()
{
    return self.origin + _func_0010( self.angles ) * 45;
}

_id_F677()
{
    return _func_02C8( [ "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_glass", "physicscontents_water", "physicscontents_item" ] );
}

_id_F690( var_0, var_1 )
{
    if ( isdefined( var_0._id_10D08 ) && isdefined( var_0.owner ) )
    {
        switch ( var_0._id_10D08 )
        {
            case "switch_blade_child_mp":
            case "jackal_cannon_mp":
            case "drone_hive_projectile_mp":
                if ( 147456 > var_1 )
                    var_1 = 147456;

                break;
            case "iw8_la_juliet_mp":
            case "pop_rocket_proj_mp":
            case "iw8_la_gromeoks_mp":
            case "iw8_la_gromeo_mp":
            case "iw8_la_kgolf_mp":
            case "iw8_la_rpapa7_mp":
            case "iw8_la_mike32_mp":
            case "iw7_arclassic_mp":
                if ( 65536 > var_1 )
                    var_1 = 65536;

                break;
        }
    }

    return var_1;
}

_id_F679( var_0 )
{
    var_1 = var_0._id_10D08;

    if ( !isdefined( var_1 ) && isdefined( var_0._id_10D0C ) )
        var_1 = var_0._id_10D0C.basename;

    if ( isdefined( var_1 ) )
    {
        if ( scripts\mp\utility\_weapon::_id_88F6( var_1 ) )
            return 1;

        if ( scripts\mp\utility\_weapon::_id_8774( var_1 ) )
            return 1;

        switch ( var_1 )
        {
            case "trophy_mp":
                if ( scripts\mp\_weapons::_id_8985( var_0 ) )
                    return 1;

                break;
            case "s4_throwing_knife_mp":
            case "s4_me_axe_mp":
                return 1;
        }
    }

    return 0;
}

_id_F69B( var_0 )
{
    if ( getdvarint( "#x3766813331c774075", 0 ) > 0 )
        return;
}

_id_F692( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0.owner ) || !isplayer( var_0.owner ) )
        return;

    var_0.owner thread scripts\mp\_damagefeedback::_id_FC47( "hittrophysystem" );

    if ( isdefined( var_0._id_10D08 ) )
    {
        switch ( var_0._id_10D08 )
        {
            case "switch_blade_child_mp":
            case "jackal_cannon_mp":
            case "drone_hive_projectile_mp":
                var_0.owner notify( "destroyed_by_trophy", var_2, var_1, var_0._id_10D08, var_0.origin, var_0.angles );
                break;
        }
    }
}

_id_F685( var_0 )
{
    var_1 = level._id_F674._id_ED6F;
    var_2 = undefined;
    var_3 = undefined;

    foreach ( var_10, var_5 in var_1 )
    {
        var_6 = self _meth_817B( var_5 );
        var_7 = self _meth_817A( var_5 );
        var_8 = anglestoforward( var_7 );
        var_9 = _func_025B( vectornormalize( var_0 - var_6 ), var_8 );

        if ( var_10 == 0 || var_9 > var_2 )
        {
            var_2 = var_9;
            var_3 = var_5;
        }
    }

    return var_3;
}

_id_F687( var_0 )
{
    var_1 = level._id_F674._id_ED6F;

    foreach ( var_4, var_3 in var_1 )
    {
        if ( var_3 == var_0 )
            return "protect" + ( var_4 + 1 );
    }

    return undefined;
}

_id_F689( var_0 )
{

}

_id_F688( var_0 )
{
    var_1 = "";

    if ( istrue( self._id_75A8 ) )
        var_1 = "hitequip";

    if ( isplayer( var_0 ) )
        var_0 scripts\mp\_damagefeedback::_id_FC47( var_1 );
}

_id_F675( var_0 )
{
    if ( !isdefined( self._id_F673 ) )
        self._id_F673 = [];

    if ( self._id_F673.size < _id_F68E() )
    {
        if ( !isdefined( var_0 ) )
            var_0 = getdvarint( "scr_trophy_maxAmmoBlock", 3 );

        self._id_F673[self._id_F673.size] = var_0;
    }
}

_id_F698()
{
    if ( isdefined( self._id_F673 ) && self._id_F673.size > 0 )
    {
        var_0 = self._id_F673[self._id_F673.size - 1];
        self._id_F673[self._id_F673.size - 1] = undefined;
        return var_0;
    }

    return undefined;
}

_id_F67B()
{
    self._id_F673 = undefined;
}

_id_F695()
{
    var_0 = 4;

    for ( var_1 = 0; var_1 < var_0; var_1++ )
        _id_F675();
}

_id_F68E()
{
    return 4;
}

_id_F68F( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_2 ) )
        return [ var_3, var_4 ];

    if ( var_3 == 0 )
        return [ var_3, var_4 ];

    var_5 = undefined;

    if ( level._id_74C4 )
    {
        switch ( var_2 )
        {
            case "trophy_mp":
            case "super_trophy_mp":
            case "player_trophy_system_mp":
                var_5 = 20;
                break;
        }
    }

    var_6 = var_4;

    if ( isdefined( var_5 ) )
        var_6 = var_5 - var_3;

    var_6 = _func_0149( var_6, var_4 );
    return [ var_3, var_4 ];
}

_id_F67A( var_0, var_1 )
{
    self endon( "death" );
    var_0 waittill( "death" );
    wait(var_1);
    self delete();
}

trophy_on_owner_changed( var_0 )
{
    trophy_remove_from_owner( var_0 );
    trophy_give_to_owner( self.owner );
    self setscriptablepartstate( "hacked", "active", 0 );
}
