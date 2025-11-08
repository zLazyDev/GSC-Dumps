
_id_22D2()
{
    self._id_3BE5 = undefined;
    self._id_3BE6 = undefined;
    self._id_3BE2 = undefined;
    self._id_3BE3 = undefined;
    thread _id_3231();
    level._id_3BE7 = [];
}

_id_3230()
{
    if ( !_func_0012( self._id_3BE9 ) )
        return;

    self._id_3BE9 = undefined;
    self notify( "stop_javelin_locking_feedback" );
    self notify( "stop_javelin_locked_feedback" );
    self _meth_8159();
    _id_22D2();
}

_id_3231()
{
    self endon( "disconnect" );
    self notify( "ResetStingerLockingOnDeath" );
    self endon( "ResetStingerLockingOnDeath" );

    for (;;)
    {
        self waittill( "death" );
        _id_3230();
    }
}

_id_3BDF( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( !self _meth_80A6( var_0._id_01A8, 65, 85 ) )
        return 0;

    if ( self._id_3BE6 == level._id_05D2._id_2DB9 && !_func_0012( level._id_05DB ) )
        return 0;

    return 1;
}

_id_2733()
{
    self endon( "stop_javelin_locking_feedback" );

    for (;;)
    {
        if ( _func_0012( level._id_0ECD ) && _func_0012( level._id_0ECD._id_1F37 ) && _func_0012( self._id_3BE6 ) && self._id_3BE6 == level._id_0ECD._id_1F37 )
            level._id_0ECD._id_1F37 _meth_812A( "missile_locking" );

        if ( _func_0012( level._id_05DB ) && _func_0012( self._id_3BE6 ) && self._id_3BE6 == level._id_05D2._id_2DB9 )
            level._id_05DB _meth_812A( "missile_locking" );

        self _meth_812A( "stinger_locking" );
        self _meth_8028( "ac130_25mm_fire" );
        wait 0.6;
    }
}

_id_2732()
{
    self endon( "stop_javelin_locked_feedback" );

    for (;;)
    {
        if ( _func_0012( level._id_0ECD ) && _func_0012( level._id_0ECD._id_1F37 ) && _func_0012( self._id_3BE6 ) && self._id_3BE6 == level._id_0ECD._id_1F37 )
            level._id_0ECD._id_1F37 _meth_812A( "missile_locking" );

        if ( _func_0012( level._id_05DB ) && _func_0012( self._id_3BE6 ) && self._id_3BE6 == level._id_05D2._id_2DB9 )
            level._id_05DB _meth_812A( "missile_locking" );

        self _meth_812A( "stinger_locked" );
        self _meth_8028( "ac130_25mm_fire" );
        wait 0.25;
    }
}

_id_26F4( var_0 )
{
    var_1 = self _meth_8023();

    if ( !_func_0012( var_0 ) )
        return 0;

    var_2 = _func_0032( var_1, var_0._id_01A8, 0, var_0 );

    if ( var_2 )
        return 1;

    var_3 = var_0 _meth_80A8( 1, 0, 0 );
    var_2 = _func_0032( var_1, var_3, 0, var_0 );

    if ( var_2 )
        return 1;

    var_4 = var_0 _meth_80A8( -1, 0, 0 );
    var_2 = _func_0032( var_1, var_4, 0, var_0 );

    if ( var_2 )
        return 1;

    return 0;
}

_id_3BE0( var_0 )
{

}

_id_3989()
{
    var_0 = 500;

    if ( _id_26F4( self._id_3BE6 ) )
    {
        self._id_3BE3 = 0;
        return 1;
    }

    if ( self._id_3BE3 == 0 )
        self._id_3BE3 = _func_0020();

    var_1 = _func_0020() - self._id_3BE3;

    if ( var_1 >= var_0 )
    {
        _id_3230();
        return 0;
    }

    return 1;
}

