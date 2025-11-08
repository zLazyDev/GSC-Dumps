
_id_21FD()
{
    level._id_13C6 = 50;
    level._id_13C5 = [];
    level._id_11AE = 0;
    level._id_0FD7 = _func_0020();

    if ( !_func_0012( level._id_187B ) )
        level._id_187B = 0;

    if ( !_func_0012( level._id_1A56 ) )
        level._id_1A56 = [];

    var_0 = 1;

    if ( var_0 )
        _id_18CC();

    var_1 = _func_00E0( "delete_on_load", "targetname" );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_3 _meth_802B();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_2233();
    _id_2234();
}

_id_43CD()
{
    wait 1;
    var_0 = _func_00E0( "destructible", "targetname" );

    if ( var_0.size != 0 )
    {
        var_1 = var_0;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
            var_2 = var_1[var_3];

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_18CC()
{
    if ( !_func_0012( level._id_13A3 ) )
        level._id_13A3 = [];

    var_0 = [];
    var_1 = level._id_3C3D;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2._id_01F4 ) && var_2._id_01F4 == "destructible_dot" )
            var_0[var_0.size] = var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = _func_00E0( "destructible_vehicle", "targetname" );
    var_5 = var_4;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];
        var_6 thread _id_3765( var_0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_8 = _func_00E0( "destructible_toy", "targetname" );
    var_9 = var_8;

    for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
    {
        var_10 = var_9[var_11];
        var_10 thread _id_3765( var_0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3765( var_0 )
{
    _id_3764();
    _id_3763( var_0 );
}

_id_3763( var_0 )
{
    var_1 = self._id_13C3;
    var_2 = var_0;

    for ( var_11 = _func_00B7( var_2 ); _func_0012( var_11 ); var_11 = _func_00B8( var_2, var_11 ) )
    {
        var_3 = var_2[var_11];

        if ( _func_0012( level._id_13C0[var_1]._id_139E ) )
            return;

        if ( _func_0012( var_3._id_34BE ) && _func_006C( var_3._id_34BE, "destructible_type" ) && _func_006C( var_3._id_34BE, self._id_13C0 ) )
        {
            if ( _func_0057( self._id_01A8, var_3._id_01A8 ) < 1 )
            {
                var_4 = _func_00E0( var_3._id_0275, "targetname" );
                level._id_13C0[var_1]._id_139E = [];
                var_5 = var_4;

                for ( var_10 = _func_00B7( var_5 ); _func_0012( var_10 ); var_10 = _func_00B8( var_5, var_10 ) )
                {
                    var_6 = var_5[var_10];
                    var_7 = var_6._id_345E;

                    if ( !_func_0012( level._id_13C0[var_1]._id_139E[var_7] ) )
                        level._id_13C0[var_1]._id_139E[var_7] = [];

                    var_8 = level._id_13C0[var_1]._id_139E[var_7].size;
                    level._id_13C0[var_1]._id_139E[var_7][var_8]["classname"] = var_6._id_0061;
                    level._id_13C0[var_1]._id_139E[var_7][var_8]["origin"] = var_6._id_01A8;
                    var_9 = _id_0362::_id_3DAD( _func_0012( var_6._id_0213 ), var_6._id_0213, 0 );
                    level._id_13C0[var_1]._id_139E[var_7][var_8]["spawnflags"] = var_9;

                    switch ( var_6._id_0061 )
                    {
                        case "trigger_radius":
                            level._id_13C0[var_1]._id_139E[var_7][var_8]["radius"] = var_6._id_010D;
                            level._id_13C0[var_1]._id_139E[var_7][var_8]["height"] = var_6._id_010D;
                            break;
                        default:
                    }

                    var_6 _meth_802B();
                }

                __asm_var_clear( 5 )
                __asm_var_clear( 0 )
                break;
            }
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3764( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    var_1 = undefined;
    self._id_292A = 0;
    _id_0628();
    self._id_13C3 = _id_035D::_id_2786( self._id_13C0 );

    if ( self._id_13C3 < 0 )
        return;

    if ( !var_0 )
        _id_2F7B();

    _id_062A();

    if ( _func_0012( level._id_13BF ) && _func_0012( level._id_13BF[self._id_13C0] ) )
        _id_0362::_id_194A( level._id_13BF[self._id_13C0] + "_loaded" );

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_0969 ) )
    {
        var_3 = level._id_13C0[self._id_13C3]._id_0969;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( _func_0012( var_4._id_0230 ) )
                self _meth_8000( var_4._id_0182, var_4._id_0230 );
            else
                self _meth_8000( var_4._id_0182 );

            if ( self._id_292A )
            {
                if ( _func_0012( var_4._id_0230 ) )
                {
                    self._id_2929 _meth_8000( var_4._id_0182, var_4._id_0230 );
                    continue;
                }

                self._id_2929 _meth_8000( var_4._id_0182 );
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
    {
        self._id_13B1 = [];

        for ( var_6 = 0; var_6 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_6++ )
        {
            self._id_13B1[var_6] = _func_00E3();
            self._id_13B1[var_6]._id_41B2["currentState"] = 0;

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["health"] ) )
                self._id_13B1[var_6]._id_41B2["health"] = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["health"];

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["random_dynamic_attachment_1"] ) )
            {
                var_7 = _func_003B( level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["random_dynamic_attachment_1"].size );
                var_8 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["random_dynamic_attachment_tag"][var_7];
                var_9 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["random_dynamic_attachment_1"][var_7];
                var_10 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["random_dynamic_attachment_2"][var_7];
                var_11 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["clipToRemove"][var_7];
                thread _id_1498( var_8, var_9, var_10, var_11 );
            }

            if ( var_6 == 0 )
                continue;

            var_12 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["modelName"];
            var_13 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][0]._id_41B2["tagName"];

            for ( var_14 = 1; _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_6][var_14] ); var_14++ )
            {
                var_15 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][var_14]._id_41B2["tagName"];
                var_16 = level._id_13C0[self._id_13C3]._id_2D1A[var_6][var_14]._id_41B2["modelName"];

                if ( _func_0012( var_15 ) && var_15 != var_13 )
                {
                    _id_20D2( var_15 );

                    if ( self._id_292A )
                        self._id_2929 _id_20D2( var_15 );
                }
            }
        }
    }

    if ( _func_0012( self._id_0275 ) )
        thread _id_13A7();

    if ( self._id_0063 != "script_vehicle" )
        self _meth_8177( 1 );

    if ( _id_0362::_id_2447() )
        thread _id_0FEB();

    thread _id_13BE();
}

_id_1398( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0012( level._id_13C0 ) )
        level._id_13C0 = [];

    var_6 = level._id_13C0.size;
    var_6 = level._id_13C0.size;
    level._id_13C0[var_6] = _func_00E3();
    level._id_13C0[var_6]._id_41B2["type"] = var_0;
    level._id_13C0[var_6]._id_2D1A = [];
    level._id_13C0[var_6]._id_2D1A[0][0] = _func_00E3();
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["modelName"] = self._id_0182;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["tagName"] = var_1;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["health"] = var_2;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["validAttackers"] = var_3;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["validDamageZone"] = var_4;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["validDamageCause"] = var_5;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["godModeAllowed"] = 1;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["rotateTo"] = self._id_002F;
    level._id_13C0[var_6]._id_2D1A[0][0]._id_41B2["vehicle_exclude_anim"] = 0;
}

_id_13B0( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = level._id_13C0.size - 1;
    var_11 = level._id_13C0[var_10]._id_2D1A.size;
    var_12 = 0;
    _id_13AA( var_11, var_12, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, undefined, var_9 );
}

_id_13BD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = level._id_13C0.size - 1;
    var_9 = level._id_13C0[var_8]._id_2D1A.size - 1;
    var_10 = level._id_13C0[var_8]._id_2D1A[var_9].size;

    if ( !_func_0012( var_0 ) && var_9 == 0 )
        var_0 = level._id_13C0[var_8]._id_2D1A[var_9][0]._id_41B2["tagName"];

    _id_13AA( var_9, var_10, var_0, var_1, var_2, var_3, var_4, var_5, undefined, undefined, var_6, var_7 );
}

