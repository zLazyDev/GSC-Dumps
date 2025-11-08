
_id_275E()
{
    if ( _func_001C( "r_reflectionProbeGenerate" ) == "1" )
        return;

    level thread _id_348A();
    level._id_348B = [];
    level._id_348B["move_time"] = 5;
    level._id_348B["accel_time"] = 0;
    level._id_348B["decel_time"] = 0;
    level._id_348B["wait_time"] = 0;
    level._id_348B["delay_time"] = 0;
    level._id_348B["usable"] = 0;
    level._id_348B["unresolved_collisions"] = 3;
    level._id_348B["hintstring"] = "activate";
    _id_3484( "activate", &"MP_ACTIVATE_MOVER" );
    _id_3485( "none", "" );
    level._id_3495 = [];
    _id_0362::_id_4341();
    var_0 = [];
    var_1 = _id_3489();
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_0 = _id_0362::_id_08E1( var_0, _func_00E0( var_3, "classname" ) );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_0362::_id_0908( var_0, ::_id_3491 );
}

_id_3489()
{
    return [ "script_model_mover", "script_brushmodel_mover" ];
}

_id_3492()
{
    if ( _func_0012( self._id_3483 ) )
        return self._id_3483;

    var_0 = _id_3489();
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( self._id_0061 == var_2 )
        {
            self._id_3483 = 1;
            return 1;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_348A()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2EB0();
    }
}

_id_2EB0()
{
    self endon( "death" );
    self endon( "disconnect" );
    self._id_029E = undefined;
    thread _id_2EAF();

    for (;;)
    {
        while ( !_func_0012( self._id_029E ) )
            wait 0.05;

        var_0 = 0;

        while ( _func_0012( self._id_029E ) )
        {
            var_0++;
            var_1 = self._id_029E _id_348E();

            if ( var_0 > var_1 )
            {
                var_2 = self _meth_807B();
                var_3 = self._id_029E _meth_807B();
                _id_0454::_id_0571();
            }

            self._id_029E = undefined;
            wait 0.05;
        }
    }
}

_id_348E()
{
    if ( !_func_0012( self._id_2D0D ) )
        return -1;

    if ( !_func_0012( self._id_2D0D["unresolved_collisions"] ) )
        return 3;

    return self._id_2D0D["unresolved_collisions"];
}

_id_2EAF()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "unresolved_collision", var_0 );

        if ( self _meth_8153() )
            continue;

        if ( var_0 _id_348E() < 0 )
            continue;

        self._id_029E = var_0;
    }
}

_id_3484( var_0, var_1 )
{
    if ( !_func_0012( level._id_348F ) )
        level._id_348F = [];

    level._id_348F[var_0] = var_1;
}

_id_3485( var_0, var_1 )
{
    if ( !_func_0012( level._id_3496 ) )
        level._id_3496 = [];

    level._id_3496[var_0] = var_1;
}

