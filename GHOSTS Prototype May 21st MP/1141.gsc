
_id_21FD()
{
    level._id_15B0 = 0;
    game["headicon_allies"] = _id_0495::_id_1E24( "allies" );
    game["headicon_axis"] = _id_0495::_id_1E24( "axis" );
    _func_0103( game["headicon_allies"] );
    _func_0103( game["headicon_axis"] );
    _func_0077( "waypoint_revive" );
    level thread _id_2C54();

    for (;;)
    {
        _id_40D5();
        wait 5;
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
        var_0 thread _id_2C59();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        thread _id_38DA();
    }
}

_id_2C59()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "killed_player" );
        self._id_010A = "";
    }
}

_id_38DA()
{
    if ( level._id_15B0 )
    {
        if ( self._id_01BC["team"] == "allies" )
        {
            self._id_010A = game["headicon_allies"];
            self._id_010B = "allies";
        }
        else
        {
            self._id_010A = game["headicon_axis"];
            self._id_010B = "axis";
        }
    }
}

_id_40D5()
{
    var_0 = _id_0454::_id_1CF4( "scr_drawfriend", level._id_15B0 );

    if ( level._id_15B0 != var_0 )
    {
        level._id_15B0 = var_0;
        _id_40D4();
    }
}

_id_40D4()
{
    var_0 = level._id_2EEE;

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = var_0[var_1];

        if ( _func_0012( var_2._id_01BC["team"] ) && var_2._id_01BC["team"] != "spectator" && var_2._id_0201 == "playing" )
        {
            if ( level._id_15B0 )
            {
                if ( var_2._id_01BC["team"] == "allies" )
                {
                    var_2._id_010A = game["headicon_allies"];
                    var_2._id_010B = "allies";
                }
                else
                {
                    var_2._id_010A = game["headicon_axis"];
                    var_2._id_010B = "axis";
                }

                continue;
            }

            var_0 = level._id_2EEE;

            for ( var_1 = 0; var_1 < var_0.size; var_1++ )
            {
                var_2 = var_0[var_1];

                if ( _func_0012( var_2._id_01BC["team"] ) && var_2._id_01BC["team"] != "spectator" && var_2._id_0201 == "playing" )
                    var_2._id_010A = "";
            }
        }
    }
}
