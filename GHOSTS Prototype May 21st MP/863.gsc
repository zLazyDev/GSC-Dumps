
_id_21FD()
{
    if ( _func_001C( "scr_elevator_disabled" ) == "1" )
        return;

    var_0 = _func_00E0( "elevator_group", "targetname" );

    if ( !_func_0012( var_0 ) )
        return;

    if ( !var_0.size )
        return;

    _func_0078( &"ELEVATOR_CALL_HINT" );
    _func_0078( &"ELEVATOR_USE_HINT" );
    _func_0078( &"ELEVATOR_FLOOR_SELECT_HINT" );
    _func_0079( "elevator_floor_selector" );
    thread _id_167D();
    level._id_167F = [];
    level._id_166A = _id_1671( "scr_elevator_callbutton_link_v", "96" );
    level._id_1669 = _id_1671( "scr_elevator_callbutton_link_h", "256" );
    _id_0CFA();
    _id_2F66();
    _id_1668();

    if ( !level._id_167F.size )
        return;

    var_1 = level._id_167F;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_2 thread _id_167C();
        var_2 thread _id_167A();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    thread _id_166C();
}

_id_167D()
{
    for (;;)
    {
        level._id_1666 = _id_1670( "scr_elevator_accel", "0.2" );
        level._id_166D = _id_1670( "scr_elevator_decel", "0.2" );
        level._id_1677 = _id_1671( "scr_elevator_music", "1" );
        level._id_167B = _id_1671( "scr_elevator_speed", "96" );
        level._id_1672 = _id_1671( "scr_elevator_innerdoorspeed", "14" );
        level._id_1678 = _id_1671( "scr_elevator_outterdoorspeed", "16" );
        level._id_1679 = _id_1671( "scr_elevator_return", "0" );
        level._id_167E = _id_1671( "scr_elevator_waittime", "6" );
        level._id_1667 = _id_1671( "scr_elevator_aggressive_call", "0" );
        level._id_166C = _id_1671( "debug_elevator", "0" );

        if ( _id_0362::_id_2447() )
            level._id_1675 = _id_1671( "scr_elevator_motion_detection", "0" );
        else
            level._id_1675 = _id_1671( "scr_elevator_motion_detection", "1" );

        wait 1;
    }
}

_id_167C()
{
    _id_166F( "[A]" );
}

_id_1668()
{
    var_0 = level._id_166B;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 thread _id_2947();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_19A1( var_0 )
{
    self endon( "elevator_moving" );
    self._id_19A1 = 0;
    self._id_2CD2 = undefined;

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        self._id_19A1 = 1;
        self._id_2CD2 = var_1;
        break;
    }

    self notify( "floor_override" );
}

_id_166F( var_0 )
{
    self._id_178C = var_0;
    var_1 = _id_1B73();
    var_2 = _id_1B74();

    for (;;)
    {
        if ( self._id_178C == "[A]" )
        {
            if ( level._id_1679 && _id_1B36() != _id_1B81() )
            {
                self._id_29E6 = _id_1B81();
                thread _id_19A1( var_2 );
                _id_438B( "floor_override", level._id_167E );

                if ( self._id_19A1 && _func_0012( self._id_2CD2 ) && _func_00F1( self._id_2CD2 ) )
                    _id_1B5C( self._id_2CD2 );

                self._id_178C = "[B]";
                continue;
            }

            for (;;)
            {
                if ( self._id_29E6 == _id_1B36() )
                    var_3 = var_2 _id_1470( "trigger" );
                else
                    var_3 = "elevator_called";

                if ( _func_0014( var_3 ) && var_3 == "elevator_called" && self._id_29E6 != _id_1B36() )
                {
                    self._id_178C = "[B]";
                    break;
                }

                if ( _func_0012( var_3 ) && _func_00F1( var_3 ) && _func_00E5( var_3 ) )
                {
                    var_4 = var_3 _meth_8024( var_2 );
                    var_5 = _func_0012( var_2._id_299B ) && var_3 _meth_8024( var_2._id_299B );
                    var_6 = var_4 || var_5;

                    if ( var_6 )
                    {
                        var_7 = var_3;
                        _id_1B5C( var_7 );

                        if ( self._id_29E6 == _id_1B36() )
                            continue;

                        self._id_178C = "[B]";
                        break;
                    }
                }
            }
        }

        if ( self._id_178C == "[B]" )
        {
            thread _id_1673( var_1 );
            var_8 = _id_1B36();
            thread _id_0F5C();
            thread _id_0F5D( var_8 );
            _id_0362::_id_435E( "closed_inner_doors", "interrupted" );

            if ( self._id_1674 )
            {
                self._id_178C = "[C]";
                continue;
            }

            self._id_178C = "[D]";
            continue;
        }

        if ( self._id_178C == "[C]" )
        {
            var_8 = _id_1B36();
            thread _id_2C81();
            thread _id_2C82( var_8 );
            self waittill( "opened_floor_" + var_8 + "_outer_doors" );

            if ( self._id_1674 )
            {
                self._id_178C = "[B]";
                continue;
            }

            self._id_178C = "[A]";
            continue;
        }

        if ( self._id_178C == "[D]" )
        {
            if ( self._id_29E6 != _id_1B36() )
            {
                thread _id_1676( self._id_29E6 );
                self waittill( "elevator_moved" );
            }

            self._id_178C = "[C]";
            continue;
        }
    }
}

