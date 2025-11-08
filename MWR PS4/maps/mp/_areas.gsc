// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

init()
{
    level.softlandingtriggers = getentarray( "trigger_multiple_softlanding", "classname" );
    var_0 = getentarray( "destructible_vehicle", "targetname" );
    var_1 = level.softlandingtriggers;

    for ( var_6 = getnextarraykey( var_1 ); isdefined( var_6 ); var_6 = getfirstarraykey( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];

        if ( var_2.script_type != "car" )
            continue;

        var_3 = var_0;

        for ( var_5 = getnextarraykey( var_3 ); isdefined( var_5 ); var_5 = getfirstarraykey( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( distance( var_2.origin, var_4.origin ) > 64.0 )
                continue;

            var_2.destructible = var_4;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    thread onplayerconnect();
}

onplayerconnect()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0.softlanding = undefined;
        var_0 thread softlandingwaiter();
    }
}

playerentersoftlanding( var_0 )
{
    self.softlanding = var_0;
}

playerleavesoftlanding( var_0 )
{
    self.softlanding = undefined;
}

softlandingwaiter()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "soft_landing", var_0, var_1 );

        if ( !isdefined( var_0.destructible ) )
            continue;
    }
}
