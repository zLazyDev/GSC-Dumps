
init( var_0 )
{
    var_1 = scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) && [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]() == "br";

    if ( var_1 )
        var_2 = getdvarint( "#x334189a2d44de8a2a", 108 );
    else
        var_2 = 180;

    if ( !isdefined( level._id_61D3 ) )
    {
        if ( var_1 )
            level._id_61D3 = getdvarfloat( "#x36d44f20b3e45108e", 0 );
        else
            level._id_61D3 = 0.2;
    }

    self._id_61D5 = var_2;

    if ( isdefined( var_0 ) )
        self._id_61D5 = var_0;

    if ( var_1 )
        level._id_61D6 = self._id_61D5 / 6;

    level._id_61D7 = var_2;
    self setclientomnvar( "ui_head_equip_class", 2 );
    self setclientomnvar( "ui_gasmask_damage", self._id_61D5 / var_2 );
}

_id_BD65( var_0 )
{
    var_1 = scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) && [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]() == "br";
    var_2 = self._id_61D5 / level._id_61D7;
    self._id_61D5 -= var_0;
    self._id_61D5 = max( 0, self._id_61D5 );

    if ( var_1 )
        var_3 = ( self._id_61D5 + 1 ) / level._id_61D7;
    else
        var_3 = self._id_61D5 / level._id_61D7;

    self setclientomnvar( "ui_gasmask_damage", var_3 );

    if ( self._id_61D5 <= 0 )
    {
        if ( var_1 && scripts\cp_mp\utility\script_utility::issharedfuncdefined( "gasmask", "breakGasMaskBR" ) )
            self [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "gasmask", "breakGasMaskBR" ) ]]();
        else
            _id_2B96();
    }
    else if ( var_1 )
    {
        var_4 = _func_0068( var_2 * 6 + 0.5 );
        var_5 = _func_0068( var_3 * 6 + 0.5 );

        if ( var_4 > var_5 )
            self playsoundtoplayer( "br_gas_mask_crack_plr", self );
    }

    if ( !isdefined( self._id_61CC ) )
        self._id_61CC = 0;

    self._id_61CC += var_0 * level._id_61D3;
    var_6 = _func_0068( self._id_61CC );

    if ( var_6 >= 1 )
    {
        self _meth_80B8( var_6, self.origin, self, undefined, "MOD_TRIGGER_HURT" );
        self._id_61CC -= var_6;
    }
}

_id_4970( var_0, var_1 )
{
    var_2 = scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) && [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]() == "br";

    if ( !var_2 )
        return 0;

    if ( !isdefined( level._id_61D7 ) )
        level._id_61D7 = getdvarint( "#x334189a2d44de8a2a", 108 );

    var_3 = var_0 / level._id_61D7;
    var_4 = var_1 / level._id_61D7;
    var_5 = _func_0068( var_3 * 6 + 0.5 );
    var_6 = _func_0068( var_4 * 6 + 0.5 );
    return var_5 != var_6;
}

_id_554F()
{
    self endon( "death_or_disconnect" );
    self playsoundtoplayer( "br_gas_mask_on_plr", self );
    var_0 = makeweapon( "none" );
    var_1 = self _meth_8126();

    if ( !_func_0372( var_1, var_0 ) )
        self _meth_84AE( "ges_visor_down" );

    self._id_61D9 = 1;
    wait 0.338;
    self._id_61D9 = 0;
    self._id_61D4 = 1;
    _id_09BE::_id_525B();
    self _meth_801F( "hat_gasmask" );
    _id_4029();

    if ( isdefined( self._id_AC3D._id_6285 ) && self._id_AC3D._id_6285 == "female" )
        self _meth_84A7( "gender", "gasmask_female", 0.1 );
    else
        self _meth_84A7( "gender", "gasmask_male", 0.1 );
}

