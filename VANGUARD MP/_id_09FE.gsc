
_id_16F6()
{
    level._id_147F = [];
    _id_000D::_id_8397( ::_id_170B, "equip_ammo_box" );
    _id_0A97::_id_C28A( ::_id_1708 );
    level._id_0BCC["weapon_box_impact"] = _func_013A( "vfx/iw8_mp/killstreak/vfx_carepkg_landing_dust.vfx" );
    level._id_0BCC["vfx/iw8_mp/perk/vfx_weapon_drop_destr.vfx"] = _func_013A( "vfx/iw8_mp/perk/vfx_weapon_drop_destr.vfx" );
    level._id_1712 = spawnstruct();
    level._id_1712._id_10DC9 = [];
    level._id_1712._id_BD34 = [];
    var_0 = scripts\cp_mp\utility\game_utility::_id_8940();
    _id_16DC( "weapon_assault", var_0 );
    _id_16DC( "weapon_assault", var_0 );
    _id_16DC( "weapon_smg", var_0 );
    _id_16DC( "weapon_smg", var_0 );
    _id_16DC( "weapon_lmg", var_0 );
    _id_16DC( "weapon_lmg", var_0 );
    _id_16DC( "weapon_sniper", var_0 );
    _id_16DC( "weapon_shotgun", var_0 );
    _id_16DC( "weapon_pistol", var_0 );
    var_1 = 0;

    foreach ( var_3 in level._id_1712._id_BD34 )
        var_1 += var_3;

    level._id_1712._id_F37E = var_1;
}

_id_16DC( var_0, var_1 )
{
    var_2 = scripts\mp\utility\_weapon::_id_6CD5( var_0 );
    var_3 = scripts\mp\_class::_id_2D11( var_2, undefined, undefined, undefined, undefined, undefined, undefined, undefined, var_1 );
    var_4 = randomintrange( 2, 8 );

    for ( var_5 = 0; var_5 < var_4; var_5++ )
    {
        var_6 = scripts\mp\_weapons::_id_6CBF( var_3 );

        if ( !isdefined( var_6 ) )
            break;

        var_7 = scripts\mp\_weapons::_id_108E( var_3, var_6 );

        if ( isdefined( var_7 ) )
            var_3 = var_7;
    }

    if ( isdefined( var_3 ) )
        _id_16DA( var_3, 10 );
}

_id_1708( var_0 )
{
    foreach ( var_2 in level._id_147F )
    {
        if ( isdefined( var_2 ) )
            var_2 _id_0A17::_id_EB87( var_0 );
    }
}

_id_16DA( var_0, var_1 )
{
    var_2 = level._id_1712._id_10DC9.size;
    var_3 = _func_0351( var_0 );
    var_4 = "";
    var_5 = strtok( var_3, "+" );
    var_4 = var_5[0];

    for ( var_6 = 1; var_6 < var_5.size; var_6++ )
    {
        var_7 = var_5[var_6];
        var_8 = strtok( var_7, "|" );
        var_4 += ( "+" + var_8[0] );
    }

    var_9 = _func_037C( var_4 );
    level._id_1712._id_10DC9[var_2] = var_9;
    level._id_1712._id_BD34[var_2] = var_1;
}

_id_1704( var_0 )
{
    var_0 thread _id_170D();
    self setscriptablepartstate( "visibility", "show", 0 );

    if ( 1 )
        thread scripts\mp\_weapons::_id_ACD8( var_0 );

    var_0._id_8A74 = 1;
    scripts\mp\_weapons::_id_AACF( var_0, "equip_ammo_box", ::_id_16E5 );
    level._id_147F[var_0 _meth_8130()] = var_0;
    var_0 _id_078D::_id_D15E( ::_id_16E6 );
    var_0 _id_16F9();

    if ( !scripts\cp_mp\utility\game_utility::_id_89EC() )
        var_0 _id_16DB();

    var_0 thread _id_1701();
    var_0 thread _id_16FB();
}

_id_16E5()
{
    thread _id_16E4( 0, 0 );
}

