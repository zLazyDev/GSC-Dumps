
_id_21FD()
{
    level._id_24C8 = [];
    level._id_24C8["juggernaut"] = _func_00E3();
    level._id_24C8["juggernaut"]._id_3AAD = "used_juggernaut";
    level._id_24C8["juggernaut_recon"] = _func_00E3();
    level._id_24C8["juggernaut_recon"]._id_3AAD = "used_juggernaut";
    level._id_24C8["juggernaut_maniac"] = _func_00E3();
    level._id_24C8["juggernaut_maniac"]._id_3AAD = "used_juggernaut";
}

_id_1E9E( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    wait 0.05;

    if ( _func_0012( self._id_2679 ) )
        _id_04CA::_id_4065();

    if ( _id_0454::_id_0536( "specialty_explosivebullets" ) )
        _id_0454::_id_057A( "specialty_explosivebullets" );

    self._id_010C = self._id_0163;

    switch ( var_0 )
    {
        case "juggernaut":
            self._id_23F6 = 1;
            self._id_24C5 = 0.65;
            _id_046E::_id_1EA2( self._id_01BC["team"], var_0, 0 );
            self._id_29D3 = 0.65;
            _id_0454::_id_1EA8( "specialty_scavenger", 0 );
            _id_0454::_id_1EA8( "specialty_quickdraw", 0 );
            _id_0454::_id_1EA8( "specialty_detectexplosive", 0 );
            _id_0454::_id_1EA8( "specialty_radarjuggernaut", 0 );
            break;
        case "juggernaut_recon":
            self._id_23FA = 1;
            self._id_24C5 = 0.75;
            _id_046E::_id_1EA2( self._id_01BC["team"], var_0, 0 );
            self._id_29D3 = 0.75;
            _id_0454::_id_1EA8( "specialty_scavenger", 0 );
            _id_0454::_id_1EA8( "specialty_coldblooded", 0 );
            _id_0454::_id_1EA8( "specialty_detectexplosive", 0 );

            if ( !_func_01E9( self ) )
            {
                var_1 = _func_002D( "script_model", self._id_01A8 );
                var_1._id_0278 = self._id_0278;
                var_1 _meth_832C( self );
                self._id_2D72 = var_1;
                thread _id_306F( var_1 );
                _id_0454::_id_1EA8( "specialty_radarjuggernaut", 0 );
            }

            break;
        case "juggernaut_maniac":
            self._id_23F9 = 1;
            self._id_24C5 = 1.15;
            _id_046E::_id_1EA2( self._id_01BC["team"], var_0, 0 );
            _id_0454::_id_1EA8( "specialty_blindeye", 0 );
            _id_0454::_id_1EA8( "specialty_coldblooded", 0 );
            _id_0454::_id_1EA8( "specialty_detectexplosive", 0 );
            _id_0454::_id_1EA8( "specialty_marathon", 0 );
            self._id_29D3 = 1.15;
            break;
    }

    _id_0497::_id_40ED();
    self _meth_80E0();

    if ( !_func_01E9( self ) )
    {
        self _meth_8131( "ui_juggernaut", 1 );
        thread _id_0454::_id_3D8C( level._id_24C8[var_0]._id_3AAD, self );
        thread _id_24C4();
        thread watchdisablejuggernaut();
        thread watchenablejuggernaut();
    }

    if ( self._id_3C28 == "specialist" )
        thread _id_04B6::_id_0F3E();
    else
        thread _id_04B6::_id_40DE( 1 );

    thread _id_24C7();

    if ( _func_0012( self._id_0E24 ) )
    {
        wait 0.05;
        self _meth_8000( self._id_0E24, "J_spine4", 1 );
    }

    level notify( "juggernaut_equipped", self );
    _id_044A::_id_26FD( var_0, self._id_01A8 );
}

_id_24C4()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "jugg_removed" );

    for (;;)
    {
        wait 3.0;
        self _meth_82D3( "juggernaut_breathing_sound" );
    }
}

_id_306F( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "jugg_removed" );
    self endon( "jugdar_removed" );

    for (;;)
    {
        var_0 _meth_8165( self._id_01A8, 0.05 );
        wait 0.05;
    }
}

_id_24C7()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "jugg_removed" );
    thread _id_24C6();
    thread _id_3071();
    _id_0362::_id_435E( "death", "joined_team", "joined_spectators", "lost_juggernaut" );
    self _meth_80E1();
    self._id_23F6 = 0;
    self._id_23F7 = 0;
    self._id_23F8 = 0;
    self._id_23FA = 0;
    self._id_23F9 = 0;

    if ( _func_00F1( self ) )
        self _meth_8131( "ui_juggernaut", 0 );

    self _meth_8161( "specialty_radarjuggernaut", 1 );

    if ( _func_0012( self._id_2D72 ) )
    {
        self notify( "jugdar_removed" );
        level _id_048B::_id_1331( self._id_2D72 );
        self._id_2D72 = undefined;
    }

    self notify( "jugg_removed" );
}

_id_24C6()
{
    self endon( "disconnect" );
    self endon( "jugg_removed" );
    level waittill( "game_ended" );

    if ( _func_00F1( self ) )
        self _meth_8131( "ui_juggernaut", 0 );
}

_id_3071()
{
    self endon( "jugg_removed" );
    level endon( "game_ended" );
    var_0 = self._id_2D72;
    self waittill( "disconnect" );

    if ( _func_0012( var_0 ) )
        level _id_048B::_id_1331( var_0 );
}

_id_36D8()
{
    self _meth_802C( "fullbody_juggernaut_c_mp" );
    self _meth_810C( "viewhands_juggernaut_ally" );
    self _meth_83A1( "cloth" );
}

disablejuggernaut()
{
    if ( _id_0454::_id_23F6() )
    {
        self.juggernaut_disabled = 1;
        self _meth_8131( "ui_juggernaut", 0 );
    }
}

enablejuggernaut()
{
    if ( _id_0454::_id_23F6() )
    {
        self.juggernaut_disabled = undefined;
        self _meth_8131( "ui_juggernaut", 1 );
    }
}

watchdisablejuggernaut()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "jugg_removed" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !_func_0012( self.juggernaut_disabled ) && _id_0454::_id_246D() )
        {
            self waittill( "black_out_done" );
            disablejuggernaut();
        }

        wait 0.05;
    }
}

watchenablejuggernaut()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "jugg_removed" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( _func_0012( self.juggernaut_disabled ) && !_id_0454::_id_246D() )
            enablejuggernaut();

        wait 0.05;
    }
}