_id_13A4( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = 1;

    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    if ( !_func_0012( var_5 ) )
        var_5 = 0;

    var_6 = level._id_13C0.size - 1;
    var_7 = level._id_13C0[var_6]._id_2D1A.size - 1;
    var_8 = level._id_13C0[var_6]._id_2D1A[var_7].size - 1;
    var_9 = 0;

    if ( _func_0012( level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_filename"] ) )
    {
        if ( _func_0012( level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_filename"][var_4] ) )
            var_9 = level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_filename"][var_4].size;
    }

    if ( _func_0012( var_3 ) )
        level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_valid_damagetype"][var_4][var_9] = var_3;

    level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_filename"][var_4][var_9] = var_1;
    level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_tag"][var_4][var_9] = var_0;
    level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_useTagAngles"][var_4][var_9] = var_2;
    level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["fx_cost"][var_4][var_9] = var_5;
}

_id_1399( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;

    if ( !_func_0012( level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"] ) )
        level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"] = [];

    var_4 = level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"].size;
    var_5 = _id_10F4();
    var_5._id_029D = "predefined";
    var_5._id_21DD = var_0;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"][var_4] = var_5;
}

_id_139A( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_13C0.size - 1;
    var_5 = level._id_13C0[var_4]._id_2D1A.size - 1;
    var_6 = level._id_13C0[var_4]._id_2D1A[var_5].size - 1;

    if ( !_func_0012( level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["dot"] ) )
        level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["dot"] = [];

    var_7 = level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["dot"].size;
    var_8 = _id_10F5( ( 0, 0, 0 ), var_1, var_2, var_3 );
    var_8._id_0230 = var_0;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["dot"][var_7] = var_8;
}

_id_13B4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = level._id_13C0.size - 1;
    var_9 = level._id_13C0[var_8]._id_2D1A.size - 1;
    var_10 = level._id_13C0[var_8]._id_2D1A[var_9].size - 1;
    var_11 = level._id_13C0[var_8]._id_2D1A[var_9][var_10]._id_41B2["dot"].size - 1;
    var_12 = level._id_13C0[var_8]._id_2D1A[var_9][var_10]._id_41B2["dot"][var_11];
    var_12 _id_36AD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
    _id_229C( var_6 );
}

_id_13B5( var_0, var_1, var_2 )
{
    var_3 = level._id_13C0.size - 1;
    var_4 = level._id_13C0[var_3]._id_2D1A.size - 1;
    var_5 = level._id_13C0[var_3]._id_2D1A[var_4].size - 1;
    var_6 = level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["dot"].size - 1;
    var_7 = level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["dot"][var_6];
    var_8 = var_7._id_3DF0.size;
    var_7._id_3DF0[var_8]._id_2C2A = var_0;
    var_7._id_3DF0[var_8]._id_2C36 = var_1;
    var_7._id_3DF0[var_8]._id_2C15 = var_2;
}

_id_1393( var_0, var_1 )
{
    var_2 = level._id_13C0.size - 1;
    var_3 = level._id_13C0[var_2]._id_2D1A.size - 1;
    var_4 = level._id_13C0[var_2]._id_2D1A[var_3].size - 1;
    var_5 = level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["dot"].size - 1;
    var_6 = level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["dot"][var_5];
    var_6 _id_0D1D( var_0, var_1 );
}

_id_1394( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    var_4 = level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"].size - 1;
    var_5 = level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"][var_4];
    var_5 _id_0D1E( var_0 );
}

_id_1392( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = level._id_13C0.size - 1;
    var_7 = level._id_13C0[var_6]._id_2D1A.size - 1;
    var_8 = level._id_13C0[var_6]._id_2D1A[var_7].size - 1;
    var_9 = level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["dot"].size - 1;
    var_10 = level._id_13C0[var_6]._id_2D1A[var_7][var_8]._id_41B2["dot"][var_9];
    var_10 _id_0D1C( var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_1395( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    var_4 = level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"].size - 1;
    var_5 = level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["dot"][var_4];
    var_5 _id_0D1F( var_0 );
}

_id_13AC( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    var_4 = level._id_13C0.size - 1;
    var_5 = level._id_13C0[var_4]._id_2D1A.size - 1;
    var_6 = level._id_13C0[var_4]._id_2D1A[var_5].size - 1;
    var_7 = 0;

    if ( _func_0012( level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_filename"] ) )
        var_7 = level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_filename"].size;

    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_filename"][var_7] = var_1;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_tag"][var_7] = var_0;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_rate"][var_7] = var_2;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["loopfx_cost"][var_7] = var_3;
}

_id_13A9( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_13C0.size - 1;
    var_5 = level._id_13C0[var_4]._id_2D1A.size - 1;
    var_6 = level._id_13C0[var_4]._id_2D1A[var_5].size - 1;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["healthdrain_amount"] = var_0;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["healthdrain_interval"] = var_1;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["badplace_radius"] = var_2;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["badplace_team"] = var_3;
}

_id_13B6( var_0, var_1, var_2 )
{
    var_3 = level._id_13C0.size - 1;
    var_4 = level._id_13C0[var_3]._id_2D1A.size - 1;
    var_5 = level._id_13C0[var_3]._id_2D1A[var_4].size - 1;

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    if ( !_func_0012( level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"] ) )
    {
        level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"] = [];
        level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["soundCause"] = [];
    }

    if ( !_func_0012( level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"][var_2] ) )
    {
        level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"][var_2] = [];
        level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["soundCause"][var_2] = [];
    }

    var_6 = level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"][var_2].size;
    level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["sound"][var_2][var_6] = var_0;
    level._id_13C0[var_3]._id_2D1A[var_4][var_5]._id_41B2["soundCause"][var_2][var_6] = var_1;
}

_id_13AD( var_0, var_1 )
{
    var_2 = level._id_13C0.size - 1;
    var_3 = level._id_13C0[var_2]._id_2D1A.size - 1;
    var_4 = level._id_13C0[var_2]._id_2D1A[var_3].size - 1;

    if ( !_func_0012( level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsound"] ) )
    {
        level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsound"] = [];
        level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsoundCause"] = [];
    }

    var_5 = level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsound"].size;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsound"][var_5] = var_0;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["loopsoundCause"][var_5] = var_1;
}

_id_138E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    var_9 = [];
    var_9["anim"] = var_0;
    var_9["animTree"] = var_1;
    var_9["animType"] = var_2;
    var_9["vehicle_exclude_anim"] = var_3;
    var_9["groupNum"] = var_4;
    var_9["mpAnim"] = var_5;
    var_9["maxStartDelay"] = var_6;
    var_9["animRateMin"] = var_7;
    var_9["animRateMax"] = var_8;
    _id_061C( "animation", var_9 );
}

_id_13BB( var_0 )
{
    var_1 = [];
    var_1["spotlight_tag"] = var_0;
    var_1["spotlight_fx"] = "spotlight_fx";
    var_1["spotlight_brightness"] = 0.85;
    var_1["randomly_flip"] = 1;
    _id_063E( var_1 );
}

_id_063D( var_0, var_1 )
{
    var_2 = [];
    var_2[var_0] = var_1;
    _id_063E( var_2 );
}

_id_063E( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    var_4 = var_0;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2[var_6] = var_5;
    }

    __asm_var_clear( 2 )
}

_id_061C( var_0, var_1 )
{
    var_2 = level._id_13C0.size - 1;
    var_3 = level._id_13C0[var_2]._id_2D1A.size - 1;
    var_4 = level._id_13C0[var_2]._id_2D1A[var_3].size - 1;
    var_5 = level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2;

    if ( !_func_0012( var_5[var_0] ) )
        var_5[var_0] = [];

    var_5[var_0][var_5[var_0].size] = var_1;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2 = var_5;
}

_id_1396()
{
    var_0 = level._id_13C0.size - 1;
    var_1 = level._id_13C0[var_0]._id_2D1A.size - 1;
    var_2 = level._id_13C0[var_0]._id_2D1A[var_1].size - 1;
    level._id_13C0[var_0]._id_2D1A[var_1][var_2]._id_41B2["triggerCarAlarm"] = 1;
}

_id_13AB( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 256;

    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["break_nearby_lights"] = var_0;
}

_id_30AB( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_2 ) )
        var_2 = "";

    var_4 = level._id_13C0.size - 1;
    var_5 = level._id_13C0[var_4]._id_2D1A.size - 1;
    var_6 = 0;

    if ( !_func_0012( level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_1"] ) )
    {
        level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_1"] = [];
        level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_2"] = [];
        level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_tag"] = [];
    }

    var_7 = level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_1"].size;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_1"][var_7] = var_1;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_2"][var_7] = var_2;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["random_dynamic_attachment_tag"][var_7] = var_0;
    level._id_13C0[var_4]._id_2D1A[var_5][var_6]._id_41B2["clipToRemove"][var_7] = var_3;
}

_id_13B2( var_0, var_1 )
{
    var_2 = level._id_13C0.size - 1;
    var_3 = level._id_13C0[var_2]._id_2D1A.size - 1;
    var_4 = level._id_13C0[var_2]._id_2D1A[var_3].size - 1;

    if ( !_func_0012( level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics"] ) )
    {
        level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics"] = [];
        level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics_tagName"] = [];
        level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics_velocity"] = [];
    }

    var_5 = level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics"].size;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics"][var_5] = 1;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics_tagName"][var_5] = var_0;
    level._id_13C0[var_2]._id_2D1A[var_3][var_4]._id_41B2["physics_velocity"][var_5] = var_1;
}

_id_13B9( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["splash_damage_scaler"] = var_0;
}

_id_139F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = level._id_13C0.size - 1;
    var_13 = level._id_13C0[var_12]._id_2D1A.size - 1;
    var_14 = level._id_13C0[var_12]._id_2D1A[var_13].size - 1;

    if ( _id_0362::_id_2447() )
        level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_range"] = var_2;
    else
        level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_range"] = var_3;

    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode"] = 1;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_force_min"] = var_0;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_force_max"] = var_1;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_mindamage"] = var_4;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["explode_maxdamage"] = var_5;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["continueDamage"] = var_6;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["originOffset"] = var_7;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["earthQuakeScale"] = var_8;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["earthQuakeRadius"] = var_9;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["originOffset3d"] = var_10;
    level._id_13C0[var_12]._id_2D1A[var_13][var_14]._id_41B2["delaytime"] = var_11;
}

_id_13A2( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["function"] = var_0;
}

_id_13AF( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["functionNotify"] = var_0;
}

_id_139B( var_0 )
{
    var_1 = level._id_13C0.size - 1;
    var_2 = level._id_13C0[var_1]._id_2D1A.size - 1;
    var_3 = level._id_13C0[var_1]._id_2D1A[var_2].size - 1;
    level._id_13C0[var_1]._id_2D1A[var_2][var_3]._id_41B2["damage_threshold"] = var_0;
}

_id_1390( var_0, var_1 )
{
    var_1 = _func_006F( var_1 );
    var_2 = level._id_13C0.size - 1;

    if ( !_func_0012( level._id_13C0[var_2]._id_0969 ) )
        level._id_13C0[var_2]._id_0969 = [];

    var_3 = _func_00E3();
    var_3._id_0182 = var_1;
    var_3._id_0230 = var_0;
    level._id_13C0[var_2]._id_0969[level._id_13C0[var_2]._id_0969.size] = var_3;
}

_id_13AA( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    if ( _func_0012( var_3 ) )
        var_3 = _func_006F( var_3 );

    var_13 = level._id_13C0.size - 1;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1] = _func_00E3();
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["modelName"] = var_3;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["tagName"] = var_2;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["health"] = var_4;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["validAttackers"] = var_5;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["validDamageZone"] = var_6;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["validDamageCause"] = var_7;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["alsoDamageParent"] = var_8;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["physicsOnExplosion"] = var_9;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["grenadeImpactDeath"] = var_10;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["godModeAllowed"] = 0;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["splashRotation"] = var_11;
    level._id_13C0[var_13]._id_2D1A[var_0][var_1]._id_41B2["receiveDamageFromParent"] = var_12;
}

_id_2F7B()
{
    if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
        return;

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_0969 ) )
    {
        var_0 = level._id_13C0[self._id_13C3]._id_0969;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];
            _func_0074( var_1._id_0182 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    for ( var_3 = 0; var_3 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_3++ )
    {
        for ( var_4 = 0; var_4 < level._id_13C0[self._id_13C3]._id_2D1A[var_3].size; var_4++ )
        {
            if ( level._id_13C0[self._id_13C3]._id_2D1A[var_3].size <= var_4 )
                continue;

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["modelName"] ) )
                _func_0074( level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["modelName"] );

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["animation"] ) )
            {
                var_5 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["animation"];
                var_6 = var_5;

                for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
                {
                    var_7 = var_6[var_8];

                    if ( _func_0012( var_7["mpAnim"] ) )
                        _id_0362::_id_2ADC( "precacheMpAnim", var_7["mpAnim"] );
                }

                __asm_var_clear( 2 )
                __asm_var_clear( 0 )
            }

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["random_dynamic_attachment_1"] ) )
            {
                var_9 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["random_dynamic_attachment_1"];

                for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
                {
                    var_10 = var_9[var_11];

                    if ( _func_0012( var_10 ) && var_10 != "" )
                    {
                        _func_0074( var_10 );
                        _func_0074( var_10 + "_destroy" );
                    }
                }

                __asm_var_clear( 2 )
                __asm_var_clear( 0 )
                var_12 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["random_dynamic_attachment_2"];

                for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
                {
                    var_10 = var_12[var_13];

                    if ( _func_0012( var_10 ) && var_10 != "" )
                    {
                        _func_0074( var_10 );
                        _func_0074( var_10 + "_destroy" );
                    }
                }

                __asm_var_clear( 1 )
                __asm_var_clear( 0 )
            }
        }
    }
}

_id_062A()
{
    if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
        return;

    for ( var_0 = 0; var_0 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_0++ )
    {
        for ( var_1 = 0; var_1 < level._id_13C0[self._id_13C3]._id_2D1A[var_0].size; var_1++ )
        {
            if ( level._id_13C0[self._id_13C3]._id_2D1A[var_0].size <= var_1 )
                continue;

            var_2 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1];

            if ( _func_0012( var_2._id_41B2["fx_filename"] ) )
            {
                for ( var_3 = 0; var_3 < var_2._id_41B2["fx_filename"].size; var_3++ )
                {
                    var_4 = var_2._id_41B2["fx_filename"][var_3];
                    var_5 = var_2._id_41B2["fx_tag"][var_3];

                    if ( _func_0012( var_4 ) )
                    {
                        if ( _func_0012( var_2._id_41B2["fx"] ) && _func_0012( var_2._id_41B2["fx"][var_3] ) && var_2._id_41B2["fx"][var_3].size == var_4.size )
                            continue;

                        for ( var_6 = 0; var_6 < var_4.size; var_6++ )
                        {
                            var_7 = var_4[var_6];
                            var_8 = var_5[var_6];
                            level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["fx"][var_3][var_6] = _func_007D( var_7, var_8 );
                        }
                    }
                }
            }

            var_9 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["loopfx_filename"];
            var_10 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["loopfx_tag"];

            if ( _func_0012( var_9 ) )
            {
                if ( _func_0012( var_2._id_41B2["loopfx"] ) && var_2._id_41B2["loopfx"].size == var_9.size )
                    continue;

                for ( var_6 = 0; var_6 < var_9.size; var_6++ )
                {
                    var_11 = var_9[var_6];
                    var_12 = var_10[var_6];
                    level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["loopfx"][var_6] = _func_007D( var_11, var_12 );
                }
            }
        }
    }
}

_id_0DCC( var_0 )
{
    var_1 = self._id_13C4;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2 == var_0 )
            return 1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return 0;
}

_id_13BE()
{
    var_0 = 0;
    var_1 = self._id_0182;
    var_2 = undefined;
    var_3 = self._id_01A8;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    _id_13C1( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
    self endon( "stop_taking_damage" );

    for (;;)
    {
        var_0 = undefined;
        var_5 = undefined;
        var_4 = undefined;
        var_3 = undefined;
        var_7 = undefined;
        var_1 = undefined;
        var_2 = undefined;
        var_8 = undefined;
        var_9 = undefined;
        self waittill( "damage", var_0, var_5, var_4, var_3, var_7, var_1, var_2, var_8, var_9 );

        if ( !_func_0012( var_0 ) )
            continue;

        if ( _func_0012( var_5 ) && _func_0012( var_5._id_029D ) && var_5._id_029D == "soft_landing" && !var_5 _id_0DCC( self ) )
            continue;

        if ( _id_0362::_id_2447() )
            var_0 *= 0.5;
        else
            var_0 *= 1.0;

        if ( var_0 <= 0 )
            continue;

        if ( _id_0362::_id_2447() )
        {
            if ( _func_0012( var_5 ) && _func_00F1( var_5 ) )
                self._id_121C = var_5;
        }
        else if ( _func_0012( var_5 ) && _func_00F1( var_5 ) )
            self._id_121C = var_5;
        else if ( _func_0012( var_5 ) && _func_0012( var_5._id_1F37 ) && _func_00F1( var_5._id_1F37 ) )
            self._id_121C = var_5._id_1F37;

        var_7 = _id_1C97( var_7 );

        if ( _id_237B( var_5, var_7 ) )
        {
            if ( _id_0362::_id_2447() )
                var_0 *= 8.0;
            else
                var_0 *= 4.0;
        }

        if ( !_func_0012( var_1 ) || var_1 == "" )
            var_1 = self._id_0182;

        if ( _func_0012( var_2 ) && var_2 == "" )
        {
            if ( _func_0012( var_8 ) && var_8 != "" && var_8 != "tag_body" && var_8 != "body_animate_jnt" )
                var_2 = var_8;
            else
                var_2 = undefined;

            var_10 = level._id_13C0[self._id_13C3]._id_2D1A[0][0]._id_41B2["tagName"];

            if ( _func_0012( var_10 ) && _func_0012( var_8 ) && var_10 == var_8 )
                var_2 = undefined;
        }

        if ( var_7 == "splash" )
        {
            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[0][0]._id_41B2["splash_damage_scaler"] ) )
                var_0 *= level._id_13C0[self._id_13C3]._id_2D1A[0][0]._id_41B2["splash_damage_scaler"];
            else if ( _id_0362::_id_2447() )
                var_0 *= 9.0;
            else
                var_0 *= 13.0;

            _id_13B8( _func_0045( var_0 ), var_3, var_4, var_5, var_7 );
            continue;
        }

        thread _id_13C1( _func_0045( var_0 ), var_1, var_2, var_3, var_4, var_5, var_7 );
    }
}

