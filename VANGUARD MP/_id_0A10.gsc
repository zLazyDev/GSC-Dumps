
_id_9D15()
{
    level._id_151B = [];
    _id_000D::_id_8397( ::_id_9D28, "equip_medkitBox" );
    _id_0A97::_id_C28A( ::_id_9D24 );
    level._id_0BCC["vfx/iw8_mp/equipment/vfx_offhand_wm_supportbox_timeout.vfx"] = _func_013A( "vfx/iw8_mp/equipment/vfx_offhand_wm_supportbox_timeout.vfx" );
}

_id_9D24( var_0 )
{
    foreach ( var_2 in level._id_151B )
    {
        if ( isdefined( var_2 ) )
            var_2 _id_9D22( var_0 );
    }
}

_id_9D27( var_0 )
{
    var_0 endon( "death" );
    var_0 thread _id_9D2A();
    var_0 thread _id_9D14();
    var_0 waittill( "missile_stuck", var_1 );
    var_0 _id_9D13( var_1 );

    if ( 1 )
        thread scripts\mp\_weapons::_id_ACD8( var_0 );

    var_0._id_8A74 = 1;
    var_0._id_EB31 = level._id_EB2B._id_E76D["super_ammo_drop"]._id_7C8C;
    scripts\mp\_weapons::_id_AACF( var_0, "equip_medkitBox", ::_id_9D08 );
    level._id_151B[var_0 _meth_8130()] = var_0;
    var_0 _id_078D::_id_D15E( ::_id_9D09 );

    if ( !istrue( var_0._id_9926 ) )
        var_0 _id_9D16();

    var_0._id_99E6 = undefined;
    var_0 setscriptablepartstate( "visibility", "show", 0 );
    wait 0.0;

    if ( !scripts\cp_mp\utility\game_utility::_id_89EC() )
        var_0 _id_9D05();

    wait 0.75;
    var_0 setscriptablepartstate( "effects", "plant", 0 );
    var_0 setscriptablepartstate( "anims", "open", 0 );
    var_0 thread _id_9D19();
    wait(_id_9D0D());
    var_0 setscriptablepartstate( "beacon", "active", 0 );
    var_0 setscriptablepartstate( "anims", "openIdle", 0 );
}

_id_9D14( var_0 )
{
    self endon( "death" );
    self endon( "missile_stuck" );
    var_1 = getdvarfloat( "#x350b057009cb883fe", 0 );
    self setscriptablepartstate( "visibility", "hide", 0 );
    wait(var_1);
    self._id_9926 = 1;
    _id_9D16();
    self setscriptablepartstate( "visibility", "show", 0 );
}

_id_9D21()
{
    if ( 0 )
    {
        foreach ( var_1 in self._id_B1CF )
        {
            if ( var_1._id_5562 == "equip_medkitBox" )
            {
                var_1 thread _id_9D08();
                scripts\mp\_weapons::_id_C498( var_1 );
            }
        }
    }
}

_id_9D0A( var_0, var_1 )
{
    if ( isdefined( var_0 ) || isdefined( self.owner ) )
    {
        self _meth_85AD();

        if ( isdefined( var_0 ) )
            self _meth_8312( var_0 );
        else
            self _meth_8312( self.owner );
    }

    self setscriptablepartstate( "beacon", "neutral", 0 );
    self setscriptablepartstate( "hacked", "neutral", 0 );
    thread _id_9D07( 0.1, var_1 );
}

_id_9D08( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = !istrue( self._id_B1C9 );

    var_1 = undefined;
    var_2 = 0;

    if ( !var_0 )
    {
        var_1 = _id_9D0C();
        var_2 = var_1 + 1;
    }

    thread _id_9D07( var_2 );

    if ( isdefined( self ) )
    {
        var_3 = self.origin;
        var_4 = anglestoforward( self.angles );
        var_5 = _func_0010( self.angles );
        self setscriptablepartstate( "beacon", "neutral", 0 );
        self setscriptablepartstate( "hacked", "neutral", 0 );

        if ( !var_0 )
        {
            self setscriptablepartstate( "anims", "close", 0 );
            wait(var_1);
            self setscriptablepartstate( "anims", "closedIdle", 0 );
            wait 1;
        }

        _func_019A( scripts\engine\_utility::_id_6A5F( "vfx/iw8_mp/equipment/vfx_offhand_wm_supportbox_timeout.vfx" ), var_3, var_4, var_5 );
    }
}

