
_id_22A0()
{
    if ( !_func_0012( level._id_1A56 ) )
        level._id_1A56 = [];

    if ( !_func_0012( level._id_1A56["create_triggerfx"] ) )
        level._id_1A56["create_triggerfx"] = ::_id_10DB;

    if ( !_func_0012( level._id_052B ) )
        level._id_052B = _func_00E3();

    _id_0362::_id_10CA( "createfx_looper", 20 );
    level._id_1A98 = 1;
    level._id_052B._id_180F = common_scripts\_exploder::_id_1802;
    waittillframeend;
    waittillframeend;
    level._id_052B._id_180F = common_scripts\_exploder::_id_1801;
    level._id_052B._id_35B1 = 0;

    if ( _func_001D( "serverCulledSounds" ) == 1 )
        level._id_052B._id_35B1 = 1;

    if ( level._id_1102 )
        level._id_052B._id_35B1 = 0;

    if ( level._id_1102 )
        level waittill( "createfx_common_done" );

    for ( var_0 = 0; var_0 < level._id_110B.size; var_0++ )
    {
        var_1 = level._id_110B[var_0];
        var_1 _id_0359::_id_3615();

        switch ( var_1._id_41B2["type"] )
        {
            case "loopfx":
                var_1 thread _id_272B();
                break;
            case "oneshotfx":
                var_1 thread _id_2C2F();
                break;
            case "soundfx":
                var_1 thread _id_10CC();
                break;
            case "soundfx_interval":
                var_1 thread _id_10C9();
                break;
            case "reactive_fx":
                var_1 _id_064D();
                break;
        }
    }

    _id_0E7C();
}

_id_0E7C()
{

}

_id_0E88( var_0, var_1 )
{

}

_id_2FD2( var_0, var_1, var_2, var_3 )
{
    if ( _func_001C( "debug" ) == "1" )
        return;
}

_id_2C2E( var_0, var_1, var_2, var_3 )
{

}

_id_1810( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17 )
{
    if ( 1 )
    {
        var_18 = _id_0362::_id_10F8( var_1 );
        var_18._id_41B2["origin"] = var_2;
        var_18._id_41B2["angles"] = ( 0, 0, 0 );

        if ( _func_0012( var_4 ) )
            var_18._id_41B2["angles"] = _func_0060( var_4 - var_2 );

        var_18._id_41B2["delay"] = var_3;
        var_18._id_41B2["exploder"] = var_0;

        if ( _func_0012( level._id_110C ) )
        {
            var_19 = level._id_110C[var_18._id_41B2["exploder"]];

            if ( !_func_0012( var_19 ) )
                var_19 = [];

            var_19[var_19.size] = var_18;
            level._id_110C[var_18._id_41B2["exploder"]] = var_19;
        }

        return;
    }

    var_20 = _func_002D( "script_origin", ( 0, 0, 0 ) );
    var_20._id_01A8 = var_2;
    var_20._id_002F = _func_0060( var_4 - var_2 );
    var_20._id_340D = var_0;
    var_20._id_343A = var_1;
    var_20._id_02E3 = var_3;
    var_20._id_3418 = var_5;
    var_20._id_3419 = var_6;
    var_20._id_341A = var_7;
    var_20._id_34E3 = var_8;
    var_20._id_3404 = var_9;
    var_20._id_33D8 = var_10;
    var_20._id_34CE = var_15;
    var_20._id_34E4 = var_11;
    var_20._id_341B = var_16;
    var_20._id_34D2 = var_12;
    var_20._id_33E5 = var_13;
    var_20._id_33E4 = var_14;
    var_20._id_340F = var_17;
    var_21 = _func_0066( var_20._id_002F );
    var_21 *= 150;
    var_20._id_3D70 = var_2 + var_21;

    if ( !_func_0012( level._id_0560 ) )
        level._id_0560 = [];

    level._id_0560[level._id_0560.size] = var_20;
}

_id_2724( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = _id_0362::_id_111C( var_0 );
    var_7._id_41B2["origin"] = var_1;
    var_7._id_41B2["angles"] = ( 0, 0, 0 );

    if ( _func_0012( var_3 ) )
        var_7._id_41B2["angles"] = _func_0060( var_3 - var_1 );

    var_7._id_41B2["delay"] = var_2;
}

_id_10CB()
{
    self._id_2722 = _func_0082( level._id_0514[self._id_41B2["fxid"]], self._id_41B2["delay"], self._id_41B2["origin"], 0, self._id_41B2["forward"], self._id_41B2["up"] );
    _id_10CC();
}

