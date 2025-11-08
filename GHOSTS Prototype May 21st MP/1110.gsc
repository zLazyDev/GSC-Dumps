
_id_21FD()
{
    var_0 = [];
    var_1 = _func_00E0( "zipline", "targetname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = _id_0477::_id_113E( "neutral", var_1[var_2], var_0, ( 0, 0, 0 ) );
        var_3 _id_0477::_id_07D9( "any" );
        var_3 _id_0477::_id_37A7( 0.25 );
        var_3 _id_0477::_id_37A6( &"MP_ZIPLINE_USE" );
        var_3 _id_0477::_id_37A5( &"MP_ZIPLINE_USE" );
        var_3 _id_0477::_id_37AB( "any" );
        var_3._id_2C09 = ::_id_2C09;
        var_3._id_2C70 = ::_id_2C70;
        var_4 = [];
        var_5 = _func_00DF( var_1[var_2]._id_0275, "targetname" );

        if ( !_func_0012( var_5 ) )
        {

        }

        while ( _func_0012( var_5 ) )
        {
            var_4[var_4.size] = var_5;

            if ( _func_0012( var_5._id_0275 ) )
            {
                var_5 = _func_00DF( var_5._id_0275, "targetname" );
                continue;
            }

            break;
        }

        var_3._id_3D71 = var_4;
    }

    _func_0074( "tag_player" );
}

_id_2C09( var_0 )
{
    var_0 _meth_82D3( "scrambler_pullout_lift_plr" );
}

_id_2C70( var_0 )
{
    var_0 thread _id_44F2( self );
}

_id_44F2( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "zipline_drop" );
    level endon( "game_ended" );
    var_1 = _func_002D( "script_origin", var_0._id_028B._id_01A8 );
    var_1._id_01A8 = var_0._id_028B._id_01A8;
    var_1._id_002F = self._id_002F;
    var_1 _meth_802C( "tag_player" );
    self _meth_8015( var_1, "tag_player", 1, 180, 180, 180, 180 );
    thread _id_4404( var_1 );
    thread _id_4406( var_1 );
    var_2 = var_0._id_3D71;

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = _func_0055( var_1._id_01A8, var_2[var_3]._id_01A8 ) / 600;
        var_5 = 0.0;

        if ( var_3 == 0 )
            var_5 = var_4 * 0.2;

        var_1 _meth_8165( var_2[var_3]._id_01A8, var_4, var_5 );

        if ( var_1._id_002F != var_2[var_3]._id_002F )
            var_1 _meth_816C( var_2[var_3]._id_002F, var_4 * 0.8 );

        wait( var_4 );
    }

    self notify( "destination" );
    self _meth_8011();
    var_1 _meth_802B();
}

_id_4406( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "destination" );
    level endon( "game_ended" );
    self _meth_8150( "zipline_drop", "+gostand" );
    self waittill( "zipline_drop" );
    self _meth_8011();
    var_0 _meth_802B();
}

_id_4404( var_0 )
{
    self endon( "disconnect" );
    self endon( "destination" );
    self endon( "zipline_drop" );
    level endon( "game_ended" );
    self waittill( "death" );
    self _meth_8011();
    var_0 _meth_802B();
}
