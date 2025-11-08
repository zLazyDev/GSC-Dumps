
_id_21FD()
{
    _func_0078( &"MP_FIRSTPLACE_NAME" );
    _func_0078( &"MP_SECONDPLACE_NAME" );
    _func_0078( &"MP_THIRDPLACE_NAME" );
    _func_0078( &"MP_MATCH_BONUS_IS" );
    _func_0079( "perk_display" );
    _func_0079( "perk_hide" );
    _func_0079( "killedby_card_hide" );
    _func_0079( "youkilled_card_display" );
    game["menu_endgameupdate"] = "endgameupdate";

    if ( level._id_3AB2 )
        game["menu_endgameupdate"] += "_splitscreen";

    _func_0079( game["menu_endgameupdate"] );
    game["strings"]["draw"] = &"MP_DRAW";
    game["strings"]["round_draw"] = &"MP_ROUND_DRAW";
    game["strings"]["round_win"] = &"MP_ROUND_WIN";
    game["strings"]["round_loss"] = &"MP_ROUND_LOSS";
    game["strings"]["victory"] = &"MP_VICTORY";
    game["strings"]["defeat"] = &"MP_DEFEAT";
    game["strings"]["halftime"] = &"MP_HALFTIME";
    game["strings"]["overtime"] = &"MP_OVERTIME";
    game["strings"]["roundend"] = &"MP_ROUNDEND";
    game["strings"]["intermission"] = &"MP_INTERMISSION";
    game["strings"]["side_switch"] = &"MP_SWITCHING_SIDES";
    game["strings"]["match_bonus"] = &"MP_MATCH_BONUS_IS";
    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_20FB();
        var_0 thread _id_2745();
        var_0 thread _id_22BD();
    }
}

_id_20FA( var_0 )
{
    var_1 = _func_00E3();
    var_1._id_2B51 = var_0;
    var_1._id_00F2 = ( 0.3, 0.6, 0.3 );
    _id_2B49( var_1 );
}

_id_22BD()
{
    if ( level._id_3AB2 || self _meth_80E2() )
    {
        var_0 = 1.5;
        var_1 = 1.25;
        var_2 = 24;
        var_3 = "default";
        var_4 = "TOP";
        var_5 = "BOTTOM";
        var_6 = 0;
        var_7 = 0;
    }
    else
    {
        var_0 = 2.5;
        var_1 = 1.75;
        var_2 = 30;
        var_3 = "objective";
        var_4 = "TOP";
        var_5 = "BOTTOM";
        var_6 = 50;
        var_7 = 0;
    }

    self._id_2B53 = _id_0480::_id_10FA( var_3, var_0 );
    self._id_2B53 _id_0480::_id_3713( var_4, undefined, var_7, var_6 );
    self._id_2B53._id_00F2 = ( 0.2, 0.3, 0.7 );
    self._id_2B53._id_00F1 = 1;
    self._id_2B53._id_0111 = 1;
    self._id_2B53._id_0035 = 0;
    self._id_2B53._id_0028 = 0;
    self._id_2B51 = _id_0480::_id_10FA( var_3, var_1 );
    self._id_2B51 _id_0480::_id_3704( self._id_2B53 );
    self._id_2B51 _id_0480::_id_3713( var_4, var_5, 0, 0 );
    self._id_2B51._id_00F2 = ( 0.2, 0.3, 0.7 );
    self._id_2B51._id_00F1 = 1;
    self._id_2B51._id_0111 = 1;
    self._id_2B51._id_0035 = 0;
    self._id_2B51._id_0028 = 0;
    self._id_2B52 = _id_0480::_id_10FA( var_3, var_1 );
    self._id_2B52 _id_0480::_id_3704( self._id_2B53 );
    self._id_2B52 _id_0480::_id_3713( var_4, var_5, 0, 0 );
    self._id_2B52._id_00F2 = ( 0.2, 0.3, 0.7 );
    self._id_2B52._id_00F1 = 1;
    self._id_2B52._id_0111 = 1;
    self._id_2B52._id_0035 = 0;
    self._id_2B52._id_0028 = 0;
    self._id_2B47 = _id_0480::_id_1111( "white", var_2, var_2 );
    self._id_2B47 _id_0480::_id_3704( self._id_2B52 );
    self._id_2B47 _id_0480::_id_3713( var_4, var_5, 0, 0 );
    self._id_2B47._id_0111 = 1;
    self._id_2B47._id_0035 = 0;
    self._id_2B47._id_0028 = 0;
    self._id_2B4D = _id_0480::_id_1111( "white", var_2, var_2 );
    self._id_2B4D _id_0480::_id_3704( self._id_2B47 );
    self._id_2B4D _id_0480::_id_3713( "CENTER", "CENTER", 0, 0 );
    self._id_2B4D._id_0111 = 1;
    self._id_2B4D._id_0035 = 0;
    self._id_2B4D._id_0028 = 0;
    self._id_1506 = [];
    self._id_1506[0] = undefined;
    self._id_1506[1] = undefined;
    self._id_1506[2] = undefined;
    self._id_1506[3] = undefined;
    self._id_3AAC = [];
    self._id_3AAC[0] = [];
    self._id_3AAC[1] = [];
    self._id_3AAC[2] = [];
    self._id_3AAC[3] = [];
}

_id_2BF3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _func_00E3();
    var_6._id_3E12 = var_0;
    var_6._id_2B51 = var_1;
    var_6._id_2166 = var_2;
    var_6._id_00F2 = var_3;
    var_6._id_39BB = var_4;
    var_6._id_1632 = var_5;
    _id_2B49( var_6 );
}

_id_2B49( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );

    if ( !_func_0012( var_0._id_392E ) )
        var_0._id_392E = 0;

    var_1 = var_0._id_392E;

    if ( !_func_0012( var_0._id_029D ) )
        var_0._id_029D = "";

    if ( !_func_0012( self._id_1506[var_1] ) )
    {
        thread _id_38E4( var_0 );
        return;
    }

    self._id_3AAC[var_1][self._id_3AAC[var_1].size] = var_0;
}