_id_16E4( var_0, var_1 )
{
    self notify( "death" );
    self._id_87FB = 1;
    self _meth_82F0( 0 );

    if ( isdefined( self.owner ) )
        self.owner scripts\mp\_weapons::_id_C498( self );

    _id_1702();
    _id_16FA();
    self.owner scripts\cp_mp\challenges::_id_AAE7( "super_weapon_drop", self._id_FE46 );
    scripts\mp\_analyticslog::_id_9768( self.owner, self._id_EB31, self._id_FE46, istrue( var_1 ) );
    self setscriptablepartstate( "effects", "destroy", 0 );
    var_2 = scripts\engine\_utility::_id_6A5F( "vfx/iw8_mp/perk/vfx_weapon_drop_destr.vfx" );
    var_3 = self.origin;
    var_4 = anglestoforward( self.angles );
    var_5 = _func_0010( self.angles );
    _func_019A( var_2, var_3, var_4, var_5 );
    wait(var_0);
    self delete();
}

_id_1701()
{
    var_0 = 60;
    var_1 = 256;
    var_2 = spawn( "trigger_radius", self.origin, 0, var_1, var_0 );
    _id_16F7( var_2 );
    var_2 delete();
}

_id_16F7( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !isplayer( var_1 ) )
            continue;

        if ( isdefined( self._id_B7E9[var_1 _meth_8130()] ) )
            continue;

        var_2 = _id_16EE( var_1 );
        var_3 = [ var_2 ];
        _id_16E1( var_1 );
        var_4 = _id_16EC( var_1 );

        if ( isdefined( var_4 ) )
            var_3[var_3.size] = var_4;

        var_1 _meth_8518( var_3, 1 );
    }
}

_id_16FB()
{
    _id_000D::_id_8398( "equip_ammo_box" );
    self._id_FE46 = 0;
    self._id_B7E9 = [];
    _id_0AA7::_id_9A0F( self.team );
    self _meth_85A5( 1 );
    self _meth_8305( "HINT_NOICON" );
    self sethintstring( &"EQUIPMENT_HINTS/AMMO_BOX_USE" );
    self _meth_84CE( 128 );
    self _meth_84CF( "duration_none" );
    self _meth_84D6( "tag_hint" );
    thread _id_170C();
}

_id_16FA()
{
    self notify( "supportBox_makeUnusable" );
    _id_000D::_id_839F();
    self makeunusable();
    self._id_B7E9 = undefined;
}

_id_170C()
{
    self endon( "death" );
    self endon( "supportBox_makeUnusable" );
    var_0 = gettime();

    for (;;)
    {
        _id_1709();

        if ( gettime() >= var_0 )
        {
            _id_170A();
            var_0 = gettime() + 150;
        }

        waitframe;
    }
}

_id_170A()
{
    var_0 = scripts\common\utility::_id_B7C7( self.origin, 300 );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2 ) )
        {
            if ( !_id_1700( var_2 ) )
            {
                self disableplayeruse( var_2 );
                continue;
            }

            self enableplayeruse( var_2 );
        }
    }
}

_id_1709()
{
    foreach ( var_1 in self._id_B7E9 )
    {
        if ( isdefined( var_1 ) )
        {
            var_2 = var_1 _meth_8130();

            if ( !scripts\mp\utility\_player::_id_89ED( var_1 ) && isdefined( self._id_B7E9[var_2] ) )
            {
                self._id_B7E9[var_2] = undefined;
                _id_0A17::_id_EB87( var_1 );
            }
        }
    }
}

_id_1700( var_0 )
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

_id_16FE( var_0 )
{
    var_1 = var_0 _meth_8126();

    if ( isdefined( var_0._id_9F06 ) )
    {
        var_1 = var_0._id_9F06;
        var_0 _id_09B8::_id_5036( "used_ammo_box", var_0._id_9F2C );
    }

    var_2 = _id_16EE( var_0 );
    _id_16E3( var_0 );

    if ( var_2.basename != "s4_gw_flima35_mp" && var_0._id_90CB.basename != "iw8_cyberemp_mp" )
    {
        var_3 = var_0._id_034D.size;

        if ( !var_0 _meth_81A4( "iw8_fists_mp" ) || var_3 > 1 )
            var_0 _id_09C3::_id_0D93( var_1 );
    }

    var_0 _id_09C3::_id_0C14( var_2 );
    var_0 _id_09C3::_id_0D90( var_2 );

    if ( var_0._id_90CB.basename == "iw8_cyberemp_mp" )
    {
        var_4 = var_0._id_8FC2;
        var_0 _id_09C3::_id_0D93( var_4 );
    }

    if ( var_2.basename == "s4_gw_flima35_mp" )
    {
        var_0 _id_0A50::_id_8C85( var_2, var_1 );
        level thread scripts\mp\_battlechatter_mp::_id_F759( var_0, "flavor_awesome" );
    }

    var_0 _meth_8275( "iw8_support_box_use" );
    return 1;
}

