
_id_6B2D()
{
    if ( !isdefined( level._id_9ABE ) )
        level._id_9ABE = getdvar( "#x376847958d67972ef" );

    return level._id_9ABE;
}

_id_C26B()
{
    level._id_8EE1 = 1;
}

_id_88FE()
{
    return istrue( level._id_8EE1 );
}

_id_88FD()
{
    return level.gametype == "br" && _id_88FE();
}

_id_C27A()
{
    level._id_A4EB = 1;
    _func_03DD( "killcam_night" );
}

_id_8940()
{
    return istrue( level._id_A4EB );
}

_id_C27B()
{
    level._id_A5AF = 1;
}

_id_894E()
{
    return istrue( level._id_A5AF );
}

_id_C23F()
{
    level._id_1ABD = 1;
    level._id_4AE7 = 1;
    level._id_DDAF = 1;
    level._id_C58A = 0;
}

_id_C2B4()
{
    level._id_4AE7 = 1;
    level._id_DDAF = 1;
}

_id_875F()
{
    return istrue( level._id_1ABD );
}

shouldadjustspawnsforsmallmap()
{
    var_0 = _id_6B2D();

    if ( !isdefined( var_0 ) )
        return 0;

    if ( ( issubstr( var_0, "shipment" ) || var_0 == "mp_shipmas_s4" ) && getdvarint( "#x3fae2f895404566b9", 0 ) )
        return 1;
    else if ( var_0 == "mp_dome2" && getdvarint( "#x3294a265c9322edbc", 0 ) )
        return 1;
    else if ( var_0 == "mp_whitehouse_2" && getdvarint( "#x331f1740a4ba36688", 0 ) )
        return 1;
    else
        return 0;
}

_id_DBD7()
{
    return istrue( level._id_DDAF );
}

_id_6B18()
{
    if ( !isdefined( level._id_96CC ) )
    {
        var_0 = getdvarint( "#x32a031d1e6464bda2", 0 );

        if ( var_0 > 0 )
            level._id_96CC = "locale_" + var_0;
        else if ( var_0 == 0 )
            level._id_96CC = undefined;
        else
        {
            switch ( _id_6B2D() )
            {
                case "mp_quarry2":
                    level._id_96CC = "locale_5";
                    break;
                case "mp_donetsk":
                    level._id_96CC = "locale_6";
                    break;
                case "mp_downtown_gw":
                    level._id_96CC = "locale_6";
                    break;
                case "mp_farms2_gw":
                    level._id_96CC = "locale_9";
                    break;
                case "mp_aniyah":
                    level._id_96CC = "locale_17";
                    break;
            }
        }
    }

    return level._id_96CC;
}

_id_6B17( var_0, var_1 )
{
    var_2 = _func_0097( var_0, "targetname" );
    var_3 = undefined;

    if ( isdefined( var_2 ) && var_2.size == 1 )
        return var_2[0];

    if ( isdefined( _id_6B18() ) )
    {
        foreach ( var_5 in var_2 )
        {
            if ( isdefined( var_5._id_039B ) && var_5._id_039B == level._id_96CC )
            {
                var_3 = var_5;
                continue;
            }

            if ( level._id_9ABE == "mp_port2_gw" && var_0 == "airstrikeheight" )
            {
                if ( var_5.origin == ( 34880, -26944, 3072 ) )
                    var_3 = var_5;

                continue;
            }

            var_5 delete();
        }
    }
    else
    {
        foreach ( var_5 in var_2 )
        {
            if ( !isdefined( var_3 ) )
            {
                var_3 = var_5;
                continue;
            }

            var_5 delete();
        }
    }

    if ( isdefined( var_3 ) )
        return var_3;

    if ( istrue( var_1 ) )
        return;
}

_id_6B19( var_0, var_1 )
{
    var_2 = scripts\engine\_utility::_id_6D9A( var_0, "targetname" );
    var_3 = undefined;

    if ( isdefined( _id_6B18() ) )
    {
        foreach ( var_5 in var_2 )
        {
            if ( isdefined( var_5._id_039B ) && var_5._id_039B == level._id_96CC )
                var_3 = var_5;
        }
    }
    else
    {
        foreach ( var_5 in var_2 )
        {
            if ( !isdefined( var_3 ) )
            {
                var_3 = var_5;
                break;
            }
        }
    }

    if ( isdefined( var_3 ) )
        return var_3;

    if ( istrue( var_1 ) )
        return;
}

_id_6B1A( var_0, var_1 )
{
    var_2 = scripts\engine\_utility::_id_6D9A( var_0, "targetname" );
    var_3 = [];

    if ( isdefined( _id_6B18() ) )
    {
        foreach ( var_5 in var_2 )
        {
            if ( _id_6B2D() == "mp_quarry2" )
            {
                var_3[var_3.size] = var_5;
                continue;
            }

            if ( isdefined( var_5._id_039B ) && var_5._id_039B == level._id_96CC )
                var_3[var_3.size] = var_5;
        }

        return var_3;
    }

    if ( var_2.size == 0 )
    {
        if ( istrue( var_1 ) )
        {

        }
    }
    else
    {

    }
}