_id_237B( var_0, var_1 )
{
    if ( var_1 != "bullet" )
        return 0;

    if ( !_func_0012( var_0 ) )
        return 0;

    var_2 = undefined;

    if ( _func_00F1( var_0 ) )
        var_2 = var_0 _meth_80F3();
    else if ( _func_0012( level._id_16A1 ) && level._id_16A1 )
    {
        if ( _func_0012( var_0._id_02C5 ) )
            var_2 = var_0._id_02C5;
    }

    if ( !_func_0012( var_2 ) )
        return 0;

    var_3 = _func_009A( var_2 );

    if ( _func_0012( var_3 ) && var_3 == "spread" )
        return 1;

    return 0;
}

_id_1D87( var_0, var_1 )
{
    var_2 = _func_00E3();
    var_2._id_41B2 = [];
    var_3 = -1;
    var_4 = -1;

    if ( _func_006F( var_0 ) == _func_006F( self._id_0182 ) && !_func_0012( var_1 ) )
    {
        var_0 = self._id_0182;
        var_1 = undefined;
        var_3 = 0;
        var_4 = 0;
    }

    for ( var_5 = 0; var_5 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_5++ )
    {
        var_4 = self._id_13B1[var_5]._id_41B2["currentState"];

        if ( level._id_13C0[self._id_13C3]._id_2D1A[var_5].size <= var_4 )
            continue;

        if ( !_func_0012( var_1 ) )
            continue;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_5][var_4]._id_41B2["tagName"] ) )
        {
            var_6 = level._id_13C0[self._id_13C3]._id_2D1A[var_5][var_4]._id_41B2["tagName"];

            if ( _func_006F( var_6 ) == _func_006F( var_1 ) )
            {
                var_3 = var_5;
                break;
            }
        }
    }

    var_2._id_41B2["stateIndex"] = var_4;
    var_2._id_41B2["partIndex"] = var_3;
    return var_2;
}

_id_13C1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !_func_0012( self._id_13B1 ) )
        return;

    if ( self._id_13B1.size == 0 )
        return;

    if ( level._id_187B )
        self endon( "destroyed" );

    var_8 = _id_1D87( var_1, var_2 );
    var_9 = var_8._id_41B2["stateIndex"];
    var_10 = var_8._id_41B2["partIndex"];

    if ( var_10 < 0 )
        return;

    var_11 = var_9;
    var_12 = 0;
    var_13 = 0;

    for (;;)
    {
        var_9 = self._id_13B1[var_10]._id_41B2["currentState"];

        if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9] ) )
            break;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][0]._id_41B2["alsoDamageParent"] ) )
        {
            if ( _id_1C97( var_6 ) != "splash" )
            {
                var_14 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][0]._id_41B2["alsoDamageParent"];
                var_15 = _func_0045( var_0 * var_14 );
                thread _id_2B43( var_15, var_5, var_4, var_3, var_6, "", "" );
            }
        }

        if ( _id_1C97( var_6 ) != "splash" )
        {
            var_16 = level._id_13C0[self._id_13C3]._id_2D1A;

            for ( var_20 = _func_00B7( var_16 ); _func_0012( var_20 ); var_20 = _func_00B8( var_16, var_20 ) )
            {
                var_17 = var_16[var_20];

                if ( !_func_0012( var_17[0]._id_41B2["receiveDamageFromParent"] ) )
                    continue;

                if ( !_func_0012( var_17[0]._id_41B2["tagName"] ) )
                    continue;

                var_14 = var_17[0]._id_41B2["receiveDamageFromParent"];
                var_18 = _func_0045( var_0 * var_14 );
                var_19 = var_17[0]._id_41B2["tagName"];
                thread _id_2B43( var_18, var_5, var_4, var_3, var_6, "", var_19 );
            }

            __asm_var_clear( 5 )
            __asm_var_clear( 0 )
        }

        if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2["health"] ) )
            break;

        if ( !_func_0012( self._id_13B1[var_10]._id_41B2["health"] ) )
            break;

        if ( var_12 )
            self._id_13B1[var_10]._id_41B2["health"] = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2["health"];

        var_12 = 0;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2["grenadeImpactDeath"] ) && var_6 == "impact" )
            var_0 = 100000000;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2["damage_threshold"] ) && level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2["damage_threshold"] > var_0 )
            var_0 = 0;

        var_21 = self._id_13B1[var_10]._id_41B2["health"];
        var_22 = _id_239F( var_10, var_9, var_5 );

        if ( var_22 )
        {
            var_23 = _id_2474( var_10, var_9, var_6 );

            if ( var_23 )
            {
                if ( _func_0012( var_5 ) )
                {
                    if ( _func_00F1( var_5 ) )
                        self._id_2E17 += var_0;
                    else if ( var_5 != self )
                        self._id_2AC9 += var_0;
                }

                if ( _func_0012( var_6 ) )
                {
                    if ( var_6 == "melee" || var_6 == "impact" )
                        var_0 = 100000;
                }

                self._id_13B1[var_10]._id_41B2["health"] -= var_0;
            }
        }

        if ( self._id_13B1[var_10]._id_41B2["health"] > 0 )
            return;

        if ( _func_0012( var_7 ) )
        {
            var_7._id_41B2["fxcost"] = _id_1BCB( var_10, self._id_13B1[var_10]._id_41B2["currentState"] );
            _id_062B( self, var_7, var_0 );

            if ( !_func_0012( self._id_4343 ) )
                self._id_4343 = 1;
            else
                self._id_4343++;

            self waittill( "queue_processed", var_24 );
            self._id_4343--;

            if ( self._id_4343 == 0 )
                self._id_4343 = undefined;

            if ( !var_24 )
            {
                self._id_13B1[var_10]._id_41B2["health"] = var_21;
                return;
            }
        }

        var_0 = _func_0045( _func_0047( self._id_13B1[var_10]._id_41B2["health"] ) );

        if ( var_0 < 0 )
            return;

        self._id_13B1[var_10]._id_41B2["currentState"]++;
        var_9 = self._id_13B1[var_10]._id_41B2["currentState"];
        var_25 = var_9 - 1;
        var_26 = undefined;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25] ) )
            var_26 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2;

        var_27 = undefined;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9] ) )
            var_27 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9]._id_41B2;

        if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25] ) )
            return;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode"] ) )
            self._id_1813 = 1;

        if ( _func_0012( self._id_272D ) && _func_0012( self._id_272D[_id_3E2D( var_10 )] ) )
        {
            for ( var_28 = 0; var_28 < self._id_272D[_id_3E2D( var_10 )].size; var_28++ )
            {
                self notify( self._id_272D[_id_3E2D( var_10 )][var_28] );

                if ( _id_0362::_id_2447() && self._id_292A )
                    self._id_2929 notify( self._id_272D[_id_3E2D( var_10 )][var_28] );
            }

            self._id_272D[_id_3E2D( var_10 )] = undefined;
        }

        if ( _func_0012( var_26["break_nearby_lights"] ) )
            _id_13A6( var_26["break_nearby_lights"] );

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_9] ) )
        {
            if ( var_10 == 0 )
            {
                var_29 = var_27["modelName"];

                if ( _func_0012( var_29 ) && var_29 != self._id_0182 )
                {
                    self _meth_802C( var_29 );

                    if ( _id_0362::_id_2447() && self._id_292A )
                        self._id_2929 _meth_802C( var_29 );

                    _id_13BA( var_27 );
                }
            }
            else
            {
                _id_20D2( var_2 );

                if ( _id_0362::_id_2447() && self._id_292A )
                    self._id_2929 _id_20D2( var_2 );

                var_2 = var_27["tagName"];

                if ( _func_0012( var_2 ) )
                {
                    _id_38D1( var_2 );

                    if ( _id_0362::_id_2447() && self._id_292A )
                        self._id_2929 _id_38D1( var_2 );
                }
            }
        }

        var_30 = _id_1B51();

        if ( _func_0012( self._id_1813 ) )
            _id_0F0F( var_30 );

        var_31 = _id_138F( var_26, var_30, var_6, var_10 );
        var_31 = _id_13A5( var_26, var_30, var_6, var_10, var_31 );
        var_31 = _id_13B7( var_26, var_30, var_6, var_31 );

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopfx"] ) )
        {
            var_32 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopfx_filename"].size;

            if ( var_32 > 0 )
                self notify( "FX_State_Change" + var_10 );

            for ( var_33 = 0; var_33 < var_32; var_33++ )
            {
                var_34 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopfx"][var_33];
                var_35 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopfx_tag"][var_33];
                var_36 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopfx_rate"][var_33];
                thread _id_2725( var_34, var_35, var_36, var_10 );
            }
        }

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopsound"] ) )
        {
            for ( var_28 = 0; var_28 < level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopsound"].size; var_28++ )
            {
                var_37 = _id_2480( "loopsoundCause", var_26, var_28, var_6 );

                if ( var_37 )
                {
                    var_38 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["loopsound"][var_28];
                    var_39 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["tagName"];
                    thread _id_2DCC( var_38, var_39 );

                    if ( !_func_0012( self._id_272D ) )
                        self._id_272D = [];

                    if ( !_func_0012( self._id_272D[_id_3E2D( var_10 )] ) )
                        self._id_272D[_id_3E2D( var_10 )] = [];

                    var_40 = self._id_272D[_id_3E2D( var_10 )].size;
                    self._id_272D[_id_3E2D( var_10 )][var_40] = "stop sound" + var_38;
                }
            }
        }

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["triggerCarAlarm"] ) )
            thread _id_148F();

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["break_nearby_lights"] ) )
            thread _id_0CCE();

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["healthdrain_amount"] ) )
        {
            self notify( "Health_Drain_State_Change" + var_10 );
            var_41 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["healthdrain_amount"];
            var_42 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["healthdrain_interval"];
            var_43 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["modelName"];
            var_44 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["tagName"];
            var_45 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["badplace_radius"];
            var_46 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["badplace_team"];

            if ( var_41 > 0 )
                thread _id_2003( var_41, var_42, var_10, var_43, var_44, var_45, var_46 );
        }

        var_47 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["dot"];

        if ( _func_0012( var_47 ) )
        {
            var_48 = var_47;

            for ( var_61 = _func_00B7( var_48 ); _func_0012( var_61 ); var_61 = _func_00B8( var_48, var_61 ) )
            {
                var_49 = var_48[var_61];
                var_50 = var_49._id_21DD;

                if ( var_49._id_029D == "predefined" && _func_0012( var_50 ) )
                {
                    var_51 = [];
                    var_52 = level._id_13C0[self._id_13C3]._id_139E[var_50];

                    for ( var_60 = _func_00B7( var_52 ); _func_0012( var_60 ); var_60 = _func_00B8( var_52, var_60 ) )
                    {
                        var_53 = var_52[var_60];
                        var_54 = var_53["classname"];
                        var_55 = undefined;

                        switch ( var_54 )
                        {
                            case "trigger_radius":
                                var_56 = var_53["origin"];
                                var_57 = var_53["spawnflags"];
                                var_58 = var_53["radius"];
                                var_59 = var_53["height"];
                                var_55 = _id_10F5( self._id_01A8 + var_56, var_57, var_58, var_59 );
                                var_55._id_3DF0 = var_49._id_3DF0;
                                var_51[var_51.size] = var_55;
                                break;
                            default:
                        }
                    }

                    __asm_var_clear( 4 )
                    __asm_var_clear( 0 )
                    level thread _id_3B72( var_51 );
                    continue;
                }

                if ( _func_0012( var_49 ) )
                {
                    if ( _func_0012( var_49._id_0230 ) )
                        var_49 _id_36AE( self _meth_806E( var_49._id_0230 ) );

                    level thread _id_3B72( [ var_49 ] );
                }
            }

            __asm_var_clear( 3 )
            __asm_var_clear( 0 )
            var_47 = undefined;
        }

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode"] ) )
        {
            var_13 = 1;
            var_62 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode_force_min"];
            var_63 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode_force_max"];
            var_64 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode_range"];
            var_65 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode_mindamage"];
            var_66 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["explode_maxdamage"];
            var_67 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["continueDamage"];
            var_68 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["originOffset"];
            var_69 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["earthQuakeScale"];
            var_70 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["earthQuakeRadius"];
            var_71 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["originOffset3d"];
            var_72 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["delaytime"];

            if ( _func_0012( var_5 ) && var_5 != self )
            {
                self._id_0989 = var_5;

                if ( self._id_0063 == "script_vehicle" )
                    self._id_1208 = var_6;
            }

            thread _id_00BC( var_10, var_62, var_63, var_64, var_65, var_66, var_67, var_68, var_69, var_70, var_5, var_71, var_72 );
        }

        var_73 = undefined;

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["physics"] ) )
        {
            for ( var_28 = 0; var_28 < level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["physics"].size; var_28++ )
            {
                var_73 = undefined;
                var_74 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["physics_tagName"][var_28];
                var_75 = level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["physics_velocity"][var_28];
                var_76 = undefined;

                if ( _func_0012( var_75 ) )
                {
                    var_77 = undefined;

                    if ( _func_0012( var_74 ) )
                        var_77 = self _meth_806F( var_74 );
                    else if ( _func_0012( var_2 ) )
                        var_77 = self _meth_806F( var_2 );

                    var_73 = undefined;

                    if ( _func_0012( var_74 ) )
                        var_73 = self _meth_806E( var_74 );
                    else if ( _func_0012( var_2 ) )
                        var_73 = self _meth_806E( var_2 );

                    var_78 = var_75[0] - 5 + _func_003C( 10 );
                    var_79 = var_75[1] - 5 + _func_003C( 10 );
                    var_80 = var_75[2] - 5 + _func_003C( 10 );
                    var_81 = _func_0066( var_77 ) * var_78 * _func_003E( 80, 110 );
                    var_82 = _func_0065( var_77 ) * var_79 * _func_003E( 80, 110 );
                    var_83 = _func_0064( var_77 ) * var_80 * _func_003E( 80, 110 );
                    var_76 = var_81 + var_82 + var_83;
                }
                else
                {
                    var_76 = var_3;
                    var_84 = ( 0, 0, 0 );

                    if ( _func_0012( var_5 ) )
                    {
                        var_84 = var_5._id_01A8;
                        var_76 = _func_005F( var_3 - var_84 );
                        var_76 *= 200;
                    }
                }

                if ( _func_0012( var_74 ) )
                {
                    var_85 = undefined;

                    for ( var_86 = 0; var_86 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_86++ )
                    {
                        if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_86][0]._id_41B2["tagName"] ) )
                            continue;

                        if ( level._id_13C0[self._id_13C3]._id_2D1A[var_86][0]._id_41B2["tagName"] != var_74 )
                            continue;

                        var_85 = var_86;
                        break;
                    }

                    if ( _func_0012( var_73 ) )
                        thread _id_2D84( var_85, 0, var_73, var_76 );
                    else
                        thread _id_2D84( var_85, 0, var_3, var_76 );

                    continue;
                }

                if ( _func_0012( var_73 ) )
                    thread _id_2D84( var_10, var_25, var_73, var_76 );
                else
                    thread _id_2D84( var_10, var_25, var_3, var_76 );

                return;
            }
        }

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2 ) && _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["functionNotify"] ) )
            self notify( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["functionNotify"] );

        if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["function"] ) )
            self thread [[ level._id_13C0[self._id_13C3]._id_2D1A[var_10][var_25]._id_41B2["function"] ]]();

        var_12 = 1;
    }
}

