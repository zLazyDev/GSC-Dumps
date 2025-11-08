
_id_7819()
{
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "radar_drone_recon", scripts\cp_mp\killstreaks\_helper_drone::_id_F789 );
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "radar_drone_escort", scripts\cp_mp\killstreaks\_helper_drone::_id_F789 );
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "radar_drone_overwatch", _id_09B7::_id_F78C );
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "scrambler_drone_escort", scripts\cp_mp\killstreaks\_helper_drone::_id_F789 );
    scripts\mp\killstreaks\_killstreaks::registerkillstreak( "scrambler_drone_guard", scripts\cp_mp\killstreaks\_helper_drone::_id_F789 );
    var_0 = _func_007A( level._id_786E );

    foreach ( var_2 in var_0 )
    {
        var_3 = level._id_786E[var_2]._id_79C0;

        if ( isdefined( var_3 ) )
        {
            _id_0AAF::_id_D42B( var_2, var_3 );
            _id_0AAF::_id_D447( "emp_grenade_mp", var_3, var_2 );
        }
    }

    _id_0A97::_id_C28A( ::_id_7851 );
}

_id_7851( var_0 )
{

}
