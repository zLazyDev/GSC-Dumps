
_id_0BA3()
{
    var_0 = _id_0BA2( self._id_118C );

    if ( _func_0012( var_0 ) && var_0.size > 0 )
        return _id_0362::_id_30A9( var_0 )._id_01A8;

    return undefined;
}

_id_0BA2( var_0 )
{
    if ( _func_0012( self._id_12DB ) )
        return _id_046A::_id_0BE1( var_0, self._id_12DB );

    return [];
}

_id_0C44()
{
    _id_0C45( level._id_0B72 );
}

_id_0C48()
{
    _id_0C45( level._id_308C );
}

_id_0C45( var_0 )
{
    var_1 = var_0;

    for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
    {
        var_2 = var_1[var_7];

        if ( !_func_0012( var_2._id_0C84 ) )
        {
            var_2._id_0C84 = [];
            var_3 = _func_01EE( var_2._id_028B );
            var_4 = var_3;

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];

                if ( !var_5 _meth_8376() )
                    var_2._id_0C84 = _id_0362::_id_08DF( var_2._id_0C84, var_5 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

bot_get_ambush_trap_item( var_0, var_1, var_2 )
{
    var_3 = [];
    var_4 = [];
    var_4[var_4.size] = var_0;

    if ( _func_0012( var_1 ) )
        var_4[var_4.size] = var_1;

    if ( _func_0012( var_1 ) )
        var_4[var_4.size] = var_2;

    var_5 = var_4;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];
        var_3["purpose"] = var_6;
        var_3["item_action"] = _id_046A::bot_get_grenade_for_purpose( var_6 );

        if ( _func_0012( var_3["item_action"] ) )
            return var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

bot_set_ambush_trap( var_0, var_1, var_2, var_3 )
{
    self notify( "bot_set_ambush_trap" );
    self endon( "bot_set_ambush_trap" );

    if ( !_func_0012( var_0 ) )
        return 0;

    if ( !_func_0012( var_2 ) )
        return 0;

    if ( _func_0012( var_1 ) && var_1.size > 0 )
    {
        var_4 = [];
        var_5 = undefined;

        if ( _func_0012( var_3 ) )
            var_5 = _func_0066( ( 0, var_3, 0 ) );

        var_6 = var_1;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( !_func_0012( var_5 ) )
            {
                var_4[var_4.size] = var_7;
                continue;
            }

            if ( _func_0055( var_7._id_01A8, var_2._id_01A8 ) > 300 )
            {
                if ( _func_005D( var_5, _func_005F( var_7._id_01A8 - var_2._id_01A8 ) ) < 0.4 )
                    var_4[var_4.size] = var_7;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_4.size > 0 )
        {
            var_9 = _id_0362::_id_30A9( var_4 );
            var_10 = _func_0158( var_9._id_01A8, 300, 50 );
            var_11 = [];
            var_12 = var_10;

            for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
            {
                var_13 = var_12[var_14];

                if ( !_func_0012( var_13._id_0B85 ) )
                    var_11[var_11.size] = var_13;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            var_10 = var_11;
            var_15 = self _meth_8353( var_10, _func_0048( var_10.size, 3 ), "node_trap", var_2, var_9 );

            if ( _func_0012( var_15 ) )
            {
                var_16 = undefined;

                if ( var_0["purpose"] == "trap_directional" )
                {
                    var_17 = _func_0060( var_9._id_01A8 - var_15._id_01A8 );
                    var_16 = var_17[1];
                }

                if ( self _meth_8354() && self _meth_834C() != "critical" && self _meth_834C() != "tactical" )
                    self _meth_8345();

                var_18 = self _meth_8344( var_15, "guard", var_16 );

                if ( var_18 )
                {
                    var_19 = _id_046A::_id_0C6D();

                    if ( var_19 == "goal" )
                    {
                        if ( !_func_0012( self._id_00B2 ) || 0 == self _meth_835E( self._id_00B2 ) )
                        {
                            self _meth_8356( var_9._id_01A8, var_0["item_action"] );
                            self.ambush_trap_ent = undefined;
                            thread bot_set_ambush_trap_wait_fire( "grenade_fire" );
                            thread bot_set_ambush_trap_wait_fire( "missile_fire" );
                            _id_0362::_id_4365( 3.0, "missile_fire", "grenade_fire" );
                            wait 0.05;
                            self notify( "ambush_trap_ent" );

                            if ( _func_0012( self.ambush_trap_ent ) && var_0["purpose"] == "c4" )
                                thread bot_watch_manual_detonate( self.ambush_trap_ent, var_0["item_action"], 300 );

                            self.ambush_trap_ent = undefined;
                            wait( _func_003C( 0.25 ) );
                        }
                    }

                    return 1;
                }
            }
        }
    }

    return 0;
}

bot_set_ambush_trap_wait_fire( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "bot_set_ambush_trap" );
    self endon( "ambush_trap_ent" );
    level endon( "game_ended" );
    self waittill( var_0, var_1 );
    self.ambush_trap_ent = var_1;
}

bot_watch_manual_detonate( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_3 = var_2 * var_2;

    for (;;)
    {
        if ( _func_0057( self._id_01A8, var_0._id_01A8 ) > var_3 )
        {
            var_4 = self _meth_8246( var_0._id_01A8, 1.0 );

            if ( var_4 < var_3 )
            {
                self _meth_836D( var_1 );
                return;
            }
        }

        wait( _func_003E( 0.25, 1.0 ) );
    }
}

_id_0B92( var_0, var_1, var_2 )
{
    thread _id_0BA6( var_0, var_1, "capture", var_2 );
}

_id_0B93( var_0, var_1, var_2, var_3 )
{
    var_3["capture_trigger"] = var_2;
    thread _id_0BA6( var_0, var_1, "capture_zone", var_3 );
}

_id_0C29( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) || !_func_0012( var_2["min_goal_time"] ) )
        var_2["min_goal_time"] = 12;

    if ( !_func_0012( var_2 ) || !_func_0012( var_2["max_goal_time"] ) )
        var_2["max_goal_time"] = 18;

    thread _id_0BA6( var_0, var_1, "protect", var_2 );
}

bot_patrol_area( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) || !_func_0012( var_2["min_goal_time"] ) )
        var_2["min_goal_time"] = 0.0;

    if ( !_func_0012( var_2 ) || !_func_0012( var_2["max_goal_time"] ) )
        var_2["max_goal_time"] = 0.01;

    thread _id_0BA6( var_0, var_1, "patrol", var_2 );
}

