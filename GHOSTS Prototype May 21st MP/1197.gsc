
_id_0AEC( var_0, var_1, var_2 )
{
    var_3 = _func_00DF( "airstrikeheight", "targetname" );

    if ( _func_0012( var_3 ) )
        var_4 = var_3._id_01A8[2];
    else if ( _func_0012( level._id_075D ) )
        var_4 = 850 * level._id_075D;
    else
        var_4 = 850;

    var_2 *= ( 1, 1, 0 );
    var_5 = var_2 + ( 0, 0, var_4 );
    var_6 = _id_3A31( var_0, self, var_1, var_5 );
    var_6._id_2D32 = var_5;
    return var_6;
}

_id_1C88( var_0, var_1, var_2 )
{
    var_3 = 1200;
    var_4 = _id_3E45( var_0, var_1 );
    var_5 = var_4 + var_3;

    if ( _func_0012( level._id_075D ) && var_5 < 850 * level._id_075D )
        var_5 = 950 * level._id_075D;

    var_5 += _func_003B( var_2 );
    return var_5;
}

_id_3A31( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_0060( var_3 - var_2 );

    if ( var_1._id_0278 == "allies" )
        var_5 = _func_00E4( var_1, var_2, var_4, "harrier_mp", "vehicle_av8b_harrier_jet_mp" );
    else
        var_5 = _func_00E4( var_1, var_2, var_4, "harrier_mp", "vehicle_av8b_harrier_jet_opfor_mp" );

    if ( !_func_0012( var_5 ) )
        return;

    var_5 _id_06CC();
    var_5 thread _id_31D9();
    var_5._id_0217 = 250;
    var_5._id_05DE = 175;
    var_5._id_010C = 3000;
    var_5._id_0163 = var_5._id_010C;
    var_5._id_0278 = var_1._id_0278;
    var_5._id_01AB = var_1;
    var_5 _meth_8177( 1 );
    var_5._id_01AB = var_1;
    var_5 thread _id_1FBA();
    var_5 _meth_8198( 0, 90 );
    var_5 _meth_8187( var_5._id_0217, var_5._id_05DE );
    var_5 thread _id_2F18();
    var_5 _meth_8324( 3 );
    var_5._id_2901 = 6;
    var_5._id_01BC["team"] = var_5._id_0278;
    var_5 _meth_819C( 50, 100, 50 );
    var_5 _meth_819A( 0.05 );
    var_5 _meth_8196( 45, 25, 25, 0.5 );
    var_5._id_12E0 = var_3;
    var_5._id_266D = var_0;
    var_5._id_120B = ::_id_0D8E;
    level._id_1FBE = _id_0362::_id_08FD( level._id_1FBE );
    level._id_1FBE[level._id_1FBE.size] = var_5;
    level._id_1FB7 = undefined;
    return var_5;
}

_id_12E1( var_0 )
{
    var_0 endon( "death" );
    var_0 thread _id_1FC0();
    var_0 _meth_81A4( var_0._id_2D32, 1 );
    var_0 thread _id_0F65( var_0._id_2D32 );
    var_0 waittill( "goal" );
    var_0 _id_3C09();
    var_0 _id_1744();
}

_id_0F65( var_0 )
{
    self endon( "goal" );
    self endon( "death" );

    for (;;)
    {
        if ( _func_0056( self._id_01A8, var_0 ) < 768 )
        {
            self _meth_8198( 45, 25 );
            break;
        }

        wait 0.05;
    }
}

_id_1744()
{
    self notify( "engageGround" );
    self endon( "engageGround" );
    self endon( "death" );
    thread _id_1FBC();
    thread _id_30B7();
    var_0 = self._id_12E0;
    self _meth_8187( 15, 5 );
    self _meth_81A4( var_0, 1 );
    self waittill( "goal" );
}

