
_id_10F7( var_0, var_1 )
{
    var_2 = _func_00E3();

    if ( !_func_0012( level._id_110B ) )
        level._id_110B = [];

    level._id_110B[level._id_110B.size] = var_2;
    var_2._id_41B2 = [];
    var_2._id_41B2["type"] = var_0;
    var_2._id_41B2["fxid"] = var_1;
    var_2._id_41B2["angles"] = ( 0, 0, 0 );
    var_2._id_41B2["origin"] = ( 0, 0, 0 );
    var_2._id_15B5 = 1;

    if ( _func_0012( var_1 ) && _func_0012( level._id_1109 ) )
    {
        var_3 = level._id_1109[var_1];

        if ( !_func_0012( var_3 ) )
            var_3 = [];

        var_3[var_3.size] = var_2;
        level._id_1109[var_1] = var_3;
    }

    return var_2;
}

_id_1D2B()
{
    return 0.5;
}

_id_1D6E()
{
    return -15;
}

_id_1CBE()
{
    return 0;
}

_id_1CF3()
{
    return 0.75;
}

_id_1CF2()
{
    return 2;
}

_id_111D()
{
    var_0 = _func_00E3();

    if ( !_func_0012( level._id_110B ) )
        level._id_110B = [];

    level._id_110B[level._id_110B.size] = var_0;
    var_0._id_41B2 = [];
    var_0._id_41B2["type"] = "soundfx";
    var_0._id_41B2["fxid"] = "No FX";
    var_0._id_41B2["soundalias"] = "nil";
    var_0._id_41B2["angles"] = ( 0, 0, 0 );
    var_0._id_41B2["origin"] = ( 0, 0, 0 );
    var_0._id_41B2["server_culled"] = 1;

    if ( _func_001C( "serverCulledSounds" ) != "1" )
        var_0._id_41B2["server_culled"] = 0;

    var_0._id_15B5 = 1;
    return var_0;
}

_id_1115()
{
    var_0 = _id_111D();
    var_0._id_41B2["type"] = "soundfx_interval";
    var_0._id_41B2["delay_min"] = _id_1CF3();
    var_0._id_41B2["delay_max"] = _id_1CF2();
    return var_0;
}

_id_1121()
{
    var_0 = _func_00E3();

    if ( !_func_0012( level._id_110B ) )
        level._id_110B = [];

    level._id_110B[level._id_110B.size] = var_0;
    var_0._id_41B2 = [];
    var_0._id_41B2["type"] = "exploder";
    var_0._id_41B2["fxid"] = "No FX";
    var_0._id_41B2["soundalias"] = "nil";
    var_0._id_41B2["loopsound"] = "nil";
    var_0._id_41B2["angles"] = ( 0, 0, 0 );
    var_0._id_41B2["origin"] = ( 0, 0, 0 );
    var_0._id_41B2["exploder"] = 1;
    var_0._id_41B2["flag"] = "nil";
    var_0._id_41B2["exploder_type"] = "normal";
    var_0._id_15B5 = 1;
    return var_0;
}

_id_10F9( var_0, var_1 )
{
    var_2 = _id_0362::_id_10F8( var_0 );
    var_2._id_41B2["exploder"] = var_1;
    return var_2;
}

_id_1128()
{
    var_0 = _func_00E3();
    level._id_110B[level._id_110B.size] = var_0;
    var_0._id_41B2 = [];
    var_0._id_41B2["origin"] = ( 0, 0, 0 );
    var_0._id_41B2["reactive_radius"] = 200;
    var_0._id_41B2["fxid"] = "No FX";
    var_0._id_41B2["type"] = "reactive_fx";
    var_0._id_41B2["soundalias"] = "nil";
    return var_0;
}

_id_3646( var_0, var_1 )
{
    self._id_41B2["origin"] = var_0;
    self._id_41B2["angles"] = var_1;
}

_id_3615()
{
    self._id_41B2["up"] = _func_0064( self._id_41B2["angles"] );
    self._id_41B2["forward"] = _func_0066( self._id_41B2["angles"] );
}

_id_1100()
{
    _func_0077( "black" );
    level._id_0505 = _func_00E3();
    level._id_0505._id_00FC = _func_002D( "script_origin", ( 0, 0, 0 ) );
    level._id_0505._id_00FC._id_1A6E = _func_007D( "fx/explosions/grenadeexp_default" );
    level._id_0505._id_00FC._id_39BB = "grenade_explode_default";
    level._id_0505._id_00FC._id_01D6 = 256;

    if ( level._id_29F8 )
        _id_1F6A( "painter_mp" );
    else
        _id_1F6A( "painter" );

    _id_0362::_id_1943( "createfx_saving" );
    _id_0362::_id_1943( "createfx_started" );

    if ( !_func_0012( level._id_10FB ) )
        level._id_10FB = [];

    level._id_1105 = 0;
    level notify( "createfx_common_done" );
}

_id_2245()
{
    level._id_0505._id_3572 = 0;
    level._id_0505._id_3570 = 0;
    level._id_0505._id_3571 = 0;
    level._id_0505._id_3573 = 0;
    level._id_0505._id_3574 = 0;
    level._id_0505._id_3575 = 0;
    level._id_0505._id_356C = [];
    level._id_0505._id_356D = [];
    level._id_0505._id_30C9 = 1;
    level._id_0505._id_3958 = 0;
    level._id_0505._id_0A2A = 0;
    level._id_0505._id_3560 = 0;
    level._id_0505._id_2E96 = _func_001E( "g_speed" );
    _id_364A();
}

_id_2248()
{
    level._id_0505._id_26EA = [];
    level._id_0505._id_26EA["escape"] = 1;
    level._id_0505._id_26EA["BUTTON_LSHLDR"] = 1;
    level._id_0505._id_26EA["BUTTON_RSHLDR"] = 1;
    level._id_0505._id_26EA["mouse1"] = 1;
    level._id_0505._id_26EA["ctrl"] = 1;
}

_id_2230()
{
    var_0 = [];
    var_0["loopfx"]["selected"] = ( 1, 1, 0.2 );
    var_0["loopfx"]["highlighted"] = ( 0.4, 0.95, 1 );
    var_0["loopfx"]["default"] = ( 0.3, 0.8, 1 );
    var_0["oneshotfx"]["selected"] = ( 1, 1, 0.2 );
    var_0["oneshotfx"]["highlighted"] = ( 0.4, 0.95, 1 );
    var_0["oneshotfx"]["default"] = ( 0.3, 0.8, 1 );
    var_0["exploder"]["selected"] = ( 1, 1, 0.2 );
    var_0["exploder"]["highlighted"] = ( 1, 0.2, 0.2 );
    var_0["exploder"]["default"] = ( 1, 0.1, 0.1 );
    var_0["rainfx"]["selected"] = ( 1, 1, 0.2 );
    var_0["rainfx"]["highlighted"] = ( 0.95, 0.4, 0.95 );
    var_0["rainfx"]["default"] = ( 0.78, 0, 0.73 );
    var_0["soundfx"]["selected"] = ( 1, 1, 0.2 );
    var_0["soundfx"]["highlighted"] = ( 0.5, 1, 0.75 );
    var_0["soundfx"]["default"] = ( 0.2, 0.9, 0.2 );
    var_0["soundfx_interval"]["selected"] = ( 1, 1, 0.2 );
    var_0["soundfx_interval"]["highlighted"] = ( 0.5, 1, 0.75 );
    var_0["soundfx_interval"]["default"] = ( 0.2, 0.9, 0.2 );
    var_0["reactive_fx"]["selected"] = ( 1, 1, 0.2 );
    var_0["reactive_fx"]["highlighted"] = ( 0.5, 1, 0.75 );
    var_0["reactive_fx"]["default"] = ( 0.2, 0.9, 0.2 );
    level._id_0505._id_0FA4 = var_0;
}

