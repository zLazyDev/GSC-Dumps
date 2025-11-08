
_id_21FD()
{
    _id_04B0::_id_2618();
    _id_04B0::_id_2617();
    level._id_395B = _func_007D( "fx/explosions/sniper_incendiary" );
    level._id_252A["heli_sniper"] = ::_id_3F6C;
}

_id_3F6C( var_0, var_1 )
{
    var_2 = _id_1C83( self._id_01A8 );
    var_3 = _id_1C81( self._id_01A8 );

    if ( !_func_0012( level._id_073D ) || !_func_0012( var_2 ) || !_func_0012( var_3 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE_IN_LEVEL" );
        return 0;
    }

    if ( _func_0012( level._id_0ECD ) || _func_0012( level._id_2606 ) )
    {
        self _meth_80CA( &"KILLSTREAKS_AIR_SPACE_TOO_CROWDED" );
        return 0;
    }

    if ( _id_0454::_id_11AC() >= _id_0454::_id_27F4() || level._id_1889 >= _id_0454::_id_27F4() )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_VEHICLES" );
        return 0;
    }

    var_4 = _id_110F( self, var_2, var_1, var_0 );

    if ( !_func_0012( var_4 ) )
        return 0;

    thread _id_20AD( var_4, var_1 );
    return 1;
}

