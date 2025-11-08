
_id_21FD()
{
    if ( !_func_0012( game["gamestarted"] ) )
    {
        game["menu_team"] = "team_marinesopfor";

        if ( level._id_2A31 )
            game["menu_team"] = "team_mt_options";

        if ( _id_0454::_id_0BF7() )
        {
            level._id_191A = "class_commander_" + level._id_1AD1;
            game["menu_class"] = level._id_191A;
            game["menu_class_allies"] = level._id_191A;
            game["menu_class_axis"] = level._id_191A;
        }
        else
        {
            game["menu_class"] = "class";
            game["menu_class_allies"] = "class_marines";
            game["menu_class_axis"] = "class_opfor";
        }

        game["menu_changeclass_allies"] = "changeclass_marines";
        game["menu_changeclass_axis"] = "changeclass_opfor";

        if ( level._id_2A31 )
        {
            for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
            {
                var_1 = "menu_class_" + level._id_3D88[var_0];
                var_2 = "menu_changeclass_" + level._id_3D88[var_0];
                game[var_1] = game["menu_class_allies"];
                game[var_2] = "changeclass_marines";
            }
        }

        game["menu_changeclass"] = "changeclass";

        if ( level._id_0FEF )
        {
            game["menu_controls"] = "ingame_controls";

            if ( level._id_3AB2 )
            {
                if ( level._id_2A31 )
                {
                    for ( var_0 = 0; var_0 < level._id_3D88.size; var_0++ )
                    {
                        var_1 = "menu_class_" + level._id_3D88[var_0];
                        var_2 = "menu_changeclass_" + level._id_3D88[var_0];
                        game[var_1] += "_splitscreen";
                        game[var_2] += "_splitscreen";
                    }
                }

                game["menu_team"] += "_splitscreen";
                game["menu_class_allies"] += "_splitscreen";
                game["menu_class_axis"] += "_splitscreen";
                game["menu_changeclass_allies"] += "_splitscreen";
                game["menu_changeclass_axis"] += "_splitscreen";
                game["menu_controls"] += "_splitscreen";
                game["menu_changeclass_defaults_splitscreen"] = "changeclass_splitscreen_defaults";
                game["menu_changeclass_custom_splitscreen"] = "changeclass_splitscreen_custom";
                _func_0079( game["menu_changeclass_defaults_splitscreen"] );
                _func_0079( game["menu_changeclass_custom_splitscreen"] );
            }

            _func_0079( game["menu_controls"] );
        }

        _func_0079( game["menu_team"] );
        _func_0079( game["menu_class_allies"] );
        _func_0079( game["menu_class_axis"] );
        _func_0079( game["menu_changeclass"] );
        _func_0079( game["menu_changeclass_allies"] );
        _func_0079( game["menu_changeclass_axis"] );
        _func_0079( game["menu_class"] );
        _func_0078( &"MP_HOST_ENDED_GAME" );
        _func_0078( &"MP_HOST_ENDGAME_RESPONSE" );
    }

    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_440B();
        var_0 thread _id_4415();
        var_0 thread _id_440F();
        var_0 thread _id_0FE7();
    }
}

_id_0FE7()
{

}

_id_440B()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "luinotifyserver", var_0, var_1 );

        if ( var_0 != "class_select" )
            continue;

        if ( _func_0012( self._id_4345 ) && self._id_4345 )
            continue;

        if ( !_id_0454::_id_07CC() )
            continue;

        if ( "" + var_1 != "callback" )
        {
            if ( _func_0012( self._id_01BC["isBot"] ) && self._id_01BC["isBot"] )
            {
                self._id_01BC["class"] = var_1;
                self._id_0EF0 = var_1;
            }
            else
            {
                var_2 = var_1 + 1;
                var_2 = "custom" + var_2;

                if ( !_func_0012( self._id_01BC["class"] ) || var_2 == self._id_01BC["class"] )
                    continue;

                self._id_01BC["class"] = var_2;
                self._id_0EF0 = var_2;

                if ( level._id_21FB && !self._id_1FDD )
                {
                    _id_046E::_id_3696( self._id_01BC["class"] );
                    self._id_0264 = undefined;
                    self._id_3D01 = undefined;
                    _id_046E::_id_1EA2( self._id_01BC["team"], self._id_01BC["class"] );
                }
                else
                    self _meth_80CA( game["strings"]["change_class"] );
            }

            continue;
        }

        _id_287D( "callback" );
    }
}