_id_110D()
{
    waittillframeend;
    wait 0.05;

    if ( !_func_0012( level._id_0514 ) )
        level._id_0514 = [];

    if ( _func_001C( "createfx_map" ) == "" )
    {

    }
    else if ( _func_001C( "createfx_map" ) == _id_0362::_id_1C0E() )
        [[ level._id_1A60 ]]();

    _id_2231();
    _id_035A::_id_2249();
    _id_2242();
    _id_2272();
    _id_2231();
    _id_2245();
    _id_2248();
    _id_2230();

    if ( _func_001C( "createfx_use_f4" ) == "" )
    {

    }

    if ( _func_001C( "createfx_no_autosave" ) == "" )
    {

    }

    level._id_1101 = 1;
    level._id_2561 = undefined;
    level._id_0D41 = [];
    var_0 = ( 0, 0, 0 );
    _id_0362::_id_1945( "createfx_started" );

    if ( !level._id_29F8 )
        var_0 = level._id_01C2._id_01A8;

    var_1 = undefined;
    level._id_1A85 = 0;
    _id_035A::_id_36EA( "none" );
    level._id_1108 = 0;
    var_2 = _func_00ED();
    var_2._id_02D0 = -120;
    var_2._id_02D1 = 200;
    var_2._id_00E2 = 0;
    var_2 _meth_82AD( "black", 250, 160 );
    var_2._id_0028 = 0;
    level._id_1104 = 0;
    var_3 = level._id_110B;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_4 _id_2F6A();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    thread _id_158F();
    var_6 = undefined;
    thread _id_10FD();

    for (;;)
    {
        var_7 = 0;
        var_8 = _func_0065( level._id_01C2 _meth_8104() );
        var_9 = _func_0066( level._id_01C2 _meth_8104() );
        var_10 = _func_0064( level._id_01C2 _meth_8104() );
        var_11 = 0.85;
        var_12 = var_9 * 750;
        level._id_110A = _func_0030( level._id_01C2 _meth_8023(), level._id_01C2 _meth_8023() + var_12, 0, undefined );
        var_13 = undefined;
        level._id_0D3F = [];
        level._id_0D3D = [];
        _id_2FED();
        var_14 = _id_0D3C( "ctrl", "BUTTON_LSHLDR" );
        var_15 = _id_0D3B( "mouse1", "BUTTON_A" );
        var_16 = _id_0D3C( "mouse1", "BUTTON_A" );
        _id_035A::_id_10B6();
        var_17 = "F5";

        if ( _func_001D( "createfx_use_f4" ) )
            var_17 = "F4";

        if ( _id_0D3B( var_17 ) )
        {

        }

        if ( _func_001D( "scr_createfx_dump" ) )
            _id_1AD9();

        if ( _id_0D3B( "F2" ) )
            _id_3E15();

        if ( _id_0D3B( "ins" ) )
            _id_22E1();

        if ( _id_0D3B( "del" ) )
            _id_1319();

        if ( _id_0D3B( "escape" ) )
            _id_0F2B();

        if ( _id_0D3B( "space" ) )
            _id_3644();

        if ( _id_0D3B( "u" ) )
            _id_3561();

        _id_293E();

        if ( !var_14 && _id_0D3B( "g" ) )
        {
            _id_355F( "exploder" );
            _id_355F( "flag" );
        }

        if ( _id_0D3C( "h", "F1" ) )
        {
            _id_38CC();
            wait 0.05;
            continue;
        }

        if ( _id_0D3B( "BUTTON_LSTICK" ) )
            _id_1022();

        if ( _id_0D3B( "BUTTON_RSTICK" ) )
            _id_2D1F();

        if ( var_14 )
        {
            if ( _id_0D3B( "c" ) )
                _id_1022();

            if ( _id_0D3B( "v" ) )
                _id_2D1F();

            if ( _id_0D3B( "g" ) )
                _id_39F2();
        }

        if ( _func_0012( level._id_0505._id_356E ) )
            _id_035A::_id_2878();

        for ( var_18 = 0; var_18 < level._id_110B.size; var_18++ )
        {
            var_4 = level._id_110B[var_18];
            var_19 = _func_005F( var_4._id_41B2["origin"] - level._id_01C2._id_01A8 + ( 0, 0, 55 ) );
            var_20 = _func_005D( var_9, var_19 );

            if ( var_20 < var_11 )
                continue;

            var_11 = var_20;
            var_13 = var_4;
        }

        level._id_1A80 = var_13;

        if ( _func_0012( var_13 ) )
        {
            if ( _func_0012( var_1 ) )
            {
                if ( var_1 != var_13 )
                {
                    if ( !_id_175F( var_1 ) )
                        var_1 thread _id_176B();

                    if ( !_id_175F( var_13 ) )
                        var_13 thread _id_176C();
                }
            }
            else if ( !_id_175F( var_13 ) )
                var_13 thread _id_176C();
        }

        _id_278A( var_13, var_15, var_16, var_14, var_8 );
        var_7 = _id_1F7C( var_7 );
        wait 0.05;

        if ( var_7 )
            _id_40A4();

        if ( !level._id_29F8 )
            var_0 = [[ level._id_1A61 ]]( var_0 );

        var_1 = var_13;

        if ( _id_2573( var_6 ) )
        {
            level._id_1657 = 0;
            _id_0F2B();
            _id_035A::_id_36EA( "none" );
        }

        if ( level._id_0505._id_356D.size )
        {
            var_6 = level._id_0505._id_356D[level._id_0505._id_356D.size - 1];
            continue;
        }

        var_6 = undefined;
    }
}

_id_293E()
{
    var_0 = 0;
    var_1 = _id_0D3C( "ctrl" );

    if ( _id_0D3C( "." ) )
    {
        if ( var_1 )
        {
            if ( level._id_0505._id_2E96 < 190 )
                level._id_0505._id_2E96 = 190;
            else
                level._id_0505._id_2E96 += 10;
        }
        else
            level._id_0505._id_2E96 += 5;

        var_0 = 1;
    }
    else if ( _id_0D3C( "," ) )
    {
        if ( var_1 )
        {
            if ( level._id_0505._id_2E96 > 190 )
                level._id_0505._id_2E96 = 190;
            else
                level._id_0505._id_2E96 -= 10;
        }
        else
            level._id_0505._id_2E96 -= 5;

        var_0 = 1;
    }

    if ( var_0 )
    {
        level._id_0505._id_2E96 = _func_0050( level._id_0505._id_2E96, 5, 500 );
        [[ level._id_1A5F ]]();
        _id_364A();
    }
}

_id_364A()
{
    if ( !_func_0012( level._id_0505._id_2E98 ) )
    {
        var_0 = _func_00ED();
        var_0._id_0020 = "right";
        var_0._id_00E2 = 1;
        var_0._id_00DB = 1.2;
        var_0._id_0028 = 0.2;
        var_0._id_02D0 = 320;
        var_0._id_02D1 = 420;
        var_1 = _func_00ED();
        var_1._id_0020 = "left";
        var_1._id_00E2 = 1;
        var_1._id_00DB = 1.2;
        var_1._id_0028 = 0.2;
        var_1._id_02D0 = 320;
        var_1._id_02D1 = 420;
        var_0._id_213B = var_1;
        level._id_0505._id_2E98 = var_0;
    }

    level._id_0505._id_2E98._id_213B _meth_82B8( level._id_0505._id_2E96 );
}

_id_3E15()
{
    level._id_1101 = !level._id_1101;
}

