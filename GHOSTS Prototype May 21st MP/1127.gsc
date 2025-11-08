
_id_377A()
{
    level._id_0C22 = [];
    level._id_0C22["active"][0] = "default";
    level._id_0C22["active"][1] = "run_and_gun";
    level._id_0C22["active"][2] = "cqb";
    level._id_0C22["stationary"][0] = "camper";
    level._id_0C23 = [];
    var_0 = level._id_0C22;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];
        var_2 = var_1;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];
            level._id_0C23[var_3] = var_5;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    level._id_0C24 = [];
    level._id_0C24["active"] = 2;
    level._id_0C24["stationary"] = 1;
    level._id_0C20 = [];
    level._id_0C20["default"] = ::_id_225B;
    level._id_0C20["camper"] = ::_id_225A;
    level._id_0C21["default"] = ::_id_409D;
    level._id_0C21["camper"] = ::_id_409C;
}

_id_0B86()
{
    self._id_2D6E = self _meth_8355();
    self._id_2D6F = level._id_0C20[self._id_2D6E];

    if ( !_func_0012( self._id_2D6F ) )
        self._id_2D6F = level._id_0C20["default"];

    self [[ self._id_2D6F ]]();
    self._id_2D70 = level._id_0C21[self._id_2D6E];

    if ( !_func_0012( self._id_2D70 ) )
        self._id_2D70 = level._id_0C21["default"];
}

