
_id_819D()
{
    if ( !scripts\engine\_utility::add_init_script( "fx", ::_id_819D ) )
        return;

    scripts\engine\_utility::_id_D19F();

    if ( _func_03B0() )
        level._id_3FE3 = [];

    scripts\engine\_utility::_id_3F1B( "create_triggerfx", ::_id_3F7D );
    thread _id_7F8F();
    _id_CE72();
}

_id_7F8F()
{
    if ( !isdefined( level._id_0BF2 ) )
        level._id_0BF2 = spawnstruct();

    scripts\engine\_utility::_id_3F35( "createfx_looper", 20 );
    level._id_0BF2._id_5B7A = 1;
    level._id_0BF2._id_57CA = _id_06D4::_id_57BC;
    waittillframeend;
    waittillframeend;
    level._id_0BF2._id_57CA = _id_06D4::_id_57BB;
    level._id_0BF2._id_D129 = 0;

    if ( getdvarint( "#x3fff570c1283682b6" ) == 1 )
        level._id_0BF2._id_D129 = 1;

    if ( level._id_3FD9 )
        level._id_0BF2._id_D129 = 0;

    if ( level._id_3FD9 )
        level waittill( "createfx_common_done" );

    level._id_3FE4 = [];
    var_0 = [];

    foreach ( var_2 in level._id_3FE3 )
    {
        var_2 _id_06CE::_id_D216();

        switch ( var_2._id_FF27["type"] )
        {
            case "loopfx":
                var_2 thread _id_9838();
                break;
            case "oneshotfx":
                var_2 thread _id_AAD2();
                break;
            case "soundfx":
                var_2 thread _id_3F3A();
                break;
            case "soundfx_interval":
                var_2 thread _id_3F2B();
                break;
            case "reactive_fx":
                var_2 _id_100E();
                break;
        }

        if ( isdefined( var_2._id_FF27["exploder"] ) )
        {
            _id_06CE::_id_0FD6( var_2._id_FF27["exploder"], var_2 );

            if ( isdefined( var_2._id_FF27["flag"] ) && var_2._id_FF27["flag"] != "nil" )
            {
                var_3 = var_0[var_2._id_FF27["flag"]];

                if ( !isdefined( var_3 ) )
                    var_3 = [];

                var_3[var_3.size] = var_2._id_FF27["exploder"];
                var_0[var_2._id_FF27["flag"]] = var_3;
            }
        }
    }

    foreach ( var_7, var_6 in var_0 )
        thread _id_06D4::_id_57C1( var_7, var_6 );

    _id_3439();
}

_id_C3AD()
{

}

_id_A980()
{

}

_id_3439()
{

}

_id_348A( var_0, var_1 )
{

}

_id_BCFF( var_0, var_1, var_2, var_3 )
{
    if ( getdvar( "#x38d6cec2aab7e1513" ) == "1" )
        return;
}

_id_9836( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = scripts\engine\_utility::_id_400E( var_0 );
    var_7._id_FF27["origin"] = var_1;
    var_7._id_FF27["angles"] = ( 0, 0, 0 );

    if ( isdefined( var_3 ) )
        var_7._id_FF27["angles"] = vectortoangles( var_3 - var_1 );

    var_7._id_FF27["delay"] = var_2;
}

_id_3F39()
{
    self._id_9834 = _func_019D( level._id_0BCC[self._id_FF27["fxid"]], self._id_FF27["delay"], self._id_FF27["origin"], 0, self._id_FF27["forward"], self._id_FF27["up"] );
    _id_3F3A();
}

_id_3F3A()
{
    self notify( "stop_loop" );

    if ( !isdefined( self._id_FF27["soundalias"] ) )
        return;

    if ( self._id_FF27["soundalias"] == "nil" )
        return;

    var_0 = 0;
    var_1 = undefined;

    if ( isdefined( self._id_FF27["stopable"] ) && self._id_FF27["stopable"] )
    {
        if ( isdefined( self._id_9834 ) )
            var_1 = "death";
        else
            var_1 = "stop_loop";
    }
    else if ( level._id_0BF2._id_D129 && isdefined( self._id_FF27["server_culled"] ) )
        var_0 = self._id_FF27["server_culled"];

    var_2 = self;

    if ( isdefined( self._id_9834 ) )
        var_2 = self._id_9834;

    var_3 = undefined;

    if ( level._id_3FD9 )
        var_3 = self;

    var_2 scripts\engine\_utility::_id_9823( self._id_FF27["soundalias"], self._id_FF27["origin"], self._id_FF27["angles"], var_0, var_1, var_3 );
}

