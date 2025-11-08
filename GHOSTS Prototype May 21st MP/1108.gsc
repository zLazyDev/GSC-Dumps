
_id_180E()
{
    if ( _func_0012( self._id_02E3 ) )
        wait( self._id_02E3 );

    self _meth_82D3( level._id_3376[self._id_34E3] );
}

_id_04F3( var_0, var_1, var_2, var_3 )
{
    self _meth_8111( var_1, var_2, var_3 );
    self._id_3578 = 1;
    self _meth_814C( 10.3, 0.3 );
    thread _id_1708( "cancel_location" );
    thread _id_1708( "death" );
    thread _id_1708( "disconnect" );
    thread _id_1708( "used" );
    thread _id_1708( "weapon_change" );
    self endon( "stop_location_selection" );
    thread _id_170A();
    thread _id_1709();

    if ( _func_0012( var_0 ) && self._id_0278 != "spectator" )
    {
        if ( _func_0012( self._id_3C22 ) )
            self._id_3C22 _meth_82C1();

        if ( self _meth_80E2() )
        {
            self._id_3C22 = _id_0480::_id_10FA( "hudbig", 0.65 );
            self._id_3C22 _id_0480::_id_3713( "CENTER", "CENTER", 0, -98 );
        }
        else
        {
            self._id_3C22 = _id_0480::_id_10FA( "bigfixed", 0.8 );
            self._id_3C22 _id_0480::_id_3713( "CENTER", "CENTER", 0, -190 );
        }

        var_4 = _id_1D11( var_0 );
        self._id_3C22 _meth_82AB( var_4 );
    }
}

_id_3C0A( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = "generic";

    if ( !var_0 )
    {
        self _meth_814C( 0, 0.3 );
        self _meth_8112();
        self._id_3578 = undefined;

        if ( _func_0012( self._id_3C22 ) )
            self._id_3C22 _meth_82C1();
    }

    self notify( "stop_location_selection", var_1 );
}

_id_1709()
{
    self endon( "stop_location_selection" );

    for (;;)
    {
        level waittill( "emp_update" );

        if ( !_id_23C6() )
            continue;

        thread _id_3C0A( 0, "emp" );
        return;
    }
}

_id_1708( var_0 )
{
    self endon( "stop_location_selection" );
    self waittill( var_0 );
    thread _id_3C0A( var_0 == "disconnect", var_0 );
}

_id_170A()
{
    self endon( "stop_location_selection" );
    level waittill( "game_ended" );
    thread _id_3C0A( 0, "end_game" );
}

_id_239D( var_0 )
{
    var_1 = _func_00BA( "mp/attachmentTable.csv", 4, var_0, 0 );

    if ( _func_0012( var_1 ) && var_1 != "" )
        return 1;
    else
        return 0;
}

_id_1C4E( var_0 )
{
    var_1 = _func_00BA( "mp/attachmentTable.csv", 4, var_0, 2 );
    return var_1;
}

_id_1302( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    thread _id_1304( var_1, var_0, var_2, var_3, var_4, var_5, var_6 );
}

_id_1304( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    wait( var_1 );

    if ( !_func_0012( var_2 ) )
        thread [[ var_0 ]]();
    else if ( !_func_0012( var_3 ) )
        thread [[ var_0 ]]( var_2 );
    else if ( !_func_0012( var_4 ) )
        thread [[ var_0 ]]( var_2, var_3 );
    else if ( !_func_0012( var_5 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4 );
    else if ( !_func_0012( var_6 ) )
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5 );
    else
        thread [[ var_0 ]]( var_2, var_3, var_4, var_5, var_6 );
}

_id_1D99()
{
    var_0 = self._id_01A8 + ( 0, 0, 10 );
    var_1 = 11;
    var_2 = _func_0066( self._id_002F );
    var_2 *= var_1;
    var_3[0] = var_0 + var_2;
    var_3[1] = var_0;
    var_4 = _func_0030( var_3[0], var_3[0] + ( 0, 0, -18 ), 0, undefined );

    if ( var_4["fraction"] < 1 )
    {
        var_5 = _func_00E3();
        var_5._id_01A8 = var_4["position"];
        var_5._id_002F = _id_2CA8( var_4["normal"] );
        return var_5;
    }

    var_4 = _func_0030( var_3[1], var_3[1] + ( 0, 0, -18 ), 0, undefined );

    if ( var_4["fraction"] < 1 )
    {
        var_5 = _func_00E3();
        var_5._id_01A8 = var_4["position"];
        var_5._id_002F = _id_2CA8( var_4["normal"] );
        return var_5;
    }

    var_3[2] = var_0 + ( 16, 16, 0 );
    var_3[3] = var_0 + ( 16, -16, 0 );
    var_3[4] = var_0 + ( -16, -16, 0 );
    var_3[5] = var_0 + ( -16, 16, 0 );
    var_6 = undefined;
    var_7 = undefined;

    for ( var_8 = 0; var_8 < var_3.size; var_8++ )
    {
        var_4 = _func_0030( var_3[var_8], var_3[var_8] + ( 0, 0, -1000 ), 0, undefined );

        if ( !_func_0012( var_6 ) || var_4["fraction"] < var_6 )
        {
            var_6 = var_4["fraction"];
            var_7 = var_4["position"];
        }
    }

    if ( var_6 == 1 )
        var_7 = self._id_01A8;

    var_5 = _func_00E3();
    var_5._id_01A8 = var_7;
    var_5._id_002F = _id_2CA8( var_4["normal"] );
    return var_5;
}

_id_2CA8( var_0 )
{
    var_1 = ( var_0[0], var_0[1], 0 );
    var_2 = _func_0058( var_1 );

    if ( !var_2 )
        return ( 0, 0, 0 );

    var_3 = _func_005F( var_1 );
    var_4 = var_0[2] * -1;
    var_5 = ( var_3[0] * var_4, var_3[1] * var_4, var_2 );
    var_6 = _func_0060( var_5 );
    return var_6;
}

_id_1330( var_0 )
{
    var_1 = _func_00E0( var_0, "classname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_1[var_2] _meth_802B();
}

_id_2F39( var_0, var_1, var_2 )
{
    if ( level._id_3AB2 )
    {
        if ( _func_0012( level._id_2EEE[0] ) )
            level._id_2EEE[0] _meth_812A( var_0 );
    }
    else if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( var_2 ) )
        {
            for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
            {
                var_4 = level._id_2EEE[var_3];

                if ( var_4 _meth_80E2() && !var_4 _meth_80E3() )
                    continue;

                if ( _func_0012( var_4._id_01BC["team"] ) && var_4._id_01BC["team"] == var_1 && !_id_23CA( var_4, var_2 ) )
                    var_4 _meth_812A( var_0 );
            }

            return;
        }

        for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
        {
            var_4 = level._id_2EEE[var_3];

            if ( var_4 _meth_80E2() && !var_4 _meth_80E3() )
                continue;

            if ( _func_0012( var_4._id_01BC["team"] ) && var_4._id_01BC["team"] == var_1 )
                var_4 _meth_812A( var_0 );
        }

        return;
    }
    else if ( _func_0012( var_2 ) )
    {
        for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
        {
            if ( level._id_2EEE[var_3] _meth_80E2() && !level._id_2EEE[var_3] _meth_80E3() )
                continue;

            if ( !_id_23CA( level._id_2EEE[var_3], var_2 ) )
                level._id_2EEE[var_3] _meth_812A( var_0 );
        }
    }
    else
    {
        for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
        {
            if ( level._id_2EEE[var_3] _meth_80E2() && !level._id_2EEE[var_3] _meth_80E3() )
                continue;

            level._id_2EEE[var_3] _meth_812A( var_0 );
        }
    }
}

_id_39B9()
{
    for ( var_0 = 1; var_0 < self._id_2744.size; var_0++ )
    {
        var_1 = self._id_2744[var_0];
        var_2 = var_1._id_2FE8;

        for ( var_3 = var_0 - 1; var_3 >= 0 && var_2 > self._id_2744[var_3]._id_2FE8; var_3-- )
            self._id_2744[var_3 + 1] = self._id_2744[var_3];

        self._id_2744[var_3 + 1] = var_1;
    }
}

_id_068D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    var_9 = undefined;
    var_10 = self._id_2744;

    for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
    {
        var_11 = var_10[var_12];

        if ( var_11._id_0186 == var_0 )
        {
            if ( var_11._id_3DB2 == var_1 && var_11._id_2FE8 == var_3 )
                return;

            var_9 = var_11;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_9 ) )
    {
        var_9 = _func_00E3();
        self._id_2744[self._id_2744.size] = var_9;
    }

    var_9._id_0186 = var_0;
    var_9._id_3DB2 = var_1;
    var_9._id_3DF3 = var_2;
    var_9._id_06C7 = _func_0020();
    var_9._id_2FE8 = var_3;
    var_9._id_38EC = var_4;
    var_9._id_38AB = var_5;
    var_9._id_1860 = var_6;
    var_9._id_1861 = var_7;
    var_9._id_0110 = var_8;
    _id_39B9();
}

_id_31E9( var_0 )
{
    if ( _func_0012( self._id_2744 ) )
    {
        for ( var_1 = self._id_2744.size; var_1 > 0; var_1-- )
        {
            if ( self._id_2744[var_1 - 1]._id_0186 != var_0 )
                continue;

            var_2 = self._id_2744[var_1 - 1];

            for ( var_3 = var_1; var_3 < self._id_2744.size; var_3++ )
            {
                if ( _func_0012( self._id_2744[var_3] ) )
                    self._id_2744[var_3 - 1] = self._id_2744[var_3];
            }

            self._id_2744[self._id_2744.size - 1] = undefined;
        }

        _id_39B9();
    }
}

_id_1D2D()
{
    return self._id_2744[0];
}

_id_36E4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = 1;

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    if ( !_func_0012( var_5 ) )
        var_5 = 0;

    if ( !_func_0012( var_6 ) )
        var_6 = 0.85;

    if ( !_func_0012( var_7 ) )
        var_7 = 3.0;

    if ( !_func_0012( var_8 ) )
        var_8 = 0;

    _id_068D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    _id_40E2();
}

_id_40E2()
{
    var_0 = _id_1D2D();

    if ( !_func_0012( var_0 ) )
    {
        if ( _func_0012( self._id_2743 ) && _func_0012( self._id_2749 ) )
        {
            self._id_2743._id_0028 = 0;
            self._id_2749._id_0028 = 0;
        }
    }
    else
    {
        self._id_2743 _meth_82AB( var_0._id_3DB2 );
        self._id_2743._id_0028 = 0.85;
        self._id_2749._id_0028 = 1;
        self._id_2743._id_0110 = var_0._id_0110;

        if ( var_0._id_38AB )
        {
            self._id_2743 _meth_82BD( _func_0048( var_0._id_1861, 60 ) );
            self._id_2743._id_0028 = var_0._id_1860;
        }

        if ( var_0._id_3DF3 > 0 && var_0._id_38EC )
            self._id_2749 _meth_82B0( _func_0049( var_0._id_3DF3 - ( _func_0020() - var_0._id_06C7 ) / 1000, 0.1 ) );
        else
        {
            if ( var_0._id_3DF3 > 0 && !var_0._id_38EC )
            {
                self._id_2749 _meth_82AB( "" );
                self._id_2743 _meth_82BD( _func_0048( var_0._id_3DF3, 60 ) );
                self._id_2743._id_0028 = 0;
                thread _id_0F43( var_0 );
                thread _id_0F2F( var_0 );
                return;
            }

            self._id_2749 _meth_82AB( "" );
        }
    }
}

_id_0F43( var_0 )
{
    self notify( "message_cleared" );
    self endon( "message_cleared" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "death" );
    _id_0F41( var_0._id_0186 );
}

_id_0F2F( var_0 )
{
    wait( var_0._id_3DF3 );
    _id_0F41( var_0._id_0186 );
    self notify( "message_cleared" );
}

_id_0F41( var_0 )
{
    _id_31E9( var_0 );
    _id_40E2();
}

_id_0F42()
{
    for ( var_0 = 0; var_0 < self._id_2744.size; var_0++ )
        self._id_2744[var_0] = undefined;

    if ( !_func_0012( self._id_2743 ) )
        return;

    _id_40E2();
}

_id_2FDF( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0278 != var_1 )
            continue;

        var_3 _meth_80C9( var_0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2FD9( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < level._id_2EEE.size; var_2++ )
    {
        var_3 = level._id_2EEE[var_2];

        if ( _func_0012( var_3._id_01BC["team"] ) && var_3._id_01BC["team"] == var_1 )
            var_3 _meth_80CA( var_0 );
    }
}

_id_2FDA( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
    {
        var_4 = level._id_2EEE[var_3];

        if ( _func_0012( var_4._id_01BC["team"] ) && var_4._id_01BC["team"] == var_1 )
            var_4 _meth_80CA( var_0, var_2 );
    }
}

_id_2FE0( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < level._id_2EEE.size; var_3++ )
    {
        var_4 = level._id_2EEE[var_3];

        if ( _func_0012( var_4._id_01BC["team"] ) && var_4._id_01BC["team"] == var_1 )
            var_4 _meth_80C9( var_0, var_2 );
    }
}

_id_2FDE( var_0, var_1 )
{
    var_2 = level._id_2EEE;

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        if ( _func_0012( var_1 ) )
        {
            if ( _func_0012( var_2[var_3]._id_01BC["team"] ) && var_2[var_3]._id_01BC["team"] == var_1 )
                var_2[var_3] _meth_80C9( var_0 );

            continue;
        }

        var_2[var_3] _meth_80C9( var_0 );
    }
}

