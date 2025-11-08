
_id_0BDB()
{

}

_id_0BD7()
{
    level._id_0C7E = [];
    level thread _id_0BD4();
}

_id_0BD4()
{
    self notify( "bot_connect_monitor" );
    self endon( "bot_connect_monitor" );
    level._id_0C7D = [];

    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_7 = _func_00B7( var_0 ); _func_0012( var_7 ); var_7 = _func_00B8( var_0, var_7 ) )
        {
            var_1 = var_0[var_7];

            if ( !_func_01E8( var_1 ) && !_func_0012( var_1._id_2FF8 ) )
            {
                if ( _func_0012( var_1._id_0278 ) && ( var_1._id_0278 == "allies" || var_1._id_0278 == "axis" ) )
                {
                    var_1._id_2FF8 = 1;
                    level._id_0C7D[var_1._id_0278] = var_1;
                    level._id_0C7E[var_1._id_0278] = 0;
                    var_2 = _id_046A::_id_0BE6();

                    if ( level._id_0C7D.size == 2 )
                        maps\mp\bots\_bots::_id_15FB( var_2 - 1, var_1._id_0278 );

                    maps\mp\bots\_bots::_id_39E6( var_2 - 1, var_1._id_0278, ::_id_0BDC );

                    if ( level._id_0C7D.size == 1 )
                    {
                        var_3 = 0;
                        var_4 = level._id_2EEE;

                        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
                        {
                            var_5 = var_4[var_6];

                            if ( _func_0012( var_5 ) && !_func_01E8( var_5 ) )
                                var_3++;
                        }

                        __asm_var_clear( 2 )
                        __asm_var_clear( 0 )

                        if ( var_3 == 1 )
                            maps\mp\bots\_bots::_id_39E6( var_2 - 1, _id_0362::_id_1B55( var_1._id_0278 ) );
                    }
                }
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.25;
    }
}

_id_0BDC()
{
    self._id_2CCD = ::_id_0BDA;
    self._id_1913 = level._id_0C7D[self._id_0C59];
    thread _id_0BD9();
}

_id_0BDA()
{
    self._id_0EF2 = ::_id_0BD8;
    return "callback";
}

_id_0BD8()
{
    if ( _func_0012( self._id_0C75 ) )
        return self._id_0C75;

    self._id_0EF1 = level._id_0C7E[self._id_0278];
    level._id_0C7E[self._id_0278] += 1;

    if ( self._id_0EF1 == 5 )
        self._id_0EF1 = 0;

    var_0["loadoutPrimary"] = self._id_1913 _id_0BCE( self._id_0EF1, 0 );
    var_0["loadoutPrimaryAttachment"] = self._id_1913 _id_0BCF( self._id_0EF1, 0 );
    var_0["loadoutPrimaryAttachment2"] = self._id_1913 _id_0BD0( self._id_0EF1, 0 );
    var_0["loadoutPrimaryBuff"] = self._id_1913 _id_0BD1( self._id_0EF1, 0 );
    var_0["loadoutPrimaryCamo"] = self._id_1913 _id_0BD2( self._id_0EF1, 0 );
    var_0["loadoutPrimaryReticle"] = self._id_1913 _id_0BD3( self._id_0EF1, 0 );
    var_0["loadoutSecondary"] = self._id_1913 _id_0BCE( self._id_0EF1, 1 );
    var_0["loadoutSecondaryAttachment"] = self._id_1913 _id_0BCF( self._id_0EF1, 1 );
    var_0["loadoutSecondaryAttachment2"] = self._id_1913 _id_0BD0( self._id_0EF1, 1 );
    var_0["loadoutSecondaryBuff"] = self._id_1913 _id_0BD1( self._id_0EF1, 1 );
    var_0["loadoutSecondaryCamo"] = self._id_1913 _id_0BD2( self._id_0EF1, 1 );
    var_0["loadoutSecondaryReticle"] = self._id_1913 _id_0BD3( self._id_0EF1, 1 );
    var_0["loadoutEquipment"] = self._id_1913 _id_0BCB( self._id_0EF1 );
    var_0["loadoutOffhand"] = self._id_1913 _id_0BCC( self._id_0EF1 );
    var_0["loadoutPerk1"] = self._id_1913 _id_0BCA( self._id_0EF1, 2 );
    var_0["loadoutPerk2"] = self._id_1913 _id_0BCA( self._id_0EF1, 3 );
    var_0["loadoutPerk3"] = self._id_1913 _id_0BCA( self._id_0EF1, 4 );
    var_0["loadoutStreakType"] = self._id_1913 _id_0BCA( self._id_0EF1, 5 );

    if ( var_0["loadoutStreakType"] != "specialty_null" )
    {
        var_1 = _func_006E( var_0["loadoutStreakType"], 11 ) + "Streaks";
        var_0["loadoutStreak1"] = self._id_1913 _id_0BCD( self._id_0EF1, var_1, 0 );

        if ( var_0["loadoutStreak1"] == "none" )
            var_0["loadoutStreak1"] = undefined;

        var_0["loadoutStreak2"] = self._id_1913 _id_0BCD( self._id_0EF1, var_1, 1 );

        if ( var_0["loadoutStreak2"] == "none" )
            var_0["loadoutStreak2"] = undefined;

        var_0["loadoutStreak3"] = self._id_1913 _id_0BCD( self._id_0EF1, var_1, 2 );

        if ( var_0["loadoutStreak3"] == "none" )
            var_0["loadoutStreak3"] = undefined;
    }

    self._id_0C75 = var_0;
    return var_0;
}

