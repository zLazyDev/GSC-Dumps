
_id_21FD()
{
    level._id_252A["agent"] = ::_id_3F8D;
    level._id_252A["recon_agent"] = ::tryusereconsquadmate;
}

_id_375E()
{
    level._id_06ED["squadmate"] = level._id_06ED["player"];
    level._id_06ED["squadmate"]["think"] = ::_id_3ADC;
    level._id_06ED["squadmate"]["on_killed"] = ::_id_2BFD;
    level._id_06ED["squadmate"]["on_damaged"] = maps\mp\agents\_agents::_id_2BFB;
    level._id_06ED["squadmate"]["gametype_update"] = ::no_gametype_update;
}

no_gametype_update()
{
    return 0;
}

_id_3F8D( var_0, var_1 )
{
    return _id_4177( "agent" );
}

tryusereconsquadmate( var_0, var_1 )
{
    return _id_4177( "reconAgent" );
}

_id_4177( var_0 )
{
    if ( _id_045A::_id_1D65( "squadmate" ) >= 5 )
    {
        self _meth_80CA( &"KILLSTREAKS_AGENT_MAX" );
        return 0;
    }

    if ( _id_045A::_id_1D66( self ) >= 2 )
    {
        self _meth_80CA( &"KILLSTREAKS_AGENT_MAX" );
        return 0;
    }

    var_1 = _id_045A::_id_1D8A();

    if ( !_func_0012( var_1 ) )
        return 0;

    if ( !_id_0454::_id_2430( self ) )
        return 0;

    var_2 = var_1._id_01A8;
    var_3 = _func_0060( self._id_01A8 - var_1._id_01A8 );
    var_4 = maps\mp\agents\_agents::add_humanoid_agent( "squadmate", self._id_0278, undefined, var_2, var_3, self );

    if ( !_func_0012( var_4 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AGENT_MAX" );
        return 0;
    }

    var_4.killstreaktype = var_0;
    var_4 _meth_8359( "veteran" );
    var_4._id_0015 = self._id_0186 + " [squad]";

    if ( var_4.killstreaktype == "reconAgent" && !var_4 _id_0454::_id_23F6() )
    {
        var_4 thread _id_04B5::_id_1E9E( "juggernaut_recon" );
        var_4 thread sendnotify();
    }

    return 1;
}

sendnotify()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "giveLoadout" );
    self notify( "weapon_change", "iw6_riotshieldjugg_mp" );
}

_id_3ADC()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        var_0 = self thread [[ _id_045A::_id_06F7( "gametype_update" ) ]]();

        if ( !var_0 )
        {
            if ( !_id_046A::_id_0BF8( self._id_01AB ) )
                _id_0469::_id_0BEE( self._id_01AB, 350 );
        }

        wait 0.05;
    }
}

_id_2BFD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    self._id_0B48 = self _meth_837C( var_8 );
    thread _id_0470::_id_1301( self._id_0B48, var_6, var_5, var_4, var_0, var_3 );

    if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
    {
        var_1 thread _id_048D::_id_1EAD( "kill", 100, var_4, var_3 );
        var_1 thread _id_04B6::_id_1E8E( "vehicleDestroyed" );
    }

    maps\mp\agents\_agents::_id_31E5();
    _id_045A::_id_1232();
}
