
_id_3704( var_0 )
{
    if ( _func_0012( self._id_2D0F ) && self._id_2D0F == var_0 )
        return;

    if ( _func_0012( self._id_2D0F ) )
        self._id_2D0F _id_31D1( self );

    self._id_2D0F = var_0;
    self._id_2D0F _id_0677( self );

    if ( _func_0012( self._id_2F4D ) )
        _id_3713( self._id_2F4D, self._id_3152, self._id_44D8, self._id_44EF );
    else
        _id_3713( "TOPLEFT" );
}

_id_1D86()
{
    return self._id_2D0F;
}

_id_0677( var_0 )
{
    var_0._id_21DD = self._id_0EC2.size;
    self._id_0EC2[self._id_0EC2.size] = var_0;
}

_id_31D1( var_0 )
{
    var_0._id_2D0F = undefined;

    if ( self._id_0EC2[self._id_0EC2.size - 1] != var_0 )
    {
        self._id_0EC2[var_0._id_21DD] = self._id_0EC2[self._id_0EC2.size - 1];
        self._id_0EC2[var_0._id_21DD]._id_21DD = var_0._id_21DD;
    }

    self._id_0EC2[self._id_0EC2.size - 1] = undefined;
    var_0._id_21DD = undefined;
}

_id_3713( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    var_5 = _id_1D86();

    if ( var_4 )
        self _meth_82BF( var_4 );

    if ( !_func_0012( var_2 ) )
        var_2 = 0;

    self._id_44D8 = var_2;

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    self._id_44EF = var_3;
    self._id_2F4D = var_0;
    self._id_0020 = "center";
    self._id_0021 = "middle";

    if ( _func_006C( var_0, "TOP" ) )
        self._id_0021 = "top";

    if ( _func_006C( var_0, "BOTTOM" ) )
        self._id_0021 = "bottom";

    if ( _func_006C( var_0, "LEFT" ) )
        self._id_0020 = "left";

    if ( _func_006C( var_0, "RIGHT" ) )
        self._id_0020 = "right";

    if ( !_func_0012( var_1 ) )
        var_1 = var_0;

    self._id_3152 = var_1;
    var_6 = "center_adjustable";
    var_7 = "middle";

    if ( _func_006C( var_1, "TOP" ) )
        var_7 = "top_adjustable";

    if ( _func_006C( var_1, "BOTTOM" ) )
        var_7 = "bottom_adjustable";

    if ( _func_006C( var_1, "LEFT" ) )
        var_6 = "left_adjustable";

    if ( _func_006C( var_1, "RIGHT" ) )
        var_6 = "right_adjustable";

    if ( var_5 == level._id_4024 )
    {
        self._id_0115 = var_6;
        self._id_02B5 = var_7;
    }
    else
    {
        self._id_0115 = var_5._id_0115;
        self._id_02B5 = var_5._id_02B5;
    }

    if ( _id_0454::_id_3C37( var_6, "_adjustable" ) == var_5._id_0020 )
    {
        var_8 = 0;
        var_9 = 0;
    }
    else if ( var_6 == "center" || var_5._id_0020 == "center" )
    {
        var_8 = _func_0045( var_5._id_02CD / 2 );

        if ( var_6 == "left_adjustable" || var_5._id_0020 == "right" )
            var_9 = -1;
        else
            var_9 = 1;
    }
    else
    {
        var_8 = var_5._id_02CD;

        if ( var_6 == "left_adjustable" )
            var_9 = -1;
        else
            var_9 = 1;
    }

    self._id_02D0 = var_5._id_02D0 + var_8 * var_9;

    if ( _id_0454::_id_3C37( var_7, "_adjustable" ) == var_5._id_0021 )
    {
        var_10 = 0;
        var_11 = 0;
    }
    else if ( var_7 == "middle" || var_5._id_0021 == "middle" )
    {
        var_10 = _func_0045( var_5._id_010D / 2 );

        if ( var_7 == "top_adjustable" || var_5._id_0021 == "bottom" )
            var_11 = -1;
        else
            var_11 = 1;
    }
    else
    {
        var_10 = var_5._id_010D;

        if ( var_7 == "top_adjustable" )
            var_11 = -1;
        else
            var_11 = 1;
    }

    self._id_02D1 = var_5._id_02D1 + var_10 * var_11;
    self._id_02D0 += self._id_44D8;
    self._id_02D1 += self._id_44EF;

    switch ( self._id_1662 )
    {
        case "bar":
            _id_3714( var_0, var_1, var_2, var_3 );
            break;
    }

    _id_40C0();
}

