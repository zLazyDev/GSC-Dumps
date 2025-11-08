
_id_5573()
{
    level._id_1491 = [];
    _id_000D::_id_8397( ::_id_5585, "equip_equipmentResupplyBox" );
    _id_0A97::_id_C28A( ::_id_5581 );
    level._id_0BCC["vfx/iw8_mp/equipment/vfx_offhand_wm_supportbox_timeout.vfx"] = _func_013A( "vfx/iw8_mp/equipment/vfx_offhand_wm_supportbox_timeout.vfx" );
}

_id_5581( var_0 )
{
    foreach ( var_2 in level._id_1491 )
    {
        if ( isdefined( var_2 ) )
            var_2 _id_557F( var_0 );
    }
}

_id_5584( var_0 )
{
    var_0 endon( "death" );
    var_0 thread _id_5587();
    var_0 thread _id_5572();

    if ( !istrue( var_0._id_9926 ) )
        var_0 _id_5574();

    var_0._id_99E6 = undefined;
    var_0 waittill( "missile_stuck", var_1 );
    var_0 _id_5571( var_1 );

    if ( 1 )
        thread scripts\mp\_weapons::_id_ACD8( var_0 );

    var_0._id_8A74 = 1;
    var_0._id_EB31 = level._id_EB2B._id_E76D["super_equipment_resupply_drop"]._id_7C8C;
    scripts\mp\_weapons::_id_AACF( var_0, "equip_equipmentResupplyBox", ::_id_5566 );
    var_0 thread _id_07CD::_id_C33E( ::_id_5568, 1, 1 );
    level._id_1491[var_0 _meth_8130()] = var_0;
    var_0 _id_078D::_id_D15E( ::_id_5567 );
    var_0 setscriptablepartstate( "visibility", "show", 0 );
    wait 0.0;

    if ( !scripts\cp_mp\utility\game_utility::_id_89EC() )
        var_0 _id_5563();

    wait 0.75;
    var_0 setscriptablepartstate( "effects", "plant", 0 );
    var_0 setscriptablepartstate( "anims", "open", 0 );
    var_0 thread _id_5576();
    wait(_id_556B());
    var_0 setscriptablepartstate( "beacon", "active", 0 );
    var_0 setscriptablepartstate( "anims", "openIdle", 0 );
}

_id_5572( var_0 )
{
    self endon( "death" );
    self endon( "missile_stuck" );
    var_1 = getdvarfloat( "#x350b057009cb883fe", 0 );
    self setscriptablepartstate( "visibility", "hide", 0 );
    wait(var_1);
    self._id_9926 = 1;
    _id_5574();
    self setscriptablepartstate( "visibility", "show", 0 );
}

_id_557E()
{
    if ( 0 )
    {
        foreach ( var_1 in self._id_B1CF )
        {
            if ( var_1._id_5562 == "equip_equipmentResupplyBox" )
            {
                var_1 thread _id_5566();
                scripts\mp\_weapons::_id_C498( var_1 );
            }
        }
    }
}

_id_5568( var_0, var_1 )
{
    if ( isdefined( var_0 ) || isdefined( self.owner ) )
    {
        self _meth_85AD();

        if ( isdefined( var_0 ) )
            self _meth_8312( var_0 );
        else
            self _meth_8312( self.owner );
    }

    self setscriptablepartstate( "effects", "explode", 0 );
    self setscriptablepartstate( "beacon", "neutral", 0 );
    self setscriptablepartstate( "hacked", "neutral", 0 );
    thread _id_5565( 0.1, var_1 );
}

_id_5566( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = !istrue( self._id_B1C9 );

    var_1 = undefined;
    var_2 = 0;

    if ( !var_0 )
    {
        var_1 = _id_556A();
        var_2 = var_1 + 1;
    }

    thread _id_5565( var_2 );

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

_id_5565( var_0, var_1 )
{
    self notify( "death" );
    self._id_87FB = 1;
    self _meth_82F0( 0 );

    if ( isdefined( self.owner ) )
        self.owner scripts\mp\_weapons::_id_C498( self );

    _id_557C();
    _id_5575();
    self._id_B7BC = undefined;
    self.owner scripts\cp_mp\challenges::_id_AAE7( "super_ammo_drop", self._id_FE46 );
    scripts\mp\_analyticslog::_id_9768( self.owner, self._id_EB31, self._id_FE46, istrue( var_1 ) );
    wait(var_0);
    self delete();
}

_id_5576()
{
    _id_000D::_id_8398( "equip_equipmentResupplyBox" );
    self._id_B7E9 = [];
    self._id_FE46 = 0;
    self makeusable();
    self setusepriority( -1 );
    self _meth_85A5( 1 );
    self _meth_8305( "HINT_NOICON" );
    self sethintstring( &"EQUIPMENT_HINTS/EQUIPMENT_RESUPPLY_BOX_USE" );
    self _meth_84CE( 128 );
    self _meth_84CF( "duration_short" );
    self _meth_857F( 0 );
    self _meth_84D6( "tag_use" );
    thread _id_5586();
}

_id_5575()
{
    self notify( "equipmentResupplyBox_makeUnusable" );
    _id_000D::_id_839F();
    self makeunusable();
    self._id_B7E9 = undefined;
}

_id_5586()
{
    self endon( "death" );
    self endon( "equipmentResupplyBox_makeUnusable" );
    var_0 = gettime();

    for (;;)
    {
        _id_5582();

        if ( gettime() >= var_0 )
        {
            _id_5583();
            var_0 = gettime() + 150;
        }

        waitframe;
    }
}

_id_5583()
{
    var_0 = scripts\common\utility::_id_B7C7( self.origin, 300 );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2 ) )
        {
            if ( !_id_557A( var_2 ) )
            {
                self disableplayeruse( var_2 );
                continue;
            }

            self enableplayeruse( var_2 );
        }
    }
}