_id_2947()
{
    for (;;)
    {
        var_0 = _id_1470( "trigger" );
        var_1 = undefined;
        var_2 = [];
        var_3 = self._id_1646;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];
            var_1 = var_5;
            var_2 = var_4;
        }

        __asm_var_clear( 9 )
        var_6 = 0;
        var_7 = var_2;

        for ( var_10 = _func_00B7( var_7 ); _func_0012( var_10 ); var_10 = _func_00B8( var_7, var_10 ) )
        {
            var_8 = var_7[var_10];
            var_9 = var_8 _id_166E();

            if ( !level._id_1667 && !var_9 )
            {
                if ( var_8 _id_1B36() == var_1 )
                {
                    var_6 = 1;
                    var_2 = [];
                    break;
                }
            }
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 2 )
        var_11 = var_2;

        for ( var_12 = _func_00B7( var_11 ); _func_0012( var_12 ); var_12 = _func_00B8( var_11, var_12 ) )
        {
            var_8 = var_11[var_12];

            if ( var_8._id_178C == "[A]" )
            {
                var_8 _id_0D7F( var_1 );
                var_6 = 1;

                if ( !level._id_1667 )
                    break;
            }
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )

        if ( var_6 )
            self _meth_82D3( "elev_bell_ding" );
    }
}

_id_0D7F( var_0 )
{
    self._id_29E6 = var_0;
    var_1 = _id_1B74();
    var_1 notify( "trigger", "elevator_called" );

    if ( level._id_1675 )
        var_1._id_299B notify( "trigger", "elevator_called" );
}

_id_1B5C( var_0 )
{
    var_1 = _id_1BC1();

    if ( var_1.size == 2 )
    {
        var_2 = _id_1B36();
        self._id_29E6 = !var_2;
        return;
    }

    var_0 _meth_8119( "elevator_floor_selector" );
    var_0 _meth_8132( "player_current_floor", _id_1B36() );

    for (;;)
    {
        var_0 waittill( "menuresponse", var_3, var_4 );

        if ( var_3 == "elevator_floor_selector" )
        {
            if ( var_4 != "none" )
                self._id_29E6 = _func_0045( var_4 );

            break;
        }
    }
}

_id_1673( var_0 )
{
    self notify( "interrupt_watch" );
    level notify( "elevator_interior_button_pressed" );
    self endon( "interrupt_watch" );
    self endon( "elevator_moving" );
    self._id_1674 = 0;
    wait 0.5;
    var_0 waittill( "trigger", var_1 );
    self notify( "interrupted" );
    self._id_1674 = 1;
}

_id_166E()
{
    var_0 = _id_1B77();
    var_1 = var_0._id_01A8;
    var_2 = 1;
    var_3 = _id_1BC1();

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = self._id_1646["floor" + var_6 + "_pos"];

        if ( var_1 == var_5 )
        {
            self._id_1646["current_floor"] = var_6;
            var_2 = 0;
        }
    }

    __asm_var_clear( 3 )
    return var_2;
}

