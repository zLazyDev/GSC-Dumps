
_id_D640( var_0 )
{
    if ( isdefined( self._id_AE53 ) && self._id_AE53 == var_0 )
        return;

    if ( isdefined( self._id_AE53 ) )
        self._id_AE53 _id_C484( self );

    self._id_AE53 = var_0;
    self._id_AE53 _id_109B( self );

    if ( isdefined( self._id_033D ) )
        _id_D681( self._id_033D, self._id_C2EF, self._id_10FD4, self._id_10FF2 );
    else
        _id_D681( "TOPLEFT" );
}

_id_6C0F()
{
    return self._id_AE53;
}

_id_C48F()
{
    if ( isdefined( self._id_3579 ) && self._id_3579 == gettime() )
        return;

    self._id_3579 = gettime();
    var_0 = [];

    foreach ( var_3, var_2 in self._id_357B )
    {
        if ( !isdefined( var_2 ) )
            continue;

        var_2._id_0233 = var_0.size;
        var_0[var_0.size] = var_2;
    }

    self._id_357B = var_0;
}

_id_109B( var_0 )
{
    var_0._id_0233 = self._id_357B.size;
    self._id_357B[self._id_357B.size] = var_0;
    _id_C48F();
}

_id_C484( var_0 )
{
    var_0._id_AE53 = undefined;

    if ( self._id_357B[self._id_357B.size - 1] != var_0 )
    {
        self._id_357B[var_0._id_0233] = self._id_357B[self._id_357B.size - 1];
        self._id_357B[var_0._id_0233]._id_0233 = var_0._id_0233;
    }

    self._id_357B[self._id_357B.size - 1] = undefined;
    var_0._id_0233 = undefined;
}

_id_D681( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_4 ) )
        var_4 = 0;

    var_5 = _id_6C0F();

    if ( var_4 )
        self _meth_8238( var_4 );

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    self._id_10FD4 = var_2;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    self._id_10FF2 = var_3;
    self._id_033D = var_0;
    self._id_003B = "center";
    self._id_003C = "middle";

    if ( issubstr( var_0, "TOP" ) )
        self._id_003C = "top";

    if ( issubstr( var_0, "BOTTOM" ) )
        self._id_003C = "bottom";

    if ( issubstr( var_0, "LEFT" ) )
        self._id_003B = "left";

    if ( issubstr( var_0, "RIGHT" ) )
        self._id_003B = "right";

    if ( !isdefined( var_1 ) )
        var_1 = var_0;

    self._id_C2EF = var_1;
    var_6 = "center_adjustable";
    var_7 = "middle";

    if ( issubstr( var_1, "TOP" ) )
        var_7 = "top_adjustable";

    if ( issubstr( var_1, "BOTTOM" ) )
        var_7 = "bottom_adjustable";

    if ( issubstr( var_1, "LEFT" ) )
        var_6 = "left_adjustable";

    if ( issubstr( var_1, "RIGHT" ) )
        var_6 = "right_adjustable";

    if ( var_5 == level._id_F923 )
    {
        self._id_0226 = var_6;
        self._id_04E0 = var_7;
    }
    else
    {
        self._id_0226 = var_5._id_0226;
        self._id_04E0 = var_5._id_04E0;
    }

    if ( scripts\mp\utility\_script::_id_EA63( var_6, "_adjustable" ) == var_5._id_003B )
    {
        var_8 = 0;
        var_9 = 0;
    }
    else if ( var_6 == "center" || var_5._id_003B == "center" )
    {
        var_8 = int( var_5._id_0504 / 2 );

        if ( var_6 == "left_adjustable" || var_5._id_003B == "right" )
            var_9 = -1;
        else
            var_9 = 1;
    }
    else
    {
        var_8 = var_5._id_0504;

        if ( var_6 == "left_adjustable" )
            var_9 = -1;
        else
            var_9 = 1;
    }

    self._id_0507 = var_5._id_0507 + var_8 * var_9;

    if ( scripts\mp\utility\_script::_id_EA63( var_7, "_adjustable" ) == var_5._id_003C )
    {
        var_10 = 0;
        var_11 = 0;
    }
    else if ( var_7 == "middle" || var_5._id_003C == "middle" )
    {
        var_10 = int( var_5._id_021B / 2 );

        if ( var_7 == "top_adjustable" || var_5._id_003C == "bottom" )
            var_11 = -1;
        else
            var_11 = 1;
    }
    else
    {
        var_10 = var_5._id_021B;

        if ( var_7 == "top_adjustable" )
            var_11 = -1;
        else
            var_11 = 1;
    }

    self._id_050A = var_5._id_050A + var_10 * var_11;
    self._id_0507 += self._id_10FD4;
    self._id_050A += self._id_10FF2;

    switch ( self._id_5122 )
    {
        case "bar":
            _id_D682( var_0, var_1, var_2, var_3 );
            break;
    }

    _id_FC2C();
}