_id_22E1()
{
    _id_035A::_id_36EA( "creation" );
    level._id_1657 = 0;
    _id_0F21();
    _id_3617( "Pick effect type to create:" );
    _id_3617( "1. One Shot FX" );
    _id_3617( "2. Looping FX" );
    _id_3617( "3. Looping sound" );
    _id_3617( "4. Exploder" );
    _id_3617( "5. One Shot Sound" );
    _id_3617( "6. Reactive Sound" );
    _id_3617( "(c) Cancel >" );
    _id_3617( "(x) Exit >" );
}

_id_278A( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !level._id_1101 )
        return;

    if ( level._id_0505._id_3560 )
    {
        level._id_0505._id_3560 = 0;
        var_0 = undefined;
    }
    else if ( _id_3562() )
        var_0 = undefined;

    for ( var_5 = 0; var_5 < level._id_110B.size; var_5++ )
    {
        var_6 = level._id_110B[var_5];

        if ( !var_6._id_15B5 )
            continue;

        var_7 = _func_001E( "createfx_scaleid" );

        if ( _func_0012( var_0 ) && var_6 == var_0 )
        {
            if ( !_id_035A::_id_176A() )
                _id_035A::_id_1475( var_6 );

            if ( var_1 )
            {
                var_8 = _id_21DF( var_5 );
                level._id_1108 = !var_8;

                if ( !var_3 )
                {
                    var_9 = level._id_0505._id_356D.size;
                    _id_0F1D();

                    if ( var_8 && var_9 == 1 )
                        _id_3563( var_5, var_6 );
                }

                _id_3E16( var_5, var_6 );
            }
            else if ( var_2 )
            {
                if ( var_3 )
                {
                    if ( level._id_1108 )
                        _id_3563( var_5, var_6 );

                    if ( !level._id_1108 )
                        _id_135C( var_5, var_6 );
                }
            }

            var_10 = "highlighted";
        }
        else
            var_10 = "default";

        if ( _id_21DF( var_5 ) )
            var_10 = "selected";

        var_6 _id_1107( var_10, var_7, var_4 );
    }
}

_id_1107( var_0, var_1, var_2 )
{
    if ( self._id_3DBF > 0 )
    {
        var_3 = _id_1BDD();
        var_4 = var_2 * ( var_3.size * -2.93 );
        var_5 = level._id_0505._id_0FA4[self._id_41B2["type"]][var_0];

        if ( _func_0012( self._id_2373 ) )
            var_5 = ( 1, 0.5, 0 );

        if ( _func_0012( self._id_41B2["reactive_radius"] ) )
            return;
    }
}

_id_1BDD()
{
    switch ( self._id_41B2["type"] )
    {
        case "reactive_fx":
            return "reactive: " + self._id_41B2["soundalias"];
        default:
            return self._id_41B2["fxid"];
    }
}

_id_3561()
{
    level._id_1657 = 0;
    _id_0F21();
    _id_035A::_id_36EA( "select_by_name" );
    _id_035A::_id_1592();
}

_id_1F7C( var_0 )
{
    if ( level._id_0505._id_356D.size > 0 )
    {
        var_0 = _id_356B( var_0 );

        if ( !_id_11A4( "selected_ents" ) )
        {
            _id_2A6A( "selected_ents" );
            _id_3662( "Selected Ent Mode" );
            _id_3662( "Mode:", "move" );
            _id_3662( "Rate:", level._id_0505._id_30C9 );
            _id_3662( "Snap2Normal:", level._id_0505._id_3958 );
        }

        if ( level._id_0505._id_0A2A && level._id_0505._id_356D.size > 0 )
        {
            _id_3662( "Mode:", "rotate" );
            thread [[ level._id_1A62 ]]();

            if ( _id_0D3B( "enter", "p" ) )
                _id_3210();

            if ( _id_0D3B( "v" ) )
                _id_101E();

            for ( var_1 = 0; var_1 < level._id_0505._id_356D.size; var_1++ )
                level._id_0505._id_356D[var_1] _id_1588();

            if ( level._id_3573 != 0 || level._id_3575 != 0 || level._id_3574 != 0 )
                var_0 = 1;
        }
        else
        {
            _id_3662( "Mode:", "move" );
            var_2 = _id_1BEF();

            for ( var_1 = 0; var_1 < level._id_0505._id_356D.size; var_1++ )
            {
                var_3 = level._id_0505._id_356D[var_1];

                if ( _func_0012( var_3._id_0182 ) )
                    continue;

                var_3 _id_158E();
                var_3._id_41B2["origin"] += var_2;
            }

            if ( _func_0055( ( 0, 0, 0 ), var_2 ) > 0 )
                var_0 = 1;
        }
    }
    else
        _id_0F2D();

    return var_0;
}

_id_356B( var_0 )
{
    if ( _id_0D3B( "shift", "BUTTON_X" ) )
        _id_3E14();

    _id_293F();

    if ( _id_0D3B( "s" ) )
        _id_3E17();

    if ( _id_0D3B( "end", "l" ) )
    {
        _id_1602();
        var_0 = 1;
    }

    if ( _id_0D3B( "tab", "BUTTON_RSHLDR" ) )
    {
        _id_29A6();
        var_0 = 1;
    }

    return var_0;
}

_id_293F()
{
    var_0 = _id_0D3C( "shift" );
    var_1 = _id_0D3C( "ctrl" );

    if ( _id_0D3B( "=" ) )
    {
        if ( var_0 )
            level._id_0505._id_30C9 += 1;
        else if ( var_1 )
        {
            if ( level._id_0505._id_30C9 < 1 )
                level._id_0505._id_30C9 = 1;
            else
                level._id_0505._id_30C9 += 10;
        }
        else
            level._id_0505._id_30C9 += 0.1;
    }
    else if ( _id_0D3B( "-" ) )
    {
        if ( var_0 )
            level._id_0505._id_30C9 -= 1;
        else if ( var_1 )
        {
            if ( level._id_0505._id_30C9 > 1 )
                level._id_0505._id_30C9 = 1;
            else
                level._id_0505._id_30C9 = 0.1;
        }
        else
            level._id_0505._id_30C9 -= 0.1;
    }

    level._id_0505._id_30C9 = _func_0050( level._id_0505._id_30C9, 0.1, 100 );
    _id_3662( "Rate:", level._id_0505._id_30C9 );
}

_id_3E14()
{
    level._id_0505._id_0A2A = !level._id_0505._id_0A2A;
}

_id_3E17()
{
    level._id_0505._id_3958 = !level._id_0505._id_3958;
    _id_3662( "Snap2Normal:", level._id_0505._id_3958 );
}

_id_101E()
{
    level notify( "new_ent_selection" );

    for ( var_0 = 0; var_0 < level._id_0505._id_356D.size; var_0++ )
    {
        var_1 = level._id_0505._id_356D[var_0];
        var_1._id_41B2["angles"] = level._id_0505._id_356D[level._id_0505._id_356D.size - 1]._id_41B2["angles"];
        var_1 _id_3615();
    }

    _id_40A4();
}

_id_3210()
{
    level notify( "new_ent_selection" );

    for ( var_0 = 0; var_0 < level._id_0505._id_356D.size; var_0++ )
    {
        var_1 = level._id_0505._id_356D[var_0];
        var_1._id_41B2["angles"] = ( 0, 0, 0 );
        var_1 _id_3615();
    }

    _id_40A4();
}

_id_2573( var_0 )
{
    if ( _func_0012( var_0 ) )
    {
        if ( !_id_035A::_id_176A() )
            return 1;
    }
    else
        return _id_035A::_id_176A();

    return var_0 != level._id_0505._id_356D[level._id_0505._id_356D.size - 1];
}

_id_1602()
{
    for ( var_0 = 0; var_0 < level._id_0505._id_356D.size; var_0++ )
    {
        var_1 = level._id_0505._id_356D[var_0];
        var_2 = _func_0030( var_1._id_41B2["origin"], var_1._id_41B2["origin"] + ( 0, 0, -2048 ), 0, undefined );
        var_1._id_41B2["origin"] = var_2["position"];
    }
}