_id_0BCE( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "weapon" );
}

_id_0BCF( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "attachment", 0 );
}

_id_0BD0( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "attachment", 1 );
}

_id_0BD1( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "buff" );
}

_id_0BD2( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "camo" );
}

_id_0BD3( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "reticle" );
}

_id_0BCB( var_0 )
{
    return self _meth_80BC( var_0, "perks", 0 );
}

_id_0BCC( var_0 )
{
    return self _meth_80BC( var_0, "perks", 1 );
}

_id_0BCA( var_0, var_1 )
{
    return self _meth_80BC( var_0, "perks", var_1 );
}

_id_0BCD( var_0, var_1, var_2 )
{
    return self _meth_80BC( var_0, var_1, var_2 );
}

_id_0BC7()
{
    var_0 = 250;
    var_1 = var_0 * var_0;

    if ( !_id_046A::_id_0BF8( self._id_01AB ) )
        _id_0469::_id_0BEE( self._id_01AB, var_0 );

    if ( _func_0057( self._id_01A8, self._id_01AB._id_01A8 ) > var_1 )
        self _meth_8340( "force_sprint", 1 );
    else if ( self._id_01AB _meth_839E() )
        self _meth_8340( "force_sprint", 1 );
    else
        self _meth_8340( "force_sprint", 0 );
}

_id_0BC6()
{
    self endon( "buddy_cancel" );
    self endon( "disconnect" );
    self notify( "buddy_search_start" );
    self endon( "buddy_search_start" );

    for (;;)
    {
        if ( _func_00E5( self ) && !_func_0012( self._id_0BD5 ) )
        {
            if ( _func_0012( self._id_01AB ) )
            {
                if ( self._id_0201 == "playing" )
                {
                    if ( !self._id_01AB._id_0FE6 )
                    {
                        self._id_01AB._id_0BD5 = undefined;
                        self._id_01AB = undefined;
                    }
                    else if ( _func_0012( level._id_1913[self._id_0278] ) )
                    {
                        if ( _func_0012( level._id_1913[self._id_0278]._id_0FD5 ) && level._id_1913[self._id_0278]._id_0FD5 == self )
                        {
                            self._id_01AB._id_0BD5 = undefined;
                            self._id_01AB._id_01AB = level._id_1913[self._id_0278];
                            self._id_01AB._id_2D70 = ::_id_0BC7;
                            self._id_01AB = undefined;
                        }
                        else if ( _func_0012( level._id_1913[self._id_0278]._id_0FD5 ) && level._id_1913[self._id_0278]._id_0FD5 == self._id_01AB )
                        {
                            self._id_01AB._id_0BD5 = undefined;
                            self._id_01AB = level._id_1913[self._id_0278];
                            self._id_01AB._id_0BD5 = self;
                        }
                        else if ( self._id_01AB == level._id_1913[self._id_0278] && !_func_0012( self._id_01AB._id_0FD5 ) )
                        {
                            self._id_01AB._id_0BD5 = undefined;

                            if ( _func_0012( self._id_01AB._id_255F ) )
                            {
                                self._id_01AB = self._id_01AB._id_255F;
                                self._id_01AB._id_0BD5 = self;
                            }
                            else
                                self._id_01AB = undefined;
                        }
                    }
                }
                else if ( _func_0012( level._id_1913[self._id_0278] ) )
                {
                    if ( _func_0012( level._id_1913[self._id_0278]._id_0FD5 ) && level._id_1913[self._id_0278]._id_0FD5 == self )
                    {
                        self._id_01AB._id_0BD5 = undefined;
                        self._id_01AB._id_01AB = level._id_1913[self._id_0278];
                        self._id_01AB._id_2D70 = ::_id_0BC7;
                        self._id_01AB = undefined;
                    }
                }
            }

            if ( self._id_0201 == "playing" )
            {
                if ( !_func_0012( self._id_01AB ) )
                {
                    var_0 = [];
                    var_1 = level._id_2EEE;

                    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
                    {
                        var_2 = var_1[var_3];

                        if ( var_2 != self && var_2._id_0278 == self._id_0278 )
                        {
                            if ( _func_00E5( var_2 ) && var_2._id_0201 == "playing" && !_func_0012( var_2._id_0BD5 ) && !_func_0012( var_2._id_01AB ) )
                                var_0[var_0.size] = var_2;
                        }
                    }

                    __asm_var_clear( 2 )
                    __asm_var_clear( 0 )

                    if ( var_0.size > 0 )
                    {
                        var_4 = _id_0362::_id_1C7A( self._id_01A8, var_0 );

                        if ( _func_0012( var_4 ) )
                        {
                            self._id_01AB = var_4;
                            self._id_01AB._id_0BD5 = self;
                        }
                    }
                }
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_2D70 = ::_id_0BC7;
            else
                _id_0467::_id_0B86();
        }

        wait 0.5;
    }
}

_id_191F( var_0 )
{
    var_1 = [];
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0278 == var_0 )
        {
            if ( var_3._id_0FE6 && _func_00E5( var_3 ) && var_3._id_0201 == "playing" )
            {
                if ( !_func_01E8( var_3 ) )
                {
                    level._id_1917[var_0] = var_3;
                    return 1;
                }
                else
                    var_1[var_1.size] = var_3;
            }
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_func_0012( level._id_1917[var_0] ) )
    {
        if ( var_1.size > 0 )
        {
            if ( var_1.size == 1 )
                level._id_1917[var_0] = var_1[0];
            else
                level._id_1917[var_0] = var_1[_func_003B( var_1.size )];

            return 1;
        }
    }

    return 0;
}