_id_D682( var_0, var_1, var_2, var_3 )
{
    self._id_21DF._id_0226 = self._id_0226;
    self._id_21DF._id_04E0 = self._id_04E0;
    self._id_21DF._id_003B = "left";
    self._id_21DF._id_003C = self._id_003C;
    self._id_21DF._id_050A = self._id_050A;

    if ( self._id_003B == "left" )
        self._id_21DF._id_0507 = self._id_0507;
    else if ( self._id_003B == "right" )
        self._id_21DF._id_0507 = self._id_0507 - self._id_0504;
    else
        self._id_21DF._id_0507 = self._id_0507 - int( self._id_0504 / 2 );

    if ( self._id_003C == "top" )
        self._id_21DF._id_050A = self._id_050A;
    else if ( self._id_003C == "bottom" )
        self._id_21DF._id_050A = self._id_050A;

    _id_FC11( self._id_21DF._id_5F33 );
}

_id_FC11( var_0, var_1 )
{
    if ( self._id_5122 == "bar" )
        _id_FC12( var_0, var_1 );
}

_id_FC12( var_0, var_1 )
{
    var_2 = int( self._id_0504 * var_0 + 0.5 );

    if ( !var_2 )
        var_2 = 1;

    self._id_21DF._id_5F33 = var_0;
    self._id_21DF _meth_8378( self._id_21DF._id_D967, var_2, self._id_021B );

    if ( isdefined( var_1 ) && var_2 < self._id_0504 )
    {
        if ( var_1 > 0 )
            self._id_21DF _meth_82AD( ( 1 - var_0 ) / var_1, self._id_0504, self._id_021B );
        else if ( var_1 < 0 )
            self._id_21DF _meth_82AD( var_0 / -1 * var_1, 1, self._id_021B );
    }

    self._id_21DF._id_C048 = var_1;
    self._id_21DF._id_90B3 = gettime();
}

_id_3FCF( var_0, var_1 )
{
    var_2 = _func_0153( self );
    var_2._id_5122 = "font";
    var_2._id_01CA = var_0;
    var_2._id_01CB = var_1;
    var_2._id_22B8 = var_1;
    var_2._id_0507 = 0;
    var_2._id_050A = 0;
    var_2._id_0504 = 0;
    var_2._id_021B = int( level._id_5E2F * var_1 );
    var_2._id_10FD4 = 0;
    var_2._id_10FF2 = 0;
    var_2._id_357B = [];
    var_2 _id_D640( level._id_F923 );
    var_2._id_7881 = 0;
    return var_2;
}

_id_404A( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
        var_3 = _func_0155( var_2 );
    else
        var_3 = _func_0154();

    var_3._id_5122 = "timer";
    var_3._id_01CA = var_0;
    var_3._id_01CB = var_1;
    var_3._id_22B8 = var_1;
    var_3._id_0507 = 0;
    var_3._id_050A = 0;
    var_3._id_0504 = 0;
    var_3._id_021B = int( level._id_5E2F * var_1 );
    var_3._id_10FD4 = 0;
    var_3._id_10FF2 = 0;
    var_3._id_357B = [];
    var_3 _id_D640( level._id_F923 );
    var_3._id_7881 = 0;
    return var_3;
}

_id_4065( var_0, var_1 )
{
    var_2 = _func_0153( self );
    var_2._id_5122 = "timer";
    var_2._id_01CA = var_0;
    var_2._id_01CB = var_1;
    var_2._id_22B8 = var_1;
    var_2._id_0507 = 0;
    var_2._id_050A = 0;
    var_2._id_0504 = 0;
    var_2._id_021B = int( level._id_5E2F * var_1 );
    var_2._id_10FD4 = 0;
    var_2._id_10FF2 = 0;
    var_2._id_357B = [];
    var_2 _id_D640( level._id_F923 );
    var_2._id_7881 = 0;
    return var_2;
}