_id_440F()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "luinotifyserver", var_0, var_1 );

        if ( var_0 != "end_game" )
            continue;

        level thread _id_0476::_id_19E5();
    }
}

_id_4415()
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "luinotifyserver", var_0, var_1 );

        if ( var_0 != "team_select" )
            continue;

        if ( _id_0454::_id_27B1() )
            continue;

        if ( var_1 == 0 )
            var_1 = "axis";
        else if ( var_1 == 1 )
            var_1 = "allies";
        else if ( var_1 == 2 )
            var_1 = "random";
        else
            var_1 = "spectator";

        if ( _func_0012( self._id_01BC["team"] ) && var_1 == self._id_01BC["team"] )
            continue;

        if ( var_1 == "axis" )
        {
            thread _id_3747( "axis" );
            continue;
        }

        if ( var_1 == "allies" )
        {
            thread _id_3747( "allies" );
            continue;
        }

        if ( var_1 == "random" )
        {
            thread _id_09ED();
            continue;
        }

        if ( var_1 == "spectator" )
            thread _id_373A();
    }
}

_id_09ED()
{
    if ( _id_0454::is_aliens() )
        thread _id_3747( "allies" );
    else if ( _func_001D( "squad_match" ) == 1 && _func_0012( self._id_0C59 ) )
        thread _id_3747( self._id_0C59 );
    else
    {
        if ( !_func_0012( self._id_0278 ) )
        {
            if ( level._id_3D80["axis"] < level._id_3D80["allies"] )
                thread _id_3747( "axis" );
            else if ( level._id_3D80["allies"] < level._id_3D80["axis"] )
                thread _id_3747( "allies" );
            else if ( _func_00F7( "allies" ) > _func_00F7( "axis" ) )
                thread _id_3747( "axis" );
            else
                thread _id_3747( "allies" );

            return;
        }

        if ( level._id_3D80["axis"] < level._id_3D80["allies"] && self._id_0278 != "axis" )
        {
            thread _id_3747( "axis" );
            return;
        }

        if ( level._id_3D80["allies"] < level._id_3D80["axis"] && self._id_0278 != "allies" )
        {
            thread _id_3747( "allies" );
            return;
        }

        if ( level._id_3D80["allies"] == level._id_3D80["axis"] )
        {
            if ( _func_00F7( "allies" ) > _func_00F7( "axis" ) && self._id_0278 != "axis" )
                thread _id_3747( "axis" );
            else if ( self._id_0278 != "allies" )
                thread _id_3747( "allies" );
        }
    }
}

_id_3747( var_0 )
{
    self endon( "disconnect" );

    if ( level._id_3D7E && !_id_0495::_id_1CF6( var_0 ) )
        return;

    if ( level._id_21FB && !self._id_1FDD )
        self._id_1FEE = 0;

    if ( self._id_0201 == "playing" )
    {
        self._id_3CE2 = 1;
        self._id_24BD = var_0;
        self._id_263D = self._id_01BC["team"];
    }

    _id_06D5( var_0 );

    if ( self._id_0201 == "playing" )
        self _meth_80C7();

    _id_4325();

    if ( self._id_0201 == "spectator" )
    {
        if ( game["state"] == "postgame" )
            return;

        if ( game["state"] == "playing" && !_id_0454::_id_23EE() )
            thread _id_048A::_id_3A2F();

        thread _id_0494::_id_3739();
    }

    self notify( "okToSpawn" );
    self notify( "end_respawn" );
}

_id_373A()
{
    if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "spectator" )
        return;

    if ( _func_00E5( self ) )
    {
        self._id_3CE2 = 1;
        self._id_24BD = "spectator";
        self._id_263D = self._id_01BC["team"];
        self _meth_80C7();
    }

    _id_06D5( "spectator" );
    self._id_01BC["class"] = undefined;
    self._id_0EF0 = undefined;
    thread _id_048A::_id_3A79();
}

