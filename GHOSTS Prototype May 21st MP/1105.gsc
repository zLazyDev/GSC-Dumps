
_id_275E()
{
    level._id_21CA = 0;
    _id_0362::_id_08EF( _func_00E0( "wire", "targetname" ), ::_id_44B5 );
    var_0 = _func_00E0( "shutter_left", "targetname" );
    var_1 = _func_00E0( "shutter_right_open", "targetname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_0[var_0.size] = var_1[var_2];

    var_1 = _func_00E0( "shutter_left_closed", "targetname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_0[var_0.size] = var_1[var_2];

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        var_3 = var_0[var_2];
        var_3 _meth_816C( ( var_3._id_002F[0], var_3._id_002F[1] + 180, var_3._id_002F[2] ), 0.1 );
    }

    wait 0.2;

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        var_0[var_2]._id_3B99 = var_0[var_2]._id_002F[1];

    var_4 = _func_00E0( "shutter_right", "targetname" );
    var_1 = _func_00E0( "shutter_left_open", "targetname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_4[var_4.size] = var_1[var_2];

    var_1 = _func_00E0( "shutter_right_closed", "targetname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
        var_4[var_4.size] = var_1[var_2];

    for ( var_2 = 0; var_2 < var_4.size; var_2++ )
        var_4[var_2]._id_3B99 = var_4[var_2]._id_002F[1];

    var_1 = undefined;
    var_5 = "left";

    for (;;)
    {
        _id_0362::_id_08EF( var_0, ::_id_38F8, var_5 );
        _id_0362::_id_08EF( var_4, ::_id_38F9, var_5 );
        level waittill( "wind blows", var_5 );
    }
}

_id_44AC()
{
    for (;;)
    {
        var_0 = "left";

        if ( _func_003B( 100 ) > 50 )
            var_0 = "right";

        level notify( "wind blows", var_0 );
        wait( 2 + _func_003C( 10 ) );
    }
}

_id_38F8( var_0, var_1 )
{
    level._id_21CA++;
    level endon( "wind blows" );
    var_2 = var_0._id_3B99;

    if ( var_1 == "left" )
        var_2 += 179.9;

    var_3 = 0.2;
    var_0 _meth_816C( ( var_0._id_002F[0], var_2, var_0._id_002F[2] ), var_3 );
    wait( var_3 + 0.1 );

    for (;;)
    {
        var_4 = _func_003B( 80 );

        if ( _func_003B( 100 ) > 50 )
            var_4 *= -1;

        var_2 = var_0._id_002F[1] + var_4;
        var_5 = var_0._id_002F[1] + var_4 * -1;

        if ( var_2 < var_0._id_3B99 || var_2 > var_0._id_3B99 + 179 )
            var_2 = var_5;

        var_6 = _func_0047( var_0._id_002F[1] - var_2 );
        var_3 = var_6 * 0.02 + _func_003C( 2 );

        if ( var_3 < 0.3 )
            var_3 = 0.3;

        var_0 _meth_816C( ( var_0._id_002F[0], var_2, var_0._id_002F[2] ), var_3, var_3 * 0.5, var_3 * 0.5 );
        wait( var_3 );
    }
}

_id_38F9( var_0, var_1 )
{
    level._id_21CA++;
    level endon( "wind blows" );
    var_2 = var_0._id_3B99;

    if ( var_1 == "left" )
        var_2 += 179.9;

    var_3 = 0.2;
    var_0 _meth_816C( ( var_0._id_002F[0], var_2, var_0._id_002F[2] ), var_3 );
    wait( var_3 + 0.1 );

    for (;;)
    {
        var_4 = _func_003B( 80 );

        if ( _func_003B( 100 ) > 50 )
            var_4 *= -1;

        var_2 = var_0._id_002F[1] + var_4;
        var_5 = var_0._id_002F[1] + var_4 * -1;

        if ( var_2 < var_0._id_3B99 || var_2 > var_0._id_3B99 + 179 )
            var_2 = var_5;

        var_6 = _func_0047( var_0._id_002F[1] - var_2 );
        var_3 = var_6 * 0.02 + _func_003C( 2 );

        if ( var_3 < 0.3 )
            var_3 = 0.3;

        var_0 _meth_816C( ( var_0._id_002F[0], var_2, var_0._id_002F[2] ), var_3, var_3 * 0.5, var_3 * 0.5 );
        wait( var_3 );
    }
}

_id_44B5( var_0 )
{
    var_1 = _func_00E0( var_0._id_0275, "targetname" );
    var_2 = var_1[0]._id_01A8;
    var_3 = var_1[1]._id_01A8;
    var_4 = _func_0060( var_2 - var_3 );
    var_5 = _func_002D( "script_model", ( 0, 0, 0 ) );
    var_5._id_01A8 = var_2 * 0.5 + var_3 * 0.5;
    var_5._id_002F = var_4;
    var_0 _meth_800F( var_5 );
    var_6 = 2;
    var_7 = 0.9;
    var_8 = 4 + _func_003C( 2 );
    var_5 _meth_816F( var_8 * 0.5, 0.2 );
    wait 0.2;

    for (;;)
    {
        var_9 = var_6 + _func_003C( var_7 ) - var_7 * 0.5;
        var_5 _meth_816F( var_8, var_9, var_9 * 0.5, var_9 * 0.5 );
        wait( var_9 );
        var_5 _meth_816F( var_8 * -1, var_9, var_9 * 0.5, var_9 * 0.5 );
        wait( var_9 );
    }
}