_id_1471( var_0 )
{
    var_1 = self._id_3AAC[var_0][0];

    for ( var_2 = 1; var_2 < self._id_3AAC[var_0].size; var_2++ )
        self._id_3AAC[var_0][var_2 - 1] = self._id_3AAC[var_0][var_2];

    self._id_3AAC[var_0][var_2 - 1] = undefined;

    if ( _func_0012( var_1._id_0186 ) )
        _id_05F6( var_1 );
    else
        _id_38E4( var_1 );
}

_id_3007()
{
    self endon( "disconnect" );
    var_0 = _func_00E3();
    var_1 = "promotion";
    var_0._id_0186 = var_1;
    var_0._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_1, 11 );
    var_0._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_1, 9 );
    var_0._id_392E = 0;
    thread _id_05F6( var_0 );
}

_id_4489()
{
    self endon( "disconnect" );
    var_0 = _func_00E3();
    var_1 = "promotion_weapon";
    var_0._id_0186 = var_1;
    var_0._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_1, 11 );
    var_0._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_1, 9 );
    var_0._id_392E = 0;
    thread _id_05F6( var_0 );
}

_id_38E4( var_0 )
{
    self endon( "disconnect" );
    var_1 = var_0._id_392E;

    if ( level._id_1ABD )
    {
        if ( _func_0012( var_0._id_029D ) && var_0._id_029D == "rank" )
        {
            self _meth_8132( "ui_promotion", 1 );
            self._id_2F70 = 1;
        }

        if ( self._id_3AAC[var_1].size )
            thread _id_1471( var_1 );

        return;
    }

    self._id_1506[var_1] = var_0;
    _id_434C( 0 );

    if ( _func_0012( var_0._id_1632 ) )
        var_2 = var_0._id_1632;
    else if ( level._id_1ABD )
        var_2 = 2.0;
    else
        var_2 = 4.0;

    thread _id_3227();

    if ( _func_0012( var_0._id_39BB ) )
        self _meth_812A( var_0._id_39BB );

    if ( _func_0012( var_0._id_2631 ) )
        _id_0454::_id_262D( var_0._id_2631 );

    if ( _func_0012( var_0._id_00F2 ) )
        var_3 = var_0._id_00F2;
    else
        var_3 = ( 0.3, 0.6, 0.3 );

    var_4 = self._id_2B53;

    if ( _func_0012( var_0._id_3E12 ) )
    {
        if ( _func_0012( var_0._id_3E11 ) )
            self._id_2B53._id_0142 = var_0._id_3E11;
        else
            self._id_2B53._id_0142 = &"";

        if ( _func_0012( var_0._id_3E11 ) && !_func_0012( var_0._id_3E10 ) )
            self._id_2B53 _meth_82B8( var_0._id_3E12 );
        else
            self._id_2B53 _meth_82AB( var_0._id_3E12 );

        self._id_2B53 _meth_82C2( _func_0045( 25 * var_2 ), _func_0045( var_2 * 1000 ), 1000 );
        self._id_2B53._id_00F2 = var_3;
        self._id_2B53._id_0028 = 1;
    }

    if ( _func_0012( var_0._id_3DC0 ) )
        var_3 = var_0._id_3DC0;

    if ( _func_0012( var_0._id_2B51 ) )
    {
        if ( _func_0012( var_0._id_3DC2 ) )
            self._id_2B51._id_0142 = var_0._id_3DC2;
        else
            self._id_2B51._id_0142 = &"";

        if ( _func_0012( var_0._id_3DC2 ) && !_func_0012( var_0._id_3DC1 ) )
            self._id_2B51 _meth_82B8( var_0._id_2B51 );
        else
            self._id_2B51 _meth_82AB( var_0._id_2B51 );

        self._id_2B51 _meth_82C2( 100, _func_0045( var_2 * 1000 ), 1000 );
        self._id_2B51._id_00F2 = var_3;
        self._id_2B51._id_0028 = 1;
        var_4 = self._id_2B51;
    }

    if ( _func_0012( var_0._id_2B52 ) )
    {
        self._id_2B52 _id_0480::_id_3704( var_4 );

        if ( _func_0012( var_0._id_3DB4 ) )
            self._id_2B52._id_0142 = var_0._id_3DB4;
        else
            self._id_2B52._id_0142 = &"";

        self._id_2B52 _meth_82AB( var_0._id_2B52 );
        self._id_2B52 _meth_82C2( 100, _func_0045( var_2 * 1000 ), 1000 );
        self._id_2B52._id_00F2 = var_3;
        self._id_2B52._id_0028 = 1;
        var_4 = self._id_2B52;
    }

    if ( _func_0012( var_0._id_2166 ) )
    {
        self._id_2B47 _id_0480::_id_3704( var_4 );

        if ( level._id_3AB2 || self _meth_80E2() )
            self._id_2B47 _meth_82AD( var_0._id_2166, 30, 30 );
        else
            self._id_2B47 _meth_82AD( var_0._id_2166, 60, 60 );

        self._id_2B47._id_0028 = 0;

        if ( _func_0012( var_0._id_2167 ) )
        {
            self._id_2B47 _meth_82BD( 0.15 );
            self._id_2B47._id_0028 = 1;
            var_0._id_2CCB = 0;
            self._id_2B4D _id_0480::_id_3704( self._id_2B47 );
            self._id_2B4D _id_0480::_id_3713( "CENTER", "CENTER", 0, var_0._id_2CCB );
            self._id_2B4D _meth_82AD( var_0._id_2167, 511, 511 );
            self._id_2B4D._id_0028 = 0;
            self._id_2B4D._id_0067 = ( 1, 0, 0 );
            self._id_2B4D _meth_82BD( 0.4 );
            self._id_2B4D._id_0028 = 0.85;
            self._id_2B4D _meth_82BE( 0.4, 32, 32 );
            _id_434C( var_2 );
            self._id_2B47 _meth_82BD( 0.75 );
            self._id_2B47._id_0028 = 0;
            self._id_2B4D _meth_82BD( 0.75 );
            self._id_2B4D._id_0028 = 0;
        }
        else
        {
            self._id_2B47 _meth_82BD( 1.0 );
            self._id_2B47._id_0028 = 1;
            _id_434C( var_2 );
            self._id_2B47 _meth_82BD( 0.75 );
            self._id_2B47._id_0028 = 0;
        }
    }
    else
        _id_434C( var_2 );

    self notify( "notifyMessageDone" );
    self._id_1506[var_1] = undefined;

    if ( self._id_3AAC[var_1].size )
        thread _id_1471( var_1 );
}

