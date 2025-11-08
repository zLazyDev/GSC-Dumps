
_id_275E( var_0 )
{
    var_0[var_0.size] = "airdrop_pallet";
    var_1 = _func_00E0();

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( _func_0012( var_1[var_2]._id_343D ) )
        {
            var_3 = 1;
            var_4 = _func_0070( var_1[var_2]._id_343D, " " );

            for ( var_5 = 0; var_5 < var_0.size; var_5++ )
            {
                for ( var_6 = 0; var_6 < var_4.size; var_6++ )
                {
                    if ( var_4[var_6] == var_0[var_5] )
                    {
                        var_3 = 0;
                        break;
                    }
                }

                if ( !var_3 )
                    break;
            }

            if ( var_3 )
                var_1[var_2] _meth_802B();
        }
    }
}

_id_21FD()
{
    level._id_2B84 = 0;
    _func_0076( "briefcase_bomb_mp" );
    _func_0076( "briefcase_bomb_defuse_mp" );
    _func_0074( "prop_suitcase_bomb" );
    level thread _id_2C54();
}

_id_2C54()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_2C5C();
        var_0 thread _id_2C1A();
    }
}

_id_2C5C()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "spawned_player" );

        if ( _func_0012( self._id_1ACA ) )
        {
            self._id_1ACA = undefined;
            continue;
        }

        _id_225D();
    }
}

_id_225D()
{
    thread _id_2C12();
    self._id_3E3C = [];
    self._id_0E27 = undefined;
    self._id_0EEC = undefined;
    self._id_0DED = 1;
    self._id_2512 = undefined;
}

_id_2C12()
{
    level endon( "game_ended" );
    self waittill( "death" );

    if ( _func_0012( self._id_0E27 ) )
        self._id_0E27 thread _id_36B1();
}

_id_2C1A()
{
    level endon( "game_ended" );
    self waittill( "disconnect" );

    if ( _func_0012( self._id_0E27 ) )
        self._id_0E27 thread _id_36B1();
}

_id_10EA( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00E3();
    var_4._id_029D = "carryObject";
    var_4._id_1193 = var_1._id_01A8;
    var_4._id_2CDE = var_0;
    var_4._id_1775 = var_1 _meth_807B();

    if ( _func_006C( var_1._id_0061, "use" ) )
        var_4._id_3F1C = "use";
    else
        var_4._id_3F1C = "proximity";

    var_1._id_0A9D = var_1._id_01A8;
    var_4._id_028B = var_1;
    var_4._id_4185 = undefined;

    if ( !_func_0012( var_3 ) )
        var_3 = ( 0, 0, 0 );

    var_4._id_2BB9 = var_3;

    for ( var_5 = 0; var_5 < var_2.size; var_5++ )
    {
        var_2[var_5]._id_0A9D = var_2[var_5]._id_01A8;
        var_2[var_5]._id_0A94 = var_2[var_5]._id_002F;
    }

    var_4._id_42CD = var_2;
    var_4._id_0FDB = [];
    var_4._id_2BA5 = 0;
    var_4._id_2BA4 = 0;
    var_6 = level._id_3D88;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];
        var_4._id_3D8A[var_7] = _id_1D54();
        _func_00CD( var_4._id_3D8A[var_7], "invisible", var_4._id_1193 );
        _func_00D4( var_4._id_3D8A[var_7], var_7 );
        var_4._id_2BA8[var_7] = _id_0487::_id_1135( "objpoint_" + var_7 + "_" + var_4._id_1775, var_4._id_1193 + var_3, var_7, undefined );
        var_4._id_2BA8[var_7]._id_0028 = 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4._id_0E22 = undefined;
    var_4._id_2434 = 0;
    var_4._id_2316 = "none";
    var_4._id_07DB = 0;
    var_4._id_44BC = [];
    var_4._id_0E23 = 0;
    var_4._id_42B7 = "none";
    var_4._id_0E25 = undefined;
    var_4._id_2C1B = undefined;
    var_4._id_2C50 = undefined;
    var_4._id_2C5E = undefined;

    if ( var_4._id_3F1C == "use" )
        var_4 thread _id_0E2B();
    else
    {
        var_4._id_1194 = 0;
        var_4._id_4180 = 0;
        var_4._id_4172 = 0;
        var_4._id_3D98 = [];
        var_4._id_3D97 = [];
        var_4._id_2B8D["neutral"] = 0;
        var_4._id_3E3B["neutral"] = [];
        var_4._id_2B8D["none"] = 0;
        var_4._id_3E3B["none"] = [];
        var_9 = level._id_3D88;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];
            var_4._id_2B8D[var_10] = 0;
            var_4._id_3E3B[var_10] = [];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_4._id_0EEB = "none";
        var_4._id_0EEA = undefined;
        var_4._id_258E = "none";
        var_4._id_258F = 0;
        var_4 thread _id_0E28();
    }

    var_4 thread _id_40BB();
    return var_4;
}

_id_0E2B()
{
    level endon( "game_ended" );

    for (;;)
    {
        self._id_028B waittill( "trigger", var_0 );

        if ( self._id_2434 )
            continue;

        if ( !_id_0454::_id_2430( var_0 ) )
            continue;

        if ( !_id_0DE2( var_0._id_01BC["team"] ) )
            continue;

        if ( !var_0._id_0DED )
            continue;

        if ( _func_0012( var_0._id_3DE8 ) )
            continue;

        if ( _func_0012( self._id_0E22 ) )
            continue;

        if ( var_0 _id_0454::_id_246D() )
            continue;

        _id_3709( var_0 );
    }
}

_id_0E28()
{
    thread _id_0E29();
}

_id_0E2A()
{
    level endon( "game_ended" );

    for (;;)
    {
        self._id_028B waittill( "trigger", var_0 );

        if ( self._id_2434 )
            continue;

        if ( !_id_0454::_id_2430( var_0 ) )
            continue;

        if ( !_id_0DE2( var_0._id_01BC["team"] ) )
            continue;

        if ( !var_0._id_0DED )
            continue;

        if ( _func_0012( var_0._id_3DE8 ) )
            continue;

        if ( _func_0012( self._id_0E22 ) )
            continue;

        _id_3709( var_0 );
    }
}

_id_0E29()
{
    level endon( "game_ended" );
    thread _id_3034();

    for (;;)
    {
        if ( self._id_4180 && self._id_1194 >= self._id_4180 )
        {
            self._id_1194 = 0;
            var_0 = _id_1CAE();

            if ( _func_0012( self._id_2C21 ) )
                self [[ self._id_2C21 ]]( _id_1C76(), var_0, _func_0012( var_0 ) );

            if ( _func_0012( var_0 ) )
                _id_3709( var_0 );

            _id_3695( "none" );
            self._id_0EEA = undefined;
        }

        if ( self._id_0EEB != "none" )
        {
            if ( self._id_4180 )
            {
                if ( !self._id_2B8D[self._id_0EEB] )
                {
                    if ( _func_0012( self._id_2C21 ) )
                        self [[ self._id_2C21 ]]( _id_1C76(), self._id_0EEA, 0 );

                    _id_3695( "none" );
                    self._id_0EEA = undefined;
                }
                else
                {
                    self._id_1194 += 50 * self._id_4172;

                    if ( _func_0012( self._id_2C77 ) )
                        self [[ self._id_2C77 ]]( _id_1C76(), self._id_1194 / self._id_4180, 50 * self._id_4172 / self._id_4180 );
                }
            }
            else
            {
                if ( _id_0454::_id_2430( self._id_0EEA ) )
                    _id_3709( self._id_0EEA );

                _id_3695( "none" );
                self._id_0EEA = undefined;
            }
        }

        wait 0.05;
        _id_047D::_id_43A9();
    }
}