_id_1FBD()
{
    self endon( "death" );
    self _meth_8198( 0, 0 );
    self notify( "leaving" );
    _id_0CD4( 1 );
    self notify( "stopRand" );

    for (;;)
    {
        self _meth_8187( 35, 25 );
        var_0 = self._id_01A8 + _func_0066( ( 0, _func_003B( 360 ), 0 ) ) * 500;
        var_0 += ( 0, 0, 900 );
        var_1 = _func_0030( self._id_01A8, self._id_01A8 + ( 0, 0, 900 ), 0, self );

        if ( var_1["surfacetype"] == "none" )
            break;

        wait 0.1;
    }

    self _meth_81A4( var_0, 1 );
    thread _id_3B79();
    self waittill( "goal" );
    self _meth_82D3( "harrier_fly_away" );
    var_2 = _id_1D89();
    self _meth_8187( 250, 75 );
    self _meth_81A4( var_2, 1 );
    self waittill( "goal" );
    level._id_1FBE[level._id_1FBE.size - 1] = undefined;
    self notify( "harrier_gone" );
    thread _id_1FB9();
}

_id_1FB9()
{
    self _meth_802B();
}

_id_1FC0()
{
    self endon( "death" );
    _id_047D::_id_4349( 45 );
    _id_1FBD();
}

_id_30B7()
{
    self notify( "randomHarrierMovement" );
    self endon( "randomHarrierMovement" );
    self endon( "stopRand" );
    self endon( "death" );
    self endon( "acquiringTarget" );
    self endon( "leaving" );
    var_0 = self._id_12E0;

    for (;;)
    {
        var_1 = _id_1D4D( self._id_01A8 );
        self _meth_81A4( var_1, 1 );
        self waittill( "goal" );
        wait( _func_003D( 3, 6 ) );
        self notify( "randMove" );
    }
}