_id_2536( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    waittillframeend;

    if ( level._id_1ABD )
        return;

    var_3 = _func_00E3();

    if ( _func_0012( var_2 ) )
        var_0 += ( "_" + var_2 );

    var_3._id_0186 = var_0;
    var_3._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_3._id_2C9A = var_1;
    var_3._id_39BB = _id_0454::_id_1D16( var_0 );
    var_3._id_2631 = var_0;
    var_3._id_2632 = "killstreak_earned";
    var_3._id_392E = 0;
    thread _id_05F6( var_3 );
}

_id_12D9( var_0, var_1 )
{

}

_id_0E58( var_0 )
{
    self endon( "disconnect" );
    waittillframeend;
    wait 0.05;
    var_1 = _id_0480::_id_0E47( var_0 ) - 1;
    var_2 = _id_0480::_id_0E48( var_0, var_1 );

    if ( var_2 == 0 )
        var_2 = 1;

    if ( var_0 == "ch_longersprint_pro" || var_0 == "ch_longersprint_pro_daily" || var_0 == "ch_longersprint_pro_weekly" )
        var_2 = _func_0045( var_2 / 5280 );

    var_3 = _func_00E3();
    var_3._id_0186 = var_0;
    var_3._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_3._id_2C9A = var_2;
    var_3._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_0, 9 );
    var_3._id_392E = 0;
    thread _id_05F6( var_3 );
}

_id_3AA9( var_0, var_1 )
{
    if ( !_func_00F1( self ) )
        return;

    self endon( "disconnect" );
    wait 0.05;
    var_2 = _func_00E3();
    var_2._id_0186 = var_0;
    var_2._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_2._id_2C9A = var_1;
    var_2._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_2._id_0186, 9 );
    var_2._id_392E = 0;
    thread _id_05F6( var_2 );
}

_id_3AAB( var_0, var_1 )
{
    self endon( "disconnect" );
    wait 0.05;
    var_2 = _func_00E3();
    var_2._id_0186 = var_0;
    var_2._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_2._id_2C9A = var_1;
    var_2._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_0, 9 );
    var_2._id_392E = 0;
    thread _id_05F6( var_2 );
}

_id_3AAA( var_0, var_1 )
{
    if ( level._id_1FB0 )
        return;

    self endon( "disconnect" );
    waittillframeend;

    if ( level._id_1ABD )
        return;

    var_2 = _func_00E3();
    var_2._id_0186 = var_0;
    var_2._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_2._id_2C9A = var_1;
    var_2._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_0, 9 );
    var_2._id_392E = 0;
    thread _id_05F6( var_2 );
}

_id_2EC5( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    waittillframeend;

    if ( level._id_1ABD )
        return;

    var_3 = _func_00E3();
    var_3._id_0186 = var_0;
    var_3._id_029D = _func_00BA( "mp/splashTable.csv", 0, var_0, 11 );
    var_3._id_2C9A = var_2;
    var_3._id_39BB = _func_00BA( "mp/splashTable.csv", 0, var_0, 9 );
    var_3._id_2EC4 = var_1;
    var_3._id_392E = 1;
    thread _id_05F6( var_3 );
}

_id_05F6( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_1 = var_0._id_392E;

    if ( !_func_0012( var_0._id_029D ) )
        var_0._id_029D = "";

    if ( !_func_0012( self._id_1506[var_1] ) )
    {
        thread _id_05F7( var_0 );
        return;
    }
    else if ( var_0._id_029D == "urgent_splash" )
    {
        self._id_2B51._id_0028 = 0;
        self._id_2B52._id_0028 = 0;
        self._id_2B47._id_0028 = 0;
        thread _id_05F7( var_0 );
        return;
    }
    else if ( var_0._id_029D == "killstreak_splash" && self._id_1506[var_1]._id_029D != "challenge_splash" && self._id_1506[var_1]._id_029D != "promotion_splash" )
    {
        self._id_2B51._id_0028 = 0;
        self._id_2B52._id_0028 = 0;
        self._id_2B47._id_0028 = 0;
        thread _id_05F7( var_0 );
        return;
    }
    else if ( var_0._id_029D == "challenge_splash" && self._id_1506[var_1]._id_029D != "killstreak_splash" && self._id_1506[var_1]._id_029D != "challenge_splash" && self._id_1506[var_1]._id_029D != "promotion_splash" )
    {
        self._id_2B51._id_0028 = 0;
        self._id_2B52._id_0028 = 0;
        self._id_2B47._id_0028 = 0;
        thread _id_05F7( var_0 );
        return;
    }

    if ( var_0._id_029D == "challenge_splash" || var_0._id_029D == "killstreak_splash" )
    {
        if ( var_0._id_029D == "killstreak_splash" )
            _id_31F9( "killstreak_splash", var_1 );

        for ( var_2 = self._id_3AAC[var_1].size; var_2 > 0; var_2-- )
            self._id_3AAC[var_1][var_2] = self._id_3AAC[var_1][var_2 - 1];

        self._id_3AAC[var_1][0] = var_0;
    }
    else
        self._id_3AAC[var_1][self._id_3AAC[var_1].size] = var_0;
}

