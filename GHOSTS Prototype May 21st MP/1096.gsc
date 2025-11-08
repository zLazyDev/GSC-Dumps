
_id_22B2()
{
    self._id_24A8 = undefined;
    self._id_24A7 = undefined;
    self._id_24A6 = undefined;
    self._id_24A2 = undefined;
    self._id_24AB = undefined;
    self._id_24AA = undefined;
    self._id_24A3 = undefined;
}

_id_3221()
{
    if ( !_func_0012( self._id_24AD ) )
        return;

    self._id_24AD = undefined;
    self notify( "stop_lockon_sound" );
    self _meth_8159();
    self _meth_815A( 0 );
    self _meth_815B( 0 );
    self._id_11B8 = 0;
    self._id_11B7 = 0;
    self._id_24A9 = undefined;
    self _meth_812B( "javelin_clu_lock" );
    self _meth_812B( "javelin_clu_aquiring_lock" );
    _id_22B2();
}

_id_1837()
{
    var_0 = self _meth_8023();
    var_1 = self _meth_8104();
    var_2 = _func_0066( var_1 );
    var_3 = var_0 + var_2 * 15000;
    var_4 = _func_0030( var_0, var_3, 0, undefined );

    if ( var_4["surfacetype"] == "none" )
        return undefined;

    if ( var_4["surfacetype"] == "default" )
        return undefined;

    var_5 = var_4["entity"];

    if ( _func_0012( var_5 ) )
    {
        if ( var_5 == level._id_05D2._id_2DB9 )
            return undefined;
    }

    var_6 = [];
    var_6[0] = var_4["position"];
    var_6[1] = var_4["normal"];
    return var_6;
}

_id_26F1()
{
    self._id_24A2 = undefined;
}

_id_26EF()
{
    if ( !_func_0012( self._id_24A2 ) )
        self._id_24A2 = 1;
    else
        self._id_24A2++;
}

_id_26F0()
{
    var_0 = 4;

    if ( _func_0012( self._id_24A2 ) && self._id_24A2 >= var_0 )
        return 1;

    return 0;
}

_id_3D6F( var_0 )
{
    var_1 = 1100;
    var_2 = _func_0055( self._id_01A8, var_0 );

    if ( var_2 < var_1 )
        return 1;

    return 0;
}

_id_272E( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "stop_lockon_sound" );

    for (;;)
    {
        self _meth_812A( var_0 );
        wait( var_1 );
    }
}

_id_3E22( var_0, var_1 )
{
    var_2 = var_0 + var_1 * 10.0;
    var_3 = var_2 + ( 0, 0, 2000 );
    var_4 = _func_0030( var_2, var_3, 0, undefined );

    if ( _func_0032( var_2, var_3, 0, undefined ) )
        return 1;

    return 0;
}

_id_24AC()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    var_0 = 1150;
    var_1 = 25;
    var_2 = 100;
    var_3 = 400;
    var_4 = 12;
    var_5 = 0;
    var_6 = 0;
    self._id_24A9 = undefined;
    _id_22B2();

    for (;;)
    {
        wait 0.05;
        var_7 = self _meth_80F3();

        if ( _func_01E8( self ) && var_7 != "javelin_mp" || !_func_006C( var_7, "javelin" ) || _id_0454::_id_23C6() )
        {
            _id_3221();
            continue;
        }

        if ( self _meth_8109() < 0.95 )
        {
            var_6 = _func_0020();
            _id_3221();
            continue;
        }

        var_8 = 0;

        if ( _func_001C( "missileDebugDraw" ) == "1" )
            var_8 = 1;

        var_9 = 0;

        if ( _func_001C( "missileDebugText" ) == "1" )
            var_9 = 1;

        self._id_24AD = 1;

        if ( !_func_0012( self._id_24A8 ) )
            self._id_24A8 = 1;

        if ( self._id_24A8 == 1 )
        {
            var_10 = _id_0453::_id_1E12();

            if ( var_10.size != 0 )
            {
                var_11 = [];
                var_12 = var_10;

                for ( var_15 = _func_00B7( var_12 ); _func_0012( var_15 ); var_15 = _func_00B8( var_12, var_15 ) )
                {
                    var_13 = var_12[var_15];
                    var_14 = self _meth_80A6( var_13._id_01A8, 65, 40 );

                    if ( var_14 )
                        var_11[var_11.size] = var_13;
                }

                __asm_var_clear( 8 )
                __asm_var_clear( 5 )

                if ( var_11.size != 0 )
                {
                    var_16 = _func_00B9( var_11, self._id_01A8 );

                    if ( !_id_4274( var_16[0] ) )
                        continue;

                    if ( var_9 )
                    {

                    }

                    self._id_24A9 = var_16[0];

                    if ( !_func_0012( self._id_24A3 ) )
                        self._id_24A3 = _func_0020();

                    self._id_24A8 = 2;
                    self._id_24A5 = 0;
                    _id_24A4( var_0 );
                    self._id_24A8 = 1;
                    continue;
                }
            }

            if ( _id_26F0() )
            {
                _id_3221();
                continue;
            }

            var_17 = _func_0020() - var_6;

            if ( var_17 < var_2 )
                continue;

            var_17 = _func_0020() - var_5;

            if ( var_17 < var_1 )
                continue;

            var_5 = _func_0020();
            var_21 = _id_1837();

            if ( !_func_0012( var_21 ) )
            {
                _id_26EF();
                continue;
            }

            if ( _id_3D6F( var_21[0] ) )
            {
                self _meth_815A( 1 );
                continue;
            }
            else
                self _meth_815A( 0 );

            if ( _func_0012( self._id_24A7 ) )
            {
                var_22 = _func_00C3( self._id_24A7 );
                var_23 = _func_0055( var_22, var_21[0] );

                if ( var_23 > var_3 )
                {
                    _id_26EF();
                    continue;
                }
            }
            else
            {
                self._id_24A7 = [];
                self._id_24A6 = [];
            }

            self._id_24A7[self._id_24A7.size] = var_21[0];
            self._id_24A6[self._id_24A6.size] = var_21[1];
            _id_26F1();

            if ( self._id_24A7.size < var_4 )
                continue;

            self._id_24AB = _func_00C3( self._id_24A7 );
            self._id_24AA = _func_00C4( self._id_24A6 );
            self._id_24A2 = undefined;
            self._id_24A7 = undefined;
            self._id_24A6 = undefined;
            self._id_24A3 = _func_0020();
            self _meth_8157( self._id_24AB );
            thread _id_272E( "javelin_clu_aquiring_lock", 0.6 );
            self._id_24A8 = 2;
        }

        if ( self._id_24A8 == 2 )
        {
            var_14 = self _meth_80A6( self._id_24AB, 65, 45 );

            if ( !var_14 )
            {
                _id_3221();
                continue;
            }

            if ( _id_3D6F( self._id_24AB ) )
                self _meth_815A( 1 );
            else
                self _meth_815A( 0 );

            var_17 = _func_0020() - self._id_24A3;

            if ( var_17 < var_0 )
                continue;

            self _meth_8158( self._id_24AB, ( 0, 0, 0 ), 1 );
            self notify( "stop_lockon_sound" );
            self _meth_812A( "javelin_clu_lock" );
            self._id_24A8 = 3;
        }

        if ( self._id_24A8 == 3 )
        {
            var_14 = self _meth_80A6( self._id_24AB, 65, 45 );

            if ( !var_14 )
            {
                _id_3221();
                continue;
            }

            if ( _id_3D6F( self._id_24AB ) )
                self _meth_815A( 1 );
            else
                self _meth_815A( 0 );

            continue;
        }
    }
}