_id_2D8F( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "disconnect" );
    self._id_0DED = 0;

    for (;;)
    {
        if ( _func_0057( self._id_01A8, var_0 ) > 4096 )
            break;

        wait 0.2;
    }

    self._id_0DED = 1;
}

_id_3709( var_0 )
{
    if ( _func_0012( var_0._id_0E27 ) )
    {
        if ( _func_0012( self._id_2C51 ) )
            self [[ self._id_2C51 ]]( var_0 );

        return;
    }

    var_0 _id_1EA5( self );
    _id_368C( var_0 );

    for ( var_1 = 0; var_1 < self._id_42CD.size; var_1++ )
        self._id_42CD[var_1] _meth_82E8();

    self._id_028B._id_01A8 += ( 0, 0, 10000 );
    self notify( "pickup_object" );

    if ( _func_0012( self._id_2C50 ) )
        self [[ self._id_2C50 ]]( var_0 );

    _id_40C3();
    _id_4135();
}

_id_40BB()
{
    level endon( "game_ended" );
    var_0 = 5.0;

    for (;;)
    {
        if ( _func_0012( self._id_0E22 ) )
        {
            self._id_1193 = self._id_0E22._id_01A8 + ( 0, 0, 75 );
            var_1 = level._id_3D88;

            for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
            {
                var_2 = var_1[var_3];
                self._id_2BA8[var_2] _id_0487::_id_40F0( self._id_1193 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            var_4 = level._id_3D88;

            for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
            {
                var_2 = var_4[var_5];

                if ( ( self._id_42B7 == "friendly" || self._id_42B7 == "any" ) && _id_23D6( var_2 ) && self._id_2BA5 )
                {
                    if ( self._id_2BA8[var_2]._id_2442 )
                    {
                        self._id_2BA8[var_2]._id_0028 = self._id_2BA8[var_2]._id_0A93;
                        self._id_2BA8[var_2] _meth_82BD( var_0 + 1.0 );
                        self._id_2BA8[var_2]._id_0028 = 0;
                    }

                    _func_00D1( self._id_3D8A[var_2], self._id_1193 );
                }
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            var_6 = level._id_3D88;

            for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
            {
                var_2 = var_6[var_7];

                if ( ( self._id_42B7 == "enemy" || self._id_42B7 == "any" ) && !_id_23D6( var_2 ) && self._id_2BA4 )
                {
                    if ( self._id_2BA8[var_2]._id_2442 )
                    {
                        self._id_2BA8[var_2]._id_0028 = self._id_2BA8[var_2]._id_0A93;
                        self._id_2BA8[var_2] _meth_82BD( var_0 + 1.0 );
                        self._id_2BA8[var_2]._id_0028 = 0;
                    }

                    _func_00D1( self._id_3D8A[var_2], self._id_1193 );
                }
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
            _id_0454::_id_42F3( var_0, "dropped", "reset" );
            continue;
        }

        var_8 = level._id_3D88;

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_2 = var_8[var_9];
            self._id_2BA8[var_2] _id_0487::_id_40F0( self._id_1193 + self._id_2BB9 );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}

_id_20D4()
{
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );
    level waittill( "game_ended" );

    if ( _func_0012( self._id_0E25 ) )
        self._id_0E25._id_0028 = 0;
}

_id_1EA5( var_0 )
{
    self._id_0E27 = var_0;
    thread _id_3E58();

    if ( !var_0._id_07DB )
    {
        _id_0362::_id_0511();
        thread _id_2790();
    }

    if ( _func_0012( var_0._id_0E25 ) )
    {
        if ( level._id_3AB2 )
        {
            self._id_0E25 = _id_0480::_id_1111( var_0._id_0E25, 33, 33 );
            self._id_0E25 _id_0480::_id_3713( "BOTTOM RIGHT", "BOTTOM RIGHT", -50, -78 );
        }
        else
        {
            self._id_0E25 = _id_0480::_id_1111( var_0._id_0E25, 50, 50 );
            self._id_0E25 _id_0480::_id_3713( "BOTTOM RIGHT", "BOTTOM RIGHT", -50, -65 );
        }

        self._id_0E25._id_0111 = 1;
        thread _id_20D4();
    }
}

_id_3276()
{
    self._id_2434 = 1;
    self notify( "reset" );

    for ( var_0 = 0; var_0 < self._id_42CD.size; var_0++ )
    {
        self._id_42CD[var_0]._id_01A8 = self._id_42CD[var_0]._id_0A9D;
        self._id_42CD[var_0]._id_002F = self._id_42CD[var_0]._id_0A94;
        self._id_42CD[var_0] _meth_82E7();
    }

    self._id_028B._id_01A8 = self._id_028B._id_0A9D;
    self._id_1193 = self._id_028B._id_01A8;

    if ( _func_0012( self._id_2C5E ) )
        self [[ self._id_2C5E ]]();

    _id_0F34();
    _id_4135();
    _id_40C3();
    self._id_2434 = 0;
}

_id_23E5()
{
    if ( _func_0012( self._id_0E22 ) )
        return 0;

    if ( self._id_1193 != self._id_028B._id_0A9D )
        return 0;

    return 1;
}

_id_3719( var_0, var_1 )
{
    self._id_2434 = 1;

    for ( var_2 = 0; var_2 < self._id_42CD.size; var_2++ )
    {
        self._id_42CD[var_2]._id_01A8 = var_0;
        self._id_42CD[var_2]._id_002F = var_1;
        self._id_42CD[var_2] _meth_82E7();
    }

    self._id_028B._id_01A8 = var_0;
    self._id_1193 = self._id_028B._id_01A8;
    _id_0F34();
    _id_4135();
    _id_40C3();
    self._id_2434 = 0;
}

_id_2C5A()
{
    if ( _func_0012( self._id_0E27 ) )
        self._id_0E27 thread _id_36B1();
}

_id_36B1()
{
    self._id_2434 = 1;
    self notify( "dropped" );

    if ( _func_0012( self._id_0E22 ) && self._id_0E22._id_0278 != "spectator" )
    {
        var_0 = _func_0034( self._id_0E22._id_01A8 + ( 0, 0, 20 ), self._id_0E22._id_01A8 - ( 0, 0, 2000 ), 0, self._id_0E22._id_0B48 );
        var_1 = _func_0030( self._id_0E22._id_01A8 + ( 0, 0, 20 ), self._id_0E22._id_01A8 - ( 0, 0, 2000 ), 0, self._id_0E22._id_0B48 );
    }
    else
    {
        var_0 = _func_0034( self._id_3319 + ( 0, 0, 20 ), self._id_3319 - ( 0, 0, 20 ), 0, undefined );
        var_1 = _func_0030( self._id_3319 + ( 0, 0, 20 ), self._id_3319 - ( 0, 0, 20 ), 0, undefined );
    }

    var_2 = self._id_0E22;
    var_3 = 0;

    if ( _func_0012( var_0 ) )
    {
        var_4 = _func_003C( 360 );
        var_5 = var_0;

        if ( var_1["fraction"] < 1 && _func_0055( var_1["position"], var_0 ) < 10.0 )
        {
            var_6 = ( _func_0040( var_4 ), _func_003F( var_4 ), 0 );
            var_6 = _func_005F( var_6 - var_1["normal"] * _func_005D( var_6, var_1["normal"] ) );
            var_7 = _func_0060( var_6 );
        }
        else
            var_7 = ( 0, var_4, 0 );

        for ( var_8 = 0; var_8 < self._id_42CD.size; var_8++ )
        {
            self._id_42CD[var_8]._id_01A8 = var_5;
            self._id_42CD[var_8]._id_002F = var_7;
            self._id_42CD[var_8] _meth_82E7();
        }

        self._id_028B._id_01A8 = var_5;
        self._id_1193 = self._id_028B._id_01A8;
        thread _id_2D91();
    }

    if ( !_func_0012( var_0 ) )
    {
        for ( var_8 = 0; var_8 < self._id_42CD.size; var_8++ )
        {
            self._id_42CD[var_8]._id_01A8 = self._id_42CD[var_8]._id_0A9D;
            self._id_42CD[var_8]._id_002F = self._id_42CD[var_8]._id_0A94;
            self._id_42CD[var_8] _meth_82E7();
        }

        self._id_028B._id_01A8 = self._id_028B._id_0A9D;
        self._id_1193 = self._id_028B._id_0A9D;
    }

    if ( _func_0012( self._id_2C1B ) )
        self [[ self._id_2C1B ]]( var_2 );

    _id_0F34();
    _id_40C3();
    _id_4135();
    self._id_2434 = 0;
}

_id_368C( var_0 )
{
    self._id_0E22 = var_0;
    thread _id_412B();
}

_id_0F34()
{
    if ( !_func_0012( self._id_0E22 ) )
        return;

    self._id_0E22 _id_3D1F( self );
    self._id_0E22 = undefined;
    self notify( "carrier_cleared" );
}

_id_2D91()
{
    self endon( "pickup_object" );
    self endon( "stop_pickup_timeout" );
    wait 0.05;
    var_0 = _func_00E0( "minefield", "targetname" );
    var_1 = _func_00E0( "trigger_hurt", "classname" );
    var_2 = _func_00E0( "radiation", "targetname" );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        if ( !self._id_42CD[0] _meth_8024( var_2[var_3] ) )
            continue;

        _id_3276();
        return;
    }

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( !self._id_42CD[0] _meth_8024( var_0[var_3] ) )
            continue;

        _id_3276();
        return;
    }

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( !self._id_42CD[0] _meth_8024( var_1[var_3] ) )
            continue;

        _id_3276();
        return;
    }

    if ( _func_0012( self._id_09EF ) )
    {
        wait( self._id_09EF );

        if ( !_func_0012( self._id_0E22 ) )
            _id_3276();
    }
}

_id_3D1F( var_0 )
{
    if ( _func_0012( self._id_0E25 ) )
        self._id_0E25 _id_0480::_id_1382();

    if ( _func_0012( self ) )
        self._id_0E27 = undefined;

    self notify( "drop_object" );

    if ( var_0._id_3F1C == "proximity" )
        thread _id_2D8F( var_0._id_028B._id_01A8 );

    if ( _id_0454::_id_2430( self ) && !var_0._id_07DB )
        _id_0362::_id_0518();
}

_id_3E58()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    while ( _func_0012( self._id_0E27 ) && _id_0454::_id_2430( self ) )
    {
        if ( self _meth_810A() )
        {
            var_0 = _func_0030( self._id_01A8 + ( 0, 0, 20 ), self._id_01A8 - ( 0, 0, 20 ), 0, undefined );

            if ( var_0["fraction"] < 1 )
                self._id_0E27._id_3319 = var_0["position"];
        }

        wait 0.05;
    }
}