_id_4325()
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self._id_4345 = 1;

    for (;;)
    {
        if ( _id_0454::_id_07CC() )
            self waittill( "luinotifyserver", var_0, var_1 );
        else
        {
            _id_0D46();
            break;
        }

        if ( var_0 != "class_select" )
            continue;

        if ( "" + var_1 != "callback" )
        {
            if ( _func_0012( self._id_01BC["isBot"] ) && self._id_01BC["isBot"] )
            {
                self._id_01BC["class"] = var_1;
                self._id_0EF0 = var_1;
            }
            else
            {
                var_2 = var_1 + 1;
                self._id_01BC["class"] = "custom" + var_2;
                self._id_0EF0 = "custom" + var_2;
            }

            self._id_4345 = 0;
        }
        else
        {
            self._id_4345 = 0;
            _id_287D( "callback" );
        }

        break;
    }
}

_id_0AE8( var_0 )
{
    var_1 = self._id_01BC["team"];

    if ( _id_0454::_id_07CC() )
        self _meth_8119( game["menu_changeclass_" + var_1] );
    else
        thread _id_0D46();

    if ( !_func_00E5( self ) )
        thread _id_048A::_id_2F8A( 0.1 );
}

_id_0D46()
{
    self._id_356F = 1;
    self._id_4345 = 0;

    if ( _func_0012( level._id_0D47 ) )
    {
        var_0 = self [[ level._id_0D47 ]]();
        self._id_0EF0 = var_0;
    }
    else
        self._id_0EF0 = "class0";
}

_id_0AF1()
{
    self _meth_8132( "ui_options_menu", 1 );
}

_id_38E3()
{
    var_0 = self._id_01BC["team"];
    self _meth_8119( game["menu_class_" + var_0] );
}

_id_2C4C( var_0 )
{
    if ( self._id_01BC["team"] != var_0 )
    {
        if ( level._id_3D7E && !_id_0495::_id_1CF6( var_0 ) )
        {
            self _meth_8119( game["menu_team"] );
            return;
        }

        if ( level._id_21FB && !self._id_1FDD )
            self._id_1FEE = 0;

        if ( self._id_0201 == "playing" )
        {
            self._id_3CE2 = 1;
            self._id_24BD = var_0;
            self._id_263D = self._id_01BC["team"];
            self _meth_80C7();
        }

        _id_06D5( var_0 );
        self._id_01BC["class"] = undefined;
        self._id_0EF0 = undefined;
        self notify( "end_respawn" );
    }

    _id_0AE8();
}

_id_287B()
{
    if ( self._id_01BC["team"] != "allies" )
    {
        if ( level._id_3D7E && !_id_0495::_id_1CF6( "allies" ) )
        {
            self _meth_8119( game["menu_team"] );
            return;
        }

        if ( level._id_21FB && !self._id_1FDD )
            self._id_1FEE = 0;

        if ( self._id_0201 == "playing" )
        {
            self._id_3CE2 = 1;
            self._id_24BD = "allies";
            self._id_263D = self._id_01BC["team"];
            self _meth_80C7();
        }

        _id_06D5( "allies" );
        self._id_01BC["class"] = undefined;
        self._id_0EF0 = undefined;
        self notify( "end_respawn" );
    }

    _id_0AE8();
}

_id_287C()
{
    if ( self._id_01BC["team"] != "axis" )
    {
        if ( level._id_3D7E && !_id_0495::_id_1CF6( "axis" ) )
        {
            self _meth_8119( game["menu_team"] );
            return;
        }

        if ( level._id_21FB && !self._id_1FDD )
            self._id_1FEE = 0;

        if ( self._id_0201 == "playing" )
        {
            self._id_3CE2 = 1;
            self._id_24BD = "axis";
            self._id_263D = self._id_01BC["team"];
            self _meth_80C7();
        }

        _id_06D5( "axis" );
        self._id_01BC["class"] = undefined;
        self._id_0EF0 = undefined;
        self notify( "end_respawn" );
    }

    _id_0AE8();
}