_id_13BA( var_0 )
{
    var_1 = var_0["splashRotation"];
    var_2 = var_0["rotateTo"];

    if ( !_func_0012( var_2 ) )
        return;

    if ( !_func_0012( var_1 ) )
        return;

    if ( !var_1 )
        return;

    self._id_002F = ( self._id_002F[0], var_2[1], self._id_002F[2] );
}

_id_1205( var_0 )
{
    var_1 = _func_0070( var_0, " " );
    var_2 = _func_0070( "splash melee bullet splash impact unknown", " " );
    var_3 = "";
    var_4 = var_1;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];
        var_2 = _id_0362::_id_08F4( var_2, var_5 );
    }

    __asm_var_clear( 2 )
    var_7 = var_2;

    for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
    {
        var_8 = var_7[var_9];
        var_3 += ( var_8 + " " );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_3;
}

_id_13B8( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_0 <= 0 )
        return;

    if ( _func_0012( self._id_17FF ) )
        return;

    if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
        return;

    var_5 = _id_1C3F( var_2 );

    if ( var_5.size <= 0 )
        return;

    var_5 = _id_36AA( var_5, var_1 );
    var_6 = _id_1D2F( var_5 );
    var_7 = var_5;

    for ( var_11 = _func_00B7( var_7 ); _func_0012( var_11 ); var_11 = _func_00B8( var_7, var_11 ) )
    {
        var_8 = var_7[var_11];
        var_9 = var_8._id_41B2["distance"] * 1.4;
        var_10 = var_0 - ( var_9 - var_6 );

        if ( var_10 <= 0 )
            continue;

        if ( _func_0012( self._id_17FF ) )
            continue;

        thread _id_13C1( var_10, var_8._id_41B2["modelName"], var_8._id_41B2["tagName"], var_1, var_2, var_3, var_4, var_8 );
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
}

_id_1C3F( var_0 )
{
    var_1 = [];

    if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
        return var_1;

    for ( var_2 = 0; var_2 < level._id_13C0[self._id_13C3]._id_2D1A.size; var_2++ )
    {
        var_3 = var_2;
        var_4 = self._id_13B1[var_3]._id_41B2["currentState"];

        for ( var_5 = 0; var_5 < level._id_13C0[self._id_13C3]._id_2D1A[var_3].size; var_5++ )
        {
            var_6 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_5]._id_41B2["splashRotation"];

            if ( _func_0012( var_6 ) && var_6 )
            {
                var_7 = _func_0060( var_0 );
                var_8 = var_7[1] - 90;
                level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_5]._id_41B2["rotateTo"] = ( 0, var_8, 0 );
            }
        }

        if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4] ) )
            continue;

        var_9 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["tagName"];

        if ( !_func_0012( var_9 ) )
            var_9 = "";

        if ( var_9 == "" )
            continue;

        var_10 = level._id_13C0[self._id_13C3]._id_2D1A[var_3][var_4]._id_41B2["modelName"];

        if ( !_func_0012( var_10 ) )
            var_10 = "";

        var_11 = var_1.size;
        var_1[var_11] = _func_00E3();
        var_1[var_11]._id_41B2["modelName"] = var_10;
        var_1[var_11]._id_41B2["tagName"] = var_9;
    }

    return var_1;
}

_id_36AA( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = _func_0055( var_1, self _meth_806E( var_0[var_2]._id_41B2["tagName"] ) );
        var_0[var_2]._id_41B2["distance"] = var_3;
    }

    return var_0;
}

_id_1D2F( var_0 )
{
    var_1 = undefined;
    var_2 = var_0;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        var_4 = var_3._id_41B2["distance"];

        if ( !_func_0012( var_1 ) )
            var_1 = var_4;

        if ( var_4 < var_1 )
            var_1 = var_4;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_2480( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_4 ) )
        var_5 = var_1[var_0][var_4][var_2];
    else
        var_5 = var_1[var_0][var_2];

    if ( !_func_0012( var_5 ) )
        return 1;

    if ( var_5 == var_3 )
        return 1;

    return 0;
}

_id_239F( var_0, var_1, var_2 )
{
    if ( _func_0012( self._id_19E7 ) )
        return 1;

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["explode"] ) )
    {
        if ( _func_0012( self._id_1534 ) )
            return 0;
    }

    if ( !_func_0012( var_2 ) )
        return 1;

    if ( var_2 == self )
        return 1;

    var_3 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["validAttackers"];

    if ( !_func_0012( var_3 ) )
        return 1;

    if ( var_3 == "no_player" )
    {
        if ( !_func_00F1( var_2 ) )
            return 1;

        if ( !_func_0012( var_2._id_1216 ) )
            return 1;

        if ( var_2._id_1216 == 0 )
            return 1;
    }
    else if ( var_3 == "player_only" )
    {
        if ( _func_00F1( var_2 ) )
            return 1;

        if ( _func_0012( var_2._id_1216 ) && var_2._id_1216 )
            return 1;
    }
    else if ( var_3 == "no_ai" && _func_0012( level._id_238C ) )
    {
        if ( ![[ level._id_238C ]]( var_2 ) )
            return 1;
    }
    else if ( var_3 == "ai_only" && _func_0012( level._id_238C ) )
    {
        if ( [[ level._id_238C ]]( var_2 ) )
            return 1;
    }
    else
    {

    }

    return 0;
}

_id_2474( var_0, var_1, var_2 )
{
    if ( !_func_0012( var_2 ) )
        return 1;

    var_3 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["godModeAllowed"];

    if ( var_3 && ( _func_0012( self._id_1EE7 ) && self._id_1EE7 || _func_0012( self._id_33C4 ) && self._id_33C4 && var_2 == "bullet" ) )
        return 0;

    var_4 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["validDamageCause"];

    if ( !_func_0012( var_4 ) )
        return 1;

    if ( var_4 == "splash" && var_2 != "splash" )
        return 0;

    if ( var_4 == "no_splash" && var_2 == "splash" )
        return 0;

    if ( var_4 == "no_melee" && var_2 == "melee" || var_2 == "impact" )
        return 0;

    return 1;
}

_id_1C97( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return "unknown";

    var_0 = _func_006F( var_0 );

    switch ( var_0 )
    {
        case "mod_crush":
        case "mod_melee":
        case "melee":
            return "melee";
        case "mod_rifle_bullet":
        case "mod_pistol_bullet":
        case "bullet":
            return "bullet";
        case "mod_explosive":
        case "mod_projectile_splash":
        case "mod_projectile":
        case "mod_grenade_splash":
        case "mod_grenade":
        case "splash":
            return "splash";
        case "mod_impact":
            return "impact";
        case "unknown":
            return "unknown";
        default:
            return "unknown";
    }
}

_id_1204( var_0, var_1, var_2 )
{
    self notify( "stop_damage_mirror" );
    self endon( "stop_damage_mirror" );
    var_0 endon( "stop_taking_damage" );
    self _meth_8177( 1 );

    for (;;)
    {
        self waittill( "damage", var_3, var_4, var_5, var_6, var_7 );
        var_0 notify( "damage", var_3, var_4, var_5, var_6, var_7, var_1, var_2 );
        var_3 = undefined;
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
    }
}

_id_0628()
{
    self._id_2E17 = 0;
    self._id_2AC9 = 0;
    self._id_0E1B = 1;
}

_id_2725( var_0, var_1, var_2, var_3 )
{
    self endon( "FX_State_Change" + var_3 );
    self endon( "delete_destructible" );
    level endon( "putout_fires" );

    while ( _func_0012( self ) )
    {
        var_4 = _id_1B51();
        _func_007F( var_0, var_4, var_1 );
        wait( var_2 );
    }
}

_id_2003( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "Health_Drain_State_Change" + var_2 );
    level endon( "putout_fires" );
    self endon( "destroyed" );

    if ( _func_0012( var_5 ) && _func_0012( level._id_1391 ) )
        var_5 *= level._id_1391;

    if ( _func_0012( var_0 ) && _func_0012( level._id_13A8 ) )
        var_0 *= level._id_13A8;

    wait( var_1 );
    self._id_2007 = 1;
    var_7 = undefined;

    if ( _func_0012( level._id_142C ) && level._id_142C )
        var_5 = undefined;

    if ( _func_0012( var_5 ) && _func_0012( level._id_0A39 ) )
    {
        var_7 = "" + _func_0020();

        if ( !_func_0012( self._id_144E ) )
        {
            if ( _func_0012( self._id_34CE ) )
                var_5 = self._id_34CE;

            if ( _id_0362::_id_2447() && _func_0012( var_6 ) )
            {
                if ( var_6 == "both" )
                    call [[ level._id_0A39 ]]( var_7, 0, self._id_01A8, var_5, 128, "allies", "bad_guys" );
                else
                    call [[ level._id_0A39 ]]( var_7, 0, self._id_01A8, var_5, 128, var_6 );

                thread _id_0A3B( var_7 );
            }
            else
            {
                call [[ level._id_0A39 ]]( var_7, 0, self._id_01A8, var_5, 128 );
                thread _id_0A3B( var_7 );
            }
        }
    }

    while ( _func_0012( self ) && self._id_13B1[var_2]._id_41B2["health"] > 0 )
    {
        self notify( "damage", var_0, self, ( 0, 0, 0 ), ( 0, 0, 0 ), "MOD_UNKNOWN", var_3, var_4 );
        wait( var_1 );
    }

    self notify( "remove_badplace" );
}

_id_0A3B( var_0 )
{
    _id_0362::_id_435E( "destroyed", "remove_badplace" );
    call [[ level._id_0A3A ]]( var_0 );
}

_id_2D84( var_0, var_1, var_2, var_3 )
{
    var_4 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["modelName"];
    var_5 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2["tagName"];
    _id_20D2( var_5 );

    if ( level._id_13C5.size >= level._id_13C6 )
        _id_2D85( level._id_13C5[0] );

    var_6 = _func_002D( "script_model", self _meth_806E( var_5 ) );
    var_6._id_002F = self _meth_806F( var_5 );
    var_6 _meth_802C( var_4 );
    level._id_13C5[level._id_13C5.size] = var_6;
    var_6 _meth_8179( var_2, var_3 );
}