_id_3644()
{
    level notify( "createfx_exploder_reset" );
    var_0 = [];

    for ( var_1 = 0; var_1 < level._id_0505._id_356D.size; var_1++ )
    {
        var_2 = level._id_0505._id_356D[var_1];

        if ( _func_0012( var_2._id_41B2["exploder"] ) )
            var_0[var_2._id_41B2["exploder"]] = 1;
    }

    var_3 = _func_00B6( var_0 );

    for ( var_1 = 0; var_1 < var_3.size; var_1++ )
        _id_0362::_id_1800( var_3[var_1] );
}

_id_158F()
{
    var_0 = 0;

    if ( _func_001D( "createfx_drawdist" ) == 0 )
    {

    }

    for (;;)
    {
        var_1 = _func_001D( "createfx_drawdist" );
        var_1 *= var_1;

        for ( var_2 = 0; var_2 < level._id_110B.size; var_2++ )
        {
            var_3 = level._id_110B[var_2];
            var_3._id_15B5 = _func_0057( level._id_01C2._id_01A8, var_3._id_41B2["origin"] ) <= var_1;
            var_0++;

            if ( var_0 > 100 )
            {
                var_0 = 0;
                wait 0.05;
            }
        }

        if ( level._id_110B.size == 0 )
            wait 0.05;
    }
}

_id_10FD()
{
    _func_0019( "createfx_autosave_time", "300" );

    for (;;)
    {
        wait( _func_001D( "createfx_autosave_time" ) );
        _id_0362::_id_1951( "createfx_saving" );

        if ( _func_001D( "createfx_no_autosave" ) )
            continue;

        _id_1AD9( 1 );
    }
}

_id_32AC( var_0, var_1 )
{
    level endon( "new_ent_selection" );
    var_2 = 0.1;

    for ( var_3 = 0; var_3 < var_2 * 20; var_3++ )
    {
        if ( level._id_3573 != 0 )
            var_0 _meth_8170( level._id_3573 );
        else if ( level._id_3575 != 0 )
            var_0 _meth_8171( level._id_3575 );
        else
            var_0 _meth_8172( level._id_3574 );

        wait 0.05;
        var_0 _id_1588();

        for ( var_4 = 0; var_4 < level._id_0505._id_356D.size; var_4++ )
        {
            var_5 = level._id_0505._id_356D[var_4];

            if ( _func_0012( var_5._id_0182 ) )
                continue;

            var_5._id_41B2["origin"] = var_1[var_4]._id_01A8;
            var_5._id_41B2["angles"] = var_1[var_4]._id_002F;
        }
    }
}

_id_1319()
{
    if ( level._id_1104 )
    {
        _id_31B8();
        return;
    }

    _id_131B();
}

_id_31B8()
{
    if ( !_func_0012( level._id_0505._id_356E ) )
        return;

    var_0 = level._id_0505._id_2C9F[level._id_0505._id_356E]["name"];

    for ( var_1 = 0; var_1 < level._id_110B.size; var_1++ )
    {
        var_2 = level._id_110B[var_1];

        if ( !_id_175F( var_2 ) )
            continue;

        var_2 _id_31B4( var_0 );
    }

    _id_40A4();
    _id_0F2B();
}

_id_31B4( var_0 )
{
    self._id_41B2[var_0] = undefined;
}

_id_131B()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < level._id_110B.size; var_1++ )
    {
        var_2 = level._id_110B[var_1];

        if ( _id_175F( var_2 ) )
        {
            if ( _func_0012( var_2._id_2722 ) )
                var_2._id_2722 _meth_802B();

            var_2 notify( "stop_loop" );
            continue;
        }

        var_0[var_0.size] = var_2;
    }

    level._id_110B = var_0;
    level._id_0505._id_356C = [];
    level._id_0505._id_356D = [];
    _id_0F21();
}

_id_29A6()
{
    var_0 = level._id_110A["position"];

    if ( level._id_0505._id_356D.size <= 0 )
        return;

    var_1 = _id_1B15( level._id_0505._id_356D );
    var_2 = var_1 - var_0;

    for ( var_3 = 0; var_3 < level._id_0505._id_356D.size; var_3++ )
    {
        var_4 = level._id_0505._id_356D[var_3];

        if ( _func_0012( var_4._id_0182 ) )
            continue;

        var_4._id_41B2["origin"] -= var_2;

        if ( level._id_0505._id_3958 )
        {
            if ( _func_0012( level._id_110A["normal"] ) )
                var_4._id_41B2["angles"] = _func_0060( level._id_110A["normal"] );
        }
    }
}

_id_3565()
{
    _id_3563( level._id_110B.size - 1, level._id_110B[level._id_110B.size - 1] );
}

_id_355F( var_0 )
{
    var_1 = [];
    var_2 = level._id_0505._id_356D;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];

        if ( !_func_0012( var_3._id_41B2[var_0] ) )
            continue;

        var_4 = var_3._id_41B2[var_0];
        var_1[var_4] = 1;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_6 = var_1;

    for ( var_4 = _func_00B7( var_6 ); _func_0012( var_4 ); var_4 = _func_00B8( var_6, var_4 ) )
    {
        var_7 = var_6[var_4];
        var_8 = level._id_110B;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_3 = var_8[var_9];

            if ( _id_21DF( var_9 ) )
                continue;

            if ( !_func_0012( var_3._id_41B2[var_0] ) )
                continue;

            if ( var_3._id_41B2[var_0] != var_4 )
                continue;

            _id_3563( var_9, var_3 );
        }

        __asm_var_clear( 1 )
    }

    __asm_var_clear( 3 )
    _id_40A4();
}

_id_1022()
{
    if ( level._id_0505._id_356D.size <= 0 )
        return;

    var_0 = [];

    for ( var_1 = 0; var_1 < level._id_0505._id_356D.size; var_1++ )
    {
        var_2 = level._id_0505._id_356D[var_1];
        var_3 = _func_00E3();
        var_3._id_41B2 = var_2._id_41B2;
        var_3 _id_2F6A();
        var_0[var_0.size] = var_3;
    }

    level._id_3C1C = var_0;
}

_id_2F6A()
{
    self._id_3DBF = 0;
    self._id_15B5 = 1;
}

_id_2D1F()
{
    if ( !_func_0012( level._id_3C1C ) )
        return;

    _id_0F1D();

    for ( var_0 = 0; var_0 < level._id_3C1C.size; var_0++ )
        _id_0619( level._id_3C1C[var_0] );

    _id_29A6();
    _id_40A4();
    level._id_3C1C = [];
    _id_1022();
}

_id_0619( var_0 )
{
    level._id_110B[level._id_110B.size] = var_0;
    _id_3565();
}

_id_1B15( var_0 )
{
    var_1 = ( 0, 0, 0 );

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        var_1 = ( var_1[0] + var_0[var_2]._id_41B2["origin"][0], var_1[1] + var_0[var_2]._id_41B2["origin"][1], var_1[2] + var_0[var_2]._id_41B2["origin"][2] );

    return ( var_1[0] / var_0.size, var_1[1] / var_0.size, var_1[2] / var_0.size );
}

_id_174E()
{
    self endon( "death" );

    for (;;)
    {
        _id_1588();
        wait 0.05;
    }
}

_id_32B3()
{
    if ( level._id_3574 != 0 )
        return 1;

    if ( level._id_3573 != 0 )
        return 1;

    return level._id_3575 != 0;
}