_id_2880()
{
    if ( _func_0012( self._id_01BC["team"] ) && self._id_01BC["team"] == "spectator" )
        return;

    if ( _func_00E5( self ) )
    {
        self._id_3CE2 = 1;
        self._id_24BD = "spectator";
        self._id_263D = self._id_01BC["team"];
        self _meth_80C7();
    }

    _id_06D5( "spectator" );
    self._id_01BC["class"] = undefined;
    self._id_0EF0 = undefined;
    thread _id_048A::_id_3A79();
}

_id_287D( var_0 )
{
    if ( var_0 == "demolitions_mp,0" && self _meth_80B2( "featureNew", "demolitions" ) )
        self _meth_80B7( "featureNew", "demolitions", 0 );

    if ( var_0 == "sniper_mp,0" && self _meth_80B2( "featureNew", "sniper" ) )
        self _meth_80B7( "featureNew", "sniper", 0 );

    var_1 = self._id_01BC["team"];
    var_2 = _id_046E::_id_1C77( var_0 );
    var_3 = _id_046E::_id_1E5A( var_0 );

    if ( var_2 == "restricted" )
    {
        _id_0AE8();
        return;
    }

    if ( _func_0012( self._id_01BC["class"] ) && self._id_01BC["class"] == var_2 && ( _func_0012( self._id_01BC["primary"] ) && self._id_01BC["primary"] == var_3 ) )
        return;

    if ( self._id_0201 == "playing" )
    {
        if ( _func_0012( self._id_01BC["lastClass"] ) && _func_0012( self._id_01BC["class"] ) )
        {
            self._id_01BC["lastClass"] = self._id_01BC["class"];
            self._id_2590 = self._id_01BC["lastClass"];
        }

        self._id_01BC["class"] = var_2;
        self._id_0EF0 = var_2;
        self._id_01BC["primary"] = var_3;

        if ( game["state"] == "postgame" )
            return;

        if ( level._id_21FB && !self._id_1FDD )
        {
            _id_046E::_id_3696( self._id_01BC["class"] );
            self._id_0264 = undefined;
            self._id_3D01 = undefined;
            _id_046E::_id_1EA2( self._id_01BC["team"], self._id_01BC["class"] );
        }
        else
            self _meth_80CA( game["strings"]["change_class"] );
    }
    else
    {
        if ( _func_0012( self._id_01BC["lastClass"] ) && _func_0012( self._id_01BC["class"] ) )
        {
            self._id_01BC["lastClass"] = self._id_01BC["class"];
            self._id_2590 = self._id_01BC["lastClass"];
        }

        self._id_01BC["class"] = var_2;
        self._id_0EF0 = var_2;
        self._id_01BC["primary"] = var_3;

        if ( game["state"] == "postgame" )
            return;

        if ( game["state"] == "playing" && !_id_0454::_id_23EE() )
            thread _id_048A::_id_3A2F();
    }

    thread _id_0494::_id_3739();
}

_id_06D5( var_0, var_1 )
{
    if ( _func_0012( self._id_0278 ) )
        _id_048A::_id_31E1();

    self._id_01BC["team"] = var_0;
    self._id_0278 = var_0;

    if ( !_id_0454::_id_27B1() || _func_0012( self._id_01BC["isBot"] ) || !_id_0454::_id_07D7() )
    {
        if ( level._id_3D7E )
            self._id_0202 = var_0;
        else if ( var_0 == "spectator" )
            self._id_0202 = "spectator";
        else
            self._id_0202 = "none";
    }

    if ( game["state"] != "postgame" )
        _id_048A::_id_06D6();

    _id_0454::_id_40EF();

    if ( _func_0012( var_1 ) && var_1 )
        waittillframeend;

    _id_0454::_id_40E4();

    if ( var_0 == "spectator" )
    {
        self notify( "joined_spectators" );
        level notify( "joined_team", self );
    }
    else
    {
        self notify( "joined_team" );
        level notify( "joined_team", self );
    }
}