_id_2D85( var_0 )
{
    var_1 = [];

    for ( var_2 = 0; var_2 < level._id_13C5.size; var_2++ )
    {
        if ( level._id_13C5[var_2] == var_0 )
            continue;

        var_1[var_1.size] = level._id_13C5[var_2];
    }

    level._id_13C5 = var_1;

    if ( _func_0012( var_0 ) )
        var_0 _meth_802B();
}

_id_00BC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    if ( _func_0012( var_3 ) && _func_0012( level._id_13A0 ) )
        var_3 *= level._id_13A0;

    if ( !_func_0012( var_7 ) )
        var_7 = 80;

    if ( !_func_0012( var_11 ) )
        var_11 = ( 0, 0, 0 );

    if ( !_func_0012( var_6 ) || _func_0012( var_6 ) && !var_6 )
    {
        if ( _func_0012( self._id_17FF ) )
            return;

        self._id_17FF = 1;
    }

    if ( !_func_0012( var_12 ) )
        var_12 = 0;

    self notify( "exploded", var_10 );
    level notify( "destructible_exploded", self, var_10 );

    if ( self._id_0063 == "script_vehicle" )
        self notify( "death", var_10, self._id_1208 );

    if ( _id_0362::_id_2447() )
        thread _id_146F();

    if ( !level._id_187B )
        wait 0.05;

    if ( !_func_0012( self ) )
        return;

    var_13 = self._id_13B1[var_0]._id_41B2["currentState"];
    var_14 = undefined;

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_13] ) )
        var_14 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_13]._id_41B2["tagName"];

    if ( _func_0012( var_14 ) )
        var_15 = self _meth_806E( var_14 );
    else
        var_15 = self._id_01A8;

    self notify( "damage", var_5, self, ( 0, 0, 0 ), var_15, "MOD_EXPLOSIVE", "", "" );
    self notify( "stop_car_alarm" );
    waittillframeend;

    if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A ) )
    {
        for ( var_16 = level._id_13C0[self._id_13C3]._id_2D1A.size - 1; var_16 >= 0; var_16-- )
        {
            if ( var_16 == var_0 )
                continue;

            var_17 = self._id_13B1[var_16]._id_41B2["currentState"];

            if ( var_17 >= level._id_13C0[self._id_13C3]._id_2D1A[var_16].size )
                var_17 = level._id_13C0[self._id_13C3]._id_2D1A[var_16].size - 1;

            var_18 = level._id_13C0[self._id_13C3]._id_2D1A[var_16][var_17]._id_41B2["modelName"];
            var_14 = level._id_13C0[self._id_13C3]._id_2D1A[var_16][var_17]._id_41B2["tagName"];

            if ( !_func_0012( var_18 ) )
                continue;

            if ( !_func_0012( var_14 ) )
                continue;

            if ( _func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_16][0]._id_41B2["physicsOnExplosion"] ) )
            {
                if ( level._id_13C0[self._id_13C3]._id_2D1A[var_16][0]._id_41B2["physicsOnExplosion"] > 0 )
                {
                    var_19 = level._id_13C0[self._id_13C3]._id_2D1A[var_16][0]._id_41B2["physicsOnExplosion"];
                    var_20 = self _meth_806E( var_14 );
                    var_21 = _func_005F( var_20 - var_15 );
                    var_21 *= ( _func_003E( var_1, var_2 ) * var_19 );
                    thread _id_2D84( var_16, var_17, var_20, var_21 );
                    continue;
                }
            }
        }
    }

    var_22 = !_func_0012( var_6 ) || _func_0012( var_6 ) && !var_6;

    if ( var_22 )
        self notify( "stop_taking_damage" );

    if ( !level._id_187B )
        wait 0.05;

    if ( !_func_0012( self ) )
        return;

    var_23 = var_15 + ( 0, 0, var_7 ) + var_11;
    var_24 = _func_006E( level._id_13C0[self._id_13C3]._id_41B2["type"], 0, 7 ) == "vehicle";

    if ( var_24 )
    {
        anim._id_258D = _func_0020();
        anim._id_258A = var_23;
        anim._id_258B = var_15;
        anim._id_258C = var_3;
    }

    level thread _id_35F9( 1 );

    if ( var_12 > 0 )
        wait( var_12 );

    if ( _func_0012( level._id_13B3 ) )
        thread [[ level._id_13B3 ]]();

    if ( _id_0362::_id_2447() )
    {
        if ( level._id_1ACC == 0 && !_id_2EAC() )
            self _meth_8081( var_23, var_3, var_5, var_4, self, "MOD_RIFLE_BULLET" );
        else
            self _meth_8081( var_23, var_3, var_5, var_4, self );

        if ( _func_0012( self._id_121C ) && var_24 )
        {
            self._id_121C notify( "destroyed_car" );
            level notify( "player_destroyed_car", self._id_121C, var_23 );
        }
    }
    else
    {
        var_25 = "destructible_toy";

        if ( var_24 )
            var_25 = "destructible_car";

        if ( !_func_0012( self._id_121C ) )
            self _meth_8081( var_23, var_3, var_5, var_4, self, "MOD_EXPLOSIVE", var_25 );
        else
        {
            self _meth_8081( var_23, var_3, var_5, var_4, self._id_121C, "MOD_EXPLOSIVE", var_25 );

            if ( var_24 )
            {
                self._id_121C notify( "destroyed_car" );
                level notify( "player_destroyed_car", self._id_121C, var_23 );
            }
        }
    }

    if ( _func_0012( var_8 ) && _func_0012( var_9 ) )
        _func_008F( var_8, 2.0, var_23, var_9 );

    level thread _id_35F9( 0, 0.05 );
    var_26 = 0.01;
    var_27 = var_3 * var_26;
    var_3 *= 0.99;
    _func_0086( var_23, var_3, 0, var_27 );

    if ( var_22 )
    {
        self _meth_8177( 0 );
        thread _id_0F0E();
    }

    self notify( "destroyed" );
}

_id_0F0E()
{
    wait 0.05;

    while ( _func_0012( self ) && _func_0012( self._id_4343 ) )
    {
        self waittill( "queue_processed" );
        wait 0.05;
    }

    if ( !_func_0012( self ) )
        return;

    self._id_0899 = undefined;
    self._id_0989 = undefined;
    self._id_0E1B = undefined;
    self._id_0E1C = undefined;
    self._id_121C = undefined;
    self._id_13B1 = undefined;
    self._id_13C0 = undefined;
    self._id_13C3 = undefined;
    self._id_2007 = undefined;
    self._id_2AC9 = undefined;
    self._id_2E17 = undefined;

    if ( !_func_0012( level._id_1397 ) )
        return;

    self._id_34A8 = undefined;
    self._id_1813 = undefined;
    self._id_272D = undefined;
    self._id_0E19 = undefined;
}

_id_35F9( var_0, var_1 )
{
    level notify( "set_disable_friendlyfire_value_delayed" );
    level endon( "set_disable_friendlyfire_value_delayed" );

    if ( _func_0012( var_1 ) )
        wait( var_1 );

    level._id_1A40 = var_0;
}

_id_0FEB()
{
    var_0 = _id_1C12();

    if ( !_func_0012( var_0 ) )
        return;

    var_0 call [[ level._id_0FE9 ]]();
    var_0._id_01A8 -= ( 0, 0, 10000 );
}

_id_146F()
{
    var_0 = _id_1C12();

    if ( !_func_0012( var_0 ) )
        return;

    var_0._id_01A8 += ( 0, 0, 10000 );
    var_0 call [[ level._id_146E ]]();
    var_0._id_01A8 -= ( 0, 0, 10000 );
}

_id_1C12()
{
    if ( !_func_0012( self._id_0275 ) )
        return undefined;

    var_0 = _func_00E0( self._id_0275, "targetname" );
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_00E6( var_2 ) )
            continue;

        if ( _func_0012( var_2._id_33EB ) )
            continue;

        if ( var_2._id_0063 == "light" )
            continue;

        if ( !var_2._id_0213 & 1 )
            continue;

        return var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_20D2( var_0 )
{
    self _meth_800A( var_0 );
}

_id_38D1( var_0 )
{
    self _meth_800D( var_0 );
}

_id_1432()
{
    self._id_1534 = 1;
}

_id_19D2()
{
    self._id_1534 = undefined;
    self._id_19E7 = 1;
    self notify( "damage", 100000, self, self._id_01A8, self._id_01A8, "MOD_EXPLOSIVE", "", "" );
}

_id_1B51()
{
    if ( !_id_0362::_id_2447() )
        return self;

    if ( self._id_292A )
        var_0 = self._id_2929;
    else
        var_0 = self;

    return var_0;
}

_id_2DCC( var_0, var_1 )
{
    var_2 = _id_1B51();
    var_3 = _func_002D( "script_origin", ( 0, 0, 0 ) );

    if ( _func_0012( var_1 ) )
        var_3._id_01A8 = var_2 _meth_806E( var_1 );
    else
        var_3._id_01A8 = var_2._id_01A8;

    var_3 _meth_82DE( var_0 );
    var_2 thread _id_19DA( var_0 );
    var_2 waittill( "stop sound" + var_0 );

    if ( !_func_0012( var_3 ) )
        return;

    var_3 _meth_8026( var_0 );
    var_3 _meth_802B();
}

_id_19DA( var_0 )
{
    self endon( "stop sound" + var_0 );
    level waittill( "putout_fires" );
    self notify( "stop sound" + var_0 );
}

_id_2B43( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( _func_0012( level._id_2B43 ) )
        return;

    level._id_2B43 = 1;
    waittillframeend;

    if ( _func_0012( self._id_17FF ) )
    {
        level._id_2B43 = undefined;
        return;
    }

    if ( _id_0362::_id_2447() )
        var_0 /= 0.5;
    else
        var_0 /= 1.0;

    self notify( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
    level._id_2B43 = undefined;
}

_id_2DD3( var_0, var_1 )
{
    if ( _func_0012( var_1 ) )
    {
        var_2 = _func_002D( "script_origin", self _meth_806E( var_1 ) );
        var_2 _meth_82E8();
        var_2 _meth_800F( self, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    }
    else
    {
        var_2 = _func_002D( "script_origin", ( 0, 0, 0 ) );
        var_2 _meth_82E8();
        var_2._id_01A8 = self._id_01A8;
        var_2._id_002F = self._id_002F;
        var_2 _meth_800F( self );
    }

    var_2 _meth_82D3( var_0 );
    wait 5.0;

    if ( _func_0012( var_2 ) )
        var_2 _meth_802B();
}

_id_3E2D( var_0 )
{
    return "" + var_0;
}

_id_148F()
{
    if ( _func_0012( self._id_0E1C ) )
        return;

    self._id_0E1C = 1;

    if ( !_id_388F() )
        return;

    self._id_0E19 = _func_002D( "script_model", self._id_01A8 );
    self._id_0E19 _meth_82E8();
    self._id_0E19 _meth_82DE( "car_alarm" );
    level._id_11AE++;
    thread _id_0E1A();
    self waittill( "stop_car_alarm" );
    level._id_2589 = _func_0020();
    level._id_11AE--;
    self._id_0E19 _meth_8026( "car_alarm" );
    self._id_0E19 _meth_802B();
}

_id_0E1A()
{
    self endon( "stop_car_alarm" );
    wait 25;

    if ( !_func_0012( self ) )
        return;

    thread _id_2DD3( "car_alarm_off" );
    self notify( "stop_car_alarm" );
}

_id_388F()
{
    if ( level._id_11AE >= 2 )
        return 0;

    var_0 = undefined;

    if ( !_func_0012( level._id_2589 ) )
    {
        if ( _id_0362::_id_0F7C() )
            return 1;

        var_0 = _func_0020() - level._id_0FD7;
    }
    else
        var_0 = _func_0020() - level._id_2589;

    if ( level._id_11AE == 0 && var_0 >= 120 )
        return 1;

    if ( _func_003B( 100 ) <= 33 )
        return 1;

    return 0;
}

_id_1498( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( _id_0362::_id_2447() )
    {
        self _meth_8000( var_1, var_0, 0 );

        if ( _func_0012( var_2 ) && var_2 != "" )
            self _meth_8000( var_2, var_0, 0 );
    }
    else
    {
        var_4[0] = _func_002D( "script_model", self _meth_806E( var_0 ) );
        var_4[0]._id_002F = self _meth_806F( var_0 );
        var_4[0] _meth_802C( var_1 );
        var_4[0] _meth_800F( self, var_0 );

        if ( _func_0012( var_2 ) && var_2 != "" )
        {
            var_4[1] = _func_002D( "script_model", self _meth_806E( var_0 ) );
            var_4[1]._id_002F = self _meth_806F( var_0 );
            var_4[1] _meth_802C( var_2 );
            var_4[1] _meth_800F( self, var_0 );
        }
    }

    if ( _func_0012( var_3 ) )
    {
        var_5 = self _meth_806E( var_0 );
        var_6 = _id_1B25( var_5, var_3 );

        if ( _func_0012( var_6 ) )
            var_6 _meth_802B();
    }

    self waittill( "exploded" );

    if ( _id_0362::_id_2447() )
    {
        self _meth_8002( var_1, var_0 );
        self _meth_8000( var_1 + "_destroy", var_0, 0 );

        if ( _func_0012( var_2 ) && var_2 != "" )
        {
            self _meth_8002( var_2, var_0 );
            self _meth_8000( var_2 + "_destroy", var_0, 0 );
        }
    }
    else
    {
        var_4[0] _meth_802C( var_1 + "_destroy" );

        if ( _func_0012( var_2 ) && var_2 != "" )
            var_4[1] _meth_802C( var_2 + "_destroy" );
    }
}

_id_1B25( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = _func_00E0( var_1, "targetname" );
    var_5 = var_4;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];
        var_7 = _func_0057( var_0, var_6._id_01A8 );

        if ( !_func_0012( var_2 ) || var_7 < var_2 )
        {
            var_2 = var_7;
            var_3 = var_6;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_3;
}

_id_2EAC()
{
    var_0 = undefined;

    if ( !_func_0012( self._id_0275 ) )
        return 0;

    var_1 = _func_00E0( self._id_0275, "targetname" );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_33EB ) && var_3._id_33EB == "post" )
        {
            var_0 = var_3;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_0 ) )
        return 0;

    var_5 = _id_1BD4( var_0 );

    if ( _func_0012( var_5 ) )
        return 1;

    return 0;
}

