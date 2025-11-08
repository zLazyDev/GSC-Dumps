
_id_275E()
{
    self._id_08A8 = "none";
    self _meth_837F( self._id_01A8 );
    self _meth_8385( "face angle abs", self._id_002F );
    self _meth_8386( "anim deltas" );
    self _meth_8387( "gravity" );
    _id_4110();
}

_id_16D8()
{
    if ( _func_0012( self._id_2FBA ) )
    {
        self _meth_8389( self._id_2FBA );
        self._id_2FBA = undefined;
    }
}

_id_4110()
{
    self endon( "killanimscript" );

    for (;;)
    {
        var_0 = _id_13E4();

        if ( var_0 != self._id_08A8 )
            _id_1767( var_0 );

        _id_40B4();

        switch ( self._id_08A8 )
        {
            case "idle_combat":
                wait 0.2;
                break;
            case "idle_noncombat":
                wait 0.5;
                break;
            default:
                wait 1;
                break;
        }
    }
}

_id_13E4()
{
    if ( _id_389D() )
        return "idle_combat";
    else
        return "idle_noncombat";
}

_id_1767( var_0 )
{
    _id_17F1( self._id_08A8 );
    self._id_08A8 = var_0;
    _id_2F1B();
}

_id_17F1( var_0 )
{
    if ( _func_0012( self._id_2FBA ) )
    {
        self _meth_8389( self._id_2FBA );
        self._id_2FBA = undefined;
    }
}

_id_2F1B()
{
    if ( self._id_08A8 == "idle_combat" )
        self _meth_8398( "attack_idle" );
    else
        self _meth_8398( "casual_idle" );
}

_id_40B4()
{
    var_0 = undefined;

    if ( _func_0012( self._id_00B2 ) && _func_0057( self._id_00B2._id_01A8, self._id_01A8 ) < 1048576 )
        var_0 = self._id_00B2;
    else if ( _func_0012( self._id_01AB ) )
        var_0 = self._id_01AB;

    if ( _func_0012( var_0 ) )
    {
        var_1 = var_0._id_01A8 - self._id_01A8;
        var_2 = _func_0060( var_1 );

        if ( _func_0047( _func_0052( var_2[1] - self._id_002F[1] ) ) > 1 )
            _id_3FB6( var_2[1] );
    }
}

_id_389D()
{
    return _func_0012( self._id_00B2 ) && _func_00E5( self._id_00B2 ) && _func_0057( self._id_01A8, self._id_00B2._id_01A8 ) < 1000000;
}

_id_1E3E( var_0 )
{
    if ( _id_389D() )
    {
        if ( var_0 < 0 )
            return "attack_turn_right_45";
        else
            return "attack_turn_left_45";
    }
    else if ( var_0 < -135 || var_0 > 135 )
        return "casual_turn_180";
    else if ( var_0 < 0 )
        return "casual_turn_right_90";
    else
        return "casual_turn_left_90";
}

_id_3FB6( var_0 )
{
    var_1 = self._id_002F[1];
    var_2 = _func_0052( var_0 - var_1 );

    if ( -0.5 < var_2 && var_2 < 0.5 )
        return;

    if ( -10 < var_2 && var_2 < 10 )
    {
        _id_32B1( var_0, 2 );
        return;
    }

    var_3 = _id_1E3E( var_2 );
    var_4 = self _meth_8399( var_3, 0 );
    var_5 = _func_002A( var_4 );
    var_6 = _func_020D( var_4 );
    self _meth_8386( "anim angle delta" );

    if ( _func_002B( var_4, "turn_begin" ) && _func_002B( var_4, "turn_end" ) )
    {
        maps\mp\agents\_scriptedagents::_id_2DE2( var_3, 0, "turn_in_place", "turn_begin" );
        var_7 = _func_002C( var_4, "turn_begin" );
        var_8 = _func_002C( var_4, "turn_end" );
        var_9 = ( var_8[0] - var_7[0] ) * var_5;
        var_10 = _func_0052( var_2 - var_6[1] );
        var_11 = _func_0047( var_10 ) / var_9 / 20;
        var_11 = var_11 * 3.14159 / 180;
        var_12 = ( 0, _func_0052( self._id_002F[1] + var_10 ), 0 );
        self._id_2FBA = self _meth_838A();
        self _meth_8389( var_11 );
        self _meth_8385( "face angle abs", var_12 );
        maps\mp\agents\_scriptedagents::_id_43B6( "turn_in_place", "turn_end" );
        self _meth_8389( self._id_2FBA );
        self._id_2FBA = undefined;
        maps\mp\agents\_scriptedagents::_id_43B6( "turn_in_place", "end" );
    }
    else
    {
        self._id_2FBA = self _meth_838A();
        var_11 = _func_0047( _func_0052( var_2 - var_6[1] ) ) / var_5 / 20;
        var_11 = var_11 * 3.14159 / 180;
        self _meth_8389( var_11 );
        var_12 = ( 0, _func_0052( var_0 - var_6[1] ), 0 );
        self _meth_8385( "face angle abs", var_12 );
        maps\mp\agents\_scriptedagents::_id_2DE2( var_3, 0, "turn_in_place" );
        self _meth_8389( self._id_2FBA );
        self._id_2FBA = undefined;
    }

    self _meth_8386( "anim deltas" );
    _id_2F1B();
}

_id_32B1( var_0, var_1 )
{
    if ( _func_0047( _func_0052( var_0 - self._id_002F[1] ) ) <= var_1 )
        return;

    var_2 = ( 0, var_0, 0 );
    self _meth_8385( "face angle abs", var_2 );

    while ( _func_0052( var_0 - self._id_002F[1] ) > var_1 )
        wait 0.1;
}