_id_2790()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    for (;;)
    {
        while ( self _meth_8106() || self _meth_80E9() || self _meth_80EA() || self _meth_8108() )
            wait 0.05;

        while ( !self _meth_8106() && !self _meth_80E9() && !self _meth_80EA() && !self _meth_8108() )
            wait 0.05;

        if ( _func_0012( self._id_0E27 ) && !self _meth_8105() )
            self._id_0E27 thread _id_36B1();
    }
}

_id_133B()
{
    var_0 = level._id_3D88;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        _func_00CE( self._id_3D8A[var_1] );
        _id_0487::_id_1328( self._id_2BA8[var_1] );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    self._id_028B = undefined;
    self notify( "deleted" );
}

_id_113E( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00E3();
    var_4._id_029D = "useObject";
    var_4._id_1193 = var_1._id_01A8;
    var_4._id_2CDE = var_0;
    var_4._id_1775 = var_1 _meth_807B();
    var_4._id_24EE = undefined;

    if ( _func_006C( var_1._id_0061, "use" ) )
        var_4._id_3F1C = "use";
    else
        var_4._id_3F1C = "proximity";

    var_4._id_028B = var_1;

    for ( var_5 = 0; var_5 < var_2.size; var_5++ )
    {
        var_2[var_5]._id_0A9D = var_2[var_5]._id_01A8;
        var_2[var_5]._id_0A94 = var_2[var_5]._id_002F;
    }

    var_4._id_42CD = var_2;

    if ( !_func_0012( var_3 ) )
        var_3 = ( 0, 0, 0 );

    var_4._id_2BB9 = var_3;
    var_4._id_0FDB = [];
    var_6 = level._id_3D88;

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];
        var_4._id_3D8A[var_7] = _id_1D54();
        _func_00CD( var_4._id_3D8A[var_7], "invisible", var_4._id_1193 );
        _func_00D4( var_4._id_3D8A[var_7], var_7 );
        var_4._id_2BA8[var_7] = _id_0487::_id_1135( "objpoint_" + var_7 + "_" + var_4._id_1775, var_4._id_1193 + var_3, var_7, undefined );
        var_4._id_2BA8[var_7]._id_0028 = 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4._id_2316 = "none";
    var_4._id_44BC = [];
    var_4._id_42B7 = "none";
    var_4._id_2C70 = undefined;
    var_4._id_2C0B = undefined;
    var_4._id_417F = "default";
    var_4._id_4180 = 10000;
    var_4._id_1194 = 0;

    if ( var_4._id_3F1C == "proximity" )
    {
        var_4._id_3D98 = [];
        var_4._id_3D97 = [];
        var_4._id_2B8D["neutral"] = 0;
        var_4._id_3E3B["neutral"] = [];
        var_4._id_2B8D["none"] = 0;
        var_4._id_3E3B["none"] = [];
        var_9 = level._id_3D88;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];
            var_4._id_2B8D[var_10] = 0;
            var_4._id_3E3B[var_10] = [];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_4._id_4172 = 0;
        var_4._id_0EEB = "none";
        var_4._id_0EEA = undefined;
        var_4._id_258E = "none";
        var_4._id_258F = 0;
        var_4 thread _id_416E();
    }
    else
    {
        var_4._id_4172 = 1;
        var_4 thread _id_416F();
    }

    return var_4;
}