_id_9D07( var_0, var_1 )
{
    self notify( "death" );
    self._id_87FB = 1;
    self _meth_82F0( 0 );

    if ( isdefined( self.owner ) )
        self.owner scripts\mp\_weapons::_id_C498( self );

    _id_9D1F();
    _id_9D17();
    self._id_B7BC = undefined;
    self.owner scripts\cp_mp\challenges::_id_AAE7( "super_ammo_drop", self._id_FE46 );
    scripts\mp\_analyticslog::_id_9768( self.owner, self._id_EB31, self._id_FE46, istrue( var_1 ) );
    wait(var_0);
    self delete();
}

_id_9D18()
{
    _id_000D::_id_8398( "equip_medkitBox" );
    self._id_B7E9 = [];
    self._id_FE46 = 0;
    self makeusable();
    self setusepriority( -1 );
    self _meth_85A5( 1 );
    self _meth_8305( "HINT_NOICON" );
    self sethintstring( &"EQUIPMENT_HINTS/SUPPORT_BOX_USE" );
    self _meth_84CE( 128 );
    self _meth_84CF( "duration_short" );
    self _meth_857F( 0 );
    self _meth_84D6( "tag_use" );
    thread _id_9D29();
}

_id_9D17()
{
    self notify( "medkitBox_makeUnusable" );
    _id_000D::_id_839F();
    self makeunusable();
    self._id_B7E9 = undefined;
}

_id_9D19()
{
    self endon( "death" );
    self endon( "medkitBox_makeUnusable" );
    self._id_B7BC = [];
    var_0 = 0.1;
    var_1 = var_0 * 10;

    for (;;)
    {
        var_2 = scripts\mp\utility\_teams::getteamdata( self.owner.team, "players" );

        foreach ( var_4 in var_2 )
        {
            if ( ( !scripts\engine\_utility::_id_1BA0( self._id_B7BC, var_4 ) || var_4 == self.owner ) && distancesquared( self.origin, var_4.origin ) < 16384 )
            {
                self._id_B7BC = scripts\engine\_utility::_id_1B8B( self._id_B7BC, var_4 );

                if ( var_4 == self.owner )
                    var_4._id_0219 = int( _func_0149( var_4._id_029D, var_4._id_0219 + var_1 ) );

                var_4 scripts\mp\utility\_perk::giveperk( "specialty_regen_delay_reduced" );
                var_4 setclientomnvar( "ui_health_regen_hud", 1 );
                continue;
            }

            if ( scripts\engine\_utility::_id_1BA0( self._id_B7BC, var_4 ) && distancesquared( self.origin, var_4.origin ) > 16384 )
            {
                var_4 scripts\mp\utility\_perk::_id_C4FD( "specialty_regen_delay_reduced" );
                self._id_B7BC = scripts\engine\_utility::_id_1BBE( self._id_B7BC, var_4 );
                var_4 setclientomnvar( "ui_health_regen_hud", 0 );
            }
        }

        wait 0.1;
    }
}

_id_9D29()
{
    self endon( "death" );
    self endon( "medkitBox_makeUnusable" );
    var_0 = gettime();

    for (;;)
    {
        _id_9D25();

        if ( gettime() >= var_0 )
        {
            _id_9D26();
            var_0 = gettime() + 150;
        }

        waitframe;
    }
}

_id_9D26()
{
    var_0 = scripts\common\utility::_id_B7C7( self.origin, 300 );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2 ) )
        {
            if ( !_id_9D1D( var_2 ) )
            {
                self disableplayeruse( var_2 );
                continue;
            }

            self enableplayeruse( var_2 );
        }
    }
}

_id_9D25()
{
    foreach ( var_1 in self._id_B7E9 )
    {
        if ( isdefined( var_1 ) )
        {
            var_2 = var_1 _meth_8130();

            if ( !scripts\mp\utility\_player::_id_89ED( var_1 ) && isdefined( self._id_B7E9[var_2] ) )
            {
                self._id_B7E9[var_2] = undefined;
                _id_9D22( var_1 );
            }
        }
    }
}

_id_9D1D( var_0 )
{
    if ( !scripts\mp\utility\_player::_id_89ED( var_0 ) )
        return 0;

    if ( !var_0 scripts\common\utility::_id_858A() )
        return 0;

    if ( isdefined( self._id_B7E9[var_0 _meth_8130()] ) )
        return 0;

    if ( scripts\cp_mp\utility\player_utility::_id_B78C( var_0, self.owner ) )
        return 0;

    return 1;
}