_id_16ED( var_0 )
{
    if ( !isdefined( var_0._id_2C9A ) )
    {
        var_1 = spawnstruct();
        var_1._id_2C99 = undefined;
        var_1._id_8F03 = undefined;
        var_1._id_1D8D = undefined;
        var_1._id_1DB8 = undefined;
        var_1._id_1DB4 = undefined;
        var_0._id_2C9A = var_1;
    }

    return var_0._id_2C9A;
}

_id_16EE( var_0 )
{
    var_1 = _id_16ED( var_0 );

    if ( !isdefined( var_1._id_2C99 ) )
    {
        var_2 = 10;
        var_3 = 0;
        var_4 = undefined;

        for ( var_5 = var_0 _id_09C3::_id_69A9(); var_3 < var_2; var_3++ )
        {
            var_4 = _id_16EF();

            if ( _id_16F8( var_4, var_1._id_8F03, var_5 ) )
                break;
        }

        var_1._id_2C99 = var_4;
    }

    return var_1._id_2C99;
}

_id_16EA( var_0 )
{
    var_1 = _id_16ED( var_0 );

    if ( !isdefined( var_1._id_1D8D ) )
    {
        var_2 = var_0 _meth_8125();

        if ( !isdefined( var_2 ) )
            return undefined;

        if ( !_id_16E0( var_2 ) )
            return undefined;

        if ( !_id_16DF( var_2 ) )
            return undefined;

        var_3 = scripts\mp\_weapons::_id_6CBF( var_2 );

        if ( !isdefined( var_3 ) )
            return undefined;

        var_1._id_1D8D = var_3;
    }

    return var_1._id_1D8D;
}

_id_16EC( var_0 )
{
    _id_16DD( var_0 );
    var_1 = _id_16ED( var_0 );
    return var_1._id_1DB8;
}

_id_16EB( var_0 )
{
    _id_16DD( var_0 );
    var_1 = _id_16ED( var_0 );
    return var_1._id_1DB4;
}

_id_16DD( var_0 )
{
    var_1 = _id_16ED( var_0 );

    if ( !isdefined( var_1._id_1DB8 ) )
    {
        var_2 = _id_16EA( var_0 );

        if ( !isdefined( var_2 ) )
            return;

        var_3 = var_0 _meth_8125();
        var_4 = scripts\mp\_weapons::_id_108E( var_3, var_2 );

        if ( isdefined( var_4 ) )
        {
            var_1._id_1DB4 = var_3;
            var_1._id_1DB8 = var_4;
        }
    }
}

_id_16E3( var_0 )
{
    var_1 = _id_16ED( var_0 );
    var_1._id_8F03 = var_1._id_2C99;
    var_1._id_2C99 = undefined;
}

_id_16E2( var_0 )
{
    var_1 = _id_16ED( var_0 );
    var_1._id_1D8D = undefined;
    var_1._id_1DB8 = undefined;
    var_1._id_1DB4 = undefined;
}

_id_16E1( var_0 )
{
    var_1 = _id_16EB( var_0 );
    var_2 = 0;

    if ( !isdefined( var_1 ) )
        var_2 = 1;
    else
    {
        var_3 = var_0 _meth_8125();

        if ( !isdefined( var_3 ) )
            var_2 = 1;
        else
        {
            var_4 = scripts\mp\utility\_weapon::_id_6E75( var_1 );
            var_5 = scripts\mp\utility\_weapon::_id_6E75( var_3 );
            var_2 = var_4 != var_5;
        }
    }

    if ( var_2 )
        _id_16E2( var_0 );
}

_id_16F8( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) && var_0 == var_1 )
        return 0;

    foreach ( var_4 in var_2 )
    {
        if ( var_4.basename == var_0.basename )
            return 0;
    }

    return 1;
}

_id_16EF()
{
    var_0 = randomint( level._id_1712._id_F37E );
    var_1 = 0;
    var_2 = undefined;

    for ( var_3 = 0; var_3 < level._id_1712._id_10DC9.size; var_3++ )
    {
        var_1 += level._id_1712._id_BD34[var_3];

        if ( var_1 > var_0 )
            return level._id_1712._id_10DC9[var_3];
    }

    return undefined;
}