_id_1D4D( var_0, var_1 )
{
    self endon( "stopRand" );
    self endon( "death" );
    self endon( "acquiringTarget" );
    self endon( "leaving" );

    if ( !_func_0012( var_1 ) )
    {
        var_2 = [];
        var_3 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
        {
            var_4 = var_3[var_5];

            if ( var_4 == self )
                continue;

            if ( !level._id_3D7E || var_4._id_0278 != self._id_0278 )
                var_2[var_2.size] = var_4._id_01A8;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( var_2.size > 0 )
        {
            var_6 = _func_00C3( var_2 );
            var_7 = var_6[0];
            var_8 = var_6[1];
        }
        else
        {
            var_9 = level._id_2797;
            var_10 = level._id_2798 / 6 - 200;
            var_7 = _func_003E( var_9[0] - var_10, var_9[0] + var_10 );
            var_8 = _func_003E( var_9[1] - var_10, var_9[1] + var_10 );
        }

        var_11 = _id_1C88( var_7, var_8, 20 );
    }
    else if ( _id_0362::_id_0F7C() )
    {
        var_12 = self._id_01A8 - self._id_0AFB._id_01A8;
        var_7 = var_12[0];
        var_8 = var_12[1] * -1;
        var_11 = _id_1C88( var_7, var_8, 20 );
        var_13 = ( var_8, var_7, var_11 );

        if ( _func_0056( self._id_01A8, var_13 ) > 1200 )
        {
            var_8 *= 0.5;
            var_7 *= 0.5;
            var_13 = ( var_8, var_7, var_11 );
        }
    }
    else
    {
        if ( _func_0056( self._id_01A8, self._id_0AFB._id_01A8 ) < 200 )
            return;

        var_14 = self._id_002F[1];
        var_15 = ( 0, var_14, 0 );
        var_16 = self._id_01A8 + _func_0066( var_15 ) * _func_003D( 200, 400 );
        var_11 = _id_1C88( var_16[0], var_16[1], 20 );
        var_7 = var_16[0];
        var_8 = var_16[1];
    }

    for (;;)
    {
        var_17 = _id_3E46( var_7, var_8, var_11 );

        if ( var_17 != 0 )
            return var_17;

        var_7 = _func_003E( var_0[0] - 1200, var_0[0] + 1200 );
        var_8 = _func_003E( var_0[1] - 1200, var_0[1] + 1200 );
        var_11 = _id_1C88( var_7, var_8, 20 );
    }
}

_id_3E46( var_0, var_1, var_2 )
{
    self endon( "stopRand" );
    self endon( "death" );
    self endon( "acquiringTarget" );
    self endon( "leaving" );
    self endon( "randMove" );

    for ( var_3 = 1; var_3 <= 10; var_3++ )
    {
        switch ( var_3 )
        {
            case 1:
                var_4 = _func_0030( self._id_01A8, ( var_0, var_1, var_2 ), 0, self );
                break;
            case 2:
                var_4 = _func_0030( self _meth_806E( "tag_left_wingtip" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 3:
                var_4 = _func_0030( self _meth_806E( "tag_right_wingtip" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 4:
                var_4 = _func_0030( self _meth_806E( "tag_engine_left2" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 5:
                var_4 = _func_0030( self _meth_806E( "tag_engine_right2" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 6:
                var_4 = _func_0030( self _meth_806E( "tag_right_alamo_missile" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 7:
                var_4 = _func_0030( self _meth_806E( "tag_left_alamo_missile" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 8:
                var_4 = _func_0030( self _meth_806E( "tag_right_archer_missile" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 9:
                var_4 = _func_0030( self _meth_806E( "tag_left_archer_missile" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            case 10:
                var_4 = _func_0030( self _meth_806E( "tag_light_tail" ), ( var_0, var_1, var_2 ), 0, self );
                break;
            default:
                var_4 = _func_0030( self._id_01A8, ( var_0, var_1, var_2 ), 0, self );
        }

        if ( var_4["surfacetype"] != "none" )
            return 0;

        wait 0.05;
    }

    var_5 = ( var_0, var_1, var_2 );
    return var_5;
}

_id_3E45( var_0, var_1 )
{
    self endon( "death" );
    self endon( "acquiringTarget" );
    self endon( "leaving" );
    var_2 = -9999999;
    var_3 = 9999999;
    var_4 = -9999999;
    var_5 = self._id_01A8[2];
    var_6 = undefined;
    var_7 = undefined;

    for ( var_8 = 1; var_8 <= 5; var_8++ )
    {
        switch ( var_8 )
        {
            case 1:
                var_9 = _func_0030( ( var_0, var_1, var_5 ), ( var_0, var_1, var_4 ), 0, self );
                break;
            case 2:
                var_9 = _func_0030( ( var_0 + 20, var_1 + 20, var_5 ), ( var_0 + 20, var_1 + 20, var_4 ), 0, self );
                break;
            case 3:
                var_9 = _func_0030( ( var_0 - 20, var_1 - 20, var_5 ), ( var_0 - 20, var_1 - 20, var_4 ), 0, self );
                break;
            case 4:
                var_9 = _func_0030( ( var_0 + 20, var_1 - 20, var_5 ), ( var_0 + 20, var_1 - 20, var_4 ), 0, self );
                break;
            case 5:
                var_9 = _func_0030( ( var_0 - 20, var_1 + 20, var_5 ), ( var_0 - 20, var_1 + 20, var_4 ), 0, self );
                break;
            default:
                var_9 = _func_0030( self._id_01A8, ( var_0, var_1, var_4 ), 0, self );
        }

        if ( var_9["position"][2] > var_2 )
        {
            var_2 = var_9["position"][2];
            var_6 = var_9;
        }
        else if ( var_9["position"][2] < var_3 )
        {
            var_3 = var_9["position"][2];
            var_7 = var_9;
        }

        wait 0.05;
    }

    return var_2;
}

_id_2F18()
{
    self endon( "death" );
    wait 0.2;
    _func_007F( level._id_1A70, self, "tag_right_wingtip" );
    _func_007F( level._id_1A70, self, "tag_left_wingtip" );
    wait 0.2;
    _func_007F( level._id_1FB5, self, "tag_engine_right" );
    _func_007F( level._id_1FB5, self, "tag_engine_left" );
    wait 0.2;
    _func_007F( level._id_1FB5, self, "tag_engine_right2" );
    _func_007F( level._id_1FB5, self, "tag_engine_left2" );
    wait 0.2;
    _func_007F( level._id_0ECE["light"]["left"], self, "tag_light_L_wing" );
    wait 0.2;
    _func_007F( level._id_0ECE["light"]["right"], self, "tag_light_R_wing" );
    wait 0.2;
    _func_007F( level._id_0ECE["light"]["belly"], self, "tag_light_belly" );
    wait 0.2;
    _func_007F( level._id_0ECE["light"]["tail"], self, "tag_light_tail" );
}

_id_3C09()
{
    _func_0080( level._id_1A70, self, "tag_right_wingtip" );
    _func_0080( level._id_1A70, self, "tag_left_wingtip" );
}

_id_3B79()
{
    wait 3.0;

    if ( !_func_0012( self ) )
        return;

    _func_007F( level._id_1A70, self, "tag_right_wingtip" );
    _func_007F( level._id_1A70, self, "tag_left_wingtip" );
}

_id_1D8B( var_0 )
{
    var_1 = 100;
    var_2 = 15000;
    var_3 = 850;
    var_4 = _func_003C( 360 );
    var_5 = ( 0, var_4, 0 );
    var_6 = var_0 + _func_0066( var_5 ) * ( -1 * var_2 );
    var_6 += ( ( _func_003C( 2 ) - 1 ) * var_1, ( _func_003C( 2 ) - 1 ) * var_1, 0 );
    return var_6;
}

_id_1D89()
{
    var_0 = 150;
    var_1 = 15000;
    var_2 = 850;
    var_3 = self._id_002F[1];
    var_4 = ( 0, var_3, 0 );
    var_5 = self._id_01A8 + _func_0066( var_4 ) * var_1;
    return var_5;
}

_id_1910( var_0, var_1 )
{
    self endon( "leaving" );
    self endon( "stopfiring" );
    self endon( "explode" );
    self endon( "death" );
    self._id_0AFB endon( "death" );
    self._id_0AFB endon( "disconnect" );
    var_2 = _func_0020();
    var_3 = _func_0020();
    var_4 = 0;
    self _meth_81B0( "harrier_20mm_mp" );

    if ( !_func_0012( var_1 ) )
        var_1 = 50;

    for (;;)
    {
        if ( _id_242F( var_0 ) )
            break;
        else
            wait 0.25;
    }

    self _meth_81AB( self._id_0AFB, ( 0, 0, 50 ) );
    var_5 = 25;

    for (;;)
    {
        if ( var_5 == 25 )
            self _meth_82DE( "weap_cobra_20mm_fire_npc" );

        var_5--;
        self _meth_81B1( "tag_flash", self._id_0AFB, ( 0, 0, 0 ), 0.05 );
        wait 0.1;

        if ( var_5 <= 0 )
        {
            self _meth_8026();
            wait 1;
            var_5 = 25;
        }
    }
}

_id_242F( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( !_func_0012( var_0 ) )
        var_0 = 10;

    var_1 = _func_0066( self._id_002F );
    var_2 = self._id_0AFB._id_01A8 - self._id_01A8;
    var_1 *= ( 1, 1, 0 );
    var_2 *= ( 1, 1, 0 );
    var_2 = _func_005F( var_2 );
    var_1 = _func_005F( var_1 );
    var_3 = _func_005D( var_2, var_1 );
    var_4 = _func_0040( var_0 );

    if ( var_3 >= var_4 )
        return 1;
    else
        return 0;
}

_id_05EA( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( var_0.size == 1 )
        self._id_0AFB = var_0[0];
    else
        self._id_0AFB = _id_1C64( var_0 );

    _id_0A31( 0 );
    self notify( "acquiringTarget" );
    self _meth_81AB( self._id_0AFB );
    self _meth_81AE( self._id_0AFB );
    var_1 = _id_1D4D( self._id_01A8, 1 );
    self _meth_81A4( var_1, 1 );
    thread _id_444B();
    thread _id_444C();
    self _meth_81B0( "harrier_20mm_mp" );
    thread _id_1910();
}

_id_0A31( var_0 )
{
    self _meth_81A4( self._id_12E0, 1 );

    if ( _func_0012( var_0 ) && var_0 )
        self waittill( "goal" );
}

_id_44C0( var_0 )
{
    var_1 = _func_0030( self._id_01A8, var_0, 1, self );

    if ( var_1["position"] == var_0 )
        return 0;
    else
        return 1;
}

_id_444B()
{
    self notify( "watchTargetDeath" );
    self endon( "watchTargetDeath" );
    self endon( "newTarget" );
    self endon( "death" );
    self endon( "leaving" );
    self._id_0AFB waittill( "death" );
    thread _id_0CD4();
}

_id_444C( var_0 )
{
    self endon( "death" );
    self._id_0AFB endon( "death" );
    self._id_0AFB endon( "disconnect" );
    self endon( "leaving" );
    self endon( "newTarget" );
    var_1 = undefined;

    if ( !_func_0012( var_0 ) )
        var_0 = 1000;

    for (;;)
    {
        if ( !_id_2461( self._id_0AFB ) )
        {
            thread _id_0CD4();
            return;
        }

        if ( !_func_0012( self._id_0AFB ) )
        {
            thread _id_0CD4();
            return;
        }

        if ( self._id_0AFB _meth_8084( self._id_01A8, self ) < 1 )
        {
            if ( !_func_0012( var_1 ) )
                var_1 = _func_0020();

            if ( _func_0020() - var_1 > var_0 )
            {
                thread _id_0CD4();
                return;
            }
        }
        else
            var_1 = undefined;

        wait 0.25;
    }
}

_id_0CD4( var_0 )
{
    self endon( "death" );
    self _meth_81AF();
    self _meth_8026();
    self notify( "stopfiring" );

    if ( _func_0012( var_0 ) && var_0 )
        return;

    thread _id_30B7();
    self notify( "newTarget" );
    thread _id_1FBC();
}

_id_1FBC()
{
    self notify( "harrierGetTargets" );
    self endon( "harrierGetTargets" );
    self endon( "death" );
    self endon( "leaving" );
    var_0 = [];

    for (;;)
    {
        var_0 = [];
        var_1 = level._id_2EEE;

        if ( _func_0012( level._id_0ECD ) && level._id_0ECD._id_0278 != self._id_0278 && _func_00E5( level._id_0ECD ) )
        {
            if ( !_func_0012( level._id_0ECD._id_2ACB ) || _func_0012( level._id_0ECD._id_2ACB ) && !level._id_0ECD._id_2ACB )
            {
                thread _id_1745( level._id_0ECD );
                return;
            }
            else
                _id_0A31( 1 );
        }

        for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        {
            var_3 = var_1[var_2];

            if ( _id_2461( var_3 ) )
            {
                if ( _func_0012( var_1[var_2] ) )
                    var_0[var_0.size] = var_1[var_2];
            }
            else
                continue;

            wait 0.05;
        }

        if ( var_0.size > 0 )
        {
            _id_05EA( var_0 );
            return;
        }

        wait 1;
    }
}

_id_2461( var_0 )
{
    self endon( "death" );

    if ( !_func_00E5( var_0 ) || var_0._id_0201 != "playing" )
        return 0;

    if ( _func_0012( self._id_01AB ) && var_0 == self._id_01AB )
        return 0;

    if ( _func_0055( var_0._id_01A8, self._id_01A8 ) > 8192 )
        return 0;

    if ( _func_0056( var_0._id_01A8, self._id_01A8 ) < 768 )
        return 0;

    if ( !_func_0012( var_0._id_01BC["team"] ) )
        return 0;

    if ( level._id_3D7E && var_0._id_01BC["team"] == self._id_0278 )
        return 0;

    if ( var_0._id_01BC["team"] == "spectator" )
        return 0;

    if ( _func_0012( var_0._id_3A7B ) && ( _func_0020() - var_0._id_3A7B ) / 1000 <= 5 )
        return 0;

    if ( var_0 _id_0454::_id_0536( "specialty_blindeye" ) )
        return 0;

    var_1 = self._id_01A8 + ( 0, 0, -160 );
    var_2 = _func_0066( self._id_002F );
    var_3 = var_1 + 144 * var_2;
    var_4 = var_0 _meth_8084( self._id_01A8, self );

    if ( var_4 < 1 )
        return 0;

    return 1;
}

_id_1C64( var_0 )
{
    self endon( "death" );
    var_1 = self _meth_806E( "tag_flash" );
    var_2 = self._id_01A8;
    var_3 = _func_0066( self._id_002F );
    var_4 = undefined;
    var_5 = undefined;
    var_6 = 0;
    var_7 = var_0;

    for ( var_15 = _func_00B7( var_7 ); _func_0012( var_15 ); var_15 = _func_00B8( var_7, var_15 ) )
    {
        var_8 = var_7[var_15];
        var_9 = _func_0047( _func_0060( var_8._id_01A8 - self._id_01A8 )[1] );
        var_10 = _func_0047( self _meth_806F( "tag_flash" )[1] );
        var_9 = _func_0047( var_9 - var_10 );
        var_11 = var_8 _meth_8142();
        var_12 = var_11;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( _func_006C( var_13, "at4" ) || _func_006C( var_13, "stinger" ) || _func_006C( var_13, "jav" ) )
                var_9 -= 40;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )

        if ( _func_0055( self._id_01A8, var_8._id_01A8 ) > 2000 )
            var_9 += 40;

        if ( !_func_0012( var_4 ) )
        {
            var_4 = var_9;
            var_5 = var_8;
            continue;
        }

        if ( var_4 > var_9 )
        {
            var_4 = var_9;
            var_5 = var_8;
        }
    }

    __asm_var_clear( 8 )
    __asm_var_clear( 0 )
    return var_5;
}

_id_190D( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );

    if ( self._id_2901 <= 0 )
        return;

    var_1 = _id_0EA6( var_0, 256 );

    if ( !_func_0012( var_0 ) )
        return;

    if ( _func_0056( self._id_01A8, var_0._id_01A8 ) < 512 )
        return;

    if ( _func_0012( var_1 ) && var_1 )
        return;

    self._id_2901--;
    self _meth_81B0( "harrier_FFAR_mp" );

    if ( _func_0012( var_0._id_3D69 ) )
        var_2 = self _meth_81B1( "tag_flash", var_0._id_3D69, ( 0, 0, -250 ) );
    else
        var_2 = self _meth_81B1( "tag_flash", var_0, ( 0, 0, -250 ) );

    var_2 _meth_8088();
    var_2 _meth_8085( var_0 );
}

_id_0EA6( var_0, var_1 )
{
    self endon( "death" );
    self endon( "leaving" );
    var_2 = [];
    var_3 = level._id_2EEE;
    var_4 = var_0._id_01A8;

    for ( var_5 = 0; var_5 < var_3.size; var_5++ )
    {
        var_6 = var_3[var_5];

        if ( var_6._id_0278 != self._id_0278 )
            continue;

        var_7 = var_6._id_01A8;

        if ( _func_0056( var_7, var_4 ) < 512 )
            return 1;
    }

    return 0;
}

_id_0D8E( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( ( var_1 == self || _func_0012( var_1._id_01BC ) && var_1._id_01BC["team"] == self._id_0278 && level._id_3D7E ) && var_1 != self._id_01AB )
        return;

    if ( self._id_010C <= 0 )
        return;

    switch ( var_5 )
    {
        case "javelin_mp":
        case "stinger_mp":
        case "remotemissile_projectile_mp":
        case "ac130_40mm_mp":
        case "ac130_105mm_mp":
            self._id_254D = 1;
            var_2 = self._id_0163 + 1;
            break;
        case "at4_mp":
        case "rpg_mp":
            self._id_254D = 1;
            var_2 = self._id_0163 - 900;
            break;
        default:
            if ( var_5 != "none" )
                var_2 = _func_0045( var_2 / 2 );

            self._id_254D = 0;
            break;
    }

    _id_04B6::_id_252B( var_1, var_5, self );
    var_1 _id_0471::_id_40C6( "" );

    if ( _func_00F1( var_1 ) && var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
    {
        var_12 = _func_0045( var_2 * level._id_08D0 );
        var_2 += var_12;
    }

    if ( self._id_010C <= var_2 )
    {
        if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
        {
            thread _id_0454::_id_3D8C( "callout_destroyed_harrier", var_1 );
            var_1 thread _id_048D::_id_1EAD( "kill", 300, var_5, var_4 );
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_2, var_4, var_5 );
            var_1 notify( "destroyed_killstreak" );
        }

        self notify( "death" );
    }

    if ( self._id_010C - var_2 <= 900 && ( !_func_0012( self._id_3947 ) || !self._id_3947 ) )
    {
        thread _id_2DF1();
        self._id_3947 = 1;
    }

    self _meth_8186( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_2DF1()
{
    self endon( "death" );
    _func_0080( level._id_1FB5, self, "tag_engine_left" );
    _func_007F( level._id_1FB8, self, "tag_engine_left" );
    _func_0080( level._id_1FB5, self, "tag_engine_right" );
    _func_007F( level._id_1FB8, self, "tag_engine_right" );
    wait 0.15;
    _func_0080( level._id_1FB5, self, "tag_engine_left2" );
    _func_007F( level._id_1FB8, self, "tag_engine_left2" );
    _func_0080( level._id_1FB5, self, "tag_engine_right2" );
    _func_007F( level._id_1FB8, self, "tag_engine_right2" );
    _func_007F( level._id_0ECE["damage"]["heavy_smoke"], self, "tag_engine_left" );
}

_id_1FBA()
{
    self endon( "harrier_gone" );
    self waittill( "death" );

    if ( !_func_0012( self ) )
        return;

    if ( !_func_0012( self._id_254D ) )
    {
        self _meth_8187( 25, 5 );
        thread _id_1FBF( _func_003D( 180, 220 ) );
        wait( _func_003E( 0.5, 1.5 ) );
    }

    _id_1FBB();
}

_id_1FBB()
{
    self _meth_82D3( "harrier_jet_crash" );
    level._id_1FBE[level._id_1FBE.size - 1] = undefined;
    var_0 = self _meth_806F( "tag_deathfx" );
    _func_007E( level._id_1FB6, self _meth_806E( "tag_deathfx" ), _func_0066( var_0 ), _func_0064( var_0 ) );
    self notify( "explode" );
    wait 0.05;
    thread _id_1FB9();
}

_id_1FBF( var_0 )
{
    self endon( "explode" );
    _func_007F( level._id_0ECE["explode"]["medium"], self, "tag_origin" );
    self _meth_8196( var_0, var_0, var_0 );

    while ( _func_0012( self ) )
    {
        self _meth_81A7( self._id_002F[1] + var_0 * 0.9 );
        wait 1;
    }
}

_id_1745( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "leaving" );
    var_0 endon( "crashing" );
    self endon( "death" );
    _id_05ED( var_0 );
    thread _id_1911();
}

_id_1911()
{
    self endon( "leaving" );
    self endon( "stopfiring" );
    self endon( "explode" );
    self._id_0AFB endon( "crashing" );
    self._id_0AFB endon( "leaving" );
    self._id_0AFB endon( "death" );
    var_0 = _func_0020();

    if ( _func_0012( self._id_0AFB ) && self._id_0AFB._id_0061 == "script_vehicle" )
    {
        self _meth_81AB( self._id_0AFB );

        for (;;)
        {
            var_1 = _func_0056( self._id_01A8, self._id_0AFB._id_01A8 );

            if ( _func_0020() - var_0 > 2500 && var_1 > 1000 )
            {
                _id_190D( self._id_0AFB );
                var_0 = _func_0020();
            }

            wait 0.1;
        }
    }
}

_id_05ED( var_0 )
{
    self endon( "death" );
    self endon( "leaving" );
    self notify( "newTarget" );
    self._id_0AFB = var_0;
    self notify( "acquiringVehTarget" );
    self _meth_81AE( self._id_0AFB );
    thread _id_4456();
    thread _id_4455();
    self _meth_81AB( self._id_0AFB );
}

_id_4455()
{
    self endon( "death" );
    self endon( "leaving" );
    self._id_0AFB endon( "death" );
    self._id_0AFB endon( "drop_crate" );
    self._id_0AFB waittill( "crashing" );
    _id_0CD5();
}

_id_4456()
{
    self endon( "death" );
    self endon( "leaving" );
    self._id_0AFB endon( "crashing" );
    self._id_0AFB endon( "drop_crate" );
    self._id_0AFB waittill( "death" );
    _id_0CD5();
}

_id_0CD5()
{
    self _meth_81AF();

    if ( _func_0012( self._id_0AFB ) && !_func_0012( self._id_0AFB._id_2ACB ) )
        self._id_0AFB._id_2ACB = 1;

    self notify( "stopfiring" );
    self notify( "newTarget" );
    thread _id_3C09();
    thread _id_1744();
}

_id_179D()
{
    self _meth_8198( 15, 80 );
    self _meth_8187( 50, 100 );
    self _meth_8196( 90, 30, 30, 0.5 );
    var_0 = self._id_01A8;
    var_1 = self._id_002F[1];

    if ( _id_0362::_id_0F7C() )
        var_2 = ( 0, var_1 + 90, 0 );
    else
        var_2 = ( 0, var_1 - 90, 0 );

    var_3 = self._id_01A8 + _func_0066( var_2 ) * 500;
    self _meth_81A4( var_3, 1 );
    self waittill( "goal" );
}

_id_06CC()
{
    level._id_20BF[self _meth_807B()] = self;
}

_id_31D9()
{
    var_0 = self _meth_807B();
    self waittill( "death" );
    level._id_20BF[var_0] = undefined;
}