_id_167A()
{
    var_0 = _id_1B79();

    if ( level._id_1677 && _func_0012( var_0 ) )
        var_0 _meth_82DE( "elev_musak_loop" );

    thread _id_26A8( "closing_inner_doors" );
    thread _id_26A8( "opening_inner_doors" );
    thread _id_26A8( "closed_inner_doors" );
    thread _id_26A8( "opened_inner_doors" );
    var_1 = _id_1BC1();

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        thread _id_26A8( "closing_floor_" + var_3 + "_outer_doors" );
        thread _id_26A8( "opening_floor_" + var_3 + "_outer_doors" );
        thread _id_26A8( "closed_floor_" + var_3 + "_outer_doors" );
        thread _id_26A8( "opened_floor_" + var_3 + "_outer_doors" );
    }

    __asm_var_clear( 2 )
    thread _id_26A8( "interrupted" );
    thread _id_26A8( "elevator_moving" );
    thread _id_26A8( "elevator_moved" );
}

_id_26A8( var_0 )
{
    for (;;)
    {
        self waittill( var_0 );
        var_1 = _id_1B77();

        if ( _func_006C( var_0, "closing_" ) )
            var_1 _meth_82D3( "elev_door_close" );

        if ( _func_006C( var_0, "opening_" ) )
            var_1 _meth_82D3( "elev_door_open" );

        if ( var_0 == "elevator_moving" )
        {
            var_1 _meth_82D3( "elev_run_start" );
            var_1 _meth_82DE( "elev_run_loop" );
        }

        if ( var_0 == "interrupted" )
            var_1 _meth_82D3( "elev_door_interupt" );

        if ( var_0 == "elevator_moved" )
        {
            var_1 _meth_8026( "elev_run_loop" );
            var_1 _meth_82D3( "elev_run_end" );
            var_1 _meth_82D3( "elev_bell_ding" );
        }
    }
}

_id_2F66()
{
    var_0 = level._id_167F;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];
        var_1._id_29E6 = var_1 _id_1B36();
        var_2 = var_1 _id_1BC1();

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_1 _id_1B36() != var_4 )
                var_1 thread _id_0F5D( var_4 );
        }

        __asm_var_clear( 3 )
    }

    __asm_var_clear( 5 )
}