_id_16FF( var_0 )
{
    var_1 = var_0 _meth_8126();

    if ( !_id_16E0( var_1 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_0 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "MP/WEAPON_DROP_INCOMPAT" );

        return 0;
    }

    if ( !_id_16DF( var_1 ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_0 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "MP/WEAPON_DROP_TOO_MANY_ATTACHMENTS" );

        return 0;
    }

    var_2 = var_0 _id_16F1( var_1 );

    if ( !var_2 )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_0 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "MP/WEAPON_DROP_TOO_MANY_ATTACHMENTS" );

        return 0;
    }

    return 1;
}

_id_16E0( var_0 )
{
    if ( !scripts\mp\utility\_weapon::_id_8799( var_0 ) || scripts\mp\utility\_weapon::_id_8A38( var_0 ) || scripts\mp\utility\_weapon::_id_88F9( var_0 ) || _id_080B::_id_8A09( var_0.basename ) || var_0.basename == "s4_gw_flima35_mp" )
        return 0;

    return 1;
}

_id_16DF( var_0 )
{
    var_1 = _func_00EA( var_0 );
    var_2 = scripts\mp\utility\_weapon::_id_68DE( var_1 );
    var_3 = 0;

    foreach ( var_5 in var_2 )
    {
        if ( !scripts\mp\utility\_weapon::_id_1D9B( var_0, var_5 ) )
            continue;

        var_3++;
    }

    return var_3 < 8;
}

_id_16F1( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = _id_16EA( self );
    var_2 = _id_16EC( self );

    if ( isdefined( var_2 ) )
    {
        _id_16E2( self );
        var_3 = undefined;
        var_4 = undefined;

        if ( var_0._id_0245 )
        {
            var_3 = var_0;
            var_0 = var_0 _meth_8627();
            var_4 = scripts\mp\_weapons::_id_DC12( var_0 );
        }
        else
        {
            var_3 = var_0 _meth_8626();
            var_4 = 0;
        }

        var_5 = var_2 _meth_8626();
        var_6 = self _meth_818F( var_0 );
        var_7 = self _meth_818E( var_0, "left" );
        var_8 = self _meth_818E( var_0, "right" );
        var_9 = self _meth_810A( var_3 );
        var_10 = self _meth_818F( var_3 );
        var_11 = self _meth_818E( var_3, "left" );
        var_12 = self _meth_818E( var_3, "right" );
        var_13 = scripts\engine\_utility::_id_F082( var_4, var_5, var_2 );
        _id_09C3::_id_0D93( var_0 );
        _id_09C3::_id_0C14( var_13, -1, 0, 0 );
        _id_09C3::_id_0D90( var_13 );
        scripts\mp\_weapons::_id_5BFC( self, var_13 );
        self _meth_83B6( var_2, var_6 );
        self setweaponammoclip( var_2, var_7, "left" );
        self setweaponammoclip( var_2, var_8, "right" );
        var_14 = self _meth_810A( var_5 );

        if ( var_9 == var_14 )
        {
            self _meth_83B6( var_5, var_10 );
            self setweaponammoclip( var_5, var_11, "left" );
            self setweaponammoclip( var_5, var_12, "right" );
        }

        wait 0.2;
        self _meth_8275( "attachment_pickup" );
        var_15 = scripts\mp\utility\_weapon::_id_1DA9( var_1, var_2 );
        var_16 = _func_00EA( var_2 );
        var_17 = scripts\engine\_utility::_id_1BAB( var_16, var_15 );

        if ( !isdefined( var_17 ) )
        {

        }
        else
        {
            var_18 = var_17 + 1;

            if ( istrue( self._id_10DBF ) )
            {
                self._id_10DBF = undefined;
                var_18 *= -1;
            }
            else
                self._id_10DBF = 1;

            self setclientomnvar( "ui_weapon_pickup", var_18 );
        }

        return 1;
    }

    return 0;
}

_id_16F9()
{
    thread scripts\mp\_damage::_id_A0FF( 300, "hitequip", ::_id_16F4, ::_id_16F3 );
}

