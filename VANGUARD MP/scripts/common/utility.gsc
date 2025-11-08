
issp()
{
    if ( !isdefined( level.issp ) )
    {
        var_0 = getdvar( "#x376847958d67972ef" );
        var_1 = "";

        for ( var_2 = 0; var_2 < _func_0149( var_0.size, 3 ); var_2++ )
            var_1 += var_0[var_2];

        level.issp = var_1 != "mp_" && var_1 != "cp_";
    }

    return level.issp;
}

_id_87D4()
{
    return scripts\engine\_utility::_id_EA58( getdvar( "#x376847958d67972ef" ), "cp_" );
}

_id_99D6( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_1 ) )
        var_1 = [];

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( isdefined( level._id_5D6A ) && isdefined( [[ level._id_5D6A ]]( var_0 ) ) )
        var_4 = [[ level._id_5D6A ]]( var_0 );
    else
        var_4 = [[ level._id_5D69 ]]( var_0, var_1 );

    if ( _func_02DF( self ) && !isdefined( var_3 ) )
        self setmodel( _func_00F2( var_4 ) );

    var_5 = _func_00EB( var_4 );

    foreach ( var_7 in var_5 )
    {
        if ( istrue( var_2 ) )
        {
            var_8 = strtok( var_7, "_" );

            foreach ( var_11, var_10 in var_8 )
            {
                if ( var_11 == 0 )
                {
                    var_7 = var_10;
                    continue;
                }

                if ( var_10 == "wm" )
                {
                    var_7 += "_vm";
                    continue;
                }

                var_7 = var_7 + "_" + var_10;
            }
        }

        if ( istrue( var_3 ) )
        {
            _func_01AC( var_7 );
            continue;
        }

        self _meth_801F( var_7 );
    }

    if ( !istrue( var_3 ) )
    {
        switch ( var_0 )
        {
            case "s4_pi_mike1911":
                self _meth_81A9( "j_b_loader" );
                self _meth_81A9( "j_b_loader_01" );
                self _meth_81A9( "j_b_loader_02" );
                self _meth_81A9( "j_b_loader_03" );
                self _meth_81A9( "j_b_loader_04" );
                self _meth_81A9( "j_b_loader_05" );
                self _meth_81A9( "j_b_loader_06" );
                break;
            case "iw8_sh_romeo870":
                self _meth_81A9( "j_shell" );
                self _meth_81A9( "j_shell_fired" );
                break;
        }

        foreach ( var_7 in var_5 )
        {
            if ( issubstr( var_7, "reflex" ) )
            {
                self _meth_81A9( "tag_sight_on" );
                continue;
            }

            if ( issubstr( var_7, "holo" ) )
            {
                self _meth_81A9( "tag_sight_on" );
                continue;
            }

            if ( issubstr( var_7, "acog" ) )
            {
                self _meth_81A9( "tag_sight_on" );
                continue;
            }

            if ( issubstr( var_7, "snprscope" ) )
                self _meth_81A9( "tag_sight_on" );
        }
    }
}

_id_99D5( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !istrue( var_4 ) )
    {
        var_5 = 0;

        if ( _func_02DF( self ) || isai( self ) )
            var_5 = 1;
    }

    if ( !isdefined( var_1 ) )
        var_1 = [];

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( isdefined( level._id_5D6A ) && isdefined( [[ level._id_5D6A ]]( var_0 ) ) )
        var_6 = [[ level._id_5D6A ]]( var_0 );
    else
        var_6 = [[ level._id_5D69 ]]( var_0, var_1 );

    if ( !istrue( var_4 ) )
    {
        if ( isdefined( var_2 ) )
            self _meth_801F( _func_00F2( var_0 ), var_2 );
        else
            self _meth_801F( _func_00F2( var_0 ) );
    }

    self._id_1D85[0] = var_0;
    var_7 = _func_00EB( var_6 );

    foreach ( var_9 in var_7 )
    {
        if ( istrue( var_3 ) )
        {
            var_10 = strtok( var_9, "_" );

            foreach ( var_13, var_12 in var_10 )
            {
                if ( var_13 == 0 )
                {
                    var_9 = var_12;
                    continue;
                }

                if ( var_12 == "wm" )
                {
                    var_9 += "_vm";
                    continue;
                }

                var_9 = var_9 + "_" + var_12;
            }
        }

        if ( istrue( var_4 ) )
        {
            _func_01AC( var_9 );
            continue;
        }

        self _meth_801F( var_9 );
        self._id_1D85 = scripts\engine\_utility::_id_1B8B( self._id_1D85, var_9 );
    }

    if ( !istrue( var_4 ) )
    {
        switch ( var_0 )
        {
            case "s4_pi_mike1911":
                self _meth_81A9( "j_b_loader" );
                self _meth_81A9( "j_b_loader_01" );
                self _meth_81A9( "j_b_loader_02" );
                self _meth_81A9( "j_b_loader_03" );
                self _meth_81A9( "j_b_loader_04" );
                self _meth_81A9( "j_b_loader_05" );
                self _meth_81A9( "j_b_loader_06" );
                break;
            case "iw8_sh_romeo870":
                self _meth_81A9( "j_shell" );
                self _meth_81A9( "j_shell_fired" );
                break;
        }

        foreach ( var_9 in var_7 )
        {
            if ( issubstr( var_9, "reflex" ) )
            {
                self _meth_81A9( "tag_sight_on" );
                continue;
            }

            if ( issubstr( var_9, "holo" ) )
            {
                self _meth_81A9( "tag_sight_on" );
                continue;
            }

            if ( issubstr( var_9, "acog" ) )
                self _meth_81A9( "tag_sight_on" );
        }
    }
}

_id_99D7( var_0, var_1, var_2 )
{
    var_3 = _id_66D3( var_1, var_2 );
    var_4 = [[ level._id_5D69 ]]( var_0, var_3 );
    return var_4;
}

_id_66D3( var_0, var_1 )
{
    if ( isdefined( var_1 ) && var_1.size > 0 )
    {
        if ( var_0.size < 1 )
            return var_1[randomint( var_1.size )];

        if ( randomint( 4 ) )
            return var_1[randomint( var_1.size )];
    }

    var_2 = [];

    if ( var_0.size < 1 )
        return var_2;

    foreach ( var_5, var_4 in var_0 )
    {
        if ( _func_0113( var_0[var_5][0] ) )
        {
            if ( randomint( 100 ) < var_0[var_5][0] )
                var_2 = scripts\engine\_utility::_id_1B8B( var_2, var_4[randomint( var_4.size - 1 ) + 1] );

            continue;
        }

        return var_2;
    }

    var_6 = undefined;
    var_7 = undefined;

    foreach ( var_5, var_9 in var_2 )
    {
        if ( issubstr( var_9, "grip" ) )
        {
            var_7 = var_5;
            continue;
        }

        if ( issubstr( var_9, "ub_" ) )
            var_6 = var_5;
    }

    if ( isdefined( var_6 ) && isdefined( var_7 ) )
    {
        if ( randomint( 3 ) == 0 )
            var_2 = scripts\engine\_utility::_id_1BC4( var_2, var_6 );
        else
            var_2 = scripts\engine\_utility::_id_1BC4( var_2, var_7 );
    }

    return var_2;
}