_id_0B87()
{
    if ( _func_0012( self._id_2D71 ) && self._id_2D71 )
        return;

    if ( _id_0454::_id_0BF7() )
        return;

    var_0 = [];
    var_1 = [];
    var_2 = level._id_0C22;

    for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
    {
        var_3 = var_2[var_7];
        var_1[var_7] = 0;
        var_4 = var_3;

        for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
        {
            var_5 = var_4[var_6];
            var_0[var_5] = 0;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    var_8 = level._id_2EEE;

    for ( var_10 = _func_00B7( var_8 ); _func_0012( var_10 ); var_10 = _func_00B8( var_8, var_10 ) )
    {
        var_9 = var_8[var_10];

        if ( _func_01E8( var_9 ) && _func_0012( var_9._id_0278 ) && var_9._id_0278 == self._id_0278 && var_9 != self && _func_0012( var_9._id_1FC2 ) )
        {
            var_5 = var_9 _meth_8355();
            var_7 = level._id_0C23[var_5];
            var_0[var_5] += 1;
            var_1[var_7] += 1;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_11 = undefined;

    while ( !_func_0012( var_11 ) )
    {
        for ( var_12 = level._id_0C24; var_12.size > 0; var_12[var_13] = undefined )
        {
            var_13 = _id_046A::_id_0BE5( var_12, _func_003B( var_12.size ) );
            var_1[var_13] -= level._id_0C24[var_13];

            if ( var_1[var_13] < 0 )
            {
                var_11 = var_13;
                break;
            }
        }
    }

    var_14 = undefined;
    var_15 = undefined;
    var_16 = 9999;
    var_17 = undefined;
    var_18 = -9999;
    var_19 = _id_0362::_id_08F3( level._id_0C22[var_11] );
    var_20 = var_19;

    for ( var_21 = _func_00B7( var_20 ); _func_0012( var_21 ); var_21 = _func_00B8( var_20, var_21 ) )
    {
        var_5 = var_20[var_21];

        if ( var_0[var_5] < var_16 )
        {
            var_15 = var_5;
            var_16 = var_0[var_5];
        }

        if ( var_0[var_5] > var_18 )
        {
            var_17 = var_5;
            var_18 = var_0[var_5];
        }
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )

    if ( var_18 - var_16 >= 2 )
        var_14 = var_15;
    else
        var_14 = _id_0362::_id_30A9( level._id_0C22[var_11] );

    if ( self _meth_8355() != var_14 )
        self _meth_8358( var_14 );

    self._id_1FC2 = 1;
}

_id_225A()
{
    _id_0F16();
}

_id_225B()
{

}

_id_409C()
{
    if ( _id_3896() && !_id_046A::_id_0BF5() )
    {
        var_0 = self _meth_834C();
        var_1 = 0;

        if ( var_0 != "hunt" && !_id_046A::_id_0C1E() )
        {
            if ( !self _meth_8354() )
                _id_0C2A();

            var_1 = _id_18C5();
        }

        if ( _func_0012( var_1 ) && var_1 )
        {
            self._id_0806 = _id_0BBE( self._id_2AAC._id_01A8 );
            var_2 = _id_0469::bot_get_ambush_trap_item( "trap_directional", "trap", "c4" );

            if ( _func_0012( var_2 ) )
            {
                var_3 = _func_0020();
                _id_0469::bot_set_ambush_trap( var_2, self._id_0806, self._id_2AAC, self._id_0807 );
                var_3 = _func_0020() - var_3;

                if ( var_3 > 0 && _func_0012( self._id_0805 ) && _func_0012( self._id_2AAC ) )
                {
                    self._id_0805 += var_3;
                    self._id_2AAC._id_0B85 = self._id_0805 + 10000;
                }
            }

            if ( !_id_0469::_id_0BF0() && !_id_046A::_id_0BF5() && _func_0012( self._id_2AAC ) )
            {
                self _meth_8344( self._id_2AAC, "camp", self._id_0807 );
                thread _id_0F2A( "bad_path", "node_relinquished", "out_of_ammo" );
                thread _id_43F0();
                thread _id_0B7D( "clear_camper_data", "goal" );
                thread _id_0C70( "clear_camper_data", "bot_add_ambush_time_delayed", self._id_0806, self._id_0807 );
                return;
            }
        }
        else
        {
            if ( var_0 == "camp" )
                self _meth_8345();

            _id_409D();
        }
    }
}

_id_409D()
{
    var_0 = undefined;
    var_1 = self _meth_8354();

    if ( var_1 )
        var_0 = self _meth_8349();

    if ( !_id_0469::_id_0BF0() )
    {
        var_2 = undefined;
        var_3 = undefined;

        if ( var_1 )
        {
            var_2 = _func_0057( self._id_01A8, var_0 );
            var_3 = self _meth_834A();
            var_4 = var_3 * 2;

            if ( _func_0012( self._id_0C16 ) && var_2 < var_4 * var_4 )
            {
                var_5 = _func_01E4( "investigated" );
                _func_01E5( 0, _func_0020() - self._id_0C17, 1, self._id_0C16, var_4, "kill", var_5, self );
                _func_01E5( 0, _func_0020() - self._id_0C17, 1, self._id_0C16, var_4, "death", var_5, self );
                self._id_0C16 = undefined;
                self._id_0C17 = undefined;
            }
        }

        if ( !var_1 || var_2 < var_3 * var_3 )
        {
            var_6 = _id_0C2A();

            if ( var_6 && _func_003C( 100 ) < 25 )
            {
                var_7 = _id_0469::bot_get_ambush_trap_item( "trap_directional", "trap" );

                if ( _func_0012( var_7 ) )
                {
                    var_8 = self _meth_8349();

                    if ( _func_0012( var_8 ) )
                    {
                        var_9 = _func_015A( var_8 );

                        if ( _func_0012( var_9 ) )
                        {
                            var_10 = _id_046A::bot_queued_process( "bot_find_ambush_entrances", ::_id_0BBE, var_9._id_01A8 );
                            var_11 = _id_0469::bot_set_ambush_trap( var_7, var_10, var_9 );

                            if ( !_func_0012( var_11 ) || var_11 )
                            {
                                self _meth_8345();
                                var_6 = _id_0C2A();
                            }
                        }
                    }
                }
            }

            if ( var_6 )
                thread _id_0F2A( "enemy", "bad_path", "goal", "node_relinquished", "search_end" );
        }
    }
}

_id_0F2A( var_0, var_1, var_2, var_3, var_4 )
{
    self notify( "clear_script_goal_on" );
    self endon( "clear_script_goal_on" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "start_tactical_goal" );
    var_5 = self _meth_8349();
    var_6 = _id_0362::_id_4364( var_0, var_1, var_2, var_3, var_4 );
    var_7 = 1;

    if ( var_6 == "node_relinquished" || var_6 == "goal" )
    {
        if ( !self _meth_8354() )
            var_7 = 0;
        else
        {
            var_8 = self _meth_8349();
            var_7 = _id_046A::_id_0C69( var_5, var_8 );
        }
    }

    if ( var_7 )
        self _meth_8345();
}

_id_43F0()
{
    self notify( "watch_out_of_ammo" );
    self endon( "watch_out_of_ammo" );
    self endon( "death" );
    self endon( "disconnect" );

    while ( !_id_046A::_id_0C1E() )
        wait 0.5;

    self notify( "out_of_ammo" );
}

_id_0B7D( var_0, var_1 )
{
    self notify( "bot_add_ambush_time_delayed" );
    self endon( "bot_add_ambush_time_delayed" );
    self endon( "death" );
    self endon( "disconnect" );

    if ( _func_0012( var_0 ) )
        self endon( var_0 );

    self endon( "node_relinquished" );
    self endon( "bad_path" );
    var_2 = _func_0020();

    if ( _func_0012( var_1 ) )
        self waittill( var_1 );

    if ( _func_0012( self._id_0805 ) && _func_0012( self._id_2AAC ) )
    {
        self._id_0805 += _func_0020() - var_2;
        self._id_2AAC._id_0B85 = self._id_0805 + 10000;
    }

    self notify( "bot_add_ambush_time_delayed" );
}

_id_0C70( var_0, var_1, var_2, var_3 )
{
    self notify( "bot_watch_entrances_delayed" );

    if ( var_2.size > 0 )
    {
        self endon( "bot_watch_entrances_delayed" );
        self endon( "death" );
        self endon( "disconnect" );
        self endon( var_0 );
        self endon( "node_relinquished" );
        self endon( "bad_path" );

        if ( _func_0012( var_1 ) )
            self waittill( var_1 );

        self endon( "path_enemy" );
        childthread _id_046A::_id_0C72( var_2, var_3, 0, self._id_0805 );
        childthread _id_0C1A();
    }
}

_id_0C1A()
{
    self notify( "bot_monitor_watch_entrances_camp" );
    self endon( "bot_monitor_watch_entrances_camp" );
    self endon( "disconnect" );
    self endon( "death" );

    while ( _func_0012( self._id_43EF ) )
    {
        var_0 = self._id_43EF;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            var_1._id_43EE[self._id_176D] = 1.0;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        _id_0469::_id_2FE7( 0.5 );
        wait( _func_003E( 0.5, 0.75 ) );
    }
}

_id_0BBE( var_0 )
{
    var_1 = _func_01FA( var_0 );
    var_2 = [];
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0057( self._id_01A8, var_4._id_01A8 ) > 90000 )
            var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_0BBC( var_0 )
{
    var_1 = [];
    var_2 = _func_0020();
    var_3 = var_0.size;

    for ( var_4 = 0; var_4 < var_3; var_4++ )
    {
        var_5 = var_0[var_4];

        if ( !_func_0012( var_5._id_0B85 ) || var_2 > var_5._id_0B85 )
            var_1[var_1.size] = var_5;
    }

    return var_1;
}

_id_0BBD( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = [];
    var_5 = var_2 * var_2;

    if ( level._id_3D7E )
    {
        var_6 = level._id_2D14;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( var_7._id_0278 == var_1._id_0278 && var_7 != var_1 && _func_0012( var_7._id_2AAC ) )
                var_4[var_4.size] = var_7._id_2AAC._id_01A8;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_9 = var_4.size;
    var_10 = var_0.size;

    for ( var_11 = 0; var_11 < var_10; var_11++ )
    {
        var_12 = 0;
        var_13 = var_0[var_11];

        for ( var_14 = 0; !var_12 && var_14 < var_9; var_14++ )
        {
            var_15 = _func_0057( var_4[var_14], var_13._id_01A8 );
            var_12 = var_15 < var_5;
        }

        if ( !var_12 )
            var_3[var_3.size] = var_13;
    }

    return var_3;
}

_id_0F16()
{
    self notify( "clear_camper_data" );

    if ( _func_0012( self._id_2AAC ) && _func_0012( self._id_2AAC._id_0B85 ) )
        self._id_2AAC._id_0B85 = undefined;

    self._id_2AAC = undefined;
    self._id_2F4F = undefined;
    self._id_0807 = undefined;
    self._id_0806 = undefined;
    self._id_0804 = _func_003D( 20000, 30000 );
    self._id_0805 = -1;
}

_id_3896()
{
    if ( _id_0469::_id_0BF0() )
        return 0;

    if ( _func_0020() > self._id_0805 )
        return 1;

    if ( !self _meth_8354() )
        return 1;

    return 0;
}

_id_18C5()
{
    self notify( "find_camp_node" );
    self endon( "find_camp_node" );
    return _id_046A::bot_queued_process( "find_camp_node_worker", ::find_camp_node_worker );
}

find_camp_node_worker()
{
    self notify( "find_camp_node_worker" );
    self endon( "find_camp_node_worker" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    _id_0F16();

    if ( level.zonecount <= 0 )
        return 0;

    var_0 = _func_01F2( self._id_01A8 );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = self._id_002F;

    if ( _func_0012( var_0 ) )
    {
        var_4 = _func_01E3( var_0, self._id_0278, -1, "enemy_predict", ">", 0, "ally", "<", 1 );

        if ( !_func_0012( var_4 ) )
            var_4 = _func_01E3( var_0, self._id_0278, -1, "enemy_predict", ">", 0 );

        if ( !_func_0012( var_4 ) )
        {
            var_5 = 0;
            var_6 = -1;

            for ( var_7 = 0; var_7 < level.zonecount; var_7++ )
            {
                var_8 = _func_0056( _func_01F5( var_7 ), self._id_01A8 );

                if ( var_8 > var_5 )
                {
                    var_5 = var_8;
                    var_6 = var_7;
                }
            }

            var_4 = var_6;
        }

        if ( _func_0012( var_4 ) )
        {
            var_9 = _func_01F4( var_0, var_4 );

            if ( _func_0012( var_9 ) && var_9.size > 0 )
            {
                for ( var_10 = 0; var_10 <= _func_0045( var_9.size / 2 ); var_10++ )
                {
                    var_1 = var_9[var_10];
                    var_2 = var_9[_func_0045( _func_0048( var_10 + 1, var_9.size - 1 ) )];

                    if ( _func_01E1( var_2, self._id_0278, "enemy_predict" ) != 0 )
                        break;
                }

                if ( _func_0012( var_1 ) && _func_0012( var_2 ) && var_1 != var_2 )
                {
                    var_3 = _func_01F5( var_2 ) - _func_01F5( var_1 );
                    var_3 = _func_0060( var_3 );
                }
            }
        }
    }

    var_11 = undefined;

    if ( _func_0012( var_1 ) )
    {
        var_12 = 1;
        var_13 = 1;
        var_14 = 0;

        while ( var_12 )
        {
            var_15 = _func_01F7( var_1, 800 * var_13, 1 );

            if ( var_15.size > 1024 )
                var_15 = _func_01F3( var_1, 0 );

            wait 0.05;
            var_15 = _id_0BBC( var_15 );
            wait 0.05;

            if ( !_func_0012( self._id_0DAB ) || !self._id_0DAB )
            {
                var_16 = 800;
                var_15 = _id_0BBD( var_15, self, var_16 );
            }

            wait 0.05;
            var_17 = _func_003B( 100 );

            if ( var_17 < 66 && var_17 >= 33 )
                var_3 = ( var_3[0], var_3[1] + 45, 0 );
            else if ( var_17 < 33 )
                var_3 = ( var_3[0], var_3[1] - 45, 0 );

            if ( var_15.size > 0 )
            {
                var_18 = _func_0048( var_15.size * 0.15, 5 );

                if ( var_14 )
                    var_11 = self _meth_8353( var_15, var_18, "node_camp", _func_0066( var_3 ), "lenient" );
                else
                    var_11 = self _meth_8353( var_15, var_18, "node_camp", _func_0066( var_3 ) );
            }

            if ( _func_0012( var_11 ) )
                var_12 = 0;
            else if ( _func_0012( self._id_0DA9 ) )
            {
                if ( var_13 == 1 && !var_14 )
                    var_13 = 3;
                else if ( var_13 == 3 && !var_14 )
                    var_14 = 1;
                else if ( var_13 == 3 && var_14 )
                    var_12 = 0;
            }
            else
                var_12 = 0;

            if ( var_12 )
                wait 0.05;
        }
    }

    if ( !_func_0012( var_11 ) || !self _meth_834F( var_11 ) )
        return 0;

    self._id_2AAC = var_11;
    self._id_0805 = _func_0020() + self._id_0804;
    self._id_2AAC._id_0B85 = self._id_0805;
    self._id_0807 = var_3[1];
    return 1;
}

_id_18C1( var_0 )
{
    _id_0F16();

    if ( _func_0012( var_0 ) )
        self._id_2F4F = var_0;
    else
    {
        var_1 = undefined;
        var_2 = _func_0158( self._id_01A8, 5000, 0, 2000 );

        if ( var_2.size > 0 )
            var_1 = self _meth_8353( var_2, var_2.size * 0.25, "node_traffic" );

        if ( _func_0012( var_1 ) )
            self._id_2F4F = var_1._id_01A8;
        else
            return 0;
    }

    var_3 = _func_0158( self._id_2F4F, 2000, 0, 1000 );
    var_3 = _id_0BBC( var_3 );
    var_4 = undefined;

    if ( var_3.size > 0 )
        var_4 = self _meth_8353( var_3, var_3.size * 0.15, "node_ambush", self._id_2F4F );

    if ( !_func_0012( var_4 ) || !self _meth_834F( var_4 ) )
        return 0;

    self._id_2AAC = var_4;
    self._id_0805 = _func_0020() + self._id_0804;
    self._id_2AAC._id_0B85 = self._id_0805;
    var_5 = _func_005F( self._id_2F4F - self._id_2AAC._id_01A8 );
    var_6 = _func_0060( var_5 );
    self._id_0807 = var_6[1];
    return 1;
}

_id_0C2A()
{
    var_0 = level._id_0C2C[self._id_0278];
    return self [[ var_0 ]]();
}

_id_0C2B()
{
    var_0 = 0;
    var_1 = 50;

    if ( self._id_2D6E == "camper" )
        var_1 = 0;

    var_2 = undefined;

    if ( _func_003B( 100 ) < var_1 )
        var_2 = _id_046A::_id_0C2E();

    if ( !_func_0012( var_2 ) )
    {
        var_3 = self _meth_8350();

        if ( _func_0012( var_3 ) )
            var_2 = var_3._id_01A8;
    }

    if ( _func_0012( var_2 ) )
        var_0 = self _meth_8343( var_2, 128, "hunt" );

    return var_0;
}

_id_0C46()
{
    if ( _id_0466::_id_0C47() )
        return "callback";
    else
        return "class0";
}