_id_31F9( var_0, var_1 )
{
    var_2 = [];

    for ( var_3 = 0; var_3 < self._id_3AAC[var_1].size; var_3++ )
    {
        if ( self._id_3AAC[var_1][var_3]._id_029D != "killstreak_splash" )
            var_2[var_2.size] = self._id_3AAC[var_1][var_3];
    }

    self._id_3AAC[var_1] = var_2;
}

_id_05F7( var_0 )
{
    self endon( "disconnect" );
    var_1 = var_0._id_392E;

    if ( level._id_1ABD )
    {
        wait 0;

        if ( _func_0012( var_0._id_029D ) && ( var_0._id_029D == "promotion_splash" || var_0._id_029D == "promotion_weapon_splash" ) )
        {
            self _meth_8132( "ui_promotion", 1 );
            self._id_2F70 = 1;
        }
        else if ( _func_0012( var_0._id_029D ) && var_0._id_029D == "challenge_splash" )
        {
            self._id_01BC["postGameChallenges"]++;
            self _meth_8132( "ui_challenge_" + self._id_01BC["postGameChallenges"] + "_ref", var_0._id_0186 );
        }

        if ( self._id_3AAC[var_1].size )
            thread _id_1471( var_1 );

        return;
    }

    if ( _func_00BA( "mp/splashTable.csv", 0, var_0._id_0186, 0 ) != "" )
    {
        var_2 = _func_00BE( "mp/splashTable.csv", 0, var_0._id_0186 );
        var_3 = _id_0454::_id_3C36( _func_00BB( "mp/splashTable.csv", var_2, 4 ) );

        switch ( var_0._id_029D )
        {
            case "killstreak_splash":
                self _meth_8131( "ui_splash_killstreak_idx", var_2 );

                if ( _func_0012( var_0._id_2EC4 ) && var_0._id_2EC4 != self )
                    self _meth_8131( "ui_splash_killstreak_clientnum", var_0._id_2EC4 _meth_807B() );
                else
                    self _meth_8131( "ui_splash_killstreak_clientnum", -1 );

                if ( _func_0012( var_0._id_2C9A ) )
                    self _meth_8131( "ui_splash_killstreak_optional_number", var_0._id_2C9A );

                break;
            case "playercard_splash":
                if ( _func_0012( var_0._id_2EC4 ) )
                {
                    self _meth_8131( "ui_splash_playercard_idx", var_2 );
                    self _meth_8131( "ui_splash_playercard_clientnum", var_0._id_2EC4 _meth_807B() );

                    if ( _func_0012( var_0._id_2C9A ) )
                        self _meth_8131( "ui_splash_playercard_optional_number", var_0._id_2C9A );
                }

                break;
            case "urgent_splash":
            case "splash":
                self _meth_8131( "ui_splash_idx", var_2 );

                if ( _func_0012( var_0._id_2C9A ) )
                    self _meth_8131( "ui_splash_optional_number", var_0._id_2C9A );

                break;
            case "perk_challenge_splash":
            case "challenge_splash":
                break;
            case "promotion_weapon_splash":
            case "promotion_splash":
                break;
            default:
                break;
        }

        self._id_1506[var_1] = var_0;

        if ( _func_0012( var_0._id_39BB ) )
            self _meth_812A( var_0._id_39BB );

        if ( _func_0012( var_0._id_2631 ) )
        {
            if ( _func_0012( var_0._id_2632 ) )
                _id_0454::_id_262D( var_0._id_2631, var_0._id_2632, 1 );
            else
                _id_0454::_id_262D( var_0._id_2631 );
        }

        self notify( "actionNotifyMessage" + var_1 );
        self endon( "actionNotifyMessage" + var_1 );
        wait( var_3 - 0.05 );
        self._id_1506[var_1] = undefined;
    }

    if ( self._id_3AAC[var_1].size )
        thread _id_1471( var_1 );
}

_id_434C( var_0 )
{
    var_1 = 0.05;

    while ( !_id_0DEF() )
        wait( var_1 );

    while ( var_0 > 0 )
    {
        wait( var_1 );

        if ( _id_0DEF() )
            var_0 -= var_1;
    }
}

_id_0DEF()
{
    if ( _id_0443::_id_23D0() )
        return 0;

    return 1;
}

_id_3228()
{
    self endon( "notifyMessageDone" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "death" );
    _id_3226();
}

_id_3227()
{
    self notify( "resetOnCancel" );
    self endon( "resetOnCancel" );
    self endon( "notifyMessageDone" );
    self endon( "disconnect" );
    level waittill( "cancel_notify" );
    _id_3226();
}

_id_3226()
{
    self._id_2B53._id_0028 = 0;
    self._id_2B51._id_0028 = 0;
    self._id_2B47._id_0028 = 0;
    self._id_2B4D._id_0028 = 0;
    self._id_1506[0] = undefined;
    self._id_1506[1] = undefined;
    self._id_1506[2] = undefined;
    self._id_1506[3] = undefined;
}

_id_20FB()
{
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "death" );

        if ( _func_0012( self._id_20FA ) )
            self._id_20FA _id_0480::_id_1382();
    }
}

_id_2745()
{
    self endon( "disconnect" );
    self._id_2744 = [];
    self._id_2743 = _id_0480::_id_10FA( "default", level._id_2746 );
    self._id_2743 _meth_82AB( "" );
    self._id_2743._id_0035 = 0;
    self._id_2743._id_020F = 10;

    if ( level._id_3AB2 || self _meth_80E2() )
    {
        self._id_2743 _id_0480::_id_3713( "CENTER", level._id_2748, 0, level._id_2747 );
        var_0 = 0.5;
    }
    else
    {
        self._id_2743 _id_0480::_id_3713( "CENTER", level._id_2748, 0, level._id_2747 - 40 );
        var_0 = 0.75;
    }

    self._id_2749 = _id_0480::_id_10FA( "hudbig", var_0 );
    self._id_2749 _id_0480::_id_3704( self._id_2743 );
    self._id_2749 _id_0480::_id_3713( "TOP", "BOTTOM", 0, 0 );
    self._id_2749 _meth_82AB( "" );
    self._id_2749._id_0035 = 0;
    self._id_2749._id_020F = 10;
}