_id_2FD1( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < level._id_0505._id_2C9F.size; var_3++ )
    {
        var_4 = level._id_0505._id_2C9F[var_3];
        var_5 = var_4["name"];

        if ( !_func_0012( var_0._id_41B2[var_5] ) )
            continue;

        if ( !_id_035A::_id_279F( var_4["mask"], var_0._id_41B2["type"] ) )
            continue;

        if ( !level._id_29F8 )
        {
            if ( _id_035A::_id_279F( "fx", var_0._id_41B2["type"] ) && var_5 == "fxid" )
                continue;

            if ( var_0._id_41B2["type"] == "exploder" && var_5 == "exploder" )
                continue;

            var_6 = var_0._id_41B2["type"] + "/" + var_5;

            if ( _func_0012( level._id_0505._id_12D1[var_6] ) && level._id_0505._id_12D1[var_6] == var_0._id_41B2[var_5] )
                continue;
        }

        if ( var_4["type"] == "string" )
        {
            var_7 = var_0._id_41B2[var_5] + "";

            if ( var_7 == "nil" )
                continue;

            _id_0E41( var_1 + "ent.v[ \"" + var_5 + "\" ] = \"" + var_0._id_41B2[var_5] + "\";" );
            continue;
        }

        _id_0E41( var_1 + "ent.v[ \"" + var_5 + "\" ] = " + var_0._id_41B2[var_5] + ";" );
    }
}

_id_176B()
{
    self notify( "highlight change" );
    self endon( "highlight change" );

    for (;;)
    {
        self._id_3DBF *= 0.85;
        self._id_3DBF -= 0.05;

        if ( self._id_3DBF < 0 )
            break;

        wait 0.05;
    }

    self._id_3DBF = 0;
}

_id_176C()
{
    self notify( "highlight change" );
    self endon( "highlight change" );

    for (;;)
    {
        self._id_3DBF += 0.05;
        self._id_3DBF *= 1.25;

        if ( self._id_3DBF > 1 )
            break;

        wait 0.05;
    }

    self._id_3DBF = 1;
}

_id_0F2B()
{
    level._id_1104 = 0;
    level._id_0505._id_356E = undefined;
    _id_3214();
}

_id_3214()
{
    for ( var_0 = 0; var_0 < level._id_0505._id_2142; var_0++ )
        level._id_0505._id_2145[var_0][0]._id_0067 = ( 1, 1, 1 );
}

_id_3E16( var_0, var_1 )
{
    if ( _func_0012( level._id_0505._id_356C[var_0] ) )
        _id_135C( var_0, var_1 );
    else
        _id_3563( var_0, var_1 );
}

_id_3563( var_0, var_1 )
{
    if ( _func_0012( level._id_0505._id_356C[var_0] ) )
        return;

    _id_0F2B();
    level notify( "new_ent_selection" );
    var_1 thread _id_176C();
    level._id_0505._id_356C[var_0] = 1;
    level._id_0505._id_356D[level._id_0505._id_356D.size] = var_1;
}

_id_175E( var_0 )
{
    if ( !_func_0012( level._id_1A80 ) )
        return 0;

    return var_0 == level._id_1A80;
}

_id_135C( var_0, var_1 )
{
    if ( !_func_0012( level._id_0505._id_356C[var_0] ) )
        return;

    _id_0F2B();
    level notify( "new_ent_selection" );
    level._id_0505._id_356C[var_0] = undefined;

    if ( !_id_175E( var_1 ) )
        var_1 thread _id_176B();

    var_2 = [];

    for ( var_3 = 0; var_3 < level._id_0505._id_356D.size; var_3++ )
    {
        if ( level._id_0505._id_356D[var_3] != var_1 )
            var_2[var_2.size] = level._id_0505._id_356D[var_3];
    }

    level._id_0505._id_356D = var_2;
}

_id_21DF( var_0 )
{
    return _func_0012( level._id_0505._id_356C[var_0] );
}

_id_175F( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_0505._id_356D.size; var_1++ )
    {
        if ( level._id_0505._id_356D[var_1] == var_0 )
            return 1;
    }

    return 0;
}

_id_0F1D()
{
    for ( var_0 = 0; var_0 < level._id_0505._id_356D.size; var_0++ )
    {
        if ( !_id_175E( level._id_0505._id_356D[var_0] ) )
            level._id_0505._id_356D[var_0] thread _id_176B();
    }

    level._id_0505._id_356C = [];
    level._id_0505._id_356D = [];
}

_id_1588()
{

}

_id_158E()
{

}

_id_10FE( var_0 )
{
    thread _id_10FF( var_0 );
}

_id_10FF( var_0 )
{
    level notify( "new_createfx_centerprint" );
    level endon( "new_createfx_centerprint" );

    for ( var_1 = 0; var_1 < 5; var_1++ )
    {

    }

    wait 4.5;

    for ( var_1 = 0; var_1 < 5; var_1++ )
    {

    }
}

_id_1BEF()
{
    var_0 = level._id_01C2 _meth_8104()[1];
    var_1 = ( 0, var_0, 0 );
    var_2 = _func_0065( var_1 );
    var_3 = _func_0066( var_1 );
    var_4 = _func_0064( var_1 );
    var_5 = 0;
    var_6 = level._id_0505._id_30C9;

    if ( _id_0D40( "kp_uparrow", "DPAD_UP" ) )
    {
        if ( level._id_3570 < 0 )
            level._id_3570 = 0;

        level._id_3570 += var_6;
    }
    else if ( _id_0D40( "kp_downarrow", "DPAD_DOWN" ) )
    {
        if ( level._id_3570 > 0 )
            level._id_3570 = 0;

        level._id_3570 -= var_6;
    }
    else
        level._id_3570 = 0;

    if ( _id_0D40( "kp_rightarrow", "DPAD_RIGHT" ) )
    {
        if ( level._id_3571 < 0 )
            level._id_3571 = 0;

        level._id_3571 += var_6;
    }
    else if ( _id_0D40( "kp_leftarrow", "DPAD_LEFT" ) )
    {
        if ( level._id_3571 > 0 )
            level._id_3571 = 0;

        level._id_3571 -= var_6;
    }
    else
        level._id_3571 = 0;

    if ( _id_0D40( "BUTTON_Y" ) )
    {
        if ( level._id_3572 < 0 )
            level._id_3572 = 0;

        level._id_3572 += var_6;
    }
    else if ( _id_0D40( "BUTTON_B" ) )
    {
        if ( level._id_3572 > 0 )
            level._id_3572 = 0;

        level._id_3572 -= var_6;
    }
    else
        level._id_3572 = 0;

    var_7 = ( 0, 0, 0 );
    var_7 += var_3 * level._id_3570;
    var_7 += var_2 * level._id_3571;
    var_7 += var_4 * level._id_3572;
    return var_7;
}

_id_35BF()
{
    var_0 = level._id_0505._id_30C9;

    if ( _id_0D40( "kp_uparrow", "DPAD_UP" ) )
    {
        if ( level._id_3573 < 0 )
            level._id_3573 = 0;

        level._id_3573 += var_0;
    }
    else if ( _id_0D40( "kp_downarrow", "DPAD_DOWN" ) )
    {
        if ( level._id_3573 > 0 )
            level._id_3573 = 0;

        level._id_3573 -= var_0;
    }
    else
        level._id_3573 = 0;

    if ( _id_0D40( "kp_leftarrow", "DPAD_LEFT" ) )
    {
        if ( level._id_3575 < 0 )
            level._id_3575 = 0;

        level._id_3575 += var_0;
    }
    else if ( _id_0D40( "kp_rightarrow", "DPAD_RIGHT" ) )
    {
        if ( level._id_3575 > 0 )
            level._id_3575 = 0;

        level._id_3575 -= var_0;
    }
    else
        level._id_3575 = 0;

    if ( _id_0D40( "BUTTON_Y" ) )
    {
        if ( level._id_3574 < 0 )
            level._id_3574 = 0;

        level._id_3574 += var_0;
    }
    else if ( _id_0D40( "BUTTON_B" ) )
    {
        if ( level._id_3574 > 0 )
            level._id_3574 = 0;

        level._id_3574 -= var_0;
    }
    else
        level._id_3574 = 0;
}