_id_3F2B()
{
    self notify( "stop_loop" );

    if ( !isdefined( self._id_FF27["soundalias"] ) )
        return;

    if ( self._id_FF27["soundalias"] == "nil" )
        return;

    var_0 = undefined;
    var_1 = self;

    if ( isdefined( self._id_FF27["stopable"] ) && self._id_FF27["stopable"] || level._id_3FD9 )
    {
        if ( isdefined( self._id_9834 ) )
        {
            var_1 = self._id_9834;
            var_0 = "death";
        }
        else
            var_0 = "stop_loop";
    }

    var_1 thread scripts\engine\_utility::_id_9822( self._id_FF27["soundalias"], self._id_FF27["origin"], self._id_FF27["angles"], var_0, undefined, self._id_FF27["delay_min"], self._id_FF27["delay_max"] );
}

_id_9838()
{
    waitframe;

    if ( isdefined( self._id_609A ) )
        level waittill( "start fx" + self._id_609A );

    for (;;)
    {
        _id_3F39();

        if ( isdefined( self._id_F224 ) )
            thread _id_9837( self._id_F224 );

        if ( isdefined( self._id_609B ) )
            level waittill( "stop fx" + self._id_609B );
        else
            return;

        if ( isdefined( self._id_9834 ) )
            self._id_9834 delete();

        if ( isdefined( self._id_609A ) )
        {
            level waittill( "start fx" + self._id_609A );
            continue;
        }

        return;
    }
}

_id_9837( var_0 )
{
    self endon( "death" );
    wait(var_0);
    self._id_9834 delete();
}

_id_72AB( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    thread _id_72AC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
}

_id_72AC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    level endon( "stop all gunfireloopfx" );
    waitframe;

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
    var_15 = _func_020B( level._id_0BCC[var_0], var_1 );

    if ( !level._id_3FD9 )
        var_15 _meth_845C();

    for (;;)
    {
        var_16 = var_13 + randomint( var_14 );

        for ( var_17 = 0; var_17 < var_16; var_17++ )
        {
            _func_024F( var_15 );
            wait(var_11 + randomfloat( var_12 ));
        }

        wait(var_9 + randomfloat( var_10 ));
    }
}

_id_3F7D()
{
    if ( !_id_103A7( self._id_FF27["fxid"] ) )
        return;

    self._id_9834 = _func_020B( level._id_0BCC[self._id_FF27["fxid"]], self._id_FF27["origin"], self._id_FF27["forward"], self._id_FF27["up"] );
    _func_024F( self._id_9834, self._id_FF27["delay"] );

    if ( !level._id_3FD9 )
        self._id_9834 _meth_845C();

    _id_3F3A();
}

_id_103A7( var_0 )
{
    if ( isdefined( level._id_0BCC[var_0] ) )
        return 1;

    if ( !isdefined( level._id_0C65 ) )
        level._id_0C65 = [];

    level._id_0C65[self._id_FF27["fxid"]] = var_0;
    _id_103A8( var_0 );
    return 0;
}

_id_103A8( var_0 )
{
    level notify( "verify_effects_assignment_print" );
    level endon( "verify_effects_assignment_print" );
    waitframe;
    var_1 = _func_007A( level._id_0C65 );

    foreach ( var_3 in var_1 )
    {

    }
}

_id_AAD2()
{
    waitframe;

    if ( self._id_FF27["delay"] > 0 )
        wait(self._id_FF27["delay"]);

    [[ level._id_6016["create_triggerfx"] ]]();
}

_id_100E()
{
    if ( !scripts\common\utility::issp() && getdvar( "#x3ae2cde154e196de" ) == "" )
        return;

    if ( !isdefined( level._id_0BF2._id_C096 ) )
    {
        level._id_0BF2._id_C096 = 1;
        level thread _id_C094();
    }

    if ( !isdefined( level._id_0BF2._id_C093 ) )
        level._id_0BF2._id_C093 = [];

    level._id_0BF2._id_C093[level._id_0BF2._id_C093.size] = self;
    self._id_A47A = 3000;
}

_id_C094()
{
    if ( !scripts\common\utility::issp() )
    {
        if ( getdvar( "#x3ae2cde154e196de" ) == "on" )
            scripts\engine\_utility::_id_5C24( "createfx_started" );
    }

    level._id_0BF2._id_C095 = [];
    var_0 = 256;

    for (;;)
    {
        level waittill( "code_damageradius", var_1, var_0, var_2, var_3, var_4 );
        var_5 = _id_E025( var_2, var_0 );

        foreach ( var_8, var_7 in var_5 )
            var_7 thread _id_B2A9( var_8, var_4 );
    }
}

_id_FFD8( var_0 )
{
    return ( var_0[0], var_0[1], 0 );
}

