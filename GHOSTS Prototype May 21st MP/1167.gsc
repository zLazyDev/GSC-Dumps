
_id_21FD()
{
    level._id_211D = _func_001C( "sv_hostname" );

    if ( level._id_211D == "" )
        level._id_211D = "CoDHost";

    _func_0017( "sv_hostname", level._id_211D );
    level._id_07DA = _func_001D( "g_allowvote", 1 );
    _func_0017( "g_allowvote", level._id_07DA );
    _func_0017( "ui_allowvote", level._id_07DA );
    setfriendlyfire( _id_0496::_id_1E43( "team", "fftype" ) );
    _id_0FF2( _func_001C( "g_gametype" ) );

    for (;;)
    {
        _id_4109();
        wait 5;
    }
}

_id_4109()
{
    var_0 = _func_001C( "sv_hostname" );

    if ( level._id_211D != var_0 )
        level._id_211D = var_0;

    var_1 = _func_001D( "g_allowvote", 1 );

    if ( level._id_07DA != var_1 )
    {
        level._id_07DA = var_1;
        _func_0017( "ui_allowvote", level._id_07DA );
    }

    var_2 = _id_0496::_id_1E43( "team", "fftype" );

    if ( level._id_1A35 != var_2 )
        setfriendlyfire( var_2 );
}

_id_0FF2( var_0 )
{
    var_1 = _func_00E0();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];

        if ( var_0 == "dm" )
        {
            if ( _func_0012( var_3._id_343F ) && var_3._id_343F != "1" )
                var_3 _meth_802B();

            continue;
        }

        if ( var_0 == "tdm" )
        {
            if ( _func_0012( var_3._id_3443 ) && var_3._id_3443 != "1" )
                var_3 _meth_802B();

            continue;
        }

        if ( var_0 == "ctf" )
        {
            if ( _func_0012( var_3._id_343E ) && var_3._id_343E != "1" )
                var_3 _meth_802B();

            continue;
        }

        if ( var_0 == "hq" )
        {
            if ( _func_0012( var_3._id_3440 ) && var_3._id_3440 != "1" )
                var_3 _meth_802B();

            continue;
        }

        if ( var_0 == "sd" )
        {
            if ( _func_0012( var_3._id_3442 ) && var_3._id_3442 != "1" )
                var_3 _meth_802B();

            continue;
        }

        if ( var_0 == "koth" )
        {
            if ( _func_0012( var_3._id_3441 ) && var_3._id_3441 != "1" )
                var_3 _meth_802B();
        }
    }
}

setfriendlyfire( var_0 )
{
    level._id_1A35 = var_0;
    _func_0017( "ui_friendlyfire", var_0 );
    _func_0017( "cg_drawFriendlyHUDGrenades", var_0 );
}