_id_685B( var_0, var_1 )
{
    var_2 = [];
    var_3 = _func_007A( var_1 );

    foreach ( var_7, var_5 in var_0 )
    {
        var_6 = scripts\engine\_utility::_id_1BAB( var_3, var_5 );

        if ( isdefined( var_6 ) )
        {
            var_2[var_2.size] = var_1[var_3[var_6]];
            continue;
        }

        var_2[var_2.size] = 0;
    }

    var_8 = 0;

    foreach ( var_10 in var_2 )
        var_8 += var_10;

    if ( var_8 > 100 )
    {

    }

    if ( var_8 < 100 )
    {
        var_12 = 100 - var_8;
        var_13 = 0;

        foreach ( var_10 in var_2 )
        {
            if ( var_10 == 0 )
                var_13 += 1;
        }

        if ( var_13 > 0 )
        {
            var_16 = var_12 / var_13;

            foreach ( var_7, var_10 in var_2 )
            {
                if ( var_10 == 0 )
                    var_2[var_7] = var_16;
            }
        }
    }

    var_18 = randomint( 100 );

    foreach ( var_7, var_10 in var_2 )
    {
        if ( var_7 > 0 )
            var_2[var_7] = var_10 + var_2[var_7 - 1];

        if ( var_18 < var_2[var_7] )
            return var_0[var_7];
    }

    if ( getdvarint( "#x38d847dcafb0389fe" ) )
    {
        if ( var_0.size > 1 )
        {

        }
    }

    return var_0[0];
}

_id_97EE( var_0, var_1 )
{
    var_2 = 1;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    self._id_5509 = var_0;

    if ( isdefined( var_0 ) )
    {
        self._id_9803 = 1;
        self _meth_8345( var_0, var_2 );
    }
    else
    {
        self._id_9803 = 0;
        self _meth_8345();
    }
}

_id_97F1( var_0 )
{
    self._id_97F1 = var_0;

    if ( isdefined( var_0 ) )
        self _meth_8346( var_0 );
    else
        self _meth_8346();
}

_id_3776( var_0 )
{
    if ( !isdefined( self._id_0323 ) )
        return;

    self._id_83D3 = self._id_5509;
    _id_97EE();
    _id_83D1( gettime(), var_0 );
    _id_97EE( self._id_83D3 );
    self._id_83D3 = undefined;
    self notify( "glance_finished" );
}

_id_83D1( var_0, var_1 )
{
    var_2 = 2500;
    var_3 = scripts\engine\_utility::_id_F082( isdefined( self._id_97F7 ), self._id_97F7, 75 );

    while ( var_0 + var_1 > gettime() )
    {
        var_4 = self _meth_84A5( var_3 );
        var_4 += ( 0, 0, 60 );

        if ( distancesquared( self.origin, var_4 ) < var_2 )
            break;

        self _meth_8343( var_4 );
        waitframe;
    }

    self _meth_83EF();
}

_id_700F()
{
    self _meth_83EF();
}

_id_97F0( var_0, var_1 )
{
    self notify( "newLookAt" );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_0 ) )
        self _meth_83EF();
    else
        self _meth_8343( var_0, var_1 );
}

_id_8B04( var_0 )
{
    var_1 = _func_00EA( var_0 );

    if ( !isdefined( var_1 ) )
        return 0;

    foreach ( var_3 in var_1 )
    {
        if ( issubstr( var_3, "epic" ) )
            return 1;
    }

    return 0;
}

_id_87EC( var_0 )
{
    var_1 = self._id_014F;

    if ( !isdefined( var_1 ) )
        return 0;

    if ( _func_0373( var_1 ) )
        return 0;

    if ( var_1.basename != _func_00EC( var_0 ) )
        return 0;

    return 1;
}

_id_9D8A()
{
    var_0 = [ "mars_killstreak", "iw7_jackal_support_designator" ];
    var_1 = self _meth_8126();

    if ( scripts\engine\_utility::_id_1BA0( var_0, var_1.basename ) )
        return 1;

    if ( self _meth_81EC() )
        return 1;

    if ( self _meth_81EB() )
    {
        if ( scripts\engine\_utility::_id_1BA0( var_0, var_1.basename ) )
            return 1;
    }

    return 0;
}

_id_10A0E()
{
    if ( !isdefined( self._id_0149 ) || self._id_0149 != "MOD_MELEE" )
        return 0;

    var_0 = self._id_014F;

    if ( !isdefined( var_0 ) || var_0._id_04B6 != "shield" )
        return 0;

    return 1;
}

_id_10A0D()
{
    if ( isdefined( self._id_0149 ) )
    {
        if ( _func_010E( self._id_0149 ) )
            return 1;

        if ( isdefined( self._id_014F ) && issubstr( self._id_014F.basename, "molotov" ) )
            return 1;

        if ( _id_10A0E() )
            return 1;

        if ( self._id_0149 == "MOD_MELEE" && isdefined( self._id_0073 ) && isdefined( self._id_0073._id_04B9 ) && self._id_0073._id_04B9 == "c8" )
            return 1;
    }

    if ( gettime() - anim._id_8FA6 <= 50 )
    {
        var_0 = anim._id_8FA5 * anim._id_8FA5 * 1.2 * 1.2;

        if ( distancesquared( self.origin, anim._id_8FA3 ) < var_0 )
        {
            var_1 = var_0 * 0.5 * 0.5;
            self._id_9CC6 = distancesquared( self.origin, anim._id_8FA4 ) < var_1;
            return 1;
        }
    }

    return 0;
}

_id_69C4( var_0 )
{
    if ( !isdefined( var_0 ) )
        return "unknown";

    var_0 = tolower( var_0 );

    switch ( var_0 )
    {
        case "mod_melee":
        case "mod_crush":
        case "melee":
            return "melee";
        case "mod_pistol_bullet":
        case "mod_rifle_bullet":
        case "bullet":
            return "bullet";
        case "mod_grenade":
        case "mod_grenade_splash":
        case "mod_projectile":
        case "mod_projectile_splash":
        case "mod_explosive":
        case "splash":
            return "splash";
        case "mod_impact":
            return "impact";
        case "mod_execution":
            return "unknown";
        case "unknown":
            return "unknown";
        default:
            return "unknown";
    }
}