_id_3714( var_0, var_1, var_2, var_3 )
{
    self._id_0A7F._id_0115 = self._id_0115;
    self._id_0A7F._id_02B5 = self._id_02B5;
    self._id_0A7F._id_0020 = "left";
    self._id_0A7F._id_0021 = self._id_0021;
    self._id_0A7F._id_02D1 = self._id_02D1;

    if ( self._id_0020 == "left" )
        self._id_0A7F._id_02D0 = self._id_02D0;
    else if ( self._id_0020 == "right" )
        self._id_0A7F._id_02D0 = self._id_02D0 - self._id_02CD;
    else
        self._id_0A7F._id_02D0 = self._id_02D0 - _func_0045( self._id_02CD / 2 );

    if ( self._id_0021 == "top" )
        self._id_0A7F._id_02D1 = self._id_02D1;
    else if ( self._id_0021 == "bottom" )
        self._id_0A7F._id_02D1 = self._id_02D1;

    _id_40B8( self._id_0A7F._id_19FE );
}

_id_40B8( var_0, var_1 )
{
    if ( self._id_1662 == "bar" )
        _id_40B9( var_0, var_1 );
}

_id_40B9( var_0, var_1 )
{
    var_2 = _func_0045( self._id_02CD * var_0 + 0.5 );

    if ( !var_2 )
        var_2 = 1;

    self._id_0A7F._id_19FE = var_0;
    self._id_0A7F _meth_82AD( self._id_0A7F._id_382B, var_2, self._id_010D );

    if ( _func_0012( var_1 ) && var_2 < self._id_02CD )
    {
        if ( var_1 > 0 )
            self._id_0A7F _meth_82BE( ( 1 - var_0 ) / var_1, self._id_02CD, self._id_010D );
        else if ( var_1 < 0 )
            self._id_0A7F _meth_82BE( var_0 / -1 * var_1, 1, self._id_010D );
    }

    self._id_0A7F._id_30CA = var_1;
    self._id_0A7F._id_25F3 = _func_0020();
}

_id_10FA( var_0, var_1 )
{
    var_2 = _func_00EE( self );
    var_2._id_1662 = "font";
    var_2._id_00DA = var_0;
    var_2._id_00DB = var_1;
    var_2._id_0A99 = var_1;
    var_2._id_02D0 = 0;
    var_2._id_02D1 = 0;
    var_2._id_02CD = 0;
    var_2._id_010D = _func_0045( level._id_19C7 * var_1 );
    var_2._id_44D8 = 0;
    var_2._id_44EF = 0;
    var_2._id_0EC2 = [];
    var_2 _id_3704( level._id_4024 );
    var_2._id_20CB = 0;
    return var_2;
}

_id_112D( var_0, var_1, var_2 )
{
    if ( _func_0012( var_2 ) )
        var_3 = _func_00EF( var_2 );
    else
        var_3 = _func_00ED();

    var_3._id_1662 = "font";
    var_3._id_00DA = var_0;
    var_3._id_00DB = var_1;
    var_3._id_0A99 = var_1;
    var_3._id_02D0 = 0;
    var_3._id_02D1 = 0;
    var_3._id_02CD = 0;
    var_3._id_010D = _func_0045( level._id_19C7 * var_1 );
    var_3._id_44D8 = 0;
    var_3._id_44EF = 0;
    var_3._id_0EC2 = [];
    var_3 _id_3704( level._id_4024 );
    var_3._id_20CB = 0;
    return var_3;
}