_id_1C83( var_0 )
{
    var_1 = undefined;
    var_2 = 999999;
    var_3 = level._id_073E;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = _func_0055( var_4._id_01A8, var_0 );

        if ( var_5 < var_2 )
        {
            var_1 = var_4;
            var_2 = var_5;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_110F( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00DF( "airstrikeheight", "targetname" );
    var_5 = var_4._id_01A8[2];
    var_6 = var_1._id_01A8;
    var_7 = var_1._id_01A8;
    var_8 = var_7 + _func_0065( var_1._id_002F ) * -12000;
    var_9 = _id_1C83( var_0._id_01A8 );
    var_10 = _func_0060( var_9._id_01A8 );
    var_11 = _func_0066( self._id_002F );
    var_12 = var_9._id_01A8;
    var_13 = _func_00E4( var_0, var_12, var_11, "attack_littlebird_mp", level._id_26AD );

    if ( !_func_0012( var_13 ) )
        return;

    var_13 _id_04AE::_id_06CE( "lbSniper" );
    var_13 thread _id_04AE::_id_31DB( "lbSniper" );
    var_13._id_266D = var_3;
    var_13._id_00E3 = var_11;
    var_13._id_2D36 = var_12;
    var_13._id_2D32 = var_7;
    var_13._id_2D31 = var_8;
    var_13._id_19A2 = var_5;
    var_13._id_2C41 = var_1._id_01A8;
    var_13._id_2D90 = var_13._id_2C41 + ( 0, 0, 300 );
    var_13._id_211E = var_13._id_2C41 + ( 0, 0, 600 );
    var_13._id_19F8 = var_11[1];
    var_13._id_0A33 = var_11[1] + 180;

    if ( var_13._id_0A33 > 360 )
        var_13._id_0A33 -= 360;

    var_13._id_20C3 = "littlebird";
    var_13._id_208B = "littlebird";
    var_13._id_26E4 = var_6;
    var_13._id_07D5 = 1;
    var_13._id_09B7 = _func_00E7( var_13, level._id_201F, level._id_201E );
    var_13._id_23C3 = 0;
    var_13._id_0163 = level._id_205B;
    var_13 thread _id_04AE::_id_203A();
    var_13 thread _id_04AE::_id_2026( "heli_sniper" );
    var_13 thread _id_20A8();
    var_13 thread _id_20A2( var_2 );
    var_13._id_01AB = var_0;
    var_13._id_0278 = var_0._id_0278;
    var_13 thread _id_263B();
    var_13._id_0217 = 100;
    var_13._id_19C4 = 40;
    var_13 _meth_8177( 1 );
    var_13 _meth_8198( 45, 45 );
    var_13 _meth_8187( var_13._id_0217, 100, 40 );
    var_13 _meth_8196( 120, 60 );
    var_13 _meth_819C( 10, 10, 60 );
    var_13 _meth_81A3( 512 );
    var_13._id_250E = 0;
    var_13._id_3C23 = "heli_sniper";
    var_13._id_07CA = 0;
    var_13._id_2CD6 = 0;
    return var_13;
}

_id_1C5C( var_0 )
{
    self endon( "death" );
    self endon( "crashing" );
    self endon( "helicopter_removed" );
    self endon( "heightReturned" );
    var_1 = _func_00DF( "airstrikeheight", "targetname" );

    if ( _func_0012( var_1 ) )
        var_2 = var_1._id_01A8[2];
    else if ( _func_0012( level._id_075D ) )
        var_2 = 850 * level._id_075D;
    else
        var_2 = 850;

    var_3 = _func_0030( self._id_01A8, self._id_01A8 - ( 0, 0, 10000 ), 0, self );
    var_4 = var_3["position"][2];
    var_5 = 0;
    var_6 = 0;

    for ( var_7 = 0; var_7 < 30; var_7++ )
    {
        wait 0.05;
        var_8 = var_7 % 8;
        var_9 = var_7 * 7;

        switch ( var_8 )
        {
            case 0:
                var_5 = var_9;
                var_6 = var_9;
                break;
            case 1:
                var_5 = var_9 * -1;
                var_6 = var_9 * -1;
                break;
            case 2:
                var_5 = var_9 * -1;
                var_6 = var_9;
                break;
            case 3:
                var_5 = var_9;
                var_6 = var_9 * -1;
                break;
            case 4:
                var_5 = 0;
                var_6 = var_9 * -1;
                break;
            case 5:
                var_5 = var_9 * -1;
                var_6 = 0;
                break;
            case 6:
                var_5 = var_9;
                var_6 = 0;
                break;
            case 7:
                var_5 = 0;
                var_6 = var_9;
                break;
            default:
                break;
        }

        var_10 = _func_0030( var_0 + ( var_5, var_6, 1000 ), var_0 - ( var_5, var_6, 10000 ), 1, self );

        if ( var_10["position"][2] + 145 > var_4 )
            var_4 = var_10["position"][2] + 145;
    }

    return var_4;
}

_id_1DB8()
{
    var_0 = _func_003D( 0, self._id_11B9._id_2A5B.size );
    return self._id_11B9._id_2A5B[var_0];
}

_id_1C7C( var_0 )
{
    var_1 = undefined;
    var_2 = _func_0056( self._id_11B9._id_01A8, var_0 );
    var_3 = var_2;
    var_4 = [];
    var_5 = self._id_11B9._id_2A5B;

    for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
    {
        var_6 = var_5[var_8];
        var_7 = _func_0056( var_6._id_01A8, var_0 );

        if ( var_7 < var_2 && var_7 < var_3 )
        {
            var_4[var_4.size] = var_6;
            var_1 = var_6;
            var_3 = var_7;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_1 ) )
        return self._id_11B9;
    else if ( var_4.size > 0 )
        return var_4[var_4.size - 1];
    else
        return var_4[var_4.size];
}

_id_1C5F()
{
    var_0 = [];
    var_1 = 999999999;
    var_2 = undefined;
    var_3 = _func_00E0( "mp_airsupport", "classname" );
    var_4 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( !_id_0454::_id_2430( var_5 ) )
            continue;

        if ( var_5._id_0278 == self._id_0278 )
            continue;

        if ( var_5._id_0278 == "spectator" )
            continue;

        var_0[var_0.size] = var_5;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_7 = var_3;

    for ( var_13 = _func_00B7( var_7 ); _func_0012( var_13 ); var_13 = _func_00B8( var_7, var_13 ) )
    {
        var_8 = var_7[var_13];
        var_8._id_1726 = 0;
        var_9 = var_0;

        for ( var_12 = _func_00B7( var_9 ); _func_0012( var_12 ); var_12 = _func_00B8( var_9, var_12 ) )
        {
            var_10 = var_9[var_12];
            var_11 = _func_0057( var_10._id_01A8, var_8._id_01A8 );

            if ( var_11 < 1048576 )
            {
                if ( _func_0031( var_10._id_01A8, var_8._id_01A8, 0, var_10 ) )
                    var_8._id_1726++;

                wait 0.05;
            }
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 1 )

        if ( !_func_0012( var_2 ) || var_2._id_1726 < var_8._id_1726 )
            var_2 = var_8;
    }

    __asm_var_clear( 6 )
    __asm_var_clear( 0 )
    return var_2._id_01A8;
}

_id_1C80( var_0 )
{
    var_1 = undefined;

    if ( !_func_0012( self._id_11B9._id_34BE ) || self._id_11B9._id_34BE != "pickupNode" )
        var_2 = _func_0056( self._id_11B9._id_01A8, var_0 ) + 6000;
    else
        var_2 = _func_0056( self._id_11B9._id_01A8, var_0 );

    var_3 = var_2;
    var_4 = self._id_11B9._id_2A5B;

    for ( var_7 = _func_00B7( var_4 ); _func_0012( var_7 ); var_7 = _func_00B8( var_4, var_7 ) )
    {
        var_5 = var_4[var_7];

        if ( _func_0012( var_5._id_34BE ) && var_5._id_34BE == "pickupNode" )
            var_6 = _func_0056( var_5._id_01A8, var_0 );
        else
            var_6 = _func_0056( var_5._id_01A8, var_0 ) + 700;

        if ( var_6 < var_2 && var_6 < var_3 )
        {
            var_1 = var_5;
            var_3 = var_6;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( !_func_0012( var_1 ) )
        return self._id_11B9;
    else if ( _func_0056( self._id_11B9._id_01A8, var_0 ) < var_3 && ( _func_0012( self._id_11B9._id_34BE ) && self._id_11B9._id_34BE == "pickupNode" ) )
        return self._id_11B9;
    else
        return var_1;
}

_id_20AD( var_0, var_1 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    var_0 endon( "crashing" );
    var_0 endon( "owner_disconnected" );
    var_0 endon( "owner_death" );
    var_2 = _id_1C83( self._id_01A8 );

    if ( _func_0012( var_2._id_002F ) )
        var_3 = var_2._id_002F;
    else
        var_3 = ( 0, 0, 0 );

    var_4 = _id_049E::_id_1CC8( self._id_01A8 );
    var_5 = _id_1C81( self._id_01A8 );
    var_6 = _func_0066( self._id_002F );
    var_7 = var_5._id_01A8 * ( 1, 1, 0 ) + ( 0, 0, 1 ) * var_4 + var_6 * -100;
    var_0._id_3D70 = var_7;
    var_0._id_11B9 = var_5;
    thread _id_29CA( var_0 );
    var_0 _meth_8196( 1, 1, 1, 0.1 );
    var_0 notify( "picked_up_passenger" );
    var_0 _meth_8187( var_0._id_0217, 100, 40 );
    self._id_2C43 = 1;
    var_0 endon( "owner_death" );
    var_0 thread _id_263A();
    var_0 thread _id_303E();
    var_0 _meth_81A4( self._id_01A8 + ( 0, 0, 1000 ), 1 );
    var_0 thread _id_209F();
    var_0 waittill( "near_goal" );
    var_0 thread _id_20AC();
    wait 90;
    var_0 notify( "dropping" );
    var_0 thread _id_20BC();
    var_0 waittill( "at_dropoff" );
    var_0 _meth_8187( 60 );
    var_0 _meth_8196( 180, 180, 180, 0.3 );
    wait 1;
    thread _id_374E();
    self _meth_8011();
    self _meth_8137( 1 );
    self _meth_806B( "stand" );
    self._id_2C43 = 0;
    self _meth_80F1( "iw5_barrettexp_mp_barrettscope" );
    self _meth_8118();
    self _meth_80F7( _id_0362::_id_1D1D() );
    wait 1;
    var_0 thread _id_20AB();
}

_id_29CA( var_0 )
{
    self endon( "disconnect" );
    self _meth_8147( "black_bw", 0.5 );
    var_1 = _id_0362::_id_4365( 0.5, "death" );
    _id_047D::_id_43A9();

    if ( var_1 == "death" )
        thread _id_04B6::_id_0F48( 1.0 );

    var_0 _id_0974();
    var_0 _id_1E97();

    if ( var_1 != "disconnect" )
    {
        thread _id_04B6::_id_0F48( 1.0, 0.75 );

        if ( self._id_0278 == "spectator" )
            return "fail";
    }
}

_id_209F()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "leaving" );
    self._id_01AB endon( "death" );
    var_0 = self._id_01A8 + _func_0065( self._id_01AB._id_002F ) * 1000;
    self._id_270D = _func_002D( "script_origin", var_0 );
    self _meth_81AE( self._id_270D );
    self _meth_8196( 360, 120 );

    for (;;)
    {
        wait 0.25;
        var_0 = self._id_01A8 + _func_0065( self._id_01AB._id_002F ) * 1000;
        self._id_270D._id_01A8 = var_0;
    }
}

_id_0974()
{
    self._id_01AB notify( "force_cancel_sentry" );
    self._id_01AB notify( "force_cancel_ims" );
    self._id_01AB notify( "cancel_carryRemoteUAV" );
    wait 0.05;
    self._id_01AB _meth_8103( self _meth_806F( "TAG_PLAYER_ATTACH_LEFT" ) + ( 30, 0, 0 ) );
    self._id_01AB _meth_8015( self, "TAG_PLAYER_ATTACH_LEFT", 0, 0, 120, 10, 70, 1 );
    self._id_01AB _meth_806B( "crouch" );
    self._id_01AB _meth_8137( 0 );
    thread _id_3112();
    self._id_2CD6 = 1;
    self notify( "boarded" );
    self._id_01AB._id_0ECD = self;
}

_id_1DF9( var_0 )
{
    var_1 = undefined;
    var_2 = 999999;
    var_3 = [];

    for ( var_4 = level._id_2057[0]; _func_0012( var_4._id_0275 ); var_4 = var_5 )
    {
        var_5 = _func_00DF( var_4._id_0275, "targetname" );
        var_6 = 0;

        for ( var_7 = 0; var_7 < var_3.size; var_7++ )
        {
            if ( var_5._id_0277 == var_3[var_7] )
            {
                var_6 = 1;
                break;
            }
        }

        if ( var_6 == 1 )
            break;

        var_8 = _func_0055( var_0, var_5._id_01A8 );

        if ( var_8 < var_2 )
        {
            var_1 = var_5;
            var_2 = var_8;
        }

        var_3[var_3.size] = var_5._id_0277;
    }

    if ( _func_0012( var_1 ) )
        return _func_00DF( var_1._id_0275, "targetname" );
    else
        return level._id_2057[0];
}

_id_20BC()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "owner_disconnected" );
    self endon( "owner_death" );
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    self _meth_81A4( self._id_01A8 + ( 0, 0, 1000 ), 1 );
    self waittill( "goal" );
    var_3 = level._id_073D;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];

        if ( !_func_0012( var_4._id_34BE ) || var_4._id_34BE != "pickupNode" )
            continue;

        var_5 = _func_0057( var_4._id_01A8, self._id_01A8 );

        if ( !_func_0012( var_2 ) || var_5 < var_2 )
        {
            var_1 = var_4;
            var_2 = var_5;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    var_7 = var_1._id_01A8 * ( 1, 1, 0 );
    var_7 += ( 0, 0, self._id_01A8[2] );
    self _meth_81A4( var_7, 1 );
    var_8 = _id_1C5C( var_7 );
    var_9 = var_7 * ( 1, 1, 0 );
    var_10 = var_9 + ( 0, 0, var_8 );
    self waittill( "goal" );
    self._id_29B9 = 0;
    self _meth_81A4( var_10 + ( 0, 0, 200 ), 1 );
    self waittill( "goal" );
    self._id_29B9 = 1;
    self notify( "at_dropoff" );
}