_id_9D1B( var_0 )
{
    var_1 = var_0 _meth_8196();

    foreach ( var_3 in var_1 )
    {
        if ( scripts\mp\utility\_weapon::_id_88F9( var_3 ) || scripts\mp\utility\_weapon::_id_8A7D( var_3 ) || scripts\mp\utility\_weapon::_id_88F6( var_3 ) || scripts\mp\utility\_weapon::_id_8876( var_3 ) )
            continue;

        var_4 = scripts\mp\utility\_weapon::_id_6E76( var_3 );
        var_5 = undefined;

        if ( scripts\mp\utility\_weapon::_id_8A38( var_3 ) )
            var_5 = 1;
        else if ( var_4 == "weapon_sniper" )
            var_5 = 1.5;
        else
            var_5 = 3;

        var_6 = scripts\mp\_weapons::_id_68BB( var_3 ) * var_5;

        if ( var_3._id_0245 && scripts\mp\utility\_weapon::_id_1DA5( var_3._id_04B7 ) == "ubshtgn" )
        {
            var_7 = var_0 _meth_818E( var_3 );
            var_8 = int( var_7 + var_6 );
            var_0 setweaponammoclip( var_3, var_8 );
            continue;
        }

        var_9 = var_0 _meth_818F( var_3 );
        var_8 = int( var_9 + var_6 );
        var_0 _meth_83B6( var_3, var_8 );
    }

    var_11 = var_0 scripts\mp\_equipment::_id_69A4( "primary" );

    if ( isdefined( var_11 ) )
        var_0 scripts\mp\_equipment::_id_7DED( var_11 );

    var_12 = var_0 scripts\mp\_equipment::_id_69A4( "secondary" );

    if ( isdefined( var_12 ) )
        var_0 scripts\mp\_equipment::_id_7DED( var_12 );

    var_0 scripts\mp\_damagefeedback::_id_7B6B( "ammobox" );
    _id_9D1E( var_0 );
    thread _id_9D1C();
    return 1;
}

_id_9D1E( var_0 )
{
    if ( isdefined( var_0 ) )
        var_0 _meth_8275( "iw8_support_box_use" );
}

_id_9D1C()
{
    self endon( "death" );

    if ( istrue( self._id_ABCC ) )
        return;

    self setscriptablepartstate( "anims", "openUse", 0 );
    self._id_ABCC = 1;
    wait(_id_9D0E());
    self setscriptablepartstate( "anims", "openIdle", 0 );
    self._id_ABCC = undefined;
}

_id_9D16()
{
    thread scripts\mp\_damage::_id_A0FF( 100, "hitequip", ::_id_9D12, ::_id_9D11 );
}

_id_9D11( var_0 )
{
    if ( var_0._id_9CD6 == "MOD_IMPACT" )
        return 0;

    var_1 = !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0._id_0073 );
    var_2 = undefined;

    if ( _func_010E( var_0._id_9CD6 ) )
        var_2 = _id_9D0B( var_0, var_1 );
    else if ( scripts\engine\_utility::_id_8794( var_0._id_9CD6 ) )
        var_2 = _id_9D06( var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        var_3 = 5;

        if ( var_1 )
            var_3 = 5;

        return int( _func_0037( _func_0149( 1, var_2 / 5 ) * self._id_029D ) );
    }

    return var_0._id_0145;
}

_id_9D12( var_0 )
{
    _id_9D0F( var_0._id_0073 );
    thread _id_9D0A( var_0._id_0073, 1 );
}

_id_9D06( var_0, var_1 )
{
    var_2 = scripts\engine\_utility::_id_F082( scripts\mp\utility\_damage::_id_8866( var_0._id_A91E, var_0._id_9CD6 ) && var_1, 2, 0 );

    if ( var_0._id_0145 > 150 )
        return var_2 + 10;

    if ( var_0._id_0145 >= 80 )
        return var_2 + 5;
    else if ( var_0._id_0145 >= 30 )
        return var_2 + 2;
    else
        return var_2 + 1;
}

_id_9D0B( var_0, var_1 )
{
    if ( var_0._id_0145 > 200 )
        return 20;

    if ( var_0._id_0145 > 70 )
        return 10;
    else if ( var_0._id_0145 > 30 )
        return 7;
    else
        return 2;
}

_id_9D20()
{
    if ( isdefined( self._id_ACE5 ) )
        scripts\mp\utility\_outline::_id_ACCA( self._id_ACE5, self );
}