_id_2CBC( var_0 )
{
    if ( level._id_3D7E )
    {
        if ( var_0 == "tie" )
            _id_27B2( "draw" );
        else if ( var_0 == self._id_0278 )
            _id_27B2( "victory" );
        else
            _id_27B2( "defeat" );
    }
    else if ( var_0 == self )
        _id_27B2( "victory" );
    else
        _id_27B2( "defeat" );
}

_id_27B2( var_0 )
{
    var_1 = self._id_0278;
    var_2 = _id_0480::_id_10FA( "bigfixed", 1.0 );
    var_2 _id_0480::_id_3713( "TOP", undefined, 0, 50 );
    var_2._id_00E2 = 1;
    var_2._id_00F1 = 1;
    var_2._id_0111 = 0;
    var_2._id_0035 = 0;
    var_2 _meth_82AB( game["strings"][var_0] );
    var_2._id_0028 = 0;
    var_2 _meth_82BD( 0.5 );
    var_2._id_0028 = 1;

    switch ( var_0 )
    {
        case "victory":
            var_2._id_00F2 = ( 0.6, 0.9, 0.6 );
            break;
        default:
            var_2._id_00F2 = ( 0.9, 0.6, 0.6 );
            break;
    }

    var_3 = _id_0480::_id_1111( game["icons"][var_1], 64, 64 );
    var_3 _id_0480::_id_3704( var_2 );
    var_3 _id_0480::_id_3713( "TOP", "BOTTOM", 0, 30 );
    var_3._id_00E2 = 1;
    var_3._id_0111 = 0;
    var_3._id_0035 = 0;
    var_3._id_0028 = 0;
    var_3 _meth_82BD( 0.5 );
    var_3._id_0028 = 1;
    wait 3.0;
    var_2 _id_0480::_id_1382();
    var_3 _id_0480::_id_1382();
}

_id_23C5()
{
    if ( _func_0012( self._id_1506[0] ) )
        return 1;

    if ( _func_0012( self._id_1506[1] ) )
        return 1;

    if ( _func_0012( self._id_1506[2] ) )
        return 1;

    if ( _func_0012( self._id_1506[3] ) )
        return 1;

    return 0;
}

