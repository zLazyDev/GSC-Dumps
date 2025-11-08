
init()
{
    level._id_0BCC["vfx_spawn_beacon_smoke"] = _func_013A( "vfx/iw8_mp/_requests/vfx_spawn_beacon_smoke.vfx" );
}

_id_24B8()
{
    self _meth_8529( "tac_ops_spawn_grenade_mp" );
    return 1;
}

_id_F1CB( var_0 )
{
    if ( !isdefined( level._id_ED1D ) )
        level._id_ED1D = [];

    var_1 = level._id_ED1D[var_0.owner.team];

    if ( isdefined( level._id_ED1D[var_0.owner.team] ) )
    {
        var_1 thread _id_4EA7();
        level._id_ED1D[var_0.owner.team] = undefined;
    }

    level._id_ED1D[var_0.owner.team] = var_0;
    var_0.team = var_0.owner.team;
    var_0._id_F17A = ( var_0.angles[0], var_0.angles[1], 0 );
    var_0 waittill( "missile_stuck" );
    _func_019B( scripts\engine\_utility::_id_6A5F( "vfx_spawn_beacon_smoke" ), var_0, "tag_origin" );
    var_0 thread _id_078F::_id_D594( 0, 20, undefined, undefined, undefined, 0.1 );
    var_0 _id_1175();
    var_0 thread _id_ADA9();
    var_0 thread _id_4310();
    var_0 thread _id_43F4();
}

_id_4310()
{
    self endon( "death" );
    var_0 = undefined;
    self _meth_82F0( 1 );
    self._id_029D = 100000;
    self._id_0219 = self._id_029D;
    self._id_7164 = 60;

    for (;;)
    {
        self waittill( "damage", var_1, var_0, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 );
        var_9 = scripts\mp\utility\_weapon::_id_9ACB( var_9, var_13 );

        if ( !isplayer( var_0 ) && !_func_0102( var_0 ) )
            continue;

        if ( !scripts\mp\_weapons::_id_5FB2( self.owner, var_0 ) )
            continue;

        if ( scripts\mp\utility\_damage::_id_A5A7( var_0, var_9, var_13, var_4 ) )
            continue;

        self._id_7164 -= var_1;

        if ( self._id_7164 <= 0 )
            break;
        else
            var_0 scripts\mp\_damagefeedback::_id_FC47( "" );
    }

    _id_4EA7();
}

_id_4EA7()
{
    _func_019A( scripts\engine\_utility::_id_6A5F( "equipment_sparks" ), self.origin );
    self notify( "death" );
}

_id_43F4()
{
    self waittill( "death" );
    _func_021C( scripts\engine\_utility::_id_6A5F( "vfx_spawn_beacon_smoke" ), self, "tag_origin" );
    _id_C4BB();
    self delete();
}

_id_ADA9()
{
    level endon( "game_ended" );
    self endon( "death" );
    self.owner scripts\engine\_utility::_id_10881( "joined_team", "joined_spectators", "disconnect" );
    _id_4EA7();
}

_id_1175()
{
    self._id_6D48 = ::_id_6D47;
    _id_081C::_id_10B4( "spawn_beacon", self.team, self, "spawn_beacon" );
}

_id_C4BB()
{
    _id_081C::_id_C4C9( "spawn_beacon", self.team );
}

_id_6D47( var_0, var_1 )
{
    var_2 = [];
    var_2["origin"] = _id_48AE( var_0, var_1 );
    var_2["angles"] = _id_48AD( var_2["origin"], var_0, var_1 );
    return var_2;
}

_id_48AE( var_0, var_1 )
{
    var_2 = _func_00B5( var_0.origin, 512, 0, 64, "path", 1 );

    if ( !isdefined( var_2 ) || var_2.size <= 0 )
        return var_0.origin;

    return var_2[0].origin;
}

_id_48AD( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;

    foreach ( var_6 in level.players )
    {
        if ( var_6.team != var_1.team && scripts\mp\utility\_player::_id_89ED( var_6 ) && var_6 != var_2 )
        {
            var_7 = distance2dsquared( var_6.origin, var_0 );

            if ( !isdefined( var_4 ) || var_7 < var_4 )
            {
                var_3 = var_6;
                var_4 = var_7;
            }
        }
    }

    if ( !isdefined( var_3 ) )
        return var_1._id_F17A;

    var_9 = var_2 _meth_847A( var_0, var_3.origin, 1, 1 );
    var_10 = undefined;

    if ( var_9.size <= 1 )
        return var_1._id_F17A;
    else
        var_10 = var_9[1];

    var_11 = var_10 - var_0;
    var_11 = ( var_11[0], var_11[1], 0 );
    var_12 = vectortoangles( var_11 );
    return var_12;
}
