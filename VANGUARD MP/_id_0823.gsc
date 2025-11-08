
init()
{
    var_0 = _func_0097( "turret_mp", "targetname" );

    if ( level.gametype == "br" )
    {
        foreach ( var_2 in var_0 )
            var_2 delete();

        return;
    }

    foreach ( var_2 in var_0 )
        _id_106A( var_2 );
}

_id_106A( var_0 )
{
    var_0 makeunusable();
    var_0 _meth_8357( 1 );
    var_0 setdefaultdroppitch( 0 );
    var_1 = makeweapon( var_0.weaponinfo );
    var_0._id_A91E = var_1;

    if ( isdefined( var_0._id_039B ) )
    {
        var_2 = strtok( var_0._id_039B, "," );

        foreach ( var_4 in var_2 )
        {
            var_5 = strtok( var_4, "|" );

            if ( isdefined( var_5 ) )
            {
                if ( var_5[0] == "arc" )
                {
                    if ( isdefined( var_5[1] ) && var_5[1] != "0" )
                        var_0 _meth_8330( int( var_5[1] ) );

                    if ( isdefined( var_5[2] ) && var_5[2] != "0" )
                        var_0 _meth_8371( int( var_5[2] ) );

                    if ( isdefined( var_5[3] ) && var_5[3] != "0" )
                        var_0 _meth_8394( int( var_5[3] ) );

                    if ( isdefined( var_5[4] ) && var_5[4] != "0" )
                        var_0 _meth_82EF( int( var_5[4] ) );
                }
            }
        }
    }

    var_7 = var_0 _meth_817B( "tag_turret_pitch" );
    var_8 = scripts\mp\_gameobjects::_id_3FF0( var_7, "HINT_BUTTON", "hud_icon_turret", &"KILLSTREAKS_HINTS/SENTRY_USE_GL" );
    var_8 _meth_820B( var_0, "tag_turret_pitch", ( 0, 0, 5 ), ( 0, 0, 0 ) );
    var_0._id_FE90 = var_8;
    var_8 thread _id_F89A( var_0 );
    var_9 = var_0 _meth_817B( "tag_player" );
    var_0._id_8D62 = spawn( "script_model", var_9 );
    var_0._id_8D62 _meth_820B( var_0, "tag_player", ( -60, 0, 20 ), ( 0, 0, 0 ) );
}

_id_F89A( var_0 )
{
    for (;;)
    {
        self waittill( "trigger", var_1 );
        self makeunusable();
        thread _id_5351( var_1 );
        var_1._id_BC6B = var_1 _meth_8126();
        var_1._id_FEF2 = _func_0351( var_0._id_A91E );
        var_1 _id_09C3::_id_0C14( var_1._id_FEF2, undefined, undefined, 1 );

        while ( var_1 _id_09C3::_id_4D41( var_1._id_FEF2, 1 ) == 0 )
            waitframe;

        thread _id_5352( var_1, var_0 );
        self waittill( "end_turret_use" );

        if ( isdefined( var_1 ) )
        {
            var_1 _meth_8291( var_0 );
            var_1 _meth_8400( var_1._id_BC6B );
            var_1 _id_09C3::_id_0D93( var_1._id_FEF2 );
        }

        self makeusable();
    }
}

_id_5352( var_0, var_1 )
{
    while ( var_0 _meth_841E() )
        waitframe;

    for (;;)
    {
        if ( var_0 _meth_841E() )
        {
            self notify( "end_turret_use" );
            break;
        }

        waitframe;
    }
}

_id_5351( var_0 )
{
    var_0 waittill( "death_or_disconnect" );
    self notify( "end_turret_use" );
}
