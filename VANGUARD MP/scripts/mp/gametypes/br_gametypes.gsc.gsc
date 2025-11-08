
init()
{
    level._id_2BB5 = spawnstruct();
    level._id_2BB5._id_6035 = [];
    level._id_2BB5._id_4A9B = [];
    level._id_2BB5._id_5246 = [];
    level._id_2BB5._id_4350 = [];
    level._id_2BB5._id_02DA = getdvar( "#x3f59526763711edc4", "" );

    if ( level._id_2BB5._id_02DA == "none" )
        level._id_2BB5._id_02DA = "";

    switch ( level._id_2BB5._id_02DA )
    {
        case "extract":
            scripts\mp\gametypes\br_gametype_extraction.gsc::init();
            break;
        case "evac":
            scripts\mp\gametypes\br_gametype_evac.gsc::init();
            break;
        case "dmz":
            scripts\mp\gametypes\br_gametype_dmz.gsc::init();
            break;
        case "sandbox":
            scripts\mp\gametypes\br_gametype_sandbox.gsc::init();
            break;
        case "":
            break;
        default:
            break;
    }
}

_id_C243( var_0, var_1 )
{
    level._id_2BB5._id_6035[var_0] = var_1;
}

_id_CA24( var_0, var_1, var_2 )
{
    if ( isdefined( level._id_2BB5._id_6035[var_0] ) )
    {
        if ( isdefined( var_2 ) )
            return [[ level._id_2BB5._id_6035[var_0] ]]( var_1, var_2 );
        else
            return [[ level._id_2BB5._id_6035[var_0] ]]( var_1 );
    }
}

_id_8792( var_0 )
{
    return isdefined( level._id_2BB5._id_6035[var_0] );
}

_id_4AB8( var_0 )
{
    level._id_2BB5._id_4A9B[var_0] = 1;
}

_id_8853( var_0 )
{
    return istrue( level._id_2BB5._id_4A9B[var_0] );
}

_id_5254( var_0 )
{
    level._id_2BB5._id_5246[var_0] = 1;
}

_id_8854( var_0 )
{
    return istrue( level._id_2BB5._id_5246[var_0] );
}

_id_C242( var_0, var_1 )
{
    level._id_2BB5._id_4350[var_0] = var_1;
}

_id_692C( var_0 )
{
    return level._id_2BB5._id_4350[var_0];
}