_id_112F( var_0, var_1, var_2 )
{
    if ( _func_0012( var_2 ) )
        var_3 = _func_00EF( var_2 );
    else
        var_3 = _func_00ED();

    var_3._id_1662 = "timer";
    var_3._id_00DA = var_0;
    var_3._id_00DB = var_1;
    var_3._id_0A99 = var_1;
    var_3._id_02D0 = 0;
    var_3._id_02D1 = 0;
    var_3._id_02CD = 0;
    var_3._id_010D = _func_0045( level._id_19C7 * var_1 );
    var_3._id_44D8 = 0;
    var_3._id_44EF = 0;
    var_3._id_0EC2 = [];
    var_3 _id_3704( level._id_4024 );
    var_3._id_20CB = 0;
    return var_3;
}

_id_1138( var_0, var_1 )
{
    var_2 = _func_00EE( self );
    var_2._id_1662 = "timer";
    var_2._id_00DA = var_0;
    var_2._id_00DB = var_1;
    var_2._id_0A99 = var_1;
    var_2._id_02D0 = 0;
    var_2._id_02D1 = 0;
    var_2._id_02CD = 0;
    var_2._id_010D = _func_0045( level._id_19C7 * var_1 );
    var_2._id_44D8 = 0;
    var_2._id_44EF = 0;
    var_2._id_0EC2 = [];
    var_2 _id_3704( level._id_4024 );
    var_2._id_20CB = 0;
    return var_2;
}

_id_1111( var_0, var_1, var_2 )
{
    var_3 = _func_00EE( self );
    var_3._id_1662 = "icon";
    var_3._id_02D0 = 0;
    var_3._id_02D1 = 0;
    var_3._id_02CD = var_1;
    var_3._id_010D = var_2;
    var_3._id_0A9F = var_3._id_02CD;
    var_3._id_0A9A = var_3._id_010D;
    var_3._id_44D8 = 0;
    var_3._id_44EF = 0;
    var_3._id_0EC2 = [];
    var_3 _id_3704( level._id_4024 );
    var_3._id_20CB = 0;

    if ( _func_0012( var_0 ) )
    {
        var_3 _meth_82AD( var_0, var_1, var_2 );
        var_3._id_382B = var_0;
    }

    return var_3;
}

_id_112E( var_0, var_1, var_2, var_3 )
{
    if ( _func_0012( var_3 ) )
        var_4 = _func_00EF( var_3 );
    else
        var_4 = _func_00ED();

    var_4._id_1662 = "icon";
    var_4._id_02D0 = 0;
    var_4._id_02D1 = 0;
    var_4._id_02CD = var_1;
    var_4._id_010D = var_2;
    var_4._id_0A9F = var_4._id_02CD;
    var_4._id_0A9A = var_4._id_010D;
    var_4._id_44D8 = 0;
    var_4._id_44EF = 0;
    var_4._id_0EC2 = [];
    var_4 _id_3704( level._id_4024 );
    var_4._id_20CB = 0;

    if ( _func_0012( var_0 ) )
    {
        var_4 _meth_82AD( var_0, var_1, var_2 );
        var_4._id_382B = var_0;
    }

    return var_4;
}

_id_112C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( _func_0012( var_4 ) )
        var_6 = _func_00EF( var_4 );
    else
        var_6 = _func_00ED();

    var_6._id_02D0 = 0;
    var_6._id_02D1 = 0;
    var_6._id_19FE = 0;
    var_6._id_0067 = var_0;
    var_6._id_020F = -2;
    var_6._id_382B = "progress_bar_fill";
    var_6 _meth_82AD( "progress_bar_fill", var_1, var_2 );
    var_6._id_20CB = 0;

    if ( _func_0012( var_3 ) )
        var_6._id_197A = var_3;

    if ( _func_0012( var_4 ) )
        var_7 = _func_00EF( var_4 );
    else
        var_7 = _func_00ED();

    var_7._id_1662 = "bar";
    var_7._id_02D0 = 0;
    var_7._id_02D1 = 0;
    var_7._id_02CD = var_1;
    var_7._id_010D = var_2;
    var_7._id_44D8 = 0;
    var_7._id_44EF = 0;
    var_7._id_0A7F = var_6;
    var_7._id_0EC2 = [];
    var_7._id_020F = -3;
    var_7._id_0067 = ( 0, 0, 0 );
    var_7._id_0028 = 0.5;
    var_7 _id_3704( level._id_4024 );
    var_7 _meth_82AD( "progress_bar_bg", var_1, var_2 );
    var_7._id_20CB = 0;
    return var_7;
}

