
_id_9487()
{
    wait 0.05;
    _func_01E8( "winner_circle_lgt_dvars", 1 );
    level notify( "winner_start" );

    if ( isdefined( level._id_59D6 ) )
    {
        visionsetnaked( "", 0 );
        wait 0.05;
        visionsetnaked( level._id_59D6, 0 );
    }

    level waittill( "winner_end" );
    _func_01E8( "winner_circle_lgt_dvars", 0 );
}

_id_9488()
{
    _func_01E8( "winner_circle_lgt_dvars", 1 );
    level notify( "winner_start" );

    if ( isdefined( level._id_10E5E ) )
    {
        visionsetnaked( "", 0 );
        wait 0.05;
        visionsetnaked( level._id_10E5E, 0 );
    }

    if ( isdefined( level.sunvfx ) )
        scripts\engine\_utility::_id_8D1F( level.sunvfx );

    level waittill( "winner_end" );
    _func_01E8( "winner_circle_lgt_dvars", 0 );
}
