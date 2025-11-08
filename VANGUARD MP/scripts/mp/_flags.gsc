
_id_819E()
{
    if ( !isdefined( game["flags"] ) )
        game["flags"] = [];
}

_id_60C0( var_0, var_1 )
{
    game["flags"][var_0] = var_1;
}

gameflag( var_0 )
{
    return game["flags"][var_0];
}

_id_60C1( var_0 )
{
    game["flags"][var_0] = 1;
    level notify( var_0 );
}

_id_60BF( var_0 )
{
    game["flags"][var_0] = 0;
}

_id_60C2( var_0 )
{
    while ( !gameflag( var_0 ) )
        level waittill( var_0 );
}

_id_820E()
{
    if ( !isdefined( level.levelflags ) )
        level.levelflags = [];
}

_id_9353( var_0, var_1 )
{
    level.levelflags[var_0] = var_1;
}

levelflag( var_0 )
{
    return level.levelflags[var_0];
}

levelflagset( var_0 )
{
    level.levelflags[var_0] = 1;
    level notify( var_0 );
}

levelflagclear( var_0 )
{
    level.levelflags[var_0] = 0;
    level notify( var_0 );
}

levelflagwait( var_0 )
{
    while ( !levelflag( var_0 ) )
        level waittill( var_0 );
}

levelflagwaitopen( var_0 )
{
    while ( levelflag( var_0 ) )
        level waittill( var_0 );
}