_id_20AC()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "dropping" );
    self _meth_8187( 60, 45, 20 );
    self _meth_81A3( 8 );

    for (;;)
    {
        var_0 = self._id_01AB _meth_80EE();

        if ( var_0[0] >= 0.15 || var_0[1] >= 0.15 || var_0[0] <= -0.15 || var_0[1] <= -0.15 )
            thread manualmove( var_0 );

        wait 0.05;
    }
}

manualmove( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "dropping" );
    self notify( "manualMove" );
    self endon( "manualMove" );
    var_1 = _func_0066( self._id_01AB._id_002F ) * ( 250 * var_0[0] );
    var_2 = _func_0065( self._id_01AB._id_002F ) * ( 250 * var_0[1] );
    var_3 = var_1 + var_2;
    var_4 = self._id_01A8 + var_3;
    var_5 = ( 0, 0, 2500 );
    var_6 = var_4 + ( _id_0454::_id_1CDF() + var_5 );
    var_7 = var_4 + _id_0454::_id_1CDF() - var_5;
    var_8 = _func_0030( var_6, var_7, 0, 0, 0, 0, 1 );

    if ( _func_0012( var_8["entity"] ) && var_8["normal"][2] > 0.1 )
        var_4 = var_8["position"] - _id_0454::_id_1CDF() + ( 0, 0, 128 );

    self _meth_81A4( var_4, 1 );
    self waittill( "goal" );
}