_id_3D8B( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self notify( "reset_outcome" );
    wait 0.5;
    var_3 = self._id_01BC["team"];

    if ( !_func_0012( var_3 ) || var_3 != "allies" && var_3 != "axis" )
        var_3 = "allies";

    while ( _id_23C5() )
        wait 0.05;

    self endon( "reset_outcome" );

    if ( level._id_3AB2 || self _meth_80E2() )
    {
        var_4 = 1;
        var_5 = -76;
        var_6 = 0.667;
        var_7 = 12;
        var_8 = 0.833;
        var_9 = 46;
        var_10 = 40;
        var_11 = 30;
        var_12 = 0;
        var_13 = 60;
        var_14 = "hudbig";
    }
    else
    {
        var_4 = 1.5;
        var_5 = -134;
        var_6 = 1.0;
        var_7 = 18;
        var_8 = 1.25;
        var_9 = 70;
        var_10 = 60;
        var_11 = 45;
        var_12 = 0;
        var_13 = 90;
        var_14 = "hudbig";
    }

    var_15 = 60000;
    var_16 = _id_0480::_id_10FA( var_14, var_4 );
    var_16 _id_0480::_id_3713( "CENTER", undefined, 0, var_5 );
    var_16._id_00E2 = 1;
    var_16._id_00F1 = 1;
    var_16._id_0111 = 0;
    var_16._id_0035 = 0;
    var_17 = _id_0480::_id_10FA( var_14, var_6 );
    var_17 _id_0480::_id_3704( var_16 );
    var_17._id_00E2 = 1;
    var_17 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_7 );
    var_17._id_00F1 = 1;
    var_17._id_0111 = 0;
    var_17._id_0035 = 0;

    if ( var_0 == "halftime" )
    {
        var_16._id_00F2 = ( 0.2, 0.3, 0.7 );
        var_16 _meth_82AB( game["strings"]["halftime"] );
        var_16._id_0067 = ( 1, 1, 1 );
        var_0 = "allies";
    }
    else if ( var_0 == "intermission" )
    {
        var_16._id_00F2 = ( 0.2, 0.3, 0.7 );
        var_16 _meth_82AB( game["strings"]["intermission"] );
        var_16._id_0067 = ( 1, 1, 1 );
        var_0 = "allies";
    }
    else if ( var_0 == "roundend" )
    {
        var_16._id_00F2 = ( 0.2, 0.3, 0.7 );
        var_16 _meth_82AB( game["strings"]["roundend"] );
        var_16._id_0067 = ( 1, 1, 1 );
        var_0 = "allies";
    }
    else if ( var_0 == "overtime" )
    {
        var_16._id_00F2 = ( 0.2, 0.3, 0.7 );
        var_16 _meth_82AB( game["strings"]["overtime"] );
        var_16._id_0067 = ( 1, 1, 1 );
        var_0 = "allies";
    }
    else if ( var_0 == "tie" )
    {
        var_16._id_00F2 = ( 0.2, 0.3, 0.7 );

        if ( var_1 )
            var_16 _meth_82AB( game["strings"]["round_draw"] );
        else
            var_16 _meth_82AB( game["strings"]["draw"] );

        var_16._id_0067 = ( 1, 1, 1 );
        var_0 = "allies";
    }
    else if ( _func_0012( self._id_01BC["team"] ) && var_0 == var_3 )
    {
        var_16._id_00F2 = ( 0, 0, 0 );

        if ( var_1 )
            var_16 _meth_82AB( game["strings"]["round_win"] );
        else
            var_16 _meth_82AB( game["strings"]["victory"] );

        var_16._id_0067 = ( 0.6, 0.9, 0.6 );
    }
    else
    {
        var_16._id_00F2 = ( 0, 0, 0 );

        if ( var_1 )
            var_16 _meth_82AB( game["strings"]["round_loss"] );
        else
            var_16 _meth_82AB( game["strings"]["defeat"] );

        var_16._id_0067 = ( 0.7, 0.3, 0.2 );
    }

    var_17._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_17 _meth_82AB( var_2 );
    var_16 _meth_82C2( 100, var_15, 1000 );
    var_17 _meth_82C2( 100, var_15, 1000 );

    if ( _id_0454::_id_1CF4( "useRelativeTeamColors", 0 ) )
        var_18 = _id_0480::_id_1111( game["icons"][var_3] + "_blue", var_9, var_9 );
    else
        var_18 = _id_0480::_id_1111( game["icons"][var_3], var_9, var_9 );

    var_18 _id_0480::_id_3704( var_17 );
    var_18 _id_0480::_id_3713( "TOP", "BOTTOM", var_10 * -1, var_11 );
    var_18._id_00E2 = 1;
    var_18._id_0111 = 0;
    var_18._id_0035 = 0;
    var_18._id_0028 = 0;
    var_18 _meth_82BD( 0.5 );
    var_18._id_0028 = 1;

    if ( _id_0454::_id_1CF4( "useRelativeTeamColors", 0 ) )
        var_19 = _id_0480::_id_1111( game["icons"][level._id_2CB8[var_3]] + "_red", var_9, var_9 );
    else
        var_19 = _id_0480::_id_1111( game["icons"][level._id_2CB8[var_3]], var_9, var_9 );

    var_19 _id_0480::_id_3704( var_17 );
    var_19 _id_0480::_id_3713( "TOP", "BOTTOM", var_10, var_11 );
    var_19._id_00E2 = 1;
    var_19._id_0111 = 0;
    var_19._id_0035 = 0;
    var_19._id_0028 = 0;
    var_19 _meth_82BD( 0.5 );
    var_19._id_0028 = 1;
    var_20 = _id_0480::_id_10FA( var_14, var_8 );
    var_20 _id_0480::_id_3704( var_18 );
    var_20 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_12 );

    if ( _id_0454::_id_1CF4( "useRelativeTeamColors", 0 ) )
        var_20._id_00F2 = game["colors"]["blue"];
    else
        var_20._id_00F2 = game["colors"][var_3];

    var_20._id_00F1 = 1;

    if ( !_id_0454::_id_2439() || !_id_0454::_id_2417() )
        var_20 _meth_82B8( _id_0478::_id_052F( var_3 ) );
    else
        var_20 _meth_82B8( game["roundsWon"][var_3] );

    var_20._id_00E2 = 1;
    var_20._id_0111 = 0;
    var_20._id_0035 = 0;
    var_20 _meth_82C2( 100, var_15, 1000 );
    var_21 = _id_0480::_id_10FA( var_14, var_8 );
    var_21 _id_0480::_id_3704( var_19 );
    var_21 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_12 );

    if ( _id_0454::_id_1CF4( "useRelativeTeamColors", 0 ) )
        var_21._id_00F2 = game["colors"]["red"];
    else
        var_21._id_00F2 = game["colors"][level._id_2CB8[var_3]];

    var_21._id_00F1 = 1;

    if ( !_id_0454::_id_2439() || !_id_0454::_id_2417() )
        var_21 _meth_82B8( _id_0478::_id_052F( level._id_2CB8[var_3] ) );
    else
        var_21 _meth_82B8( game["roundsWon"][level._id_2CB8[var_3]] );

    var_21._id_00E2 = 1;
    var_21._id_0111 = 0;
    var_21._id_0035 = 0;
    var_21 _meth_82C2( 100, var_15, 1000 );
    var_22 = undefined;

    if ( _func_0012( self._id_27A9 ) )
    {
        var_22 = _id_0480::_id_10FA( var_14, var_6 );
        var_22 _id_0480::_id_3704( var_17 );
        var_22 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_9 + var_13 + var_20._id_010D );
        var_22._id_00F1 = 1;
        var_22._id_00E2 = 1;
        var_22._id_0111 = 0;
        var_22._id_0067 = ( 1, 1, 0.5 );
        var_22._id_0035 = 0;
        var_22._id_0142 = game["strings"]["match_bonus"];
        var_22 _meth_82B8( self._id_27A9 );
    }

    thread _id_3234( var_16, var_17, var_18, var_19, var_20, var_21, var_22 );
}