_id_C4C6()
{
    self endon( "death_or_disconnect" );

    if ( !istrue( self._id_61D4 ) )
        return;

    self playsoundtoplayer( "br_gas_mask_off_plr", self );
    var_0 = makeweapon( "none" );
    var_1 = self _meth_8126();

    if ( !_func_0372( var_1, var_0 ) )
        self _meth_84AE( "ges_visor_up" );

    self._id_61D9 = 1;
    wait 0.521;
    self._id_61D9 = 0;
    self._id_61D4 = 0;
    _id_09BE::_id_4ACB();
    self _meth_809D( "hat_gasmask" );
    _id_485F();

    if ( isdefined( self._id_AC3D._id_6285 ) && self._id_AC3D._id_6285 == "female" )
        self _meth_84A7( "gender", "female", 0.1 );
    else
        self _meth_84A7( "gender", "", 0.1 );
}

_id_2B96()
{
    if ( !istrue( self._id_61D4 ) )
        return;

    self._id_61D4 = 0;
    self playsoundtoplayer( "br_gas_mask_crack_plr", self );
    self _meth_809D( "hat_gasmask" );
    _id_485F();

    if ( isdefined( self._id_AC3D._id_6285 ) && self._id_AC3D._id_6285 == "female" )
        self _meth_84A7( "gender", "female", 0.1 );
    else
        self _meth_84A7( "gender", "", 0.1 );

    self playsoundtoplayer( "br_gas_mask_depleted_plr", self );
    self setclientomnvar( "ui_head_equip_class", 0 );
    self setclientomnvar( "ui_gasmask_damage", 0 );

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) )
    {
        if ( [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]() == "br" )
            self._id_61D5 = undefined;
    }
}

_id_4029( var_0, var_1 )
{
    self._id_61D8 = _func_0153( self );
    self._id_61D8._id_0507 = 0;
    self._id_61D8._id_050A = 0;
    self._id_61D8._id_003B = "left";
    self._id_61D8._id_003C = "top";
    self._id_61D8._id_0226 = "fullscreen";
    self._id_61D8._id_04E0 = "fullscreen";
    self._id_61D8 _meth_8378( "gasmask_overlay_delta2", 640, 480 );
    self._id_61D8._id_03E4 = -10;
    self._id_61D8._id_005F = 1;

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "game", "getGameType" ) )
    {
        if ( [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "game", "getGameType" ) ]]() == "br" || self._id_88DF )
        {
            self._id_61D8._id_0048 = 0.0;

            if ( isdefined( var_0 ) )
            {
                if ( isdefined( var_1 ) )
                    wait(var_1);

                if ( isdefined( self._id_61D8 ) )
                    self._id_61D8 _meth_80EB( var_0 );
            }
        }
    }

    if ( isdefined( self._id_61D8 ) )
    {
        self._id_61D8._id_0048 = 1.0;
        self._id_61D8._id_0288 = 1;
    }
}

_id_D4A7()
{
    if ( isdefined( self._id_61D8 ) )
        self._id_61D8 _meth_8378( "gasmask_overlay_delta2_broken", 640, 480 );
}

_id_58BE( var_0 )
{
    self._id_61D8._id_0048 = 1.0;
    self._id_61D8 _meth_80EB( var_0 );
    self._id_61D8._id_0048 = 0.0;
}

_id_485F( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );

    if ( !isdefined( self._id_61D8 ) )
        return;

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_1 ) )
            wait(var_1);

        if ( isdefined( self._id_61D8 ) )
        {
            _id_58BE( var_0 );
            wait(var_0);
        }
    }

    if ( isdefined( self._id_61D8 ) )
    {
        self._id_61D8 _meth_809C();
        self._id_61D8 = undefined;
    }
}

_id_DCB2( var_0 )
{
    if ( !var_0 )
        self._id_61D8._id_0048 = 0.0;
    else
        self._id_61D8._id_0048 = 1.0;
}

_id_7567( var_0 )
{
    return isdefined( var_0._id_61D5 );
}
