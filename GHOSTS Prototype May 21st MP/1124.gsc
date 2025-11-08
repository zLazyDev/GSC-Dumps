
_id_21FD()
{
    if ( _id_0454::_id_0BF7() )
    {
        level._id_3CF8 = [];
        level._id_3CF8[0] = "tactics_exit";
        level._id_3CF8[1] = "tactic_none";

        if ( level._id_1AD1 == "dom" )
        {
            level._id_3CF8[2] = "tactic_dom_holdA";
            level._id_3CF8[3] = "tactic_dom_holdB";
            level._id_3CF8[4] = "tactic_dom_holdC";
            level._id_3CF8[5] = "tactic_dom_holdAB";
            level._id_3CF8[6] = "tactic_dom_holdAC";
            level._id_3CF8[7] = "tactic_dom_holdBC";
            level._id_3CF8[8] = "tactic_dom_holdABC";
        }
        else if ( level._id_1AD1 == "war" )
        {
            level._id_3CF8[2] = "tactic_war_hyg";
            level._id_3CF8[3] = "tactic_war_buddy";
            level._id_3CF8[4] = "tactic_war_hp";
            level._id_3CF8[5] = "tactic_war_pincer";
            level._id_3CF8[6] = "tactic_war_ctc";
            level._id_3CF8[7] = "tactic_war_rg";
        }
        else
            return;

        level._id_1913 = [];
        level._id_1913["axis"] = undefined;
        level._id_1913["allies"] = undefined;
        level._id_1917 = [];
        level._id_1917["axis"] = undefined;
        level._id_1917["allies"] = undefined;
        level._id_1919 = [];
        level._id_1919["axis"] = undefined;
        level._id_1919["allies"] = undefined;
        level thread _id_0FD3();
        level thread _id_0FBD();
    }
}

_id_0FBD()
{
    level waittill( "game_ended" );

    if ( _func_0012( level._id_1913["axis"] ) )
    {
        var_0 = 0;
        var_1 = level._id_2EEE;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( _func_01E8( var_2 ) && var_2._id_0278 == "axis" )
                var_0 += var_2._id_01BC["score"];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level._id_1913["axis"]._id_01BC["score"] = var_0;
        level._id_1913["axis"]._id_01EF = var_0;
        level._id_1913["axis"] _id_0488::_id_3B9D( "score", var_0 );
        level._id_1913["axis"] _id_0488::_id_3BB2( "round", "score", var_0 );
    }

    if ( _func_0012( level._id_1913["allies"] ) )
    {
        var_0 = 0;
        var_4 = level._id_2EEE;

        for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
        {
            var_2 = var_4[var_5];

            if ( _func_01E8( var_2 ) && var_2._id_0278 == "allies" )
                var_0 += var_2._id_01BC["score"];
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        level._id_1913["allies"]._id_01BC["score"] = var_0;
        level._id_1913["allies"]._id_01EF = var_0;
        level._id_1913["allies"] _id_0488::_id_3B9D( "score", var_0 );
        level._id_1913["allies"] _id_0488::_id_3BB2( "round", "score", var_0 );
    }
}

_id_0FBF( var_0 )
{
    if ( !_func_0012( self._id_1915[var_0] ) )
    {
        self._id_1915[var_0] = _id_0477::_id_1D54();
        var_1 = ( 0, 0, 0 );
        var_2 = level._id_1510;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( var_3._id_0142 == "_" + var_0 )
            {
                var_1 = var_3._id_1193;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        _func_00CD( self._id_1915[var_0], "invisible", var_1, "compass_obj_fireteam" );
        _func_00D6( self._id_1915[var_0], self _meth_807B() );
    }
}

_id_0FC7()
{
    if ( _func_0012( self._id_0FC1 ) )
        return;

    self._id_0FC1 = 1;
    self._id_0FC8 = "tactic_none";
    self._id_0FC9 = "tactic_none";

    switch ( level._id_1AD1 )
    {
        case "war":
            break;
        case "dom":
            self._id_1915 = [];
            _id_0FBF( "a" );
            _id_0FBF( "b" );
            _id_0FBF( "c" );
            break;
    }
}

_id_0FCB()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "luinotifyserver", var_0, var_1 );

        if ( var_0 != "tactic_select" )
        {
            if ( var_0 == "bot_select" )
            {
                if ( var_1 > 0 )
                    _id_0FC3( "bot_next" );
                else if ( var_1 < 0 )
                    _id_0FC3( "bot_prev" );
            }
            else if ( var_0 == "tactics_menu" )
            {
                if ( var_1 > 0 )
                    _id_0FC3( "tactics_menu" );
                else if ( var_1 <= 0 )
                    _id_0FC3( "tactics_close" );
            }

            continue;
        }

        if ( var_1 >= level._id_3CF8.size )
            continue;

        var_2 = level._id_3CF8[var_1];
        _id_0FC3( var_2 );
    }
}