_id_1676( var_0 )
{
    self notify( "elevator_moving" );
    self endon( "elevator_moving" );
    var_1 = _id_1B77();
    var_2 = self._id_1646["floor" + var_0 + "_pos"] - var_1._id_01A8;
    var_3 = level._id_167B;
    var_4 = _func_0047( _func_0055( self._id_1646["floor" + var_0 + "_pos"], var_1._id_01A8 ) );
    var_5 = var_4 / var_3;
    var_1 _meth_8165( var_1._id_01A8 + var_2, var_5, var_5 * level._id_1666, var_5 * level._id_166D );
    var_6 = _id_1B71();

    for ( var_9 = _func_00B7( var_6 ); _func_0012( var_9 ); var_9 = _func_00B8( var_6, var_9 ) )
    {
        var_7 = var_6[var_9];
        var_8 = var_7._id_01A8 + var_2;

        if ( !_func_006C( var_7._id_0061, "trigger_" ) )
        {
            var_7 _meth_8165( var_8, var_5, var_5 * level._id_1666, var_5 * level._id_166D );
            continue;
        }

        var_7._id_01A8 = var_8;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    _id_437B( var_1, self._id_1646["floor" + var_0 + "_pos"] );
    self notify( "elevator_moved" );
}

_id_0F5C()
{
    self notify( "closing_inner_doors" );
    self endon( "closing_inner_doors" );
    self endon( "opening_inner_doors" );
    var_0 = _id_1B75();
    var_1 = _id_1B7B();
    var_2 = _id_1B77();
    var_3 = _id_1B72();
    var_4 = ( var_3[0], var_3[1], var_2._id_01A8[2] );
    var_5 = level._id_1672;
    var_6 = _func_0047( _func_0055( var_0._id_01A8, var_4 ) );
    var_7 = var_6 / var_5;
    var_0 _meth_8165( var_4, var_7, var_7 * 0.1, var_7 * 0.25 );
    var_1 _meth_8165( var_4, var_7, var_7 * 0.1, var_7 * 0.25 );
    _id_437B( var_0, var_4, var_1, var_4 );
    self notify( "closed_inner_doors" );
}

_id_2C81()
{
    self notify( "opening_inner_doors" );
    self endon( "opening_inner_doors" );
    var_0 = _id_1B75();
    var_1 = _id_1B7B();
    var_2 = _id_1B77();
    var_3 = _id_1B76();
    var_4 = _id_1B7C();
    var_5 = ( var_3[0], var_3[1], var_2._id_01A8[2] );
    var_6 = ( var_4[0], var_4[1], var_2._id_01A8[2] );
    var_7 = level._id_1672;
    var_8 = _func_0047( _func_0055( var_5, var_6 ) * 0.5 );
    var_9 = var_8 / var_7 * 0.5;
    var_0 _meth_8165( var_5, var_9, var_9 * 0.1, var_9 * 0.25 );
    var_1 _meth_8165( var_6, var_9, var_9 * 0.1, var_9 * 0.25 );
    _id_437B( var_0, var_5, var_1, var_6 );
    self notify( "opened_inner_doors" );
}

_id_0F5D( var_0 )
{
    self notify( "closing_floor_" + var_0 + "_outer_doors" );
    self endon( "closing_floor_" + var_0 + "_outer_doors" );
    self endon( "opening_floor_" + var_0 + "_outer_doors" );
    var_1 = _id_1BC2( var_0 );
    var_2 = _id_1BC4( var_0 );
    var_3 = _id_1BC3( var_0 );
    var_4 = _id_1BBF( var_0 );
    var_5 = level._id_1678;
    var_6 = _func_0047( _func_0055( var_3, var_4 ) );
    var_7 = var_6 / var_5;
    var_1 _meth_8165( var_4, var_7, var_7 * 0.1, var_7 * 0.25 );
    var_2 _meth_8165( var_4, var_7, var_7 * 0.1, var_7 * 0.25 );
    _id_437B( var_1, var_4, var_2, var_4 );
    self notify( "closed_floor_" + var_0 + "_outer_doors" );
}

_id_2C82( var_0 )
{
    level notify( "elevator_doors_opening" );
    self notify( "opening_floor_" + var_0 + "_outer_doors" );
    self endon( "opening_floor_" + var_0 + "_outer_doors" );
    var_1 = _id_1BC2( var_0 );
    var_2 = _id_1BC4( var_0 );
    var_3 = _id_1BC3( var_0 );
    var_4 = _id_1BC5( var_0 );
    var_5 = _id_1BBF( var_0 );
    var_6 = level._id_1678;
    var_7 = _func_0047( _func_0055( var_3, var_5 ) );
    var_8 = var_7 / var_6 * 0.5;
    var_1 _meth_8165( var_3, var_8, var_8 * 0.1, var_8 * 0.25 );
    var_2 _meth_8165( var_4, var_8, var_8 * 0.1, var_8 * 0.25 );
    _id_437B( var_1, var_3, var_2, var_4 );
    self notify( "opened_floor_" + var_0 + "_outer_doors" );
}

_id_0CFA()
{
    var_0 = _func_00E0( "elevator_group", "targetname" );
    var_1 = _func_00E0( "elevator_housing", "targetname" );
    var_2 = _func_00E0( "elevator_doorset", "targetname" );
    var_3 = var_0;

    for ( var_35 = _func_00B7( var_3 ); _func_0012( var_35 ); var_35 = _func_00B8( var_3, var_35 ) )
    {
        var_4 = var_3[var_35];
        var_5 = _func_00DF( var_4._id_0275, "targetname" );
        var_6 = [];
        var_6[0] = _func_0048( var_4._id_01A8[0], var_5._id_01A8[0] );
        var_6[1] = _func_0049( var_4._id_01A8[0], var_5._id_01A8[0] );
        var_6[2] = _func_0048( var_4._id_01A8[1], var_5._id_01A8[1] );
        var_6[3] = _func_0049( var_4._id_01A8[1], var_5._id_01A8[1] );
        var_7 = _func_00E3();
        var_7._id_1646["id"] = level._id_167F.size;
        var_7._id_1646["housing"] = [];
        var_7._id_1646["housing"]["mainframe"] = [];
        var_8 = var_1;

        for ( var_15 = _func_00B7( var_8 ); _func_0012( var_15 ); var_15 = _func_00B8( var_8, var_15 ) )
        {
            var_9 = var_8[var_15];

            if ( var_9 _id_23E7( var_6 ) )
            {
                var_7._id_1646["housing"]["mainframe"][var_7._id_1646["housing"]["mainframe"].size] = var_9;

                if ( var_9._id_0061 == "script_model" )
                    continue;

                if ( var_9._id_0063 == "light" )
                    continue;

                var_10 = _func_00DF( var_9._id_0275, "targetname" );
                var_7._id_1646["housing"]["left_door"] = var_10;
                var_7._id_1646["housing"]["left_door_opened_pos"] = var_10._id_01A8;
                var_11 = _func_00DF( var_10._id_0275, "targetname" );
                var_7._id_1646["housing"]["right_door"] = var_11;
                var_7._id_1646["housing"]["right_door_opened_pos"] = var_11._id_01A8;
                var_12 = ( var_10._id_01A8 - var_11._id_01A8 ) * ( 0.5, 0.5, 0.5 ) + var_11._id_01A8;
                var_7._id_1646["housing"]["door_closed_pos"] = var_12;
                var_13 = _func_00DF( var_11._id_0275, "targetname" );
                var_7._id_1646["housing"]["door_trigger"] = var_13;
                var_14 = _func_00DF( var_13._id_0275, "targetname" );
                var_7._id_1646["housing"]["inside_trigger"] = var_14;
                var_14 _id_2775();
                var_14._id_299B = _func_002D( "trigger_radius", var_9._id_01A8, 0, 64, 128 );
            }
        }

        __asm_var_clear( 12 )
        __asm_var_clear( 10 )
        var_7._id_1646["outer_doorset"] = [];
        var_16 = var_2;

        for ( var_23 = _func_00B7( var_16 ); _func_0012( var_23 ); var_23 = _func_00B8( var_16, var_23 ) )
        {
            var_17 = var_16[var_23];

            if ( var_17 _id_23E7( var_6 ) )
            {
                var_18 = _func_0012( var_17._id_01F4 ) && var_17._id_01F4 == "closed_for_lighting";
                var_19 = var_7._id_1646["outer_doorset"].size;
                var_7._id_1646["outer_doorset"][var_19] = [];
                var_7._id_1646["outer_doorset"][var_19]["door_closed_pos"] = var_17._id_01A8;
                var_20 = _func_00DF( var_17._id_0275, "targetname" );
                var_7._id_1646["outer_doorset"][var_19]["left_door"] = var_20;
                var_7._id_1646["outer_doorset"][var_19]["left_door_opened_pos"] = var_20._id_01A8;
                var_21 = _func_00DF( var_20._id_0275, "targetname" );
                var_7._id_1646["outer_doorset"][var_19]["right_door"] = var_21;
                var_7._id_1646["outer_doorset"][var_19]["right_door_opened_pos"] = var_21._id_01A8;

                if ( var_18 )
                {
                    var_22 = var_17._id_01A8 - var_20._id_01A8;
                    var_17._id_01A8 = var_20._id_01A8;
                    var_20._id_01A8 += var_22;
                    var_21._id_01A8 -= var_22;
                    var_7._id_1646["outer_doorset"][var_19]["door_closed_pos"] = var_17._id_01A8;
                    var_7._id_1646["outer_doorset"][var_19]["left_door_opened_pos"] = var_20._id_01A8;
                    var_7._id_1646["outer_doorset"][var_19]["right_door_opened_pos"] = var_21._id_01A8;
                }
            }
        }

        __asm_var_clear( 9 )
        __asm_var_clear( 7 )

        for ( var_24 = 0; var_24 < var_7._id_1646["outer_doorset"].size - 1; var_24++ )
        {
            for ( var_25 = 0; var_25 < var_7._id_1646["outer_doorset"].size - 1 - var_24; var_25++ )
            {
                if ( var_7._id_1646["outer_doorset"][var_25 + 1]["door_closed_pos"][2] < var_7._id_1646["outer_doorset"][var_25]["door_closed_pos"][2] )
                {
                    var_26 = var_7._id_1646["outer_doorset"][var_25]["left_door"];
                    var_27 = var_7._id_1646["outer_doorset"][var_25]["left_door_opened_pos"];
                    var_28 = var_7._id_1646["outer_doorset"][var_25]["right_door"];
                    var_29 = var_7._id_1646["outer_doorset"][var_25]["right_door_opened_pos"];
                    var_30 = var_7._id_1646["outer_doorset"][var_25]["door_closed_pos"];
                    var_7._id_1646["outer_doorset"][var_25]["left_door"] = var_7._id_1646["outer_doorset"][var_25 + 1]["left_door"];
                    var_7._id_1646["outer_doorset"][var_25]["left_door_opened_pos"] = var_7._id_1646["outer_doorset"][var_25 + 1]["left_door_opened_pos"];
                    var_7._id_1646["outer_doorset"][var_25]["right_door"] = var_7._id_1646["outer_doorset"][var_25 + 1]["right_door"];
                    var_7._id_1646["outer_doorset"][var_25]["right_door_opened_pos"] = var_7._id_1646["outer_doorset"][var_25 + 1]["right_door_opened_pos"];
                    var_7._id_1646["outer_doorset"][var_25]["door_closed_pos"] = var_7._id_1646["outer_doorset"][var_25 + 1]["door_closed_pos"];
                    var_7._id_1646["outer_doorset"][var_25 + 1]["left_door"] = var_26;
                    var_7._id_1646["outer_doorset"][var_25 + 1]["left_door_opened_pos"] = var_27;
                    var_7._id_1646["outer_doorset"][var_25 + 1]["right_door"] = var_28;
                    var_7._id_1646["outer_doorset"][var_25 + 1]["right_door_opened_pos"] = var_29;
                    var_7._id_1646["outer_doorset"][var_25 + 1]["door_closed_pos"] = var_30;
                }
            }
        }

        var_31 = [];
        var_32 = var_7._id_1646["outer_doorset"];

        for ( var_24 = _func_00B7( var_32 ); _func_0012( var_24 ); var_24 = _func_00B8( var_32, var_24 ) )
        {
            var_33 = var_32[var_24];
            var_34 = var_7 _id_1B77();
            var_31 = ( var_34._id_01A8[0], var_34._id_01A8[1], var_33["door_closed_pos"][2] );
            var_7._id_1646["floor" + var_24 + "_pos"] = var_31;

            if ( var_34._id_01A8 == var_31 )
            {
                var_7._id_1646["initial_floor"] = var_24;
                var_7._id_1646["current_floor"] = var_24;
            }
        }

        __asm_var_clear( 3 )
        level._id_167F[level._id_167F.size] = var_7;
        var_4 _meth_802B();
        var_5 _meth_802B();
    }

    __asm_var_clear( 17 )
    __asm_var_clear( 0 )
    var_36 = var_2;

    for ( var_37 = _func_00B7( var_36 ); _func_0012( var_37 ); var_37 = _func_00B8( var_36, var_37 ) )
    {
        var_17 = var_36[var_37];
        var_17 _meth_802B();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    _id_0CF0();

    if ( !level._id_1675 )
        _id_376C();

    var_38 = level._id_167F;

    for ( var_44 = _func_00B7( var_38 ); _func_0012( var_44 ); var_44 = _func_00B8( var_38, var_44 ) )
    {
        var_39 = var_38[var_44];
        var_40 = var_39 _id_1B7A();

        if ( _func_0012( var_40 ) && var_40.size )
        {
            var_41 = var_40;

            for ( var_43 = _func_00B7( var_41 ); _func_0012( var_43 ); var_43 = _func_00B8( var_41, var_43 ) )
            {
                var_42 = var_41[var_43];
                var_42 _meth_808B( 0.75 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_0CF0()
{
    level._id_166B = _func_00E0( "elevator_call", "targetname" );
    var_0 = level._id_166B;

    for ( var_13 = _func_00B7( var_0 ); _func_0012( var_13 ); var_13 = _func_00B8( var_0, var_13 ) )
    {
        var_1 = var_0[var_13];
        var_1._id_1646 = [];
        var_2 = ( 0, 0, var_1._id_01A8[2] );
        var_3 = ( var_1._id_01A8[0], var_1._id_01A8[1], 0 );
        var_4 = [];
        var_5 = level._id_167F;

        for ( var_12 = _func_00B7( var_5 ); _func_0012( var_12 ); var_12 = _func_00B8( var_5, var_12 ) )
        {
            var_6 = var_5[var_12];
            var_7 = var_6 _id_1BC1();

            for ( var_11 = _func_00B7( var_7 ); _func_0012( var_11 ); var_11 = _func_00B8( var_7, var_11 ) )
            {
                var_8 = var_7[var_11];
                var_9 = ( 0, 0, var_6._id_1646["floor" + var_11 + "_pos"][2] );
                var_10 = ( var_6._id_1646["floor" + var_11 + "_pos"][0], var_6._id_1646["floor" + var_11 + "_pos"][1], 0 );

                if ( _func_0047( _func_0055( var_2, var_9 ) ) <= level._id_166A )
                {
                    if ( _func_0047( _func_0055( var_3, var_10 ) ) <= level._id_1669 )
                    {
                        var_4[var_4.size] = var_6;
                        var_1._id_1646[var_11] = var_4;
                    }
                }
            }

            __asm_var_clear( 6 )
        }

        __asm_var_clear( 8 )
        var_1 _id_2775();
        var_1._id_299B = _func_002D( "trigger_radius", var_1._id_01A8 + ( 0, 0, -32 ), 0, 32, 64 );
    }

    __asm_var_clear( 13 )
    __asm_var_clear( 0 )
}

_id_376C()
{
    var_0 = level._id_167F;

    for ( var_5 = _func_00B7( var_0 ); _func_0012( var_5 ); var_5 = _func_00B8( var_0, var_5 ) )
    {
        var_1 = var_0[var_5];
        var_2 = var_1 _id_1B74();
        var_3 = var_1 _id_1BC1();
        var_4 = var_3.size;
        var_2 _meth_803D( "HINT_NOICON" );

        if ( var_4 > 2 )
        {
            var_2 _meth_803E( &"ELEVATOR_FLOOR_SELECT_HINT" );
            continue;
        }

        var_2 _meth_803E( &"ELEVATOR_USE_HINT" );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    var_6 = level._id_166B;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];
        var_7 _meth_803D( "HINT_NOICON" );
        var_7 _meth_803E( &"ELEVATOR_CALL_HINT" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2775()
{
    self._id_16C4 = 1;
    _id_1446();
}

_id_1470( var_0 )
{
    _id_16BD();

    if ( level._id_1675 )
        self._id_299B waittill( var_0, var_1 );
    else
        self waittill( var_0, var_1 );

    _id_1446();
    return var_1;
}

_id_16BD()
{
    if ( !self._id_16C4 )
    {
        self._id_16C4 = 1;
        self._id_01A8 += ( 0, 0, 10000 );

        if ( _func_0012( self._id_299B ) )
            self._id_299B._id_01A8 += ( 0, 0, 10000 );
    }
}

_id_1446()
{
    self notify( "disable_trigger" );

    if ( self._id_16C4 )
        thread _id_1447();
}

_id_1447()
{
    self endon( "disable_trigger" );
    self._id_16C4 = 0;
    wait 1.5;
    self._id_01A8 += ( 0, 0, -10000 );

    if ( _func_0012( self._id_299B ) )
        self._id_299B._id_01A8 += ( 0, 0, -10000 );
}

_id_1BC0( var_0 )
{
    return self._id_1646["outer_doorset"][var_0];
}

_id_1BC1()
{
    return self._id_1646["outer_doorset"];
}

_id_1BBF( var_0 )
{
    return self._id_1646["outer_doorset"][var_0]["door_closed_pos"];
}

_id_1BC2( var_0 )
{
    return self._id_1646["outer_doorset"][var_0]["left_door"];
}

_id_1BC4( var_0 )
{
    return self._id_1646["outer_doorset"][var_0]["right_door"];
}

_id_1BC3( var_0 )
{
    return self._id_1646["outer_doorset"][var_0]["left_door_opened_pos"];
}

_id_1BC5( var_0 )
{
    return self._id_1646["outer_doorset"][var_0]["right_door_opened_pos"];
}

_id_1B71()
{
    var_0 = [];
    var_1 = _id_1B73();
    var_2 = _id_1B74();
    var_3 = var_2._id_299B;
    var_4 = _id_1B75();
    var_5 = _id_1B7B();
    var_0[var_0.size] = var_1;
    var_0[var_0.size] = var_2;
    var_0[var_0.size] = var_4;
    var_0[var_0.size] = var_5;

    if ( _func_0012( var_3 ) )
        var_0[var_0.size] = var_3;

    var_6 = _id_1B78();
    var_7 = var_6;

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];
        var_0[var_0.size] = var_8;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_10 = _id_1B7A();
    var_11 = var_10;

    for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
    {
        var_12 = var_11[var_13];
        var_0[var_0.size] = var_12;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_1B77()
{
    var_0 = self._id_1646["housing"]["mainframe"];
    var_1 = undefined;
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0061 != "script_model" && var_3._id_0063 != "light" )
            var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1B78()
{
    var_0 = self._id_1646["housing"]["mainframe"];
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0061 == "script_model" )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1B7A()
{
    var_0 = self._id_1646["housing"]["mainframe"];
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0063 == "light" )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1B79()
{
    var_0 = _id_1B78();
    var_1 = undefined;
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_01F4 ) && var_3._id_01F4 == "play_musak" )
            var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1B73()
{
    return self._id_1646["housing"]["door_trigger"];
}

_id_1B74()
{
    return self._id_1646["housing"]["inside_trigger"];
}

_id_1B72()
{
    return self._id_1646["housing"]["door_closed_pos"];
}

_id_1B75()
{
    return self._id_1646["housing"]["left_door"];
}

_id_1B7B()
{
    return self._id_1646["housing"]["right_door"];
}

_id_1B76()
{
    return self._id_1646["housing"]["left_door_opened_pos"];
}

_id_1B7C()
{
    return self._id_1646["housing"]["right_door_opened_pos"];
}

_id_1B36()
{
    var_0 = _id_166E();
    return self._id_1646["current_floor"];
}

_id_1B81()
{
    return self._id_1646["initial_floor"];
}

_id_437B( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_2 ) && !_func_0012( var_3 ) )
    {
        var_2 = var_0;
        var_3 = var_1;
    }

    for (;;)
    {
        var_4 = var_0._id_01A8;
        var_5 = var_2._id_01A8;

        if ( var_4 == var_1 && var_5 == var_3 )
            break;

        wait 0.05;
    }
}

_id_23E7( var_0 )
{
    var_1 = self._id_01A8[0];
    var_2 = self._id_01A8[1];
    var_3 = var_0[0];
    var_4 = var_0[1];
    var_5 = var_0[2];
    var_6 = var_0[3];
    return var_1 >= var_3 && var_1 <= var_4 && var_2 >= var_5 && var_2 <= var_6;
}

_id_23E9( var_0 )
{
    var_1 = self._id_01A8[0];
    var_2 = self._id_01A8[1];
    var_3 = var_0[0];
    var_4 = var_0[1];
    var_5 = var_0[2];
    var_6 = var_0[3];
    var_7 = ( var_3 + var_4 ) / 2;
    var_8 = ( var_5 + var_6 ) / 2;
    var_9 = _func_0047( _func_0055( ( var_3, var_5, 0 ), ( var_7, var_8, 0 ) ) );
    return _func_0047( _func_0055( ( var_1, var_2, 0 ), ( var_7, var_8, 0 ) ) ) < var_9;
}

_id_438B( var_0, var_1 )
{
    self endon( var_0 );
    wait( var_1 );
}

_id_1671( var_0, var_1 )
{
    return _func_0045( _id_1670( var_0, var_1 ) );
}

_id_1670( var_0, var_1 )
{
    if ( _func_001C( var_0 ) != "" )
        return _func_001E( var_0 );
    else
    {
        _func_0017( var_0, var_1 );
        return var_1;
    }
}

_id_166C()
{
    if ( !level._id_166C )
        return;

    for (;;)
    {
        if ( level._id_166C != 2 )
            continue;

        var_0 = level._id_167F;

        for ( var_7 = _func_00B7( var_0 ); _func_0012( var_7 ); var_7 = _func_00B8( var_0, var_7 ) )
        {
            var_1 = var_0[var_7];
            var_2 = var_1 _id_1B77();
            var_3 = var_1 _id_1B79();
            var_4 = var_1._id_1646["outer_doorset"];

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
                var_5 = var_4[var_6];

            __asm_var_clear( 13 )
        }

        __asm_var_clear( 17 )
        var_8 = level._id_166B;

        for ( var_17 = _func_00B7( var_8 ); _func_0012( var_17 ); var_17 = _func_00B8( var_8, var_17 ) )
        {
            var_9 = var_8[var_17];
            var_10 = var_9._id_1646;

            for ( var_16 = _func_00B7( var_10 ); _func_0012( var_16 ); var_16 = _func_00B8( var_10, var_16 ) )
            {
                var_5 = var_10[var_16];
                var_11 = 0;
                var_12 = var_5;

                for ( var_15 = _func_00B7( var_12 ); _func_0012( var_15 ); var_15 = _func_00B8( var_12, var_15 ) )
                {
                    var_13 = var_12[var_15];
                    var_11++;
                    var_14 = var_9._id_01A8 + ( 0, 0, var_11 * -4 );
                }

                __asm_var_clear( 5 )
            }

            __asm_var_clear( 7 )
        }

        __asm_var_clear( 9 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}