_id_2FD6( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _func_0012( var_4 );
    var_8 = 0;

    if ( _func_0012( var_5 ) )
        var_8 = 1;

    if ( level._id_3AB2 || !var_7 )
    {
        for ( var_9 = 0; var_9 < level._id_2EEE.size; var_9++ )
        {
            var_10 = level._id_2EEE[var_9];
            var_11 = var_10._id_01BC["team"];

            if ( _func_0012( var_11 ) )
            {
                if ( var_11 == var_0 && _func_0012( var_2 ) )
                {
                    var_10 _meth_80C9( var_2, var_6 );
                    continue;
                }

                if ( var_11 == var_1 && _func_0012( var_3 ) )
                    var_10 _meth_80C9( var_3, var_6 );
            }
        }

        if ( var_7 )
            level._id_2EEE[0] _meth_812A( var_4 );
    }
    else if ( var_8 )
    {
        for ( var_9 = 0; var_9 < level._id_2EEE.size; var_9++ )
        {
            var_10 = level._id_2EEE[var_9];
            var_11 = var_10._id_01BC["team"];

            if ( _func_0012( var_11 ) )
            {
                if ( var_11 == var_0 )
                {
                    if ( _func_0012( var_2 ) )
                        var_10 _meth_80C9( var_2, var_6 );

                    var_10 _meth_812A( var_4 );
                    continue;
                }

                if ( var_11 == var_1 )
                {
                    if ( _func_0012( var_3 ) )
                        var_10 _meth_80C9( var_3, var_6 );

                    var_10 _meth_812A( var_5 );
                }
            }
        }
    }
    else
    {
        for ( var_9 = 0; var_9 < level._id_2EEE.size; var_9++ )
        {
            var_10 = level._id_2EEE[var_9];
            var_11 = var_10._id_01BC["team"];

            if ( _func_0012( var_11 ) )
            {
                if ( var_11 == var_0 )
                {
                    if ( _func_0012( var_2 ) )
                        var_10 _meth_80C9( var_2, var_6 );

                    var_10 _meth_812A( var_4 );
                    continue;
                }

                if ( var_11 == var_1 )
                {
                    if ( _func_0012( var_3 ) )
                        var_10 _meth_80C9( var_3, var_6 );
                }
            }
        }
    }
}

_id_2FD8( var_0, var_1, var_2 )
{
    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4._id_0278 != var_0 )
            continue;

        var_4 _id_2FD7( var_1, var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2FD7( var_0, var_1 )
{
    self _meth_80C9( var_0 );
    self _meth_812A( var_1 );
}

_id_0556( var_0 )
{
    if ( level._id_3AB2 && self _meth_807B() != 0 )
        return;

    self _meth_812A( var_0 );
}

_id_1635( var_0, var_1, var_2, var_3 )
{
    var_0 = "scr_" + level._id_1AD1 + "_" + var_0;

    if ( _func_001C( var_0 ) == "" )
    {
        _func_0017( var_0, var_1 );
        return var_1;
    }

    var_4 = _func_001D( var_0 );

    if ( var_4 > var_3 )
        var_4 = var_3;
    else if ( var_4 < var_2 )
        var_4 = var_2;
    else
        return var_4;

    _func_0017( var_0, var_4 );
    return var_4;
}

_id_1634( var_0, var_1, var_2, var_3 )
{
    var_0 = "scr_" + level._id_1AD1 + "_" + var_0;

    if ( _func_001C( var_0 ) == "" )
    {
        _func_0017( var_0, var_1 );
        return var_1;
    }

    var_4 = _func_001E( var_0 );

    if ( var_4 > var_3 )
        var_4 = var_3;
    else if ( var_4 < var_2 )
        var_4 = var_2;
    else
        return var_4;

    _func_0017( var_0, var_4 );
    return var_4;
}

_id_2DD7( var_0, var_1 )
{
    if ( _func_0012( var_1 ) )
        _func_00EC( self _meth_806E( var_1 ), var_0 );
    else
        _func_00EC( self._id_01A8, var_0 );
}

_id_1D71( var_0 )
{
    if ( level._id_2A31 )
    {

    }

    if ( var_0 == "allies" )
        return "axis";
    else if ( var_0 == "axis" )
        return "allies";
    else
        return "none";
}

_id_42F3( var_0, var_1, var_2, var_3 )
{
    self endon( var_1 );

    if ( _func_0012( var_2 ) )
        self endon( var_2 );

    if ( _func_0012( var_3 ) )
        self endon( var_3 );

    wait( var_0 );
}

_id_22C1( var_0 )
{
    if ( !_func_0012( self._id_01BC[var_0] ) )
        self._id_01BC[var_0] = 0;
}

_id_1D94( var_0 )
{
    return self._id_01BC[var_0];
}

_id_21D1( var_0, var_1 )
{
    if ( _func_0012( self ) && _func_0012( self._id_01BC ) && _func_0012( self._id_01BC[var_0] ) )
    {
        self._id_01BC[var_0] += var_1;
        _id_0488::_id_3B9D( var_0, var_1 );
    }
}

_id_3708( var_0, var_1 )
{
    self._id_01BC[var_0] = var_1;
}

_id_22C4( var_0, var_1 )
{
    if ( !_func_0012( self._id_3BAF["stats_" + var_0] ) )
    {
        if ( !_func_0012( var_1 ) )
            var_1 = 0;

        self._id_3BAF["stats_" + var_0] = _func_00E3();
        self._id_3BAF["stats_" + var_0]._id_41BA = var_1;
    }
}

_id_21D3( var_0, var_1 )
{
    if ( _func_01E9( self ) )
        return;

    var_2 = self._id_3BAF["stats_" + var_0];
    var_2._id_41BA += var_1;
}

_id_370F( var_0, var_1 )
{
    var_2 = self._id_3BAF["stats_" + var_0];
    var_2._id_41BA = var_1;
    var_2._id_3DF3 = _func_0020();
}

_id_1D9E( var_0 )
{
    return self._id_3BAF["stats_" + var_0]._id_41BA;
}

_id_1D9F( var_0 )
{
    return self._id_3BAF["stats_" + var_0]._id_3DF3;
}

_id_3710( var_0, var_1 )
{
    var_2 = _id_1D9E( var_0 );

    if ( var_1 > var_2 )
        _id_370F( var_0, var_1 );
}

_id_3711( var_0, var_1 )
{
    var_2 = _id_1D9E( var_0 );

    if ( var_1 < var_2 )
        _id_370F( var_0, var_1 );
}

_id_40F2( var_0, var_1, var_2 )
{
    var_3 = _id_0488::_id_3BA7( var_1 );
    var_4 = _id_0488::_id_3BA7( var_2 );

    if ( var_4 == 0 )
        var_4 = 1;

    _id_0488::_id_3BB0( var_0, _func_0045( var_3 * 1000 / var_4 ) );
}

_id_40F3( var_0, var_1, var_2 )
{
    var_3 = _id_0488::_id_3BA8( var_1 );
    var_4 = _id_0488::_id_3BA8( var_2 );

    if ( var_4 == 0 )
        var_4 = 1;

    _id_0488::_id_3BB1( var_0, _func_0045( var_3 * 1000 / var_4 ) );
}

_id_43B0( var_0 )
{
    if ( level._id_25C8 == _func_0020() )
    {
        if ( _func_0012( var_0 ) && var_0 )
        {
            while ( level._id_25C8 == _func_0020() )
                wait 0.05;
        }
        else
        {
            wait 0.05;

            if ( level._id_25C8 == _func_0020() )
            {
                wait 0.05;

                if ( level._id_25C8 == _func_0020() )
                {
                    wait 0.05;

                    if ( level._id_25C8 == _func_0020() )
                        wait 0.05;
                }
            }
        }
    }

    level._id_25C8 = _func_0020();
}

_id_433F( var_0, var_1 )
{
    self endon( var_1 );
    wait( var_0 );
}

_id_23CA( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( var_0 == var_1[var_2] )
            return 1;
    }

    return 0;
}

_id_2626( var_0, var_1, var_2, var_3, var_4 )
{
    if ( level._id_3AB2 )
        return;

    if ( var_0 == "null" )
        return;

    if ( !_func_0012( var_1 ) )
        _id_2628( var_0, "allies", var_0, "axis", var_2, var_3, var_4 );
    else
    {
        if ( level._id_3AB2 )
        {
            if ( level._id_2EEE.size )
                level._id_2EEE[0] _id_262D( var_0, var_2, undefined, var_4 );

            return;
        }

        if ( _func_0012( var_3 ) )
        {
            for ( var_5 = 0; var_5 < level._id_2EEE.size; var_5++ )
            {
                var_6 = level._id_2EEE[var_5];

                if ( _func_0012( var_6._id_01BC["team"] ) && var_6._id_01BC["team"] == var_1 && !_id_23CA( var_6, var_3 ) )
                {
                    if ( var_6 _meth_80E2() && !var_6 _meth_80E3() )
                        continue;

                    var_6 _id_262D( var_0, var_2, undefined, var_4 );
                }
            }

            return;
        }

        for ( var_5 = 0; var_5 < level._id_2EEE.size; var_5++ )
        {
            var_6 = level._id_2EEE[var_5];

            if ( _func_0012( var_6._id_01BC["team"] ) && var_6._id_01BC["team"] == var_1 )
            {
                if ( var_6 _meth_80E2() && !var_6 _meth_80E3() )
                    continue;

                var_6 _id_262D( var_0, var_2, undefined, var_4 );
            }
        }
    }
}

_id_2628( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( level._id_3AB2 )
        return;

    if ( level._id_3AB2 )
    {
        if ( level._id_2EEE.size )
            level._id_2EEE[0] _id_262D( var_0, var_4, undefined, var_6 );
    }
    else
    {
        if ( _func_0012( var_5 ) )
        {
            for ( var_7 = 0; var_7 < level._id_2EEE.size; var_7++ )
            {
                var_8 = level._id_2EEE[var_7];
                var_9 = var_8._id_01BC["team"];

                if ( !_func_0012( var_9 ) )
                    continue;

                if ( _id_23CA( var_8, var_5 ) )
                    continue;

                if ( var_8 _meth_80E2() && !var_8 _meth_80E3() )
                    continue;

                if ( var_9 == var_1 )
                {
                    var_8 _id_262D( var_0, var_4, undefined, var_6 );
                    continue;
                }

                if ( var_9 == var_3 )
                    var_8 _id_262D( var_2, var_4, undefined, var_6 );
            }

            return;
        }

        for ( var_7 = 0; var_7 < level._id_2EEE.size; var_7++ )
        {
            var_8 = level._id_2EEE[var_7];
            var_9 = var_8._id_01BC["team"];

            if ( !_func_0012( var_9 ) )
                continue;

            if ( var_8 _meth_80E2() && !var_8 _meth_80E3() )
                continue;

            if ( var_9 == var_1 )
            {
                var_8 _id_262D( var_0, var_4, undefined, var_6 );
                continue;
            }

            if ( var_9 == var_3 )
                var_8 _id_262D( var_2, var_4, undefined, var_6 );
        }
    }
}