_id_0FC3( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        return;

    switch ( var_0 )
    {
        case "bot_prev":
            _id_0FD1( 1 );
            break;
        case "bot_next":
            _id_0FD1( 0 );
            break;
        case "tactics_menu":
            self notify( "commander_mode" );

            if ( _func_0012( self._id_19EF ) )
                self._id_19EF notify( "commander_mode" );

            break;
        case "tactics_close":
            self.commander_closed_menu_time = _func_0020();
            self notify( "takeover_bot" );
            break;
        case "tactic_none":
            if ( level._id_1AD1 == "dom" )
            {
                _func_00CF( self._id_1915["a"], "invisible" );
                _func_00CF( self._id_1915["b"], "invisible" );
                _func_00CF( self._id_1915["c"], "invisible" );
            }

            break;
        case "tactic_dom_holdA":
            _func_00CF( self._id_1915["a"], "active" );
            _func_00CF( self._id_1915["b"], "invisible" );
            _func_00CF( self._id_1915["c"], "invisible" );
            break;
        case "tactic_dom_holdB":
            _func_00CF( self._id_1915["a"], "invisible" );
            _func_00CF( self._id_1915["b"], "active" );
            _func_00CF( self._id_1915["c"], "invisible" );
            break;
        case "tactic_dom_holdC":
            _func_00CF( self._id_1915["a"], "invisible" );
            _func_00CF( self._id_1915["b"], "invisible" );
            _func_00CF( self._id_1915["c"], "active" );
            break;
        case "tactic_dom_holdAB":
            _func_00CF( self._id_1915["a"], "active" );
            _func_00CF( self._id_1915["b"], "active" );
            _func_00CF( self._id_1915["c"], "invisible" );
            break;
        case "tactic_dom_holdAC":
            _func_00CF( self._id_1915["a"], "active" );
            _func_00CF( self._id_1915["b"], "invisible" );
            _func_00CF( self._id_1915["c"], "active" );
            break;
        case "tactic_dom_holdBC":
            _func_00CF( self._id_1915["a"], "invisible" );
            _func_00CF( self._id_1915["b"], "active" );
            _func_00CF( self._id_1915["c"], "active" );
            break;
        case "tactic_dom_holdABC":
            _func_00CF( self._id_1915["a"], "active" );
            _func_00CF( self._id_1915["b"], "active" );
            _func_00CF( self._id_1915["c"], "active" );
            break;
        case "tactic_war_rg":
            break;
        case "tactic_war_ctc":
            break;
        case "tactic_war_hp":
            break;
        case "tactic_war_buddy":
            break;
        case "tactic_war_pincer":
            break;
        case "tactic_war_hyg":
            break;
    }

    if ( _id_0362::_id_3C30( var_0, "tactic_" ) )
    {
        self _meth_812A( "earn_superbonus" );

        if ( self._id_0FC8 != var_0 )
        {
            self._id_0FC8 = var_0;
            thread _id_0FCD();

            if ( _func_0012( level._id_0BDE["commander_gametype_tactics"] ) )
                self [[ level._id_0BDE["commander_gametype_tactics"] ]]( var_0 );
        }
    }
}

