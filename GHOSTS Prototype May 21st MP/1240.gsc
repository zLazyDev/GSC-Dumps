
_id_275E()
{
    self endon( "killanimscript" );
    self._id_0B2C = 0;
    self _meth_8387( "gravity" );
    _id_3B80();
    _id_1008();
}

_id_16D8()
{
    self._id_0B2C = 0;
    _id_0DC1( undefined );
    self _meth_8384( 1, 1 );
}

_id_379C()
{
    thread _id_4337();
    thread _id_4339();
    thread _id_433C();
}

_id_1008()
{
    _id_379C();
    self _meth_8386( "code_move" );
    self _meth_8385( "face motion" );
    _id_36EF( self._id_0185 );
}

_id_36EF( var_0 )
{
    if ( var_0 == "sprint" )
        self _meth_8398( var_0, 0, 1.6 );
    else
        self _meth_8398( var_0 );
}

_id_4337()
{
    self endon( "dogmove_endwait_runwalk" );
    var_0 = self._id_0185;

    for (;;)
    {
        if ( var_0 != self._id_0185 )
        {
            _id_36EF( self._id_0185 );
            var_0 = self._id_0185;
        }

        wait 0.1;
    }
}

_id_156A( var_0 )
{
    var_1 = _func_0060( var_0 );
    var_2 = _func_0052( var_1[1] - self._id_002F[1] );
    var_3 = maps\mp\agents\_scriptedagents::_id_1C42( var_2 );

    if ( var_3 == 4 )
    {
        _id_1008();
        return;
    }

    var_4 = "sharp_turn";
    var_5 = self _meth_8399( var_4, var_3 );
    var_6 = _func_0037( var_5 );
    self _meth_8386( "anim deltas" );
    self _meth_8385( "face angle abs", ( 0, _func_0052( var_1[1] - var_6 ), 0 ) );
    maps\mp\agents\_scriptedagents::_id_2DE2( var_4, var_3, "sharp_turn", "code_move" );
    _id_1008();
}

_id_4339()
{
    self endon( "dogmove_endwait_sharpturn" );
    self waittill( "path_dir_change", var_0 );
    _id_0DC1( "sharpturn" );
    _id_156A( var_0 );
}

_id_433C()
{
    self endon( "dogmove_endwait_stop" );
    self waittill( "stop_soon" );

    if ( _func_0012( self.barrivalsenabled ) && !self.barrivalsenabled )
    {
        thread _id_433C();
        return;
    }

    var_0 = _id_1E03();
    var_1 = self _meth_8399( var_0._id_3BA3, var_0._id_21DD );
    var_2 = _func_0036( var_1 );
    var_3 = _func_0037( var_1 );
    var_4 = self _meth_83A7();
    var_5 = var_4 - self._id_01A8;

    if ( _func_0058( var_5 ) + 12 < _func_0058( var_2 ) )
    {
        thread _id_433C();
        return;
    }

    var_6 = _id_1E04();
    var_7 = _id_0D76( var_6._id_2F63, var_6._id_002F[1], var_2, var_3 );
    var_8 = maps\mp\agents\_scriptedagents::_id_1613( var_7 );

    if ( !_func_0012( var_8 ) )
    {
        thread _id_433C();
        return;
    }

    if ( !maps\mp\agents\_scriptedagents::_id_0DE8( var_6._id_2F63, var_8 ) )
    {
        thread _id_433C();
        return;
    }

    _id_0DC1( "stop" );
    thread _id_4332();
    thread _id_433A();

    if ( _func_0057( var_7, self._id_01A8 ) > 4 )
    {
        self _meth_837E( var_7 );
        thread _id_4321();
        self waittill( "waypoint_reached" );
        self notify( "dogmove_endwait_blockedwhilestopping" );
    }

    var_9 = var_4 - self._id_01A8;
    var_10 = _func_0060( var_9 );
    var_11 = ( 0, var_10[1] - var_3, 0 );
    var_12 = maps\mp\agents\_scriptedagents::_id_1C48( var_4 - self._id_01A8, var_2 );
    self _meth_8386( "anim deltas" );
    self _meth_8385( "face angle abs", var_11, ( 0, var_10[1], 0 ) );
    self _meth_8384( var_12._id_44EB, var_12._id_02D2 );
    maps\mp\agents\_scriptedagents::_id_2DE2( var_0._id_3BA3, var_0._id_21DD, "move_stop", "end" );
    self _meth_837F( self._id_01A8 );
}

_id_4332()
{
    self endon( "killanimscript" );
    self endon( "dogmove_endwait_pathsetwhilestopping" );
    var_0 = self _meth_8380();
    self waittill( "path_set" );
    var_1 = self _meth_8380();

    if ( _func_0057( var_0, var_1 ) < 1 )
    {
        thread _id_4332();
        return;
    }

    self notify( "dogmove_endwait_stop" );
    self notify( "dogmove_endwait_sharpturnwhilestopping" );
    _id_1008();
}