_id_89CF( var_0 )
{
    if ( isdefined( var_0._id_75A5 ) && var_0._id_75A5 )
    {
        var_1 = self.origin - var_0.origin;
        var_2 = vectornormalize( ( var_1[0], var_1[1], 0 ) );
        var_3 = anglestoforward( var_0.angles );
        var_4 = _func_025B( var_3, var_1 );

        if ( var_0._id_75A6 )
        {
            if ( var_4 > 0.766 )
                return 1;
        }
        else if ( var_4 < -0.766 )
            return 1;
    }

    return 0;
}

_id_89CE( var_0 )
{
    var_1 = 0;
    var_2 = self _meth_8126();
    var_3 = self _meth_8005();
    var_4 = 0;
    var_5 = 0;
    var_6 = 0;
    var_7 = anglestoforward( self.angles );
    var_8 = vectornormalize( var_0.origin - self.origin );
    var_9 = _func_025B( var_8, var_7 );

    if ( var_9 > 0.5 )
        var_4 = 1;

    if ( var_2.basename == "iw6_axe_mp" || var_2.basename == "iw7_axe_zm" )
    {
        var_6 = self _meth_8127();
        var_5 = 1;
    }

    if ( var_5 && var_3 && var_4 && var_6 > 0 )
    {
        self setweaponammoclip( var_2, var_6 - 1 );
        self _meth_827B( "crate_impact" );
        earthquake( 0.75, 0.5, self.origin, 100 );
        var_1 = 1;
    }

    return var_1;
}

_id_873E( var_0 )
{
    switch ( var_0 )
    {
        case "airdrop_marker_mp":
        case "airdrop_marker_assault_mp":
        case "airdrop_marker_support_mp":
        case "airdrop_mega_marker_mp":
        case "airdrop_sentry_marker_mp":
        case "airdrop_tank_marker_mp":
            return 1;
        default:
            return 0;
    }
}

_id_87FC( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    switch ( var_0 )
    {
        case "destructible":
        case "destructible_car":
        case "destructible_toy":
        case "barrel_mp":
            return 1;
    }

    return 0;
}

isentitylessdestructibleclass( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( issubstr( var_0, "scriptable_s4_" ) && issubstr( var_0, "_destp" ) )
        return 1;

    return 0;
}

_id_522D()
{
    thread _id_522E();
}

_id_522E()
{
    self endon( "death" );

    for (;;)
    {
        self._id_EF73 = 1;
        wait 0.05;
    }
}

_id_4A5B()
{
    self._id_EF73 = undefined;
}

_id_D562( var_0 )
{
    self._id_5C99 = var_0;
}

_id_6946( var_0 )
{
    switch ( var_0 )
    {
        case "index":
            return 0;
        case "camoasset":
            return 1;
        case "bot_valid":
            return 2;
        case "category":
            return 3;
        default:
            return undefined;
    }
}

_id_69DE()
{
    if ( level._id_60E6 < 1 )
        return "easy";

    if ( level._id_60E6 < 2 )
        return "medium";

    if ( level._id_60E6 < 3 )
        return "hard";

    return "fu";
}

_id_38ED()
{
    self _meth_86E9();
}

_id_5C9F()
{
    self._id_5CA2 = undefined;
}

_id_51E8( var_0 )
{
    if ( self._id_04B6 == "dog" )
        return;

    if ( !isdefined( var_0 ) )
        self._id_3E36 = 1;

    self._id_04A8 = 0.2;
    _id_47A7( "cqb" );
}

_id_49EF()
{
    if ( self._id_04B6 == "dog" )
        return;

    self._id_3E36 = undefined;
    self._id_04A8 = 0.3;

    if ( isdefined( self._id_3E32 ) )
    {
        self._id_3E32 = undefined;
        self _meth_8865( 0 );
    }

    _id_38C7();
}

_id_47A7( var_0 )
{
    if ( isdefined( self._id_0088 ) && ( self._id_0088 == "soldier" || self._id_0088 == "rebel" ) )
    {
        switch ( var_0 )
        {
            case "casual_gun":
            case "casual_killer":
            case "patrol":
            case "alert":
            case "casual_walk":
                self._id_0047 = 0;
                break;
            default:
                self._id_0047 = 1;
        }
    }

    if ( isdefined( self._id_1CB8 ) && ( self._id_1CB8 == "soldier" || self._id_1CB8 == "soldier_cp" ) )
    {
        switch ( var_0 )
        {
            case "casual":
            case "casual_gun":
            case "casual_killer":
            case "patrol":
            case "casual_walk":
                self._id_04A8 = 0.1;
                break;
            case "cqb":
            case "alert":
                self._id_04A8 = 0.2;
                break;
            default:
                self._id_04A8 = 0.3;
                break;
        }

        switch ( var_0 )
        {
            case "cqb":
                scripts\engine\_utility::_id_D295( 120 * self._id_03EF );
                var_0 = "combat";
                break;
            case "combat":
                _id_38ED();
                break;
            case "sprint":
                scripts\engine\_utility::_id_D295( 225 * self._id_03EF );
                var_0 = "combat";
                break;
            case "patrol":
            case "alert":
                scripts\engine\_utility::_id_D295( 56 );
                break;
        }
    }

    self._id_015B = var_0;
}

_id_38C7()
{
    if ( isdefined( self._id_0088 ) && ( self._id_0088 == "soldier" || self._id_0088 == "rebel" ) )
    {
        if ( isdefined( self._id_015B ) )
        {
            switch ( self._id_015B )
            {
                case "casual_gun":
                case "casual_killer":
                case "patrol":
                case "alert":
                case "casual_walk":
                    self._id_0047 = 1;
                    break;
            }
        }
    }

    self._id_015B = undefined;

    if ( isdefined( self._id_1CB8 ) && self._id_1CB8 == "soldier" )
    {
        self._id_04A8 = 0.3;
        _id_38ED();
    }
}

_id_8B07( var_0 )
{
    var_1 = _func_0351( var_0 );
    return isdefined( self.weaponinfo[var_1] );
}