_id_1BD4( var_0 )
{
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( !_func_00E5( var_2 ) )
            continue;

        if ( var_0 _meth_8024( var_2 ) )
            return var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return undefined;
}

_id_237C()
{
    return _func_001C( "specialops" ) == "1";
}

_id_13A7()
{
    var_0 = _func_00E0( self._id_0275, "targetname" );
    var_1 = [];
    var_1["pre"] = ::_id_0F8B;
    var_1["post"] = ::_id_0F8A;
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !_func_0012( var_3._id_33EB ) )
            continue;

        self thread [[ var_1[var_3._id_33EB] ]]( var_3 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_0F8B( var_0 )
{
    waittillframeend;

    if ( _id_0362::_id_2447() && var_0._id_0213 & 1 )
        var_0 call [[ level._id_146E ]]();

    self waittill( "exploded" );

    if ( _id_0362::_id_2447() && var_0._id_0213 & 1 )
        var_0 call [[ level._id_0FE9 ]]();

    var_0 _meth_802B();
}

_id_0F8A( var_0 )
{
    var_0 _meth_8176();

    if ( _id_0362::_id_2447() && var_0._id_0213 & 1 )
        var_0 call [[ level._id_0FE9 ]]();

    self waittill( "exploded" );
    waittillframeend;

    if ( _id_0362::_id_2447() )
    {
        if ( var_0._id_0213 & 1 )
            var_0 call [[ level._id_146E ]]();

        if ( _id_237C() )
        {
            var_1 = _id_1BD4( var_0 );

            if ( _func_0012( var_1 ) )
                self thread [[ level._id_1A59 ]]( var_1 );
        }
        else
        {

        }
    }

    var_0 _meth_8175();
}

_id_1284( var_0 )
{

}

_id_13A6( var_0 )
{
    var_1 = _func_00E0( "light_destructible", "targetname" );

    if ( _id_0362::_id_2447() )
    {
        var_2 = _func_00E0( "light_destructible", "script_noteworthy" );
        var_1 = _id_0362::_id_08E1( var_1, var_2 );
    }

    if ( !var_1.size )
        return;

    var_3 = var_0 * var_0;
    var_4 = undefined;
    var_5 = var_1;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];
        var_7 = _func_0057( self._id_01A8, var_6._id_01A8 );

        if ( var_7 < var_3 )
        {
            var_4 = var_6;
            var_3 = var_7;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_4 ) )
        return;

    self._id_0CD0 = var_4;
}

_id_0CCE( var_0 )
{
    if ( !_func_0012( self._id_0CD0 ) )
        return;

    self._id_0CD0 _meth_808B( 0 );
}

_id_1289( var_0, var_1, var_2, var_3 )
{
    var_4 = 16;
    var_5 = 360 / var_4;
    var_6 = [];

    for ( var_7 = 0; var_7 < var_4; var_7++ )
    {
        var_8 = var_5 * var_7;
        var_9 = _func_0040( var_8 ) * var_1;
        var_10 = _func_003F( var_8 ) * var_1;
        var_11 = var_0[0] + var_9;
        var_12 = var_0[1] + var_10;
        var_13 = var_0[2];
        var_6[var_6.size] = ( var_11, var_12, var_13 );
    }

    thread _id_126A( var_6, 5.0, ( 1, 0, 0 ), var_0 );
    var_6 = [];

    for ( var_7 = 0; var_7 < var_4; var_7++ )
    {
        var_8 = var_5 * var_7;
        var_9 = _func_0040( var_8 ) * var_1;
        var_10 = _func_003F( var_8 ) * var_1;
        var_11 = var_0[0];
        var_12 = var_0[1] + var_9;
        var_13 = var_0[2] + var_10;
        var_6[var_6.size] = ( var_11, var_12, var_13 );
    }

    thread _id_126A( var_6, 5.0, ( 1, 0, 0 ), var_0 );
    var_6 = [];

    for ( var_7 = 0; var_7 < var_4; var_7++ )
    {
        var_8 = var_5 * var_7;
        var_9 = _func_0040( var_8 ) * var_1;
        var_10 = _func_003F( var_8 ) * var_1;
        var_11 = var_0[0] + var_10;
        var_12 = var_0[1];
        var_13 = var_0[2] + var_9;
        var_6[var_6.size] = ( var_11, var_12, var_13 );
    }

    thread _id_126A( var_6, 5.0, ( 1, 0, 0 ), var_0 );
}

_id_126A( var_0, var_1, var_2, var_3 )
{
    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = var_0[var_4];

        if ( var_4 + 1 >= var_0.size )
            var_6 = var_0[0];
        else
            var_6 = var_0[var_4 + 1];

        thread _id_127E( var_5, var_6, var_1, var_2 );
        thread _id_127E( var_3, var_5, var_1, var_2 );
    }
}

_id_127E( var_0, var_1, var_2, var_3 )
{
    if ( !_func_0012( var_3 ) )
        var_3 = ( 1, 1, 1 );

    for ( var_4 = 0; var_4 < var_2 * 20; var_4++ )
        wait 0.05;
}

_id_3AC4( var_0 )
{
    var_0 endon( "death" );
    level waittill( "new_destructible_spotlight" );
    var_0 _meth_802B();
}

_id_3AC0( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "new_destructible_spotlight" );
    thread _id_3AC4( var_4 );
    var_5 = var_0["spotlight_brightness"];
    wait( _func_003E( 2, 5 ) );
    _id_13A5( var_0, var_1, var_2, var_3 );
    level._id_13BB _meth_802B();
    var_4 _meth_802B();
}

_id_13BC( var_0, var_1, var_2, var_3 )
{
    if ( !_id_0362::_id_2447() )
        return;

    if ( !_func_0012( self._id_0CD0 ) )
        return;

    var_1 _id_0362::_id_357C( "startignoringspotLight" );

    if ( !_func_0012( level._id_13BB ) )
    {
        level._id_13BB = _id_0362::_id_3A10();
        var_4 = _id_0362::_id_1CD0( var_0["spotlight_fx"] );
        _func_007F( var_4, level._id_13BB, "tag_origin" );
    }

    level notify( "new_destructible_spotlight" );
    level._id_13BB _meth_8011();
    var_5 = _id_0362::_id_3A10();
    var_5 _meth_800F( self, var_0["spotlight_tag"], ( 0, 0, 0 ), ( 0, 0, 0 ) );
    level._id_13BB._id_01A8 = self._id_0CD0._id_01A8;
    level._id_13BB._id_002F = self._id_0CD0._id_002F;
    level._id_13BB thread _id_3AC0( var_0, var_1, var_2, var_3, var_5 );
    wait 0.05;

    if ( _func_0012( var_5 ) )
        level._id_13BB _meth_800F( var_5 );
}

_id_2386( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;

    if ( _func_0012( var_1["fx_valid_damagetype"] ) )
        var_4 = var_1["fx_valid_damagetype"][var_3][var_2];

    if ( !_func_0012( var_4 ) )
        return 1;

    return _func_006C( var_4, var_0 );
}

_id_13B7( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( self._id_17FF ) )
        return undefined;

    if ( !_func_0012( var_0["sound"] ) )
        return undefined;

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    if ( !_func_0012( var_0["sound"][var_3] ) )
        return undefined;

    for ( var_4 = 0; var_4 < var_0["sound"][var_3].size; var_4++ )
    {
        var_5 = _id_2480( "soundCause", var_0, var_4, var_2, var_3 );

        if ( !var_5 )
            continue;

        var_6 = var_0["sound"][var_3][var_4];
        var_7 = var_0["tagName"];
        var_1 thread _id_2DD3( var_6, var_7 );
    }

    return var_3;
}

_id_13A5( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( var_0["fx"] ) )
        return undefined;

    if ( !_func_0012( var_4 ) )
        var_4 = _func_003B( var_0["fx_filename"].size );

    if ( !_func_0012( var_0["fx"][var_4] ) )
        var_4 = _func_003B( var_0["fx_filename"].size );

    var_5 = var_0["fx_filename"][var_4].size;

    for ( var_6 = 0; var_6 < var_5; var_6++ )
    {
        if ( !_id_2386( var_2, var_0, var_6, var_4 ) )
            continue;

        var_7 = var_0["fx"][var_4][var_6];

        if ( _func_0012( var_0["fx_tag"][var_4][var_6] ) )
        {
            var_8 = var_0["fx_tag"][var_4][var_6];
            self notify( "FX_State_Change" + var_3 );

            if ( var_0["fx_useTagAngles"][var_4][var_6] )
                _func_007F( var_7, var_1, var_8 );
            else
            {
                var_9 = var_1 _meth_806E( var_8 );
                var_10 = var_9 + ( 0, 0, 100 ) - var_9;
                _func_007E( var_7, var_9, var_10 );
            }

            continue;
        }

        var_9 = var_1._id_01A8;
        var_10 = var_9 + ( 0, 0, 100 ) - var_9;
        _func_007E( var_7, var_9, var_10 );
    }

    return var_4;
}

_id_138F( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( self._id_17FF ) )
        return undefined;

    if ( !_func_0012( var_0["animation"] ) )
        return undefined;

    if ( _func_0012( self._id_2A9F ) )
        return undefined;

    if ( _func_0012( var_0["randomly_flip"] ) && !_func_0012( self._id_34A8 ) )
    {
        if ( _id_0362::_id_0F7C() )
            self._id_002F += ( 0, 180, 0 );
    }

    if ( _func_0012( var_0["spotlight_tag"] ) )
    {
        thread _id_13BC( var_0, var_1, var_2, var_3 );
        wait 0.05;
    }

    var_4 = _id_0362::_id_30A9( var_0["animation"] );
    var_5 = var_4["anim"];
    var_6 = var_4["animTree"];
    var_7 = var_4["groupNum"];
    var_8 = var_4["mpAnim"];
    var_9 = var_4["maxStartDelay"];
    var_10 = var_4["animRateMin"];
    var_11 = var_4["animRateMax"];

    if ( !_func_0012( var_10 ) )
        var_10 = 1.0;

    if ( !_func_0012( var_11 ) )
        var_11 = 1.0;

    if ( var_10 == var_11 )
        var_12 = var_10;
    else
        var_12 = _func_003E( var_10, var_11 );

    var_13 = var_4["vehicle_exclude_anim"];

    if ( self._id_0063 == "script_vehicle" && var_13 )
        return undefined;

    var_1 _id_0362::_id_357C( "useanimtree", var_6 );
    var_14 = var_4["animType"];

    if ( !_func_0012( self._id_0899 ) )
        self._id_0899 = [];

    self._id_0899[self._id_0899.size] = var_5;

    if ( _func_0012( self._id_1813 ) )
        _id_0F0F( var_1 );

    if ( _func_0012( var_9 ) && var_9 > 0 )
        wait( _func_003C( var_9 ) );

    if ( !_id_0362::_id_2447() )
    {
        if ( _func_0012( var_8 ) )
            _id_0362::_id_357C( "scriptModelPlayAnim", var_8 );

        return var_7;
    }

    if ( var_14 == "setanim" )
    {
        var_1 _id_0362::_id_357C( "setanim", var_5, 1.0, 1.0, var_12 );
        return var_7;
    }

    if ( var_14 == "setanimknob" )
    {
        var_1 _id_0362::_id_357C( "setanimknob", var_5, 1.0, 0, var_12 );
        return var_7;
    }

    return undefined;
}