_id_3FF8( var_0, var_1, var_2 )
{
    var_3 = _func_0153( self );
    var_3._id_5122 = "icon";
    var_3._id_0507 = 0;
    var_3._id_050A = 0;
    var_3._id_0504 = var_1;
    var_3._id_021B = var_2;
    var_3._id_232E = var_3._id_0504;
    var_3._id_22BD = var_3._id_021B;
    var_3._id_10FD4 = 0;
    var_3._id_10FF2 = 0;
    var_3._id_357B = [];
    var_3 _id_D640( level._id_F923 );
    var_3._id_7881 = 0;

    if ( isdefined( var_0 ) )
    {
        var_3 _meth_8378( var_0, var_1, var_2 );
        var_3._id_D967 = var_0;
    }

    return var_3;
}

_id_3F99( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_0153( self );
    var_4._id_0507 = 0;
    var_4._id_050A = 0;
    var_4._id_5F33 = 0;
    var_4._id_010A = var_0;
    var_4._id_03E4 = -2;
    var_4._id_D967 = "progress_bar_fill";
    var_4 _meth_8378( "progress_bar_fill", var_1, var_2 );
    var_4._id_7881 = 0;

    if ( isdefined( var_3 ) )
        var_4._id_5CA4 = var_3;

    var_5 = _func_0153( self );
    var_5._id_5122 = "bar";
    var_5._id_0504 = var_1;
    var_5._id_021B = var_2;
    var_5._id_10FD4 = 0;
    var_5._id_10FF2 = 0;
    var_5._id_21DF = var_4;
    var_5._id_357B = [];
    var_5._id_03E4 = -3;
    var_5._id_010A = ( 0, 0, 0 );
    var_5._id_0048 = 0.5;
    var_5 _id_D640( level._id_F923 );
    var_5 _meth_8378( "progress_bar_bg", var_1 + 4, var_2 + 4 );
    var_5._id_7881 = 0;
    return var_5;
}

_id_69A5()
{
    var_0 = self._id_21DF._id_5F33;

    if ( isdefined( self._id_21DF._id_C048 ) )
    {
        var_0 += ( gettime() - self._id_21DF._id_90B3 ) * self._id_21DF._id_C048;

        if ( var_0 > 1 )
            var_0 = 1;

        if ( var_0 < 0 )
            var_0 = 0;
    }

    return var_0;
}

_id_4035( var_0, var_1 )
{
    if ( _func_0102( self ) )
        return undefined;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = -25;

    if ( self _meth_81E1() )
        var_1 += 20;

    var_2 = _id_3F99( ( 1, 1, 1 ), level._id_BCDA, level._id_BCD7 );
    var_2 _id_D681( "CENTER", undefined, level._id_BCDB + var_0, level._id_BCDC + var_1 );
    return var_2;
}

_id_4036( var_0, var_1, var_2, var_3 )
{
    if ( _func_0102( self ) )
        return undefined;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = -25;

    if ( self _meth_81E1() )
        var_1 += 20;

    var_4 = level._id_BCD6;
    var_5 = "default";

    if ( isdefined( var_2 ) )
        var_4 = var_2;

    if ( isdefined( var_3 ) )
        var_5 = var_3;

    var_6 = _id_3FCF( var_5, var_4 );
    var_6 _id_D681( "CENTER", undefined, level._id_BCD8 + var_0, level._id_BCD9 + var_1 );
    var_6._id_03E4 = -1;
    return var_6;
}

_id_D563( var_0 )
{
    self._id_21DF._id_5CA4 = var_0;
}

_id_78F5()
{
    if ( self._id_7881 )
        return;

    self._id_7881 = 1;

    if ( self._id_0048 != 0 )
        self._id_0048 = 0;

    if ( self._id_5122 == "bar" || self._id_5122 == "bar_shader" )
    {
        self._id_21DF._id_7881 = 1;

        if ( self._id_21DF._id_0048 != 0 )
            self._id_21DF._id_0048 = 0;
    }
}

