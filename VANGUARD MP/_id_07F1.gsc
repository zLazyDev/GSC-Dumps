
init()
{
    if ( !level.rankedmatch )
        return;

    level._id_9BF7 = spawnstruct();
    level._id_9BF7._id_4362 = 0;
    _id_9616();
    thread _id_10BD4();
    thread _id_10B64();
    level._id_9BF7._id_523F = 1;
}

_id_9616()
{
    var_0 = _func_0229( "mp/gameModeMatchStats.csv", 0, level.gametype );
    var_1 = level._id_9BF7;

    if ( !isdefined( var_0 ) || var_0 < 0 )
    {
        var_1._id_9FF3 = 0;
        return;
    }

    var_1._id_9FF3 = 1;
    var_1._id_9FF2 = [];

    for ( var_2 = 1; var_2 < 7; var_2++ )
    {
        var_3 = tablelookupbyrow( "mp/gameModeMatchStats.csv", var_0, var_2 );

        if ( !isdefined( var_3 ) || var_3 == "" )
            continue;

        var_1._id_9FF2[var_3] = var_2 - 1;
    }
}

_id_10BD4()
{
    for (;;)
    {
        level waittill( "connected", var_0 );

        if ( isai( var_0 ) )
            continue;

        var_0 thread _id_825B();
    }
}

_id_825B()
{
    if ( isdefined( self.pers["matchstats"] ) )
        self._id_9BF7 = self.pers["matchstats"];
    else
    {
        self._id_9BF7 = spawnstruct();
        var_0 = self._id_9BF7;
        self._id_9BF7._id_FF6E = [];
        self._id_9BF7._id_AEE4 = [];
    }
}

_id_10B64()
{
    scripts\mp\_flags::levelflagwait( "game_over" );
    var_0 = level.players;

    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        var_2 _id_10FC7();
        waitframe;
    }

    level._id_9BF7._id_4362 = 1;
}

_id_10FC7()
{
    var_0 = self._id_9BF7;

    if ( !isdefined( var_0 ) )
        return;

    foreach ( var_4, var_2 in var_0._id_FF6E )
    {
        var_3 = var_0._id_AEE4[var_4];

        switch ( var_3.size )
        {
            case 1:
                self setplayerdata( level.progressiongroup, "matchStats", var_3[0], var_2 );
                continue;
            case 2:
                self setplayerdata( level.progressiongroup, "matchStats", var_3[0], var_3[1], var_2 );
                continue;
            case 3:
                self setplayerdata( level.progressiongroup, "matchStats", var_3[0], var_3[1], var_3[2], var_2 );
                continue;
            case 4:
                self setplayerdata( level.progressiongroup, "matchStats", var_3[0], var_3[1], var_3[2], var_3[3], var_2 );
                continue;
            case 5:
                self setplayerdata( level.progressiongroup, "matchStats", var_3[0], var_3[1], var_3[2], var_3[3], var_3[4], var_2 );
                continue;
        }
    }
}

_id_6B37( var_0 )
{
    var_1 = "";

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( isdefined( var_0[var_2] ) )
            var_1 += ( var_0[var_2] + "." );
    }

    return var_1;
}

_id_D5F5( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_id_1A5B() )
        return;

    var_6 = [ var_1 ];

    if ( isdefined( var_2 ) )
        var_6[var_6.size] = var_2;

    if ( isdefined( var_3 ) )
        var_6[var_6.size] = var_3;

    if ( isdefined( var_4 ) )
        var_6[var_6.size] = var_4;

    if ( isdefined( var_5 ) )
        var_6[var_6.size] = var_5;

    var_7 = _id_6B37( var_6 );
    self._id_9BF7._id_FF6E[var_7] = var_0;
    self._id_9BF7._id_AEE4[var_7] = var_6;
}

_id_1164( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_id_1A5B() )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 1;

    var_6 = [ var_1 ];

    if ( isdefined( var_2 ) )
        var_6[var_6.size] = var_2;

    if ( isdefined( var_3 ) )
        var_6[var_6.size] = var_3;

    if ( isdefined( var_4 ) )
        var_6[var_6.size] = var_4;

    if ( isdefined( var_5 ) )
        var_6[var_6.size] = var_5;

    var_7 = _id_6B37( var_6 );

    if ( !isdefined( self._id_9BF7._id_AEE4[var_7] ) )
    {
        self._id_9BF7._id_FF6E[var_7] = var_0;
        self._id_9BF7._id_AEE4[var_7] = var_6;
    }
    else
        self._id_9BF7._id_FF6E[var_7] += var_0;
}

_id_6B36( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_id_1A5B() )
        return undefined;

    var_5 = [ var_0, var_1, var_2, var_3, var_4 ];
    var_6 = _id_6B37( var_5 );

    if ( !isdefined( self._id_9BF7._id_FF6E[var_6] ) )
        return 0;

    return self._id_9BF7._id_FF6E[var_6];
}

_id_6B65( var_0 )
{
    var_1 = level._id_9BF7;

    if ( !isdefined( var_1._id_9FF3 ) )
        return undefined;

    return var_1._id_9FF2[var_0];
}

_id_D573( var_0, var_1 )
{
    if ( !_id_1A5B() )
        return;

    var_2 = _id_6B65( var_0 );

    if ( !isdefined( var_2 ) )
        return;

    _id_D5F5( var_1, "modeStats", var_2 );
}

_id_115C( var_0, var_1 )
{
    if ( !_id_1A5B() )
        return;

    var_2 = _id_6B65( var_0 );

    if ( !isdefined( var_2 ) )
        return;

    _id_1164( var_1, "modeStats", var_2 );
}

_id_6A60( var_0 )
{
    if ( !_id_1A5B() )
        return;

    var_1 = _id_6B65( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    return _id_6B36( "modeStats", var_1 );
}

_id_1A5B()
{
    return isdefined( level._id_9BF7 ) && istrue( level._id_9BF7._id_523F );
}
