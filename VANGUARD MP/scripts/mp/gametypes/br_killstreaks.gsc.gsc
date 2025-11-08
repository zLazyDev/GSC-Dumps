
_id_B66E()
{
    return !isdefined( self._id_2BD8 );
}

_id_EDC7( var_0 )
{
    var_1 = level.br_pickups._id_2A42[var_0.scriptablename];
    self._id_2BD8 = var_1;
    _id_B703( var_1 );
    _id_B6BE();
    thread _id_B6CD( var_1 );
}

_id_B703( var_0 )
{
    self._id_2BDA = scripts\mp\_hud_util::_id_3FCF( "default", 0.75 );
    self._id_2BDA scripts\mp\_hud_util::_id_D681( "CENTER", "BOTTOM LEFT", 270, -70 );
    self._id_2BDA._id_0269 = &"MP_BR_ACTIVATE_KILLSTREAK";
    var_1 = game["killstreakTable"]._id_EC74[var_0]["hudIcon"];
    self._id_2BD9 = scripts\mp\_hud_util::_id_3FF8( var_1, 30, 30 );
    self._id_2BD9 scripts\mp\_hud_util::_id_D681( "CENTER", "BOTTOM LEFT", 270, -45 );
}

_id_B6BE()
{
    self _meth_819D( "super_default_mp" );
    self setweaponammoclip( "super_default_mp", 1 );
    self _meth_84E8( "super_default_mp" );
}

_id_B6CD( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "special_weapon_fired", var_1 );
        var_2 = _id_B804();

        if ( var_2 )
        {
            _id_B762();
            return;
        }
        else
            self setweaponammoclip( "super_default_mp", 1 );
    }
}

_id_B804()
{
    if ( !isalive( self ) )
        return 0;

    var_0 = scripts\mp\killstreaks\_killstreaks::_id_4057( self._id_2BD8 );
    var_1 = scripts\mp\killstreaks\_killstreaks::_id_F62A( var_0 );
    return istrue( var_1 );
}

_id_B762()
{
    self _meth_8402( "super_default_mp" );
    self._id_2BD8 = undefined;

    if ( isdefined( self._id_2BDA ) )
        self._id_2BDA _meth_809C();

    if ( isdefined( self._id_2BD9 ) )
        self._id_2BD9 _meth_809C();
}

_id_4344( var_0, var_1, var_2, var_3 )
{
    var_4 = scripts\common\utility::_id_B7B6( var_0, var_1 );

    if ( !isdefined( var_3 ) )
        var_3 = 1;

    foreach ( var_6 in var_4 )
    {
        if ( isdefined( var_6 ) && scripts\mp\utility\_player::_id_89ED( var_6 ) && var_6.team != self.team )
            _id_4343( var_6, var_2, var_3 );
    }
}

_id_4343( var_0, var_1, var_2, var_3 )
{
    if ( istrue( var_2 ) && scripts\mp\utility\_killstreak::_id_6AE1( var_1 ) )
    {
        var_4 = scripts\mp\gametypes\br_public.gsc::_id_2BBB( self );
        var_5 = var_4 + "_enemy_" + var_1 + "_inbound";
        var_0 scripts\mp\utility\_dialog::_id_9137( var_5, "killstreak_used" );
    }

    switch ( var_1 )
    {
        case "toma_strike":
            var_1 = 1;
            break;
        case "precision_airstrike":
            var_1 = 2;
            break;
        case "gulag_closed":
            var_1 = 3;
            break;
        default:
            var_1 = 0;
            break;
    }

    if ( var_1 > 0 )
    {
        var_0 setclientomnvar( "ui_br_danger_warning", var_1 );
        _id_4345( var_0, var_3 );
    }
}

_id_4345( var_0, var_1 )
{
    var_2 = var_0 _meth_8199();

    if ( !isdefined( var_1 ) )
        var_1 = 4;

    level notify( "danger_notify_start_" + var_2 );
    level thread _id_10AC1( var_0, var_2, "death_or_disconnect" );
    level thread _id_10AC1( var_0, var_2, undefined, var_1 );
}

_id_10AC1( var_0, var_1, var_2, var_3 )
{
    level endon( "danger_notify_start_" + var_1 );
    level endon( "danger_notify_finished_" + var_1 );
    level endon( "game_ended" );

    if ( isdefined( var_2 ) )
        var_0 waittill( var_2 );
    else if ( isdefined( var_3 ) )
        wait(var_3);

    if ( isdefined( var_0 ) )
        var_0 setclientomnvar( "ui_br_danger_warning", 0 );

    level notify( "danger_notify_finished_" + var_1 );
}