_id_40A4()
{
    var_0 = 0;
    var_1 = level._id_0505._id_356D;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_41B2["type"] == "reactive_fx" )
            var_0 = 1;

        var_2 [[ level._id_1A63 ]]();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_0 )
        _id_3128();
}

_id_1F6A( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = "painter_mp";

    _func_0079( var_0 );
    wait 0.05;

    if ( var_0 == "painter_mp" )
        return;

    level._id_01C2 _meth_8119( var_0 );
    level._id_01C2 _meth_811B( var_0 );
}

_id_3BF9()
{
    if ( _func_0012( self._id_2722 ) )
        self._id_2722 _meth_802B();

    _id_3BFD();
}

_id_3BFD()
{
    self notify( "stop_loop" );
}

_id_1A5A()
{
    if ( !_func_0012( level._id_0515 ) )
        var_0 = _func_00B6( level._id_0514 );
    else
    {
        var_0 = _func_00B6( level._id_0514 );

        if ( var_0.size == level._id_0515.size )
            return level._id_0515;
    }

    var_0 = _id_0362::_id_07EF( var_0 );
    level._id_0515 = var_0;
    return var_0;
}

_id_324E()
{
    _id_3BF9();
    _id_3615();

    switch ( self._id_41B2["type"] )
    {
        case "loopfx":
            _id_0360::_id_10CB();
            break;
        case "oneshotfx":
            _id_0360::_id_10DB();
            break;
        case "soundfx":
            _id_0360::_id_10CC();
            break;
        case "soundfx_interval":
            _id_0360::_id_10C9();
            break;
    }
}