_id_5582()
{
    foreach ( var_1 in self._id_B7E9 )
    {
        if ( isdefined( var_1 ) )
        {
            var_2 = var_1 _meth_8130();

            if ( !scripts\mp\utility\_player::_id_89ED( var_1 ) && isdefined( self._id_B7E9[var_2] ) )
            {
                self._id_B7E9[var_2] = undefined;
                _id_557F( var_1 );
            }
        }
    }
}

_id_557A( var_0 )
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

_id_5578( var_0 )
{
    var_1 = var_0 scripts\mp\_equipment::_id_69A4( "primary" );

    if ( isdefined( var_1 ) )
        var_0 scripts\mp\_equipment::_id_7DED( var_1 );

    var_2 = var_0 scripts\mp\_equipment::_id_69A4( "secondary" );

    if ( isdefined( var_2 ) )
        var_0 scripts\mp\_equipment::_id_7DED( var_2 );

    var_3 = var_0 _meth_8196();

    foreach ( var_5 in var_3 )
    {
        if ( scripts\mp\utility\_weapon::_id_88F9( var_5 ) || scripts\mp\utility\_weapon::_id_8A7D( var_5 ) || scripts\mp\utility\_weapon::_id_88F6( var_5 ) || scripts\mp\utility\_weapon::_id_8876( var_5 ) || scripts\mp\utility\_weapon::_id_8929( var_5 ) )
            continue;

        var_6 = scripts\mp\utility\_weapon::_id_6E76( var_5 );
        var_7 = undefined;

        if ( scripts\mp\utility\_weapon::_id_8A38( var_5 ) )
            var_7 = 1;
        else if ( var_6 == "weapon_sniper" )
            var_7 = 1.5;
        else
            var_7 = 2;

        var_8 = undefined;

        if ( isdefined( var_5._id_00E8 ) && var_5._id_00E8 == "rocketlauncher" || var_6 == "weapon_sniper" )
            var_8 = scripts\mp\_weapons::_id_68BB( var_5 ) * var_7;
        else
            var_8 = max( scripts\mp\_weapons::_id_68BB( var_5 ) * var_7, 90 );

        if ( var_5._id_0245 && scripts\mp\utility\_weapon::_id_1DA5( var_5._id_04B7 ) == "ubshtgn" )
        {
            var_9 = var_0 _meth_818E( var_5 );
            var_10 = int( var_9 + var_8 );
            var_0 setweaponammoclip( var_5, var_10 );
            continue;
        }

        var_11 = var_0 _meth_818F( var_5 );
        var_10 = int( var_11 + var_8 );
        var_0 _meth_83B6( var_5, var_10 );
    }

    var_0 scripts\mp\_damagefeedback::_id_7B6B( "ammobox" );
    _id_557B( var_0 );
    thread _id_5579();
    var_0 thread scripts\cp_mp\challenges::createfieldupgradechallengeevent( "use_resupplyBox" );
    return 1;
}

_id_557B( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8275( "mp_fldupgrds_supply_box_resupply_plr" );
        level thread scripts\mp\_battlechatter_mp::_id_F759( var_0, "supplybox_resupply" );
    }
}

_id_5579()
{
    self endon( "death" );

    if ( istrue( self._id_ABCC ) )
        return;

    self setscriptablepartstate( "anims", "openUse", 0 );
    self._id_ABCC = 1;
    wait(_id_556C());
    self setscriptablepartstate( "anims", "openIdle", 0 );
    self._id_ABCC = undefined;
}