_id_10CC()
{
    self notify( "stop_loop" );

    if ( !_func_0012( self._id_41B2["soundalias"] ) )
        return;

    if ( self._id_41B2["soundalias"] == "nil" )
        return;

    var_0 = 0;
    var_1 = undefined;

    if ( _func_0012( self._id_41B2["stopable"] ) && self._id_41B2["stopable"] )
    {
        if ( _func_0012( self._id_2722 ) )
            var_1 = "death";
        else
            var_1 = "stop_loop";
    }
    else if ( level._id_052B._id_35B1 && _func_0012( self._id_41B2["server_culled"] ) )
        var_0 = self._id_41B2["server_culled"];

    var_2 = self;

    if ( _func_0012( self._id_2722 ) )
        var_2 = self._id_2722;

    var_3 = undefined;

    if ( level._id_1102 )
        var_3 = self;

    var_2 _id_0362::_id_2720( self._id_41B2["soundalias"], self._id_41B2["origin"], self._id_41B2["angles"], var_0, var_1, var_3 );
}

_id_10C9()
{
    self notify( "stop_loop" );

    if ( !_func_0012( self._id_41B2["soundalias"] ) )
        return;

    if ( self._id_41B2["soundalias"] == "nil" )
        return;

    var_0 = undefined;
    var_1 = self;

    if ( _func_0012( self._id_41B2["stopable"] ) && self._id_41B2["stopable"] || level._id_1102 )
    {
        if ( _func_0012( self._id_2722 ) )
        {
            var_1 = self._id_2722;
            var_0 = "death";
        }
        else
            var_0 = "stop_loop";
    }

    var_1 thread _id_0362::_id_271F( self._id_41B2["soundalias"], self._id_41B2["origin"], self._id_41B2["angles"], var_0, undefined, self._id_41B2["delay_min"], self._id_41B2["delay_max"] );
}

_id_272B()
{
    _id_0362::_id_4341();

    if ( _func_0012( self._id_1AA8 ) )
        level waittill( "start fx" + self._id_1AA8 );

    for (;;)
    {
        _id_10CB();

        if ( _func_0012( self._id_3DFD ) )
            thread _id_272A( self._id_3DFD );

        if ( _func_0012( self._id_1AA9 ) )
            level waittill( "stop fx" + self._id_1AA9 );
        else
            return;

        if ( _func_0012( self._id_2722 ) )
            self._id_2722 _meth_802B();

        if ( _func_0012( self._id_1AA8 ) )
        {
            level waittill( "start fx" + self._id_1AA8 );
            continue;
        }

        return;
    }
}

_id_2727( var_0 )
{
    self endon( "death" );
    var_0 waittill( "effect id changed", var_1 );
}

_id_2728( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_0 waittill( "effect org changed", var_1 );
        self._id_01A8 = var_1;
    }
}

_id_2726( var_0 )
{
    self endon( "death" );
    var_0 waittill( "effect delay changed", var_1 );
}

_id_2729( var_0 )
{
    self endon( "death" );
    var_0 waittill( "effect deleted" );
    self _meth_802B();
}

_id_272A( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    self._id_2722 _meth_802B();
}

_id_272F( var_0, var_1, var_2 )
{
    level thread _id_2731( var_0, var_1, var_2 );
}

_id_2731( var_0, var_1, var_2 )
{
    var_3 = _func_002D( "script_origin", var_1 );
    var_3._id_01A8 = var_1;
    var_3 _meth_82DE( var_0 );
}