_id_191D( var_0 )
{
    level notify( "hunting_party_end_" + var_0 );
    level._id_1917[var_0] = undefined;
    level._id_1919[var_0] = undefined;
    level._id_0C2C[var_0] = _id_0467::_id_0C2B;
}

_id_191E( var_0, var_1 )
{
    var_2 = 0;
    var_3 = undefined;
    var_4 = -1;

    if ( level.zonecount > 0 )
    {
        for ( var_5 = 0; var_5 < level.zonecount; var_5++ )
        {
            var_6 = _func_01E1( var_5, var_1, "enemy_predict" );

            if ( var_6 < var_2 )
                continue;

            var_7 = undefined;

            if ( var_6 == var_2 )
            {
                var_7 = _func_01F4( var_0, var_5 );

                if ( !_func_0012( var_7 ) )
                    continue;

                if ( var_4 >= 0 && var_7.size > var_4 )
                    continue;
            }

            var_2 = var_6;
            var_3 = var_5;

            if ( _func_0012( var_7 ) )
            {
                var_4 = var_7.size;
                continue;
            }

            var_4 = -1;
        }
    }

    return var_3;
}

_id_191C( var_0 )
{
    level endon( "hunting_party_end_" + var_0 );
    self endon( "disconnect" );
    level endon( "game_ended" );

    if ( level.zonecount <= 0 )
        return;

    level._id_0C2C[var_0] = ::_id_0BD6;

    for (;;)
    {
        var_1 = 3;

        if ( !_func_0012( level._id_1917[var_0] ) || _func_01E8( level._id_1917[var_0] ) || _func_0012( level._id_1917[var_0]._id_0FD5 ) )
            _id_191F( var_0 );

        if ( _func_0012( level._id_1917[var_0] ) )
        {
            var_2 = _func_01F2( level._id_1917[var_0]._id_01A8 );

            if ( !_func_0012( var_2 ) )
            {
                wait( var_1 );
                continue;
            }

            if ( !_func_01E8( level._id_1917[var_0] ) )
            {
                if ( _func_00E5( level._id_1917[var_0] ) && level._id_1917[var_0]._id_0201 == "playing" && ( !_func_0012( level._id_1917[var_0]._id_125E ) || level._id_1917[var_0]._id_125E + 5000 < _func_0020() ) )
                {
                    level._id_1919[var_0] = var_2;
                    level._id_1918[var_0] = _func_0020() + 1000;
                    var_1 = 0.5;
                }
                else
                    var_1 = 1;
            }
            else
            {
                var_3 = 0;
                var_4 = 0;
                var_5 = undefined;

                if ( _func_0012( level._id_1919[var_0] ) )
                    var_5 = level._id_1919[var_0];
                else
                {
                    var_3 = 1;
                    var_4 = 1;
                    var_5 = var_2;
                }

                var_6 = undefined;

                if ( _func_0012( var_5 ) )
                {
                    var_6 = _id_191E( var_2, var_0 );

                    if ( !var_3 )
                    {
                        if ( !_func_0012( var_6 ) || var_6 != var_5 )
                        {
                            if ( var_5 == var_2 )
                                var_4 = 1;
                            else if ( _func_0020() > level._id_1918[var_0] )
                                var_4 = 1;
                        }
                    }

                    if ( var_4 )
                    {
                        if ( !_func_0012( var_6 ) )
                        {
                            var_7 = 0;
                            var_8 = -1;

                            for ( var_9 = 0; var_9 < level.zonecount; var_9++ )
                            {
                                var_10 = _func_0056( _func_01F5( var_9 ), level._id_1917[var_0]._id_01A8 );

                                if ( var_10 > var_7 )
                                {
                                    var_7 = var_10;
                                    var_8 = var_9;
                                }
                            }

                            var_6 = var_8;
                        }

                        if ( _func_0012( var_6 ) )
                        {
                            if ( !_func_0012( level._id_1919[var_0] ) || level._id_1919[var_0] != var_6 )
                            {
                                var_11 = level._id_2EEE;

                                for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
                                {
                                    var_12 = var_11[var_13];

                                    if ( _func_01E8( var_12 ) && var_12._id_0278 == var_0 )
                                    {
                                        var_12 _meth_8345();
                                        var_12._id_1916 = undefined;
                                        var_12 thread _id_0BD6();
                                    }
                                }

                                __asm_var_clear( 2 )
                                __asm_var_clear( 0 )
                            }

                            level._id_1919[var_0] = var_6;
                            level._id_1918[var_0] = _func_0020() + 12000;
                        }
                    }
                }
            }
        }

        wait( var_1 );
    }
}