_id_262F( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        var_5 _id_262D( var_0, var_2, undefined, var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_262D( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    var_4 = self._id_01BC["team"];

    if ( level._id_3AB2 )
        return;

    if ( !_func_0012( var_4 ) )
        return;

    if ( var_4 != "allies" && var_4 != "axis" )
        return;

    if ( !_func_0012( var_3 ) )
        var_3 = ( 0, 0, 0 );

    if ( _func_0012( var_1 ) )
    {
        if ( self._id_2629 == var_1 )
        {
            if ( var_2 )
            {
                if ( self._id_2627 != "" )
                    self _meth_812B( self._id_2627 );

                thread _id_2F23( var_0, var_4, var_3 );
            }

            return;
        }

        var_5 = _func_0012( self._id_262A[var_1] );
        self._id_262A[var_1] = var_0;
        var_0 = var_1;

        if ( var_5 )
            return;
    }

    if ( self._id_2627 == "" )
        thread _id_2F23( var_0, var_4, var_3 );
    else
    {
        self._id_2630[self._id_2630.size] = var_0;
        self._id_262C[self._id_262C.size] = var_3;
    }
}

_id_2F23( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self notify( "playLeaderDialogOnPlayer" );
    self endon( "playLeaderDialogOnPlayer" );

    if ( _func_0012( self._id_262A[var_0] ) )
    {
        var_3 = var_0;
        var_0 = self._id_262A[var_3];
        self._id_262A[var_3] = undefined;
        self._id_2629 = var_3;
    }

    if ( !_func_0012( game["dialog"][var_0] ) )
        return;

    if ( _func_0161( self ) && _func_0012( level._id_0BDE ) && _func_0012( level._id_0BDE["leader_dialog"] ) )
        self [[ level._id_0BDE["leader_dialog"] ]]( var_0, var_2 );

    if ( _func_006C( game["dialog"][var_0], "null" ) )
        return;

    self._id_2627 = game["voice"][var_1] + game["dialog"][var_0];
    self _meth_812A( game["voice"][var_1] + game["dialog"][var_0] );
    wait 2.0;
    self._id_262B = "";
    self._id_2627 = "";
    self._id_2629 = "";

    if ( self._id_2630.size > 0 )
    {
        var_4 = self._id_2630[0];
        var_5 = self._id_262C[0];

        for ( var_6 = 1; var_6 < self._id_2630.size; var_6++ )
            self._id_2630[var_6 - 1] = self._id_2630[var_6];

        for ( var_6 = 1; var_6 < self._id_262C.size; var_6++ )
            self._id_262C[var_6 - 1] = self._id_262C[var_6];

        self._id_2630[var_6 - 1] = undefined;
        self._id_262C[var_6 - 1] = undefined;
        thread _id_2F23( var_4, var_1, var_5 );
    }
}

_id_1D55()
{
    for ( var_0 = 0; var_0 < self._id_2630.size; var_0++ )
    {
        if ( _func_006C( self._id_2630[var_0], "losing" ) )
        {
            if ( self._id_0278 == "allies" )
            {
                if ( _func_006C( level._id_0A27, self._id_2630[var_0] ) )
                    return self._id_2630[var_0];
                else
                    _id_0362::_id_08F4( self._id_2630, self._id_2630[var_0] );
            }
            else if ( _func_006C( level._id_07C3, self._id_2630[var_0] ) )
                return self._id_2630[var_0];
            else
                _id_0362::_id_08F4( self._id_2630, self._id_2630[var_0] );

            continue;
        }

        return level._id_07C3[self._id_2630];
    }
}

_id_2CA3()
{
    self endon( "disconnect" );
    var_0 = [];
    var_0 = self._id_2630;

    for ( var_1 = 0; var_1 < self._id_2630.size; var_1++ )
    {
        if ( _func_006C( self._id_2630[var_1], "losing" ) )
        {
            for ( var_2 = var_1; var_2 >= 0; var_2-- )
            {
                if ( !_func_006C( self._id_2630[var_2], "losing" ) && var_2 != 0 )
                    continue;

                if ( var_2 != var_1 )
                {
                    _id_0910( var_0, self._id_2630[var_1], var_2 );
                    _id_0362::_id_08F4( var_0, self._id_2630[var_1] );
                    break;
                }
            }
        }
    }

    self._id_2630 = var_0;
}

_id_40E4()
{
    if ( self._id_01BC["team"] == "spectator" )
        self _meth_8132( "g_scriptMainMenu", game["menu_team"] );
    else
        self _meth_8132( "g_scriptMainMenu", game["menu_class_" + self._id_01BC["team"]] );
}

_id_40EF()
{
    if ( self._id_01BC["team"] == "spectator" )
        self _meth_8132( "cg_objectiveText", "" );
    else
    {
        if ( _id_1E54( "scorelimit" ) > 0 && !_id_2417() )
        {
            if ( level._id_3AB2 )
            {
                self _meth_8132( "cg_objectiveText", _id_1D69( self._id_01BC["team"] ) );
                return;
            }

            self _meth_8132( "cg_objectiveText", _id_1D69( self._id_01BC["team"] ), _id_1E54( "scorelimit" ) );
            return;
            return;
        }

        self _meth_8132( "cg_objectiveText", _id_1D6A( self._id_01BC["team"] ) );
    }
}

_id_36FB( var_0, var_1 )
{
    game["strings"]["objective_" + var_0] = var_1;
}

_id_36FA( var_0, var_1 )
{
    game["strings"]["objective_score_" + var_0] = var_1;
}

_id_36F9( var_0, var_1 )
{
    game["strings"]["objective_hint_" + var_0] = var_1;
}

_id_1D6A( var_0 )
{
    return game["strings"]["objective_" + var_0];
}

_id_1D69( var_0 )
{
    return game["strings"]["objective_score_" + var_0];
}

_id_1D68( var_0 )
{
    return game["strings"]["objective_hint_" + var_0];
}

_id_1E36()
{
    if ( !_func_0012( level._id_3B93 ) || !_func_0012( level._id_146A ) )
        return 0;

    if ( level._id_3E05 )
        return level._id_3E04 - level._id_3B93 - level._id_146A;
    else
        return _func_0020() - level._id_3B93 - level._id_146A;
}

_id_1DDB()
{
    return _id_1E36() / 1000;
}

_id_1D3F()
{
    return _id_1DDB() / 60;
}

_id_0F3D()
{
    self._id_00E0 = -1;
    self._id_013E = -1;
    self._id_0036 = 0;
    self._id_01D1 = 0;
    self._id_0214 = 0;
}

_id_23EE()
{
    return self._id_0214;
}

_id_2473( var_0 )
{
    return _func_0012( var_0 ) && var_0 != "";
}

_id_1E4C( var_0, var_1, var_2 )
{
    if ( var_0 > var_2 )
        return var_2;
    else if ( var_0 < var_1 )
        return var_1;
    else
        return var_0;
}

_id_433E( var_0 )
{
    var_1 = _func_0020();
    var_2 = ( _func_0020() - var_1 ) / 1000;

    if ( var_2 < var_0 )
    {
        wait( var_0 - var_2 );
        return var_0;
    }
    else
        return var_2;
}

_id_2706()
{
    if ( !_func_0012( self._id_44DF ) )
        return;

    var_0 = _func_00B6( self._id_44DF );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = self._id_44DF[var_0[var_1]];

        if ( !var_2 )
            continue;

        self _meth_831E( "xp " + var_0[var_1] + ": " + var_2 );
    }
}

_id_3143( var_0, var_1, var_2, var_3 )
{
    _id_314B( "roundswitch", var_1 );
    var_0 = "scr_" + var_0 + "_roundswitch";
    level._id_32C1 = var_0;
    level._id_32C3 = var_2;
    level._id_32C2 = var_3;
    level._id_32C0 = _func_001D( var_0, var_1 );

    if ( level._id_32C0 < var_2 )
        level._id_32C0 = var_2;
    else if ( level._id_32C0 > var_3 )
        level._id_32C0 = var_3;
}

_id_3142( var_0, var_1 )
{
    _id_314B( "roundlimit", var_1 );
}

_id_3141( var_0, var_1 )
{
    _id_314B( "numTeams", var_1 );
}

_id_314C( var_0, var_1 )
{
    _id_314B( "winlimit", var_1 );
}

_id_3145( var_0, var_1 )
{
    _id_314B( "scorelimit", var_1 );
}

_id_3146( var_0, var_1 )
{
    _id_314A( "timelimit", var_1 );
    _func_0017( "ui_timelimit", _id_1E35() );
}

_id_313C( var_0, var_1 )
{
    _id_314B( "halftime", var_1 );
    _func_0017( "ui_halftime", _id_1CDC() );
}

_id_3140( var_0, var_1 )
{
    _id_314B( "numlives", var_1 );
}

_id_3701( var_0 )
{
    _func_0017( "overtimeTimeLimit", var_0 );
}

_id_1B47( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_2._id_2426 = 1;
    var_2._id_2389 = 0;
    var_2._id_00BA = var_0;
    var_2._id_120C = var_1;
    return var_2;
}

_id_1B49( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_2._id_2426 = 0;
    var_2._id_2389 = 0;
    var_2._id_243C = 1;
    var_2._id_00BA = var_0;
    var_2._id_120C = var_1;
    return var_2;
}

_id_1B44( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_2._id_2426 = 0;
    var_2._id_2389 = 0;
    var_2._id_00BA = var_0;
    var_2._id_120C = var_1;
    return var_2;
}

_id_1B46( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_2._id_2426 = 0;
    var_2._id_2389 = 0;
    var_2._id_00BA = var_0;
    var_2._id_120C = var_1;
    return var_2;
}

_id_1B48( var_0 )
{
    return var_0._id_01A8 + ( 0, 0, 32 );
}

_id_1DF2()
{
    if ( self _meth_806A() == "crouch" )
        var_0 = self._id_01A8 + ( 0, 0, 24 );
    else if ( self _meth_806A() == "prone" )
        var_0 = self._id_01A8 + ( 0, 0, 10 );
    else
        var_0 = self._id_01A8 + ( 0, 0, 32 );

    return var_0;
}

_id_1B45( var_0 )
{
    return var_0._id_01A8;
}

_id_1CAD( var_0 )
{
    var_1 = _func_001C( var_0 );

    if ( var_1 == "" )
        return ( 0, 0, 0 );

    var_2 = _func_0070( var_1, " " );

    if ( var_2.size < 3 )
        return ( 0, 0, 0 );

    _func_0017( "tempR", var_2[0] );
    _func_0017( "tempG", var_2[1] );
    _func_0017( "tempB", var_2[2] );
    return ( _func_001E( "tempR" ), _func_001E( "tempG" ), _func_001E( "tempB" ) );
}

_id_3C37( var_0, var_1 )
{
    if ( var_0.size <= var_1.size )
        return var_0;

    if ( _func_006E( var_0, var_0.size - var_1.size, var_0.size ) == var_1 )
        return _func_006E( var_0, 0, var_0.size - var_1.size );

    return var_0;
}

_id_0573( var_0 )
{
    var_1 = self _meth_813F();
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == var_0 )
            continue;
        else
            self _meth_80F1( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_334C()
{
    var_0 = _func_00E3();
    var_0._id_2BB2 = self _meth_8110();
    var_0._id_05F9 = self._id_3349;
    var_0._id_11BD = self _meth_80F3();
    var_1 = self _meth_813F();
    var_0._id_448E = [];
    var_2 = var_1;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];

        if ( _func_009B( var_3 ) == "exclusive" )
            continue;

        if ( _func_009B( var_3 ) == "altmode" )
            continue;

        var_4 = _func_00E3();
        var_4._id_0186 = var_3;
        var_4._id_0F58 = self _meth_812E( var_3, "right" );
        var_4._id_0F57 = self _meth_812E( var_3, "left" );
        var_4._id_3BEA = self _meth_812F( var_3 );

        if ( _func_0012( self._id_3DE8 ) && self._id_3DE8 == var_3 )
            var_4._id_3BEA--;

        var_0._id_448E[var_0._id_448E.size] = var_4;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    self._id_34D8 = var_0;
}

_id_325C()
{
    var_0 = self._id_34D8;
    self _meth_810F( var_0._id_2BB2 );
    var_1 = var_0._id_448E;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        _id_0532( var_2._id_0186, _func_0045( _func_00BA( "mp/camoTable.csv", 1, self._id_26CE, 0 ) ) );
        self _meth_812C( var_2._id_0186, var_2._id_0F58, "right" );

        if ( _func_006C( var_2._id_0186, "akimbo" ) )
            self _meth_812C( var_2._id_0186, var_2._id_0F57, "left" );

        self _meth_812D( var_2._id_0186, var_2._id_3BEA );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = var_0._id_05F9;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        _id_0563( var_6, var_5._id_029D, var_5._id_012A );
    }

    __asm_var_clear( 2 )

    if ( self _meth_80F3() == "none" )
    {
        var_2 = var_0._id_11BD;

        if ( var_2 == "none" )
            var_2 = _id_0362::_id_1D1D();

        self _meth_80C3( var_2 );
        self _meth_80F7( var_2 );
    }
}

_id_0563( var_0, var_1, var_2 )
{
    self._id_3349[var_0]._id_029D = var_1;
    self._id_3349[var_0]._id_012A = var_2;
    self _meth_813C( var_0, var_1, var_2 );
}

_id_23D3( var_0 )
{
    if ( _func_0045( var_0 ) != var_0 )
        return 1;

    return 0;
}

_id_314B( var_0, var_1 )
{
    var_2 = "scr_" + level._id_1AD1 + "_" + var_0;
    level._id_4407[var_2] = _func_00E3();
    level._id_4407[var_2]._id_41BA = _func_001D( var_2, var_1 );
    level._id_4407[var_2]._id_029D = "int";
    level._id_4407[var_2]._id_2B50 = "update_" + var_0;
}

_id_314A( var_0, var_1 )
{
    var_2 = "scr_" + level._id_1AD1 + "_" + var_0;
    level._id_4407[var_2] = _func_00E3();
    level._id_4407[var_2]._id_41BA = _func_001E( var_2, var_1 );
    level._id_4407[var_2]._id_029D = "float";
    level._id_4407[var_2]._id_2B50 = "update_" + var_0;
}

_id_3149( var_0, var_1 )
{
    var_2 = "scr_" + level._id_1AD1 + "_" + var_0;
    level._id_4407[var_2] = _func_00E3();
    level._id_4407[var_2]._id_41BA = _func_001C( var_2, var_1 );
    level._id_4407[var_2]._id_029D = "string";
    level._id_4407[var_2]._id_2B50 = "update_" + var_0;
}

_id_3700( var_0, var_1 )
{
    var_0 = "scr_" + level._id_1AD1 + "_" + var_0;
    level._id_2CD3[var_0] = var_1;
}

_id_1E54( var_0 )
{
    var_0 = "scr_" + level._id_1AD1 + "_" + var_0;

    if ( _func_0012( level._id_2CD3 ) && _func_0012( level._id_2CD3[var_0] ) )
        return level._id_2CD3[var_0];

    return level._id_4407[var_0]._id_41BA;
}