_id_1F32( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    thread _id_1F33( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_1F33( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    level endon( "stop all gunfireloopfx" );
    _id_0362::_id_4341();

    if ( var_7 < var_6 )
    {
        var_8 = var_7;
        var_7 = var_6;
        var_6 = var_8;
    }

    var_9 = var_6;
    var_10 = var_7 - var_6;

    if ( var_5 < var_4 )
    {
        var_8 = var_5;
        var_5 = var_4;
        var_4 = var_8;
    }

    var_11 = var_4;
    var_12 = var_5 - var_4;

    if ( var_3 < var_2 )
    {
        var_8 = var_3;
        var_3 = var_2;
        var_2 = var_8;
    }

    var_13 = var_2;
    var_14 = var_3 - var_2;
    var_15 = _func_0083( level._id_0514[var_0], var_1 );

    if ( !level._id_1102 )
        var_15 _meth_8043();

    for (;;)
    {
        var_16 = var_13 + _func_003B( var_14 );

        for ( var_17 = 0; var_17 < var_16; var_17++ )
        {
            _func_0084( var_15 );
            wait( var_11 + _func_003C( var_12 ) );
        }

        wait( var_9 + _func_003C( var_10 ) );
    }
}

_id_1F34( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    thread _id_1F35( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_1F35( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level endon( "stop all gunfireloopfx" );
    _id_0362::_id_4341();

    if ( var_8 < var_7 )
    {
        var_9 = var_8;
        var_8 = var_7;
        var_7 = var_9;
    }

    var_10 = var_7;
    var_11 = var_8 - var_7;

    if ( var_6 < var_5 )
    {
        var_9 = var_6;
        var_6 = var_5;
        var_5 = var_9;
    }

    var_12 = var_5;
    var_13 = var_6 - var_5;

    if ( var_4 < var_3 )
    {
        var_9 = var_4;
        var_4 = var_3;
        var_3 = var_9;
    }

    var_14 = var_3;
    var_15 = var_4 - var_3;
    var_2 = _func_005F( var_2 - var_1 );
    var_16 = _func_0083( level._id_0514[var_0], var_1, var_2 );

    if ( !level._id_1102 )
        var_16 _meth_8043();

    for (;;)
    {
        var_17 = var_14 + _func_003B( var_15 );

        for ( var_18 = 0; var_18 < _func_0045( var_17 / level._id_1A98 ); var_18++ )
        {
            _func_0084( var_16 );
            var_19 = ( var_12 + _func_003C( var_13 ) ) * level._id_1A98;

            if ( var_19 < 0.05 )
                var_19 = 0.05;

            wait( var_19 );
        }

        wait( var_12 + _func_003C( var_13 ) );
        wait( var_10 + _func_003C( var_11 ) );
    }
}

_id_36BA( var_0 )
{
    level._id_1A98 = 1 / var_0;
}

_id_376A()
{
    if ( !_func_0012( self._id_343A ) || !_func_0012( self._id_3439 ) || !_func_0012( self._id_02E3 ) )
        return;

    if ( _func_0012( self._id_0182 ) )
    {
        if ( self._id_0182 == "toilet" )
        {
            thread _id_0D2F();
            return;
        }
    }

    var_0 = undefined;

    if ( _func_0012( self._id_0275 ) )
    {
        var_1 = _func_00DF( self._id_0275, "targetname" );

        if ( _func_0012( var_1 ) )
            var_0 = var_1._id_01A8;
    }

    var_2 = undefined;

    if ( _func_0012( self._id_343B ) )
        var_2 = self._id_343B;

    var_3 = undefined;

    if ( _func_0012( self._id_343C ) )
        var_3 = self._id_343C;

    if ( self._id_3439 == "OneShotfx" )
        _id_2C2E( self._id_343A, self._id_01A8, self._id_02E3, var_0 );

    if ( self._id_3439 == "loopfx" )
        _id_2724( self._id_343A, self._id_01A8, self._id_02E3, var_0, var_2, var_3 );

    if ( self._id_3439 == "loopsound" )
        _id_272F( self._id_343A, self._id_01A8, self._id_02E3 );

    self _meth_802B();
}

_id_0D2F()
{
    var_0 = ( 0, 0, self._id_002F[1] );
    var_1 = level._id_0514[self._id_343A];
    var_2 = self._id_01A8;
    wait 1;
    level thread _id_0D30( var_0, var_2, var_1 );
    self _meth_802B();
}

_id_0D30( var_0, var_1, var_2 )
{
    for (;;)
    {
        _func_007E( var_2, var_1 );
        wait( 30 + _func_003C( 40 ) );
    }
}

_id_10DB()
{
    if ( !_id_427B( self._id_41B2["fxid"] ) )
        return;

    self._id_2722 = _func_0083( level._id_0514[self._id_41B2["fxid"]], self._id_41B2["origin"], self._id_41B2["forward"], self._id_41B2["up"] );
    _func_0084( self._id_2722, self._id_41B2["delay"] );

    if ( !level._id_1102 )
        self._id_2722 _meth_8043();

    _id_10CC();
}

_id_427B( var_0 )
{
    if ( _func_0012( level._id_0514[var_0] ) )
        return 1;

    if ( !_func_0012( level._id_0548 ) )
        level._id_0548 = [];

    level._id_0548[self._id_41B2["fxid"]] = var_0;
    _id_427C( var_0 );
    return 0;
}

_id_427C( var_0 )
{
    level notify( "verify_effects_assignment_print" );
    level endon( "verify_effects_assignment_print" );
    wait 0.05;
    var_1 = _func_00B6( level._id_0548 );
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        var_3 = var_2[var_4];

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_2C2F()
{
    wait 0.05;

    if ( self._id_41B2["delay"] > 0 )
        wait( self._id_41B2["delay"] );

    [[ level._id_1A56["create_triggerfx"] ]]();
}

_id_064D()
{
    if ( !_id_0362::_id_2447() && _func_001C( "createfx" ) == "" )
        return;

    if ( !_func_0012( level._id_052B._id_30E3 ) )
    {
        level._id_052B._id_30E3 = 1;
        level thread _id_30E1();
    }

    if ( !_func_0012( level._id_052B._id_30E0 ) )
        level._id_052B._id_30E0 = [];

    level._id_052B._id_30E0[level._id_052B._id_30E0.size] = self;
    self._id_2A7B = 3000;
}

_id_30E1()
{
    if ( !_id_0362::_id_2447() )
    {
        if ( _func_001C( "createfx" ) == "on" )
            _id_0362::_id_194A( "createfx_started" );
    }

    level._id_052B._id_30E2 = [];
    var_0 = 256;

    for (;;)
    {
        level waittill( "code_damageradius", var_1, var_0, var_2, var_3 );
        var_4 = _id_39B6( var_2, var_0 );
        var_5 = var_4;

        for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
        {
            var_6 = var_5[var_7];
            var_6 thread _id_2DD1( var_7 );
        }

        __asm_var_clear( 2 )
    }
}

vector2d( var_0 )
{
    return ( var_0[0], var_0[1], 0 );
}

_id_39B6( var_0, var_1 )
{
    var_2 = [];
    var_3 = _func_0020();
    var_4 = level._id_052B._id_30E0;

    for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
    {
        var_5 = var_4[var_7];

        if ( var_5._id_2A7B > var_3 )
            continue;

        var_6 = var_5._id_41B2["reactive_radius"] + var_1;
        var_6 *= var_6;

        if ( _func_0057( var_0, var_5._id_41B2["origin"] ) < var_6 )
            var_2[var_2.size] = var_5;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_8 = var_2;

    for ( var_13 = _func_00B7( var_8 ); _func_0012( var_13 ); var_13 = _func_00B8( var_8, var_13 ) )
    {
        var_5 = var_8[var_13];
        var_9 = vector2d( var_5._id_41B2["origin"] - level._id_01C2._id_01A8 );
        var_10 = vector2d( var_0 - level._id_01C2._id_01A8 );
        var_11 = _func_005F( var_9 );
        var_12 = _func_005F( var_10 );
        var_5._id_1574 = _func_005D( var_11, var_12 );
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )

    for ( var_14 = 0; var_14 < var_2.size - 1; var_14++ )
    {
        for ( var_15 = var_14 + 1; var_15 < var_2.size; var_15++ )
        {
            if ( var_2[var_14]._id_1574 > var_2[var_15]._id_1574 )
            {
                var_16 = var_2[var_14];
                var_2[var_14] = var_2[var_15];
                var_2[var_15] = var_16;
            }
        }
    }

    var_17 = var_2;

    for ( var_18 = _func_00B7( var_17 ); _func_0012( var_18 ); var_18 = _func_00B8( var_17, var_18 ) )
    {
        var_5 = var_17[var_18];
        var_5._id_01A8 = undefined;
        var_5._id_1574 = undefined;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )

    for ( var_14 = 4; var_14 < var_2.size; var_14++ )
        var_2[var_14] = undefined;

    return var_2;
}

_id_2DD1( var_0 )
{
    var_1 = _id_1BE3();

    if ( !_func_0012( var_1 ) )
        return;

    self._id_2A7B = _func_0020() + 3000;
    var_1._id_01A8 = self._id_41B2["origin"];
    var_1._id_2373 = 1;
    wait( var_0 * _func_003E( 0.05, 0.1 ) );

    if ( _id_0362::_id_2447() )
    {
        var_1 _meth_82D3( self._id_41B2["soundalias"], "sounddone" );
        var_1 waittill( "sounddone" );
    }
    else
    {
        var_1 _meth_82D3( self._id_41B2["soundalias"] );
        wait 2;
    }

    wait 0.1;
    var_1._id_2373 = 0;
}

_id_1BE3()
{
    var_0 = level._id_052B._id_30E2;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !var_1._id_2373 )
            return var_1;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( level._id_052B._id_30E2.size < 4 )
    {
        var_1 = _func_002D( "script_origin", ( 0, 0, 0 ) );
        var_1._id_2373 = 0;
        level._id_052B._id_30E2[level._id_052B._id_30E2.size] = var_1;
        return var_1;
    }

    return undefined;
}