_id_10E7( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_00EE( self );
    var_4._id_02D0 = 0;
    var_4._id_02D1 = 0;
    var_4._id_19FE = 0;
    var_4._id_0067 = var_0;
    var_4._id_020F = -2;
    var_4._id_382B = "progress_bar_fill";
    var_4 _meth_82AD( "progress_bar_fill", var_1, var_2 );
    var_4._id_20CB = 0;

    if ( _func_0012( var_3 ) )
        var_4._id_197A = var_3;

    var_5 = _func_00EE( self );
    var_5._id_1662 = "bar";
    var_5._id_02CD = var_1;
    var_5._id_010D = var_2;
    var_5._id_44D8 = 0;
    var_5._id_44EF = 0;
    var_5._id_0A7F = var_4;
    var_5._id_0EC2 = [];
    var_5._id_020F = -3;
    var_5._id_0067 = ( 0, 0, 0 );
    var_5._id_0028 = 0.5;
    var_5 _id_3704( level._id_4024 );
    var_5 _meth_82AD( "progress_bar_bg", var_1 + 4, var_2 + 4 );
    var_5._id_20CB = 0;
    return var_5;
}

_id_1C90()
{
    var_0 = self._id_0A7F._id_19FE;

    if ( _func_0012( self._id_0A7F._id_30CA ) )
    {
        var_0 += ( _func_0020() - self._id_0A7F._id_25F3 ) * self._id_0A7F._id_30CA;

        if ( var_0 > 1 )
            var_0 = 1;

        if ( var_0 < 0 )
            var_0 = 0;
    }

    return var_0;
}

_id_1126( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    if ( !_func_0012( var_1 ) )
        var_1 = 0;

    if ( self _meth_80E2() )
        var_1 += 20;

    var_2 = _id_10E7( ( 1, 1, 1 ), level._id_2FC2, level._id_2FBF );
    var_2 _id_3713( "CENTER", undefined, level._id_2FC3 + var_0, level._id_2FC4 + var_1 );
    return var_2;
}

_id_1127( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = 0;

    if ( !_func_0012( var_1 ) )
        var_1 = 0;

    if ( self _meth_80E2() )
        var_1 += 20;

    var_2 = _id_10FA( "hudbig", level._id_2FBE );
    var_2 _id_3713( "CENTER", undefined, level._id_2FC0 + var_0, level._id_2FC1 + var_1 );
    var_2._id_020F = -1;
    return var_2;
}

_id_1136( var_0 )
{
    var_1 = _id_112C( ( 1, 0, 0 ), level._id_3D90, level._id_3D8E, undefined, var_0 );
    var_1 _id_3713( "TOP", undefined, 0, level._id_3D91 );
    return var_1;
}

_id_1137( var_0 )
{
    var_1 = _id_112D( "default", level._id_3D8D, var_0 );
    var_1 _id_3713( "TOP", undefined, 0, level._id_3D8F );
    return var_1;
}

_id_36BD( var_0 )
{
    self._id_0A7F._id_197A = var_0;
}

_id_20D5()
{
    if ( self._id_20CB )
        return;

    self._id_20CB = 1;

    if ( self._id_0028 != 0 )
        self._id_0028 = 0;

    if ( self._id_1662 == "bar" || self._id_1662 == "bar_shader" )
    {
        self._id_0A7F._id_20CB = 1;

        if ( self._id_0A7F._id_0028 != 0 )
            self._id_0A7F._id_0028 = 0;
    }
}

_id_38D8()
{
    if ( !self._id_20CB )
        return;

    self._id_20CB = 0;

    if ( self._id_1662 == "bar" || self._id_1662 == "bar_shader" )
    {
        if ( self._id_0028 != 0.5 )
            self._id_0028 = 0.5;

        self._id_0A7F._id_20CB = 0;

        if ( self._id_0A7F._id_0028 != 1 )
            self._id_0A7F._id_0028 = 1;
    }
    else if ( self._id_0028 != 1 )
        self._id_0028 = 1;
}