_id_82BA( var_0 )
{
    var_1 = _func_0351( var_0 );
    self.weaponinfo[var_1] = spawnstruct();
    self.weaponinfo[var_1]._id_033E = "none";
    self.weaponinfo[var_1]._id_754D = 1;
    scripts\anim\weaponlist.gsc::_id_D8C8( var_0._id_00E8 );

    if ( issp() )
    {
        var_2 = _func_00EE( var_0 );

        if ( isdefined( var_2 ) && var_2 != "" && ( issubstr( var_2, "drum" ) || issubstr( var_2, "mag" ) ) )
        {
            self.weaponinfo[var_1]._id_FE32 = 1;
            return;
        }

        self.weaponinfo[var_1]._id_FE32 = 0;
        return;
    }
    else
        self.weaponinfo[var_1]._id_FE32 = 0;
}

_id_1549()
{
    _id_151E( "usability", ::_id_158A, ::_id_86F9 );
    _id_151E( "weapon", ::_id_158D, ::_id_871C );
    _id_151E( "weapon_switch", ::_id_1593, ::_id_8724 );
    _id_151E( "weapon_switch_clip", ::_id_1594, ::_id_8725 );
    _id_151E( "script_weapon_switch", ::_id_157A, ::_id_86AC );
    _id_151E( "weapon_pickup", ::_id_1591, ::_id_8721 );
    _id_151E( "offhand_weapons", ::_id_1562, ::_id_8650 );
    _id_151E( "offhand_primary_weapons", ::_id_155E, ::_id_864D );
    _id_151E( "offhand_secondary_weapons", ::_id_155F, ::_id_864E );
    _id_151E( "offhand_shield_weapons", ::_id_1560, ::_id_864F );
    _id_151E( "offhand_throwback", ::_id_1561, ::is_offhand_throwback_allowed );
    _id_151E( "prone", ::_id_1570, ::_id_868B );
    _id_151E( "crouch", ::_id_1530, ::_id_858E );
    _id_151E( "stand", ::_id_1582, ::_id_86D0 );
    _id_151E( "sprint", ::_id_1581, ::_id_86CF );
    _id_151E( "mantle", ::_id_1553, ::_id_862E );
    _id_151E( "fire", ::_id_153E, ::_id_85CE );
    _id_151E( "ads", ::_id_151F, ::_id_8544 );
    _id_151E( "jump", ::_id_154E, ::_id_8616 );
    _id_151E( "wallrun", ::_id_158C, ::_id_8719 );
    _id_151E( "doublejump", ::_id_1534, ::_id_85AD );
    _id_151E( "melee", ::_id_1554, ::_id_8631 );
    _id_151E( "melee_victim", ::_id_1555, ::is_melee_victim_allowed );
    _id_151E( "slide", ::_id_157F, ::_id_86BB );
    _id_151E( "reload", ::_id_1575, ::_id_869C );
    _id_151E( "lean", ::_id_1551, ::_id_8620 );
    _id_151E( "mount_top", ::_id_1558, ::_id_8638 );
    _id_151E( "mount_side", ::_id_1557, ::_id_8637 );
    _id_151E( "autoreload", ::_id_1525, ::_id_8562 );
    _id_151E( "movement", ::_id_1559, ::is_movement_allowed );
    _id_151E( "execution_attack", ::_id_153C, ::_id_30C5 );
    _id_151E( "execution_victim", ::_id_153D, ::_id_30B8 );
    _id_151E( "vehicle_use", ::_id_158B, ::_id_8710 );
    _id_151E( "crate_use", ::_id_152F, ::_id_858A );
    _id_151E( "cough_gesture", ::_id_152D, ::_id_8586 );
    _id_151E( "ladder_placement", ::_id_1550, ::_id_861C );
    _id_151E( "killstreaks", ::_id_154F, ::_id_861B );
    _id_151E( "cp_munitions", ::_id_152E, ::is_cp_munitions_allowed );
    _id_151E( "nvg", ::_id_155D, ::_id_8646 );
}

_id_151E( var_0, var_1, var_2 )
{
    level._id_1542[tolower( var_0 )] = var_1;
    level.allow_funcs_getters[tolower( var_0 )] = var_2;
}

_id_1574( var_0, var_1 )
{
    level._id_157D[tolower( var_0 )] = var_1;
}

_id_157C( var_0, var_1, var_2 )
{
    var_0 = tolower( var_0 );
    _id_1523( level._id_157D[var_0], var_1, var_2 );
}

_id_1523( var_0, var_1, var_2 )
{
    foreach ( var_4 in var_0 )
    {
        var_4 = tolower( var_4 );
        self thread [[ level._id_1542[var_4] ]]( var_1, var_2 );
    }
}

allow_is_allowed( var_0 )
{
    return _allow_get_internal( var_0 );
}

allow_array_get( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
        var_1[var_3] = allow_is_allowed( var_3 );

    return var_1;
}

allow_array_is_allowed( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        var_3 = allow_is_allowed( var_2 );

        if ( !var_3 )
            return 0;
    }

    return 1;
}

_allow_get_internal( var_0 )
{
    var_0 = tolower( var_0 );
    var_1 = level.allow_funcs_getters[var_0];

    if ( isdefined( var_1 ) )
        return [[ var_1 ]]();

    return scripts\common\input_allow::_id_860C( var_0 );
}

_id_1594( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "weaponSwitchClip", var_0, var_1 );
    self _meth_8599( !istrue( var_2 ) );
}

_id_8725()
{
    return scripts\common\input_allow::_id_860C( "weaponSwitchClip" );
}

_id_158A( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "usability", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self _meth_80E3();
        else
            self _meth_80B0();
    }
}

_id_86F9()
{
    return scripts\common\input_allow::_id_860C( "usability" );
}

_id_158D( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "weapon", var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 )
    {
        self _meth_80E5();

        if ( isdefined( level._id_158F ) )
            self [[ level._id_158F ]]( 1 );
    }
    else if ( isdefined( var_2 ) && !var_2 )
    {
        if ( isdefined( level._id_158F ) )
            self [[ level._id_158F ]]( 0 );

        self _meth_80B2();
    }
}

_id_871C()
{
    return scripts\common\input_allow::_id_860C( "weapon" );
}

_id_1593( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "weaponSwitch", var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 )
        self _meth_80E6();
    else if ( isdefined( var_2 ) && !var_2 )
        self _meth_80B3();
}

_id_8724()
{
    return scripts\common\input_allow::_id_860C( "weaponSwitch" );
}

_id_157A( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "scriptWeaponSwitch", var_0, var_1 );
}

_id_86AC()
{
    return scripts\common\input_allow::_id_860C( "scriptWeaponSwitch" );
}

_id_1591( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "weaponPickup", var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 )
        self _meth_80E4();
    else if ( isdefined( var_2 ) && !var_2 )
        self _meth_80B1();
}

_id_8721()
{
    return scripts\common\input_allow::_id_860C( "weaponPickup" );
}