_id_1E12()
{
    var_0 = [];

    if ( level._id_3D7E )
    {
        if ( _func_0012( level._id_0ECD ) && ( level._id_0ECD._id_0278 != self._id_0278 || _func_0012( level._id_0ECD._id_01AB ) && level._id_0ECD._id_01AB == self ) )
            var_0[var_0.size] = level._id_0ECD;

        if ( _func_0012( level._id_05DB ) && level._id_05DB._id_0278 != self._id_0278 )
            var_0[var_0.size] = level._id_05D2._id_2DB9;

        if ( _func_0012( level._id_1FBE ) )
        {
            var_1 = level._id_1FBE;

            for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
            {
                var_2 = var_1[var_3];

                if ( _func_0012( var_2 ) && ( var_2._id_0278 != self._id_0278 || _func_0012( var_2._id_01AB ) && var_2._id_01AB == self ) )
                    var_0[var_0.size] = var_2;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( level._id_2A31 )
        {
            for ( var_4 = 0; var_4 < level._id_3D88.size; var_4++ )
            {
                if ( self._id_0278 != level._id_3D88[var_4] )
                {
                    if ( level._id_401C[level._id_3D88[var_4]].size )
                    {
                        var_5 = level._id_401C[level._id_3D88[var_4]];

                        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
                        {
                            var_6 = var_5[var_7];
                            var_0[var_0.size] = var_6;
                        }

                        __asm_var_clear( 2 )
                        __asm_var_clear( 0 )
                    }
                }
            }
        }
        else if ( level._id_401C[level._id_2CB8[self._id_0278]].size )
        {
            var_8 = level._id_401C[level._id_2CB8[self._id_0278]];

            for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
            {
                var_6 = var_8[var_9];
                var_0[var_0.size] = var_6;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( level._id_26B2 ) )
        {
            var_10 = level._id_26B2;

            for ( var_12 = _func_00B7( var_10 ); _func_0012( var_12 ); var_12 = _func_00B8( var_10, var_12 ) )
            {
                var_11 = var_10[var_12];

                if ( _func_0012( var_11 ) && ( var_11._id_0278 != self._id_0278 || _func_0012( var_11._id_01AB ) && var_11._id_01AB == self ) )
                    var_0[var_0.size] = var_11;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( level._id_4023 ) )
        {
            var_13 = level._id_4023;

            for ( var_15 = _func_00B7( var_13 ); _func_0012( var_15 ); var_15 = _func_00B8( var_13, var_15 ) )
            {
                var_14 = var_13[var_15];

                if ( _func_0012( var_14 ) && ( var_14._id_0278 != self._id_0278 || _func_0012( var_14._id_01AB ) && var_14._id_01AB == self ) )
                    var_0[var_0.size] = var_14;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }
    else
    {
        if ( _func_0012( level._id_0ECD ) )
            var_0[var_0.size] = level._id_0ECD;

        if ( _func_0012( level._id_05DB ) )
            var_0[var_0.size] = level._id_05D2._id_2DB9;

        if ( _func_0012( level._id_1FBE ) )
        {
            var_16 = level._id_1FBE;

            for ( var_17 = _func_00B7( var_16 ); _func_0012( var_17 ); var_17 = _func_00B8( var_16, var_17 ) )
            {
                var_2 = var_16[var_17];

                if ( _func_0012( var_2 ) )
                    var_0[var_0.size] = var_2;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( level._id_401C.size )
        {
            var_18 = level._id_401C;

            for ( var_19 = _func_00B7( var_18 ); _func_0012( var_19 ); var_19 = _func_00B8( var_18, var_19 ) )
            {
                var_6 = var_18[var_19];

                if ( _func_0012( var_6._id_01AB ) && var_6._id_01AB == self )
                    continue;

                var_0[var_0.size] = var_6;
            }

            __asm_var_clear( 2 )
        }

        if ( _func_0012( level._id_26B2 ) )
        {
            var_20 = level._id_26B2;

            for ( var_21 = _func_00B7( var_20 ); _func_0012( var_21 ); var_21 = _func_00B8( var_20, var_21 ) )
            {
                var_11 = var_20[var_21];

                if ( !_func_0012( var_11 ) )
                    continue;

                var_0[var_0.size] = var_11;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( _func_0012( level._id_4023 ) )
        {
            var_22 = level._id_4023;

            for ( var_23 = _func_00B7( var_22 ); _func_0012( var_23 ); var_23 = _func_00B8( var_22, var_23 ) )
            {
                var_14 = var_22[var_23];

                if ( !_func_0012( var_14 ) )
                    continue;

                var_0[var_0.size] = var_14;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        var_24 = level._id_2EEE;

        for ( var_26 = _func_00B7( var_24 ); _func_0012( var_26 ); var_26 = _func_00B8( var_24, var_26 ) )
        {
            var_25 = var_24[var_26];

            if ( !_func_00E5( var_25 ) )
                continue;

            if ( level._id_3D7E && var_25._id_0278 == self._id_0278 )
                continue;

            if ( var_25 == self )
                continue;

            if ( var_25 _id_0454::_id_23F6() )
                var_0[var_0.size] = var_25;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    return var_0;
}

_id_3BE8()
{
    if ( !_func_00F1( self ) )
        return;

    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    var_0 = 1000;
    _id_22D2();

    for (;;)
    {
        wait 0.05;

        if ( self _meth_8109() < 0.95 )
        {
            _id_3230();
            continue;
        }

        var_1 = self _meth_80F3();

        if ( var_1 != "stinger_mp" && var_1 != "at4_mp" && var_1 != "iw5_smaw_mp" )
        {
            _id_3230();
            continue;
        }

        self._id_3BE9 = 1;

        if ( !_func_0012( self._id_3BE5 ) )
            self._id_3BE5 = 0;

        _id_3BE0( self._id_3BE6 );

        if ( self._id_3BE5 == 0 )
        {
            var_2 = _id_1E12();

            if ( var_2.size == 0 )
                continue;

            var_3 = [];
            var_4 = var_2;

            for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
            {
                var_5 = var_4[var_7];

                if ( !_func_0012( var_5 ) )
                    continue;

                var_6 = self _meth_80A6( var_5._id_01A8, 65, 75 );

                if ( var_6 )
                    var_3[var_3.size] = var_5;
            }

            __asm_var_clear( 6 )
            __asm_var_clear( 3 )

            if ( var_3.size == 0 )
                continue;

            var_8 = _func_00B9( var_3, self._id_01A8 );

            if ( !_id_26F4( var_8[0] ) )
                continue;

            thread _id_2733();
            self._id_3BE6 = var_8[0];
            self._id_3BE2 = _func_0020();
            self._id_3BE5 = 1;
            self._id_3BE3 = 0;
        }

        if ( self._id_3BE5 == 1 )
        {
            if ( !_id_3BDF( self._id_3BE6 ) )
            {
                _id_3230();
                continue;
            }

            var_9 = _id_3989();

            if ( !var_9 )
                continue;

            var_10 = _func_0020() - self._id_3BE2;

            if ( _id_0454::_id_0536( "specialty_fasterlockon" ) )
            {
                if ( var_10 < var_0 * 0.5 )
                    continue;
            }
            else if ( var_10 < var_0 )
                continue;

            self notify( "stop_javelin_locking_feedback" );
            thread _id_2732();

            if ( _id_0EC0( self._id_3BE6._id_0182 ) )
                self _meth_8158( self._id_3BE6 );
            else if ( _func_00F1( self._id_3BE6 ) )
                self _meth_8158( self._id_3BE6, ( 100, 0, 64 ) );
            else
                self _meth_8158( self._id_3BE6, ( 100, 0, -32 ) );

            self._id_3BE5 = 2;
        }

        if ( self._id_3BE5 == 2 )
        {
            var_9 = _id_3989();

            if ( !var_9 )
                continue;

            if ( !_id_3BDF( self._id_3BE6 ) )
            {
                _id_3230();
                continue;
            }
        }
    }
}

_id_0EC0( var_0 )
{
    switch ( var_0 )
    {
        case "vehicle_ugv_talon_mp":
        case "vehicle_av8b_harrier_jet_opfor_mp":
        case "vehicle_av8b_harrier_jet_mp":
            return 1;
        default:
            if ( var_0 == level._id_26AD )
                return 1;
    }

    return 0;
}
