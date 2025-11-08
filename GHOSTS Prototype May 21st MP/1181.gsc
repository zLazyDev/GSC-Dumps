
_id_21FD()
{
    _func_0076( "aamissile_projectile_mp" );
    var_0 = _func_00E3();
    var_0._id_2937 = [];
    var_0._id_2937["allies"] = "vehicle_av8b_harrier_jet_mp";
    var_0._id_2937["axis"] = "vehicle_av8b_harrier_jet_opfor_mp";
    var_0._id_21C9 = "veh_mig29_dist_loop";
    var_0._id_0FDA = "compass_objpoint_airstrike_friendly";
    var_0._id_0FD9 = "compass_objpoint_airstrike_busy";
    var_0._id_0217 = 6000;
    var_0._id_1F6B = 20000;
    var_0._id_148A = 4000;
    var_0._id_201A = 500;
    var_0._id_2B87 = 3;
    var_0._id_2CB9 = "airstrike_mp";
    var_0._id_2C05 = ::_id_0988;
    var_0._id_2C3D = ::_id_0F0C;
    level._id_2DB8["air_superiority"] = var_0;
    level._id_252A["air_superiority"] = ::_id_2C70;
    level._id_3D7B["axis"] = 0;
    level._id_3D7B["allies"] = 0;
}

_id_2C70( var_0, var_1 )
{
    var_2 = _id_0454::_id_1D71( self._id_0278 );

    if ( level._id_3D7E && level._id_3D7B[var_2] || !level._id_3D7E && _func_0012( level._id_0744 ) && level._id_0744 == self )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }
    else
    {
        thread _id_1572( var_0, "air_superiority" );
        return 1;
    }
}

_id_1572( var_0, var_1 )
{
    var_2 = level._id_2DB8[var_1];
    var_3 = _id_04BC::_id_1D98();
    var_4 = _func_0066( self._id_002F );
    var_5 = _func_0065( self._id_002F );
    var_6 = -1 * var_5;
    var_7 = self._id_01A8 + var_2._id_148A * var_4;
    wait 1;
    level._id_3D7B[_id_0454::_id_1D71( self._id_0278 )] = 1;
    level._id_0744 = self;
    _id_1549( var_1, var_0, var_7, var_6, var_3 );
    self waittill( "aa_flyby_complete" );
    wait 2;
    _id_047D::_id_43A9();
    _id_1549( var_1, var_0, var_7, var_5, var_3 );
    self waittill( "aa_flyby_complete" );
    level._id_3D7B[_id_0454::_id_1D71( self._id_0278 )] = 0;
    level._id_0744 = undefined;
}

_id_1549( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = level._id_2DB8[var_0];
    var_6 = _id_04BC::_id_1CC6( var_2, var_3, var_5._id_1F6B, 1, var_4, var_5._id_0217, -0.5 * var_5._id_1F6B, var_0 );
    level thread _id_04BC::_id_14CA( var_1, self, var_1, var_6["startPoint"] + ( 0, 0, _func_003B( var_5._id_201A ) ), var_6["endPoint"] + ( 0, 0, _func_003B( var_5._id_201A ) ), var_6["attackTime"], var_6["flyTime"], var_3, var_0 );
}

_id_0988( var_0, var_1, var_2, var_3, var_4 )
{
    wait( var_2 );
    var_5 = self._id_01AB _id_18E3();
    var_6 = level._id_2DB8[var_4];
    var_7 = var_6._id_2B87;

    for ( var_8 = var_5.size - 1; var_8 >= 0 && var_7 > 0; var_8-- )
    {
        var_9 = var_5[var_8];

        if ( _func_0012( var_9 ) && _func_00E5( var_9 ) )
        {
            _id_1902( var_9 );
            var_7--;
            wait 1;
        }
    }
}

_id_0F0C( var_0, var_1, var_2 )
{
    var_0 notify( "aa_flyby_complete" );
}