_id_2CBB( var_0, var_1 )
{
    self endon( "disconnect" );
    self notify( "reset_outcome" );

    while ( _id_23C5() )
        wait 0.05;

    self endon( "reset_outcome" );

    if ( level._id_3AB2 || self _meth_80E2() )
    {
        var_2 = 2.0;
        var_3 = 1.5;
        var_4 = 1.5;
        var_5 = 30;
        var_6 = 2;
        var_7 = "default";
    }
    else
    {
        var_2 = 3.0;
        var_3 = 2.0;
        var_4 = 1.5;
        var_5 = 30;
        var_6 = 20;
        var_7 = "objective";
    }

    var_8 = 60000;
    var_9 = level._id_2DB1["all"];
    var_10 = var_9[0];
    var_11 = var_9[1];
    var_12 = var_9[2];
    var_13 = _id_0480::_id_10FA( var_7, var_2 );
    var_13 _id_0480::_id_3713( "TOP", undefined, 0, var_6 );
    var_14 = 0;

    if ( _func_0012( var_10 ) && self._id_01EF == var_10._id_01EF && self._id_0095 == var_10._id_0095 )
    {
        if ( self != var_10 )
            var_14 = 1;
        else if ( _func_0012( var_11 ) && var_11._id_01EF == var_10._id_01EF && var_11._id_0095 == var_10._id_0095 )
            var_14 = 1;
    }

    if ( var_14 )
    {
        var_13 _meth_82AB( game["strings"]["tie"] );
        var_13._id_00F2 = ( 0.2, 0.3, 0.7 );
    }
    else if ( _func_0012( var_10 ) && self == var_10 )
    {
        var_13 _meth_82AB( game["strings"]["victory"] );
        var_13._id_00F2 = ( 0.2, 0.3, 0.7 );
    }
    else
    {
        var_13 _meth_82AB( game["strings"]["defeat"] );
        var_13._id_00F2 = ( 0.7, 0.3, 0.2 );
    }

    var_13._id_00F1 = 1;
    var_13._id_00E2 = 1;
    var_13._id_0111 = 0;
    var_13._id_0035 = 0;
    var_13 _meth_82C2( 100, var_8, 1000 );
    var_15 = _id_0480::_id_10FA( var_7, 2.0 );
    var_15 _id_0480::_id_3704( var_13 );
    var_15 _id_0480::_id_3713( "TOP", "BOTTOM", 0, 0 );
    var_15._id_00F1 = 1;
    var_15._id_00E2 = 1;
    var_15._id_0111 = 0;
    var_15._id_0035 = 0;
    var_15._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_15 _meth_82AB( var_1 );
    var_16 = _id_0480::_id_10FA( var_7, var_3 );
    var_16 _id_0480::_id_3704( var_15 );
    var_16 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_16._id_00F2 = ( 0.3, 0.7, 0.2 );
    var_16._id_00F1 = 1;
    var_16._id_00E2 = 1;
    var_16._id_0111 = 0;
    var_16._id_0035 = 0;

    if ( _func_0012( var_10 ) )
    {
        var_16._id_0142 = &"MP_FIRSTPLACE_NAME";
        var_16 _meth_82C3( var_10 );
        var_16 _meth_82C2( 100, var_8, 1000 );
    }

    var_17 = _id_0480::_id_10FA( var_7, var_4 );
    var_17 _id_0480::_id_3704( var_16 );
    var_17 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_17._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_17._id_00F1 = 1;
    var_17._id_00E2 = 1;
    var_17._id_0111 = 0;
    var_17._id_0035 = 0;

    if ( _func_0012( var_11 ) )
    {
        var_17._id_0142 = &"MP_SECONDPLACE_NAME";
        var_17 _meth_82C3( var_11 );
        var_17 _meth_82C2( 100, var_8, 1000 );
    }

    var_18 = _id_0480::_id_10FA( var_7, var_4 );
    var_18 _id_0480::_id_3704( var_17 );
    var_18 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_18 _id_0480::_id_3704( var_17 );
    var_18._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_18._id_00F1 = 1;
    var_18._id_00E2 = 1;
    var_18._id_0111 = 0;
    var_18._id_0035 = 0;

    if ( _func_0012( var_12 ) )
    {
        var_18._id_0142 = &"MP_THIRDPLACE_NAME";
        var_18 _meth_82C3( var_12 );
        var_18 _meth_82C2( 100, var_8, 1000 );
    }

    var_19 = _id_0480::_id_10FA( var_7, 2.0 );
    var_19 _id_0480::_id_3704( var_18 );
    var_19 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_19._id_00F1 = 1;
    var_19._id_00E2 = 1;
    var_19._id_0111 = 0;
    var_19._id_0035 = 0;

    if ( _func_0012( self._id_27A9 ) )
    {
        var_19._id_0142 = game["strings"]["match_bonus"];
        var_19 _meth_82B8( self._id_27A9 );
    }

    thread _id_40F1( var_16, var_17, var_18 );
    thread _id_3229( var_13, var_15, var_16, var_17, var_18, var_19 );
}