_id_36DA( var_0 )
{
    self._id_24EE = var_0;
}

_id_416F()
{
    level endon( "game_ended" );
    self endon( "deleted" );

    for (;;)
    {
        self._id_028B waittill( "trigger", var_0 );

        if ( !_id_0454::_id_2430( var_0 ) )
            continue;

        if ( !_id_0DE2( var_0._id_01BC["team"] ) )
            continue;

        if ( !var_0 _meth_810A() )
            continue;

        if ( !var_0 _id_0454::_id_23F6() && _id_0454::_id_2401( var_0 _meth_80F3() ) )
            continue;

        if ( _func_0012( self._id_4151 ) )
        {
            if ( !self [[ self._id_4151 ]]( var_0 ) )
                continue;
        }

        if ( _func_0012( self._id_24EE ) && ( !_func_0012( var_0._id_0E27 ) || var_0._id_0E27 != self._id_24EE ) )
        {
            if ( _func_0012( self._id_2C0B ) )
                self [[ self._id_2C0B ]]( var_0 );

            continue;
        }

        if ( !var_0 _id_0362::_id_248C() )
            continue;

        var_1 = 1;

        if ( self._id_4180 > 0 )
        {
            if ( _func_0012( self._id_2C09 ) )
                self [[ self._id_2C09 ]]( var_0 );

            if ( !_func_0012( self._id_24EE ) )
                thread _id_0E0A();

            var_2 = var_0._id_01BC["team"];
            var_1 = _id_4166( var_0 );
            self notify( "finished_use" );

            if ( _func_0012( self._id_2C21 ) )
                self [[ self._id_2C21 ]]( var_2, var_0, var_1 );
        }

        if ( !var_1 )
            continue;

        if ( _func_0012( self._id_2C70 ) )
            self [[ self._id_2C70 ]]( var_0 );
    }
}

_id_0E0A()
{
    level endon( "game_ended" );
    self endon( "deleted" );
    self endon( "finished_use" );

    for (;;)
    {
        self._id_028B waittill( "trigger", var_0 );

        if ( !_id_0454::_id_2430( var_0 ) )
            continue;

        if ( !_id_0DE2( var_0._id_01BC["team"] ) )
            continue;

        if ( _func_0012( self._id_2C0B ) )
            self [[ self._id_2C0B ]]( var_0 );
    }
}

_id_1CAE()
{
    var_0 = self._id_0EEB;

    if ( _id_0454::_id_2430( self._id_0EEA ) )
        var_1 = self._id_0EEA;
    else
        var_1 = undefined;

    if ( self._id_3E3B[var_0].size > 0 )
    {
        var_2 = undefined;
        var_3 = _func_00B6( self._id_3E3B[var_0] );

        for ( var_4 = 0; var_4 < var_3.size; var_4++ )
        {
            var_5 = self._id_3E3B[var_0][var_3[var_4]];

            if ( _id_0454::_id_2430( var_5._id_01C2 ) && ( !_func_0012( var_2 ) || var_5._id_3B93 < var_2 ) )
            {
                var_1 = var_5._id_01C2;
                var_2 = var_5._id_3B93;
            }
        }
    }

    return var_1;
}

_id_416E()
{
    level endon( "game_ended" );
    self endon( "deleted" );
    thread _id_3034();

    for (;;)
    {
        if ( self._id_4180 && self._id_1194 >= self._id_4180 )
        {
            self._id_1194 = 0;
            var_0 = _id_1CAE();

            if ( _func_0012( self._id_2C21 ) )
                self [[ self._id_2C21 ]]( _id_1C76(), var_0, _func_0012( var_0 ) );

            if ( _func_0012( var_0 ) && _func_0012( self._id_2C70 ) )
                self [[ self._id_2C70 ]]( var_0 );

            _id_3695( "none" );
            self._id_0EEA = undefined;
        }

        if ( self._id_0EEB != "none" )
        {
            if ( self._id_4180 )
            {
                if ( !self._id_2B8D[self._id_0EEB] )
                {
                    if ( _func_0012( self._id_2C21 ) )
                        self [[ self._id_2C21 ]]( _id_1C76(), self._id_0EEA, 0 );

                    _id_3695( "none" );
                    self._id_0EEA = undefined;
                }
                else
                {
                    self._id_1194 += 50 * self._id_4172;

                    if ( _func_0012( self._id_2C77 ) )
                        self [[ self._id_2C77 ]]( _id_1C76(), self._id_1194 / self._id_4180, 50 * self._id_4172 / self._id_4180 );
                }
            }
            else
            {
                if ( _func_0012( self._id_2C70 ) )
                    self [[ self._id_2C70 ]]( self._id_0EEA );

                _id_3695( "none" );
                self._id_0EEA = undefined;
            }
        }

        wait 0.05;
        _id_047D::_id_43A9();
    }
}

_id_3034()
{
    level endon( "game_ended" );
    self endon( "deleted" );
    var_0 = self._id_1775;

    for (;;)
    {
        self._id_028B waittill( "trigger", var_1 );

        if ( !_id_0454::_id_23DA( var_1 ) )
            continue;

        if ( !_id_0454::_id_2430( var_1 ) )
            continue;

        if ( _func_0012( self._id_0E22 ) )
            continue;

        if ( var_1 _id_0454::_id_246D() || _func_0012( var_1._id_3A66 ) )
            continue;

        if ( _func_0012( var_1._id_0061 ) && var_1._id_0061 == "script_vehicle" )
            continue;

        if ( level._id_1AD1 == "ctfpro" )
        {
            if ( _func_0012( self._id_029D ) && self._id_029D == "carryObject" && _func_0012( var_1._id_0E24 ) )
                continue;
        }

        if ( _id_0DE2( var_1._id_01BC["team"], var_1 ) && self._id_0EEB == "none" )
        {
            if ( !_func_0012( self._id_24EE ) || _func_0012( var_1._id_0E27 ) && var_1._id_0E27 == self._id_24EE )
            {
                if ( !_id_3033( var_1 ) )
                    continue;

                _id_3695( var_1._id_01BC["team"] );
                self._id_0EEA = var_1;
                var_2 = _id_1DC9( var_1._id_01BC["team"] );

                if ( _func_0012( self._id_3D98[var_2] ) )
                    self._id_4180 = self._id_3D98[var_2];

                if ( self._id_4180 && _func_0012( self._id_2C09 ) )
                    self [[ self._id_2C09 ]]( self._id_0EEA );
            }
            else if ( _func_0012( self._id_2C0B ) )
                self [[ self._id_2C0B ]]( var_1 );
        }

        if ( self._id_4180 && _id_0454::_id_2430( var_1 ) && !_func_0012( var_1._id_3E3C[var_0] ) )
            var_1 thread _id_3F1B( self );
    }
}

