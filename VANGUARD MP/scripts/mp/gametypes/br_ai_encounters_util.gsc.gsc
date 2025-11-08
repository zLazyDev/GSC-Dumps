
_id_6313()
{
    if ( isdefined( self._id_5274._id_7E9E.team ) )
        return self._id_5274._id_7E9E.team;

    var_0 = [];

    foreach ( var_2 in level.teamnamelist )
        var_0[var_2] = 0;

    foreach ( var_5 in level.players )
    {
        var_2 = var_5.pers["team"];

        if ( !isdefined( var_2 ) || var_2 == "spectator" )
            continue;

        var_0[var_2]++;
    }

    foreach ( var_2, var_8 in var_0 )
    {
        if ( var_8 == 0 )
        {
            self._id_5274._id_7E9E.team = var_2;
            break;
        }
    }

    if ( !isdefined( self._id_5274._id_7E9E.team ) )
        self._id_5274._id_7E9E.team = scripts\engine\_utility::_id_BFD5( level.teamnamelist );

    return self._id_5274._id_7E9E.team;
}

_id_67B6()
{
    var_0 = [];

    if ( isdefined( self._id_047E ) )
    {
        var_1 = scripts\engine\_utility::_id_6D9A( self._id_047E, "targetname" );

        foreach ( var_3 in var_1 )
            var_0[var_0.size] = var_3;

        var_5 = _func_0097( self._id_047E, "targetname" );

        foreach ( var_7 in var_5 )
            var_0[var_0.size] = var_7;

        var_9 = _func_00B3( self._id_047E, "targetname" );

        foreach ( var_11 in var_9 )
            var_0[var_0.size] = var_11;
    }

    return var_0;
}

_id_6E35( var_0 )
{
    if ( !isdefined( var_0 ) )
        return "undefined";
    else if ( _func_03AB( var_0 ) )
        return "function";
    else if ( _func_03AC( var_0 ) )
        return "builtin function";
    else if ( _func_03AD( var_0 ) )
        return "builtin method";
    else if ( _func_03AE( var_0 ) )
        return "animation";
    else if ( _func_0106( var_0 ) )
        return "array";
    else if ( _func_02DD( var_0 ) )
        var_1 = "struct";
    else if ( _func_02DE( var_0 ) )
        var_1 = "vector";
    else if ( _func_02DF( var_0 ) )
        var_1 = "entity";
    else if ( _func_02E0( var_0 ) )
        var_1 = "node";
    else if ( _func_0113( var_0 ) )
        var_1 = "int";
    else if ( _func_010F( var_0 ) )
        var_1 = "float";
    else if ( _func_0120( var_0 ) )
        var_1 = "string";
    else if ( _func_0114( var_0 ) )
        var_1 = "istring";
    else
        var_1 = "unknown";

    return var_1;
}

_id_FFCB( var_0 )
{
    var_1 = _id_6E35( var_0 );

    switch ( var_1 )
    {
        case "array":
            return _id_0B41( var_0 );
        case "vector":
            return "(" + var_0[0] + "," + var_0[1] + "," + var_0[2] + ")";
        case "int":
        case "float":
            return "" + var_0;
        case "string":
            return var_0;
        case "entity":
            return "$e" + var_0 _meth_8130();
        default:
            return "<" + var_1 + ">";
    }
}

_id_0B41( var_0 )
{
    var_1 = "[ ";
    var_2 = 1;

    foreach ( var_5, var_4 in var_0 )
    {
        if ( !var_2 )
            var_1 += ",";
        else
            var_2 = 0;

        var_1 += _id_FFCB( var_4 );
    }

    var_1 += " ]";
    return var_1;
}

_id_527F( var_0 )
{
    _func_02B0( var_0 );
    self notify( "nav_obstacle_destroy_" + var_0 );
}

_id_5281( var_0 )
{
    self endon( "nav_obstacle_destroy_" + var_0 );
    self waittill( "encounter_end" );
    _id_527F( var_0 );
}

_id_5280( var_0, var_1 )
{
    self endon( "nav_obstacle_destroy_" + var_0 );
    self endon( "encounter_end" );
    wait(var_1);
    _id_527F( var_0 );
}

_id_527D( var_0 )
{
    var_0 endon( "death" );
    self waittill( "encounter_end" );
    var_0 delete();
}

_id_4AE3( var_0 )
{
    foreach ( var_2 in level.players )
        var_0 _meth_86A7( var_2 );
}

_id_526A( var_0 )
{
    foreach ( var_2 in level.players )
        var_0 _meth_86A6( var_2 );
}

_id_108BD( var_0, var_1, var_2 )
{
    var_10 = spawnstruct();

    if ( isdefined( var_2 ) )
    {
        var_10 endon( "thread_timed_out" );
        var_10 thread _id_108C1( var_2 );
    }

    var_10.count = var_0.size;

    if ( isdefined( var_1 ) && var_1 < var_10.count )
        var_10.count = var_1;

    scripts\engine\_utility::_id_1BE2( var_0, ::_id_108C0, var_10 );

    while ( var_10.count > 0 )
        var_10 waittill( "waittill_dead guy died" );
}

_id_108BE( var_0, var_1, var_2 )
{
    var_3 = [];

    foreach ( var_5 in var_0 )
    {
        if ( isalive( var_5 ) && !var_5._id_022C )
            var_3[var_3.size] = var_5;
    }

    var_0 = var_3;
    var_7 = spawnstruct();

    if ( isdefined( var_2 ) )
    {
        var_7 endon( "thread_timed_out" );
        var_7 thread _id_108C1( var_2 );
    }

    var_7.count = var_0.size;

    if ( isdefined( var_1 ) && var_1 < var_7.count )
        var_7.count = var_1;

    scripts\engine\_utility::_id_1BE2( var_0, ::_id_108BF, var_7 );

    while ( var_7.count > 0 )
        var_7 waittill( "waittill_dead_guy_dead_or_dying" );
}

_id_108F2( var_0 )
{
    self endon( "damage" );
    self endon( "death" );
    self waittillmatch( "single anim", var_0 );
}

_id_6566( var_0, var_1 )
{
    var_2 = _id_6567( var_0, var_1 );

    if ( var_2.size > 1 )
        return undefined;

    return var_2[0];
}

_id_6567( var_0, var_1 )
{
    var_2 = _func_0073( "all", "all" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( !isalive( var_5 ) )
            continue;

        switch ( var_1 )
        {
            case "targetname":
                if ( isdefined( var_5._id_0481 ) && var_5._id_0481 == var_0 )
                    var_3[var_3.size] = var_5;

                continue;
            case "script_noteworthy":
                if ( isdefined( var_5._id_039B ) && var_5._id_039B == var_0 )
                    var_3[var_3.size] = var_5;

                continue;
            case "animname":
                if ( isdefined( var_5._id_18AF ) && var_5._id_18AF == var_0 )
                    var_3[var_3.size] = var_5;

                continue;
        }
    }

    return var_3;
}

_id_108C0( var_0 )
{
    self waittill( "death" );
    var_0.count--;
    var_0 notify( "waittill_dead guy died" );
}

_id_108BF( var_0 )
{
    scripts\engine\_utility::_id_108C5( "death", "long_death" );
    var_0.count--;
    var_0 notify( "waittill_dead_guy_dead_or_dying" );
}

_id_108C1( var_0 )
{
    wait(var_0);
    self notify( "thread_timed_out" );
}