_id_9D05()
{
    self._id_75EC = _id_078F::_id_D59B( [], "hud_icon_equipment_support_box", 20, 1, 1000, 100, undefined, 1 );
    self._id_75F0 = _id_078F::_id_D594( 0, 20, undefined, undefined, undefined, undefined, 1 );
    _id_9D23();
}

_id_9D1F()
{
    if ( isdefined( self._id_75EC ) )
    {
        _id_078F::_id_D593( self._id_75EC );
        self._id_75EC = undefined;
    }

    if ( isdefined( self._id_75F0 ) )
    {
        _id_078F::_id_D593( self._id_75F0 );
        self._id_75F0 = undefined;
    }
}

_id_9D0F( var_0 )
{
    if ( !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0 ) )
    {
        var_0 notify( "destroyed_equipment" );
        var_0 thread scripts\mp\utility\_points::_id_7003( "destroyed_equipment" );
        var_0 scripts\mp\_battlechatter_mp::_id_555B( self );
    }
}

_id_9D10( var_0 )
{
    if ( isdefined( self.owner ) && !scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0 ) )
    {
        if ( self.owner != var_0 )
            self.owner thread scripts\mp\utility\_points::_id_7003( "munitions_box_teammate_used" );

        self.owner scripts\mp\utility\_stats::incpersstat( "munitionsBoxUsed", 1 );
        self.owner scripts\mp\_supers::_id_3AC1( "super_ammo_drop" );
        self._id_FE46++;
    }
}

_id_9D1A( var_0 )
{
    _id_9D08( 1 );
}

_id_9D13( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_950E = var_0;
    var_1._id_43F7 = ::_id_9D1A;
    var_1._id_5338 = "death";
    thread scripts\mp\_movers::_id_7403( var_1 );
}

_id_9D2A()
{
    self endon( "death" );
    _id_9D2B();

    if ( isdefined( self ) && !istrue( self._id_87FB ) )
        thread _id_9D08();
}

_id_9D2B()
{
    self.owner endon( "disconnect" );
    self.owner endon( "joined_team" );
    self.owner endon( "joined_spectators" );
    level endon( "game_ended" );
    scripts\mp\_hostmigration::_id_1084F( 20 );
}

_id_9D09( var_0 )
{
    var_1 = var_0._id_0073;
    _id_9D0F( var_1 );
    thread _id_9D08();
}

_id_9D23()
{
    foreach ( var_1 in level.players )
    {
        if ( !isdefined( var_1 ) )
            return;

        _id_9D22( var_1 );
    }
}

_id_9D22( var_0 )
{
    if ( !isdefined( self ) )
        return;

    if ( !isdefined( self.owner ) )
        return;

    if ( !isdefined( var_0 ) )
        return;

    var_1 = self._id_75EC;

    if ( !isdefined( var_1 ) )
        return;

    var_2 = self._id_75F0;

    if ( !isdefined( var_2 ) )
        return;

    var_3 = scripts\mp\utility\_player::_id_886C( self.owner.team, var_0 );
    var_4 = isdefined( self._id_B7E9 ) && isdefined( self._id_B7E9[var_0 _meth_8130()] );

    if ( var_3 && !var_4 )
    {
        _id_078F::_id_D590( var_1, var_0 );
        _id_078F::_id_D599( var_2, var_0 );
    }
    else if ( var_3 )
    {
        _id_078F::_id_D599( var_1, var_0 );
        _id_078F::_id_D590( var_2, var_0 );
    }
    else
    {
        _id_078F::_id_D599( var_1, var_0 );
        _id_078F::_id_D599( var_2, var_0 );
    }
}
#using_animtree("scriptables");

_id_9D0D()
{
    return _func_0079( %wm_supportbox_ground_open );
}

_id_9D0E()
{
    return _func_0079( %wm_supportbox_ground_idle_open_use );
}

_id_9D0C()
{
    return _func_0079( %wm_supportbox_ground_close );
}

_id_9D28( var_0, var_1 )
{
    if ( istrue( var_1._id_88DF ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "KILLSTREAKS/JUGG_CANNOT_BE_USED" );

        return;
    }

    if ( var_0 _id_9D1D( var_1 ) )
    {
        if ( isdefined( level._id_ABB4 ) )
            var_2 = var_0 [[ level._id_ABB4 ]]( var_1 );
        else
            var_2 = var_0 _id_9D1B( var_1 );

        if ( var_2 )
        {
            var_0._id_B7E9[var_1 _meth_8130()] = var_1;
            var_0 _id_9D22( var_1 );
            var_0 _id_9D10( var_1 );
        }
    }
}