_id_29FD( var_0, var_1 )
{
    self endon( "disconnect" );
    self notify( "reset_outcome" );

    while ( _id_23C5() )
        wait 0.05;

    self endon( "reset_outcome" );

    if ( level._id_3AB2 )
    {
        var_2 = 2.0;
        var_3 = 1.5;
        var_4 = 1.5;
        var_5 = 30;
        var_6 = 2;
        var_7 = "default";
    }
    else
    {
        var_2 = 3.0;
        var_3 = 2.0;
        var_4 = 1.5;
        var_5 = 30;
        var_6 = 20;
        var_7 = "objective";
    }

    var_8 = 60000;
    var_9 = [];
    var_10 = [];

    for ( var_11 = 0; var_11 < level._id_3D88.size; var_11++ )
    {
        var_9[var_9.size] = level._id_3D88[var_11];
        var_10[var_10.size] = _id_0478::_id_052F( var_9[var_11] );
    }

    var_12 = 0;
    var_13 = 0;
    var_14 = 0;
    var_15 = "";
    var_16 = 1;

    while ( var_16 )
    {
        var_16 = 0;

        for ( var_11 = 0; var_11 < level._id_3D88.size - 1; var_11++ )
        {
            var_12 = _id_0478::_id_052F( var_9[var_11] );
            var_13 = _id_0478::_id_052F( var_9[var_11 + 1] );

            if ( var_13 > var_12 )
            {
                var_15 = var_9[var_11];
                var_9[var_11] = var_9[var_11 + 1];
                var_9[var_11 + 1] = var_15;
                var_14 = var_10[var_11];
                var_10[var_11] = var_10[var_11 + 1];
                var_10[var_11 + 1] = var_14;
                var_16 = 1;
            }
        }
    }

    var_17 = _id_0480::_id_10FA( var_7, var_2 );
    var_17 _id_0480::_id_3713( "TOP", undefined, 0, var_6 );

    if ( var_10[0] == var_10[1] && ( self._id_01BC["team"] == var_9[0] || self._id_01BC["team"] == var_9[1] ) )
    {
        var_17 _meth_82AB( game["strings"]["tie"] );
        var_17._id_00F2 = ( 0.2, 0.3, 0.7 );
    }
    else if ( var_10[0] == var_10[2] && self._id_01BC["team"] == var_9[2] )
    {
        var_17 _meth_82AB( game["strings"]["tie"] );
        var_17._id_00F2 = ( 0.2, 0.3, 0.7 );
    }
    else if ( self._id_01BC["team"] == var_9[0] )
    {
        var_17 _meth_82AB( game["strings"]["victory"] );
        var_17._id_00F2 = ( 0.2, 0.3, 0.7 );
    }
    else
    {
        var_17 _meth_82AB( game["strings"]["defeat"] );
        var_17._id_00F2 = ( 0.7, 0.3, 0.2 );
    }

    var_17._id_00F1 = 1;
    var_17._id_00E2 = 1;
    var_17._id_0111 = 0;
    var_17._id_0035 = 0;
    var_17 _meth_82C2( 100, var_8, 1000 );
    var_18 = _id_0480::_id_10FA( var_7, 2.0 );
    var_18 _id_0480::_id_3704( var_17 );
    var_18 _id_0480::_id_3713( "TOP", "BOTTOM", 0, 0 );
    var_18._id_00F1 = 1;
    var_18._id_00E2 = 1;
    var_18._id_0111 = 0;
    var_18._id_0035 = 0;
    var_18._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_18 _meth_82AB( var_1 );
    var_19 = _id_0480::_id_10FA( var_7, var_3 );
    var_19 _id_0480::_id_3704( var_18 );
    var_19 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_19._id_00F2 = ( 0.3, 0.7, 0.2 );
    var_19._id_00F1 = 1;
    var_19._id_00E2 = 1;
    var_19._id_0111 = 0;
    var_19._id_0035 = 0;

    if ( _func_0012( var_9[0] ) )
    {
        var_19._id_0142 = &"MP_FIRSTPLACE_NAME";
        var_20 = var_9[0] + "_name";
        var_19 _meth_82AB( game["strings"][var_20] );
        var_19 _meth_82C2( 100, var_8, 1000 );
    }

    var_21 = _id_0480::_id_10FA( var_7, var_4 );
    var_21 _id_0480::_id_3704( var_19 );
    var_21 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_21._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_21._id_00F1 = 1;
    var_21._id_00E2 = 1;
    var_21._id_0111 = 0;
    var_21._id_0035 = 0;

    if ( _func_0012( var_9[1] ) )
    {
        var_21._id_0142 = &"MP_SECONDPLACE_NAME";
        var_20 = var_9[1] + "_name";
        var_21 _meth_82AB( game["strings"][var_20] );
        var_21 _meth_82C2( 100, var_8, 1000 );
    }

    var_22 = _id_0480::_id_10FA( var_7, var_4 );
    var_22 _id_0480::_id_3704( var_21 );
    var_22 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_22 _id_0480::_id_3704( var_21 );
    var_22._id_00F2 = ( 0.2, 0.3, 0.7 );
    var_22._id_00F1 = 1;
    var_22._id_00E2 = 1;
    var_22._id_0111 = 0;
    var_22._id_0035 = 0;

    if ( _func_0012( var_9[2] ) )
    {
        var_22._id_0142 = &"MP_THIRDPLACE_NAME";
        var_20 = var_9[2] + "_name";
        var_22 _meth_82AB( game["strings"][var_20] );
        var_22 _meth_82C2( 100, var_8, 1000 );
    }

    var_23 = _id_0480::_id_10FA( var_7, 2.0 );
    var_23 _id_0480::_id_3704( var_22 );
    var_23 _id_0480::_id_3713( "TOP", "BOTTOM", 0, var_6 );
    var_23._id_00F1 = 1;
    var_23._id_00E2 = 1;
    var_23._id_0111 = 0;
    var_23._id_0035 = 0;

    if ( _func_0012( self._id_27A9 ) )
    {
        var_23._id_0142 = game["strings"]["match_bonus"];
        var_23 _meth_82B8( self._id_27A9 );
    }

    thread _id_40F1( var_19, var_21, var_22 );
    thread _id_3229( var_17, var_18, var_19, var_21, var_22, var_23 );
}

_id_3229( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "disconnect" );
    self waittill( "reset_outcome" );

    if ( _func_0012( var_0 ) )
        var_0 _id_0480::_id_1382();

    if ( _func_0012( var_1 ) )
        var_1 _id_0480::_id_1382();

    if ( _func_0012( var_2 ) )
        var_2 _id_0480::_id_1382();

    if ( _func_0012( var_3 ) )
        var_3 _id_0480::_id_1382();

    if ( _func_0012( var_4 ) )
        var_4 _id_0480::_id_1382();

    if ( _func_0012( var_5 ) )
        var_5 _id_0480::_id_1382();
}

_id_3234( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    self endon( "disconnect" );
    self waittill( "reset_outcome" );

    if ( _func_0012( var_0 ) )
        var_0 _id_0480::_id_1382();

    if ( _func_0012( var_1 ) )
        var_1 _id_0480::_id_1382();

    if ( _func_0012( var_2 ) )
        var_2 _id_0480::_id_1382();

    if ( _func_0012( var_3 ) )
        var_3 _id_0480::_id_1382();

    if ( _func_0012( var_4 ) )
        var_4 _id_0480::_id_1382();

    if ( _func_0012( var_5 ) )
        var_5 _id_0480::_id_1382();

    if ( _func_0012( var_6 ) )
        var_6 _id_0480::_id_1382();
}

_id_40F1( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self endon( "reset_outcome" );

    for (;;)
    {
        self waittill( "update_outcome" );
        var_3 = level._id_2DB1["all"];
        var_4 = var_3[0];
        var_5 = var_3[1];
        var_6 = var_3[2];

        if ( _func_0012( var_0 ) && _func_0012( var_4 ) )
            var_0 _meth_82C3( var_4 );
        else if ( _func_0012( var_0 ) )
            var_0._id_0028 = 0;

        if ( _func_0012( var_1 ) && _func_0012( var_5 ) )
            var_1 _meth_82C3( var_5 );
        else if ( _func_0012( var_1 ) )
            var_1._id_0028 = 0;

        if ( _func_0012( var_2 ) && _func_0012( var_6 ) )
        {
            var_2 _meth_82C3( var_6 );
            continue;
        }

        if ( _func_0012( var_2 ) )
            var_2._id_0028 = 0;
    }
}

_id_0DFF( var_0 )
{

}