_id_5574()
{
    thread scripts\mp\_damage::_id_A0FF( 100, "hitequip", ::_id_5570, ::_id_556F );
}

_id_556F( var_0 )
{
    if ( var_0._id_9CD6 == "MOD_IMPACT" )
        return 0;

    var_1 = !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0._id_0073 );
    var_2 = undefined;

    if ( _func_010E( var_0._id_9CD6 ) )
        var_2 = _id_5569( var_0, var_1 );
    else if ( scripts\engine\_utility::_id_8794( var_0._id_9CD6 ) )
        var_2 = _id_5564( var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        var_3 = 5;

        if ( var_1 )
            var_3 = 5;

        return int( _func_0037( _func_0149( 1, var_2 / 5 ) * self._id_029D ) );
    }

    return var_0._id_0145;
}

_id_5570( var_0 )
{
    _id_556D( var_0._id_0073 );

    if ( isdefined( self.owner ) && istrue( scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0._id_0073 ) ) )
        self.owner thread scripts\mp\utility\_dialog::_id_9137( "sb_destroyed_s" );

    thread _id_5568( var_0._id_0073, 1 );
    var_1 = scripts\engine\_utility::_id_F082( isdefined( var_0._id_A91E ), var_0._id_A91E, "" );

    if ( var_0._id_0073.team != self.team && isdefined( self._id_014E ) && self._id_014E >= self._id_029D )
        var_0._id_0073 thread scripts\cp_mp\challenges::createfieldupgradechallengeevent( "destroy", var_1 );
}

_id_5564( var_0, var_1 )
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

_id_5569( var_0, var_1 )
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

_id_557D()
{
    if ( isdefined( self._id_ACE5 ) )
        scripts\mp\utility\_outline::_id_ACCA( self._id_ACE5, self );
}

_id_5563()
{
    self._id_75EC = _id_078F::_id_D59B( [], "v_ui_icon_fieldupgrade_fieldupgrade01", 20, 1, 1000, 100, undefined, 1 );
    self._id_75F0 = _id_078F::_id_D594( 0, 20, undefined, undefined, undefined, undefined, 1 );
    _id_5580();
}

_id_557C()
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

_id_556D( var_0 )
{
    if ( !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0 ) )
    {
        var_0 notify( "destroyed_equipment" );
        var_0 thread scripts\mp\utility\_points::_id_7003( "destroyed_equipment" );
        var_0 scripts\mp\_battlechatter_mp::_id_555B( self );
    }
}

_id_556E( var_0 )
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

_id_5577( var_0 )
{
    _id_5566( 1 );
}

_id_5571( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_950E = var_0;
    var_1._id_43F7 = ::_id_5577;
    var_1._id_5338 = "death";
    thread scripts\mp\_movers::_id_7403( var_1 );
}

_id_5587()
{
    self endon( "death" );
    _id_5588();

    if ( isdefined( self ) && !istrue( self._id_87FB ) )
        thread _id_5566();
}

_id_5588()
{
    self.owner endon( "disconnect" );
    self.owner endon( "joined_team" );
    self.owner endon( "joined_spectators" );
    level endon( "game_ended" );
    scripts\mp\_hostmigration::_id_1084F( 60 );
}

_id_5567( var_0 )
{
    var_1 = var_0._id_0073;
    _id_556D( var_1 );
    thread _id_5566();
}

_id_5580()
{
    foreach ( var_1 in level.players )
    {
        if ( !isdefined( var_1 ) )
            return;

        _id_557F( var_1 );
    }
}

_id_557F( var_0 )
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

_id_556B()
{
    return _func_0079( %wm_supportbox_ground_open );
}

_id_556C()
{
    return _func_0079( %wm_supportbox_ground_idle_open_use );
}

_id_556A()
{
    return _func_0079( %wm_supportbox_ground_close );
}

_id_5585( var_0, var_1 )
{
    if ( istrue( var_1._id_88DF ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "KILLSTREAKS/JUGG_CANNOT_BE_USED" );

        return;
    }

    if ( var_0 _id_557A( var_1 ) )
    {
        if ( isdefined( var_0._id_888A ) && isdefined( var_0._id_735F ) )
        {
            var_0 _id_5568( var_0._id_735F, 1 );
            return;
        }

        if ( isdefined( level._id_ABB4 ) )
            var_2 = var_0 [[ level._id_ABB4 ]]( var_1 );
        else
            var_2 = var_0 _id_5578( var_1 );

        if ( var_2 )
        {
            var_0._id_B7E9[var_1 _meth_8130()] = var_1;
            var_0 _id_557F( var_1 );
            var_0 _id_556E( var_1 );
        }
    }
}

_id_5557( var_0 )
{
    self._id_888A = 0;
    _id_5575();
    thread _id_5576();
    _id_5580();
}