_id_3128()
{
    level._id_052B._id_30E0 = undefined;
    var_0 = level._id_110B;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( var_1._id_41B2["type"] == "reactive_fx" )
        {
            var_1 _id_3615();
            var_1 _id_0360::_id_064D();
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2FF3()
{
    if ( level._id_1A85 )
        return;

    _id_35BF();

    if ( !_id_32B3() )
        return;

    level._id_1A85 = 1;

    if ( level._id_0505._id_356D.size > 1 )
    {
        var_0 = _id_1B15( level._id_0505._id_356D );
        var_1 = _func_002D( "script_origin", var_0 );
        var_1._id_41B2["angles"] = level._id_0505._id_356D[0]._id_41B2["angles"];
        var_1._id_41B2["origin"] = var_0;
        var_2 = [];

        for ( var_3 = 0; var_3 < level._id_0505._id_356D.size; var_3++ )
        {
            var_2[var_3] = _func_002D( "script_origin", level._id_0505._id_356D[var_3]._id_41B2["origin"] );
            var_2[var_3]._id_002F = level._id_0505._id_356D[var_3]._id_41B2["angles"];
            var_2[var_3] _meth_800F( var_1 );
        }

        _id_32AC( var_1, var_2 );
        var_1 _meth_802B();

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
            var_2[var_3] _meth_802B();
    }
    else if ( level._id_0505._id_356D.size == 1 )
    {
        var_4 = level._id_0505._id_356D[0];
        var_2 = _func_002D( "script_origin", ( 0, 0, 0 ) );
        var_2._id_002F = var_4._id_41B2["angles"];

        if ( level._id_3573 != 0 )
            var_2 _meth_8170( level._id_3573 );
        else if ( level._id_3575 != 0 )
            var_2 _meth_8171( level._id_3575 );
        else
            var_2 _meth_8172( level._id_3574 );

        var_4._id_41B2["angles"] = var_2._id_002F;
        var_2 _meth_802B();
        wait 0.05;
    }

    level._id_1A85 = 0;
}

_id_39F2()
{
    _func_007E( level._id_0505._id_00FC._id_1A6E, level._id_110A["position"] );
    level._id_0505._id_00FC _meth_82D3( level._id_0505._id_00FC._id_39BB );
    _func_008C( level._id_110A["position"], level._id_0505._id_00FC._id_01D6, 50, 5, undefined, "MOD_EXPLOSIVE" );
    level notify( "code_damageradius", undefined, level._id_0505._id_00FC._id_01D6, level._id_110A["position"] );
}

_id_38CC()
{
    _id_0F21();
    _id_3617( "Help:" );
    _id_3617( "Insert          Insert entity" );
    _id_3617( "L               Drop selected entities to the ground" );
    _id_3617( "A               Add option to the selected entities" );
    _id_3617( "P               Reset the rotation of the selected entities" );
    _id_3617( "V               Copy the angles from the most recently selected fx onto all selected fx." );
    _id_3617( "Delete          Kill the selected entities" );
    _id_3617( "ESCAPE          Cancel out of option-modify-mode, must have console open" );
    _id_3617( "Ctrl-C          Copy" );
    _id_3617( "Ctrl-V          Paste" );
    _id_3617( "F2              Toggle createfx dot and text drawing" );
    _id_3617( "F5              SAVES your work" );
    _id_3617( "Dpad            Move selected entitise on X/Y or rotate pitch/yaw" );
    _id_3617( "A button        Toggle the selection of the current entity" );
    _id_3617( "X button        Toggle entity rotation mode" );
    _id_3617( "Y button        Move selected entites up or rotate roll" );
    _id_3617( "B button        Move selected entites down or rotate roll" );
    _id_3617( "R Shoulder      Move selected entities to the cursor" );
    _id_3617( "L Shoulder      Hold to select multiple entites" );
    _id_3617( "L JoyClick      Copy" );
    _id_3617( "R JoyClick      Paste" );
    _id_3617( "N               UFO" );
    _id_3617( "T               Toggle Timescale FAST" );
    _id_3617( "Y               Toggle Timescale SLOW" );
    _id_3617( "[               Toggle FX Visibility" );
    _id_3617( "]               Toggle ShowTris" );
    _id_3617( "F11             Toggle FX Profile" );
}

_id_1AD9( var_0 )
{

}

_id_44CA( var_0, var_1, var_2, var_3 )
{
    var_4 = "\\t";
    _id_0E43();
    _id_0E41( "//_createfx generated. Do not touch!!" );
    _id_0E41( "#include common_scripts\\utility;" );
    _id_0E41( "#include common_scripts\\_createfx;\\n" );
    _id_0E41( "" );
    _id_0E41( "main()" );
    _id_0E41( "{" );
    _id_0E41( var_4 + "// CreateFX " + var_1 + " entities placed: " + var_0.size );
    var_5 = var_0;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];

        if ( level._id_1105 > 16 )
        {
            level._id_1105 = 0;
            wait 0.1;
        }

        level._id_1105++;

        if ( _func_001D( "scr_map_exploder_dump" ) )
        {
            if ( !_func_0012( var_6._id_0182 ) )
                continue;
        }
        else if ( _func_0012( var_6._id_0182 ) )
            continue;

        if ( var_6._id_41B2["type"] == "loopfx" )
            _id_0E41( var_4 + "ent = createLoopEffect( \"" + var_6._id_41B2["fxid"] + "\" );" );

        if ( var_6._id_41B2["type"] == "oneshotfx" )
            _id_0E41( var_4 + "ent = createOneshotEffect( \"" + var_6._id_41B2["fxid"] + "\" );" );

        if ( var_6._id_41B2["type"] == "exploder" )
        {
            if ( _func_0012( var_6._id_41B2["exploder"] ) && !level._id_29F8 )
                _id_0E41( var_4 + "ent = createExploderEx( \"" + var_6._id_41B2["fxid"] + "\", \"" + var_6._id_41B2["exploder"] + "\" );" );
            else
                _id_0E41( var_4 + "ent = createExploder( \"" + var_6._id_41B2["fxid"] + "\" );" );
        }

        if ( var_6._id_41B2["type"] == "soundfx" )
            _id_0E41( var_4 + "ent = createLoopSound();" );

        if ( var_6._id_41B2["type"] == "soundfx_interval" )
            _id_0E41( var_4 + "ent = createIntervalSound();" );

        if ( var_6._id_41B2["type"] == "reactive_fx" )
            _id_0E41( var_4 + "ent = createReactiveEnt();" );

        _id_0E41( var_4 + "ent set_origin_and_angles( " + var_6._id_41B2["origin"] + ", " + var_6._id_41B2["angles"] + " );" );
        _id_2FD1( var_6, var_4, var_2 );
        _id_0E41( "" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_0E41( "}" );
    _id_0E41( " " );
    _id_0E42( var_2, var_3, var_1 );
}

_id_10FC()
{
    var_0 = 0.1;
    var_1 = level._id_110B;

    for ( var_6 = _func_00B7( var_1 ); _func_0012( var_6 ); var_6 = _func_00B8( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];
        var_3 = [];
        var_4 = [];

        for ( var_5 = 0; var_5 < 3; var_5++ )
        {
            var_3[var_5] = var_2._id_41B2["origin"][var_5];
            var_4[var_5] = var_2._id_41B2["angles"][var_5];

            if ( var_3[var_5] < var_0 && var_3[var_5] > var_0 * -1 )
                var_3[var_5] = 0;

            if ( var_4[var_5] < var_0 && var_4[var_5] > var_0 * -1 )
                var_4[var_5] = 0;
        }

        var_2._id_41B2["origin"] = ( var_3[0], var_3[1], var_3[2] );
        var_2._id_41B2["angles"] = ( var_4[0], var_4[1], var_4[2] );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
}

_id_1B33( var_0 )
{
    var_1 = _id_1B34( var_0 );
    var_2 = [];
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        var_2[var_5] = [];
    }

    __asm_var_clear( 2 )
    var_6 = level._id_110B;

    for ( var_10 = _func_00B7( var_6 ); _func_0012( var_10 ); var_10 = _func_00B8( var_6, var_10 ) )
    {
        var_7 = var_6[var_10];
        var_8 = 0;
        var_9 = var_1;

        for ( var_5 = _func_00B7( var_9 ); _func_0012( var_5 ); var_5 = _func_00B8( var_9, var_5 ) )
        {
            var_0 = var_9[var_5];

            if ( var_7._id_41B2["type"] != var_0 )
                continue;

            var_8 = 1;
            var_2[var_5][var_2[var_5].size] = var_7;
            break;
        }

        __asm_var_clear( 1 )
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_11 = [];

    for ( var_12 = 0; var_12 < var_1.size; var_12++ )
    {
        var_13 = var_2[var_12];

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_7 = var_13[var_14];
            var_11[var_11.size] = var_7;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }

    return var_11;
}

_id_1B34( var_0 )
{
    var_1 = [];

    if ( var_0 == "fx" )
    {
        var_1[0] = "loopfx";
        var_1[1] = "oneshotfx";
        var_1[2] = "exploder";
    }
    else
    {
        var_1[0] = "soundfx";
        var_1[1] = "soundfx_interval";
        var_1[2] = "reactive_fx";
    }

    return var_1;
}

_id_234E( var_0, var_1 )
{
    var_2 = _id_1B34( var_1 );
    var_3 = var_2;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_0._id_41B2["type"] == var_4 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_1103()
{
    var_0 = [];
    var_0[0] = "soundfx";
    var_0[1] = "loopfx";
    var_0[2] = "oneshotfx";
    var_0[3] = "exploder";
    var_0[4] = "soundfx_interval";
    var_0[5] = "reactive_fx";
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_1[var_4] = [];
    }

    __asm_var_clear( 2 )
    var_5 = level._id_110B;

    for ( var_10 = _func_00B7( var_5 ); _func_0012( var_10 ); var_10 = _func_00B8( var_5, var_10 ) )
    {
        var_6 = var_5[var_10];
        var_7 = 0;
        var_8 = var_0;

        for ( var_4 = _func_00B7( var_8 ); _func_0012( var_4 ); var_4 = _func_00B8( var_8, var_4 ) )
        {
            var_9 = var_8[var_4];

            if ( var_6._id_41B2["type"] != var_9 )
                continue;

            var_7 = 1;
            var_1[var_4][var_1[var_4].size] = var_6;
            break;
        }

        __asm_var_clear( 2 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    var_11 = [];

    for ( var_12 = 0; var_12 < var_0.size; var_12++ )
    {
        var_13 = var_1[var_12];

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_6 = var_13[var_14];
            var_11[var_11.size] = var_6;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }

    level._id_110B = var_11;
}

_id_0E43()
{
    _id_0362::_id_18A3();
}

_id_0E41( var_0 )
{
    _id_0362::_id_18A1( var_0 );
}

_id_0E42( var_0, var_1, var_2 )
{
    var_3 = 1;

    if ( var_1 != "" || var_0 )
        var_3 = 0;

    if ( _id_0362::_id_2447() )
    {
        var_4 = _id_0362::_id_1C0E() + var_1 + "_" + var_2 + ".gsc";

        if ( var_0 )
            var_4 = "backup_" + var_2 + ".gsc";
    }
    else
    {
        var_4 = _id_0362::_id_1C0E() + var_1 + "_" + var_2 + ".gsc";

        if ( var_0 )
            var_4 = "backup.gsc";
    }

    _id_0362::_id_18A2( "/share/raw/maps/createfx/" + var_4, var_3 );
}

_id_2FED()
{
    _id_061F( "mouse1" );
    _id_061F( "BUTTON_RSHLDR" );
    _id_061F( "BUTTON_LSHLDR" );
    _id_061F( "BUTTON_RSTICK" );
    _id_061F( "BUTTON_LSTICK" );
    _id_061F( "BUTTON_A" );
    _id_061F( "BUTTON_B" );
    _id_061F( "BUTTON_X" );
    _id_061F( "BUTTON_Y" );
    _id_061F( "DPAD_UP" );
    _id_061F( "DPAD_LEFT" );
    _id_061F( "DPAD_RIGHT" );
    _id_061F( "DPAD_DOWN" );
    _id_063B( "shift" );
    _id_063B( "ctrl" );
    _id_063B( "escape" );
    _id_063B( "F1" );
    _id_063B( "F5" );
    _id_063B( "F4" );
    _id_063B( "F2" );
    _id_063B( "a" );
    _id_063B( "g" );
    _id_063B( "c" );
    _id_063B( "h" );
    _id_063B( "i" );
    _id_063B( "k" );
    _id_063B( "l" );
    _id_063B( "m" );
    _id_063B( "p" );
    _id_063B( "s" );
    _id_063B( "u" );
    _id_063B( "v" );
    _id_063B( "x" );
    _id_063B( "del" );
    _id_063B( "end" );
    _id_063B( "tab" );
    _id_063B( "ins" );
    _id_063B( "add" );
    _id_063B( "space" );
    _id_063B( "enter" );
    _id_063B( "1" );
    _id_063B( "2" );
    _id_063B( "3" );
    _id_063B( "4" );
    _id_063B( "5" );
    _id_063B( "6" );
    _id_063B( "7" );
    _id_063B( "8" );
    _id_063B( "9" );
    _id_063B( "0" );
    _id_063B( "-" );
    _id_063B( "=" );
    _id_063B( "," );
    _id_063B( "." );
    _id_063B( "[" );
    _id_063B( "]" );
    _id_063B( "leftarrow" );
    _id_063B( "rightarrow" );
    _id_063B( "uparrow" );
    _id_063B( "downarrow" );
}

_id_26E9( var_0 )
{
    if ( _func_0012( level._id_0505._id_26EA[var_0] ) )
        return 0;

    return _id_24E1( var_0 );
}

_id_24E1( var_0 )
{
    return level._id_1104 && _func_0012( level._id_0D3D[var_0] );
}

_id_061F( var_0 )
{
    if ( _id_26E9( var_0 ) )
        return;

    if ( !_func_0012( level._id_0D41[var_0] ) )
    {
        if ( level._id_01C2 _meth_80C0( var_0 ) )
        {
            level._id_0D41[var_0] = 1;
            level._id_0D3F[var_0] = 1;
        }
    }
    else if ( !level._id_01C2 _meth_80C0( var_0 ) )
        level._id_0D41[var_0] = undefined;
}

_id_063B( var_0 )
{
    level._id_0D3D[var_0] = 1;
    _id_061F( var_0 );
}

_id_0D40( var_0, var_1 )
{
    return _id_0D42( var_0 ) || _id_0D42( var_1 );
}

_id_0D42( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( _id_24E1( var_0 ) )
        return 0;

    return level._id_01C2 _meth_80C0( var_0 );
}

_id_0D3C( var_0, var_1 )
{
    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( level._id_0D41[var_1] ) )
            return 1;
    }

    return _func_0012( level._id_0D41[var_0] );
}

_id_0D3B( var_0, var_1 )
{
    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( level._id_0D3F[var_1] ) )
            return 1;
    }

    return _func_0012( level._id_0D3F[var_0] );
}

_id_2242()
{
    level._id_0505._id_2145 = [];
    level._id_0505._id_2142 = 30;
    var_0 = [];
    var_1 = [];
    var_0[0] = 0;
    var_1[0] = 0;
    var_0[1] = 1;
    var_1[1] = 1;
    var_0[2] = -2;
    var_1[2] = 1;
    var_0[3] = 1;
    var_1[3] = -1;
    var_0[4] = -2;
    var_1[4] = -1;
    level._id_0F4E = _func_00ED();
    level._id_0F4E._id_0028 = 0;

    for ( var_2 = 0; var_2 < level._id_0505._id_2142; var_2++ )
    {
        var_3 = [];

        for ( var_4 = 0; var_4 < 1; var_4++ )
        {
            var_5 = _func_00ED();
            var_5._id_0020 = "left";
            var_5._id_26D9 = 0;
            var_5._id_00E2 = 1;
            var_5._id_00DB = 1.4;
            var_5._id_020F = 20 - var_4;
            var_5._id_0028 = 1;
            var_5._id_02D0 = 0 + var_0[var_4];
            var_5._id_02D1 = 60 + var_1[var_4] + var_2 * 15;

            if ( var_4 > 0 )
                var_5._id_0067 = ( 0, 0, 0 );

            var_3[var_3.size] = var_5;
        }

        level._id_0505._id_2145[var_2] = var_3;
    }

    var_3 = [];

    for ( var_4 = 0; var_4 < 5; var_4++ )
    {
        var_5 = _func_00ED();
        var_5._id_0020 = "center";
        var_5._id_26D9 = 0;
        var_5._id_00E2 = 1;
        var_5._id_00DB = 1.4;
        var_5._id_020F = 20 - var_4;
        var_5._id_0028 = 1;
        var_5._id_02D0 = 320 + var_0[var_4];
        var_5._id_02D1 = 80 + var_1[var_4];

        if ( var_4 > 0 )
            var_5._id_0067 = ( 0, 0, 0 );

        var_3[var_3.size] = var_5;
    }

    level._id_10FE = var_3;
}

_id_2231()
{
    var_0 = _func_00ED();
    var_0._id_26D9 = 0;
    var_0._id_0020 = "center";
    var_0._id_0021 = "middle";
    var_0._id_00E2 = 1;
    var_0._id_00DB = 2;
    var_0._id_020F = 20;
    var_0._id_0028 = 1;
    var_0._id_02D0 = 320;
    var_0._id_02D1 = 233;
}

_id_0F21()
{
    level._id_0F4E _meth_82AC();

    for ( var_0 = 0; var_0 < level._id_0505._id_2142; var_0++ )
    {
        for ( var_1 = 0; var_1 < 1; var_1++ )
        {

        }
    }

    level._id_1A99 = 0;
}

_id_3617( var_0 )
{
    for ( var_1 = 0; var_1 < 1; var_1++ )
    {

    }

    level._id_1A99++;
}

_id_2272()
{
    if ( !_func_0012( level._id_0505._id_3E21 ) )
        level._id_0505._id_3E21 = [];

    if ( !_func_0012( level._id_0505._id_3E20 ) )
        level._id_0505._id_3E20 = 1;

    if ( !_func_0012( level._id_0505._id_3E1F ) )
        level._id_0505._id_3E1F = "";
}

_id_2A6A( var_0 )
{
    var_1 = level._id_0505._id_3E21;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2._id_41BB ) )
            var_2._id_41BB _meth_82C1();

        var_2 _meth_82C1();
        level._id_0505._id_3E21[var_3] = undefined;
    }

    __asm_var_clear( 2 )
    level._id_0505._id_3E1F = var_0;
}