_id_16F3( var_0 )
{
    if ( var_0._id_9CD6 == "MOD_IMPACT" )
        return 0;

    var_1 = !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0._id_0073 );
    var_2 = undefined;

    if ( _func_010E( var_0._id_9CD6 ) )
        var_2 = _id_16E8( var_0, var_1 );
    else if ( scripts\engine\_utility::_id_8794( var_0._id_9CD6 ) )
        var_2 = _id_16DE( var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        var_3 = 20;
        return int( _func_0037( _func_0149( 1, var_2 / 20 ) * self._id_029D ) );
    }

    return var_0._id_0145;
}

_id_16F4( var_0 )
{
    _id_16F0( var_0._id_0073 );
    thread _id_16E5();
}

_id_16DE( var_0, var_1 )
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

_id_16E8( var_0, var_1 )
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

_id_1703()
{
    if ( isdefined( self._id_ACE5 ) )
        scripts\mp\utility\_outline::_id_ACCA( self._id_ACE5, self );
}

_id_16DB()
{
    self._id_75EC = _id_078F::_id_D59B( [], "hud_icon_fieldupgrade_weapon_drop", 20, 1, 1000, 100, undefined, 1 );
    self._id_75F0 = _id_078F::_id_D594( 0, 20, undefined, undefined, undefined, undefined, 1 );
    _id_0A17::_id_EB88();
}

_id_1702()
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

_id_16F0( var_0 )
{
    if ( !isdefined( self.owner ) || scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0 ) )
    {
        var_0 notify( "destroyed_equipment" );
        var_0 thread scripts\mp\utility\_points::_id_7003( "destroyed_equipment" );
        var_0 scripts\mp\_battlechatter_mp::_id_555B( self );
    }
}

_id_16F2( var_0 )
{
    if ( isdefined( self.owner ) && !scripts\cp_mp\utility\player_utility::_id_B78C( self.owner, var_0 ) )
    {
        if ( self.owner != var_0 )
            self.owner thread scripts\mp\utility\_points::_id_7003( "weapon_drop_teammate_used" );
    }
}

_id_16FD( var_0 )
{
    _id_16E5();
}

_id_16F5( var_0 )
{
    var_1 = spawnstruct();
    var_1._id_950E = var_0;
    var_1._id_43F7 = ::_id_16FD;
    var_1._id_5338 = "death";
    thread scripts\mp\_movers::_id_7403( var_1 );
}

_id_170D()
{
    self endon( "death" );
    _id_170E();

    if ( isdefined( self ) && !istrue( self._id_87FB ) )
        thread _id_16E5();
}

_id_170E()
{
    self.owner endon( "disconnect" );
    self.owner endon( "joined_team" );
    self.owner endon( "joined_spectators" );
    level endon( "game_ended" );
    scripts\mp\_hostmigration::_id_1084F( 60 );
}

_id_16E6( var_0 )
{
    thread _id_16E5();
}

_id_170B( var_0, var_1 )
{
    thread _id_1706( var_0, var_1 );
}

_id_1706( var_0, var_1 )
{
    level endon( "game_ended" );
    var_1 endon( "death_or_disconnect" );
    var_0 endon( "death" );
    var_2 = gettime();
    var_3 = 1;

    while ( gettime() - var_2 < 500 )
    {
        if ( !var_1 _meth_841E() )
        {
            var_3 = 0;
            break;
        }

        waitframe;
    }

    if ( istrue( var_1._id_88DF ) )
    {
        if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "hud", "showErrorMessage" ) )
            var_1 [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "hud", "showErrorMessage" ) ]]( "KILLSTREAKS/JUGG_CANNOT_BE_USED" );

        return;
    }

    if ( !var_0 _id_1700( var_1 ) )
        return;

    var_4 = undefined;

    if ( var_3 )
        var_4 = var_0 _id_16FE( var_1 );
    else
        var_4 = var_0 _id_16FF( var_1 );

    if ( var_4 )
    {
        if ( isdefined( var_0.owner ) )
        {
            var_0.owner scripts\mp\utility\_stats::incpersstat( "ammoBoxUsed", 1 );
            var_0.owner scripts\mp\_supers::_id_3AC1( "super_weapon_drop" );
        }

        var_0._id_FE46++;
        var_0._id_B7E9[var_1 _meth_8130()] = var_1;
        var_0 _id_0A17::_id_EB87( var_1 );
        var_0 _id_16F2( var_1 );
    }
}
