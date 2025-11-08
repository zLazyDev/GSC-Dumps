
_id_275E()
{
    self endon( "killanimscript" );

    if ( !_func_0012( level._id_14FC ) )
        _id_229B();

    var_0 = self _meth_821B();
    var_1 = self _meth_821C();
    var_2 = undefined;
    var_2 = level._id_14FC[var_0._id_0034];

    if ( !_func_0012( var_2 ) )
        return;

    var_3 = var_1._id_01A8 - var_0._id_01A8;
    var_4 = ( var_3[0], var_3[1], 0 );
    var_5 = _func_0060( var_4 );
    self _meth_8385( "face angle abs", var_5 );
    self _meth_8386( "anim deltas" );
    var_6 = self _meth_8399( var_2, 0 );
    var_7 = _func_0036( var_6, 0, 1 );
    var_8 = maps\mp\agents\_scriptedagents::_id_1C48( var_3, var_7 );
    self _meth_8387( "noclip" );

    if ( var_3[2] > 0 )
    {
        if ( var_7[2] > 0 )
            self _meth_8384( var_8._id_44EB, var_8._id_02D2 );
        else
        {
            var_9 = _func_002A( var_6 );
            self _meth_838E( var_0._id_01A8, var_1._id_01A8, var_9 );
        }

        maps\mp\agents\_scriptedagents::_id_2DE2( var_2, 0, "traverse" );
    }
    else
    {
        var_10 = _func_002C( var_6, "gravity on" );

        if ( var_10.size > 0 )
        {
            self _meth_8384( var_8._id_44EB, 1 );
            maps\mp\agents\_scriptedagents::_id_2DE2( var_2, 0, "traverse", "gravity on" );
            var_11 = _func_0036( var_6, 0, var_10[0] );
            var_12 = var_11[2] - var_7[2];

            if ( _func_0047( var_12 ) > 0 )
            {
                var_13 = self._id_01A8[2] - var_1._id_01A8[2];
                var_14 = var_13 / var_12;
                self _meth_8384( var_8._id_44EB, var_14 );
                var_15 = _func_0050( 2 / var_14, 0.5, 1 );
                var_16 = var_2 + "_norestart";
                self _meth_8398( var_16, 0, var_15 );
            }

            maps\mp\agents\_scriptedagents::_id_43B6( "traverse", "code_move" );
        }
        else
        {
            self _meth_8384( var_8._id_44EB, var_8._id_02D2 );
            maps\mp\agents\_scriptedagents::_id_2DE2( var_2, 0, "traverse" );
        }

        self _meth_8384( 1, 1 );
    }
}

_id_229B()
{
    level._id_14FC = [];
    level._id_14FC["hjk_tree_hop"] = "traverse_jump_over_24";
    level._id_14FC["jump_across_72"] = "traverse_jump_over_24";
    level._id_14FC["wall_hop"] = "traverse_jump_over_36";
    level._id_14FC["window_2"] = "traverse_jump_over_36";
    level._id_14FC["wall_over_40"] = "traverse_jump_over_36";
    level._id_14FC["wall_over"] = "traverse_jump_over_36";
    level._id_14FC["window_divethrough_36"] = "traverse_jump_over_36";
    level._id_14FC["window_over_40"] = "traverse_jump_over_36";
    level._id_14FC["window_over_quick"] = "traverse_jump_over_36";
    level._id_14FC["jump_up_80"] = "traverse_jump_up_70";
    level._id_14FC["jump_down_80"] = "traverse_jump_down_70";
    level._id_14FC["jump_up_40"] = "traverse_jump_up_40";
    level._id_14FC["jump_down_40"] = "traverse_jump_down_40";
    level._id_14FC["step_up"] = "traverse_jump_up_24";
    level._id_14FC["step_down"] = "traverse_jump_down_24";
    level._id_14FC["jump_down"] = "traverse_jump_down_24";
    level._id_14FC["jump_across"] = "traverse_jump_over_36";
    level._id_14FC["jump_across_100"] = "traverse_jump_over_36";
}
