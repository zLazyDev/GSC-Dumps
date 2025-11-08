
_id_275E()
{
    var_0 = 0;
    _func_0076( "barrel_mp" );
    var_1 = _func_00E0( "explodable_barrel", "targetname" );

    if ( _func_0012( var_1 ) && var_1.size > 0 )
        var_0 = 1;

    if ( var_0 )
    {
        level._id_0CD2["barrel"]["explode"] = _func_007D( "fx/props/barrelExp" );
        level._id_0CD2["barrel"]["burn_start"] = _func_007D( "fx/props/barrel_ignite" );
        level._id_0CD2["barrel"]["burn"] = _func_007D( "fx/props/barrel_fire_top" );
    }

    var_2 = _func_00E0( "oil_spill", "targetname" );

    if ( _func_0012( var_2 ) && var_2.size > 0 )
    {
        level._id_0CD2["oilspill"]["burn"] = _func_007D( "fx/props/barrel_fire" );
        level._id_0CD2["oilspill"]["spark"] = _func_007D( "fx/impacts/small_metalhit_1" );
    }

    level._id_0A8A = "explo_metal_rand";
    level._id_0A8B = 150;
    var_3 = 25;
    level._id_2F82 = [];
    level._id_0A89 = 0;
    level._id_0CD1 = [];
    var_4 = _func_00E0( "breakable clip", "targetname" );

    for ( var_5 = 0; var_5 < var_4.size; var_5++ )
        level._id_0CD1[level._id_0CD1.size] = var_4[var_5];

    level._id_04F7 = [];
    level._id_04F8 = 0;
    level._id_04F6 = var_3;
    _id_0362::_id_0908( _func_00E0( "explodable_barrel", "targetname" ), ::_id_17FC );
    _id_0362::_id_0908( _func_00E0( "oil_spill", "targetname" ), ::_id_2BC5 );
}

_id_2BC5()
{
    self._id_16CD = _id_1E07( self._id_0275, "targetname" );
    self._id_3B10 = _id_1E07( self._id_16CD._id_0275, "targetname" );
    self._id_0A81 = _id_1C7D( self._id_3B10._id_01A8, _func_00E0( "explodable_barrel", "targetname" ) );
    self._id_1832 = _func_00DF( self._id_0275, "targetname" );
    self _meth_8177( 1 );

    if ( _func_0012( self._id_0A81 ) )
    {
        self._id_0A81._id_2BCC = 1;
        thread _id_2BC3();
    }

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( var_4 == "MOD_MELEE" || var_4 == "MOD_IMPACT" )
            continue;

        self._id_121C = var_0;
        _func_007E( level._id_0CD2["oilspill"]["spark"], var_3, var_2 );
        thread _id_2BC4( var_3 );
        thread _id_2BC2( var_3, self._id_3B10._id_01A8 );
        thread _id_2BC2( var_3, self._id_16CD._id_01A8 );
        break;
    }

    if ( _func_0012( self._id_0A81 ) )
        self._id_0A81 waittill( "exploding" );

    self._id_1832 _meth_802B();
    self _meth_82E8();
    wait 10;
    self _meth_802B();
}

_id_1C7D( var_0, var_1 )
{
    if ( var_1.size < 1 )
        return;

    var_2 = 256;
    var_3 = undefined;

    for ( var_4 = 0; var_4 < var_1.size; var_4++ )
    {
        var_5 = _func_0055( var_1[var_4] _meth_82CE(), var_0 );

        if ( var_5 >= var_2 )
            continue;

        var_2 = var_5;
        var_3 = var_1[var_4];
    }

    return var_3;
}

_id_2BC3()
{
    for (;;)
    {
        self._id_0A81 waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( var_4 == "MOD_MELEE" || var_4 == "MOD_IMPACT" )
            continue;

        break;
    }

    self._id_121C = var_1;

    if ( !_func_0012( self._id_121C ) )
        self _meth_8081( self._id_01A8, 4, 10, 10 );
    else
        self _meth_8081( self._id_01A8, 4, 10, 10, self._id_121C );
}