_id_433A()
{
    self endon( "killanimscript" );
    self endon( "dogmove_endwait_sharpturnwhilestopping" );
    self waittill( "path_dir_change", var_0 );
    self notify( "dogmove_endwait_pathsetwhilestopping" );
    self notify( "dogmove_endwait_stop" );
    _id_156A( var_0 );
}

_id_4321()
{
    self endon( "killanimscript" );
    self endon( "dogmove_endwait_blockedwhilestopping" );
    self waittill( "path_blocked" );
    self notify( "dogmove_endwait_stop" );
    self _meth_837E( undefined );
}

_id_433D()
{
    self endon( "killanimscript" );
    self endon( "dogmove_endwait_stopearly" );
    var_0 = self _meth_8399( "move_stop_4", 0 );
    var_1 = _func_0036( var_0 );
    var_2 = _func_0058( var_1 );
    var_3 = self._id_2F91 + var_2;
    var_4 = var_3 * var_3;

    if ( _func_0057( self._id_01A8, self._id_01AB._id_01A8 ) <= var_4 )
        return;

    for (;;)
    {
        if ( !_func_0012( self._id_01AB ) )
            break;

        if ( _func_0057( self._id_01A8, self._id_01AB._id_01A8 ) < var_4 )
        {
            var_5 = self _meth_807A( var_1 );
            self _meth_837F( var_5 );
            break;
        }

        wait 0.1;
    }
}

_id_0DC1( var_0 )
{
    var_1 = [ "runwalk", "sharpturn", "stop", "pathsetwhilestopping", "blockedwhilestopping", "sharpturnwhilestopping", "stopearly" ];
    var_2 = _func_0012( var_0 );
    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_2 && var_4 == var_0 )
            continue;

        self notify( "dogmove_endwait_" + var_4 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3B80()
{
    var_0 = self _meth_821B();

    if ( _func_0012( var_0 ) )
        var_1 = var_0._id_01A8;
    else
        var_1 = self _meth_83A7();

    if ( _func_0057( var_1, self._id_01A8 ) < 10000 )
        return;

    var_2 = self _meth_83A6();
    var_3 = _func_0060( var_2 );
    var_4 = _func_0052( var_3[1] - self._id_002F[1] );
    var_5 = maps\mp\agents\_scriptedagents::_id_1C42( var_4 );
    var_6 = self _meth_8399( "move_start", var_5 );
    var_7 = _func_0036( var_6 );
    var_8 = _func_006A( var_7, self._id_002F ) + self._id_01A8;

    if ( !maps\mp\agents\_scriptedagents::_id_0DE8( self._id_01A8, var_8 ) )
        return;

    var_9 = _func_020D( var_6 );
    self _meth_8386( "anim deltas" );

    if ( 3 <= var_5 && var_5 <= 5 )
        self _meth_8385( "face angle abs", ( 0, _func_0052( var_3[1] - var_9[1] ), 0 ) );
    else
        self _meth_8385( "face angle abs", self._id_002F );

    self._id_0B2C = 1;
    maps\mp\agents\_scriptedagents::_id_2DE2( "move_start", var_5, "move_start", "code_move" );
    self._id_0B2C = 0;
}

_id_1E04()
{
    var_0 = _func_00E3();

    if ( _func_0012( self._id_0192 ) )
    {
        var_0._id_2F63 = self._id_0192._id_01A8;
        var_0._id_002F = self._id_0192._id_002F;
    }
    else
    {
        var_1 = self _meth_83A7();
        var_0._id_2F63 = var_1;
        var_0._id_002F = _func_0060( self _meth_83A6() );
    }

    return var_0;
}

_id_1E03( var_0 )
{
    if ( _func_0012( self._id_0192 ) )
    {
        var_1 = self._id_0192._id_002F[1] - self._id_002F[1];
        var_2 = maps\mp\agents\_scriptedagents::_id_1C42( var_1 );
    }
    else
        var_2 = 4;

    var_3 = _func_00E3();
    var_3._id_3BA3 = "move_stop";
    var_3._id_21DD = var_2;
    return var_3;
}

_id_0D76( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1 - var_3;
    var_5 = ( 0, var_4, 0 );
    var_6 = _func_0066( var_5 );
    var_7 = _func_0065( var_5 );
    var_8 = var_6 * var_2[0];
    var_9 = var_7 * var_2[1];
    return var_0 - var_8 + var_9;
}

_id_14CD()
{
    var_0 = _func_0050( self._id_0149 / 25.0, -1, 1 );

    if ( var_0 > 0 )
        return;

    return;
}