_id_412E()
{
    while ( game["state"] == "playing" )
    {
        var_0 = _func_00B6( level._id_4407 );
        var_1 = var_0;

        for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
        {
            var_2 = var_1[var_4];

            if ( level._id_4407[var_2]._id_029D == "string" )
                var_3 = _id_1DAC( var_2, level._id_4407[var_2]._id_41BA );
            else if ( level._id_4407[var_2]._id_029D == "float" )
                var_3 = _id_1CC7( var_2, level._id_4407[var_2]._id_41BA );
            else
                var_3 = _id_1CF4( var_2, level._id_4407[var_2]._id_41BA );

            if ( var_3 != level._id_4407[var_2]._id_41BA )
            {
                level._id_4407[var_2]._id_41BA = var_3;
                level notify( level._id_4407[var_2]._id_2B50, var_3 );
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
        wait 1.0;
    }
}

_id_2439()
{
    if ( !level._id_3D7E )
        return 0;

    if ( _id_1E54( "winlimit" ) != 1 && _id_1E54( "roundlimit" ) != 1 )
        return 1;

    return 0;
}

_id_23CE()
{
    if ( !level._id_3D7E )
        return 1;

    if ( _id_1E54( "roundlimit" ) > 1 && game["roundsPlayed"] == 0 )
        return 1;

    if ( _id_1E54( "winlimit" ) > 1 && game["roundsWon"]["allies"] == 0 && game["roundsWon"]["axis"] == 0 )
        return 1;

    return 0;
}

_id_2405()
{
    if ( !level._id_3D7E )
        return 1;

    if ( _id_1E54( "roundlimit" ) > 1 && game["roundsPlayed"] >= _id_1E54( "roundlimit" ) - 1 )
        return 1;

    if ( _id_1E54( "winlimit" ) > 1 && game["roundsWon"]["allies"] >= _id_1E54( "winlimit" ) - 1 && game["roundsWon"]["axis"] >= _id_1E54( "winlimit" ) - 1 )
        return 1;

    return 0;
}

_id_43DE()
{
    if ( !level._id_3D7E )
        return 1;

    if ( _func_0012( level._id_2C4B ) )
        return 0;

    if ( _id_1E54( "winlimit" ) == 1 && _id_210E() )
        return 1;

    if ( _id_1E54( "roundlimit" ) == 1 )
        return 1;

    return 0;
}

_id_43DD()
{
    if ( level._id_19E1 )
        return 1;

    if ( !level._id_3D7E )
        return 1;

    if ( _id_210A() || _id_210E() )
        return 1;

    return 0;
}

_id_210A()
{
    if ( _id_1E54( "roundlimit" ) <= 0 )
        return 0;

    return game["roundsPlayed"] >= _id_1E54( "roundlimit" );
}

_id_210C()
{
    if ( _id_2417() )
        return 0;

    if ( _id_1E54( "scorelimit" ) <= 0 )
        return 0;

    if ( level._id_3D7E )
    {
        if ( game["teamScores"]["allies"] >= _id_1E54( "scorelimit" ) || game["teamScores"]["axis"] >= _id_1E54( "scorelimit" ) )
            return 1;
    }
    else
    {
        for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
        {
            var_1 = level._id_2EEE[var_0];

            if ( _func_0012( var_1._id_01EF ) && var_1._id_01EF >= _id_1E54( "scorelimit" ) )
                return 1;
        }
    }

    return 0;
}

_id_210E()
{
    if ( _id_1E54( "winlimit" ) <= 0 )
        return 0;

    if ( !level._id_3D7E )
        return 1;

    if ( _id_1DD1( "allies" ) >= _id_1E54( "winlimit" ) || _id_1DD1( "axis" ) >= _id_1E54( "winlimit" ) )
        return 1;

    return 0;
}

_id_1DD8()
{
    if ( _id_2439() )
    {
        if ( _id_1E54( "roundlimit" ) )
            return _id_1E54( "roundlimit" );
        else
            return _id_1E54( "winlimit" );
    }
    else
        return _id_1E54( "scorelimit" );
}

_id_1DD1( var_0 )
{
    return game["roundsWon"][var_0];
}

_id_2417()
{
    return level._id_2B9A;
}

_id_1E35()
{
    if ( _id_22DA() && ( !_func_0012( game["inNukeOvertime"] ) || !game["inNukeOvertime"] ) )
    {
        var_0 = _func_0045( _func_001C( "overtimeTimeLimit" ) );

        if ( _func_0012( var_0 ) )
        {
            return var_0;
            return;
        }

        return 1;
        return;
    }
    else if ( _func_0012( level._id_122E ) && level._id_122E && _func_0012( level._id_0B61 ) && level._id_0B61 > 0 )
        return _id_1E54( "timelimit" ) + level._id_0B61 * level._id_122F;
    else
        return _id_1E54( "timelimit" );
}

_id_1CDC()
{
    if ( _id_22DA() )
        return 0;
    else if ( _func_0012( game["inNukeOvertime"] ) && game["inNukeOvertime"] )
        return 0;
    else
        return _id_1E54( "halftime" );
}

_id_22DA()
{
    return _func_0012( game["status"] ) && game["status"] == "overtime";
}

_id_1AC5()
{
    if ( _func_0012( level._id_1AC5 ) )
        return level._id_1AC5;

    if ( level._id_3D7E )
        return level._id_1FEE["axis"] && level._id_1FEE["allies"];

    return level._id_27EB > 1;
}

_id_1C52( var_0 )
{
    var_1 = ( 0, 0, 0 );

    if ( !var_0.size )
        return undefined;

    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_1 += var_3._id_01A8;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_5 = _func_0045( var_1[0] / var_0.size );
    var_6 = _func_0045( var_1[1] / var_0.size );
    var_7 = _func_0045( var_1[2] / var_0.size );
    var_1 = ( var_5, var_6, var_7 );
    return var_1;
}

_id_1D27( var_0 )
{
    var_1 = [];
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_00E5( var_3 ) )
            continue;

        if ( level._id_3D7E && _func_0012( var_0 ) )
        {
            if ( var_0 == var_3._id_01BC["team"] )
                var_1[var_1.size] = var_3;

            continue;
        }

        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_37A8( var_0 )
{
    if ( _func_0012( self._id_0E25 ) )
        self._id_0E25._id_0028 = 0;

    self._id_4196 = var_0;
    _id_0362::_id_050F();
    self notify( "using_remote" );
}

_id_1DCB()
{
    return self._id_4196;
}

_id_1A08( var_0 )
{
    if ( _func_0012( level._id_2118 ) )
    {
        self _meth_811F( 1 );
        return;
    }

    self _meth_811F( var_0 );
}

_id_0F50()
{
    if ( _func_0012( self._id_0E25 ) )
        self._id_0E25._id_0028 = 1;

    self._id_4196 = undefined;
    _id_0362::_id_0516();
    var_0 = self _meth_80F3();

    if ( var_0 == "none" || _id_2401( var_0 ) )
        self _meth_80F7( _id_0362::_id_1D1D() );

    _id_1A08( 0 );
    self notify( "stopped_using_remote" );
}

_id_246D()
{
    return _func_0012( self._id_4196 );
}

_id_2438()
{
    return _func_0012( self._id_2438 ) && self._id_2438;
}

_id_3050( var_0 )
{
    if ( !_func_0012( level._id_3053 ) )
        level._id_3053 = [];

    level._id_3053[var_0] = [];
}

_id_304E( var_0, var_1 )
{
    level._id_3053[var_0][level._id_3053[var_0].size] = var_1;
}

_id_3052( var_0 )
{
    var_1 = undefined;
    var_2 = [];
    var_3 = level._id_3053[var_0];

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( !_func_0012( var_4 ) )
            continue;

        if ( !_func_0012( var_1 ) )
        {
            var_1 = var_4;
            continue;
        }

        var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    level._id_3053[var_0] = var_2;
    return var_1;
}

_id_0532( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = -1;

    if ( _func_006C( var_0, "_akimbo" ) || _func_0012( var_2 ) && var_2 == 1 )
        self _meth_80F0( var_0, var_1, 1 );
    else
        self _meth_80F0( var_0, var_1, 0 );
}

_id_0536( var_0 )
{
    if ( _func_0012( self._id_2D60[var_0] ) )
        return 1;

    return 0;
}

_id_1EA8( var_0, var_1, var_2 )
{
    if ( _func_006C( var_0, "specialty_weapon_" ) )
    {
        _id_0567( var_0, var_1 );
        return;
    }

    _id_0567( var_0, var_1, var_2 );
}

_id_1EA9( var_0, var_1 )
{
    if ( var_0 == "none" || var_0 == "specialty_null" )
        self _meth_810D( "none" );
    else
    {
        self._id_2FBD = var_0;

        if ( _func_006C( var_0, "_mp" ) )
        {
            switch ( var_0 )
            {
                case "mortar_shelljugg_mp":
                case "mortar_shell_mp":
                case "thermobaric_grenade_mp":
                case "frag_grenade_mp":
                    self _meth_810D( "frag" );
                    break;
                case "throwingknifejugg_mp":
                case "throwingknife_mp":
                    self _meth_810D( "throwingknife" );
                    break;
                case "motion_sensor_mp":
                case "emp_grenade_mp":
                case "flash_grenade_mp":
                case "trophy_mp":
                    self _meth_810D( "flash" );
                    break;
                case "concussion_grenade_mp":
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                    self _meth_810D( "smoke" );
                    break;
                default:
                    self _meth_810D( "other" );
                    break;
            }

            _id_0532( var_0, 0 );

            if ( _id_0536( "specialty_extra_deadly" ) )
                self _meth_812C( var_0, 2 );
            else
                self _meth_80FA( var_0 );

            _id_0567( var_0, var_1 );
            return;
        }

        _id_0567( var_0, var_1 );
    }
}

_id_1EAA( var_0, var_1 )
{
    if ( var_0 == "none" || var_0 == "specialty_null" )
        self _meth_810F( "none" );
    else
    {
        self._id_3554 = var_0;

        if ( _func_006C( var_0, "_mp" ) )
        {
            switch ( var_0 )
            {
                case "mortar_shelljugg_mp":
                case "mortar_shell_mp":
                case "frag_grenade_mp":
                    self _meth_810F( "frag" );
                    break;
                case "throwingknifejugg_mp":
                case "throwingknife_mp":
                    self _meth_810F( "throwingknife" );
                    break;
                case "motion_sensor_mp":
                case "emp_grenade_mp":
                case "flash_grenade_mp":
                case "trophy_mp":
                    self _meth_810F( "flash" );
                    break;
                case "concussion_grenade_mp":
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                    self _meth_810F( "smoke" );
                    break;
                default:
                    self _meth_810F( "other" );
                    break;
            }

            _id_0532( var_0, 0 );

            switch ( var_0 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenade_mp":
                case "motion_sensor_mp":
                case "emp_grenade_mp":
                case "flash_grenade_mp":
                case "trophy_mp":
                    if ( _id_0536( "specialty_extra_equipment" ) )
                        self _meth_812C( var_0, 2 );
                    else
                        self _meth_812C( var_0, 1 );

                    break;
                default:
                    self _meth_80FA( var_0 );
                    break;
            }

            _id_0567( var_0, var_1 );
            return;
        }

        _id_0567( var_0, var_1 );
    }
}

_id_0567( var_0, var_1, var_2 )
{
    self._id_2D60[var_0] = 1;
    self._id_2D62[var_0] = var_0;
    self._id_2D64[var_0] = var_1;
    self._id_2D63[var_0] = var_2;

    if ( _func_0012( level._id_2D61[var_0] ) )
    {
        if ( _func_0012( var_2 ) )
            self thread [[ level._id_2D61[var_0] ]]( var_2 );
        else
            self thread [[ level._id_2D61[var_0] ]]();
    }

    self _meth_815E( var_0, !_func_0012( level._id_3540[var_0] ), var_1 );
}

_id_0564( var_0 )
{
    if ( var_0 == "specialty_coldblooded" )
        _id_1EA8( "specialty_heartbreaker", 0 );

    if ( var_0 == "specialty_fasterlockon" )
        _id_1EA8( "specialty_armorpiercing", 0 );

    if ( var_0 == "specialty_spygame" )
        _id_1EA8( "specialty_empimmune", 0 );

    if ( var_0 == "specialty_rollover" )
        _id_1EA8( "specialty_assists", 0 );
}

_id_057A( var_0 )
{
    self._id_2D60[var_0] = undefined;
    self._id_2D62[var_0] = undefined;
    self._id_2D64[var_0] = undefined;
    self._id_2D63[var_0] = undefined;

    if ( _func_0012( level._id_2D65[var_0] ) )
        self thread [[ level._id_2D65[var_0] ]]();

    self _meth_8161( var_0, !_func_0012( level._id_3540[var_0] ) );
}

_id_0579( var_0 )
{
    if ( var_0 == "specialty_bulletaccuracy" )
        _id_057A( "specialty_steadyaimpro" );

    if ( var_0 == "specialty_coldblooded" )
        _id_057A( "specialty_heartbreaker" );

    if ( var_0 == "specialty_fasterlockon" )
        _id_057A( "specialty_armorpiercing" );

    if ( var_0 == "specialty_spygame" )
        _id_057A( "specialty_empimmune" );

    if ( var_0 == "specialty_rollover" )
        _id_057A( "specialty_assists" );
}

_id_04FC()
{
    var_0 = self._id_2D60;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( _func_0012( level._id_2D65[var_2] ) )
            self [[ level._id_2D65[var_2] ]]();
    }

    __asm_var_clear( 2 )
    self._id_2D60 = [];
    self._id_2D62 = [];
    self._id_2D64 = [];
    self._id_2D63 = [];
    self _meth_8160();
}

_id_305A( var_0 )
{
    return _id_305B( var_0, 0, var_0.size - 1 );
}

_id_305B( var_0, var_1, var_2 )
{
    var_3 = var_1;
    var_4 = var_2;

    if ( var_2 - var_1 >= 1 )
    {
        var_5 = var_0[var_1];

        while ( var_4 > var_3 )
        {
            while ( var_0[var_3] <= var_5 && var_3 <= var_2 && var_4 > var_3 )
                var_3++;

            while ( var_0[var_4] > var_5 && var_4 >= var_1 && var_4 >= var_3 )
                var_4--;

            if ( var_4 > var_3 )
                var_0 = _id_3C9B( var_0, var_3, var_4 );
        }

        var_0 = _id_3C9B( var_0, var_1, var_4 );
        var_0 = _id_305B( var_0, var_1, var_4 - 1 );
        var_0 = _id_305B( var_0, var_4 + 1, var_2 );
    }
    else
        return var_0;

    return var_0;
}

_id_3C9B( var_0, var_1, var_2 )
{
    var_3 = var_0[var_1];
    var_0[var_1] = var_0[var_2];
    var_0[var_2] = var_3;
    return var_0;
}

_id_0571()
{
    if ( _id_246D() && !_func_0012( self._id_1887 ) )
        thread _id_0470::_id_2EE4( self, self, self, 10000, "MOD_SUICIDE", "frag_grenade_mp", ( 0, 0, 0 ), "none", 0, 1116, 1 );
    else if ( !_id_246D() && !_func_0012( self._id_1887 ) )
        self _meth_80C7();
}

_id_2430( var_0 )
{
    if ( _func_00E5( var_0 ) && !_func_0012( var_0._id_1887 ) )
        return 1;

    return 0;
}

_id_4367( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_00E3();

    if ( _func_0012( var_1 ) )
        thread _id_0362::_id_4391( var_1, var_6 );

    if ( _func_0012( var_2 ) )
        thread _id_0362::_id_4391( var_2, var_6 );

    if ( _func_0012( var_3 ) )
        thread _id_0362::_id_4391( var_3, var_6 );

    if ( _func_0012( var_4 ) )
        thread _id_0362::_id_4391( var_4, var_6 );

    if ( _func_0012( var_5 ) )
        thread _id_0362::_id_4391( var_5, var_6 );

    var_6 thread _id_0577( var_0, self );
    var_6 waittill( "returned", var_7 );
    var_6 notify( "die" );
    return var_7;
}

_id_0577( var_0, var_1 )
{
    self endon( "die" );

    for ( var_2 = 0.05; var_0 > 0; var_0 -= var_2 )
    {
        if ( _func_00F1( var_1 ) && !_id_2430( var_1 ) )
            var_1 waittill( "spawned_player" );

        if ( _func_001D( "ui_inprematch" ) )
            level waittill( "prematch_over" );

        wait( var_2 );
    }

    self notify( "returned", "timeout" );
}

_id_2DF4()
{
    var_0 = _func_003D( 1, 8 );

    if ( self._id_0278 == "axis" )
        self _meth_82D3( "generic_death_russian_" + var_0 );
    else
        self _meth_82D3( "generic_death_american_" + var_0 );
}

_id_30C5()
{
    if ( !_func_00F1( self ) )
        return 0;

    return level._id_30C3 && !self._id_4192;
}

_id_2FEA()
{
    return level._id_2C49 && _func_001D( "xblive_privatematch" );
}

_id_27B1()
{
    return level._id_2C49 && !_func_001D( "xblive_privatematch" );
}

_id_367C( var_0, var_1, var_2, var_3 )
{

}

_id_1707( var_0 )
{
    self endon( "altscene" );
    var_0 waittill( "death" );
    self notify( "end_altScene" );
}

_id_1CD2()
{
    return _id_1E54( "numlives" );
}

_id_1E96( var_0 )
{
    self._id_0FA8 = var_0;
}

_id_0910( var_0, var_1, var_2 )
{
    if ( var_0.size != 0 )
    {
        for ( var_3 = var_0.size; var_3 >= var_2; var_3-- )
            var_0[var_3 + 1] = var_0[var_3];
    }

    var_0[var_2] = var_1;
}

_id_1DAC( var_0, var_1 )
{
    var_2 = var_1;
    var_2 = _func_001C( var_0, var_1 );
    return var_2;
}

_id_1CF4( var_0, var_1 )
{
    var_2 = var_1;
    var_2 = _func_001D( var_0, var_1 );
    return var_2;
}

_id_1CC7( var_0, var_1 )
{
    var_2 = var_1;
    var_2 = _func_001E( var_0, var_1 );
    return var_2;
}

_id_23B4()
{
    return _func_0012( self._id_0E69 );
}

_id_251F( var_0 )
{
    if ( _id_0536( "specialty_explosivebullets" ) )
        return 0;

    if ( _func_0012( self._id_23FA ) && self._id_23FA == 1 )
        return 0;

    var_1 = self._id_01BC["killstreaks"];

    if ( _func_0012( level._id_253B[var_0] ) && _func_0012( self._id_3C28 ) && self._id_3C28 != "support" )
    {
        for ( var_2 = 1; var_2 < 4; var_2++ )
        {
            if ( _func_0012( var_1[var_2] ) && _func_0012( var_1[var_2]._id_3C23 ) && var_1[var_2]._id_3C23 == level._id_253B[var_0] && _func_0012( var_1[var_2]._id_266D ) && var_1[var_2]._id_266D == self._id_01BC["deaths"] )
                return _id_3C27( level._id_253B[var_0] );
        }

        return 0;
    }

    return !_id_2401( var_0 );
}

_id_3C27( var_0 )
{
    var_1 = _id_04B6::_id_1E05( var_0 );
    var_2 = _id_04B6::_id_1D56();
    var_3 = _id_04B6::_id_1E05( var_2 );
    return var_1 < var_3;
}

_id_23F6()
{
    if ( _func_0012( self._id_23F6 ) && self._id_23F6 == 1 )
        return 1;

    if ( _func_0012( self._id_23F7 ) && self._id_23F7 == 1 )
        return 1;

    if ( _func_0012( self._id_23F8 ) && self._id_23F8 == 1 )
        return 1;

    if ( _func_0012( self._id_23FA ) && self._id_23FA == 1 )
        return 1;

    if ( _func_0012( self._id_23F9 ) && self._id_23F9 == 1 )
        return 1;

    return 0;
}

_id_2401( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( var_0 == "none" )
        return 0;

    if ( isdestructibleweapon( var_0 ) )
        return 0;

    if ( isbombsiteweapon( var_0 ) )
        return 0;

    if ( _func_006C( var_0, "killstreak" ) )
        return 1;

    if ( _func_006C( var_0, "cobra" ) )
        return 1;

    var_1 = _func_0070( var_0, "_" );
    var_2 = 0;
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4 == "mp" )
        {
            var_2 = 1;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !var_2 )
        var_0 += "_mp";

    if ( _func_0012( level._id_253B[var_0] ) )
        return 1;

    if ( _id_049E::_id_2390( var_0 ) )
        return 1;

    var_6 = _func_009B( var_0 );

    if ( _func_0012( var_6 ) && var_6 == "exclusive" )
        return 1;

    return 0;
}