_id_20AB()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self notify( "end_disconnect_check" );
    self notify( "end_death_check" );
    self notify( "leaving" );

    if ( _func_0012( self._id_2544 ) )
        self._id_2544 _meth_802B();

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    if ( _func_0012( self._id_3FBC ) )
        self._id_3FBC _meth_802B();

    if ( _func_0012( self._id_29F9 ) )
        self._id_29F9 _id_0480::_id_1382();

    if ( _func_0012( self._id_3CE3 ) )
        self._id_3CE3 _id_0480::_id_1382();

    if ( _func_0012( self._id_29C7 ) )
        self._id_29C7 _id_0480::_id_1382();

    self _meth_81AF();
    self _meth_8196( 220, 220, 220, 0.3 );
    self _meth_8187( 120, 60 );
    self _meth_81A4( self._id_01A8 + ( 0, 0, 1200 ), 1 );
    self waittill( "goal" );
    self _meth_81A4( self._id_2D32, 1 );
    self waittill( "goal" );
    self _meth_81A4( self._id_2D31, 1 );
    self _meth_8187( 300, 75 );
    self._id_263C = 1;

    if ( _func_0012( level._id_2606 ) && level._id_2606 == self )
        level._id_2606 = undefined;

    self waittill( "goal" );
    self notify( "delete" );
    self _meth_802B();
}