_id_3033( var_0 )
{
    if ( !_func_0012( self._id_320B ) )
        return 1;

    var_1 = var_0 _meth_8023();
    var_2 = self._id_028B._id_01A8 + ( 0, 0, 32 );
    var_3 = _func_0030( var_1, var_2, 0, undefined );

    if ( var_3["fraction"] != 1 )
    {
        var_2 = self._id_028B._id_01A8 + ( 0, 0, 16 );
        var_3 = _func_0030( var_1, var_2, 0, undefined );
    }

    if ( var_3["fraction"] != 1 )
    {
        var_2 = self._id_028B._id_01A8 + ( 0, 0, 0 );
        var_3 = _func_0030( var_1, var_2, 0, undefined );
    }

    return var_3["fraction"] == 1;
}

_id_3695( var_0 )
{
    if ( self._id_0EEB == "none" && _func_0020() - self._id_258F > 1000 )
        self._id_1194 = 0;
    else if ( var_0 != "none" && var_0 != self._id_258E )
        self._id_1194 = 0;

    self._id_258E = self._id_0EEB;
    self._id_258F = _func_0020();
    self._id_0EEB = var_0;
    _id_412A();
}

_id_1C76()
{
    return self._id_0EEB;
}

_id_3F1B( var_0 )
{
    var_1 = self._id_01BC["team"];
    var_0._id_2B8D[var_1]++;
    var_2 = self._id_1F28;
    var_3 = _func_00E3();
    var_3._id_01C2 = self;
    var_3._id_3B93 = _func_0020();
    var_0._id_3E3B[var_1][var_2] = var_3;

    if ( !_func_0012( var_0._id_2B57 ) )
        var_0._id_2B57 = 0;

    self._id_3E3C[var_0._id_1775] = var_0._id_028B;
    var_0 _id_412A();

    while ( _id_0454::_id_2430( self ) && _func_0012( var_0._id_028B ) && self _meth_8024( var_0._id_028B ) && !level._id_1ABD && var_0._id_4180 )
    {
        if ( _func_00F1( self ) )
        {
            _id_4126( var_0, 1 );
            _id_4100( var_0, 0 );
        }

        wait 0.05;
    }

    if ( _func_0012( self ) )
    {
        if ( _func_00F1( self ) )
        {
            _id_4126( var_0, 0 );
            _id_4100( var_0, 1 );
        }

        self._id_3E3C[var_0._id_1775] = undefined;
    }

    if ( level._id_1ABD )
        return;

    var_0._id_3E3B[var_1][var_2] = undefined;
    var_0._id_2B8D[var_1]--;
    var_0 _id_412A();
}

_id_4100( var_0, var_1 )
{
    if ( var_1 || !var_0 _id_0DE2( self._id_01BC["team"] ) || self._id_01BC["team"] != var_0._id_0EEB || var_0._id_2B57 )
    {
        if ( _func_0012( self._id_302D ) )
            self._id_302D _id_0480::_id_20D5();

        if ( _func_0012( self._id_302E ) )
            self._id_302E _id_0480::_id_20D5();

        return;
    }

    if ( !_func_0012( self._id_302D ) )
    {
        self._id_302D = _id_0480::_id_1126();
        self._id_302D._id_25F5 = -1;
        self._id_302D._id_25AA = 0;
    }

    if ( self._id_302D._id_20CB )
    {
        self._id_302D _id_0480::_id_38D8();
        self._id_302D._id_25F5 = -1;
        self._id_302D._id_25AA = 0;
    }

    if ( !_func_0012( self._id_302E ) )
    {
        self._id_302E = _id_0480::_id_1127();
        var_2 = var_0 _id_1DC9( self._id_01BC["team"] );

        if ( _func_0012( var_0._id_3D97[var_2] ) )
            self._id_302E _meth_82AB( var_0._id_3D97[var_2] );
        else
            self._id_302E _meth_82AB( var_0._id_417F );
    }

    if ( self._id_302E._id_20CB )
    {
        self._id_302E _id_0480::_id_38D8();
        var_2 = var_0 _id_1DC9( self._id_01BC["team"] );

        if ( _func_0012( var_0._id_3D97[var_2] ) )
            self._id_302E _meth_82AB( var_0._id_3D97[var_2] );
        else
            self._id_302E _meth_82AB( var_0._id_417F );
    }

    if ( self._id_302D._id_25F5 != var_0._id_4172 || self._id_302D._id_25AA != _func_0012( level._id_2118 ) )
    {
        if ( var_0._id_1194 > var_0._id_4180 )
            var_0._id_1194 = var_0._id_4180;

        var_3 = var_0._id_1194 / var_0._id_4180;
        var_4 = 1000 / var_0._id_4180 * var_0._id_4172;

        if ( _func_0012( level._id_2118 ) )
            var_4 = 0;

        self._id_302D _id_0480::_id_40B8( var_3, var_4 );
        self._id_302D._id_25F5 = var_0._id_4172;
        self._id_302D._id_25AA = _func_0012( level._id_2118 );
    }
}

_id_4126( var_0, var_1 )
{
    if ( !_func_0012( level._id_2118 ) )
    {
        if ( var_0._id_1194 > var_0._id_4180 )
            var_0._id_1194 = var_0._id_4180;

        var_2 = var_0._id_1194 / var_0._id_4180;

        if ( level._id_1AD1 == "dom" && _func_0012( var_0._id_2168 ) && var_0._id_2168 == "domFlag" )
        {
            var_3 = 0;

            if ( var_0._id_0142 == "_a" )
                var_3 = 1;
            else if ( var_0._id_0142 == "_b" )
                var_3 = 2;
            else if ( var_0._id_0142 == "_c" )
                var_3 = 3;

            if ( var_1 && _func_0012( var_0._id_3AF0 ) && var_0._id_3AF0 )
            {
                if ( !_func_0012( self.ui_dom_stalemate ) )
                {
                    if ( !_func_0012( self.ui_dom_securing ) )
                    {
                        self _meth_8131( "ui_dom_securing", var_3 );
                        self.ui_dom_securing = 1;
                    }

                    self _meth_8131( "ui_dom_stalemate", 1 );
                    self.ui_dom_stalemate = 1;
                }

                var_2 = 0.01;
            }
            else
            {
                if ( !var_1 && _func_0012( self.ui_dom_stalemate ) )
                {
                    self _meth_8131( "ui_dom_securing", 0 );
                    self.ui_dom_securing = undefined;
                }

                if ( var_1 && !_func_0012( self.ui_dom_stalemate ) && var_0._id_2CDE == self._id_0278 )
                {
                    self _meth_8131( "ui_dom_securing", 0 );
                    self.ui_dom_securing = undefined;
                }

                if ( var_1 && !_func_0012( self.ui_dom_securing ) && var_0._id_2CDE != self._id_0278 )
                {
                    self _meth_8131( "ui_dom_securing", var_3 );
                    self.ui_dom_securing = 1;
                }

                self _meth_8131( "ui_dom_stalemate", 0 );
                self.ui_dom_stalemate = undefined;
            }

            if ( !var_1 )
            {
                var_2 = 0.01;
                self _meth_8131( "ui_dom_securing", 0 );
                self.ui_dom_securing = undefined;
            }

            if ( var_2 != 0 )
                self _meth_8131( "ui_dom_progress", var_2 );
        }
    }
}