isdestructibleweapon( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    switch ( var_0 )
    {
        case "barrel_mp":
        case "destructible_car":
        case "destructible_toy":
        case "destructible":
            return 1;
    }

    return 0;
}

isbombsiteweapon( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    switch ( var_0 )
    {
        case "bomb_site_mp":
        case "briefcase_bomb_mp":
            return 1;
    }

    return 0;
}

_id_23C9( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( var_0 == "turret_minigun_mp" )
        return 1;

    if ( _func_006C( var_0, "_bipod_" ) )
        return 1;

    return 0;
}

_id_23FB( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    switch ( var_0 )
    {
        case "iw6_riotshieldjugg_mp":
        case "iw6_knifeonlyjugg_mp":
        case "iw5_usp45jugg_mp":
        case "iw5_mp412jugg_mp":
        case "iw5_m60jugg_mp":
        case "smoke_grenadejugg_mp":
        case "throwingknifejugg_mp":
        case "mortar_shelljugg_mp":
            return 1;
    }

    return 0;
}

_id_1E5B( var_0 )
{
    var_1 = _id_1C59( var_0 );

    if ( is_aliens() )
        var_2 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 4, var_1, 2 );
    else
        var_2 = _func_00BA( "mp/statstable.csv", 4, var_1, 2 );

    if ( var_2 == "" )
    {
        var_3 = _id_3C37( var_0, "_mp" );

        if ( is_aliens() )
            var_2 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 4, var_3, 2 );
        else
            var_2 = _func_00BA( "mp/statstable.csv", 4, var_3, 2 );
    }

    if ( _id_23C9( var_0 ) )
        var_2 = "weapon_mg";
    else if ( _id_2401( var_0 ) )
        var_2 = "killstreak";
    else if ( var_0 == "none" )
        var_2 = "other";
    else if ( var_2 == "" )
        var_2 = "other";

    return var_2;
}

_id_1E55( var_0 )
{
    var_1 = [];

    for ( var_2 = 11; var_2 <= 21; var_2++ )
    {
        var_3 = _func_00BA( "mp/statstable.csv", 4, var_0, var_2 );

        if ( var_3 == "" )
            break;

        var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_1C59( var_0 )
{
    var_1 = _func_0070( var_0, "_" );

    if ( var_1[0] == "iw5" || var_1[0] == "iw6" )
        var_1[0] = var_1[0] + "_" + var_1[1];
    else if ( var_1[0] == "alt" )
        var_1[0] = var_1[1] + "_" + var_1[2];

    return var_1[0];
}

_id_1936( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    var_2 = 0;

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( var_0[var_3] == "a" && var_0[var_3 + 1] == "k" && var_0[var_3 + 2] == "i" && var_0[var_3 + 3] == "m" && var_0[var_3 + 4] == "b" && var_0[var_3 + 5] == "o" )
        {
            var_2 = var_3;
            break;
        }
    }

    var_0 = _func_006E( var_0, 0, var_2 ) + _func_006E( var_0, var_2 + 6, var_0.size );

    if ( var_1 )
        var_0 += "_akimbo";

    return var_0;
}

_id_2F38( var_0, var_1 )
{
    _func_00EC( var_1, var_0 );
}

_id_268E( var_0, var_1 )
{
    var_2 = 1;

    for ( var_3 = 0; var_3 < var_1; var_3++ )
        var_2 *= 10;

    var_4 = var_0 * var_2;
    var_4 = _func_0045( var_4 );
    var_4 /= var_2;
    return var_4;
}

_id_32BB( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = "nearest";

    var_3 = 1;

    for ( var_4 = 0; var_4 < var_1; var_4++ )
        var_3 *= 10;

    var_5 = var_0 * var_3;

    if ( var_2 == "up" )
        var_6 = _func_004B( var_5 );
    else if ( var_2 == "down" )
        var_6 = _func_004A( var_5 );
    else
        var_6 = var_5 + 0.5;

    var_5 = _func_0045( var_6 );
    var_5 /= var_3;
    return var_5;
}

_id_2ED5( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_0F51 == var_0 )
            return var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return undefined;
}

_id_2435()
{
    if ( !_id_30C5() )
        return 0;

    return self _meth_80B2( "restXPGoal" ) > self _meth_80B2( "experience" );
}

_id_3C36( var_0 )
{
    var_1 = _func_0070( var_0, "." );
    var_2 = _func_0045( var_1[0] );

    if ( _func_0012( var_1[1] ) )
    {
        var_3 = 1;

        for ( var_4 = 0; var_4 < var_1[1].size; var_4++ )
            var_3 *= 0.1;

        var_2 += _func_0045( var_1[1] ) * var_3;
    }

    return var_2;
}