_id_E025( var_0, var_1 )
{
    var_2 = [];
    var_3 = gettime();

    foreach ( var_5 in level._id_0BF2._id_C093 )
    {
        if ( var_5._id_A47A > var_3 )
            continue;

        var_6 = var_5._id_FF27["reactive_radius"] + var_1;
        var_6 *= var_6;

        if ( distancesquared( var_0, var_5._id_FF27["origin"] ) < var_6 )
            var_2[var_2.size] = var_5;
    }

    foreach ( var_5 in var_2 )
    {
        var_9 = _id_FFD8( var_5._id_FF27["origin"] - level._id_032F.origin );
        var_10 = _id_FFD8( var_0 - level._id_032F.origin );
        var_11 = vectornormalize( var_9 );
        var_12 = vectornormalize( var_10 );
        var_5._id_4E80 = _func_025B( var_11, var_12 );
    }

    for ( var_14 = 0; var_14 < var_2.size - 1; var_14++ )
    {
        for ( var_15 = var_14 + 1; var_15 < var_2.size; var_15++ )
        {
            if ( var_2[var_14]._id_4E80 > var_2[var_15]._id_4E80 )
            {
                var_16 = var_2[var_14];
                var_2[var_14] = var_2[var_15];
                var_2[var_15] = var_16;
            }
        }
    }

    foreach ( var_5 in var_2 )
    {
        var_5.origin = undefined;
        var_5._id_4E80 = undefined;
    }

    for ( var_14 = 4; var_14 < var_2.size; var_14++ )
        var_2[var_14] = undefined;

    return var_2;
}

_id_B2A9( var_0, var_1 )
{
    if ( self._id_FF27["fxid"] != "No FX" )
        _func_019A( level._id_0BCC[self._id_FF27["fxid"]], self._id_FF27["origin"], self._id_FF27["forward"], self._id_FF27["up"] );

    if ( self._id_FF27["soundalias"] == "nil" )
        return;

    var_2 = _id_66F3();

    if ( !isdefined( var_2 ) )
        return;

    self._id_A47A = gettime() + 3000;
    var_2.origin = self._id_FF27["origin"];
    var_2._id_8679 = 1;

    if ( !isdefined( var_1 ) )
        var_1 = 0.0;

    wait(var_0 * randomfloatrange( 0.05, 0.1 ) + var_1);

    if ( scripts\common\utility::issp() )
    {
        var_2 _meth_827B( self._id_FF27["soundalias"], "sounddone" );
        var_2 waittill( "sounddone" );
    }
    else
    {
        var_2 _meth_827B( self._id_FF27["soundalias"] );
        wait 2;
    }

    wait 0.1;
    var_2._id_8679 = 0;
}

_id_66F3()
{
    foreach ( var_1 in level._id_0BF2._id_C095 )
    {
        if ( !var_1._id_8679 )
            return var_1;
    }

    if ( level._id_0BF2._id_C095.size < 4 )
    {
        var_1 = spawn( "script_origin", ( 0, 0, 0 ) );
        var_1._id_8679 = 0;
        level._id_0BF2._id_C095[level._id_0BF2._id_C095.size] = var_1;
        return var_1;
    }

    return undefined;
}

_id_B842( var_0, var_1, var_2, var_3 )
{
    _func_019A( var_0, var_1, var_2, var_3 );
}

_id_CE72()
{
    level._id_EA73 = scripts\engine\_utility::_id_6D9A( "struct_fx", "targetname" );

    foreach ( var_1 in level._id_EA73 )
    {
        if ( !scripts\common\utility::issp() || !isdefined( var_1._id_CD64 ) )
            _id_B2EB( var_1 );
    }
}

_id_B2EB( var_0 )
{
    if ( isdefined( var_0._id_CD65 ) && isdefined( level._id_0BCC[var_0._id_CD65] ) )
    {
        if ( !isdefined( var_0.angles ) )
            var_0.angles = ( 0, 0, 0 );

        var_0._id_605B = _func_020B( level._id_0BCC[var_0._id_CD65], var_0.origin, anglestoforward( var_0.angles ), _func_0010( var_0.angles ) );

        if ( isdefined( var_0._id_CCFD ) && isdefined( var_0._id_CCFB ) )
            _func_024F( var_0._id_605B, randomfloat( var_0._id_CCFD, var_0._id_CCFB ) / 1000 );
        else if ( isdefined( var_0._id_0393 ) )
            _func_024F( var_0._id_605B, var_0._id_0393 / 1000 );
        else
            _func_024F( var_0._id_605B, -0.004 );
    }

    if ( isdefined( var_0._id_CE4B ) )
    {
        var_0._id_D8F9 = spawn( "script_origin", var_0.origin );
        var_0._id_D8F9.angles = var_0.angles;

        if ( _func_0206( var_0._id_CE4B ) )
            var_0._id_D8F9 _meth_8276( var_0._id_CE4B );
        else
            var_0._id_D8F9 _meth_827B( var_0._id_CE4B );
    }
}

