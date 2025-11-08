
init()
{
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "flamethrower", ::_id_F77F );
}

_id_F77F( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( isdefined( level._id_8DEB ) )
    {
        if ( !level [[ level._id_8DEB ]]( var_0 ) )
            return 0;
    }

    if ( isdefined( level._id_8DC6 ) )
    {
        if ( !level [[ level._id_8DC6 ]]( var_0 ) )
            return 0;
    }

    if ( !scripts\mp\utility\_player::_id_89ED( self ) )
        return 0;

    return 1;
}

_id_EC3B()
{

}