_id_3729( var_0 )
{
    self _meth_803B();
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 != var_0 )
        {
            self _meth_832A( var_2 );
            continue;
        }

        self _meth_8329( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2785( var_0 )
{
    self _meth_803B();
    thread _id_057C( var_0 );
}

_id_057C( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = level._id_2EEE;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( var_2._id_0278 == var_0 )
            {
                self _meth_8329( var_2 );
                continue;
            }

            self _meth_832A( var_2 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level waittill( "joined_team" );
    }
}

_id_277A( var_0 )
{
    self _meth_803B();
    thread _id_057B( var_0 );
}

_id_057B( var_0 )
{
    self endon( "death" );
    var_1 = var_0._id_0278;

    for (;;)
    {
        if ( level._id_3D7E )
        {
            var_2 = level._id_2EEE;

            for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
            {
                var_3 = var_2[var_4];

                if ( var_3._id_0278 != var_1 )
                {
                    self _meth_8329( var_3 );
                    continue;
                }

                self _meth_832A( var_3 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
        }
        else
        {
            var_5 = level._id_2EEE;

            for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
            {
                var_3 = var_5[var_6];

                if ( var_3 != var_0 )
                {
                    self _meth_8329( var_3 );
                    continue;
                }

                self _meth_832A( var_3 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
        }

        level waittill( "joined_team" );
    }
}

_id_1D50()
{
    var_0 = _func_0120( "lifeCount" );

    if ( var_0 < level._id_27E1 )
        _func_011F( "lifeCount", var_0 + 1 );

    return var_0;
}

_id_22A1()
{
    if ( !_func_0012( game["flags"] ) )
        game["flags"] = [];
}

_id_1AC2( var_0, var_1 )
{
    game["flags"][var_0] = var_1;
}

_id_1AC0( var_0 )
{
    return game["flags"][var_0];
}

_id_1AC3( var_0 )
{
    game["flags"][var_0] = 1;
    level notify( var_0 );
}

_id_1AC1( var_0 )
{
    game["flags"][var_0] = 0;
}

_id_1AC4( var_0 )
{
    while ( !_id_1AC0( var_0 ) )
        level waittill( var_0 );
}

_id_242C( var_0 )
{
    if ( var_0 == "MOD_RIFLE_BULLET" || var_0 == "MOD_PISTOL_BULLET" )
        return 1;

    return 0;
}

_id_23A8( var_0 )
{
    var_1 = "MOD_RIFLE_BULLET MOD_PISTOL_BULLET MOD_HEAD_SHOT";

    if ( _func_006C( var_1, var_0 ) )
        return 1;

    return 0;
}

_id_22B5()
{
    if ( !_func_0012( level._id_2662 ) )
        level._id_2662 = [];
}

_id_2661( var_0, var_1 )
{
    level._id_2662[var_0] = var_1;
}

_id_265F( var_0 )
{
    return level._id_2662[var_0];
}

_id_2663( var_0 )
{
    level._id_2662[var_0] = 1;
    level notify( var_0 );
}

_id_2660( var_0 )
{
    level._id_2662[var_0] = 0;
    level notify( var_0 );
}

_id_2664( var_0 )
{
    while ( !_id_265F( var_0 ) )
        level waittill( var_0 );
}

_id_2665( var_0 )
{
    while ( _id_265F( var_0 ) )
        level waittill( var_0 );
}

_id_22A3()
{
    if ( !_func_0012( level._id_1EC5 ) )
    {
        level._id_1EC5["killstreakTable"] = _func_00E3();
        level._id_1EC5["killstreakTable"]._id_2D20 = "mp/killstreakTable.csv";
        level._id_1EC5["killstreakTable"]._id_21DE = 0;
        level._id_1EC5["killstreakTable"]._id_3114 = 1;
        level._id_1EC5["killstreakTable"]._id_2A44 = 2;
        level._id_1EC5["killstreakTable"]._id_1358 = 3;
        level._id_1EC5["killstreakTable"]._id_251D = 4;
        level._id_1EC5["killstreakTable"]._id_164D = 5;
        level._id_1EC5["killstreakTable"]._id_39BC = 6;
        level._id_1EC5["killstreakTable"]._id_164C = 7;
        level._id_1EC5["killstreakTable"]._id_07BF = 8;
        level._id_1EC5["killstreakTable"]._id_1729 = 9;
        level._id_1EC5["killstreakTable"]._id_1739 = 10;
        level._id_1EC5["killstreakTable"]._id_4476 = 11;
        level._id_1EC5["killstreakTable"]._id_3365 = 12;
        level._id_1EC5["killstreakTable"]._id_2163 = 13;
        level._id_1EC5["killstreakTable"]._id_2CC5 = 14;
        level._id_1EC5["killstreakTable"]._id_1584 = 15;
        level._id_1EC5["killstreakTable"]._id_402E = 16;
        level._id_1EC5["killstreakTable"]._id_07B4 = 17;
    }
}

iskillstreakdenied()
{
    return _id_23C6() || _id_238E() || _id_2416();
}

_id_23C6()
{
    if ( self._id_0278 == "spectator" )
        return 0;

    if ( level._id_3D7E )
        return level._id_3D81[self._id_0278] || _func_0012( self._id_168F ) && self._id_168F || level._id_3D89[self._id_0278];
    else
        return _func_0012( level._id_1692 ) && level._id_1692 != self || _func_0012( self._id_168F ) && self._id_168F || _func_0012( level._id_2B6B._id_01C2 ) && self != level._id_2B6B._id_01C2 && level._id_3D89[self._id_0278];
}

_id_238E()
{
    if ( self._id_0278 == "spectator" )
        return 0;

    if ( level._id_3D7E )
        return level._id_3D7B[self._id_0278];
    else
        return _func_0012( level._id_0744 ) && level._id_0744 != self;
}

_id_2416()
{
    if ( self._id_0278 == "spectator" )
        return 0;

    return _func_0012( self._id_2B62 );
}

_id_1D9B( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2._id_1F28 == var_0 )
            return var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return undefined;
}

_id_3D8C( var_0, var_1, var_2, var_3 )
{
    if ( level._id_1FB0 )
        return;

    var_4 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( _func_0012( var_2 ) && var_5._id_0278 != var_2 )
            continue;

        if ( !_func_00F1( var_5 ) )
            continue;

        var_5 thread _id_047F::_id_2EC5( var_0, var_1, var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_23AA( var_0 )
{
    switch ( _id_1E5B( var_0 ) )
    {
        case "weapon_shotgun":
        case "weapon_lmg":
        case "weapon_dmr":
        case "weapon_sniper":
        case "weapon_riot":
        case "weapon_assault":
        case "weapon_smg":
            return 1;
        default:
            return 0;
    }
}

_id_23AB( var_0 )
{
    switch ( _id_1E5B( var_0 ) )
    {
        case "weapon_machine_pistol":
        case "weapon_pistol":
        case "weapon_projectile":
            return 1;
        default:
            return 0;
    }
}

_id_1D1C( var_0 )
{
    var_1 = undefined;
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_0 ) && var_3._id_0278 != var_0 )
            continue;

        if ( !_id_2430( var_3 ) && !var_3 _id_048A::_id_27FE() )
            continue;

        var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1DA2()
{
    var_0 = [];
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_id_2430( var_2 ) && !var_2 _id_048A::_id_27FE() )
            continue;

        var_0[var_0.size] = var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_43AD( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_2 = 0;

    if ( !_func_0012( var_1 ) )
        var_1 = 0.05;

    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    for (;;)
    {
        if ( self._id_010C != self._id_0163 )
            var_2 = 0;
        else
            var_2 += var_1;

        wait( var_1 );

        if ( self._id_010C == self._id_0163 && var_2 >= var_0 )
            break;
    }

    return;
}

_id_0971( var_0, var_1 )
{
    var_2 = var_0;

    if ( _func_0012( level.attachmentmap_basetounique[var_1] ) && _func_0012( level.attachmentmap_basetounique[var_1][var_0] ) )
        var_2 = level.attachmentmap_basetounique[var_1][var_0];
    else
    {
        if ( is_aliens() )
            var_3 = _func_00BA( "mp/alien/mode_string_tables/alien_statstable.csv", 4, var_1, 2 );
        else
            var_3 = _func_00BA( "mp/statstable.csv", 4, var_1, 2 );

        if ( _func_0012( level.attachmentmap_basetounique[var_3] ) && _func_0012( level.attachmentmap_basetounique[var_3][var_0] ) )
            var_2 = level.attachmentmap_basetounique[var_3][var_0];
    }

    return var_2;
}

attachmentperkmap( var_0 )
{
    var_1 = undefined;

    if ( _func_0012( level.attachmentmap_attachtoperk[var_0] ) )
        var_1 = level.attachmentmap_attachtoperk[var_0];

    return var_1;
}

isattachmentsniperscopedefault( var_0, var_1 )
{
    var_2 = _func_0070( var_0, "_" );
    return isattachmentsniperscopedefaulttokenized( var_2, var_1 );
}

isattachmentsniperscopedefaulttokenized( var_0, var_1 )
{
    var_2 = 0;

    if ( var_0.size && _func_0012( var_1 ) )
    {
        var_3 = 0;

        if ( var_0[0] == "alt" )
            var_3 = 1;

        if ( var_0.size >= 3 + var_3 && ( var_0[var_3] == "iw5" || var_0[var_3] == "iw6" ) )
        {
            if ( _func_009A( var_0[var_3] + "_" + var_0[var_3 + 1] + "_" + var_0[var_3 + 2] ) == "sniper" )
                var_2 = var_0[var_3 + 1] + "scope" == var_1;
        }
    }

    return var_2;
}

getattachmentlistbasenames()
{
    var_0 = [];
    var_1 = 0;

    for ( var_2 = _func_00BA( "mp/attachmentTable.csv", 9, var_1, 4 ); var_2 != ""; var_2 = _func_00BA( "mp/attachmentTable.csv", 9, var_1, 4 ) )
    {
        var_0[var_0.size] = var_2;
        var_1++;
    }

    return var_0;
}

getattachmentlistuniqenames()
{
    var_0 = [];
    var_1 = 0;

    for ( var_2 = _func_00BA( "mp/attachmentTable.csv", 0, var_1, 4 ); var_2 != ""; var_2 = _func_00BA( "mp/attachmentTable.csv", 0, var_1, 4 ) )
    {
        var_0[var_0.size] = var_2;
        var_1++;
    }

    return var_0;
}

buildattachmentmaps()
{
    var_0 = getattachmentlistuniqenames();
    level.attachmentmap_uniquetobase = [];
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];
        var_3 = _func_00BA( "mp/attachmenttable.csv", 4, var_2, 5 );

        if ( var_2 == var_3 )
            continue;

        level.attachmentmap_uniquetobase[var_2] = var_3;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_5 = [];
    var_6 = 1;

    for ( var_7 = _func_00BB( "mp/attachmentmap.csv", var_6, 0 ); var_7 != ""; var_7 = _func_00BB( "mp/attachmentmap.csv", var_6, 0 ) )
    {
        var_5[var_5.size] = var_7;
        var_6++;
    }

    var_8 = [];
    var_9 = 1;

    for ( var_10 = _func_00BB( "mp/attachmentmap.csv", 0, var_9 ); var_10 != ""; var_10 = _func_00BB( "mp/attachmentmap.csv", 0, var_9 ) )
    {
        var_8[var_10] = var_9;
        var_9++;
    }

    level.attachmentmap_basetounique = [];
    var_11 = var_5;

    for ( var_16 = _func_00B7( var_11 ); _func_0012( var_16 ); var_16 = _func_00B8( var_11, var_16 ) )
    {
        var_7 = var_11[var_16];
        var_12 = var_8;

        for ( var_15 = _func_00B7( var_12 ); _func_0012( var_15 ); var_15 = _func_00B8( var_12, var_15 ) )
        {
            var_13 = var_12[var_15];
            var_14 = _func_00BA( "mp/attachmentmap.csv", 0, var_7, var_13 );

            if ( var_14 == "" )
                continue;

            if ( !_func_0012( level.attachmentmap_basetounique[var_7] ) )
                level.attachmentmap_basetounique[var_7] = [];

            level.attachmentmap_basetounique[var_7][var_15] = var_14;
        }

        __asm_var_clear( 4 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    level.attachmentmap_attachtoperk = [];
    var_17 = var_0;

    for ( var_20 = _func_00B7( var_17 ); _func_0012( var_20 ); var_20 = _func_00B8( var_17, var_20 ) )
    {
        var_18 = var_17[var_20];
        var_19 = _func_00BA( "mp/attachmenttable.csv", 4, var_18, 12 );

        if ( var_19 == "" )
            continue;

        level.attachmentmap_attachtoperk[var_18] = var_19;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_41B4( var_0 )
{
    if ( _func_0012( level.attachmentmap_uniquetobase[var_0] ) )
        var_0 = level.attachmentmap_uniquetobase[var_0];

    return var_0;
}

_id_0550( var_0 )
{
    _func_00CE( var_0 );

    if ( !_func_0012( level._id_3102 ) )
    {
        level._id_3102 = [];
        level._id_3102[0] = var_0;
    }
    else
        level._id_3102[level._id_3102.size] = var_0;
}

_id_3E3A()
{
    var_0 = _func_00E0( "trigger_hurt", "classname" );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( self _meth_8024( var_2 ) )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = _func_00E0( "radiation", "targetname" );
    var_5 = var_4;

    for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
    {
        var_2 = var_5[var_6];

        if ( self _meth_8024( var_2 ) )
            return 1;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    return 0;
}

_id_3750( var_0 )
{
    if ( var_0 )
        self _meth_8074( 0, 110, 512, 4096, 6, 1.8 );
    else
        self _meth_8074( 0, 0, 512, 512, 4, 0 );
}

_id_253D( var_0, var_1, var_2 )
{
    var_3 = _func_002D( "trigger_radius", var_0, 0, var_1, var_2 );

    for (;;)
    {
        var_3 waittill( "trigger", var_4 );

        if ( !_func_00F1( var_4 ) )
            continue;

        var_4 _meth_80C7();
    }
}

_id_18DD( var_0, var_1, var_2 )
{
    var_3 = _func_0040( var_2 );
    var_4 = _func_0066( var_0._id_002F );
    var_5 = var_1._id_01A8 - var_0._id_01A8;
    var_4 *= ( 1, 1, 0 );
    var_5 *= ( 1, 1, 0 );
    var_5 = _func_005F( var_5 );
    var_4 = _func_005F( var_4 );
    var_6 = _func_005D( var_5, var_4 );

    if ( var_6 >= var_3 )
        return 1;
    else
        return 0;
}

_id_15B2( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_0045( var_2 * 20 );

    for ( var_5 = 0; var_5 < var_4; var_5++ )
        wait 0.05;
}

_id_15BB( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_0045( var_2 * 20 );

    for ( var_5 = 0; var_5 < var_4; var_5++ )
        wait 0.05;
}

_id_0FB4( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) && _func_0012( var_1 ) )
        return var_1;

    if ( !_func_0012( var_1 ) && _func_0012( var_0 ) )
        return var_0;

    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_0[var_0.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_371F( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    if ( !_func_0012( self._id_3103 ) )
        self._id_3103 = var_0;
    else
        self._id_3103 += var_0;

    if ( _func_0012( var_1 ) )
    {
        if ( _func_0012( self._id_3103 ) && var_1 < self._id_3103 )
            var_1 = self._id_3103;

        var_2 = 100 - var_1;
    }
    else
        var_2 = 100 - self._id_3103;

    if ( var_2 < 0 )
        var_2 = 0;

    if ( var_2 > 100 )
        var_2 = 100;

    if ( var_2 == 100 )
    {
        self _meth_8156();
        return;
    }

    self _meth_8155( var_2 );
}

_id_0F06( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_0012( var_3 ) )
            continue;

        var_1[var_1.size] = var_0[var_4];
    }

    __asm_var_clear( 2 )
    return var_1;
}

_id_2B56( var_0 )
{
    self notify( "notusablejoiningplayers" );
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_0 endon( "death" );
    self endon( "notusablejoiningplayers" );

    for (;;)
    {
        level waittill( "player_spawned", var_1 );

        if ( _func_0012( var_1 ) && var_1 != var_0 )
            self _meth_832A( var_1 );
    }
}

_id_2453( var_0, var_1 )
{
    return _func_006E( var_0, 0, var_1.size ) == var_1;
}

_id_144C()
{
    level._id_2533 = 1;
}

_id_16C2()
{
    level._id_2533 = undefined;
}

_id_41B7( var_0, var_1 )
{
    if ( _func_0012( var_0 ) )
        var_2 = var_0;
    else
    {
        var_3 = self._id_01BC["killstreaks"];
        var_2 = var_3[self._id_252C]._id_3C23;
    }

    if ( _func_0012( level._id_2533 ) && level._id_2533 )
        return 0;

    if ( !self _meth_810A() && ( _id_2436( var_2 ) || _id_23B2( var_2 ) ) )
        return 0;

    if ( _id_246D() )
        return 0;

    if ( _func_0012( self._id_3578 ) )
        return 0;

    if ( shouldpreventearlyuse( var_2 ) && level._id_252F )
    {
        if ( level._id_1EF6 - level._id_21FB < level._id_252F )
        {
            if ( !( _func_0012( var_1 ) && var_1 ) )
                self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_FOR_N", level._id_252F - ( level._id_1EF6 - level._id_21FB ) );

            return 0;
        }
    }

    if ( _func_0012( self._id_2B62 ) && self._id_2B62 )
    {
        if ( _id_23FF( var_2 ) )
        {
            if ( !( _func_0012( var_1 ) && var_1 ) )
                self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_FOR_N_WHEN_NUKE", level._id_2B69 );

            return 0;
        }
    }

    if ( _id_23C6() )
    {
        if ( iskillstreakaffectedbyjammer( var_2 ) )
        {
            if ( !( _func_0012( var_1 ) && var_1 ) )
                self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_WHEN_JAMMED" );

            return 0;
        }
    }

    if ( _id_238E() )
    {
        if ( _id_23D4( var_2 ) && var_2 != "air_superiority" )
        {
            if ( !( _func_0012( var_1 ) && var_1 ) )
                self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_WHEN_AA" );

            return 0;
        }
    }

    if ( self _meth_810B() && ( _id_2436( var_2 ) || _id_23B2( var_2 ) ) )
    {
        if ( !( _func_0012( var_1 ) && var_1 ) )
            self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_USING_TURRET" );

        return 0;
    }

    if ( _func_0012( self._id_0148 ) && !_id_0536( "specialty_finalstand" ) )
    {
        if ( !( _func_0012( var_1 ) && var_1 ) )
            self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_IN_LASTSTAND" );

        return 0;
    }

    if ( !_id_0362::_id_248C() )
        return 0;

    if ( _func_0012( level._id_0EE4 ) && _id_23D4( var_2 ) )
    {
        if ( !( _func_0012( var_1 ) && var_1 ) )
            self _meth_80CA( &"KILLSTREAKS_CIVILIAN_AIR_TRAFFIC" );

        return 0;
    }

    return 1;
}

_id_2436( var_0 )
{
    switch ( var_0 )
    {
        case "a10_strafe":
        case "odin_assault":
        case "odin_support":
        case "drone_hive":
        case "heli_pilot":
        case "remote_tank":
        case "vanguard":
        case "remote_uav":
        case "remote_mortar":
        case "osprey_gunner":
        case "predator_missile":
        case "ac130":
        case "helicopter_mk19":
        case "helicopter_minigun":
            return 1;
        default:
            return 0;
    }
}

_id_23B2( var_0 )
{
    switch ( var_0 )
    {
        case "ims":
        case "deployable_exp_ammo":
        case "deployable_grenades":
        case "deployable_ammo":
        case "deployable_vest":
        case "gl_turret":
        case "minigun_turret":
        case "sentry_gl":
        case "sentry":
            return 1;
        default:
            return 0;
    }
}

shouldpreventearlyuse( var_0 )
{
    switch ( var_0 )
    {
        case "helicopter_flares":
        case "gas_airstrike":
        case "a10_strafe":
        case "drone_hive":
        case "heli_pilot":
        case "vanguard":
        case "ac130":
            return 1;
    }

    return 0;
}

_id_23FF( var_0 )
{
    switch ( var_0 )
    {
        case "refill_grenades":
        case "speed_boost":
        case "eyes_on":
        case "high_value_target":
        case "guard_dog":
        case "recon_agent":
        case "agent":
        case "placeable_barrier":
        case "deployable_juicebox":
        case "deployable_grenades":
        case "deployable_ammo":
        case "deployable_vest":
            return 0;
        default:
            return 1;
    }
}

iskillstreakaffectedbyjammer( var_0 )
{
    return _id_23FF( var_0 ) && !_id_23D4( var_0 );
}

_id_23D4( var_0 )
{
    switch ( var_0 )
    {
        case "airdrop_juggernaut_maniac":
        case "airdrop_support":
        case "airdrop_assault":
        case "heli_sniper":
        case "escort_airdrop":
        case "airdrop_juggernaut_recon":
        case "airdrop_juggernaut":
        case "airdrop_remote_tank":
        case "airdrop_sentry_minigun":
        case "littlebird_support":
        case "stealth_airstrike":
        case "helicopter":
        case "precision_airstrike":
        case "helicopter_flares":
        case "a10_strafe":
        case "odin_assault":
        case "odin_support":
        case "heli_pilot":
        case "remote_mortar":
        case "osprey_gunner":
        case "predator_missile":
        case "ac130":
        case "helicopter_minigun":
        case "air_superiority":
            return 1;
        default:
            return 0;
    }
}

_id_2394( var_0 )
{
    var_1 = _id_1D04( var_0 );

    if ( !_func_0012( var_1 ) )
        return 0;

    if ( _func_0045( var_1 ) == 1 )
        return 1;

    return 0;
}

_id_1D14( var_0 )
{
    return _func_00BE( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0 );
}

_id_1D0F( var_0 )
{
    var_1 = _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_21DE );

    if ( var_1 == "" )
        var_2 = -1;
    else
        var_2 = _func_0045( var_1 );

    return var_2;
}

_id_1D13( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_3114 );
}

_id_1D11( var_0 )
{
    return _func_00BC( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_2A44 );
}

_id_1D07( var_0 )
{
    return _func_00BC( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_1358 );
}

_id_1D10( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_251D );
}

_id_1D0A( var_0 )
{
    return _func_00BC( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_164D );
}

_id_1D16( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_39BC );
}

_id_1D09( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_164C );
}

_id_1D03( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_07BF );
}

_id_1D0B( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_1729 );
}