_id_1562( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "offhandWeaps", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
        {
            self _meth_80DF();

            if ( !isdefined( level.ismp ) || level.ismp == 0 )
                _id_1560( 1, "allow_offhand_weapons" );
        }
        else
        {
            self _meth_80AC();

            if ( !isdefined( level.ismp ) || level.ismp == 0 )
                _id_1560( 0, "allow_offhand_weapons" );
        }
    }
}

_id_8650()
{
    return scripts\common\input_allow::_id_860C( "offhandWeaps" );
}

_id_155E( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "offhandPrimaryWeaps", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self _meth_85A7();
        else
            self _meth_85A6();
    }
}

_id_864D()
{
    return scripts\common\input_allow::_id_860C( "offhandPrimaryWeaps" );
}

_id_155F( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "offhandSecondaryWeaps", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
        {
            self _meth_8489();
            _id_1560( 1, "allow_offhand_secondary_weapons" );
        }
        else
        {
            self _meth_8488();
            _id_1560( 0, "allow_offhand_secondary_weapons" );
        }
    }
}

_id_864E()
{
    return scripts\common\input_allow::_id_860C( "offhandSecondaryWeaps" );
}

_id_1560( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "offhandShieldWeaps", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8508( var_2 );
}

_id_864F()
{
    return scripts\common\input_allow::_id_860C( "offhandShieldWeaps" );
}

_id_1570( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "prone", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8012( var_2 );
}

_id_868B()
{
    return scripts\common\input_allow::_id_860C( "prone" );
}

_id_1530( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "crouch", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_800C( var_2 );
}

_id_858E()
{
    return scripts\common\input_allow::_id_860C( "crouch" );
}

_id_1582( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "stand", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8015( var_2 );
}

_id_86D0()
{
    return scripts\common\input_allow::_id_860C( "stand" );
}

_id_1581( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "sprint", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8014( var_2 );
}

_id_154D( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "jog", var_0, var_1 );

    if ( isdefined( var_2 ) )
        _func_01EE( "#x3f99a88d1df106b19", var_2 );
}

_id_86CF()
{
    return scripts\common\input_allow::_id_860C( "sprint" );
}

_id_1553( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "mantle", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_84B3( var_2 );
}

_id_862E()
{
    return scripts\common\input_allow::_id_860C( "mantle" );
}

_id_153E( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "fire", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_800E( var_2 );
}

_id_85CE()
{
    return scripts\common\input_allow::_id_860C( "fire" );
}

_id_151F( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "ads", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_800A( var_2 );
}

_id_8544()
{
    return scripts\common\input_allow::_id_860C( "ads" );
}

_id_154E( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "jump", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_800F( var_2 );
}

_id_8616()
{
    return scripts\common\input_allow::_id_860C( "jump" );
}

_id_158C( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "wallrun", var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 )
        self _meth_8478( 1 );
    else if ( isdefined( var_2 ) && !var_2 )
        self _meth_8478( 0 );
}

_id_8719()
{
    return scripts\common\input_allow::_id_860C( "wallrun" );
}

_id_1534( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "doubleJump", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
        {
            self energy_setenergy( 0, self._id_4EA1 );
            self energy_setrestorerate( 0, self._id_4EA2 );
            self._id_4EA1 = undefined;
            self._id_4EA2 = undefined;
            self allowdoublejump( 1 );
        }
        else
        {
            self._id_4EA1 = self energy_getenergy( 0 );
            self._id_4EA2 = self energy_getrestorerate( 0 );
            self energy_setenergy( 0, 0 );
            self energy_setrestorerate( 0, 0 );
            self allowdoublejump( 0 );
        }
    }
}

_id_85AD()
{
    return scripts\common\input_allow::_id_860C( "doubleJump" );
}

_id_1561( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "offhand_throwback", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self _meth_8733();
        else
            self _meth_8732();
    }
}

is_offhand_throwback_allowed()
{
    return scripts\common\input_allow::_id_860C( "offhand_throwback" );
}

_id_1554( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "melee", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( isplayer( self ) )
            self _meth_8011( var_2 );
        else if ( isdefined( var_2 ) && var_2 == 0 )
            self._id_4DA7 = 1;
        else
            self._id_4DA7 = undefined;
    }
}

_id_8631()
{
    return scripts\common\input_allow::_id_860C( "melee" );
}

_id_1555( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "melee_victim", var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 == 0 )
        self._id_4DA7 = 1;
    else
        self._id_4DA7 = undefined;
}

is_melee_victim_allowed()
{
    return scripts\common\input_allow::_id_860C( "melee_victim" );
}

_id_157F( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "slide", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8479( var_2 );
}

_id_86BB()
{
    return scripts\common\input_allow::_id_860C( "slide" );
}

_id_153C( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "execution_attack", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self [[ level._id_524E ]]();
        else
            self [[ level._id_4AB1 ]]();
    }
}

_id_153D( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "execution_victim", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self [[ level._id_5250 ]]();
        else
            self [[ level._id_4AB3 ]]();
    }
}

_id_30C5()
{
    return scripts\common\input_allow::_id_860C( "execution_attack" );
}

_id_30B8()
{
    return scripts\common\input_allow::_id_860C( "execution_victim" );
}

_id_154F( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "killstreaks", var_0, var_1 );
}

_id_152E( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "cp_munitions", var_0, var_1 );
}

is_cp_munitions_allowed()
{
    return scripts\common\input_allow::_id_860C( "cp_munitions" );
}

_id_861B()
{
    return scripts\common\input_allow::_id_860C( "killstreaks" );
}

_id_1587( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "supers", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        var_3 = !var_0;

        if ( isdefined( level._id_D6FE ) )
            self [[ level._id_D6FE ]]( var_3 );
    }
}

_id_86DB()
{
    return scripts\common\input_allow::_id_860C( "supers" );
}

_id_157E( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "shellshock", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
        {
            if ( isdefined( level._id_526B ) )
                self [[ level._id_526B ]]();
        }
        else if ( isdefined( level._id_4AE4 ) )
            self [[ level._id_4AE4 ]]();
    }
}

_id_86B6()
{
    return scripts\common\input_allow::_id_860C( "shellshock" );
}

_id_6461()
{
    if ( !isdefined( self._id_4EA1 ) )
        return self energy_getenergy( 0 );

    return self._id_4EA1;
}

_id_D1E7( var_0 )
{
    if ( !isdefined( self._id_4EA1 ) )
        self energy_setenergy( 0, var_0 );
    else
        self._id_4EA1 = var_0;
}

_id_6462()
{
    if ( !isdefined( self._id_4EA2 ) )
        return self energy_getrestorerate( 0 );

    return self._id_4EA2;
}