_id_412A()
{
    var_0 = self._id_2B8D[self._id_0EEB];
    var_1 = 0;
    var_2 = 0;

    if ( level._id_2A31 )
    {
        var_3 = level._id_3D88;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( self._id_0EEB != var_4 )
                var_1 += self._id_2B8D[var_4];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
    else
    {
        if ( self._id_0EEB != "axis" )
            var_1 += self._id_2B8D["axis"];

        if ( self._id_0EEB != "allies" )
            var_1 += self._id_2B8D["allies"];
    }

    var_6 = self._id_3E3B[self._id_0EEB];

    for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
    {
        var_7 = var_6[var_8];

        if ( !_func_0012( var_7._id_01C2 ) )
            continue;

        if ( var_7._id_01C2._id_01BC["team"] != self._id_0EEB )
            continue;

        if ( var_7._id_01C2._id_2B9E == 1 )
            continue;

        var_0 *= var_7._id_01C2._id_2B9E;
        var_2 = var_7._id_01C2._id_2B9E;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    self._id_4172 = 0;
    self._id_3AF0 = var_0 && var_1;

    if ( var_0 && !var_1 )
        self._id_4172 = _func_0048( var_0, 4 );

    if ( _func_0012( self._id_2397 ) && self._id_2397 && var_2 != 0 )
        self._id_4172 = 1 * var_2;
    else if ( _func_0012( self._id_2397 ) && self._id_2397 )
        self._id_4172 = 1;
}

_id_0977()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "done_using" );
    wait 1.3;
    self _meth_8000( "prop_suitcase_bomb", "tag_inhand", 1 );
    self._id_096B = "prop_suitcase_bomb";
}

_id_4166( var_0 )
{
    var_0 notify( "use_hold" );

    if ( _func_00F1( var_0 ) )
        var_0 _meth_8014( self._id_028B );
    else
        var_0 _meth_800F( self._id_028B );

    var_0 _meth_8019();
    var_0 _meth_8330( self._id_028B );
    var_0._id_0EEC = self._id_028B;
    var_1 = self._id_4185;
    var_2 = var_0 _meth_80F3();

    if ( _func_0012( var_1 ) )
    {
        if ( var_2 == var_1 )
            var_2 = var_0._id_25BA;

        var_0._id_25BA = var_2;
        var_0 _id_0454::_id_0532( var_1 );
        var_0 _meth_812D( var_1, 0 );
        var_0 _meth_812C( var_1, 0 );
        var_0 _meth_80F7( var_1 );
        var_0 thread _id_0977();
    }
    else
        var_0 _id_0362::_id_0511();

    self._id_1194 = 0;
    self._id_2334 = 1;
    self._id_4172 = 0;

    if ( _func_00F1( var_0 ) )
        var_0 thread _id_2D74( self );

    var_3 = _id_4167( var_0, var_2 );

    if ( _func_0012( var_0 ) )
    {
        var_0 _id_13D2();
        var_0 notify( "done_using" );
    }

    if ( _func_0012( var_1 ) && _func_0012( var_0 ) )
        var_0 thread _id_3D22( var_1 );

    if ( _func_0012( var_3 ) && var_3 )
        return 1;

    if ( _func_0012( var_0 ) )
    {
        var_0._id_0EEC = undefined;

        if ( _func_0012( var_1 ) )
        {
            if ( var_2 != "none" )
                var_0 _meth_80F7( var_2 );
            else
                var_0 _meth_80F1( var_1 );
        }
        else
            var_0 _id_0362::_id_0518();

        var_0 _meth_8011();

        if ( !_id_0454::_id_2430( var_0 ) )
            var_0._id_2512 = 1;
    }

    self._id_2334 = 0;
    self._id_028B _meth_8332();
    return 0;
}

_id_13D2()
{
    if ( _func_0012( self._id_096B ) )
    {
        self _meth_8002( self._id_096B, "tag_inhand" );
        self._id_096B = undefined;
    }
}

_id_3D22( var_0 )
{
    self endon( "use_hold" );
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    while ( self _meth_80F3() == var_0 && !_func_0012( self._id_3DE8 ) )
        wait 0.05;

    self _meth_80F1( var_0 );
}

_id_417E( var_0, var_1, var_2, var_3 )
{
    if ( _id_0454::_id_2430( var_0 ) )
    {
        if ( var_0 _meth_8024( self._id_028B ) )
        {
            if ( var_0 _meth_8105() )
            {
                if ( !_func_0012( var_0._id_3DE8 ) )
                {
                    if ( !var_0 _meth_8108() )
                    {
                        if ( self._id_1194 < self._id_4180 )
                        {
                            if ( self._id_4172 || var_1 )
                            {
                                if ( !( var_1 && var_2 > var_3 ) )
                                    return 1;
                            }
                        }
                    }
                }
            }
        }
    }

    return 0;
}

_id_4167( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "disabled" );
    var_2 = self._id_4185;
    var_3 = 1;
    var_4 = 0;
    var_5 = 1.5;

    while ( _id_417E( var_0, var_3, var_4, var_5 ) )
    {
        var_4 += 0.05;

        if ( !_func_0012( var_2 ) || var_0 _meth_80F3() == var_2 )
        {
            self._id_1194 += 50 * self._id_4172;
            self._id_4172 = 1 * var_0._id_2B9E;
            var_3 = 0;
        }
        else
            self._id_4172 = 0;

        if ( self._id_1194 >= self._id_4180 )
        {
            self._id_2334 = 0;
            var_0 _meth_8331( self._id_028B );
            var_0._id_0EEC = undefined;

            if ( _func_0012( var_2 ) )
            {
                var_0 _meth_812D( var_2, 1 );
                var_0 _meth_812C( var_2, 1 );

                if ( var_1 != "none" )
                    var_0 _id_0454::_id_3CE0( var_1 );
                else
                    var_0 _meth_80F1( var_2 );
            }
            else
                var_0 _id_0362::_id_0518();

            var_0 _meth_8011();
            return _id_0454::_id_2430( var_0 );
        }

        wait 0.05;
        _id_047D::_id_43A9();
    }

    return 0;
}