_id_1D0C( var_0 )
{
    return _func_0045( _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_1739 ) );
}

_id_1D18( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_4476 );
}

_id_1D15( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_3365 );
}

_id_1D0E( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_2163 );
}

_id_1D12( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_2CC5 );
}

_id_1D08( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_1584 );
}

_id_1D17( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_402E );
}

_id_1D04( var_0 )
{
    return _func_00BA( level._id_1EC5["killstreakTable"]._id_2D20, level._id_1EC5["killstreakTable"]._id_3114, var_0, level._id_1EC5["killstreakTable"]._id_07B5 );
}

_id_11AC( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    var_1 = var_0;

    if ( _func_0012( level._id_20BF ) )
        var_1 += level._id_20BF.size;

    if ( _func_0012( level._id_26B2 ) )
        var_1 += level._id_26B2.size;

    if ( _func_0012( level._id_4023 ) )
        var_1 += level._id_4023.size;

    return var_1;
}

_id_27F4()
{
    return 8;
}

_id_21DB()
{
    level._id_1889++;
}

_id_12B3()
{
    level._id_1889--;

    if ( level._id_1889 < 0 )
        level._id_1889 = 0;
}

_id_268C( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 1;

    var_0 = _func_0045( var_0 );
    var_1 = 0.1;
    var_2 = var_0 * var_1 / 10 + 1;
    return var_2;
}

_id_07D7()
{
    var_0 = _func_0045( _func_00BA( "mp/gametypesTable.csv", 0, level._id_1AD1, 4 ) );
    return var_0;
}

_id_07CC()
{
    var_0 = _func_0045( _func_00BA( "mp/gametypesTable.csv", 0, level._id_1AD1, 5 ) );
    return var_0;
}

_id_23A7( var_0, var_1 )
{
    var_2 = 4;
    var_3 = 0;
    var_4 = 4;
    var_5 = self _meth_80B2( "weaponRank", var_1 );
    var_6 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_3, _id_1E5B( var_1 ), var_4 ) );
    var_7 = _func_00BA( "mp/weaponRankTable.csv", var_6, var_0, var_2 );

    if ( var_7 != "" )
    {
        if ( var_5 >= _func_0045( var_7 ) )
            return 1;
    }

    return 0;
}

_id_23A6( var_0, var_1 )
{
    if ( _func_0012( self._id_26CA ) && self._id_26CA == var_1 )
    {
        if ( _func_0012( self._id_26CD ) && self._id_26CD == var_0 )
            return 1;
    }
    else if ( _func_0012( self._id_26D1 ) && self._id_26D1 == var_1 )
    {
        if ( _func_0012( self._id_26D4 ) && self._id_26D4 == var_0 )
            return 1;
    }

    return 0;
}

_id_369C( var_0 )
{
    var_1 = _func_012D( "commonOption", "timeLimit" );
    _func_0018( "scr_" + level._id_1AD1 + "_timeLimit", var_1 );
    _id_3146( level._id_1AD1, var_1 );
    var_2 = _func_012D( "commonOption", "scoreLimit" );
    _func_0018( "scr_" + level._id_1AD1 + "_scoreLimit", var_2 );
    _id_3145( level._id_1AD1, var_2 );
    var_3 = _func_012D( "commonOption", "numLives" );
    _func_0018( "scr_" + level._id_1AD1 + "_numLives", var_3 );
    _id_3140( level._id_1AD1, var_3 );
    _func_0018( "scr_player_maxhealth", _func_012D( "commonOption", "maxHealth" ) );
    _func_0018( "scr_player_healthregentime", _func_012D( "commonOption", "healthRegen" ) );
    level._id_27B5 = 0;
    level._id_27B8 = 0;
    _func_0018( "scr_game_spectatetype", _func_012D( "commonOption", "spectateModeAllowed" ) );
    _func_0018( "scr_game_allowkillcam", _func_012D( "commonOption", "showKillcam" ) );
    _func_0018( "scr_game_forceuav", _func_012D( "commonOption", "radarAlwaysOn" ) );
    _func_0018( "scr_" + level._id_1AD1 + "_playerrespawndelay", _func_012D( "commonOption", "respawnDelay" ) );
    _func_0018( "scr_" + level._id_1AD1 + "_waverespawndelay", _func_012D( "commonOption", "waveRespawnDelay" ) );
    _func_0018( "scr_player_forcerespawn", _func_012D( "commonOption", "forceRespawn" ) );
    level._id_27B4 = _func_012D( "commonOption", "allowCustomClasses" );
    _func_0018( "scr_game_hardpoints", _func_012D( "commonOption", "allowKillstreaks" ) );
    _func_0018( "scr_game_perks", _func_012D( "commonOption", "allowPerks" ) );
    _func_0018( "g_hardcore", _func_012D( "commonOption", "hardcoreModeOn" ) );
    _func_0018( "scr_thirdPerson", _func_012D( "commonOption", "forceThirdPersonView" ) );
    _func_0018( "camera_thirdPerson", _func_012D( "commonOption", "forceThirdPersonView" ) );
    _func_0018( "scr_game_onlyheadshots", _func_012D( "commonOption", "headshotsOnly" ) );

    if ( !_func_0012( var_0 ) )
        _func_0018( "scr_team_fftype", _func_012D( "commonOption", "friendlyFire" ) );

    if ( _func_012D( "commonOption", "hardcoreModeOn" ) )
    {
        _func_0018( "scr_team_fftype", 1 );
        _func_0018( "scr_player_maxhealth", 30 );
        _func_0018( "scr_player_healthregentime", 0 );
        _func_0018( "scr_player_respawndelay", 10 );
        _func_0018( "scr_game_allowkillcam", 0 );
        _func_0018( "scr_game_forceuav", 0 );
    }

    _func_0017( "bg_compassShowEnemies", _func_001C( "scr_game_forceuav" ) );
}

_id_314E()
{
    for (;;)
    {
        level waittill( "host_migration_begin" );
        [[ level._id_22B0 ]]();
    }
}

_id_314F( var_0 )
{
    self endon( "disconnect" );

    if ( _func_0012( var_0 ) )
        var_0 endon( "death" );

    for (;;)
    {
        level waittill( "host_migration_begin" );

        if ( _func_0012( self._id_25F8 ) )
            self _meth_814A( self._id_25F8, 0 );
    }
}