_id_12A4( var_0, var_1, var_2 )
{

}

_id_4274( var_0 )
{
    var_1 = self _meth_8023();
    var_2 = var_0 _meth_80A8( 0, 0, 0 );
    var_3 = _func_0032( var_1, var_2, 0, var_0 );
    _id_12A4( var_1, var_2, var_3 );

    if ( var_3 )
        return 1;

    var_4 = var_0 _meth_80A8( 1, 0, 0 );
    var_3 = _func_0032( var_1, var_4, 0, var_0 );
    _id_12A4( var_1, var_4, var_3 );

    if ( var_3 )
        return 1;

    var_5 = var_0 _meth_80A8( -1, 0, 0 );
    var_3 = _func_0032( var_1, var_5, 0, var_0 );
    _id_12A4( var_1, var_5, var_3 );

    if ( var_3 )
        return 1;

    return 0;
}

_id_24A4( var_0 )
{
    if ( self._id_24A8 == 2 )
    {
        self _meth_8157( self._id_24A9 );

        if ( !_id_3BDE( self._id_24A9 ) )
        {
            _id_3221();
            self._id_24A3 = undefined;
            return;
        }

        var_1 = _id_3989();

        if ( !var_1 )
        {
            self._id_24A3 = undefined;
            return;
        }

        if ( !_func_0012( self._id_11B8 ) || !self._id_11B8 )
        {
            thread _id_272E( "javelin_clu_aquiring_lock", 0.6 );
            self._id_11B8 = 1;
        }

        var_2 = _func_0020() - self._id_24A3;

        if ( _id_0454::_id_0536( "specialty_fasterlockon" ) )
        {
            if ( var_2 < var_0 * 0.5 )
                return;
        }
        else if ( var_2 < var_0 )
            return;

        if ( _func_00F1( self._id_24A9 ) )
            self _meth_8158( self._id_24A9, ( 0, 0, 64 ), 0 );
        else
            self _meth_8158( self._id_24A9, ( 0, 0, 0 ), 0 );

        self notify( "stop_lockon_sound" );

        if ( !_func_0012( self._id_11B7 ) || !self._id_11B7 )
        {
            self _meth_812A( "javelin_clu_lock" );
            self._id_11B7 = 1;
        }

        self._id_24A8 = 3;
    }

    if ( self._id_24A8 == 3 )
    {
        var_1 = _id_3989();

        if ( !var_1 )
            return;

        if ( !_id_3BDE( self._id_24A9 ) )
        {
            _id_3221();
            return;
        }
    }
}

_id_3BDE( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( !self _meth_80A6( var_0._id_01A8, 65, 85 ) )
        return 0;

    return 1;
}

_id_3989()
{
    var_0 = 500;

    if ( _id_4274( self._id_24A9 ) )
    {
        self._id_24A5 = 0;
        return 1;
    }

    if ( self._id_24A5 == 0 )
        self._id_24A5 = _func_0020();

    var_1 = _func_0020() - self._id_24A5;

    if ( var_1 >= var_0 )
    {
        _id_3221();
        return 0;
    }

    return 1;
}