_id_1984()
{
    self endon( "death" );

    if ( !self._id_20CB )
        self._id_0028 = 1;

    for (;;)
    {
        if ( self._id_19FE >= self._id_197A )
        {
            if ( !self._id_20CB )
            {
                self _meth_82BD( 0.3 );
                self._id_0028 = 0.2;
                wait 0.35;
                self _meth_82BD( 0.3 );
                self._id_0028 = 1;
            }

            wait 0.7;
            continue;
        }

        if ( !self._id_20CB && self._id_0028 != 1 )
            self._id_0028 = 1;

        wait 0.05;
    }
}

_id_1382()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < self._id_0EC2.size; var_1++ )
    {
        if ( _func_0012( self._id_0EC2[var_1] ) )
            var_0[var_0.size] = self._id_0EC2[var_1];
    }

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] _id_3704( _id_1D86() );

    if ( self._id_1662 == "bar" || self._id_1662 == "bar_shader" )
        self._id_0A7F _meth_82C1();

    self _meth_82C1();
}

_id_36D0( var_0 )
{
    self _meth_82AD( var_0, self._id_02CD, self._id_010D );
    self._id_382B = var_0;
}

_id_1CE5( var_0 )
{
    return self._id_382B;
}

_id_36D1( var_0, var_1 )
{
    self _meth_82AD( self._id_382B, var_0, var_1 );
}

_id_37AE( var_0 )
{
    self._id_02CD = var_0;
}

_id_36CE( var_0 )
{
    self._id_010D = var_0;
}

_id_3731( var_0, var_1 )
{
    self._id_02CD = var_0;
    self._id_010D = var_1;
}

_id_40C0()
{
    for ( var_0 = 0; var_0 < self._id_0EC2.size; var_0++ )
    {
        var_1 = self._id_0EC2[var_0];
        var_1 _id_3713( var_1._id_2F4D, var_1._id_3152, var_1._id_44D8, var_1._id_44EF );
    }
}

_id_3E84()
{
    self._id_02D0 = self._id_44D8;
    self._id_02D1 = self._id_44EF;

    if ( self._id_1662 == "font" )
    {
        self._id_00DB = self._id_0A99;
        self._id_0142 = &"";
    }
    else if ( self._id_1662 == "icon" )
        self _meth_82AD( self._id_382B, self._id_02CD, self._id_010D );

    self._id_0028 = 0;
}

_id_3E8D( var_0 )
{
    switch ( self._id_1662 )
    {
        case "timer":
        case "font":
            self._id_00DB = 6.3;
            self _meth_82C4( var_0 );
            self._id_00DB = self._id_0A99;
            break;
        case "icon":
            self _meth_82AD( self._id_382B, self._id_02CD * 6, self._id_010D * 6 );
            self _meth_82BE( var_0, self._id_02CD, self._id_010D );
            break;
    }
}

_id_3E83( var_0, var_1 )
{
    var_2 = _func_0045( var_0 ) * 1000;
    var_3 = _func_0045( var_1 ) * 1000;

    switch ( self._id_1662 )
    {
        case "timer":
        case "font":
            self _meth_82C2( var_2 + 250, var_3 + var_2, var_2 + 250 );
            break;
        default:
            break;
    }
}

_id_3E86( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = "left";

    switch ( var_1 )
    {
        case "left":
            self._id_02D0 += 1000;
            break;
        case "right":
            self._id_02D0 -= 1000;
            break;
        case "up":
            self._id_02D1 -= 1000;
            break;
        case "down":
            self._id_02D1 += 1000;
            break;
    }

    self _meth_82BF( var_0 );
    self._id_02D0 = self._id_44D8;
    self._id_02D1 = self._id_44EF;
}

_id_3E87( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = "left";

    var_2 = self._id_44D8;
    var_3 = self._id_44EF;

    switch ( var_1 )
    {
        case "left":
            var_2 += 1000;
            break;
        case "right":
            var_2 -= 1000;
            break;
        case "up":
            var_3 -= 1000;
            break;
        case "down":
            var_3 += 1000;
            break;
    }

    self._id_0028 = 1;
    self _meth_82BF( var_0 );
    self._id_02D0 = var_2;
    self._id_02D1 = var_3;
}