_id_1D3A( var_0, var_1 )
{
    var_2 = [];
    var_2["loadoutPrimaryAttachment2"] = "none";
    var_2["loadoutSecondaryAttachment2"] = "none";
    var_2["loadoutPrimary"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "weapon" );
    var_2["loadoutPrimaryAttachment"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "attachment", 0 );
    var_2["loadoutPrimaryAttachment2"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "attachment", 1 );
    var_2["loadoutPrimaryBuff"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "buff" );
    var_2["loadoutPrimaryCamo"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "camo" );
    var_2["loadoutPrimaryReticle"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 0, "reticle" );
    var_2["loadoutSecondary"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "weapon" );
    var_2["loadoutSecondaryAttachment"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "attachment", 0 );
    var_2["loadoutSecondaryAttachment2"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "attachment", 1 );
    var_2["loadoutSecondaryBuff"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "buff" );
    var_2["loadoutSecondaryCamo"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "camo" );
    var_2["loadoutSecondaryReticle"] = _func_012D( "defaultClasses", var_0, var_1, "class", "weaponSetups", 1, "reticle" );
    var_2["loadoutEquipment"] = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 0 );
    var_2["loadoutOffhand"] = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 6 );

    if ( var_2["loadoutOffhand"] == "specialty_null" )
        var_2["loadoutOffhand"] = "none";

    var_2["loadoutPerk1"] = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 1 );
    var_2["loadoutPerk2"] = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 2 );
    var_2["loadoutPerk3"] = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 3 );
    var_3 = _func_012D( "defaultClasses", var_0, var_1, "class", "perks", 5 );

    if ( var_3 != "specialty_null" )
    {
        var_2["loadoutStreakType"] = var_3;
        var_2["loadoutKillstreak1"] = _id_046E::_id_3100( var_0, var_1, var_3, 0 );
        var_2["loadoutKillstreak2"] = _id_046E::_id_3100( var_0, var_1, var_3, 1 );
        var_2["loadoutKillstreak3"] = _id_046E::_id_3100( var_0, var_1, var_3, 2 );
    }

    var_2["loadoutJuggernaut"] = _func_012D( "defaultClasses", var_0, var_1, "juggernaut" );
    return var_2;
}

_id_3101( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( level._id_21FB && !self._id_1FDD )
        self waittill( "giveLoadout" );
    else
        self waittill( "spawned_player" );

    if ( var_0 )
    {
        self notify( "lost_juggernaut" );
        wait 0.5;
    }

    if ( !_func_0012( self._id_23FD ) )
    {
        self._id_29D3 = 0.7;
        _id_0497::_id_40ED();
    }

    self._id_24C5 = 0.7;
    self _meth_80E0();

    if ( !_func_001D( "camera_thirdPerson" ) )
        self _meth_8131( "ui_juggernaut", 1 );

    thread _id_04B5::_id_24C4();

    if ( level._id_1AD1 != "jugg" || _func_0012( level._id_27B7 ) && level._id_27B7 )
        self _meth_815E( "specialty_radarjuggernaut", 1, 0 );

    if ( _func_0012( self._id_23FC ) && self._id_23FC )
    {
        var_1 = _func_002D( "script_model", self._id_01A8 );
        var_1._id_0278 = self._id_0278;
        var_1 _meth_832C( self );
        self._id_2D72 = var_1;
        thread _id_04B5::_id_306F( var_1 );
    }

    level notify( "juggernaut_equipped", self );
    thread _id_04B5::_id_24C7();
}

_id_410A( var_0, var_1 )
{
    self._id_0201 = var_0;

    if ( !_func_0012( var_1 ) )
        var_1 = "";

    self._id_0221 = var_1;
    self _meth_8132( "ui_session_state", _func_0162( var_0 ) );
}

_id_1C78( var_0 )
{
    return level._id_0EF5[var_0];
}

_id_2464()
{
    var_0 = _id_1D27( self._id_0278 );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 != self && ( !_func_0012( var_2._id_0148 ) || !var_2._id_0148 ) )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 1;
}

_id_253C( var_0 )
{
    var_1 = _id_1D27( var_0 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_0148 ) && var_3._id_0148 )
            var_3 thread _id_0470::_id_140E( _func_003D( 1, 3 ) );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3CE0( var_0 )
{
    if ( !_func_0161( self ) )
        self _meth_80F7( var_0 );
    else
        self _meth_80F7( "none" );
}

_id_2392( var_0 )
{
    if ( _func_01E9( var_0 ) && var_0._id_06F4 == 1 )
        return 1;

    if ( _func_01E8( var_0 ) )
        return 1;

    return 0;
}

_id_2465( var_0 )
{
    if ( _id_2392( var_0 ) )
        return 1;

    if ( _func_00F1( var_0 ) )
        return 1;

    return 0;
}

_id_238D( var_0 )
{
    if ( _func_01E9( var_0 ) && var_0._id_06EE == 1 )
        return 1;

    if ( _func_01E8( var_0 ) )
        return 1;

    return 0;
}

_id_23DA( var_0 )
{
    if ( _id_238D( var_0 ) )
        return 1;

    if ( _func_00F1( var_0 ) )
        return 1;

    return 0;
}

_id_1E27( var_0 )
{
    var_1 = 0;

    if ( level._id_3D7E )
    {
        switch ( var_0 )
        {
            case "axis":
                var_1 = 1;
                break;
            case "allies":
                var_1 = 2;
                break;
        }
    }

    return var_1;
}

_id_23DE( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_3 ) )
    {
        if ( _func_0012( var_3._id_01AB ) )
        {
            if ( var_3._id_0063 == "script_vehicle" )
                return 0;

            if ( var_3._id_0063 == "misc_turret" )
                return 0;

            if ( var_3._id_0063 == "script_model" )
                return 0;
        }

        if ( _func_0012( var_3._id_06F5 ) )
        {
            if ( var_3._id_06F5 == "dog" || var_3._id_06F5 == "alien" )
                return 0;
        }
    }

    return ( var_1 == "head" || var_1 == "helmet" ) && var_2 != "MOD_MELEE" && var_2 != "MOD_IMPACT" && !_id_23C9( var_0 );
}

_id_0991( var_0, var_1 )
{
    if ( !level._id_3D7E )
        return 0;
    else if ( !_func_0012( var_1 ) || !_func_0012( var_0 ) )
        return 0;
    else if ( !_func_0012( var_0._id_0278 ) || !_func_0012( var_1._id_0278 ) )
        return 0;
    else if ( var_0 == var_1 )
        return 0;
    else if ( var_0._id_01BC["team"] == var_1._id_0278 && _func_0012( var_1._id_3D7F ) )
        return 0;
    else if ( _func_0012( var_1._id_337D ) && var_1._id_337D )
        return 0;
    else if ( var_0._id_0278 == var_1._id_0278 )
        return 1;
    else
        return 0;
}

_id_3629( var_0 )
{
    if ( !( _func_0012( self._id_20E0 ) && _id_0362::_id_08E4( self._id_20E0, var_0 ) ) )
    {
        self._id_20E0 = _id_0362::_id_08DF( self._id_20E0, var_0 );
        var_0 notify( "calculate_new_level_targets" );
    }
}

_id_0659( var_0, var_1 )
{
    if ( _func_0012( level._id_0BDE["bots_add_to_level_targets"] ) )
    {
        var_0._id_4147 = var_1;
        var_0._id_0BF2 = "use";
        [[ level._id_0BDE["bots_add_to_level_targets"] ]]( var_0 );
    }
}

_id_31A6( var_0 )
{
    if ( _func_0012( level._id_0BDE["bots_remove_from_level_targets"] ) )
        [[ level._id_0BDE["bots_remove_from_level_targets"] ]]( var_0 );
}

_id_0658( var_0 )
{
    if ( _func_0012( level._id_0BDE["bots_add_to_level_targets"] ) )
    {
        var_0._id_0BF2 = "damage";
        [[ level._id_0BDE["bots_add_to_level_targets"] ]]( var_0 );
    }
}

_id_31A5( var_0 )
{
    if ( _func_0012( level._id_0BDE["bots_remove_from_level_targets"] ) )
        [[ level._id_0BDE["bots_remove_from_level_targets"] ]]( var_0 );
}

notify_enemy_bots_bomb_used( var_0 )
{
    if ( _func_0012( level._id_0BDE["notify_enemy_bots_bomb_used"] ) )
        self [[ level._id_0BDE["notify_enemy_bots_bomb_used"] ]]( var_0 );
}

get_rank_xp_for_bot()
{
    if ( _func_0012( level._id_0BDE["bot_get_rank_xp"] ) )
        return self [[ level._id_0BDE["bot_get_rank_xp"] ]]();
}

_id_2398( var_0 )
{
    switch ( var_0 )
    {
        case "uplink":
        case "ball_drone_backup":
        case "deployable_soflam":
        case "remote_mg_turret":
        case "littlebird_flock":
        case "uav_3dping":
        case "airdrop_juggernaut_maniac":
        case "airdrop_assault":
        case "airdrop_juggernaut":
        case "airdrop_remote_tank":
        case "airdrop_sentry_minigun":
        case "littlebird_support":
        case "stealth_airstrike":
        case "helicopter":
        case "precision_airstrike":
        case "refill_grenades":
        case "speed_boost":
        case "guard_dog":
        case "agent":
        case "helicopter_flares":
        case "ims":
        case "a10_strafe":
        case "odin_assault":
        case "drone_hive":
        case "heli_pilot":
        case "remote_tank":
        case "vanguard":
        case "remote_mortar":
        case "osprey_gunner":
        case "predator_missile":
        case "ac130":
        case "sentry":
            return 1;
        default:
            return 0;
    }
}

_id_2459( var_0 )
{
    switch ( var_0 )
    {
        case "aa_launcher":
        case "uplink_support":
        case "ball_drone_radar":
        case "jammer":
        case "scramble_turret":
        case "sam_turret":
        case "ball_drone_3dping":
        case "heli_sniper":
        case "escort_airdrop":
        case "airdrop_juggernaut_recon":
        case "high_value_target":
        case "recon_agent":
        case "placeable_barrier":
        case "deployable_juicebox":
        case "gas_airstrike":
        case "deployable_grenades":
        case "deployable_ammo":
        case "deployable_vest":
        case "odin_support":
        case "remote_uav":
        case "air_superiority":
        case "emp":
            return 1;
        default:
            return 0;
    }
}

_id_244E( var_0 )
{
    switch ( var_0 )
    {
        case "all_perks_bonus":
        case "specialty_explosivedamage_ks":
        case "specialty_bulletpenetration_ks":
        case "specialty_marathon_ks":
        case "specialty_stalker_ks":
        case "specialty_quieter_ks":
        case "specialty_bulletaccuracy_ks":
        case "specialty_autospot_ks":
        case "specialty_detectexplosive_ks":
        case "_specialty_blastshield_ks":
        case "specialty_assists_ks":
        case "specialty_quickdraw_ks":
        case "specialty_coldblooded_ks":
        case "specialty_hardline_ks":
        case "specialty_paint_ks":
        case "specialty_blindeye_ks":
        case "specialty_scavenger_ks":
        case "specialty_fastreload_ks":
        case "specialty_longersprint_ks":
            return 1;
        default:
            return 0;
    }
}

_id_245E( var_0 )
{
    return _id_245D( var_0 ) || _id_245F( var_0 );
}

_id_245D( var_0 )
{
    switch ( var_0 )
    {
        case "tactical_assault_9":
        case "tactical_assault_8":
        case "tactical_assault_7":
        case "tactical_assault_6":
        case "tactical_assault_5":
        case "tactical_assault_4":
        case "tactical_assault_3":
        case "tactical_assault_2":
        case "tactical_assault_1":
            return 1;
        default:
            return 0;
    }
}

_id_245F( var_0 )
{
    switch ( var_0 )
    {
        case "tactical_support_8":
        case "tactical_support_7":
        case "tactical_support_6":
        case "tactical_support_5":
        case "tactical_support_4":
        case "tactical_support_3":
        case "tactical_support_2":
        case "tactical_support_1":
            return 1;
        default:
            return 0;
    }
}

_id_0BF7()
{
    var_0 = _func_01E0() == 2;

    if ( var_0 )
    {
        if ( !level._id_3D7E || level._id_1AD1 != "war" && level._id_1AD1 != "dom" )
            return 0;

        return 1;
    }

    return 0;
}

_id_35E5()
{
    if ( !_func_0012( level._id_0FEF ) )
        level._id_0FEF = _func_001C( "consoleGame" ) == "true";
    else
    {

    }

    if ( !_func_0012( level._id_44CF ) )
        level._id_44CF = _func_001C( "xenonGame" ) == "true";
    else
    {

    }

    if ( !_func_0012( level._id_3037 ) )
        level._id_3037 = _func_001C( "ps3Game" ) == "true";
    else
    {

    }

    if ( !_func_0012( level._id_44CE ) )
        level._id_44CE = _func_001C( "xb3Game" ) == "true";
    else
    {

    }

    if ( !_func_0012( level._id_3038 ) )
        level._id_3038 = _func_001C( "ps4Game" ) == "true";
    else
    {

    }
}

_id_235B()
{
    if ( level._id_44CE || level._id_3038 || !level._id_0FEF )
        return 1;
    else
        return 0;
}

_id_36B2( var_0, var_1, var_2 )
{
    if ( !_func_0012( level._id_0FEF ) || !_func_0012( level._id_44CE ) || !_func_0012( level._id_3038 ) )
        _id_35E5();

    if ( _id_235B() )
        _func_0017( var_0, var_2 );
    else
        _func_0017( var_0, var_1 );
}

_id_2482( var_0, var_1 )
{
    return _func_0012( var_1._id_0278 ) && var_1._id_0278 != var_0._id_0278;
}

_id_2477( var_0, var_1 )
{
    return _func_0012( var_1._id_01AB ) && var_1._id_01AB != var_0;
}

_id_1CDF()
{
    return ( 0, 0, 5000 );
}

getlinknamenodes()
{
    var_0 = [];

    if ( _func_0012( self._id_3469 ) )
    {
        var_1 = _func_0070( self._id_3469, " " );

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        {
            var_3 = _func_0155( var_1[var_2], "script_linkname" );

            if ( _func_0012( var_3 ) )
                var_0[var_0.size] = var_3;
        }
    }

    return var_0;
}

is_aliens()
{
    return level._id_1AD1 == "aliens";
}
