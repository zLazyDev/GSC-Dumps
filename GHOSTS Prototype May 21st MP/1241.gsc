
_id_275E()
{
    self._id_0B2C = 0;
    self._id_2CDA = 20736;
    self._id_2862 = 16384;
    self._id_09AB = 25 + self._id_01D6;
    self._id_09AD = 202500;
    self._id_43D0 = 302500;
    self._id_43D1 = 96.0;
    self._id_2CD7 = 2250000;
    self._id_14EC = 2250000;
    self._id_24EA = 1000000;
    self._id_2F91 = 76;
    self._id_28EF = 50;
    self._id_19DB = 0;
    self._id_0119 = 1;
    self _meth_8383( 24 );
    thread _id_3DCA();
    thread _id_442D();
    thread watchownerdeath();
    thread watchownerteamchange();
}

_id_21FD()
{
    self._id_088B = _func_00E3();
    self._id_088B._id_2C22 = [];
    self._id_088B._id_2C22["idle"] = _id_04D6::_id_275E;
    self._id_088B._id_2C22["move"] = _id_04D8::_id_275E;
    self._id_088B._id_2C22["traverse"] = _id_04DA::_id_275E;
    self._id_088B._id_2C22["melee"] = _id_04D7::_id_275E;
    self._id_088B._id_2C30 = [];
    self._id_088B._id_2C30["idle"] = _id_04D6::_id_16D8;
    self._id_088B._id_2C30["move"] = _id_04D8::_id_16D8;
    self._id_088B._id_2C30["melee"] = _id_04D7::_id_16D8;
    self._id_43F7 = ::_id_43F6;
    self._id_01D6 = 15;
    self._id_010D = 40;
}

_id_2C23( var_0, var_1 )
{
    self notify( "killanimscript" );

    if ( !_func_0012( self._id_088B._id_2C22[var_1] ) )
        return;

    if ( var_0 == var_1 && var_1 != "traverse" )
        return;

    if ( _func_0012( self._id_088B._id_2C30[var_0] ) )
        self [[ self._id_088B._id_2C30[var_0] ]]();

    self._id_0764 = var_1;
    self [[ self._id_088B._id_2C22[var_1] ]]();
}

_id_3DCA()
{
    self endon( "death" );
    level endon( "game_ended" );

    if ( _func_0012( self._id_01AB ) )
    {
        self endon( "owner_disconnect" );
        thread _id_1386( self._id_01AB );
    }

    self._id_0764 = "idle";
    self._id_09AF = "idle";
    self thread [[ self._id_43F7 ]]();

    for (;;)
    {
        if ( self._id_0764 != "melee" && _id_30EE() )
            _id_1763( "melee" );

        switch ( self._id_0764 )
        {
            case "idle":
                _id_40DB();
                break;
            case "move":
                _id_40EA();
                break;
            case "melee":
                _id_40E7();
                break;
        }

        wait 0.05;
    }
}

_id_1763( var_0 )
{
    _id_17EE( self._id_0764 );
    self._id_0764 = var_0;

    switch ( var_0 )
    {
        case "melee":
            self _meth_838B( self._id_1192 );
            break;
        default:
            break;
    }
}

_id_17EE( var_0 )
{
    switch ( var_0 )
    {
        case "move":
            self._id_2CD9 = undefined;
            break;
        default:
            break;
    }
}

_id_40DB()
{
    _id_40EE();
}

_id_40EA()
{
    _id_40EE();
}

_id_40E7()
{

}

_id_40EE()
{
    if ( self._id_0B2C )
        return;

    if ( _id_43CB() )
    {
        self _meth_837F( _id_1C4F( self._id_1192 ) );
        self._id_0185 = "sprint";
        self.barrivalsenabled = 0;
    }
    else if ( _id_43CA() )
    {
        self _meth_837F( _id_1C4F( self._id_00B2 ) );
        self._id_1192 = self._id_00B2;
        self._id_0185 = "sprint";
        self.barrivalsenabled = 0;
    }
    else if ( _func_0012( self._id_01AB ) )
    {
        self._id_0185 = "run";
        var_0 = self _meth_83A7();

        if ( !_func_0012( var_0 ) )
            var_0 = self._id_01A8;

        self._id_1192 = undefined;
        var_1 = self._id_01AB _meth_806A();

        if ( !_func_0012( self._id_01AB._id_2FB9 ) && _func_0012( self._id_01AB ) )
            self._id_01AB._id_2FB9 = var_1;

        var_2 = !_func_0012( self._id_2CD9 ) || _func_020C( self._id_2CD9, self._id_01AB._id_01A8 ) > 100;

        if ( var_2 )
            self._id_2CD9 = self._id_01AB._id_01A8;

        var_3 = _func_020C( var_0, self._id_01AB._id_01A8 );

        if ( var_3 > self._id_2CDA && var_2 || self._id_01AB._id_2FB9 != var_1 )
        {
            self _meth_837F( _id_18DE() );
            self._id_01AB._id_2FB9 = var_1;
        }

        self.barrivalsenabled = 1;
    }
    else
    {
        self._id_1192 = undefined;
        self.barrivalsenabled = 1;
        self._id_0185 = "run";
    }
}