_id_89EC()
{
    if ( istrue( level._id_ED2B ) || istrue( self._id_89EC ) )
        return 1;

    return 0;
}

_id_58C7( var_0, var_1, var_2, var_3 )
{
    var_0 notify( "start_fade_to_black" );
    var_0 endon( "start_fade_to_black" );
    var_0 endon( "disconnect" );
    level endon( "game_ended" );
    var_4 = 0;

    if ( istrue( var_1 ) )
        var_4 = 1;

    if ( isdefined( var_3 ) )
        wait(var_3);

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_2 ) || var_2 == 0 )
    {
        var_0 setclientomnvar( "ui_total_fade", var_4 );
        return;
    }

    var_4 = 0;
    var_5 = int( var_2 / level._id_5F3A );
    var_6 = 1 / var_5;

    if ( !istrue( var_1 ) )
    {
        var_6 *= -1;
        var_4 = 1;
    }

    while ( var_5 > 0 )
    {
        if ( !isdefined( var_0 ) )
            return;

        var_4 += var_6;
        var_0 setclientomnvar( "ui_total_fade", var_4 );
        var_5--;
        waitframe;
    }
}

_id_6DEB()
{
    return [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game_utility", "getTimeSinceGameStart" ) ]]();
}

startkeyearning()
{
    if ( isbot( self ) || _func_0457( self ) )
        return;

    if ( isdefined( self.reportchallengeuserevent_done ) )
        return;

    if ( !istrue( level.playerxpenabled ) )
        return;

    var_0 = 0;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) )
    {
        var_1 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]();
        var_0 = _id_6956( var_1 );
    }

    self reportchallengeuserevent2( "144115188075855893", [] );
    self.reportchallengeuserevent_done = 0;
}

stopkeyearning( var_0 )
{
    if ( isbot( self ) )
        return;

    if ( istrue( self.reportchallengeuserevent_done ) )
        return;

    if ( !istrue( level.playerxpenabled ) )
        return;

    var_1 = 0;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) )
    {
        var_2 = [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]();
        var_1 = _id_6956( var_2 );
    }

    var_3 = 0;

    if ( isdefined( var_0 ) )
    {
        if ( level._id_EF65 )
        {
            if ( var_0 == "tie" )
                var_3 = 3;
            else if ( isdefined( self.pers["team"] ) && self.pers["team"] == var_0 )
                var_3 = 1;
            else if ( isdefined( self.pers["team"] ) && self.pers["team"] != var_0 )
                var_3 = 2;
        }
        else if ( isdefined( self._id_3B82 ) )
            var_3 = 0;
        else if ( !isdefined( self._id_F242 ) || self._id_F242["total"] < 1 || self.pers["participation"] < 1 )
            var_3 = 0;
        else if ( !istrue( self.pers["hasDoneAnyCombat"] ) )
            var_3 = 0;
        else if ( !isdefined( level._id_B16C ) )
            var_3 = 0;
        else
        {
            var_4 = 0;

            for ( var_5 = 0; var_5 < _func_0149( level._id_B16C["all"].size, 3 ); var_5++ )
            {
                if ( level._id_B16C["all"][var_5] != self )
                    continue;

                var_4 = 1;
            }

            if ( var_4 )
                var_3 = 1;
            else
                var_3 = 2;
        }
    }

    var_6 = 0;
    var_7 = 0;

    if ( isdefined( self.pers["scavengerPickedUp"] ) )
        var_7 = self.pers["scavengerPickedUp"];

    var_8 = 0;

    if ( isdefined( self.pers["restockCount"] ) )
        var_8 = self.pers["restockCount"];

    var_9 = [];

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "lookupCurrentOperator" ) )
        var_9[0] = self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "lookupCurrentOperator" ) ]]( self.team );
    else
        var_9[0] = "";

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "player", "lookupOtherOperator" ) )
        var_9[1] = self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "player", "lookupOtherOperator" ) ]]( self.team );
    else
        var_9[1] = "";

    if ( istrue( level.ismp ) )
        self reportchallengeuserevent2( "144115188075856031", [] );
    else
    {
        if ( isdefined( var_0 ) && var_0 == "SUCCESS" )
            var_3 = 1;
        else
            var_3 = 2;

        self reportchallengeuserevent2( "144115188075856031", [] );
    }

    self.reportchallengeuserevent_done = 1;
}

_id_0DC3( var_0, var_1 )
{
    if ( var_0 == "" )
    {
        self visionsetnakedforplayer( var_0, var_1 );

        if ( isdefined( self._id_0F68 ) )
            self._id_0F68 = undefined;

        return;
    }

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( self._id_0F68 ) )
        self._id_0F68 = [];

    if ( !isdefined( self._id_0F68[var_0] ) )
        self._id_0F68[var_0] = 1;
    else
        self._id_0F68[var_0]++;

    if ( self._id_0F68[var_0] == 1 )
        self visionsetnakedforplayer( var_0, var_1 );
}