_id_0F0F( var_0 )
{
    if ( _func_0012( self._id_0899 ) )
    {
        var_1 = self._id_0899;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( _id_0362::_id_2447() )
            {
                var_0 _id_0362::_id_357C( "clearanim", var_2, 0 );
                continue;
            }

            var_0 _id_0362::_id_357C( "scriptModelClearAnim" );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_2233()
{
    level._id_137F = 0;
    level._id_1380 = 0.5;

    if ( _id_0362::_id_2447() )
        level._id_27D1 = 20;
    else
        level._id_27D1 = 2;
}

_id_065A()
{
    level._id_137F++;
    wait( level._id_1380 );
    level._id_137F--;
}

_id_1B4A()
{
    return level._id_137F;
}

_id_1BA3()
{
    return level._id_27D1;
}

_id_2234()
{
    level._id_13C2 = [];
}

_id_062B( var_0, var_1, var_2 )
{
    var_3 = self _meth_807B();

    if ( !_func_0012( level._id_13C2[var_3] ) )
    {
        level._id_13C2[var_3] = _func_00E3();
        level._id_13C2[var_3]._id_1775 = var_3;
        level._id_13C2[var_3]._id_138D = var_0;
        level._id_13C2[var_3]._id_3E33 = 0;
        level._id_13C2[var_3]._id_2A4F = 9999999;
        level._id_13C2[var_3]._id_1A94 = 0;
    }

    level._id_13C2[var_3]._id_1A94 += var_1._id_41B2["fxcost"];
    level._id_13C2[var_3]._id_3E33 += var_2;

    if ( var_1._id_41B2["distance"] < level._id_13C2[var_3]._id_2A4F )
        level._id_13C2[var_3]._id_2A4F = var_1._id_41B2["distance"];

    thread _id_1F75();
}

_id_1F75()
{
    level notify( "handle_destructible_frame_queue" );
    level endon( "handle_destructible_frame_queue" );
    wait 0.05;
    var_0 = level._id_13C2;
    level._id_13C2 = [];
    var_1 = _id_39B3( var_0 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( _id_1B4A() < _id_1BA3() )
        {
            if ( var_1[var_2]._id_1A94 )
                thread _id_065A();

            var_1[var_2]._id_138D notify( "queue_processed", 1 );
            continue;
        }

        var_1[var_2]._id_138D notify( "queue_processed", 0 );
    }
}

_id_39B3( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for ( var_5 = 1; var_5 < var_1.size; var_5++ )
    {
        var_6 = var_1[var_5];

        for ( var_7 = var_5 - 1; var_7 >= 0 && _id_1B10( var_6, var_1[var_7] ) == var_6; var_7-- )
            var_1[var_7 + 1] = var_1[var_7];

        var_1[var_7 + 1] = var_6;
    }

    return var_1;
}

_id_1B10( var_0, var_1 )
{
    if ( var_0._id_3E33 > var_1._id_3E33 )
        return var_0;
    else
        return var_1;
}

_id_1BCB( var_0, var_1 )
{
    var_2 = 0;

    if ( !_func_0012( level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1] ) )
        return var_2;

    var_3 = level._id_13C0[self._id_13C3]._id_2D1A[var_0][var_1]._id_41B2;

    if ( _func_0012( var_3["fx"] ) )
    {
        var_4 = var_3["fx_cost"];

        for ( var_9 = _func_00B7( var_4 ); _func_0012( var_9 ); var_9 = _func_00B8( var_4, var_9 ) )
        {
            var_5 = var_4[var_9];
            var_6 = var_5;

            for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
            {
                var_7 = var_6[var_8];
                var_2 += var_7;
            }

            __asm_var_clear( 3 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 0 )
    }

    return var_2;
}

_id_229C( var_0 )
{
    if ( !_id_0362::_id_1942( "FLAG_DOT_init" ) )
    {
        _id_0362::_id_1943( "FLAG_DOT_init" );
        _id_0362::_id_1945( "FLAG_DOT_init" );
    }

    var_0 = _func_006F( var_0 );

    switch ( var_0 )
    {
        case "poison":
            if ( !_id_0362::_id_1942( "FLAG_DOT_poison_init" ) )
            {
                _id_0362::_id_1943( "FLAG_DOT_poison_init" );
                _id_0362::_id_1945( "FLAG_DOT_poison_init" );
            }

            break;
        default:
    }
}

_id_10F4()
{
    var_0 = _func_00E3();
    var_0._id_3DF0 = [];
    return var_0;
}

_id_10F5( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00E3();
    var_4._id_029D = "trigger_radius";
    var_4._id_01A8 = var_0;
    var_4._id_0213 = var_1;
    var_4._id_01D6 = var_2;
    var_4._id_28F0 = var_2;
    var_4._id_27ED = var_2;
    var_4._id_010D = var_3;
    var_4._id_3DF0 = [];
    return var_4;
}

_id_36AE( var_0 )
{
    self._id_01A8 = var_0;
}

_id_36AF( var_0, var_1 )
{
    if ( _func_0012( self._id_0061 ) && self._id_0061 != "trigger_radius" )
    {

    }

    if ( !_func_0012( var_1 ) )
        var_1 = var_0;

    self._id_28F0 = var_0;
    self._id_27ED = var_1;
}

_id_36AC( var_0, var_1 )
{
    if ( _func_0012( self._id_0061 ) && _func_006C( self._id_0061, "trigger" ) )
        return;
}

_id_36AD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( _func_0012( var_0 ) )
    {

    }
    else
        var_0 = 0;

    var_6 = _func_006F( var_6 );
    var_7 = _func_006F( var_7 );
    var_8 = self._id_3DF0.size;
    self._id_3DF0[var_8] = _func_00E3();
    self._id_3DF0[var_8]._id_00AE = 0;
    self._id_3DF0[var_8]._id_12ED = var_0;
    self._id_3DF0[var_8]._id_0125 = var_1;
    self._id_3DF0[var_8]._id_1632 = var_2;
    self._id_3DF0[var_8]._id_28B8 = var_3;
    self._id_3DF0[var_8]._id_27D0 = var_4;

    switch ( var_5 )
    {
        case 1:
        case 0:
            break;
        default:
    }

    self._id_3DF0[var_8]._id_1878 = var_5;
    self._id_3DF0[var_8]._id_3B93 = 0;

    switch ( var_6 )
    {
        case "normal":
            break;
        case "poison":
            switch ( var_7 )
            {
                case "player":
                    self._id_3DF0[var_8]._id_029D = var_6;
                    self._id_3DF0[var_8]._id_06E9 = var_7;
                    self._id_3DF0[var_8]._id_2C2A = ::_id_2C29;
                    self._id_3DF0[var_8]._id_2C36 = ::_id_2C35;
                    self._id_3DF0[var_8]._id_2C15 = ::_id_2C14;
                    break;
                default:
            }

            break;
        default:
    }
}

_id_0D1D( var_0, var_1 )
{
    var_1 = _func_006F( var_1 );
    var_2 = self._id_3DF0.size;
    self._id_3DF0[var_2] = _func_00E3();
    self._id_3DF0[var_2]._id_1632 = var_0;
    self._id_3DF0[var_2]._id_12ED = 0;
    self._id_3DF0[var_2]._id_2C2A = ::_id_2C25;
    self._id_3DF0[var_2]._id_2C36 = ::_id_2C33;
    self._id_3DF0[var_2]._id_2C15 = ::_id_2C13;

    switch ( var_1 )
    {
        case "player":
            self._id_3DF0[var_2]._id_06E9 = var_1;
            break;
        default:
    }
}

_id_0D1E( var_0 )
{
    var_1 = self._id_3DF0.size - 1;

    if ( !_func_0012( self._id_3DF0[var_1]._id_3BA5 ) )
        self._id_3DF0[var_1]._id_3BA5 = [];

    var_2 = self._id_3DF0[var_1]._id_3BA5.size;
    self._id_3DF0[var_1]._id_3BA5 = [];
    self._id_3DF0[var_1]._id_3BA5["vars"] = [];
    self._id_3DF0[var_1]._id_3BA5["vars"]["count"] = var_0;
}

_id_0D1C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = self._id_3DF0.size - 1;

    if ( !_func_0012( self._id_3DF0[var_6]._id_3BA5["actions"] ) )
        self._id_3DF0[var_6]._id_3BA5["actions"] = [];

    var_7 = self._id_3DF0[var_6]._id_3BA5["actions"].size;
    self._id_3DF0[var_6]._id_3BA5["actions"][var_7] = [];
    self._id_3DF0[var_6]._id_3BA5["actions"][var_7]["vars"] = [ var_0, var_1, var_2, var_3, var_4, var_5 ];
    self._id_3DF0[var_6]._id_3BA5["actions"][var_7]["func"] = ::_id_14A4;
}

_id_0D1F( var_0 )
{
    var_1 = self._id_3DF0.size - 1;

    if ( !_func_0012( self._id_3DF0[var_1]._id_3BA5["actions"] ) )
        self._id_3DF0[var_1]._id_3BA5["actions"] = [];

    var_2 = self._id_3DF0[var_1]._id_3BA5["actions"].size;
    self._id_3DF0[var_1]._id_3BA5["actions"][var_2] = [];
    self._id_3DF0[var_1]._id_3BA5["actions"][var_2]["vars"] = [ var_0 ];
    self._id_3DF0[var_1]._id_3BA5["actions"][var_2]["func"] = ::_id_14A5;
}

_id_2C25( var_0, var_1 )
{
    var_2 = var_1 _meth_807B();
    var_1 endon( "death" );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_2 );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "LISTEN_exit_dot_" + var_2 );
    var_2 = undefined;
    var_3 = var_1._id_3DF0[var_0]._id_3BA5;

    if ( !_func_0012( var_3 ) || !_func_0012( var_3["vars"] ) || !_func_0012( var_3["vars"]["count"] ) || !_func_0012( var_3["actions"] ) )
        return;

    var_4 = var_3["vars"]["count"];
    var_5 = var_3["actions"];
    var_3 = undefined;

    for ( var_6 = 1; var_6 <= var_4 || var_4 == 0; var_6-- )
    {
        var_7 = var_5;

        for ( var_11 = _func_00B7( var_7 ); _func_0012( var_11 ); var_11 = _func_00B8( var_7, var_11 ) )
        {
            var_8 = var_7[var_11];
            var_9 = var_8["vars"];
            var_10 = var_8["func"];
            self [[ var_10 ]]( var_0, var_1, var_9 );
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }
}

_id_2C33( var_0, var_1 )
{
    var_2 = var_1 _meth_807B();
    var_3 = self _meth_807B();
    var_1 notify( "LISTEN_kill_tick_" + var_0 + "_" + var_2 + "_" + var_3 );
}

_id_2C13( var_0, var_1 )
{

}

_id_14A4( var_0, var_1, var_2 )
{
    var_3 = var_2[0];
    var_4 = var_2[1];
    var_5 = var_2[2];
    var_6 = var_2[3];
    var_7 = var_2[4];
    var_8 = var_2[5];
    self thread [[ level._id_0D92 ]]( var_1, var_1, var_4, var_6, var_7, var_8, var_1._id_01A8, ( 0, 0, 0 ) - var_1._id_01A8, "none", 0 );
}

_id_14A5( var_0, var_1, var_2 )
{
    var_3 = var_1 _meth_807B();
    var_4 = self _meth_807B();
    var_1 endon( "death" );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_3 );
    var_1 notify( "LISTEN_kill_tick_" + var_0 + "_" + var_3 + "_" + var_4 );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "LISTEN_exit_dot_" + var_3 );
    var_3 = undefined;
    var_4 = undefined;
    wait( var_2[0] );
}