_id_D1E8( var_0 )
{
    if ( !isdefined( self._id_4EA2 ) )
        self energy_setrestorerate( 0, var_0 );
    else
        self._id_4EA2 = var_0;
}

_id_1551( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "lean", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_8010( var_2 );
}

_id_8620()
{
    return scripts\common\input_allow::_id_860C( "lean" );
}

_id_1558( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "mount_top", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self _meth_84B1( var_2 );
}

_id_8638()
{
    return scripts\common\input_allow::_id_860C( "mount_top" );
}

_id_1557( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "mount_side", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self allowmountside( var_2 );
}

_id_8637()
{
    return scripts\common\input_allow::_id_860C( "mount_side" );
}

_id_152C( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "cinematic_motion", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
        {
            if ( isdefined( level._id_032F._id_371C ) )
                level._id_032F setcinematicmotionoverride( level._id_032F._id_371C );
            else
                level._id_032F clearcinematicmotionoverride();
        }
        else
            self setcinematicmotionoverride( "disabled" );
    }
}

_id_8570()
{
    return scripts\common\input_allow::_id_860C( "cinematic_motion" );
}

set_console_cinematic_dynamic_res_threshold( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( ( level._id_032F _meth_8686() || level._id_032F _meth_8689() ) && level._id_032F _meth_8864() )
    {
        if ( var_0 && getdvarint( "#x334e19a44cd0d6e61", 0 ) )
            _func_01EE( "#x3712593d2c9493893", 30 );

        _func_01EE( "#x37ed35c199eba584b", 33.34 );
    }
}

set_console_default_dynamic_res_threshold( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( ( level._id_032F _meth_8686() || level._id_032F _meth_8689() ) && level._id_032F _meth_8864() )
    {
        if ( var_0 && getdvarint( "#x334e19a44cd0d6e61", 0 ) )
            _func_01EE( "#x3712593d2c9493893", 60 );

        _func_01EE( "#x37ed35c199eba584b", 16.67 );
    }
}

_id_1531( var_0, var_1 )
{
    if ( !isdefined( self._id_440A ) )
    {

    }

    var_2 = scripts\common\input_allow::_id_154A( "death", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self [[ self._id_440A ]]( 0 );
        else
            self [[ self._id_440A ]]( 1 );
    }
    else
        self [[ self._id_440A ]]( 1 );
}

_id_859A()
{
    return scripts\common\input_allow::_id_860C( "death" );
}

_id_1575( var_0, var_1, var_2 )
{
    var_3 = scripts\common\input_allow::_id_154A( "reload", var_0, var_1 );

    if ( isdefined( var_3 ) )
    {
        if ( var_3 )
            self allowreload( 1 );
        else
        {
            self allowreload( 0 );

            if ( !isdefined( var_2 ) || !var_2 )
                self cancelreload();
        }
    }
}

_id_869C()
{
    return scripts\common\input_allow::_id_860C( "reload" );
}

_id_1525( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "autoreload", var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        if ( var_2 )
            self enableautoreload();
        else
            self disableautoreload();
    }
}

_id_8562()
{
    return scripts\common\input_allow::_id_860C( "autoreload" );
}

_id_1559( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "movement", var_0, var_1 );

    if ( isdefined( var_2 ) )
        self allowmovement( var_2 );
}

is_movement_allowed()
{
    return scripts\common\input_allow::_id_860C( "movement" );
}

_id_1522( var_0, var_1 )
{
    if ( !_id_B65F() )
        return;

    var_2 = scripts\common\input_allow::_id_154A( "armor", var_0, var_1 );

    if ( isdefined( self._id_1B26 ) && isdefined( self._id_1B26._id_F2E5 ) )
        self [[ self._id_1B26._id_F2E5 ]]();
}

_id_855D()
{
    if ( !_id_B65F() )
        return 0;

    return scripts\common\input_allow::_id_860C( "armor" );
}

_id_155D( var_0, var_1, var_2 )
{
    var_3 = 2;
    var_4 = scripts\common\input_allow::_id_154A( "NVG", var_0, var_1, var_2 );

    if ( isdefined( var_4 ) )
    {
        if ( var_4 )
        {
            if ( !isai( self ) )
                self setactionslot( var_3, "nightvision" );
        }
        else if ( !isai( self ) )
            self setactionslot( var_3, "" );
    }
}

_id_8646()
{
    return scripts\common\input_allow::_id_860C( "NVG" );
}

_id_152F( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "crateUse", var_0, var_1 );
}

_id_858A()
{
    return scripts\common\input_allow::_id_860C( "crateUse" );
}

_id_158B( var_0, var_1 )
{
    var_2 = scripts\common\input_allow::_id_154A( "vehicle_use", var_0, var_1 );

    if ( isdefined( var_2 ) )
        _func_0263( self, var_0 );
}

_id_8710()
{
    return scripts\common\input_allow::_id_860C( "vehicle_use" );
}

_id_152D( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "cough_gesture", var_0, var_1 );
}

_id_8586()
{
    return scripts\common\input_allow::_id_860C( "cough_gesture" );
}

_id_1550( var_0, var_1 )
{
    scripts\common\input_allow::_id_154A( "ladder_placement", var_0, var_1 );
}

_id_861C()
{
    return scripts\common\input_allow::_id_860C( "ladder_placement" );
}

_id_B65F()
{
    return getdvarint( "#x3893da84b7e2b47ea" );
}

_id_B6D6()
{
    return getdvarint( "#x35cba99efad615a66" );
}

_id_E235()
{
    return scripts\common\vehicle::_id_10265( self );
}

_id_71D4( var_0, var_1 )
{
    return scripts\engine\_utility::_id_5000( var_0, 0, -100000, var_1 );
}

_id_10093()
{
    scripts\common\vehicle_code::_id_1022B();
}

_id_10248()
{
    thread scripts\common\vehicle_paths::_id_10249();
}

_id_1012D( var_0 )
{
    scripts\common\vehicle_code::_id_1012F( var_0 );
}

_id_10131( var_0 )
{
    scripts\common\vehicle_code::_id_10132( var_0 );
}

_id_100A2( var_0, var_1 )
{
    scripts\common\vehicle::_id_1022C( var_0, var_1 );
}

_id_6E40( var_0, var_1 )
{
    var_2 = _id_6E41( var_0, var_1 );
    return var_2[0];
}

_id_6E41( var_0, var_1 )
{
    return scripts\common\vehicle_code::_getvehiclespawnerarray( var_0, var_1 );
}

_id_862F()
{
    var_0 = getdvar( "#x376847958d67972ef" );

    if ( var_0 == "mp_donesk" || var_0 == "mp_locale_test" )
        return 1;

    return 0;
}