_id_DC9A()
{
    if ( !self._id_7881 )
        return;

    self._id_7881 = 0;

    if ( self._id_5122 == "bar" || self._id_5122 == "bar_shader" )
    {
        if ( self._id_0048 != 0.5 )
            self._id_0048 = 0.5;

        self._id_21DF._id_7881 = 0;

        if ( self._id_21DF._id_0048 != 1 )
            self._id_21DF._id_0048 = 1;
    }
    else if ( self._id_0048 != 1 )
        self._id_0048 = 1;
}

_id_5CD8()
{
    self endon( "death" );

    if ( !self._id_7881 )
        self._id_0048 = 1;

    for (;;)
    {
        if ( self._id_5F33 >= self._id_5CA4 )
        {
            if ( !self._id_7881 )
            {
                self _meth_80EB( 0.3 );
                self._id_0048 = 0.2;
                wait 0.35;
                self _meth_80EB( 0.3 );
                self._id_0048 = 1;
            }

            wait 0.7;
            continue;
        }

        if ( !self._id_7881 && self._id_0048 != 1 )
            self._id_0048 = 1;

        wait 0.05;
    }
}

_id_484D()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < self._id_357B.size; var_1++ )
    {
        if ( isdefined( self._id_357B[var_1] ) )
            var_0[var_0.size] = self._id_357B[var_1];
    }

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        var_0[var_1] _id_D640( _id_6C0F() );

    if ( self._id_5122 == "bar" || self._id_5122 == "bar_shader" )
        self._id_21DF _meth_809C();

    self _meth_809C();
}

_id_D5AE( var_0 )
{
    self _meth_8378( var_0, self._id_0504, self._id_021B );
    self._id_D967 = var_0;
}

_id_6AB1( var_0 )
{
    return self._id_D967;
}

_id_D5AF( var_0, var_1 )
{
    self _meth_8378( self._id_D967, var_0, var_1 );
}

_id_D8EF( var_0 )
{
    self._id_0504 = var_0;
}

_id_D5A3( var_0 )
{
    self._id_021B = var_0;
}

_id_D6CB( var_0, var_1 )
{
    self._id_0504 = var_0;
    self._id_021B = var_1;
}

_id_FC2C()
{
    for ( var_0 = 0; var_0 < self._id_357B.size; var_0++ )
    {
        var_1 = self._id_357B[var_0];
        var_1 _id_D681( var_1._id_033D, var_1._id_C2EF, var_1._id_10FD4, var_1._id_10FF2 );
    }
}

_id_F49C()
{
    self._id_0507 = self._id_10FD4;
    self._id_050A = self._id_10FF2;

    if ( self._id_5122 == "font" )
    {
        self._id_01CB = self._id_22B8;
        self._id_0269 = &"";
    }
    else if ( self._id_5122 == "icon" )
        self _meth_8378( self._id_D967, self._id_0504, self._id_021B );

    self._id_0048 = 0;
}

_id_F4A0( var_0 )
{
    switch ( self._id_5122 )
    {
        case "font":
        case "timer":
            self._id_01CB = 6.3;
            self _meth_8070( var_0 );
            self._id_01CB = self._id_22B8;
            break;
        case "icon":
            self _meth_8378( self._id_D967, self._id_0504 * 6, self._id_021B * 6 );
            self _meth_82AD( var_0, self._id_0504, self._id_021B );
            break;
    }
}

_id_F49B( var_0, var_1 )
{
    var_2 = int( var_0 ) * 1000;
    var_3 = int( var_1 ) * 1000;

    switch ( self._id_5122 )
    {
        case "font":
        case "timer":
            self _meth_836D( var_2 + 250, var_3 + var_2, var_2 + 250 );
            break;
        default:
            break;
    }
}

_id_F49E( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "left";

    switch ( var_1 )
    {
        case "left":
            self._id_0507 += 1000;
            break;
        case "right":
            self._id_0507 -= 1000;
            break;
        case "up":
            self._id_050A -= 1000;
            break;
        case "down":
            self._id_050A += 1000;
            break;
    }

    self _meth_8238( var_0 );
    self._id_0507 = self._id_10FD4;
    self._id_050A = self._id_10FF2;
}

_id_F49F( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "left";

    var_2 = self._id_10FD4;
    var_3 = self._id_10FF2;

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

    self._id_0048 = 1;
    self _meth_8238( var_0 );
    self._id_0507 = var_2;
    self._id_050A = var_3;
}

