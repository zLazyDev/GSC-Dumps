
_id_21FD()
{

}

_id_40C6( var_0 )
{
    if ( !_func_00F1( self ) )
        return;

    switch ( var_0 )
    {
        case "scavenger":
            self _meth_812A( "scavenger_pack_pickup" );

            if ( !level._id_1FB0 )
                self _meth_8039( _func_0162( var_0 ) );

            break;
        case "hitmotionsensor":
        case "hitmorehealth":
        case "hitjuggernaut":
        case "hitlightarmor":
        case "hitblastshield":
            self _meth_812A( "MP_hit_alert" );
            self _meth_8039( _func_0162( var_0 ) );
            break;
        case "none":
            break;
        default:
            self _meth_812A( "MP_hit_alert" );
            self _meth_8039( _func_0162( "standard" ) );
            break;
    }
}