_id_0BEE( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) || !_func_0012( var_2["min_goal_time"] ) )
        var_2["min_goal_time"] = 15;

    if ( !_func_0012( var_2 ) || !_func_0012( var_2["max_goal_time"] ) )
        var_2["max_goal_time"] = 20;

    thread _id_0BA6( var_0, var_1, "bodyguard", var_2 );
}

_id_0BA6( var_0, var_1, var_2, var_3 )
{
    self notify( "started_bot_defend_think" );
    self endon( "started_bot_defend_think" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "defend_stop" );
    thread _id_12E4();

    if ( _func_0012( self._id_0BA7 ) || self _meth_834C() == "camp" )
        self _meth_8345();

    self._id_0BA7 = 1;
    self._id_0BAC = var_2;

    if ( var_2 == "capture_zone" )
    {
        self._id_0BAA = undefined;
        self._id_0BA9 = var_1;
        self._id_0BAB = var_3["capture_trigger"];
    }
    else
    {
        self._id_0BAA = var_1;
        self._id_0BA9 = undefined;
        self._id_0BAB = undefined;
    }

    if ( _id_0454::_id_23DA( var_0 ) )
    {
        self._id_0BA4 = var_0;
        childthread _id_294D();
    }
    else
    {
        self._id_0BA4 = undefined;
        self._id_0BA8 = var_0;
    }

    self _meth_8341( "none" );
    var_4 = undefined;
    var_5 = 6;
    var_6 = 10;

    if ( _func_0012( var_3 ) )
    {
        self._id_12DB = var_3["entrance_points_index"];
        self._id_12E8 = var_3["score_flags"];
        self.bot_defending_override_origin_node = var_3["override_origin_node"];

        if ( _func_0012( var_3["override_goal_type"] ) )
            var_4 = var_3["override_goal_type"];

        if ( _func_0012( var_3["min_goal_time"] ) )
            var_5 = var_3["min_goal_time"];

        if ( _func_0012( var_3["max_goal_time"] ) )
            var_6 = var_3["max_goal_time"];

        if ( _func_0012( var_3["override_entrances"] ) && var_3["override_entrances"].size > 0 )
        {
            self._id_12E7 = var_3["override_entrances"];
            self._id_12DB = self._id_0186 + " " + _func_0020();
            var_7 = self._id_12E7;

            for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
            {
                var_8 = var_7[var_9];
                var_8._id_300C[self._id_12DB] = _id_046A::_id_177B( var_8._id_01A8, _id_046A::defend_valid_center(), "prone" );
                wait 0.05;
                var_8._id_1150[self._id_12DB] = _id_046A::_id_177B( var_8._id_01A8, _id_046A::defend_valid_center(), "crouch" );
                wait 0.05;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    var_10 = level.bot_find_defend_node_func[var_2];

    if ( !_func_0012( var_4 ) )
    {
        var_4 = "guard";

        if ( var_2 == "capture" || var_2 == "capture_zone" )
            var_4 = "objective";
    }

    var_11 = _id_046A::_id_0BF3();

    if ( var_2 == "protect" )
        childthread _id_302C();

    for (;;)
    {
        self._id_2FA0 = self._id_118A;
        self._id_118A = undefined;
        self._id_1189 = undefined;
        self._id_118B = undefined;
        self._id_118C = _id_0D79( var_11 );
        var_12 = self _meth_834C();
        var_13 = _id_046A::_id_0BED( var_4, var_12 );

        if ( !var_13 )
        {
            wait 0.25;
            continue;
        }

        var_14 = var_5;
        var_15 = var_6;
        var_16 = 1;

        if ( _func_0012( self._id_12E6 ) )
        {
            self._id_118B = self._id_12E6;
            self._id_12E6 = undefined;
            var_16 = 0;
            var_14 = 1.0;
            var_15 = 2.0;
        }
        else
            self [[ var_10 ]]();

        self _meth_8345();
        var_17 = "";

        if ( _func_0012( self._id_118A ) || _func_0012( self._id_118B ) )
        {
            if ( var_16 && _id_046A::_id_0BFA() && !_func_00F1( var_0 ) && _func_0012( self._id_12DB ) )
            {
                var_18 = _id_046A::bot_get_node_nearest_point( var_0 );

                if ( _func_0012( var_18 ) )
                {
                    var_19 = bot_get_ambush_trap_item( "trap_directional", "trap", "c4" );

                    if ( _func_0012( var_19 ) )
                    {
                        var_20 = _id_046A::_id_0BE1( undefined, self._id_12DB );
                        bot_set_ambush_trap( var_19, var_20, var_18 );
                    }
                }
            }

            if ( _func_0012( self._id_118B ) )
            {
                var_21 = undefined;

                if ( _func_0012( self._id_1189 ) )
                    var_21 = self._id_1189[1];

                self _meth_8343( self._id_118B, 0, var_4, var_21 );
            }
            else if ( !_func_0012( self._id_1189 ) )
                self _meth_8344( self._id_118A, var_4 );
            else
                self _meth_8344( self._id_118A, var_4, self._id_1189[1] );

            if ( var_11 )
            {
                if ( !_func_0012( self._id_2FA0 ) || !_func_0012( self._id_118A ) || self._id_2FA0 != self._id_118A )
                    self _meth_8341( "none" );
            }

            var_22 = self _meth_8349();
            self notify( "new_defend_goal" );
            _id_046A::watch_nodes_stop();

            if ( var_4 == "objective" )
            {
                _id_12E3();
                self _meth_8363( 1.0 );
                self _meth_8340( "cautious", 0 );
            }

            if ( self _meth_8354() )
            {
                var_23 = self _meth_8349();

                if ( _id_046A::_id_0C69( var_23, var_22 ) )
                    var_17 = _id_046A::_id_0C6D( 20, "defend_force_node_recalculation" );
            }

            if ( var_17 == "goal" )
            {
                if ( var_11 )
                    self _meth_8341( self._id_118C );

                childthread _id_12E9();
            }
        }

        if ( var_17 != "goal" )
        {
            wait 0.25;
            continue;
        }

        var_24 = _func_003E( var_14, var_15 );
        var_17 = _id_0362::_id_4365( var_24, "node_relinquished", "goal_changed", "script_goal_changed", "defend_force_node_recalculation" );

        if ( ( var_17 == "node_relinquished" || var_17 == "goal_changed" || var_17 == "script_goal_changed" ) && ( self._id_118C == "crouch" || self._id_118C == "prone" ) )
            self _meth_8341( "none" );
    }
}

_id_0D79( var_0 )
{
    var_1 = "stand";

    if ( var_0 )
    {
        var_2 = 100;
        var_3 = 0;
        var_4 = 0;
        var_5 = self _meth_836A( "strategyLevel" );

        if ( var_5 == 1 )
        {
            var_2 = 20;
            var_3 = 25;
            var_4 = 55;
        }
        else if ( var_5 == 2 )
        {
            var_2 = 10;
            var_3 = 20;
            var_4 = 70;
        }

        var_6 = _func_003B( 100 );

        if ( var_6 < var_3 )
            var_1 = "crouch";
        else if ( var_6 < var_3 + var_4 )
            var_1 = "prone";

        if ( var_1 == "prone" )
        {
            var_7 = _id_0BA2( "prone" );
            var_8 = _id_12DD( "prone" );

            if ( var_8.size >= var_7.size )
                var_1 = "crouch";
        }

        if ( var_1 == "crouch" )
        {
            var_9 = _id_0BA2( "crouch" );
            var_10 = _id_12DD( "crouch" );

            if ( var_10.size >= var_9.size )
                var_1 = "stand";
        }
    }

    return var_1;
}

_id_3899( var_0 )
{
    var_1 = 1250;
    var_2 = var_1 * var_1;

    if ( var_0 )
    {
        if ( self._id_0BAC == "capture_zone" && self _meth_8024( self._id_0BAB ) )
            return 0;

        return _func_0057( self._id_01A8, self._id_0BA8 ) > var_2 * 0.75 * 0.75;
    }
    else if ( self _meth_8364() && _func_0057( self._id_01A8, self._id_0BA8 ) < var_2 )
    {
        var_3 = self _meth_836B();
        return 0 <= var_3 && var_3 <= var_1;
    }
    else
        return 0;
}

_id_376F( var_0, var_1 )
{
    var_2 = _func_00E3();

    if ( _func_0012( var_1 ) )
        var_2._id_01A8 = var_1;
    else
        var_2._id_01A8 = var_0._id_01A8;

    var_2._id_0192 = var_0;
    var_2._id_19FF = 0;
    return var_2;
}

_id_12E3()
{
    self notify( "defense_cautious_approach" );
    self endon( "defense_cautious_approach" );
    level endon( "game_ended" );
    self endon( "defend_force_node_recalculation" );
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "defend_stop" );
    self endon( "started_bot_defend_think" );

    if ( ![[ level._id_0BDE["should_start_cautious_approach"] ]]( 1 ) )
        return;

    var_0 = self _meth_8349();
    var_1 = 1;
    var_2 = 0.2;

    while ( var_1 )
    {
        wait 0.25;

        if ( !self _meth_8354() )
            return;

        var_3 = self _meth_8349();

        if ( !_id_046A::_id_0C69( var_0, var_3 ) )
            return;

        var_2 += 0.25;

        if ( var_2 >= 0.5 )
        {
            var_2 = 0.0;

            if ( [[ level._id_0BDE["should_start_cautious_approach"] ]]( 0 ) )
                var_1 = 0;
        }
    }

    self _meth_8363( 1.8 );
    self _meth_8340( "cautious", 1 );
    var_4 = self _meth_835F();

    if ( !_func_0012( var_4 ) || var_4.size <= 2 )
        return;

    self._id_26E3 = [];
    var_5 = 1000;

    if ( _func_0012( level._id_302B ) )
        var_5 = level._id_302B;

    var_6 = var_5 * var_5;
    var_7 = _func_0158( self._id_0BA8, var_5, 0, 500 );

    if ( var_7.size <= 0 )
        return;

    var_8 = _func_0045( _func_0048( 7, var_7.size ) );
    var_9 = self _meth_8360( var_7, 15, var_8, "node_protect", _id_046A::defend_valid_center(), "ignore_occupancy" );

    for ( var_10 = 0; var_10 < var_9.size; var_10++ )
    {
        var_11 = _id_376F( var_9[var_10] );
        self._id_26E3 = _id_0362::_id_08DF( self._id_26E3, var_11 );
    }

    var_12 = _func_01DF( 0, _func_0020() - 60000, 1, "death", 0, self );
    var_13 = var_12;

    for ( var_16 = _func_00B7( var_13 ); _func_0012( var_16 ); var_16 = _func_00B8( var_13, var_16 ) )
    {
        var_14 = var_13[var_16];

        if ( _func_0057( var_14, self._id_0BA8 ) < var_6 )
        {
            var_15 = _id_046A::bot_get_node_nearest_point( var_14 );

            if ( _func_0012( var_15 ) )
            {
                var_11 = _id_376F( var_15, var_14 );
                self._id_26E3 = _id_0362::_id_08DF( self._id_26E3, var_11 );
            }
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( _func_0012( self._id_12DB ) )
    {
        var_17 = _id_046A::_id_0BE1( "stand", self._id_12DB );

        for ( var_10 = 0; var_10 < var_17.size; var_10++ )
        {
            var_11 = _id_376F( var_17[var_10] );
            self._id_26E3 = _id_0362::_id_08DF( self._id_26E3, var_11 );
        }
    }

    if ( self._id_26E3.size == 0 )
        return;

    childthread _id_2948();
    var_18 = self _meth_8365();
    var_19 = self _meth_834C();
    var_20 = self _meth_834A();
    var_21 = self _meth_834B();

    for ( var_22 = 1; var_22 < var_4.size - 2; var_22++ )
    {
        _id_046A::_id_0C6E();
        var_23 = _func_01ED( var_4[var_22] );

        if ( var_23.size == 0 )
            continue;

        var_24 = [];

        for ( var_10 = 0; var_10 < var_23.size; var_10++ )
        {
            if ( !_id_0B8D( var_23[var_10] ) )
                continue;

            if ( !_id_0362::_id_44B6( self._id_01A8, self._id_002F, var_23[var_10]._id_01A8, 0 ) )
                continue;

            for ( var_25 = 0; var_25 < self._id_26E3.size; var_25++ )
            {
                var_14 = self._id_26E3[var_25];

                if ( _func_01EF( var_14._id_0192, var_23[var_10], 1 ) )
                {
                    var_24 = _id_0362::_id_08DF( var_24, var_23[var_10] );
                    var_25 = self._id_26E3.size;
                }
            }
        }

        if ( var_24.size == 0 )
            continue;

        var_26 = self _meth_8353( var_24, 1 + var_24.size * 0.15, "node_hide" );

        if ( _func_0012( var_26 ) )
        {
            var_27 = [];

            for ( var_10 = 0; var_10 < self._id_26E3.size; var_10++ )
            {
                if ( _func_01EF( self._id_26E3[var_10]._id_0192, var_26, 1 ) )
                    var_27 = _id_0362::_id_08DF( var_27, self._id_26E3[var_10] );
            }

            self _meth_8345();
            self _meth_8343( var_26._id_01A8, 16, "critical" );
            childthread _id_2949();
            var_28 = _id_046A::_id_0C6D( undefined, "cautious_approach_early_out" );
            self notify( "stop_cautious_approach_early_out_monitor" );

            if ( var_28 == "cautious_approach_early_out" )
                break;

            if ( var_28 == "goal" )
            {
                for ( var_10 = 0; var_10 < var_27.size; var_10++ )
                {
                    for ( var_29 = 0; var_27[var_10]._id_19FF < 18 && var_29 < 3.6; var_29 += 0.25 )
                    {
                        self _meth_835C( var_27[var_10]._id_01A8 + ( 0, 0, self _meth_80ED() ), 0.25, "script_search" );
                        wait 0.25;
                    }
                }
            }
        }

        wait 0.05;
    }

    self notify( "stop_location_monitoring" );
    self _meth_8345();

    if ( _func_0012( var_18 ) )
        self _meth_8344( var_18, var_19, var_21 );
    else
        self _meth_8343( self._id_118B, var_20, var_19, var_21 );
}

_id_0B8D( var_0 )
{
    if ( var_0._id_029D == "Begin" || var_0._id_029D == "End" )
        return 0;

    if ( !self _meth_834F( var_0 ) )
        return 0;

    if ( _id_0B95( var_0._id_01A8, 0, 0, 1 ) )
        return 0;

    return 1;
}

_id_2949()
{
    self endon( "cautious_approach_early_out" );
    self endon( "stop_cautious_approach_early_out_monitor" );
    var_0 = undefined;

    if ( _func_0012( self._id_0BAA ) )
        var_0 = self._id_0BAA * self._id_0BAA;
    else if ( _func_0012( self._id_0BA9 ) )
    {
        var_1 = _id_0B94();
        var_0 = var_1 * var_1;
    }

    wait 0.05;

    for (;;)
    {
        if ( _func_0057( self._id_01A8, self._id_0BA8 ) < var_0 )
            self notify( "cautious_approach_early_out" );

        wait 0.05;
    }
}

_id_2948()
{
    self endon( "stop_location_monitoring" );
    var_0 = 10000;

    for (;;)
    {
        var_1 = self _meth_8377();

        if ( _func_0012( var_1 ) )
        {
            var_2 = self _meth_8362();

            for ( var_3 = 0; var_3 < self._id_26E3.size; var_3++ )
            {
                if ( _func_01EF( var_1, self._id_26E3[var_3]._id_0192, 1 ) )
                {
                    var_4 = _id_0362::_id_44B6( self._id_01A8, self._id_002F, self._id_26E3[var_3]._id_01A8, var_2 );
                    var_5 = !var_4 || self._id_26E3[var_3]._id_19FF < 17;

                    if ( var_5 && _func_0057( self._id_01A8, self._id_26E3[var_3]._id_01A8 ) < var_0 )
                    {
                        var_4 = 1;
                        self._id_26E3[var_3]._id_19FF = 18;
                    }

                    if ( var_4 )
                    {
                        self._id_26E3[var_3]._id_19FF++;

                        if ( self._id_26E3[var_3]._id_19FF >= 18 )
                        {
                            self._id_26E3[var_3] = self._id_26E3[self._id_26E3.size - 1];
                            self._id_26E3[self._id_26E3.size - 1] = undefined;
                            var_3--;
                        }
                    }
                }
            }
        }

        wait 0.05;
    }
}

_id_302C()
{
    self notify( "protect_watch_allies" );
    self endon( "protect_watch_allies" );
    var_0 = [];
    var_1 = 1050;
    var_2 = var_1 * var_1;
    var_3 = 900;

    if ( _func_0012( level._id_302B ) )
        var_3 = level._id_302B;

    for (;;)
    {
        var_4 = _func_0020();
        var_5 = _id_0BE8( self._id_0BA8, var_3 );
        var_6 = var_5;

        for ( var_9 = _func_00B7( var_6 ); _func_0012( var_9 ); var_9 = _func_00B8( var_6, var_9 ) )
        {
            var_7 = var_6[var_9];
            var_8 = var_7._id_176D;

            if ( !_func_0012( var_8 ) )
                var_8 = var_7 _meth_807B();

            if ( !_func_0012( var_0[var_8] ) )
                var_0[var_8] = var_4 - 1;

            if ( !_func_0012( var_7._id_2569 ) )
                var_7._id_2569 = var_4 - 10001;

            if ( var_7._id_010C == 0 && _func_0012( var_7._id_125E ) && var_4 - var_7._id_125E < 5000 )
            {
                if ( var_4 - var_7._id_2569 > 10000 && var_4 > var_0[var_8] )
                {
                    if ( _func_0012( var_7._id_0146 ) && _func_0012( var_7._id_0146._id_0278 ) && var_7._id_0146._id_0278 == _id_0362::_id_1B55( self._id_0278 ) )
                    {
                        if ( _func_0057( var_7._id_01A8, self._id_01A8 ) < var_2 )
                        {
                            self _meth_8366( var_7._id_0146, var_7._id_01A8 );
                            self._id_12E6 = var_7._id_01A8;
                            self notify( "defend_force_node_recalculation" );
                            var_7._id_2569 = var_4;
                        }

                        var_0[var_8] = var_4 + 10000;
                    }
                }
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
        wait( ( _func_003B( 5 ) + 1 ) * 0.05 );
    }
}

_id_12E5()
{
    if ( _func_0012( self._id_12E7 ) )
        return self._id_12E7;
    else if ( _id_046A::_id_0BF3() )
        return _id_0BA2( self._id_118C );
    else if ( _id_046A::_id_0BFA() || _id_046A::bot_is_bodyguarding() )
        return _func_01FA( self._id_01A8 );
}

_id_12E9()
{
    self notify( "defense_watch_entrances_at_goal" );
    self endon( "defense_watch_entrances_at_goal" );
    self endon( "new_defend_goal" );
    self endon( "script_goal_changed" );
    var_0 = self _meth_8377();
    var_1 = undefined;

    if ( _id_046A::_id_0BF3() )
    {
        var_2 = _id_12E5();
        var_1 = [];

        if ( _func_0012( var_0 ) )
        {
            var_3 = var_2;

            for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            {
                var_4 = var_3[var_5];

                if ( _func_01EF( var_0, var_4, 1 ) )
                    var_1 = _id_0362::_id_08DF( var_1, var_4 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }
    else if ( _id_046A::_id_0BFA() || _id_046A::bot_is_bodyguarding() )
    {
        var_1 = _id_12E5();

        if ( _func_0012( self.bot_defending_override_origin_node ) )
            self._id_2AAE = self.bot_defending_override_origin_node;
        else
            self._id_2AAE = _id_046A::bot_get_node_nearest_point( self._id_0BA8 );

        if ( _func_0012( var_0 ) && _func_0012( self._id_2AAE ) )
        {
            if ( _func_01EF( var_0, self._id_2AAE, 1 ) )
                var_1 = _id_0362::_id_08DF( var_1, self._id_2AAE );
        }
    }

    if ( _func_0012( var_1 ) )
    {
        childthread _id_046A::_id_0C72( var_1 );
        childthread _id_0C18();
    }
}

_id_0C18()
{
    self notify( "bot_monitor_watch_entrances_at_goal" );
    self endon( "bot_monitor_watch_entrances_at_goal" );
    var_0 = level._id_0BDE["get_watch_node_chance"];

    for (;;)
    {
        var_1 = _func_0012( self._id_2AAE );
        var_2 = self._id_43EF;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_1 && var_3 == self._id_2AAE )
            {
                var_3._id_43EE[self._id_176D] = 0.8;
                continue;
            }

            var_3._id_43EE[self._id_176D] = 1.0;
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 3 )
        var_5 = _func_0012( var_0 );

        if ( !var_5 )
            _id_2FE7( 0.5 );

        var_6 = self._id_43EF;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_3 = var_6[var_8];

            if ( var_5 )
            {
                var_7 = self [[ var_0 ]]( var_3 );
                var_3._id_43EE[self._id_176D] *= var_7;
            }

            if ( _id_177C( var_3 ) )
                var_3._id_43EE[self._id_176D] *= 0.5;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        wait( _func_003E( 0.5, 0.75 ) );
    }
}

_id_0C19()
{
    self notify( "bot_monitor_watch_entrances_bodyguard" );
    self endon( "bot_monitor_watch_entrances_bodyguard" );

    for (;;)
    {
        var_0 = undefined;

        if ( self _meth_8354() )
        {
            var_1 = self _meth_8349();
            var_2 = self _meth_834A();

            if ( _func_0057( var_1, self._id_01A8 ) > var_2 * var_2 )
            {
                var_3 = self _meth_835F();

                if ( _func_0012( var_3 ) && var_3.size > 1 )
                    var_0 = _func_005F( ( var_3[1]._id_01A8 - self._id_01A8 ) * ( 1, 1, 0 ) );
            }
        }

        var_4 = _func_0066( self._id_0BA4._id_002F ) * ( 1, 1, 0 );
        var_4 = _func_005F( var_4 );
        var_5 = self._id_43EF;

        for ( var_11 = _func_00B7( var_5 ); _func_0012( var_11 ); var_11 = _func_00B8( var_5, var_11 ) )
        {
            var_6 = var_5[var_11];
            var_6._id_43EE[self._id_176D] = 1.0;

            if ( _func_0012( var_0 ) )
            {
                var_7 = _func_005F( ( var_6._id_01A8 - self._id_01A8 ) * ( 1, 1, 0 ) );
                var_8 = _func_005D( var_0, var_7 );

                if ( var_8 < 0 )
                    var_6._id_43EE[self._id_176D] = 0;
            }

            var_9 = var_6._id_01A8 - self._id_0BA4._id_01A8;
            var_9 = _func_005F( var_9 );
            var_10 = _func_005D( var_4, var_9 );

            if ( var_10 > 0.6 )
                var_6._id_43EE[self._id_176D] *= 0.33;
            else if ( var_10 > 0 )
                var_6._id_43EE[self._id_176D] *= 0.66;

            if ( !_id_177A( var_6 ) )
                var_6._id_43EE[self._id_176D] *= 0.5;
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
        wait( _func_003E( 0.4, 0.6 ) );
    }
}

_id_177A( var_0 )
{
    var_1 = _func_01F6( var_0 );
    var_2 = _func_005F( var_0._id_01A8 - self._id_01A8 );

    for ( var_3 = 0; var_3 < level.zonecount; var_3++ )
    {
        if ( _func_01E1( var_3, self._id_0278, "enemy_predict" ) > 0 )
        {
            if ( _func_0012( var_1 ) && var_3 == var_1 )
                return 1;
            else
            {
                var_4 = _func_005F( _func_01F5( var_3 ) - self._id_01A8 );
                var_5 = _func_005D( var_2, var_4 );

                if ( var_5 > 0.2 )
                    return 1;
            }
        }
    }

    return 0;
}

_id_2FE7( var_0 )
{
    if ( self._id_43EF.size <= 0 )
        return;

    var_1 = self._id_43EF;

    for ( var_2 = 0; var_2 < level.zonecount; var_2++ )
    {
        if ( _func_01E1( var_2, self._id_0278, "enemy_predict" ) <= 0 )
            continue;

        var_3 = _func_005F( _func_01F5( var_2 ) - self._id_01A8 );

        for ( var_4 = 0; var_4 < var_1.size; var_4++ )
        {
            var_5 = _func_01F6( var_1[var_4] );
            var_6 = _func_005F( var_1[var_4]._id_01A8 - self._id_01A8 );
            var_7 = 0;

            if ( _func_0012( var_5 ) && var_2 == var_5 )
                var_7 = 1;
            else
            {
                var_8 = _func_005D( var_6, var_3 );

                if ( var_8 > 0.2 )
                    var_7 = 1;
            }

            if ( var_7 )
            {
                var_1[var_4]._id_43EE[self._id_176D] *= var_0;
                var_1 = _id_0362::_id_08F4( var_1, var_1[var_4] );
                var_4--;
            }
        }
    }
}

_id_177C( var_0 )
{
    var_1 = _id_0BE7( self._id_0BA8 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _id_177D( var_3, var_0 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_177D( var_0, var_1 )
{
    var_2 = _func_0066( var_0._id_002F );
    var_3 = _func_005F( var_1._id_01A8 - var_0._id_01A8 );
    var_4 = _func_005D( var_2, var_3 );

    if ( var_4 > 0.6 )
        return 1;

    return 0;
}

_id_0BE7( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
    {
        if ( _func_0012( level._id_302B ) )
            var_1 = level._id_302B;
        else
            var_1 = 900;
    }

    var_2 = [];
    var_3 = _id_0BE8( var_0, var_1 );
    var_4 = var_3;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( !_func_0161( var_5 ) || var_5 _id_046A::_id_0BF6( var_0 ) )
            var_2 = _id_0362::_id_08DF( var_2, var_5 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_0BE8( var_0, var_1 )
{
    var_2 = var_1 * var_1;
    var_3 = [];

    for ( var_4 = 0; var_4 < level._id_2D14.size; var_4++ )
    {
        var_5 = level._id_2D14[var_4];

        if ( var_5 != self && _func_0012( var_5._id_0278 ) && var_5._id_0278 == self._id_0278 && _id_0454::_id_2465( var_5 ) )
        {
            if ( _func_0057( var_0, var_5._id_01A8 ) < var_2 )
                var_3 = _id_0362::_id_08DF( var_3, var_5 );
        }
    }

    return var_3;
}

_id_12E4()
{
    level endon( "game_ended" );
    self endon( "started_bot_defend_think" );
    self endon( "defend_stop" );
    self waittill( "death" );

    if ( _func_0012( self ) )
        thread _id_0BA5();
}

_id_0BA5()
{
    self notify( "defend_stop" );
    self._id_0BA7 = undefined;
    self._id_0BA8 = undefined;
    self._id_0BAA = undefined;
    self._id_0BA9 = undefined;
    self._id_0BAC = undefined;
    self._id_0BAB = undefined;
    self.bot_defending_override_origin_node = undefined;
    self._id_0BA4 = undefined;
    self._id_12E8 = undefined;
    self._id_2FA0 = undefined;
    self._id_118A = undefined;
    self._id_1189 = undefined;
    self._id_118B = undefined;
    self._id_12DB = undefined;
    self._id_12E7 = undefined;
    self _meth_8345();
    self _meth_8341( "none" );
}

_id_12DD( var_0 )
{
    var_1 = [];
    var_2 = level._id_2D14;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0278 == self._id_0278 && var_3 != self && _func_0161( var_3 ) && var_3 _id_046A::_id_0BF5() && var_3._id_118C == var_0 )
        {
            if ( var_3._id_0BAC == self._id_0BAC && _id_046A::_id_0BF6( var_3._id_0BA8 ) )
                var_1 = _id_0362::_id_08DF( var_1, var_3 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_294D()
{
    var_0 = 0;
    var_1 = 175;
    var_2 = self._id_0BA4._id_01A8;
    var_3 = 0;
    var_4 = 0;

    for (;;)
    {
        if ( !_func_0012( self._id_0BA4 ) )
            thread _id_0BA5();

        self._id_0BA8 = self._id_0BA4._id_01A8;

        if ( self _meth_834C() != "none" )
        {
            var_5 = self _meth_8349();
            var_6 = self._id_0BA4 _meth_8102();
            var_7 = _func_005A( var_6 );

            if ( var_7 > 100 )
            {
                var_0 = 0;

                if ( _func_0057( var_2, self._id_0BA4._id_01A8 ) > var_1 * var_1 )
                {
                    var_2 = self._id_0BA4._id_01A8;
                    var_4 = 1;
                    var_8 = _func_005F( var_5 - self._id_0BA4._id_01A8 );
                    var_9 = _func_005F( var_6 );

                    if ( _func_005D( var_8, var_9 ) < 0.1 )
                        self notify( "defend_force_node_recalculation" );
                }
            }
            else
            {
                var_0 += 0.05;

                if ( var_3 > 100 && var_4 )
                {
                    var_2 = self._id_0BA4._id_01A8;
                    var_4 = 0;
                }

                if ( var_0 > 0.5 )
                {
                    var_10 = _func_0057( var_5, self._id_0BA8 );

                    if ( var_10 > self._id_0BAA * self._id_0BAA )
                        self notify( "defend_force_node_recalculation" );
                }
            }

            var_3 = var_7;
        }

        wait 0.05;
    }
}

_id_18C9()
{
    var_0 = _id_0BA3();
    var_1 = _id_046A::_id_0BC1( _id_046A::defend_valid_center(), self._id_0BAA, var_0, ::_id_0B90 );

    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( var_0 ) )
        {
            var_2 = _func_005F( var_0 - var_1._id_01A8 );
            self._id_1189 = _func_0060( var_2 );
        }
        else
        {
            var_3 = _func_005F( var_1._id_01A8 - _id_046A::defend_valid_center() );
            self._id_1189 = _func_0060( var_3 );
        }

        self._id_118A = var_1;
    }
    else if ( _func_0012( var_0 ) )
        _id_0BEF( var_0, undefined );
    else
        _id_0BEF( undefined, _id_046A::defend_valid_center() );
}

_id_18CA()
{
    var_0 = _id_0BA3();
    var_1 = _id_046A::_id_0BC2( self._id_0BA9, var_0, ::_id_0B90 );

    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( var_0 ) )
        {
            var_2 = _func_005F( var_0 - var_1._id_01A8 );
            self._id_1189 = _func_0060( var_2 );
        }
        else
        {
            var_3 = _func_005F( var_1._id_01A8 - _id_046A::defend_valid_center() );
            self._id_1189 = _func_0060( var_3 );
        }

        self._id_118A = var_1;
    }
    else if ( _func_0012( var_0 ) )
        _id_0BEF( var_0, undefined );
    else
        _id_0BEF( undefined, _id_046A::defend_valid_center() );
}

_id_18CB()
{
    var_0 = _id_046A::_id_0BC0( _id_046A::defend_valid_center(), self._id_0BAA, ::_id_0B90 );

    if ( _func_0012( var_0 ) )
    {
        var_1 = _func_005F( _id_046A::defend_valid_center() - var_0._id_01A8 );
        self._id_1189 = _func_0060( var_1 );
        self._id_118A = var_0;
    }
    else
        _id_0BEF( _id_046A::defend_valid_center(), undefined );
}

_id_18C8()
{
    var_0 = _id_046A::_id_0BC3( _id_046A::defend_valid_center(), self._id_0BAA, ::_id_0B90 );

    if ( _func_0012( var_0 ) )
        self._id_118A = var_0;
    else
        _id_0BEF( undefined, _id_046A::defend_valid_center() );
}

find_defend_node_patrol()
{
    var_0 = undefined;
    var_1 = _func_0158( _id_046A::defend_valid_center(), self._id_0BAA, 0 );

    if ( _func_0012( var_1 ) && var_1.size > 0 )
        var_0 = self _meth_8353( var_1, 1 + var_1.size * 0.5, "node_traffic" );

    if ( _func_0012( var_0 ) )
        self._id_118A = var_0;
    else
        _id_0BEF( undefined, _id_046A::defend_valid_center() );
}

_id_0BEF( var_0, var_1 )
{
    if ( self._id_0BAC == "capture_zone" )
        self._id_118B = _id_046A::_id_0C25( _id_046A::defend_valid_center(), self._id_0BA9, ::_id_0B91 );
    else
        self._id_118B = _id_046A::_id_0C26( _id_046A::defend_valid_center(), self._id_0BAA, ::_id_0B91, 0.15, 0.9 );

    if ( _func_0012( var_0 ) )
    {
        var_2 = _func_005F( var_0 - self._id_118B );
        self._id_1189 = _func_0060( var_2 );
    }
    else if ( _func_0012( var_1 ) )
    {
        var_2 = _func_005F( self._id_118B - var_1 );
        self._id_1189 = _func_0060( var_2 );
    }
}

_id_0B90( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( var_0._id_029D == "Begin" || var_0._id_029D == "End" )
        return 0;

    if ( !self _meth_834F( var_0 ) )
        return 0;

    if ( _id_0B95( var_0._id_01A8, 1, 0, 0 ) )
        return 0;

    return 1;
}

_id_0B91( var_0 )
{
    if ( _id_0B95( var_0, 1, 1, 1 ) )
        return 0;

    return 1;
}

_id_0B95( var_0, var_1, var_2, var_3 )
{
    var_4 = 441;

    for ( var_5 = 0; var_5 < level._id_2D14.size; var_5++ )
    {
        var_6 = level._id_2D14[var_5];

        if ( var_6._id_0278 == self._id_0278 && var_6 != self )
        {
            if ( _func_0161( var_6 ) )
            {
                if ( var_2 )
                {
                    if ( _func_0057( var_0, var_6._id_01A8 ) < var_4 )
                        return 1;
                }

                if ( var_3 && var_6 _meth_8354() )
                {
                    var_7 = var_6 _meth_8349();

                    if ( _func_0057( var_0, var_7 ) < var_4 )
                        return 1;
                }

                continue;
            }

            if ( var_1 )
            {
                if ( _func_0057( var_0, var_6._id_01A8 ) < var_4 )
                    return 1;
            }
        }
    }

    return 0;
}

_id_0B94()
{
    var_0 = 0;

    if ( _func_0012( self._id_0BA9 ) )
    {
        var_1 = self._id_0BA9;

        for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
        {
            var_2 = var_1[var_4];
            var_3 = _func_0055( self._id_0BA8, var_2._id_01A8 );
            var_0 = _func_0049( var_3, var_0 );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }

    return var_0;
}

_id_0C63()
{
    self notify( "bot_think_tactical_goals" );
    self endon( "bot_think_tactical_goals" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self._id_3CF9 = [];

    for (;;)
    {
        if ( self._id_3CF9.size > 0 && !_id_0454::_id_246D() )
        {
            var_0 = self._id_3CF9[0];

            if ( !_func_0012( var_0._id_05C3 ) )
            {
                self notify( "start_tactical_goal" );

                if ( _func_0012( var_0._id_3B65 ) )
                    self [[ var_0._id_3B65 ]]( var_0 );

                childthread _id_43ED( var_0 );
                var_1 = "tactical";

                if ( _func_0012( var_0._id_1EE3 ) )
                    var_1 = var_0._id_1EE3;

                self _meth_8343( var_0._id_1EE1, var_0._id_1EE2, var_1, var_0._id_00F6, var_0._id_2B97 );
                var_2 = _id_046A::_id_0C6D( undefined, "stop_tactical_goal" );
                self notify( "stop_goal_aborted_watch" );

                if ( var_2 == "goal" )
                {
                    if ( _func_0012( var_0._id_05F3 ) )
                        self [[ var_0._id_05F3 ]]( var_0 );
                }

                if ( var_2 != "script_goal_changed" )
                    self _meth_8345();

                if ( _func_0012( var_0._id_16E4 ) )
                    self [[ var_0._id_16E4 ]]( var_0 );
            }

            self._id_3CF9 = _id_0362::_id_08F4( self._id_3CF9, var_0 );
        }

        wait 0.05;
    }
}

_id_43ED( var_0 )
{
    self endon( "stop_tactical_goal" );
    self endon( "stop_goal_aborted_watch" );
    wait 0.05;

    for (;;)
    {
        if ( _func_0012( var_0._id_05C3 ) || _func_0012( var_0._id_388D ) && self [[ var_0._id_388D ]]( var_0 ) )
            self notify( "stop_tactical_goal" );

        wait 0.05;
    }
}

_id_0C1B( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00E3();
    var_4._id_029D = var_0;
    var_4._id_1EE1 = var_1;

    if ( _func_0012( self._id_1442 ) && self._id_1442 )
        return;

    var_4._id_2FE8 = var_2;
    var_4._id_2B91 = var_3._id_2B91;
    var_4._id_1EE3 = var_3._id_3447;
    var_4._id_00F6 = var_3._id_3448;
    var_4._id_1EE2 = 0;

    if ( _func_0012( var_3._id_3446 ) )
        var_4._id_1EE2 = var_3._id_3446;

    var_4._id_3B65 = var_3._id_3B65;
    var_4._id_16E4 = var_3._id_16E4;
    var_4._id_388D = var_3._id_388D;
    var_4._id_05F3 = var_3._id_05F3;
    var_4._id_2B97 = var_3._id_2B97;

    for ( var_5 = 0; var_5 < self._id_3CF9.size; var_5++ )
    {
        if ( var_4._id_2FE8 > self._id_3CF9[var_5]._id_2FE8 )
            break;
    }

    for ( var_6 = self._id_3CF9.size - 1; var_6 >= var_5; var_6-- )
        self._id_3CF9[var_6 + 1] = self._id_3CF9[var_6];

    self._id_3CF9[var_5] = var_4;
}

_id_0BF0( var_0, var_1 )
{
    if ( !_func_0012( self._id_3CF9 ) )
        return 0;

    if ( _func_0012( var_0 ) )
    {
        var_2 = self._id_3CF9;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_3._id_029D == var_0 )
            {
                if ( _func_0012( var_1 ) && _func_0012( var_3._id_2B91 ) )
                    return var_3._id_2B91 == var_1;
                else
                    return 1;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        return 0;
    }
    else
        return self._id_3CF9.size > 0;
}

_id_0B79( var_0, var_1 )
{
    if ( !_func_0012( self._id_3CF9 ) )
        return;

    var_2 = self._id_3CF9;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_029D == var_0 )
        {
            if ( _func_0012( var_1 ) )
            {
                if ( _func_0012( var_3._id_2B91 ) && var_3._id_2B91 == var_1 )
                    var_3._id_05C3 = 1;

                continue;
            }

            var_3._id_05C3 = 1;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0BAF()
{
    self._id_1442 = 1;
    self._id_3CF9 = [];
}

_id_0BBA()
{
    self._id_1442 = undefined;
}