_id_F4A1( var_0 )
{
    switch ( self._id_5122 )
    {
        case "font":
        case "timer":
            self _meth_8070( var_0 );
            self._id_01CB = 6.3;
        case "icon":
            self _meth_82AD( var_0, self._id_0504 * 6, self._id_021B * 6 );
            break;
    }
}

_id_F494( var_0 )
{
    self _meth_80EB( var_0 );

    if ( isdefined( self._id_9C52 ) )
        self._id_0048 = self._id_9C52;
    else
        self._id_0048 = 1;
}

_id_F495( var_0 )
{
    self _meth_80EB( 0.15 );
    self._id_0048 = 0;
}

_id_EF8D( var_0, var_1, var_2, var_3, var_4 )
{
    if ( level._id_74C4 )
        return;

    if ( !_id_31D7( var_0 ) )
        return;

    if ( scripts\cp_mp\utility\game_utility::_id_88FD() )
    {
        var_5 = scripts\mp\utility\_teams::getteamdata( var_1.team, "players" );

        if ( isdefined( var_5 ) )
        {
            foreach ( var_7 in var_5 )
            {
                if ( !isdefined( var_7 ) || !scripts\mp\utility\_player::_id_89ED( var_7 ) || var_7 scripts\mp\gametypes\br_public.gsc::_id_8990() )
                    continue;

                if ( !istrue( var_4 ) )
                    var_7 thread scripts\mp\_hud_message::showsplash( var_0, var_3, var_1 );
            }

            return;
        }
    }
    else
    {
        foreach ( var_7 in level.players )
        {
            if ( var_7 _meth_81D2() )
            {
                var_10 = var_7 _meth_8178();

                if ( isdefined( var_10 ) && isdefined( var_2 ) && var_10.team != var_2 )
                    continue;
            }
            else
            {
                if ( isdefined( var_2 ) && var_7.team != var_2 )
                    continue;

                if ( !isplayer( var_7 ) )
                    continue;
            }

            if ( !isdefined( var_4 ) )
                var_7 thread scripts\mp\_hud_message::showsplash( var_0, var_3, var_1 );
        }
    }
}

_id_88ED( var_0 )
{
    var_1 = 0;

    if ( issubstr( var_0, "used_" ) )
    {
        var_2 = strtok( var_0, "_" );
        var_3 = undefined;

        foreach ( var_5 in var_2 )
        {
            if ( var_5 == "used" )
                continue;

            if ( !isdefined( var_3 ) )
            {
                var_3 = var_5;
                continue;
            }

            var_3 = var_3 + "_" + var_5;
        }

        if ( isdefined( var_3 ) && isdefined( level._id_8DD5._id_EA18._id_EC74[var_3] ) )
            var_1 = 1;
    }

    return var_1;
}

_id_883E( var_0 )
{
    return issubstr( var_0, "callout_" );
}

_id_68FD( var_0 )
{
    var_1 = undefined;
    var_2 = strtok( var_0, "_" );

    foreach ( var_4 in var_2 )
    {
        if ( var_4 == "callout" )
            continue;

        if ( !isdefined( var_1 ) )
        {
            var_1 = var_4;
            continue;
        }

        var_1 = var_1 + "_" + var_4;
    }

    return var_1;
}

_id_31D7( var_0 )
{
    var_1 = 1;

    if ( scripts\mp\utility\_game::getgametype() == "arm" )
    {
        if ( _id_88ED( var_0 ) )
            var_1 = 0;
        else if ( _id_883E( var_0 ) )
        {
            var_2 = _id_68FD( var_0 );

            switch ( var_2 )
            {
                case "4xkill":
                case "6xkill":
                case "5xkill":
                case "firstblood":
                case "9xkill":
                case "8xkill":
                case "7xkill":
                case "3xkill":
                    var_1 = 0;
                    break;
            }
        }
    }
    else if ( scripts\mp\utility\_game::getgametype() == "br" )
    {
        if ( _id_883E( var_0 ) )
        {
            var_2 = _id_68FD( var_0 );

            switch ( var_2 )
            {
                case "4xkill":
                case "6xkill":
                case "5xkill":
                case "firstblood":
                case "9xkill":
                case "8xkill":
                case "7xkill":
                case "3xkill":
                    var_1 = 0;
                    break;
            }
        }
    }

    return var_1;
}