_id_E8E7( var_0 )
{
    var_0._id_605B delete();

    if ( isdefined( var_0._id_D8F9 ) )
        var_0._id_D8F9 delete();
}

_id_EA74( var_0 )
{
    return isdefined( var_0._id_605B );
}

_id_EA75( var_0 )
{
    return !isdefined( var_0._id_605B );
}

_id_103B9( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );

    if ( !isdefined( var_3 ) )
        var_3 = spawnstruct();

    if ( isdefined( var_3._id_532F ) )
        self endon( var_3._id_532F );

    if ( !isdefined( var_3._id_295C ) )
        var_3._id_295C = 1;

    if ( !isdefined( var_3._id_295E ) )
        var_3._id_295E = -1;

    if ( !isdefined( var_3._id_295D ) )
        var_3._id_295D = 1;

    if ( !isdefined( var_3._id_295F ) )
        var_3._id_295F = -1;

    if ( !isdefined( var_3._id_2960 ) )
        var_3._id_2960 = 1;

    if ( !isdefined( var_3._id_295B ) )
        var_3._id_295B = -1;

    if ( !isdefined( var_3._id_F3C8 ) )
        var_3._id_F3C8 = 500;

    if ( !isdefined( var_3._id_F3CD ) )
        var_3._id_F3CD = ( 0, 0, -1 );
    else
        var_3._id_F3CD = vectornormalize( var_3._id_F3CD );

    var_4 = var_3._id_F3CD * var_3._id_F3C8;

    if ( !isdefined( var_3._id_7D4E ) )
    {
        if ( isdefined( self._id_04DE ) )
            var_3._id_7D4D = 0.866;
        else
            var_3._id_7D4D = 0.5;
    }
    else
        var_3._id_7D4D = _func_004B( var_3._id_7D4E );

    if ( !isdefined( var_3._id_412A ) )
        var_3._id_412A = 1000;

    if ( !isdefined( var_3._id_1D7C ) )
        var_3._id_1D7C = 1;

    var_5 = 1 / var_1;
    var_6 = int( max( level._id_5F3A / var_5, 1.0 ) );
    var_5 = level._id_5F3A * int( max( var_5 / level._id_5F3A, 1.0 ) );

    for (;;)
    {
        if ( self _meth_86A9( level._id_032F _meth_8132(), anglestoforward( level._id_032F _meth_816B() ), 40, var_3._id_412A ) )
        {
            for ( var_8 = 0; var_8 < var_6; var_8++ )
            {
                var_9 = randomfloatrange( var_3._id_295E, var_3._id_295C );
                var_10 = randomfloatrange( var_3._id_295F, var_3._id_295D );
                var_11 = randomfloatrange( var_3._id_295B, var_3._id_2960 );
                var_12 = self _meth_8174( var_9, var_10, var_11 );
                var_13 = var_12 - var_4;
                var_12 += var_4;
                var_14 = scripts\engine\_trace::_id_C051( var_13, var_12 );
                var_15 = ( 1, 0, 0 );

                if ( isdefined( var_14["entity"] ) && var_14["entity"] == self )
                {
                    var_16 = _func_025B( var_3._id_F3CD, var_14["normal"] ) * -1;

                    if ( var_16 >= var_3._id_7D4D )
                    {
                        if ( _func_0106( var_0 ) )
                            var_17 = var_0[randomintrange( 0, var_0.size )];
                        else
                            var_17 = var_0;

                        thread _id_0DC1( var_17, var_2, var_14["position"], var_14["normal"], var_3._id_1D7C );
                        var_15 = ( 0, 1, 1 );
                    }
                }
            }
        }

        wait(var_5);
    }
}

_id_0DC1( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( self ) )
        return;

    if ( !var_4 )
    {
        _func_019A( scripts\engine\_utility::_id_6A5F( var_0 ), var_2, var_3 );
        return;
    }

    var_5 = scripts\engine\_utility::_id_E20F();
    var_5.origin = var_2;
    var_5.angles = vectortoangles( var_3 );
    var_5 _meth_820B( self, "tag_origin" );
    waitframe;
    _func_019B( scripts\engine\_utility::_id_6A5F( var_0 ), var_5, "tag_origin" );
    wait(var_1);
    var_5 delete();
}
