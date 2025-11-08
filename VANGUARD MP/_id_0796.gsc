
_id_D89B( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self.owner setclientomnvar( "ui_out_of_range", 0 );

    if ( !isdefined( var_1 ) )
        var_1 = var_0.origin;

    if ( !isdefined( var_4 ) )
        var_4 = 4000000;

    if ( !isdefined( var_5 ) )
        var_5 = 16000000;

    if ( isdefined( var_2 ) )
        var_0 thread _id_10ACC( var_2, var_3, var_4, var_5 );
    else
        var_0 thread _id_10ACD( var_1, var_4, var_5 );
}

_id_10ACC( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );

    if ( !isdefined( var_1 ) )
        var_1 = "tag_origin";

    for (;;)
    {
        if ( !isdefined( var_0 ) )
        {
            self.owner setclientomnvar( "ui_out_of_range", 0 );
            return;
        }

        var_4 = var_0 _meth_817B( var_1 );
        var_5 = distancesquared( self.origin, var_4 );

        if ( scripts\common\utility::_id_87D4() )
        {
            var_6 = var_5 / var_3;

            if ( var_6 <= 1 )
                self.owner setclientomnvar( "ui_out_of_range_meter", _func_0217( var_6 ) );
        }

        if ( var_5 >= var_2 )
            _id_10BC1( var_4, var_2, var_3, var_0, var_1 );

        waitframe;
    }
}

_id_10ACD( var_0, var_1, var_2 )
{
    self endon( "death" );

    for (;;)
    {
        var_3 = distancesquared( self.origin, var_0 );

        if ( scripts\common\utility::_id_87D4() )
        {
            var_4 = var_3 / var_2;

            if ( var_4 <= 1 )
                self.owner setclientomnvar( "ui_out_of_range_meter", _func_0217( var_4 ) );
        }

        if ( var_3 >= var_1 )
            _id_10BC1( var_0, var_1, var_2 );

        waitframe;
    }
}

_id_10BC1( var_0, var_1, var_2, var_3, var_4 )
{
    for (;;)
    {
        if ( isdefined( var_3 ) )
            var_0 = var_3 _meth_817B( var_4 );

        var_5 = distancesquared( self.origin, var_0 );
        var_6 = var_5 / var_2;
        self.owner setclientomnvar( "ui_out_of_range", var_6 );

        if ( scripts\common\utility::_id_87D4() )
            self.owner setclientomnvar( "ui_out_of_range_meter", _func_0217( var_6 ) );

        if ( isdefined( self.owner._id_AD12 ) )
            self.owner thread [[ self.owner._id_AD12 ]]( self.owner );

        if ( var_5 >= var_2 )
        {
            var_7 = makeweapon( "s4_v2_mp" );
            var_8 = "MOD_EXPLOSIVE";
            self.owner setclientomnvar( "ui_out_of_range", 0 );
            self _meth_80B8( 10000, self.origin, self.owner, self.owner, var_8, var_7 );
            break;
        }
        else if ( var_5 < var_1 )
        {
            self.owner setclientomnvar( "ui_out_of_range", 0 );
            break;
        }

        waitframe;
    }
}