_id_0FCD()
{
    self notify( "commander_order_ack" );
    self endon( "commander_order_ack" );
    self endon( "disconnect" );
    var_0 = 360000;
    var_1 = var_0;
    var_2 = undefined;

    for (;;)
    {
        wait 0.5;
        var_1 = var_0;
        var_2 = undefined;
        var_3 = self._id_01A8;
        var_4 = self _meth_80D3();

        if ( _func_0012( var_4 ) )
            var_3 = var_4._id_01A8;

        var_5 = level._id_2EEE;

        for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
        {
            var_6 = var_5[var_8];

            if ( _func_0012( var_6 ) && _func_00E5( var_6 ) && _func_01E8( var_6 ) && _func_0012( var_6._id_0278 ) && var_6._id_0278 == self._id_0278 )
            {
                var_7 = _func_0057( var_3, var_6._id_01A8 );

                if ( var_7 < var_1 )
                    var_2 = var_6;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( _func_0012( var_2 ) )
        {
            var_9 = var_2._id_01BC["voicePrefix"];
            var_10 = var_9 + level._id_0ADE["callout_response_generic"];
            var_2 thread _id_046C::_id_156E( var_10, 1, 1 );
            return;
        }
    }
}

_id_0FC6( var_0 )
{
    if ( !_func_0012( self ) )
        return;

    self notify( "commander_hint_fade_out" );

    if ( _func_0012( self._id_0FD4 ) )
    {
        var_1 = self._id_0FD4;

        if ( var_0 > 0 )
        {
            var_1 _meth_82C4( var_0 );
            var_1._id_00DB *= 1.5;
            var_1._id_00F2 = ( 0.3, 0.6, 0.3 );
            var_1._id_00F1 = 1;
            var_1 _meth_82BD( var_0 );
            var_1._id_0067 = ( 0, 0, 0 );
            var_1._id_0028 = 0;
            wait( var_0 );
        }

        var_1 _id_0480::_id_1382();
    }
}

_id_0FC4()
{
    self endon( "disconnect" );
    self endon( "commander_mode" );
    self._id_0FC2 = 1;
    wait 1;

    if ( !_func_0012( self ) )
        return;

    self._id_0FD4 = _id_0480::_id_10FA( "default", 3 );
    self._id_0FD4._id_0067 = ( 1, 1, 1 );
    self._id_0FD4 _meth_82AB( &"MPUI_COMMANDER_HINT" );
    self._id_0FD4._id_02D0 = 0;
    self._id_0FD4._id_02D1 = 20;
    self._id_0FD4._id_0020 = "center";
    self._id_0FD4._id_0021 = "middle";
    self._id_0FD4._id_0115 = "center";
    self._id_0FD4._id_02B5 = "middle";
    self._id_0FD4._id_00E2 = 1;
    self._id_0FD4._id_0028 = 1;
    self._id_0FD4._id_010F = 1;
    self._id_0FD4._id_020F = -1;
    self._id_0FD4 endon( "death" );
    thread _id_0FC5();
    wait 4.0;
    thread _id_0FC6( 0.5 );
}

_id_0FC5()
{
    self endon( "disconnect" );
    self endon( "commander_hint_fade_out" );
    self waittill( "commander_mode" );
    thread _id_0FC6( 0 );
}

_id_2132()
{
    self endon( "disconnect" );
    self._id_2CDD = [];

    for ( var_0 = 0; var_0 < 16; var_0++ )
    {
        self._id_2CDD[var_0] = _id_0480::_id_10FA( "default", 1 );
        self._id_2CDD[var_0]._id_0067 = ( 1, 1, 1 );
        self._id_2CDD[var_0]._id_02D0 = 0;
        self._id_2CDD[var_0]._id_02D1 = 30 + var_0 * 12;
        self._id_2CDD[var_0]._id_0020 = "center";
        self._id_2CDD[var_0]._id_0021 = "top";
        self._id_2CDD[var_0]._id_0115 = "center";
        self._id_2CDD[var_0]._id_02B5 = "top";
        self._id_2CDD[var_0]._id_00E2 = 1;
        self._id_2CDD[var_0]._id_0028 = 1;
        self._id_2CDD[var_0]._id_020F = -1;
        self._id_2CDD[var_0]._id_0035 = 0;
    }

    for (;;)
    {
        var_1 = 0;
        var_2 = [];
        var_3 = self._id_2CDD;

        for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            var_4 = var_3[var_5];

        __asm_var_clear( 6 )
        __asm_var_clear( 4 )
        var_6 = level._id_2EEE;

        for ( var_9 = _func_00B7( var_6 ); _func_0012( var_9 ); var_9 = _func_00B8( var_6, var_9 ) )
        {
            var_7 = var_6[var_9];
            var_8 = 0;

            if ( _func_0012( var_7 ) && var_7._id_0278 == self._id_0278 )
            {
                if ( _func_0012( var_7._id_01AB ) )
                {
                    if ( _id_0362::_id_08E4( var_2, var_7 ) )
                        self._id_2CDD[var_1]._id_0067 = ( 1, 0, 0 );
                    else
                        var_2 = _id_0362::_id_08DF( var_2, var_7 );

                    if ( var_7 != var_7._id_01AB && _id_0362::_id_08E4( var_2, var_7._id_01AB ) )
                        self._id_2CDD[var_1]._id_0067 = ( 1, 0, 0 );
                    else
                        var_2 = _id_0362::_id_08DF( var_2, var_7._id_01AB );

                    if ( var_7 == self )
                        self._id_2CDD[var_1]._id_0067 = ( 1, 0, 0 );
                    else if ( var_7._id_01AB == var_7 )
                        self._id_2CDD[var_1]._id_0067 = ( 1, 0, 0 );
                    else if ( var_7._id_01AB == self )
                        self._id_2CDD[var_1]._id_0067 = ( 0, 1, 0 );
                    else
                        self._id_2CDD[var_1]._id_0067 = ( 1, 1, 1 );
                }
                else if ( _func_0012( var_7._id_0BD5 ) )
                    var_8 = 1;
                else
                    self._id_2CDD[var_1]._id_0067 = ( 1, 1, 0 );
            }
            else
                var_8 = 1;

            if ( !var_8 )
                var_1++;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
        wait 0.1;
    }
}

_id_0FD3()
{
    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
        {
            var_1 = var_0[var_3];

            if ( !_func_0161( var_1 ) && !_func_0012( var_1._id_1914 ) )
            {
                var_1._id_1914 = 1;
                var_1 _meth_8132( "ui_options_menu", 0 );
                var_1._id_0EF2 = ::_id_0FCA;
                var_2 = "allies";

                if ( !_func_0012( var_1._id_0278 ) )
                {
                    if ( level._id_3D80["axis"] < level._id_3D80["allies"] )
                        var_2 = "axis";
                    else if ( level._id_3D80["allies"] < level._id_3D80["axis"] )
                        var_2 = "allies";
                }

                var_1 _id_0484::_id_06D5( var_2 );
                level._id_1913[var_1._id_0278] = var_1;
                var_1 _id_0484::_id_0D46();
                var_1._id_0EF1 = 0;
                var_1._id_4345 = 0;
                var_1 thread _id_2C3B();
                var_1 thread _id_0FCB();
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.05;
    }
}

_id_2C3B()
{
    self endon( "disconnect" );

    for (;;)
    {
        if ( self._id_0278 != "spectator" && self._id_0201 == "spectator" )
        {
            thread _id_0FC7();
            thread _id_42F2();
            thread _id_0FD0();
            return;
        }

        wait 0.05;
    }
}

_id_0FD0()
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "spectating_cycle" );

    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( _func_01E8( var_1 ) && var_1._id_0278 == self._id_0278 )
            {
                thread _id_0FCF( var_1 );
                var_1 thread _id_0FC4();
                return;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.1;
    }
}

_id_294E()
{
    self endon( "disconnect" );
    self endon( "joined_spectators" );

    for (;;)
    {
        self waittill( "commander_mode" );
        var_0 = _id_04B6::_id_2384();
        var_1 = _id_04A3::_id_23E3();

        if ( !_func_00E5( self ) || var_0 || var_1 )
            continue;

        break;
    }

    if ( self._id_0278 == "spectator" )
        return;

    thread _id_42F2();
    self _meth_812A( "mp_card_slide" );
    var_2 = 0;
    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0012( var_4 ) && var_4 != self && _func_01E8( var_4 ) && _func_0012( var_4._id_0278 ) && var_4._id_0278 == self._id_0278 && _func_0012( var_4._id_38FD ) && var_4._id_38FD == 1 )
        {
            var_4 thread _id_3A98( self );
            var_2 = 1;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !var_2 )
        thread _id_048A::_id_3A79();
}

_id_0FBE( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return 0;

    if ( !_func_01E8( var_0 ) )
        return 0;

    if ( !_func_00E5( var_0 ) )
        return 0;

    if ( !var_0._id_0FE6 )
        return 0;

    if ( var_0._id_0278 != self._id_0278 )
        return 0;

    var_1 = var_0 _id_04B6::_id_2384();

    if ( var_1 )
        return 0;

    var_2 = _id_04A3::_id_23E3();

    if ( var_2 )
        return 0;

    return 1;
}

_id_2E33()
{
    for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
    {
        if ( level._id_2EEE[var_0] == self )
            return var_0;
    }

    return -1;
}

_id_0FD1( var_0 )
{
    var_1 = self _meth_80D3();
    var_2 = undefined;
    var_3 = 0;
    var_4 = 1;

    if ( _func_0012( var_0 ) && var_0 == 1 )
        var_4 = -1;

    if ( _func_0012( var_1 ) )
        var_3 = var_1 _id_2E33();

    var_5 = 1;

    for ( var_6 = var_3 + var_4; var_5 < level._id_2EEE.size; var_6 += var_4 )
    {
        var_5++;

        if ( var_6 < 0 )
            var_6 = level._id_2EEE.size - 1;
        else if ( var_6 >= level._id_2EEE.size )
            var_6 = 0;

        if ( !_func_0012( level._id_2EEE[var_6] ) )
            continue;

        if ( _func_0012( var_1 ) && level._id_2EEE[var_6] == var_1 )
            break;

        var_7 = _id_0FBE( level._id_2EEE[var_6] );

        if ( var_7 )
        {
            var_2 = level._id_2EEE[var_6];
            break;
        }
    }

    if ( _func_0012( var_2 ) && ( !_func_0012( var_1 ) || var_2 != var_1 ) )
    {
        thread _id_0FCF( var_2 );
        self _meth_812A( "oldschool_return" );
        var_2 thread _id_3D20();

        if ( _func_0012( var_1 ) )
            var_1 _id_0BDD();
    }
    else
        self _meth_812A( "counter_uav_deactivate" );
}

_id_0FCF( var_0 )
{
    self notify( "commander_spectate_bot" );
    self endon( "commander_spectate_bot" );
    self endon( "commander_spectate_stop" );
    self endon( "disconnect" );

    while ( _func_0012( var_0 ) )
    {
        if ( !self._id_0214 && var_0._id_0201 == "playing" )
        {
            var_1 = var_0 _meth_807B();

            if ( self._id_00E0 != var_1 )
            {
                self _meth_80CF( "none", 0 );
                self _meth_80CF( "freelook", 0 );
                self._id_00E0 = var_1;
                self _meth_80DB( var_0, 6 );
                self._id_19EF = var_0;
                _id_04B6::_id_1024( var_0, 1 );
            }
            else if ( !_func_0012( self._id_06DE ) || _func_0012( var_0._id_06DE ) && self._id_06DE != var_0._id_06DE )
                _id_04B6::_id_101D( var_0 );
        }

        wait 0.05;
    }
}

_id_1BF6()
{
    var_0 = undefined;

    if ( _func_0012( self._id_19EF ) )
        var_0 = self._id_19EF;
    else
        var_0 = self _meth_80D3();

    return var_0;
}

_id_0FD2()
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "spectating_cycle" );

    for (;;)
    {
        var_0 = level._id_2EEE;

        for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
        {
            var_1 = var_0[var_2];

            if ( _func_01E8( var_1 ) && var_1._id_0278 == self._id_0278 )
            {
                _id_3A98( var_1 );
                return;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        wait 0.1;
    }
}

_id_3A98( var_0 )
{
    self._id_19EE = var_0._id_01A8;
    var_1 = var_0 _meth_8104();
    var_1 = ( var_1[0], var_1[1], 0.0 );
    self._id_19ED = ( 0, var_0._id_002F[1], 0 );
    self _meth_806B( var_0 _meth_806A() );
    self._id_0C75 = var_0._id_0C75;
    self._id_0B99 = var_0._id_0B99;
    _id_0FCC( self._id_0B99 );
    self._id_010C = var_0._id_010C;
    self._id_02B4 = var_0._id_02B4;
    _id_3C1A( var_0 );
    var_0 _id_0497::_id_3E76( self );
    var_0 thread _id_048A::_id_3A79();

    if ( _func_01E8( var_0 ) )
    {
        var_0._id_38FD = 1;
        var_0 _id_0BDD();
        self _meth_8373( var_0 );
        self notify( "commander_spectate_stop" );
        var_0 notify( "commander_took_over" );
    }
    else
    {

    }

    thread _id_048A::_id_3A2F();
    self _meth_8103( var_1 );
    _id_08BA();
    _id_04B6::_id_1024( var_0 );
    _func_01E7( self, var_0 );

    if ( _func_01E8( self ) )
    {
        var_0 thread _id_0FCF( self );
        var_0 _meth_8373( undefined );
        self._id_38FD = 0;
        var_0 _meth_812A( "counter_uav_activate" );
        thread _id_3D20();
        var_0._id_0FD5 = undefined;
        var_0._id_255F = self;
        _id_0C6B();
    }
    else
    {
        thread _id_294E();
        self _meth_82D3( "copycat_steal_class" );
        thread _id_3D20();
        self._id_0FD5 = var_0;
        self._id_255F = undefined;

        if ( !_func_0012( self._id_0FC2 ) )
            thread _id_0FC4();
    }
}

_id_3D20()
{
    if ( !_func_0012( self._id_3D21 ) )
    {
        self._id_3D21 = _func_00EE( self );
        self._id_3D21._id_02D0 = 0;
        self._id_3D21._id_02D1 = 0;
        self._id_3D21._id_0020 = "left";
        self._id_3D21._id_0021 = "top";
        self._id_3D21._id_0115 = "fullscreen";
        self._id_3D21._id_02B5 = "fullscreen";
        self._id_3D21 _meth_82AD( "combathigh_overlay", 640, 480 );
        self._id_3D21._id_020F = -10;
        self._id_3D21._id_0035 = 1;
    }

    self._id_3D21._id_0028 = 0.0;
    self._id_3D21 _meth_82BD( 0.25 );
    self._id_3D21._id_0028 = 1.0;
    wait 0.75;
    self._id_3D21 _meth_82BD( 0.5 );
    self._id_3D21._id_0028 = 0.0;
}

_id_42F2()
{
    self endon( "disconnect" );
    self endon( "joined_team" );
    self notify( "takeover_wait_start" );
    self endon( "takeover_wait_start" );

    for (;;)
    {
        self waittill( "takeover_bot" );
        var_0 = _id_1BF6();
        var_1 = _id_0FBE( var_0 );

        if ( !var_1 )
        {
            _id_0FD1( 0 );
            var_0 = _id_1BF6();
            var_1 = _id_0FBE( var_0 );
        }

        if ( var_1 )
        {
            thread _id_3A98( var_0 );
            break;
        }

        self _meth_812A( "counter_uav_deactivate" );
    }
}

_id_0C6B()
{
    if ( !_func_0012( self ) || !_func_00F1( self ) || !_func_01E8( self ) )
        return;

    self notify( "wait_here" );
    self _meth_8340( "disable_movement", 1 );
    self._id_0A3F = "bot_waiting_" + self._id_0278 + "_" + self._id_0186;
    _func_01C8( self._id_0A3F, 5, self._id_01A8, 32, 72, self._id_0278 );
    thread _id_0BAD();
    thread _id_0C6A();
}

_id_0BAD( var_0 )
{
    self endon( "freed_to_move" );
    self endon( "disconnect" );
    self waittill( "death" );
    _id_0BDD();
}

_id_0C6A()
{
    self endon( "wait_here" );
    wait 5;
    thread _id_0BDD();
}

_id_0BDD()
{
    if ( !_func_0012( self ) || !_func_00F1( self ) || !_func_01E8( self ) )
        return;

    self _meth_8340( "disable_movement", 0 );

    if ( _func_0012( self._id_0A3F ) )
        _func_01C7( self._id_0A3F );

    self notify( "freed_to_move" );
}

_id_0FCA( var_0 )
{
    return self._id_0C75;
}

_id_0FCC( var_0 )
{
    self._id_01BC["class"] = var_0;
    self._id_0EF0 = var_0;
    _id_046E::_id_3696( var_0 );
    self._id_0264 = undefined;
    self._id_3D01 = undefined;
}

_id_3C1A( var_0 )
{
    self._id_1023 = var_0 _meth_813F();
    self._id_1029 = var_0 _meth_80F3();
    var_1 = self._id_1023;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        self._id_1027[var_2] = var_0 _meth_812E( var_2 );
        self._id_1028[var_2] = var_0 _meth_812F( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_08BA()
{
    var_0 = self._id_1023;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !self _meth_80F6( var_1 ) )
            self _meth_80F0( var_1 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_3 = self _meth_813F();
    var_4 = var_3;

    for ( var_5 = _func_00B7( var_4 ); _func_0012( var_5 ); var_5 = _func_00B8( var_4, var_5 ) )
    {
        var_1 = var_4[var_5];

        if ( !_id_0362::_id_08E4( self._id_1023, var_1 ) )
            self _meth_80F1( var_1 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    var_6 = self._id_1023;

    for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
    {
        var_1 = var_6[var_7];

        if ( self _meth_80F6( var_1 ) )
        {
            self _meth_812C( var_1, self._id_1027[var_1] );
            self _meth_812D( var_1, self._id_1028[var_1] );
            continue;
        }
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )

    if ( self _meth_80F3() != self._id_1029 )
        self _meth_80F7( self._id_1029 );
}