_id_11A4( var_0 )
{
    return level._id_0505._id_3E1F == var_0;
}

_id_0F2D()
{
    _id_2A6A( "" );
}

_id_2A6B( var_0 )
{
    var_1 = _func_00ED();
    var_1._id_0020 = "left";
    var_1._id_26D9 = 0;
    var_1._id_00E2 = 1;
    var_1._id_00DB = 1.2;
    var_1._id_0028 = 1;
    var_1._id_02D0 = 0;
    var_1._id_02D1 = 320 + var_0 * 15;
    return var_1;
}

_id_1C10( var_0 )
{
    if ( _func_0012( level._id_0505._id_3E21[var_0] ) )
        return level._id_0505._id_3E21[var_0];

    return undefined;
}

_id_3662( var_0, var_1 )
{
    var_2 = _id_1C10( var_0 );

    if ( !_func_0012( var_2 ) )
    {
        var_2 = _id_2A6B( level._id_0505._id_3E21.size );
        level._id_0505._id_3E21[var_0] = var_2;
        var_2._id_3DB2 = var_0;
    }

    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( var_2._id_41BB ) )
            var_3 = var_2._id_41BB;
        else
        {
            var_3 = _id_2A6B( level._id_0505._id_3E21.size );
            var_3._id_02D0 += 80;
            var_3._id_02D1 = var_2._id_02D1;
            var_2._id_41BB = var_3;
        }

        if ( _func_0012( var_3._id_3DB2 ) && var_3._id_3DB2 == var_1 )
            return;

        var_3._id_3DB2 = var_1;
    }
}

_id_3562()
{
    var_0 = _func_001C( "select_by_substring" );

    if ( var_0 == "" )
        return 0;

    _func_0017( "select_by_substring", "" );
    var_1 = [];
    var_2 = level._id_110B;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_006C( var_3._id_41B2["fxid"], var_0 ) )
            var_1[var_1.size] = var_4;
    }

    __asm_var_clear( 2 )

    if ( var_1.size == 0 )
        return 0;

    _id_135B();
    _id_3564( var_1 );
    var_5 = var_1;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];
        var_3 = level._id_110B[var_6];
        _id_3563( var_6, var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 1;
}

_id_3564( var_0 )
{
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = level._id_110B[var_2];
        _id_3563( var_2, var_3 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_135B()
{
    var_0 = level._id_0505._id_356D;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        _id_135C( var_2, var_1 );
    }

    __asm_var_clear( 2 )
}