_id_20A8()
{
    self endon( "death" );
    self endon( "leaving" );
    self endon( "crashing" );
    self._id_11BA = "ok";
    self._id_25E5 = "ok";
    self _meth_8324( 3 );
    var_0 = 3;
    self _meth_8324( var_0 );

    for (;;)
    {
        if ( self._id_008D >= self._id_0163 * 0.33 && var_0 == 3 )
        {
            var_0 = 2;
            self _meth_8324( var_0 );
            self._id_11BA = "light smoke";
            _func_007F( level._id_0ECE["damage"]["light_smoke"], self, "tag_origin" );
        }
        else if ( self._id_008D >= self._id_0163 * 0.66 && var_0 == 2 )
        {
            var_0 = 1;
            self _meth_8324( var_0 );
            self._id_11BA = "heavy smoke";
            _func_0080( level._id_0ECE["damage"]["light_smoke"], self, "tag_origin" );
            _func_007F( level._id_0ECE["damage"]["heavy_smoke"], self, "tag_origin" );
        }
        else if ( self._id_008D > self._id_0163 )
        {
            var_0 = 0;
            self _meth_8324( var_0 );
            _func_0080( level._id_0ECE["damage"]["heavy_smoke"], self, "tag_origin" );
            thread _id_04AF::_id_20A3();
            self notify( "crashing" );
            break;
        }

        wait 0.05;
    }
}

_id_20A2( var_0 )
{
    level endon( "game_ended" );
    self endon( "leaving" );
    self waittill( "death" );

    if ( _func_0012( self._id_2544 ) )
        self._id_2544 _meth_802B();

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    if ( _func_0012( self._id_3FBC ) )
        self._id_3FBC _meth_802B();

    if ( _func_0012( self._id_29F9 ) )
        self._id_29F9 _id_0480::_id_1382();

    if ( _func_0012( self._id_3CE3 ) )
        self._id_3CE3 _id_0480::_id_1382();

    if ( _func_0012( self._id_29C7 ) )
        self._id_29C7 _id_0480::_id_1382();

    if ( _func_0012( self._id_01AB ) && _func_00E5( self._id_01AB ) && self._id_2CD6 == 1 )
    {
        self._id_01AB _meth_8011();

        if ( _func_0012( self._id_41B8 ) )
            _func_008C( self._id_01AB._id_01A8, 200, 600, 600, self._id_41B8 );
        else
            _func_008C( self._id_01AB._id_01A8, 200, 600, 600 );
    }
}

_id_374E()
{
    if ( !_id_0454::_id_0536( "specialty_falldamage" ) )
    {
        level endon( "game_ended" );
        self endon( "death" );
        self endon( "disconnect" );
        _id_0454::_id_1EA8( "specialty_falldamage", 0 );
        wait 2;
        _id_0454::_id_057A( "specialty_falldamage" );
    }
}

_id_3112()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "dropping" );
    var_0 = 0;

    for (;;)
    {
        wait 0.05;

        if ( !_func_0012( self._id_01AB._id_2679 ) )
        {
            self._id_01AB _id_04CA::_id_36E0();
            var_0++;

            if ( var_0 > 2 )
                break;
        }
    }
}