_id_3E8E( var_0 )
{
    switch ( self._id_1662 )
    {
        case "timer":
        case "font":
            self _meth_82C4( var_0 );
            self._id_00DB = 6.3;
        case "icon":
            self _meth_82BE( var_0, self._id_02CD * 6, self._id_010D * 6 );
            break;
    }
}

_id_3E80( var_0 )
{
    self _meth_82BD( var_0 );

    if ( _func_0012( self._id_27CC ) )
        self._id_0028 = self._id_27CC;
    else
        self._id_0028 = 1;
}

_id_3E81( var_0 )
{
    self _meth_82BD( 0.15 );
    self._id_0028 = 0;
}

_id_1E67( var_0 )
{
    for ( var_1 = 0; var_1 < 3; var_1++ )
    {
        var_2 = self _meth_80B2( "weeklyChallengeId", var_1 );
        var_3 = _func_00BB( "mp/weeklyChallengesTable.csv", var_2, 0 );

        if ( var_3 == var_0 )
            return "ch_weekly_" + var_1;
    }

    return "";
}

_id_1C94( var_0 )
{
    for ( var_1 = 0; var_1 < 3; var_1++ )
    {
        var_2 = self _meth_80B2( "dailyChallengeId", var_1 );
        var_3 = _func_00BB( "mp/dailyChallengesTable.csv", var_2, 0 );

        if ( var_3 == var_0 )
            return "ch_daily_" + var_1;
    }

    return "";
}

_id_0E46( var_0 )
{
    if ( level._id_0E54[var_0]["type"] == 0 )
        return self _meth_80B2( "challengeProgress", var_0 );
    else if ( level._id_0E54[var_0]["type"] == 1 )
        return self _meth_80B2( "challengeProgress", _id_1C94( var_0 ) );
    else if ( level._id_0E54[var_0]["type"] == 2 )
        return self _meth_80B2( "challengeProgress", _id_1E67( var_0 ) );
}

_id_0E47( var_0 )
{
    if ( level._id_0E54[var_0]["type"] == 0 )
        return self _meth_80B2( "challengeState", var_0 );
    else if ( level._id_0E54[var_0]["type"] == 1 )
        return self _meth_80B2( "challengeState", _id_1C94( var_0 ) );
    else if ( level._id_0E54[var_0]["type"] == 2 )
        return self _meth_80B2( "challengeState", _id_1E67( var_0 ) );
}

_id_0E4D( var_0, var_1 )
{
    if ( level._id_0E54[var_0]["type"] == 0 )
        return self _meth_80B7( "challengeProgress", var_0, var_1 );
    else if ( level._id_0E54[var_0]["type"] == 1 )
        return self _meth_80B7( "challengeProgress", _id_1C94( var_0 ), var_1 );
    else if ( level._id_0E54[var_0]["type"] == 2 )
        return self _meth_80B7( "challengeProgress", _id_1E67( var_0 ), var_1 );
}

_id_0E4E( var_0, var_1 )
{
    if ( level._id_0E54[var_0]["type"] == 0 )
        return self _meth_80B7( "challengeState", var_0, var_1 );
    else if ( level._id_0E54[var_0]["type"] == 1 )
        return self _meth_80B7( "challengeState", _id_1C94( var_0 ), var_1 );
    else if ( level._id_0E54[var_0]["type"] == 2 )
        return self _meth_80B7( "challengeState", _id_1E67( var_0 ), var_1 );
}

_id_0E48( var_0, var_1 )
{
    if ( level._id_0E54[var_0]["type"] == 0 )
        return _func_0045( _func_00BA( "mp/allChallengesTable.csv", 0, var_0, 9 + ( var_1 - 1 ) * 2 ) );
    else if ( level._id_0E54[var_0]["type"] == 1 )
        return _func_0045( _func_00BA( "mp/dailyChallengesTable.csv", 0, var_0, 9 + ( var_1 - 1 ) * 2 ) );
    else if ( level._id_0E54[var_0]["type"] == 2 )
        return _func_0045( _func_00BA( "mp/weeklyChallengesTable.csv", 0, var_0, 9 + ( var_1 - 1 ) * 2 ) );
}