_id_8B11()
{
    return getdvarint( "#x32e26f48b11f563be", 0 ) == 1;
}

_id_B7C7( var_0, var_1 )
{
    var_2 = _func_02C8( [ "physicscontents_characterproxy" ] );
    var_3 = ( var_1, var_1, var_1 );
    var_4 = var_0 - var_3;
    var_5 = var_0 + var_3;
    var_6 = physics_aabbbroadphasequery( var_4, var_5, var_2, [] );
    var_6 = scripts\engine\_utility::_id_1BD0( var_6 );
    return var_6;
}

_id_B7B6( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_02C8( [ "physicscontents_characterproxy" ] );
    var_5 = 1000;

    if ( isdefined( var_3 ) )
        var_5 = var_3;

    var_6 = ( var_1, var_1, var_5 );
    var_7 = var_0 - var_6;
    var_8 = var_0 + var_6;

    if ( !isdefined( var_2 ) )
        var_2 = [];

    var_9 = physics_aabbbroadphasequery( var_7, var_8, var_4, var_2 );
    var_9 = scripts\engine\_utility::_id_1BD0( var_9 );
    var_10 = [];
    var_11 = var_1 * var_1;

    foreach ( var_13 in var_9 )
    {
        var_15 = distance2dsquared( var_13.origin, var_0 );

        if ( var_15 < var_11 )
            var_10[var_10.size] = var_13;
    }

    return var_10;
}

_id_B7BF( var_0, var_1 )
{
    var_2 = _id_B7C7( var_0, var_1 );
    var_3 = [];
    var_4 = var_1 * var_1;

    foreach ( var_6 in var_2 )
    {
        var_7 = distancesquared( var_6.origin, var_0 );

        if ( var_7 < var_4 )
            var_3[var_3.size] = var_6;
    }

    return var_3;
}