_id_18E3()
{
    self endon( "disconnect" );
    self endon( "owner_gone" );
    self endon( "game_ended" );
    var_0 = [];

    if ( level._id_2A31 )
    {

    }
    else if ( level._id_3D7E )
    {
        var_1 = _id_0454::_id_1D71( self._id_0278 );

        if ( _func_0012( level._id_0616[var_1] ) )
        {
            var_2 = level._id_401C[var_1];

            for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
            {
                var_3 = var_2[var_4];
                var_0[var_0.size] = var_3;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }
    else
    {

    }

    var_5 = undefined;

    if ( level._id_3D7E )
        var_5 = _id_0454::_id_2482;
    else
        var_5 = _id_0454::_id_2477;

    if ( _func_0012( level._id_315F ) )
    {
        var_6 = level._id_315F;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];

            if ( [[ var_5 ]]( self, var_7 ) )
                var_0[var_0.size] = var_7;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( level._id_26B2 ) && level._id_26B2.size )
    {
        var_9 = level._id_26B2;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];

            if ( [[ var_5 ]]( self, var_10 ) )
                var_0[var_0.size] = var_10;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( level._id_20BF ) && level._id_20BF.size )
    {
        var_12 = level._id_20BF;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( [[ var_5 ]]( self, var_13 ) )
                var_0[var_0.size] = var_13;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_15 = level._id_2DBB;

    for ( var_17 = _func_00B7( var_15 ); _func_0012( var_17 ); var_17 = _func_00B8( var_15, var_17 ) )
    {
        var_16 = var_15[var_17];

        if ( [[ var_5 ]]( self, var_16 ) )
            var_0[var_0.size] = var_16;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( level._id_05DA && [[ var_5 ]]( self, level._id_05D2._id_01AB ) )
        var_0[var_0.size] = level._id_05D2._id_2DB9;

    return var_0;
}

_id_1902( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_1 = _func_0065( self._id_002F );
    var_2 = _func_00C1( "aamissile_projectile_mp", self._id_01A8 + 100 * var_1, var_0._id_01A8, self._id_01AB );
    var_2 _meth_8085( var_0 );
    var_2 _meth_8088();
    var_3 = _func_00C1( "aamissile_projectile_mp", self._id_01A8 - 100 * var_1, var_0._id_01A8, self._id_01AB );
    var_3 _meth_8085( var_0 );
    var_3 _meth_8089();
}

_id_137C( var_0, var_1 )
{
    thread _id_138A( var_0, var_1, level._id_20BF );
    thread _id_138A( var_0, var_1, level._id_26B2 );
    thread _id_137A( var_0, var_1 );
    thread _id_1373( var_0, var_1 );
    thread _id_138A( var_0, var_1, level._id_315F );
}

_id_138A( var_0, var_1, var_2 )
{
    var_3 = "MOD_EXPLOSIVE";
    var_4 = "killstreak_emp_mp";
    var_5 = 5000;
    var_6 = ( 0, 0, 0 );
    var_7 = ( 0, 0, 0 );
    var_8 = "";
    var_9 = "";
    var_10 = "";
    var_11 = undefined;
    var_12 = var_2;

    for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
    {
        var_13 = var_12[var_14];

        if ( level._id_3D7E && _func_0012( var_1 ) )
        {
            if ( _func_0012( var_13._id_0278 ) && var_13._id_0278 != var_1 )
                continue;
        }
        else if ( _func_0012( var_13._id_01AB ) && var_13._id_01AB == var_0 )
            continue;

        var_13 notify( "damage", var_5, var_0, var_6, var_7, var_3, var_8, var_9, var_10, var_11, var_4 );
        wait 0.05;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_137A( var_0, var_1 )
{
    var_2 = level._id_401C;

    if ( level._id_3D7E && _func_0012( var_1 ) )
        var_2 = level._id_401C[var_1];

    _id_138A( var_0, var_1, var_2 );
}

_id_1373( var_0, var_1 )
{
    var_2 = "MOD_EXPLOSIVE";
    var_3 = "killstreak_emp_mp";
    var_4 = 5000;
    var_5 = ( 0, 0, 0 );
    var_6 = ( 0, 0, 0 );
    var_7 = "";
    var_8 = "";
    var_9 = "";
    var_10 = undefined;

    if ( level._id_3D7E && _func_0012( var_1 ) )
    {
        if ( _func_0012( level._id_05DB ) && _func_0012( level._id_05DB._id_0278 ) && level._id_05DB._id_0278 == var_1 )
            level._id_05D2._id_2DB9 notify( "damage", var_4, var_0, var_5, var_6, var_2, var_7, var_8, var_9, var_10, var_3 );
    }
    else if ( _func_0012( level._id_05DB ) )
    {
        if ( !_func_0012( level._id_05D2._id_01AB ) || _func_0012( level._id_05D2._id_01AB ) && level._id_05D2._id_01AB != var_0 )
            level._id_05D2._id_2DB9 notify( "damage", var_4, var_0, var_5, var_6, var_2, var_7, var_8, var_9, var_10, var_3 );
    }
}