_id_3491()
{
    if ( !_func_0012( self._id_0275 ) )
        return;

    self._id_3483 = 1;
    self._id_29F4 = 0;
    self._id_2CAC = self;
    self._id_414A = [];
    self._id_269B = [];
    var_0 = _id_0362::_id_1E09( self._id_0275, "targetname" );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_0012( var_2._id_01F4 ) )
            continue;

        switch ( var_2._id_01F4 )
        {
            case "origin":
                if ( !_func_0012( var_2._id_002F ) )
                    var_2._id_002F = ( 0, 0, 0 );

                self._id_2CAC = _func_002D( "script_model", var_2._id_01A8 );
                self._id_2CAC._id_002F = var_2._id_002F;
                self._id_2CAC _meth_802C( "tag_origin" );
                self._id_2CAC _meth_800F( self );
                break;
            default:
                break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = _func_00E0( self._id_0275, "targetname" );
    var_5 = var_4;

    for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
    {
        var_2 = var_5[var_6];

        if ( !_func_0012( var_2._id_01F4 ) )
            continue;

        switch ( var_2._id_01F4 )
        {
            case "use_trigger_link":
                var_2 _meth_8013();
                var_2 _meth_800F( self );
            case "use_trigger":
                var_2 _id_3499();
                thread _id_34A0( var_2 );
                self._id_414A[self._id_414A.size] = var_2;
                break;
            case "link":
                var_2 _meth_800F( self );
                self._id_269B[self._id_269B.size] = var_2;
                break;
            default:
                break;
        }
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    thread _id_3499();
    thread _id_3490();
    thread _id_349B();
    thread _id_3487( self );
    thread _id_3494();
    var_7 = self._id_414A;

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];
        _id_349E( var_8, 1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_34A0( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger" );

        if ( var_0._id_1EE4.size > 0 )
        {
            self notify( "new_path" );
            thread _id_3494( var_0 );
            continue;
        }

        self notify( "trigger" );
    }
}

_id_3493( var_0 )
{
    if ( _func_0012( level._id_3495[var_0] ) )
    {
        self notify( "new_path" );
        self._id_1EE4 = [ level._id_3495[var_0] ];
        thread _id_3494();
    }
}

_id_081E( var_0 )
{
    return ( _func_0052( var_0[0] ), _func_0052( var_0[1] ), _func_0052( var_0[2] ) );
}

_id_3499()
{
    if ( _func_0012( self._id_2D12 ) && self._id_2D12 )
        return;

    self._id_2D12 = 1;
    self._id_1EE4 = [];
    self._id_29CE = [];
    self._id_265B = [];
    var_0 = [];
    var_1 = [];

    if ( _func_0012( self._id_0275 ) )
    {
        var_0 = _id_0362::_id_1E09( self._id_0275, "targetname" );
        var_1 = _func_00E0( self._id_0275, "targetname" );
    }

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = var_0[var_2];

        if ( !_func_0012( var_3._id_01F4 ) )
            var_3._id_01F4 = "goal";

        switch ( var_3._id_01F4 )
        {
            case "ignore":
                if ( _func_0012( var_3._id_0275 ) )
                {
                    var_4 = _id_0362::_id_1E09( var_3._id_0275, "targetname" );
                    var_5 = var_4;

                    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
                    {
                        var_6 = var_5[var_7];
                        var_0[var_0.size] = var_6;
                    }

                    __asm_var_clear( 2 )
                    __asm_var_clear( 0 )
                }

                break;
            case "goal":
                var_3 _id_3490();
                var_3 _id_3499();
                self._id_1EE4[self._id_1EE4.size] = var_3;

                if ( _func_0012( var_3._id_2D0D["name"] ) )
                    level._id_3495[var_3._id_2D0D["name"]] = var_3;

                break;
            case "level_notify":
                if ( _func_0012( var_3._id_34BE ) )
                    self._id_265B[self._id_265B.size] = var_3;

                break;
            default:
                break;
        }
    }

    var_8 = var_1;

    for ( var_11 = _func_00B7( var_8 ); _func_0012( var_11 ); var_11 = _func_00B8( var_8, var_11 ) )
    {
        var_9 = var_8[var_11];

        if ( var_9 _id_3492() )
        {
            self._id_29CE[self._id_29CE.size] = var_9;
            continue;
        }

        if ( !_func_0012( var_9._id_01F4 ) )
            continue;

        var_10 = _func_0070( var_9._id_01F4, "_" );

        if ( var_10.size != 3 || var_10[1] != "on" )
            continue;

        switch ( var_10[0] )
        {
            case "delete":
                thread _id_3488( var_9, ::_meth_802B, var_10[2] );
                break;
            case "hide":
                thread _id_3488( var_9, ::_meth_82E8, var_10[2] );
                break;
            case "show":
                var_9 _meth_82E8();
                thread _id_3488( var_9, ::_meth_82E7, var_10[2] );
                break;
            case "triggerHide":
            case "triggerhide":
                thread _id_348C( var_9, _id_0362::_id_3EF7, var_10[2] );
                break;
            case "triggerShow":
            case "triggershow":
                var_9 _id_0362::_id_3EF7();
                thread _id_348C( var_9, _id_0362::_id_3EF9, var_10[2] );
                break;
            default:
                break;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_348C( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( var_2 );
        var_0 [[ var_1 ]]();
    }
}

_id_3488( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( var_2 );
        var_0 call [[ var_1 ]]();
    }
}

_id_349F()
{
    _id_0362::_id_3EF9();
}

_id_3494( var_0 )
{
    self endon( "death" );
    self endon( "new_path" );

    if ( !_func_0012( var_0 ) )
        var_0 = self;

    while ( var_0._id_1EE4.size != 0 )
    {
        var_1 = _id_0362::_id_30A9( var_0._id_1EE4 );
        var_2 = self;
        var_2 _id_3487( var_1 );

        if ( _func_0012( var_2._id_2D0D["delay_till"] ) )
            level waittill( var_2._id_2D0D["delay_till"] );

        if ( _func_0012( var_2._id_2D0D["delay_till_trigger"] ) && var_2._id_2D0D["delay_till_trigger"] )
            self waittill( "trigger" );

        if ( var_2._id_2D0D["delay_time"] > 0 )
            wait( var_2._id_2D0D["delay_time"] );

        var_3 = var_2._id_2D0D["move_time"];
        var_4 = var_2._id_2D0D["accel_time"];
        var_5 = var_2._id_2D0D["decel_time"];
        var_6 = 0;
        var_7 = 0;
        var_8 = _func_0069( var_1._id_01A8, var_1._id_002F, self._id_2CAC._id_01A8, self._id_2CAC._id_002F, self._id_01A8, self._id_002F );

        if ( var_2._id_01A8 != var_1._id_01A8 )
        {
            if ( _func_0012( var_2._id_2D0D["move_speed"] ) )
            {
                var_9 = _func_0055( var_2._id_01A8, var_1._id_01A8 );
                var_3 = var_9 / var_2._id_2D0D["move_speed"];
            }

            if ( _func_0012( var_2._id_2D0D["accel_frac"] ) )
                var_4 = var_2._id_2D0D["accel_frac"] * var_3;

            if ( _func_0012( var_2._id_2D0D["decel_frac"] ) )
                var_5 = var_2._id_2D0D["decel_frac"] * var_3;

            var_2 _meth_8165( var_8["origin"], var_3, var_4, var_5 );
            var_10 = var_1._id_265B;

            for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
            {
                var_11 = var_10[var_12];
                thread _id_349A( var_11._id_01A8, var_11._id_34BE, self._id_01A8, var_1._id_01A8 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            var_6 = 1;
        }

        if ( _id_081E( var_8["angles"] ) != _id_081E( var_2._id_002F ) )
        {
            var_2 _meth_816C( var_8["angles"], var_3, var_4, var_5 );
            var_7 = 1;
        }

        var_13 = var_2._id_29CE;

        for ( var_15 = _func_00B7( var_13 ); _func_0012( var_15 ); var_15 = _func_00B8( var_13, var_15 ) )
        {
            var_14 = var_13[var_15];
            var_14 notify( "trigger" );
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 2 )
        var_0 notify( "depart" );
        var_2 _id_3486( 0 );
        self._id_29F4 = 1;

        if ( _func_0012( var_2._id_2D0D["move_time_offset"] ) && var_2._id_2D0D["move_time_offset"] + var_3 > 0 )
            wait( var_2._id_2D0D["move_time_offset"] + var_3 );
        else if ( var_6 )
            self waittill( "movedone" );
        else if ( var_7 )
            self waittill( "rotatedone" );
        else
            wait( var_3 );

        self._id_29F4 = 0;
        self notify( "move_end" );
        var_1 notify( "arrive" );

        if ( _func_0012( var_2._id_2D0D["solid"] ) )
        {
            if ( var_2._id_2D0D["solid"] )
                var_2 _meth_8175();
            else
                var_2 _meth_8176();
        }

        var_16 = var_1._id_29CE;

        for ( var_17 = _func_00B7( var_16 ); _func_0012( var_17 ); var_17 = _func_00B8( var_16, var_17 ) )
        {
            var_14 = var_16[var_17];
            var_14 notify( "trigger" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )

        if ( _func_0012( var_2._id_2D0D["wait_till"] ) )
            level waittill( var_2._id_2D0D["wait_till"] );

        if ( var_2._id_2D0D["wait_time"] > 0 )
            wait( var_2._id_2D0D["wait_time"] );

        var_2 _id_3486( 1 );
        var_0 = var_1;
    }
}

_id_349A( var_0, var_1, var_2, var_3 )
{
    self endon( "move_end" );
    var_4 = self;
    var_5 = _func_005F( var_3 - var_2 );

    for (;;)
    {
        var_6 = _func_005F( var_0 - var_4._id_01A8 );

        if ( _func_005D( var_5, var_6 ) <= 0 )
            break;

        wait 0.05;
    }

    level notify( var_1 );
}

_id_3490()
{
    self._id_2D0D = [];

    if ( !_func_0012( self._id_002F ) )
        self._id_002F = ( 0, 0, 0 );

    self._id_002F = _id_081E( self._id_002F );
    _id_3497( self._id_34BE );
}

_id_3497( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = "";

    var_1 = _func_0070( var_0, ";" );
    var_2 = var_1;

    for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
    {
        var_3 = var_2[var_7];
        var_4 = _func_0070( var_3, "=" );

        if ( var_4.size != 2 )
            continue;

        if ( var_4[1] == "undefined" || var_4[1] == "default" )
        {
            self._id_2D0D[var_4[0]] = undefined;
            continue;
        }

        switch ( var_4[0] )
        {
            case "move_time_offset":
            case "decel_frac":
            case "accel_frac":
            case "move_speed":
            case "delay_time":
            case "wait_time":
            case "decel_time":
            case "accel_time":
            case "move_time":
                self._id_2D0D[var_4[0]] = _id_3498( var_4[1] );
                break;
            case "wait_till":
            case "delay_till":
            case "hintstring":
            case "name":
                self._id_2D0D[var_4[0]] = var_4[1];
                break;
            case "delay_till_trigger":
            case "unresolved_collisions":
            case "usable":
            case "solid":
                self._id_2D0D[var_4[0]] = _func_0045( var_4[1] );
                break;
            case "script_params":
                var_5 = var_4[1];
                var_6 = level._id_3496[var_5];

                if ( _func_0012( var_6 ) )
                    _id_3497( var_6 );

                break;
            default:
                break;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_3498( var_0 )
{
    var_1 = 0;
    var_2 = _func_0070( var_0, "," );

    if ( var_2.size == 1 )
        var_1 = _func_0046( var_2[0] );
    else if ( var_2.size == 2 )
    {
        var_3 = _func_0046( var_2[0] );
        var_4 = _func_0046( var_2[1] );

        if ( var_3 >= var_4 )
            var_1 = var_3;
        else
            var_1 = _func_003E( var_3, var_4 );
    }

    return var_1;
}

_id_3487( var_0 )
{
    var_1 = var_0._id_2D0D;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        _id_349D( var_3, var_2 );
    }

    __asm_var_clear( 2 )
    _id_349C();
}

_id_349D( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        return;

    if ( var_0 == "usable" && _func_0012( var_1 ) )
        _id_349E( self, var_1 );

    self._id_2D0D[var_0] = var_1;
}

_id_3486( var_0 )
{
    if ( self._id_2D0D["usable"] )
        _id_349E( self, var_0 );

    var_1 = self._id_414A;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        _id_349E( var_2, var_0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_349E( var_0, var_1 )
{
    if ( var_1 )
    {
        var_0 _meth_803B();
        var_0 _meth_803D( "HINT_ACTIVATE" );
        var_0 _meth_803E( level._id_348F[self._id_2D0D["hintstring"]] );
    }
    else
        var_0 _meth_803C();
}

_id_349B()
{
    self._id_2D0E = [];
    var_0 = self._id_2D0D;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        self._id_2D0E[var_2] = var_1;
    }

    __asm_var_clear( 2 )
}

_id_349C()
{
    var_0 = level._id_348B;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !_func_0012( self._id_2D0D[var_2] ) )
            _id_349D( var_2, var_1 );
    }

    __asm_var_clear( 2 )

    if ( _func_0012( self._id_2D0E ) )
    {
        var_3 = self._id_2D0E;

        for ( var_2 = _func_00B7( var_3 ); _func_0012( var_2 ); var_2 = _func_00B8( var_3, var_2 ) )
        {
            var_1 = var_3[var_2];

            if ( !_func_0012( self._id_2D0D[var_2] ) )
                _id_349D( var_2, var_1 );
        }

        __asm_var_clear( 0 )
    }
}

_id_348D( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    self waittill( "touching_platform", var_1 );
    _func_007E( _id_0362::_id_1CD0( "airdrop_crate_destroy" ), self._id_01A8 );

    if ( var_0 )
        self _meth_802B();

    return var_1;
}