_id_0BA1()
{
    self notify( "bot_debug_script_goal" );
    level endon( "hunting_party_end_" + self._id_0278 );
    self endon( "bot_debug_script_goal" );
    var_0 = 48;

    for (;;)
    {
        if ( self _meth_8354() )
        {
            var_1 = self _meth_8349();

            if ( !_func_0012( self._id_1916 ) )
            {

            }
            else if ( self._id_1916 != var_1 )
            {

            }
            else
            {

            }
        }
        else if ( _func_0012( self._id_1916 ) )
        {

        }

        wait 0.05;
    }
}

_id_0BD6()
{
    var_0 = 0;
    var_1 = undefined;

    if ( _func_0012( level._id_1919[self._id_0278] ) )
    {
        var_2 = _func_01F3( level._id_1919[self._id_0278], 0 );

        if ( var_2.size <= 18 )
        {
            var_2 = _func_01F3( level._id_1919[self._id_0278], 1 );

            if ( var_2.size <= 18 )
            {
                var_2 = _func_01F3( level._id_1919[self._id_0278], 2 );

                if ( var_2.size <= 18 )
                    var_2 = _func_01F3( level._id_1919[self._id_0278], 3 );
            }
        }

        if ( var_2.size <= 0 )
            return _id_0467::_id_0C2B();

        var_1 = self _meth_8353( var_2, var_2.size, "node_hide" );

        for ( var_3 = 0; !_func_0012( var_1 ) || !self _meth_834F( var_1 ); var_1 = var_2[_func_003B( var_2.size )] )
        {
            var_3++;

            if ( var_3 >= 10 )
                return _id_0467::_id_0C2B();
        }

        var_4 = var_1._id_01A8;

        if ( _func_0012( var_4 ) )
        {
            var_5 = "guard";
            var_6 = _func_01F2( self._id_01A8 );

            if ( _func_0012( var_6 ) && var_6 == level._id_1919[self._id_0278] )
                self _meth_8340( "force_sprint", 0 );
            else
                self _meth_8340( "force_sprint", 1 );

            var_0 = self _meth_8343( var_4, 128, var_5 );
            self._id_1916 = var_4;
        }
    }

    if ( !var_0 )
        return _id_0467::_id_0C2B();

    return var_0;
}

_id_0BD9()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self notify( "bot_fireteam_monitor_killstreak_earned" );
    self endon( "bot_fireteam_monitor_killstreak_earned" );

    for (;;)
    {
        self waittill( "bot_killstreak_earned", var_0, var_1 );

        if ( _id_0454::_id_0BF7() )
        {
            if ( _func_0012( self ) && _func_01E8( self ) )
            {
                if ( _func_0012( self._id_1913 ) )
                {
                    var_2 = undefined;

                    if ( _func_0012( self._id_1913._id_0FD5 ) )
                        var_2 = self._id_1913._id_0FD5;
                    else
                        var_2 = self._id_1913 _meth_80D3();

                    if ( !_func_0012( var_2 ) || var_2 != self )
                        self._id_1913 thread _id_047F::_id_2EC5( var_0, self, var_1 );
                }
            }
        }
    }
}