_id_30EE()
{
    if ( !_func_0012( self._id_1192 ) )
        return 0;

    if ( _func_0057( self._id_01A8, self._id_1192._id_01A8 ) > self._id_2862 )
        return 0;

    if ( _func_0047( self._id_01A8[2] - self._id_1192._id_01A8[2] ) > 48 )
        return 0;

    return 1;
}

_id_43CB()
{
    if ( !_func_0012( self._id_1192 ) || !_func_0012( self._id_00B2 ) )
        return 0;

    if ( self._id_1192 != self._id_00B2 )
        return 0;

    if ( _func_0057( self._id_01A8, self._id_1192._id_01A8 ) > self._id_43D0 )
        return 0;

    if ( _func_0012( self._id_01AB ) )
    {
        if ( !_func_0012( self._id_00D0 ) || self._id_1192 != self._id_00D0 )
        {
            if ( _func_0057( self._id_01AB._id_01A8, self._id_1192._id_01A8 ) > self._id_24EA )
                return 0;
        }
    }

    return 1;
}

_id_43CA()
{
    if ( !_func_0012( self._id_00B2 ) )
        return 0;

    if ( self._id_19DB )
        return 1;

    if ( _func_0047( self._id_01A8[2] - self._id_00B2._id_01A8[2] ) > self._id_43D1 )
        return 0;

    if ( _func_0057( self._id_01A8, self._id_00B2._id_01A8 ) > self._id_09AD )
        return 0;

    if ( _func_0012( self._id_01AB ) )
    {
        if ( !_func_0012( self._id_00D0 ) || self._id_00B2 != self._id_00D0 )
        {
            if ( _func_0057( self._id_01AB._id_01A8, self._id_00B2._id_01A8 ) > self._id_24EA )
                return 0;
        }
    }

    return 1;
}

_id_43CC()
{
    if ( !_func_0012( self._id_00B2 ) )
        return 0;

    if ( _func_0047( self._id_01A8[2] - self._id_00B2._id_01A8[2] ) <= self._id_43D1 )
    {
        var_0 = _func_0057( self._id_01A8, self._id_00B2._id_01A8 );

        if ( var_0 < self._id_43D0 && var_0 > self._id_09AD )
            return 1;
    }

    return 0;
}

_id_1C4F( var_0 )
{
    var_1 = var_0._id_01A8 - self._id_01A8;
    var_1 = _func_005F( var_1 );
    var_2 = var_0._id_01A8 - var_1 * self._id_09AB;

    if ( !maps\mp\agents\_scriptedagents::_id_0DE8( var_0._id_01A8, var_2 ) )
        return var_0._id_01A8;

    return var_2;
}

_id_114C( var_0, var_1 )
{
    return var_0[0] * var_1[1] - var_1[0] * var_0[1];
}

_id_18DE()
{
    var_0 = _func_005F( self._id_01AB._id_01A8 - self._id_01A8 );
    var_1 = _func_0066( self._id_01AB._id_002F );
    var_1 = ( var_1[0], var_1[1], 0 );
    var_1 = _func_005F( var_1 );
    var_2 = _id_114C( var_0, var_1 );
    var_3 = _func_015A( self._id_01AB._id_01A8 );

    if ( !_func_0012( var_3 ) )
        return self._id_01A8;

    var_4 = _func_01FD( var_3 );
    var_5 = 10;
    var_6 = 20;
    var_7 = 0;
    var_8 = 0;
    var_4[var_4.size] = var_3;
    var_9 = var_4;

    for ( var_19 = _func_00B7( var_9 ); _func_0012( var_19 ); var_19 = _func_00B8( var_9, var_19 ) )
    {
        var_10 = var_9[var_19];
        var_11 = 0;
        var_12 = var_10._id_01A8 - self._id_01AB._id_01A8;
        var_13 = _func_0058( var_12 );

        if ( var_13 >= self._id_2F91 )
            var_11 += var_5;
        else if ( var_13 < self._id_28EF )
        {
            var_14 = 1 - ( self._id_28EF - var_13 ) / self._id_28EF;
            var_11 += var_5 * var_14 * var_14;
        }
        else
            var_11 += var_5 * var_13 / self._id_2F91;

        var_12 /= var_13;
        var_15 = _func_005D( var_1, var_12 );
        var_16 = self._id_01AB _meth_806A();
        var_17 = 0;

        switch ( var_16 )
        {
            case "stand":
                if ( var_15 < _func_0040( 35 ) && var_15 > _func_0040( 45 ) )
                    var_17 = 1;

                break;
            case "crouch":
                if ( var_15 < _func_0040( 75 ) && var_15 > _func_0040( 90 ) )
                    var_17 = 1;

                break;
            case "prone":
                if ( var_15 < _func_0040( 125 ) && var_15 > _func_0040( 135 ) )
                    var_17 = 1;

                break;
        }

        if ( var_17 )
        {
            var_18 = _id_114C( var_12, var_1 );

            if ( var_18 * var_2 > 0 )
                var_11 += var_6;
            else
                var_11 += var_6 * 0.75;
        }

        if ( var_11 > var_7 )
        {
            var_7 = var_11;
            var_8 = var_10;
        }
    }

    __asm_var_clear( 8 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_8 ) )
        return self._id_01A8;

    var_20 = var_8._id_01A8 - self._id_01AB._id_01A8;
    var_21 = _func_0058( var_20 );

    if ( var_21 > self._id_2F91 )
    {
        var_22 = var_3._id_01A8 - self._id_01AB._id_01A8;

        if ( _func_005D( var_22, var_20 / var_21 ) < 0 )
            var_23 = var_8._id_01A8;
        else
        {
            var_24 = _func_005F( var_8._id_01A8 - var_3._id_01A8 );
            var_23 = var_3._id_01A8 + var_24 * self._id_2F91;
        }
    }
    else
        var_23 = var_8._id_01A8;

    var_23 = maps\mp\agents\_scriptedagents::_id_1613( var_23 );

    if ( !_func_0012( var_23 ) )
        return self._id_01A8;

    return var_23;
}