_id_3B72( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_13 = _func_00B7( var_2 ); _func_0012( var_13 ); var_13 = _func_00B8( var_2, var_13 ) )
    {
        var_3 = var_2[var_13];
        var_4 = undefined;

        switch ( var_3._id_029D )
        {
            case "trigger_radius":
                var_4 = _func_002D( "trigger_radius", var_3._id_01A8, var_3._id_0213, var_3._id_01D6, var_3._id_010D );
                var_4._id_28F0 = var_3._id_28F0;
                var_4._id_27ED = var_3._id_27ED;
                var_4._id_3DF0 = var_3._id_3DF0;
                var_1[var_1.size] = var_4;
                break;
            default:
        }

        if ( _func_0012( var_3._id_2D0F ) )
        {
            var_4 _meth_800F( var_3._id_2D0F );
            var_3._id_2D0F._id_1574 = var_4;
        }

        var_5 = var_4._id_3DF0;
        var_6 = var_5;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];
            var_7._id_3B93 = _func_0020();
        }

        __asm_var_clear( 7 )
        __asm_var_clear( 5 )
        var_9 = var_5;

        for ( var_10 = _func_00B7( var_9 ); _func_0012( var_10 ); var_10 = _func_00B8( var_9, var_10 ) )
        {
            var_7 = var_9[var_10];

            if ( !var_7._id_12ED )
                var_7._id_00AE = 1;
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 3 )
        var_11 = var_5;

        for ( var_12 = _func_00B7( var_11 ); _func_0012( var_12 ); var_12 = _func_00B8( var_11, var_12 ) )
        {
            var_7 = var_11[var_12];

            if ( _func_006C( var_7._id_06E9, "player" ) )
            {
                var_4._id_2C53 = 1;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 11 )
    __asm_var_clear( 0 )
    var_14 = var_1;

    for ( var_18 = _func_00B7( var_14 ); _func_0012( var_18 ); var_18 = _func_00B8( var_14, var_18 ) )
    {
        var_4 = var_14[var_18];
        var_4._id_1575 = [];
        var_15 = var_1;

        for ( var_17 = _func_00B7( var_15 ); _func_0012( var_17 ); var_17 = _func_00B8( var_15, var_17 ) )
        {
            var_16 = var_15[var_17];

            if ( var_4 == var_16 )
                continue;

            var_4._id_1575[var_4._id_1575.size] = var_16;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    var_19 = var_1;

    for ( var_20 = _func_00B7( var_19 ); _func_0012( var_20 ); var_20 = _func_00B8( var_19, var_20 ) )
    {
        var_4 = var_19[var_20];

        if ( var_4._id_2C53 )
            var_4 thread _id_3B73();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_21 = var_1;

    for ( var_22 = _func_00B7( var_21 ); _func_0012( var_22 ); var_22 = _func_00B8( var_21, var_22 ) )
    {
        var_4 = var_21[var_22];
        var_4 thread _id_2968();
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_3B73()
{
    thread _id_3F1B( ::_id_2C26, ::_id_2C34 );
}

_id_2968()
{
    var_0 = _func_0020();

    while ( _func_0012( self ) )
    {
        var_1 = self._id_3DF0;

        for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
        {
            var_2 = var_1[var_4];

            if ( _func_0012( var_2 ) && _func_0020() - var_0 >= var_2._id_1632 * 1000 )
            {
                var_3 = self _meth_807B();
                self notify( "LISTEN_kill_tick_" + var_4 + "_" + var_3 );
                self._id_3DF0[var_4] = undefined;
            }
        }

        __asm_var_clear( 2 )

        if ( !self._id_3DF0.size )
            break;

        wait 0.05;
    }

    if ( _func_0012( self ) )
    {
        var_5 = self._id_3DF0;

        for ( var_6 = _func_00B7( var_5 ); _func_0012( var_6 ); var_6 = _func_00B8( var_5, var_6 ) )
        {
            var_2 = var_5[var_6];
            self [[ var_2._id_2C15 ]]();
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        self notify( "death" );
        self _meth_802B();
    }
}

_id_2C26( var_0 )
{
    var_1 = var_0 _meth_807B();
    self notify( "LISTEN_enter_dot_" + var_1 );
    var_2 = var_0._id_3DF0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( !var_3._id_00AE )
            thread _id_14B0( var_4, var_0, var_3._id_12ED, var_3._id_2C2A );
    }

    __asm_var_clear( 2 )
    var_5 = var_0._id_3DF0;

    for ( var_4 = _func_00B7( var_5 ); _func_0012( var_4 ); var_4 = _func_00B8( var_5, var_4 ) )
    {
        var_3 = var_5[var_4];

        if ( var_3._id_00AE && var_3._id_06E9 == "player" )
            self thread [[ var_3._id_2C2A ]]( var_4, var_0 );
    }

    __asm_var_clear( 0 )
}

_id_2C34( var_0 )
{
    var_1 = var_0 _meth_807B();
    self notify( "LISTEN_exit_dot_" + var_1 );
    var_2 = var_0._id_3DF0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_00AE && var_3._id_06E9 == "player" )
            self thread [[ var_3._id_2C36 ]]( var_4, var_0 );
    }

    __asm_var_clear( 2 )
}

_id_14B0( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1 _meth_807B();
    var_5 = self _meth_807B();
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_4 + "_" + var_5 );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self notify( "LISTEN_exit_dot_" + var_4 );
    var_4 = undefined;
    var_5 = undefined;
    wait( var_2 );
    self thread [[ var_3 ]]( var_0, var_1 );
}

_id_2C29( var_0, var_1 )
{
    var_2 = var_1 _meth_807B();
    var_3 = self _meth_807B();
    var_1 endon( "death" );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_2 );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_2 + "_" + var_3 );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "LISTEN_exit_dot_" + var_2 );

    if ( !_func_0012( self._id_2C27 ) )
        self._id_2C27 = [];

    if ( !_func_0012( self._id_2C27[var_0] ) )
        self._id_2C27[var_0] = [];

    self._id_2C27[var_0][var_2] = 0;
    var_4 = _id_0362::_id_3DAD( _id_0362::_id_2447(), 1.5, 1 );

    while ( _func_0012( var_1 ) && _func_0012( var_1._id_3DF0[var_0] ) )
    {
        self._id_2C27[var_0][var_2]++;

        switch ( self._id_2C27[var_0][var_2] )
        {
            case 1:
                self _meth_8079( 1, self._id_01A8 );
                break;
            case 3:
                self _meth_8070( "mp_radiation_low", 4 );
                _id_14B5( var_1, var_4 * 2 );
                break;
            case 4:
                self _meth_8070( "mp_radiation_med", 5 );
                thread _id_14B4( var_0, var_1 );
                _id_14B5( var_1, var_4 * 2 );
                break;
            case 6:
                self _meth_8070( "mp_radiation_high", 5 );
                _id_14B5( var_1, var_4 * 2 );
                break;
            case 8:
                self _meth_8070( "mp_radiation_high", 5 );
                _id_14B5( var_1, var_4 * 500 );
                break;
        }

        wait( var_1._id_3DF0[var_0]._id_0125 );
    }
}

_id_2C35( var_0, var_1 )
{
    var_2 = var_1 _meth_807B();
    var_3 = self _meth_807B();
    var_4 = self._id_2C28;

    if ( _func_0012( var_4 ) )
    {
        var_5 = var_4;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];

            if ( _func_0012( var_4[var_7] ) && _func_0012( var_4[var_7][var_2] ) )
                var_4[var_7][var_2] thread _id_14B2( 0.1, 0 );
        }

        __asm_var_clear( 2 )
    }

    var_1 notify( "LISTEN_kill_tick_" + var_0 + "_" + var_2 + "_" + var_3 );
}

_id_2C14()
{
    var_0 = self _meth_807B();
    var_1 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_1 ); _func_0012( var_7 ); var_7 = _func_00B8( var_1, var_7 ) )
    {
        var_2 = var_1[var_7];
        var_3 = var_2._id_2C28;

        if ( _func_0012( var_3 ) )
        {
            var_4 = var_3;

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];

                if ( _func_0012( var_3[var_6] ) && _func_0012( var_3[var_6][var_0] ) )
                    var_3[var_6][var_0] thread _id_14B3();
            }

            __asm_var_clear( 2 )
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_14B5( var_0, var_1 )
{
    if ( _id_0362::_id_2447() )
        return;

    self thread [[ level._id_0D92 ]]( var_0, var_0, var_1, 0, "MOD_SUICIDE", "claymore_mp", var_0._id_01A8, ( 0, 0, 0 ) - var_0._id_01A8, "none", 0 );
    return;
}

_id_14B4( var_0, var_1 )
{
    var_2 = var_1 _meth_807B();
    var_3 = self _meth_807B();
    var_1 endon( "death" );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_2 );
    var_1 endon( "LISTEN_kill_tick_" + var_0 + "_" + var_2 + "_" + var_3 );
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "LISTEN_exit_dot_" + var_2 );

    if ( !_func_0012( self._id_2C28 ) )
        self._id_2C28 = [];

    if ( !_func_0012( self._id_2C28[var_0] ) )
        self._id_2C28[var_0] = [];

    if ( !_func_0012( self._id_2C28[var_0][var_2] ) )
    {
        var_4 = _func_00EE( self );
        var_4._id_02D0 = 0;
        var_4._id_02D1 = 0;
        var_4._id_0020 = "left";
        var_4._id_0021 = "top";
        var_4._id_0115 = "fullscreen";
        var_4._id_02B5 = "fullscreen";
        var_4._id_0028 = 0;
        var_4 _meth_82AD( "black", 640, 480 );
        self._id_2C28[var_0][var_2] = var_4;
    }

    var_4 = self._id_2C28[var_0][var_2];
    var_5 = 1;
    var_6 = 2;
    var_7 = 0.25;
    var_8 = 1;
    var_9 = 5;
    var_10 = 100;
    var_11 = 0;

    for (;;)
    {
        while ( self._id_2C27[var_0][var_2] > 1 )
        {
            var_12 = var_10 - var_9;
            var_11 = ( self._id_2C27[var_0][var_2] - var_9 ) / var_12;

            if ( var_11 < 0 )
                var_11 = 0;
            else if ( var_11 > 1 )
                var_11 = 1;

            var_13 = var_6 - var_5;
            var_14 = var_5 + var_13 * ( 1 - var_11 );
            var_15 = var_8 - var_7;
            var_16 = var_7 + var_15 * var_11;
            var_17 = var_11 * 0.5;

            if ( var_11 == 1 )
                break;

            var_18 = var_14 / 2;
            var_4 _id_14B1( var_18, var_16 );
            var_4 _id_14B2( var_18, var_17 );
            wait( var_11 * 0.5 );
        }

        if ( var_11 == 1 )
            break;

        if ( var_4._id_0028 != 0 )
            var_4 _id_14B2( 1, 0 );

        wait 0.05;
    }

    var_4 _id_14B1( 2, 0 );
}

_id_14B1( var_0, var_1 )
{
    self _meth_82BD( var_0 );
    self._id_0028 = var_1;
    var_1 = undefined;
    wait( var_0 );
}

_id_14B2( var_0, var_1 )
{
    self _meth_82BD( var_0 );
    self._id_0028 = var_1;
    var_1 = undefined;
    wait( var_0 );
}

_id_14B3( var_0, var_1 )
{
    self _meth_82BD( var_0 );
    self._id_0028 = var_1;
    var_1 = undefined;
    wait( var_0 );
    self _meth_82C1();
}

_id_3F1B( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self._id_1775 = self _meth_807B();

    for (;;)
    {
        self waittill( "trigger", var_2 );

        if ( !_func_00F1( var_2 ) && !_func_0012( var_2._id_18ED ) )
            continue;

        if ( !_func_00E5( var_2 ) )
            continue;

        if ( !_func_0012( var_2._id_3E3C[self._id_1775] ) )
            var_2 thread _id_2EFB( self, var_0, var_1 );
    }
}

_id_2EFB( var_0, var_1, var_2 )
{
    var_0 endon( "death" );

    if ( !_func_00F1( self ) )
        self endon( "death" );

    if ( !_id_0362::_id_2447() )
        var_3 = self._id_1F28;
    else
        var_3 = "player" + _func_0020();

    var_0._id_3E3B[var_3] = self;

    if ( _func_0012( var_0._id_29F0 ) )
        self._id_29F1++;

    var_0 notify( "trigger_enter", self );
    self notify( "trigger_enter", var_0 );
    var_4 = 1;
    var_5 = var_0._id_1575;

    for ( var_10 = _func_00B7( var_5 ); _func_0012( var_10 ); var_10 = _func_00B8( var_5, var_10 ) )
    {
        var_6 = var_5[var_10];
        var_7 = self._id_3E3C;

        for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
        {
            var_8 = var_7[var_9];

            if ( var_6 == var_8 )
                var_4 = 0;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )

    if ( var_4 && _func_0012( var_1 ) )
        self thread [[ var_1 ]]( var_0 );

    self._id_3E3C[var_0._id_1775] = var_0;

    while ( _func_00E5( self ) && ( _id_0362::_id_2447() || !level._id_1ABD ) )
    {
        var_11 = 1;

        if ( self _meth_8024( var_0 ) )
            wait 0.05;
        else
        {
            if ( !var_0._id_1575.size )
                var_11 = 0;

            var_12 = var_0._id_1575;

            for ( var_13 = _func_00B7( var_12 ); _func_0012( var_13 ); var_13 = _func_00B8( var_12, var_13 ) )
            {
                var_6 = var_12[var_13];

                if ( self _meth_8024( var_6 ) )
                {
                    wait 0.05;
                    break;
                }
                else
                    var_11 = 0;
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
        }

        if ( !var_11 )
            break;
    }

    if ( _func_0012( self ) )
    {
        self._id_3E3C[var_0._id_1775] = undefined;

        if ( _func_0012( var_0._id_29F0 ) )
            self._id_29F1--;

        self notify( "trigger_leave", var_0 );

        if ( var_4 && _func_0012( var_2 ) )
            self thread [[ var_2 ]]( var_0 );
    }

    if ( !_id_0362::_id_2447() && level._id_1ABD )
        return;

    var_0._id_3E3B[var_3] = undefined;
    var_0 notify( "trigger_leave", self );

    if ( !_id_08B0( var_0 ) )
        var_0 notify( "trigger_empty" );
}

_id_08B0( var_0 )
{
    return var_0._id_3E3B.size;
}

_id_1BDB( var_0 )
{
    return level._id_050C[var_0];
}

_id_1BDC( var_0 )
{
    return level._id_050D[var_0];
}