_id_2BC2( var_0, var_1 )
{
    var_2 = _func_005F( var_1 - var_0 );
    var_3 = _func_0055( var_0, var_1 );
    var_4 = 8;
    var_5 = var_2 * var_4;
    var_6 = _func_0060( var_2 );
    var_7 = _func_0065( var_6 );
    var_8 = _func_00E0( "explodable_barrel", "targetname" );
    var_9 = 484;
    var_10 = _func_002D( "script_origin", var_0 );
    var_10 _meth_82E8();
    var_11 = 0;

    for (;;)
    {
        var_3 -= var_4;

        if ( var_3 < var_4 * 0.1 )
            break;

        var_0 += ( var_5 + var_7 * _func_003E( -6, 6 ) );
        thread _id_2BC4( var_0 );
        var_11++;

        if ( var_11 == 4 )
            var_11 = 0;

        var_10._id_01A8 = var_0;
        var_12 = [];
        var_8 = _id_0362::_id_08FD( var_8 );

        for ( var_13 = 0; var_13 < var_8.size; var_13++ )
        {
            var_14 = _func_0064( var_8[var_13]._id_002F );
            var_15 = var_8[var_13]._id_01A8 + var_14 * 22;
            var_16 = _func_0033( var_15, var_15 + ( 0, 0, -64 ) );

            if ( _func_0057( var_0, var_16 ) < var_9 )
            {
                var_12[var_12.size] = var_8[var_13];
                var_17 = 80 + _func_003C( 10 );

                if ( !_func_0012( self._id_121C ) )
                    self _meth_8081( var_8[var_13]._id_01A8, 4, var_17, var_17 );
                else
                    self _meth_8081( var_8[var_13]._id_01A8, 4, var_17, var_17, self._id_121C );
            }
        }

        for ( var_13 = 0; var_13 < var_12.size; var_13++ )
            var_8 = _id_0362::_id_08F4( var_8, var_12[var_13] );

        wait 0.1;
    }

    if ( !_func_0012( self._id_0A81 ) )
        return;

    if ( _func_0055( var_0, self._id_3B10._id_01A8 ) < 32 )
    {
        var_17 = 80 + _func_003C( 10 );

        if ( !_func_0012( self._id_121C ) )
            self _meth_8081( self._id_0A81._id_01A8, 4, var_17, var_17 );
        else
            self _meth_8081( self._id_0A81._id_01A8, 4, var_17, var_17, self._id_121C );
    }
}

_id_2BC4( var_0 )
{
    var_1 = 0;
    var_2 = 0;
    _func_007E( level._id_0CD2["oilspill"]["burn"], var_0 );

    while ( var_2 < 5 )
    {
        if ( !_func_0012( self._id_121C ) )
            self _meth_8081( var_0, 32, 5, 1 );
        else
            self _meth_8081( var_0, 32, 5, 1, self._id_121C );

        var_2 += 1;
        wait 1;
    }
}

_id_20DA( var_0 )
{
    _func_0074( var_0 );
}

_id_17FC()
{
    if ( self._id_0061 != "script_model" )
        return;

    if ( !_func_0012( level._id_2F82["com_barrel_benzin"] ) )
    {
        level._id_2F82["com_barrel_benzin"] = 1;
        _id_20DA( "com_barrel_piece" );
        _id_20DA( "com_barrel_piece2" );
    }

    self endon( "exploding" );
    _id_0CCF();
    self._id_008D = 0;
    self _meth_8177( 1 );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( var_4 == "MOD_MELEE" || var_4 == "MOD_IMPACT" )
            continue;

        self._id_1224 = var_4;
        self._id_121C = var_1;

        if ( level._id_0A89 )
            wait( _func_003C( 1 ) );

        self._id_008D += var_0;

        if ( self._id_008D == var_0 )
            thread _id_17FA();
    }
}