_id_2D74( var_0 )
{
    self endon( "disconnect" );
    var_1 = _id_0480::_id_1126();
    var_2 = _id_0480::_id_1127();
    var_2 _meth_82AB( var_0._id_417F );
    var_3 = -1;
    var_4 = _func_0012( level._id_2118 );

    while ( _id_0454::_id_2430( self ) && var_0._id_2334 && !level._id_1ABD )
    {
        if ( var_3 != var_0._id_4172 || var_4 != _func_0012( level._id_2118 ) )
        {
            if ( var_0._id_1194 > var_0._id_4180 )
                var_0._id_1194 = var_0._id_4180;

            var_5 = var_0._id_1194 / var_0._id_4180;
            var_6 = 1000 / var_0._id_4180 * var_0._id_4172;

            if ( _func_0012( level._id_2118 ) )
                var_6 = 0;

            var_1 _id_0480::_id_40B8( var_5, var_6 );

            if ( !var_0._id_4172 )
            {
                var_1 _id_0480::_id_20D5();
                var_2 _id_0480::_id_20D5();
            }
            else
            {
                var_1 _id_0480::_id_38D8();
                var_2 _id_0480::_id_38D8();
            }
        }

        var_3 = var_0._id_4172;
        var_4 = _func_0012( level._id_2118 );
        wait 0.05;
    }

    var_1 _id_0480::_id_1382();
    var_2 _id_0480::_id_1382();
}

_id_4122()
{
    if ( self._id_3F1C != "use" )
        return;

    if ( self._id_2316 == "none" )
        self._id_028B._id_01A8 -= ( 0, 0, 50000 );
    else if ( self._id_2316 == "any" )
    {
        self._id_028B._id_01A8 = self._id_1193;
        self._id_028B _meth_832F( "none" );
    }
    else if ( self._id_2316 == "friendly" )
    {
        self._id_028B._id_01A8 = self._id_1193;

        if ( self._id_2CDE == "allies" )
            self._id_028B _meth_832F( "allies" );
        else if ( self._id_2CDE == "axis" )
            self._id_028B _meth_832F( "axis" );
        else
            self._id_028B._id_01A8 -= ( 0, 0, 50000 );
    }
    else if ( self._id_2316 == "enemy" )
    {
        self._id_028B._id_01A8 = self._id_1193;

        if ( self._id_2CDE == "allies" )
            self._id_028B _meth_832F( "axis" );
        else if ( self._id_2CDE == "axis" )
            self._id_028B _meth_832F( "allies" );
        else
            self._id_028B _meth_832F( "none" );
    }
}

_id_4135()
{
    if ( self._id_42B7 == "any" )
    {
        _id_4134( "friendly", 1 );
        _id_4134( "enemy", 1 );
    }
    else if ( self._id_42B7 == "friendly" )
    {
        _id_4134( "friendly", 1 );
        _id_4134( "enemy", 0 );
    }
    else if ( self._id_42B7 == "enemy" )
    {
        _id_4134( "friendly", 0 );
        _id_4134( "enemy", 1 );
    }
    else
    {
        _id_4134( "friendly", 0 );
        _id_4134( "enemy", 0 );
    }
}

_id_4134( var_0, var_1 )
{
    if ( !_func_0012( self._id_44BC[var_0] ) )
        var_1 = 0;

    var_2 = _id_1E48( var_0 );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = "objpoint_" + var_2[var_3] + "_" + self._id_1775;
        var_5 = _id_0487::_id_1D6C( var_4 );
        var_5 notify( "stop_flashing_thread" );
        var_5 thread _id_0487::_id_3C07();

        if ( var_1 )
        {
            var_5 _meth_82AD( self._id_44BC[var_0], level._id_2BAA, level._id_2BAA );
            var_5 _meth_82BD( 0.05 );
            var_5._id_0028 = var_5._id_0A93;
            var_5._id_2442 = 1;

            if ( _func_0012( self._id_0FDB[var_0] ) )
                var_5 _meth_82B9( 1, 1 );
            else
                var_5 _meth_82B9( 1, 0 );

            if ( self._id_029D == "carryObject" )
            {
                if ( _func_0012( self._id_0E22 ) && !_id_38B2( var_0 ) )
                    var_5 _meth_82AE( self._id_0E22 );
                else
                    var_5 _meth_82AF();
            }
        }
        else
        {
            var_5 _meth_82BD( 0.05 );
            var_5._id_0028 = 0;
            var_5._id_2442 = 0;
            var_5 _meth_82AF();
        }

        var_5 thread _id_20DD();
    }
}

_id_20DD()
{
    self notify( "hideWorldIconOnGameEnd" );
    self endon( "hideWorldIconOnGameEnd" );
    self endon( "death" );
    level waittill( "game_ended" );

    if ( _func_0012( self ) )
        self._id_0028 = 0;
}

_id_411F( var_0, var_1 )
{

}

_id_40C3()
{
    if ( self._id_42B7 == "any" )
    {
        _id_40C2( "friendly", 1 );
        _id_40C2( "enemy", 1 );
    }
    else if ( self._id_42B7 == "friendly" )
    {
        _id_40C2( "friendly", 1 );
        _id_40C2( "enemy", 0 );
    }
    else if ( self._id_42B7 == "enemy" )
    {
        _id_40C2( "friendly", 0 );
        _id_40C2( "enemy", 1 );
    }
    else
    {
        _id_40C2( "friendly", 0 );
        _id_40C2( "enemy", 0 );
    }
}

_id_40C2( var_0, var_1 )
{
    var_2 = _id_1E48( var_0 );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];
        var_5 = var_1;

        if ( !var_5 && _id_38B9( var_4 ) )
            var_5 = 1;

        var_6 = self._id_3D8A[var_4];

        if ( !_func_0012( self._id_0FDB[var_0] ) || !var_5 )
        {
            _func_00CF( var_6, "invisible" );
            continue;
        }

        _func_00D0( var_6, self._id_0FDB[var_0] );
        _func_00CF( var_6, "active" );

        if ( self._id_029D == "carryObject" )
        {
            if ( _id_0454::_id_2430( self._id_0E22 ) && !_id_38B2( var_0 ) )
            {
                _func_00D3( var_6, self._id_0E22 );
                continue;
            }

            _func_00D1( var_6, self._id_1193 );
        }
    }
}

_id_38B2( var_0 )
{
    if ( var_0 == "friendly" && self._id_2BA5 )
        return 1;
    else if ( var_0 == "enemy" && self._id_2BA4 )
        return 1;

    return 0;
}