_id_F73A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( isdefined( var_10 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    else if ( isdefined( var_9 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    else if ( isdefined( var_8 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    else if ( isdefined( var_7 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
    else if ( isdefined( var_6 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5, var_6 );
    else if ( isdefined( var_5 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4, var_5 );
    else if ( isdefined( var_4 ) )
        return [[ var_0 ]]( var_1, var_2, var_3, var_4 );
    else if ( isdefined( var_3 ) )
        return [[ var_0 ]]( var_1, var_2, var_3 );
    else if ( isdefined( var_2 ) )
        return [[ var_0 ]]( var_1, var_2 );
    else if ( isdefined( var_1 ) )
        return [[ var_0 ]]( var_1 );
    else
        return [[ var_0 ]]();
}

_id_E28D()
{
    if ( !_id_8B11() )
        return;

    var_0 = 0;
    var_1 = 1;
    var_2 = 2;
    var_3 = 3;
    var_4 = 4;
    var_5 = 5;
    var_6 = "sp/hideCorpseTable.csv";
    var_7 = tolower( getdvar( "#x376847958d67972ef" ) );
    var_8 = tablelookupgetnumrows( var_6 );

    for ( var_9 = 0; var_9 < var_8; var_9++ )
    {
        if ( var_7 == tolower( tablelookupbyrow( var_6, var_9, var_1 ) ) )
        {
            var_10 = tablelookupbyrow( var_6, var_9, var_2 );
            var_11 = strtok( tablelookupbyrow( var_6, var_9, var_3 ), "_" );
            var_12 = strtok( tablelookupbyrow( var_6, var_9, var_4 ), "_" );
            var_13 = int( tablelookupbyrow( var_6, var_9, var_5 ) );
            var_14 = spawn( "script_model", ( float( var_11[0] ), float( var_11[1] ), float( var_11[2] ) ) );
            var_14 setmodel( var_10 );
            var_14.angles = ( float( var_12[0] ), float( var_12[1] ), float( var_12[2] ) );

            if ( var_13 > 0 )
                var_14 solid();
            else
                var_14 notsolid();
        }
    }
}

_id_871D( var_0 )
{
    var_1 = tablelookupgetnumrows( "sp/weapon_tuning.csv" );

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        var_3 = tablelookupbyrow( "sp/weapon_tuning.csv", var_2, 1 );

        if ( isdefined( var_3 ) && var_3 == var_0 )
            return 1;
    }

    return 0;
}

_id_6857( var_0, var_1 )
{
    var_2 = tablelookupgetnumrows( "sp/weapon_tuning.csv" );

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = tablelookupbyrow( "sp/weapon_tuning.csv", var_3, 1 );

        if ( isdefined( var_4 ) && var_4 == var_0 )
            return float( tablelookupbyrow( "sp/weapon_tuning.csv", var_3, var_1 ) );
    }

    return -1;
}

_id_12AB()
{
    level notify( "ai_lod_control_watcher" );
    level endon( "ai_lod_control_watcher" );
    setdvarifuninitialized( "#x37a2df966e2f76448", 0 );
    setdvarifuninitialized( "#x36c62f2dcb002b188", "high" );
    setdvarifuninitialized( "#x32d1f8883d184201", 0 );
    setdvarifuninitialized( "#x3e443461c88a89df0", 0 );
    setdvarifuninitialized( "#x3529041bf43ef47ec", 1.0 );
    setdvarifuninitialized( "#x37ce40b0c19ed9f5e", 0 );
    waitframe;
    var_0 = 0.5;
    var_1 = int( var_0 * 20 );

    for (;;)
    {
        wait(var_0);
        var_2 = _id_6760( "axis" );
        var_3 = _id_6760( "allies" );

        if ( !getdvarint( "#x37a2df966e2f76448", 1 ) )
        {
            var_4 = getdvar( "#x36c62f2dcb002b188", "high" );

            foreach ( var_6 in var_2 )
            {
                if ( var_4 == "low" )
                {
                    var_6 _id_D282( var_1 );
                    continue;
                }

                var_6 _id_D248( var_1 );
            }

            foreach ( var_6 in var_3 )
            {
                if ( var_4 == "low" )
                {
                    var_6 _id_D282( var_1 );
                    continue;
                }

                var_6 _id_D248( var_1 );
            }

            continue;
        }

        var_10 = getdvarint( "#x32d1f8883d184201", 0 );
        var_11 = getdvarint( "#x3e443461c88a89df0", 0 );
        var_2 = _func_0203( var_2, level._id_032F.origin, undefined, 1 );
        var_3 = _func_0203( var_3, level._id_032F.origin, undefined, 1 );
        var_12 = 0;

        foreach ( var_6 in var_2 )
        {
            if ( !var_6 _meth_81C6() && isalive( var_6 ) && var_12 < var_11 )
            {
                var_12++;
                var_6 _id_D248( var_1 );
                continue;
            }

            var_6 _id_D282( var_1 );
        }

        var_15 = max( var_10 - var_11, var_10 - var_12 );
        var_16 = 0;

        foreach ( var_6 in var_3 )
        {
            if ( !var_6 _meth_81C6() && isalive( var_6 ) && var_16 < var_15 )
            {
                var_16++;
                var_6 _id_D248( var_1 );
                continue;
            }

            var_6 _id_D282( var_1 );
        }
    }
}

_id_D248( var_0 )
{
    self._id_12AC._id_3A9C = 0.0;
    self._id_12AC._id_85F1 = 1;
    self._id_12AC.axis_damage_shield_watcher_frame_time = 0.1;
}

_id_D282( var_0 )
{
    self._id_12AC._id_3A9C = 0.0;
    self._id_12AC._id_85F1 = 0;
    self._id_12AC.axis_damage_shield_watcher_frame_time = 0.25;
}

_id_6760( var_0 )
{
    var_1 = _func_0070( var_0 );
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( var_4._id_04B9 == "soldier" )
            var_2[var_2.size] = var_4;
    }

    return var_2;
}

_id_E5A1( var_0, var_1 )
{
    self._id_002F = 1;

    if ( isdefined( var_0 ) )
    {
        self._id_1228 = var_0;
        self._id_1227 = istrue( var_1 );
    }
}

_id_38A7()
{
    self._id_002F = 0;
    self._id_1228 = undefined;
    self._id_1227 = undefined;
}

_id_8549()
{
    return istrue( self._id_002F );
}

_id_74CF()
{
    return istrue( self._id_002F ) && isdefined( self._id_1228 );
}

_id_6306()
{
    return self._id_1228;
}

_id_854A()
{
    return istrue( self._id_002F ) && istrue( self._id_1227 );
}

_id_854B( var_0 )
{
    if ( isdefined( self._id_13E8 ) && isdefined( var_0 ) && self._id_13E8 == var_0 )
        return 1;

    return 0;
}

_id_51EC( var_0 )
{
    var_0 *= 1000;
    self._id_0176 = 1;
    self._id_0151 = var_0;
    self._id_A441 = undefined;
}

_id_49F2()
{
    self._id_0176 = 0;
    self._id_A441 = 1;
}

_id_D1FB()
{
    self._id_01C2 = 1;
}

_id_D1FA()
{
    self._id_01C2 = 0;
}

_id_D236( var_0 )
{
    self._id_0201 = var_0;
}

_id_4A5A()
{
    self._id_02E3 = 0;
}

_id_522B()
{
    self._id_02E3 = squared( 512 );
}

_id_49E2()
{
    self._id_4A83 = 1;
}

_id_51E0()
{
    self._id_4A83 = undefined;
}

_id_D36E()
{
    self._id_4E6C = 1;
}

_id_C5E0()
{
    self._id_4E6C = 0;
}

_id_5219()
{
    _id_D36E();
    _id_49E2();
    scripts\engine\_utility::_id_4A32();
    _id_4A5A();
    self._id_AA0E = self._id_0151;
    _id_49F2();
    self._id_4AA4 = 1;
    self._id_4ABB = 1;
    self._id_AA12 = self._id_01C2;
    _id_D1FB();
    self._id_AA14 = self._id_0201;
    _id_D236( 16 );
    self._id_AA15 = self._id_025E;
    self._id_025E = 1;
    self._id_7D1D = 1;
    self._id_016A = 1;
}

_id_4A3D()
{
    _id_C5E0();
    _id_51E0();
    scripts\engine\_utility::_id_5212();
    _id_522B();

    if ( isdefined( self._id_AA0E ) )
        _id_51EC( self._id_AA0E );

    self._id_4AA4 = undefined;
    self._id_4ABB = 0;

    if ( !self._id_AA12 )
        _id_D1FA();

    if ( isdefined( self._id_AA14 ) )
        _id_D236( self._id_AA14 );

    if ( isdefined( self._id_AA15 ) )
        self._id_025E = self._id_AA15;

    self._id_7D1D = undefined;
    self._id_016A = 0;
}

_id_DD4E( var_0, var_1, var_2, var_3, var_4 )
{
    thread _id_DD4F( var_0, var_1, var_2, var_3, var_4 );
}

_id_DD4F( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = gettime();
    var_7 = 0;
    var_8 = 0;

    if ( isdefined( level._id_DE54 ) && _func_0106( level._id_DE54 ) )
    {
        while ( isdefined( level._id_DE54[var_8] ) )
            var_8++;
    }

    var_9 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 2147483647;

    while ( var_7 < var_2 && var_9 < var_3 )
    {
        if ( isdefined( var_4 ) )
            var_5 = _func_0071( var_0, var_1, var_4 );
        else
            var_5 = _func_0071( var_0, var_1 );

        foreach ( var_11 in var_5 )
        {
            if ( !istrue( var_11._id_CF79 ) )
            {
                var_11._id_DD50 = spawnstruct();
                var_11._id_DD50._id_9350 = var_8;
                var_11._id_DD50.origin = var_0;
                var_9++;
            }
        }

        var_7 = gettime() - var_6;
        waitframe;
    }
}

_id_EA56( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
    {
        if ( isdefined( var_2 ) )
            return _id_EA56( var_2 );

        return "undefined";
    }

    if ( _func_0120( var_0 ) || _func_0113( var_0 ) )
        return var_0;

    if ( _func_010F( var_0 ) )
    {
        if ( !isdefined( var_1 ) )
            return int( var_0 );

        return _func_0437( var_0, var_1 );
    }

    if ( _func_02DE( var_0 ) )
    {
        if ( !isdefined( var_1 ) )
            return ( int( var_0[0] ), int( var_0[1] ), int( var_0[2] ) );

        return ( _func_0437( var_0[0], var_1 ), _func_0437( var_0[1], var_1 ), _func_0437( var_0[2], var_1 ) );
    }

    if ( _func_0106( var_0 ) )
    {
        var_3 = "[";
        var_4 = "";

        foreach ( var_6 in var_0 )
        {
            var_3 += var_4;
            var_3 += _id_EA56( var_6, var_1, var_2 );
            var_4 = ", ";
        }

        var_3 += "]";
        return var_3;
    }

    if ( _func_02DF( var_0 ) )
        return "e$" + var_0 _meth_8130();

    if ( _func_02DD( var_0 ) )
        return "some_struct";

    return "some_object";
}

_id_C94D( var_0 )
{
    if ( var_0 - int( var_0 ) >= 0.5 )
        return int( var_0 + 1 );
    else
        return int( var_0 );
}