_id_17FA()
{
    var_0 = 0;
    var_1 = 0;
    var_2 = _func_0064( self._id_002F );
    var_3 = _func_0064( ( 0, 90, 0 ) );
    var_4 = _func_005D( var_2, var_3 );
    var_5 = ( 0, 0, 0 );
    var_6 = var_2 * 44;

    if ( var_4 < 0.5 )
    {
        var_5 = var_2 * 22 - ( 0, 0, 30 );
        var_6 = var_2 * 22 + ( 0, 0, 14 );
    }

    if ( self._id_1224 != "MOD_GRENADE_SPLASH" && self._id_1224 != "MOD_GRENADE" )
    {
        while ( self._id_008D < level._id_0A8B )
        {
            if ( !var_1 )
            {
                _func_007E( level._id_0CD2["barrel"]["burn_start"], self._id_01A8 + var_5 );
                var_1 = 1;
            }

            if ( var_0 > 20 )
                var_0 = 0;

            _func_007E( level._id_0CD2["barrel"]["burn"], self._id_01A8 + var_6 );

            if ( var_0 == 0 )
                self._id_008D += ( 10 + _func_003C( 10 ) );

            var_0++;
            wait 0.05;
        }
    }

    thread _id_17FB();
}

_id_17FB()
{
    self notify( "exploding" );
    self notify( "death" );
    var_0 = _func_0064( self._id_002F );
    var_1 = _func_0064( ( 0, 90, 0 ) );
    var_2 = _func_005D( var_0, var_1 );
    var_3 = ( 0, 0, 0 );

    if ( var_2 < 0.5 )
    {
        var_4 = self._id_01A8 + var_0 * 22;
        var_5 = _func_0033( var_4, var_4 + ( 0, 0, -64 ) );
        var_3 = var_5 - self._id_01A8;
    }

    var_3 += ( 0, 0, 4 );
    self _meth_82D3( level._id_0A8A );
    _func_007E( level._id_0CD2["barrel"]["explode"], self._id_01A8 + var_3 );
    level._id_0A89 = 1;

    if ( _func_0012( self._id_3199 ) )
        self._id_3199 _meth_802B();

    var_6 = 2;
    var_7 = 1;
    var_8 = 250;
    var_9 = 250;

    if ( _func_0012( self._id_01D6 ) )
        var_9 = self._id_01D6;

    if ( !_func_0012( self._id_121C ) )
        self _meth_8081( self._id_01A8 + ( 0, 0, 30 ), var_9, var_8, var_7, undefined, "MOD_EXPLOSIVE", "barrel_mp" );
    else
        self _meth_8081( self._id_01A8 + ( 0, 0, 30 ), var_9, var_8, var_7, self._id_121C, "MOD_EXPLOSIVE", "barrel_mp" );

    _func_0086( self._id_01A8 + ( 0, 0, 30 ), var_9, var_9 / 2, var_6 );
    _id_0490::_id_0A82();

    if ( _func_003B( 2 ) == 0 )
        self _meth_802C( "com_barrel_piece" );
    else
        self _meth_802C( "com_barrel_piece2" );

    self _meth_8177( 0 );

    if ( var_2 < 0.5 )
    {
        var_4 = self._id_01A8 + var_0 * 22;
        var_10 = _func_0033( var_4, var_4 + ( 0, 0, -64 ) );
        self._id_01A8 = var_10;
        self._id_002F += ( 0, 0, 90 );
    }

    wait 0.05;
    level._id_0A89 = 0;
}

_id_1E07( var_0, var_1 )
{
    if ( !_func_0012( level._id_3C42 ) )
        return undefined;

    var_2 = level._id_3C42[var_1][var_0];

    if ( !_func_0012( var_2 ) )
        return undefined;

    if ( var_2.size > 1 )
        return undefined;

    return var_2[0];
}

_id_0CCF()
{
    if ( _func_0012( self._id_0275 ) )
    {
        var_0 = _func_00DF( self._id_0275, "targetname" );

        if ( var_0._id_0061 == "script_brushmodel" )
        {
            self._id_3199 = var_0;
            return;
        }
    }

    if ( _func_0012( level._id_0CD1 ) && level._id_0CD1.size > 0 )
        self._id_3199 = _id_1C7D( self._id_01A8, level._id_0CD1 );

    if ( _func_0012( self._id_3199 ) )
        level._id_0CD1 = _id_0362::_id_08F4( level._id_0CD1, self._id_3199 );
}