_id_1386( var_0 )
{
    self endon( "death" );
    var_0 _id_0362::_id_435E( "disconnect", "joined_team" );
    self notify( "killanimscript" );

    if ( _func_0012( self._id_088B._id_2C30[self._id_0764] ) )
        self [[ self._id_088B._id_2C30[self._id_0764] ]]();

    self notify( "owner_disconnect" );
    self _meth_80C7();
}

_id_43F6()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( self._id_0764 == "melee" )
        {
            if ( self._id_09AF != "melee" )
                self._id_09AF = "melee";
        }
        else if ( _id_43CA() )
        {
            if ( self._id_09AF != "attacking" )
            {
                self._id_09AF = "attacking";
                thread _id_2DE6( "attacking" );
            }
        }
        else if ( !_id_43CA() )
        {
            if ( self._id_09AF != "warning" )
            {
                if ( _id_43CC() )
                {
                    self._id_09AF = "warning";
                    thread _id_2F17( "warning" );
                }
                else
                    self._id_09AF = self._id_0764;
            }
            else if ( !_id_43CC() )
                self._id_09AF = self._id_0764;
        }

        wait 0.05;
    }
}

_id_2DE6( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );

    if ( !_func_0012( self.barking_sound ) )
    {
        self _meth_82D3( "anml_dog_bark" );
        self.barking_sound = 1;
        thread watchbarking();
    }
}

watchbarking()
{
    self endon( "death" );
    level endon( "game_ended" );
    wait( _func_003D( 5, 10 ) );
    self.barking_sound = undefined;
}

_id_2F17( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );

    while ( self._id_09AF == var_0 )
    {
        self _meth_82D3( "anml_dog_growl" );
        wait( _func_003D( 3, 6 ) );
    }
}

_id_442D()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !_func_0012( self._id_01AB ) )
            return;

        self._id_01AB waittill( "damage", var_0, var_1 );

        if ( _func_00F1( var_1 ) )
        {
            if ( _func_0057( self._id_01AB._id_01A8, self._id_01A8 ) > self._id_2CD7 )
                continue;

            if ( self._id_09AF == "attacking" )
                continue;

            if ( _func_0057( self._id_01AB._id_01A8, var_1._id_01A8 ) <= self._id_2CD7 )
            {
                self._id_00D0 = var_1;
                self._id_19DB = 1;
                thread _id_440A();
            }
        }
    }
}

watchownerdeath()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !_func_0012( self._id_01AB ) )
            return;

        self._id_01AB waittill( "death" );

        switch ( level._id_1AD1 )
        {
            case "sd":
                killdog();
                break;
            case "sr":
                var_0 = level _id_0362::_id_4364( "sr_player_eliminated", "sr_player_respawned" );

                if ( _func_0012( var_0 ) && var_0 == "sr_player_eliminated" )
                    killdog();

                break;
        }
    }
}

watchownerteamchange()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !_func_0012( self._id_01AB ) )
            return;

        var_0 = self._id_01AB _id_0362::waittill_any_return_no_endon_death( "joined_team", "joined_spectators" );

        if ( _func_0012( var_0 ) && ( var_0 == "joined_team" || var_0 == "joined_spectators" ) )
            killdog();
    }
}

killdog()
{
    self thread [[ level._id_06ED[self._id_06F5]["on_damaged"] ]]( level, undefined, self._id_010C + 1, 0, "MOD_CRUSH", "none", ( 0, 0, 0 ), ( 0, 0, 0 ), "none", 0 );
}

_id_440A()
{
    self notify( "watchFavoriteEnemyDeath" );
    self endon( "watchFavoriteEnemyDeath" );
    self endon( "death" );
    self._id_00D0 _id_0362::_id_4365( 5.0, "death", "disconnect" );
    self._id_00D0 = undefined;
    self._id_19DB = 0;
}