_id_24E5()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self endon( "dropping" );

    for (;;)
    {
        if ( self._id_01AB _meth_806A() != "crouch" )
            self._id_01AB _meth_806B( "crouch" );

        wait 0.05;
    }
}

_id_1E97()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "dropping" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self._id_01AB _meth_80F0( "iw5_barrettexp_mp_barrettscope" );
    self._id_01AB _meth_80F8( "iw5_barrettexp_mp_barrettscope" );
    self._id_01AB _meth_8117();
    self._id_01AB _id_0454::_id_371F( 0, 100 );
    thread _id_3253();
}

_id_3253()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self._id_01AB endon( "dropping" );

    for (;;)
    {
        self._id_01AB waittill( "weapon_fired" );
        self._id_01AB _meth_80FB( "iw5_barrettexp_mp_barrettscope" );
    }
}

_id_303E()
{
    level endon( "game_ended" );
    self._id_01AB endon( "disconnect" );
    self endon( "dropping" );
    self endon( "death" );
    self endon( "crashing" );
    self._id_01AB waittill( "death" );
    self._id_01AB._id_2C43 = 0;
    self._id_2CD6 = 0;

    if ( _func_0012( self._id_01A8 ) )
        _func_0086( self._id_01A8, 200, 200, 1 );
}

_id_263B()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "end_disconnect_check" );
    self._id_01AB waittill( "disconnect" );
    self notify( "owner_disconnected" );
    thread _id_20AB();
}

_id_263A()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "crashing" );
    self endon( "end_death_check" );
    self._id_01AB waittill( "death" );
    self notify( "owner_death" );
    thread _id_20AB();
}

_id_0F3F( var_0 )
{
    level endon( "game_ended" );
    _id_0362::_id_435E( "leaving", "death", "crashing" );
    level._id_073F[level._id_01F0][var_0]["in_use"] = 0;
}

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( self._id_137D == 1 )
        return;

    if ( !_func_0012( var_1 ) || level._id_3D7E && var_1._id_0278 == self._id_0278 )
        return;

    if ( var_1 == self || var_1 == self._id_01AB )
        return;

    if ( _func_00F1( var_1 ) )
        var_1 _id_0471::_id_40C6( "lb" );

    if ( _func_0012( var_5 ) && var_5 == "emp_grenade_mp" )
        var_2 = self._id_0163 + 1;

    _id_04B6::_id_252B( var_1, var_5, self );
    self._id_008D += var_2;

    if ( self._id_008D >= self._id_0163 && ( level._id_3D7E && self._id_0278 != var_1._id_0278 || !level._id_3D7E ) )
    {
        self._id_137D = 1;
        var_12 = undefined;

        if ( _func_0012( var_1._id_01AB ) && ( !_func_0012( self._id_01AB ) || var_1._id_01AB != self._id_01AB ) )
            var_12 = var_1._id_01AB;
        else if ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB )
            var_12 = var_1;

        if ( !_func_0012( var_1._id_01AB ) && var_1._id_0061 == "script_vehicle" )
            var_12 = undefined;

        if ( _func_0012( var_1._id_0EF0 ) && var_1._id_0EF0 == "worldspawn" )
            var_12 = undefined;

        if ( _func_0012( var_12 ) )
        {
            self._id_41B8 = var_12;
            var_12 notify( "destroyed_helicopter" );
            var_12 notify( "destroyed_killstreak", var_5 );
            thread _id_0454::_id_3D8C( "callout_destroyed_helicopter", var_12 );
            var_12 thread _id_048D::_id_1EAD( "kill", 300, var_5, var_4 );
            var_12 thread _id_048D::_id_44DC( &"SPLASHES_DESTROYED_HELICOPTER" );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_12, var_2, var_4, var_5 );
        }
    }

    self _meth_8186( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_1C81( var_0 )
{
    var_1 = undefined;
    var_2 = 999999;
    var_3 = level._id_073D;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = _func_0055( var_4._id_01A8, var_0 );

        if ( var_5 < var_2 )
        {
            var_1 = var_4;
            var_2 = var_5;
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_29EC()
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_01AB endon( "death" );
    self._id_01AB endon( "disconnect" );
    self._id_01AB endon( "joined_team" );
    self._id_01AB endon( "joined_spectators" );
    self notify( "moveToPlayer" );
    self endon( "moveToPlayer" );
    self._id_231C = 1;
    self _meth_81A4( self._id_11B9._id_01A8, 1 );
    self waittill( "goal" );
    self._id_231C = 0;
    self notify( "hit_goal" );
}