_id_0DC4( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self._id_0F68[var_0]--;

    if ( self._id_0F68[var_0] == 0 )
    {
        var_1 = [];

        foreach ( var_4, var_3 in self._id_0F68 )
        {
            if ( var_4 == var_0 )
                continue;

            var_1[var_4] = var_3;
        }

        self._id_0F68 = var_1;
        self visionsetnakedforplayer( "", 0 );

        foreach ( var_4, var_3 in var_1 )
            self visionsetnakedforplayer( var_4, level._id_5F3A );
    }
}

_id_C4E9( var_0, var_1 )
{
    var_2 = _func_0097();

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4.model ) && var_4.model == var_0 )
        {
            if ( istrue( var_1 ) && isdefined( var_4._id_047E ) )
                _id_C4E8( var_4._id_047E, "targetname" );

            var_4 delete();
        }
    }
}

_id_C4E7( var_0 )
{
    var_1 = _func_0097();

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3._id_00EC ) && var_3._id_00EC == var_0 )
            var_3 delete();
    }
}

_id_C4E6( var_0 )
{
    var_1 = _func_0097();

    foreach ( var_3 in var_1 )
    {
        if ( isdefined( var_3._id_00E8 ) && var_3._id_00E8 == var_0 )
            var_3 delete();
    }
}

_id_C4E8( var_0, var_1 )
{
    var_2 = _func_0097( var_0, var_1 );

    foreach ( var_4 in var_2 )
        var_4 delete();
}

_id_815E()
{
    var_0 = spawnstruct();
    level.challengeandeventglobals = var_0;
    var_0.game_type_col = [];
    var_0.game_type_col["dm"] = 6;
    var_0.game_type_col["war"] = 7;
    var_0.game_type_col["sd"] = 8;
    var_0.game_type_col["dom"] = 9;
    var_0.game_type_col["conf"] = 10;
    var_0.game_type_col["sr"] = 11;
    var_0.game_type_col["grind"] = 12;
    var_0.game_type_col["ball"] = 13;
    var_0.game_type_col["infect"] = 14;
    var_0.game_type_col["tjugg"] = 15;
    var_0.game_type_col["gun"] = 16;
    var_0.game_type_col["grnd"] = 17;
    var_0.game_type_col["siege"] = 18;
    var_0.game_type_col["koth"] = 19;
    var_0.game_type_col["ctf"] = 20;
    var_0.game_type_col["dd"] = 21;
    var_0.game_type_col["tdef"] = 22;
    var_0.game_type_col["front"] = 23;
    var_0.game_type_col["cmd"] = 24;
    var_0.game_type_col["br"] = 25;
    var_0.game_type_col["arena"] = 26;
    var_0.game_type_col["cyber"] = 27;
    var_0.game_type_col["rush"] = 28;
    var_0.game_type_col["esc"] = 29;
    var_0.game_type_col["vip"] = 30;
    var_0.game_type_col["btm"] = 31;
    var_0.game_type_col["rugby"] = 32;
    var_0.game_type_col["arm"] = 33;
    var_0.game_type_col["mtmc"] = 34;
    var_0.game_type_col["snatch"] = 35;
    var_0.game_type_col["hq"] = 36;
    var_0.game_type_col["defcon"] = 37;
    var_0.game_type_col["pill"] = 38;
    var_0.game_type_col["blitz"] = 39;
    var_0.game_type_col["brm"] = 40;
    var_0.game_type_col["hvt"] = 41;
    var_0.game_type_col["trial"] = 42;
    var_0.game_type_col["cp_survival"] = 43;
    var_0.game_type_col["cp_wave_sv"] = 44;
    var_0.game_type_col["tanks"] = 45;
    var_0.game_type_col["arena_evo"] = 46;
    var_0.game_type_col["base"] = 47;
    var_0.game_type_col["skulls"] = 48;
    var_0.game_type_col["control"] = 49;
    var_0.game_type_col["patrol"] = 50;
    var_0.game_type_col["mines"] = 51;
    var_0.game_type_col["monuments"] = 52;
    var_0.game_type_col["zombie"] = 53;
    var_0.game_type_col["ftue"] = 54;
    var_0.game_type_col["kspoint"] = 55;
    var_0.game_type_col["circle"] = 56;
    var_0.game_type_col["mendota"] = 57;
}

_id_6956( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !isdefined( level.challengeandeventglobals.game_type_col ) || !isdefined( level.challengeandeventglobals.game_type_col[var_0] ) )
        return 0;

    if ( var_0 == "br" && isdefined( level._id_2BB5 ) && isdefined( level._id_2BB5._id_02DA ) )
    {
        switch ( level._id_2BB5._id_02DA )
        {
            case "dmz":
                return 99;
            case "extract":
                return 98;
            case "evac":
                return 97;
            case "sandbox":
                return 96;
            case "":
                break;
            default:
                break;
        }
    }

    return level.challengeandeventglobals.game_type_col[var_0];
}

_id_60B4()
{
    [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game_utility", "init" ) ]]();
}