_id_1E48( var_0 )
{
    var_1 = [];
    var_2 = level._id_3D88;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_0 == "friendly" )
        {
            if ( _id_23D6( var_3 ) )
                var_1[var_1.size] = var_3;

            continue;
        }

        if ( var_0 == "enemy" )
        {
            if ( !_id_23D6( var_3 ) )
                var_1[var_1.size] = var_3;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_38B9( var_0 )
{
    if ( !_func_0012( self._id_0E22 ) )
        return 0;

    if ( self._id_0E22 _id_0454::_id_0536( "specialty_gpsjammer" ) )
        return 0;

    return _func_0113( var_0 );
}

_id_412B()
{
    self endon( "death" );
    self endon( "carrier_cleared" );

    for (;;)
    {
        level waittill( "radar_status_change" );
        _id_40C3();
    }
}

_id_3702( var_0 )
{
    self._id_2CDE = var_0;
    _id_4122();
    _id_40C3();
    _id_4135();

    if ( var_0 != "neutral" )
        self._id_2FB3 = var_0;
}

_id_1D82()
{
    return self._id_2CDE;
}

_id_37A7( var_0 )
{
    self._id_4180 = _func_0045( var_0 * 1000 );
}

_id_37A6( var_0 )
{
    self._id_417F = var_0;
}

_id_374D( var_0, var_1 )
{
    self._id_3D98[var_0] = _func_0045( var_1 * 1000 );
}

_id_374C( var_0, var_1 )
{
    self._id_3D97[var_0] = var_1;
}

_id_37A5( var_0 )
{
    self._id_028B _meth_803E( var_0 );
}

_id_07CB( var_0 )
{
    self._id_2316 = var_0;
}

_id_07D9( var_0 )
{
    self._id_2316 = var_0;
    _id_4122();
}

_id_37AB( var_0 )
{
    self._id_42B7 = var_0;
    _id_40C3();
    _id_4135();
}

_id_36EE( var_0 )
{
    if ( var_0 )
    {
        for ( var_1 = 0; var_1 < self._id_42CD.size; var_1++ )
        {
            self._id_42CD[var_1] _meth_82E7();

            if ( self._id_42CD[var_1]._id_0061 == "script_brushmodel" || self._id_42CD[var_1]._id_0061 == "script_model" )
            {
                var_2 = level._id_2EEE;

                for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
                {
                    var_3 = var_2[var_4];

                    if ( var_3 _meth_8024( self._id_42CD[var_1] ) )
                        var_3 _id_0454::_id_0571();
                }

                __asm_var_clear( 2 )
                __asm_var_clear( 0 )
                self._id_42CD[var_1] thread _id_2782();
            }
        }
    }
    else
    {
        for ( var_1 = 0; var_1 < self._id_42CD.size; var_1++ )
        {
            self._id_42CD[var_1] _meth_82E8();

            if ( self._id_42CD[var_1]._id_0061 == "script_brushmodel" || self._id_42CD[var_1]._id_0061 == "script_model" )
            {
                self._id_42CD[var_1] notify( "changing_solidness" );
                self._id_42CD[var_1] _meth_8176();
            }
        }
    }
}

_id_2782()
{
    self endon( "death" );
    self notify( "changing_solidness" );
    self endon( "changing_solidness" );

    for (;;)
    {
        for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
        {
            if ( level._id_2EEE[var_0] _meth_8024( self ) )
                break;
        }

        if ( var_0 == level._id_2EEE.size )
        {
            self _meth_8175();
            break;
        }

        wait 0.05;
    }
}

_id_368D( var_0 )
{
    self._id_0E23 = var_0;
}

_id_368A( var_0 )
{
    self._id_417D = var_0;
}

_id_35B2( var_0, var_1 )
{
    self._id_0FDB[var_0] = var_1;
    _id_40C3();
}

_id_35B3( var_0, var_1 )
{
    self._id_44BC[var_0] = var_1;
    _id_4135();
}

_id_35B4( var_0, var_1 )
{
    self._id_44BE[var_0] = var_1;
}

_id_368E( var_0 )
{
    self._id_0E25 = var_0;
}

_id_1461()
{
    self notify( "disabled" );

    if ( self._id_029D == "carryObject" )
    {
        if ( _func_0012( self._id_0E22 ) )
            self._id_0E22 _id_3D1F( self );

        for ( var_0 = 0; var_0 < self._id_42CD.size; var_0++ )
            self._id_42CD[var_0] _meth_82E8();
    }

    self._id_028B _id_0362::_id_3EF7();
    _id_37AB( "none" );
}

_id_16C7()
{
    if ( self._id_029D == "carryObject" )
    {
        for ( var_0 = 0; var_0 < self._id_42CD.size; var_0++ )
            self._id_42CD[var_0] _meth_82E7();
    }

    self._id_028B _id_0362::_id_3EF9();
    _id_37AB( "any" );
}

_id_1DC9( var_0 )
{
    if ( var_0 == self._id_2CDE )
        return "friendly";
    else
        return "enemy";
}

_id_23D6( var_0 )
{
    if ( self._id_2CDE == "any" )
        return 1;

    if ( self._id_2CDE == var_0 )
        return 1;

    if ( self._id_2CDE == "neutral" && _func_0012( self._id_2FB3 ) && self._id_2FB3 == var_0 )
        return 1;

    return 0;
}

_id_0DE2( var_0, var_1 )
{
    switch ( self._id_2316 )
    {
        case "none":
            return 0;
        case "any":
            return 1;
        case "friendly":
            if ( var_0 == self._id_2CDE )
                return 1;
            else
                return 0;
        case "enemy":
            if ( var_0 != self._id_2CDE )
                return 1;
            else
                return 0;
        default:
            return 0;
    }
}

_id_2463( var_0 )
{
    if ( var_0 == "neutral" )
        return 1;

    if ( var_0 == "allies" )
        return 1;

    if ( var_0 == "axis" )
        return 1;

    if ( var_0 == "any" )
        return 1;

    if ( var_0 == "none" )
        return 1;

    var_1 = level._id_3D88;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_0 == var_2 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_2432( var_0 )
{
    if ( var_0 == "friendly" )
        return 1;

    if ( var_0 == "enemy" )
        return 1;

    if ( var_0 == "any" )
        return 1;

    if ( var_0 == "none" )
        return 1;

    return 0;
}

_id_1CB3( var_0 )
{
    if ( level._id_2A31 )
    {

    }

    if ( var_0 == "neutral" )
        return "none";
    else if ( var_0 == "allies" )
        return "axis";
    else
        return "allies";
}

_id_1D54()
{
    if ( !_func_0012( level._id_3102 ) || level._id_3102.size < 1 )
    {
        var_0 = level._id_2B84;
        level._id_2B84++;
    }
    else
    {
        var_0 = level._id_3102[level._id_3102.size - 1];
        level._id_3102[level._id_3102.size - 1] = undefined;
    }

    if ( var_0 > 31 )
        var_0 = 31;

    return var_0;
}

_id_1D19()
{
    var_0 = self._id_028B._id_3463;

    if ( !_func_0012( var_0 ) )
    {
        var_0 = "";
        return var_0;
    }

    if ( var_0[0] != "_" )
        return "_" + var_0;

    return var_0;
}
