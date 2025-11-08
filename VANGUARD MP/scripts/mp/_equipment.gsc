
init()
{
    level.equipment = spawnstruct();
    _id_81FF();
    _id_96AB();
    initequipmentoob();
    scripts\mp\utility\_spawn_event_aggregator::_id_C28D( ::_id_558F );
}

_id_81FF()
{
    level.equipment._id_2F52 = [];
    var_0 = level.equipment;
    _id_07CD::_id_555E();

    if ( !istrue( game["isLaunchChunk"] ) )
    {
        _id_0A68::init();
        _id_0A19::_id_ECAC();
        _id_0A07::_id_4539();
        _id_0A01::_id_1D41();
        _id_0A02::_id_1D41();
        _id_0A18::_id_ECFA();
        _id_0A0F::_id_8B6E();
        _id_0A0A::_id_5A1B();
        scripts\mp\equipment\trophy.gsc::_id_F68D();
        _id_09FC::init();
        scripts\mp\equipment\serum.gsc::init();
    }

    _id_0A15::_id_E807();
    _id_0A1A::_id_F0F7();
    _id_0A05::_id_381A();
    _id_0A11::_id_A06C();
    _id_0A1E::_id_10D79();
    _id_09A7::_id_F198();
    _id_09A8::_id_F1A6();
    var_0._id_2F52["equip_helmet"]["onGive"] = _id_0A68::_id_CA3F;
    var_0._id_2F52["equip_helmet"]["onTake"] = _id_0A68::_id_C4CC;
    var_0._id_2F52["equip_adrenaline"]["onFired"] = _id_09FC::_id_AACE;
    var_0._id_2F52["equip_adrenaline"]["onTake"] = _id_09FC::_id_AAD0;
    var_0._id_2F52["equip_serum"]["onFired"] = scripts\mp\equipment\serum.gsc::_id_AACE;
    var_0._id_2F52["equip_serum"]["onTake"] = scripts\mp\equipment\serum.gsc::_id_AAD0;
    var_0._id_2F52["equip_c4"]["onGive"] = _id_0A04::_id_2E60;
    var_0._id_2F52["equip_throwing_knife"]["onGive"] = _id_09A7::_id_F19F;
    var_0._id_2F52["equip_throwing_knife"]["onTake"] = _id_09A7::_id_F1A0;
    var_0._id_2F52["equip_throwing_star"]["onGive"] = _id_09A8::_id_F1AD;
    var_0._id_2F52["equip_throwing_star"]["onTake"] = _id_09A8::_id_F1AE;
    var_0._id_2F52["equip_molotov"]["onGive"] = _id_0A11::_id_A073;
    var_0._id_2F52["equip_molotov"]["onTake"] = _id_0A11::_id_A075;
    var_0._id_2F52["equip_tac_cover"]["onGive"] = _id_0A19::_id_ECAF;
    var_0._id_2F52["equip_tac_cover"]["onTake"] = _id_0A19::_id_ECB0;
    var_0._id_2F52["equip_tac_cover"]["onFired"] = _id_0A19::_id_ECAD;
    var_0._id_2F52["equip_tac_insert"]["onGive"] = _id_0A18::_id_ED00;
    var_0._id_2F52["equip_tac_insert"]["onTake"] = _id_0A18::_id_ED03;
    var_0._id_2F52["equip_gas_grenade"]["onPlayerDamaged"] = scripts\mp\equipment\_gas_grenade::_id_6188;
    var_0._id_2F52["equip_flash"]["onPlayerDamaged"] = _id_0A0B::_id_AB61;
    var_0._id_2F52["equip_concussion"]["onPlayerDamaged"] = _id_0A06::_id_AB61;
    var_0._id_2F52["equip_thermite"]["onPlayerDamaged"] = _id_0A1A::_id_F0FA;
    var_0._id_2F52["equip_molotov"]["onPlayerDamaged"] = _id_0A11::_id_A074;
    var_0._id_2F52["equip_at_mine"]["onOwnerChanged"] = _id_0A01::_id_1D43;
    var_0._id_2F52["equip_at_mine_stun"]["onOwnerChanged"] = _id_0A02::_id_1D43;
    var_0._id_2F52["equip_claymore"]["onOwnerChanged"] = _id_0A05::_id_381C;
    var_0._id_2F52["equip_c4"]["onOwnerChanged"] = _id_0A04::_id_2E59;
    var_0._id_2F52["equip_equipmentResupplyBox"]["onOwnerChanged"] = _id_0A09::_id_5557;
    var_0._id_2F52["equip_field_mic"]["onOwnerChanged"] = _id_0A0A::_id_5A1D;
    var_0._id_2F52["equip_jammer"]["onOwnerChanged"] = _id_0A0F::_id_8B71;
    var_0._id_2F52["equip_trophy"]["onOwnerChanged"] = scripts\mp\equipment\trophy.gsc::trophy_on_owner_changed;
    var_0._id_2F52["equip_at_mine"]["onDestroyedByTrophy"] = _id_0A01::_id_1D3A;
    var_0._id_2F52["equip_at_mine_stun"]["onDestroyedByTrophy"] = _id_0A02::_id_1D3A;
    var_0._id_2F52["equip_claymore"]["onDestroyedByTrophy"] = _id_0A05::_id_3812;
    var_0._id_2F52["equip_c4"]["onDestroyedByTrophy"] = _id_0A04::_id_2E4A;
    var_0._id_2F52["equip_snapshot_grenade"]["onDestroyedByTrophy"] = _id_0A14::_id_DEB7;
    thread _id_10B99();
    _id_0A8E::_id_C285( ::_id_AB49 );
}

_id_6942( var_0, var_1 )
{
    if ( !isdefined( level.equipment._id_2F52[var_0] ) )
        return undefined;

    return level.equipment._id_2F52[var_0][var_1];
}

_id_96AB()
{
    level.equipment.table = [];
    var_0 = 1;

    for (;;)
    {
        var_1 = tablelookupbyrow( "mp/equipment.csv", var_0, 1 );

        if ( !isdefined( var_1 ) || var_1 == "" )
            break;

        var_2 = tolower( var_1 );
        var_3 = spawnstruct();
        var_3._id_C189 = var_2;
        var_4 = tablelookupbyrow( "mp/equipment.csv", var_0, 6 );

        if ( var_4 != "none" )
            var_3._id_A91E = makeweapon( var_4 );

        var_3._id_7C8C = var_0;
        var_3._id_7D40 = tablelookupbyrow( "mp/equipment.csv", var_0, 4 );
        var_3.defaultslot = scripts\engine\_utility::_id_F082( tablelookupbyrow( "mp/equipment.csv", var_0, 7 ) == "2", "secondary", "primary" );
        var_3._id_CBA6 = int( tablelookupbyrow( "mp/equipment.csv", var_0, 10 ) );
        var_3._id_8973 = tolower( tablelookupbyrow( "mp/equipment.csv", var_0, 11 ) ) == "true";
        var_3._id_8A20 = tablelookupbyrow( "mp/equipment.csv", var_0, 8 ) != "-1";
        var_3._id_8B15 = tablelookupbyrow( "mp/equipment.csv", var_0, 18 ) == "1";
        var_5 = tablelookupbyrow( "mp/equipment.csv", var_0, 12 );

        if ( var_5 == "none" )
        {

        }
        else if ( var_5 == "" )
        {
            if ( var_4 != "none" )
                var_3._id_4336 = [ var_4 ];
        }
        else
        {
            var_6 = [];

            if ( var_4 != "none" )
                var_6[var_6.size] = var_4;

            var_7 = strtok( var_5, " " );

            foreach ( var_9 in var_7 )
                var_6[var_6.size] = var_9;

            var_3._id_4336 = var_6;
        }

        level.equipment.table[var_2] = var_3;
        var_0++;
    }
}

_id_6A17( var_0 )
{
    return level.equipment.table[var_0];
}

_id_6F93( var_0, var_1 )
{
    if ( !isdefined( self.equipment ) )
        self.equipment = [];

    if ( var_0 == "none" )
        return;

    var_2 = _id_6A17( var_0 );

    if ( var_1 == "super" )
    {
        var_3 = level.br_pickups.br_superreference[level.br_pickups._id_2A43[var_0]];
        var_2._id_7C8C = scripts\mp\_supers::_id_6DA1( var_3 );
    }

    _id_EDBD( var_1 );

    if ( isdefined( var_2._id_A91E ) )
    {
        self _meth_819D( var_2._id_A91E );

        if ( _id_85BF( var_1 ) && !var_2._id_8973 )
        {
            if ( var_1 == "primary" )
                self _meth_849B( var_2._id_A91E );
            else if ( var_1 == "secondary" )
                self _meth_849C( var_2._id_A91E );
            else if ( var_1 == "super" )
                self _meth_84E8( var_2._id_A91E );
        }
    }

    if ( !getdvarint( "#x319d0418d7f12962d", 0 ) )
        _id_D5AA( var_1, var_2._id_7C8C );

    self.equipment[var_1] = var_0;
    var_4 = _id_6942( var_0, "onGive" );

    if ( isdefined( var_4 ) )
        self thread [[ var_4 ]]( var_0, var_1 );

    _id_FD74( var_1 );

    if ( scripts\mp\utility\_game::_id_875E() && var_0 == "equip_throwing_knife" )
        return;

    if ( ( scripts\mp\utility\_game::getgametype() == "sd" || scripts\mp\utility\_game::getgametype() == "control" ) && !scripts\mp\utility\_game::isanymlgmatch() && var_0 == "equip_throwing_knife" )
        return;

    thread _id_10B9C( var_0, var_1 );
    return;
    return;
}

_id_EDBD( var_0 )
{
    var_1 = _id_69A4( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    var_2 = _id_6A17( var_1 );

    if ( isdefined( var_2._id_A91E ) )
    {
        if ( self _meth_81A4( var_2._id_A91E ) )
        {
            _id_09C3::_id_0D93( var_2._id_A91E );

            if ( var_0 == "primary" )
                self _meth_849D();
            else if ( var_0 == "secondary" )
                self _meth_849E();
        }
    }

    _id_D5AA( var_0, 0 );
    self.equipment[var_0] = undefined;
    var_3 = _id_6942( var_1, "onTake" );

    if ( isdefined( var_3 ) )
        self thread [[ var_3 ]]( var_1, var_0 );

    _id_FD74( var_0 );
    self notify( "equipment_taken_" + var_1 );
}

_id_558E( var_0 )
{
    var_1 = var_0._id_A91E.basename;

    foreach ( var_10, var_3 in level.equipment.table )
    {
        var_4 = _id_6942( var_10, "onPlayerDamaged" );

        if ( isdefined( var_4 ) && isdefined( var_3._id_4336 ) )
        {
            foreach ( var_6 in var_3._id_4336 )
            {
                if ( var_6 == var_1 )
                {
                    var_7 = gettime();
                    var_8 = [[ var_4 ]]( var_0 );
                    return var_8;
                }
            }
        }
    }
}

_id_AAB2()
{
    if ( isdefined( self._id_5562 ) )
    {
        var_0 = _id_6942( self._id_5562, "onDestroyedByTrophy" );

        if ( isdefined( var_0 ) )
        {
            self thread [[ var_0 ]]();
            return 1;
        }
        else if ( scripts\mp\_weapons::_id_8985( self ) )
        {
            thread scripts\mp\_weapons::_id_476C();
            return 1;
        }
    }

    return 0;
}

_id_4AE5( var_0 )
{
    if ( var_0 == "primary" )
        self _meth_849D();
    else if ( var_0 == "secondary" )
        self _meth_849E();
    else if ( var_0 == "super" )
        self _meth_84E9();
}

_id_526C( var_0 )
{
    var_1 = _id_69A4( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    var_2 = _id_6A17( var_1 );

    if ( isdefined( var_2._id_A91E ) && !var_2._id_8973 )
    {
        if ( var_0 == "primary" )
            self _meth_849B( var_2._id_A91E );
        else if ( var_0 == "secondary" )
            self _meth_849C( var_2._id_A91E );
        else if ( var_0 == "super" )
            self _meth_84E8( var_2._id_A91E );
    }
}

_id_153A( var_0, var_1 )
{
    _id_153B( "primary", var_0, var_1 );
    _id_153B( "secondary", var_0, var_1 );
}

_id_153B( var_0, var_1, var_2 )
{
    var_3 = scripts\common\input_allow::_id_154A( "equipment_" + var_0, var_1, var_2 );

    if ( !isdefined( var_3 ) )
        return;

    if ( var_1 )
        _id_526C( var_0 );
    else
        _id_4AE5( var_0 );
}

_id_85BF( var_0 )
{
    return scripts\common\input_allow::_id_860C( "equipment_" + var_0 );
}

_id_D5AA( var_0, var_1 )
{
    if ( var_0 != "super" )
        self setclientomnvar( "ui_equipment_id_" + var_0, var_1 );
    else
        self setclientomnvar( "ui_perk_package_super1", var_1 );
}

_id_69A4( var_0 )
{
    if ( !isdefined( self.equipment ) )
        return undefined;

    return self.equipment[var_0];
}

_id_391D()
{
    if ( !isdefined( self.equipment ) )
        return;

    foreach ( var_2, var_1 in self.equipment )
        _id_EDBD( var_2 );
}

_id_6A12( var_0 )
{
    var_1 = _id_6A17( var_0 );

    if ( !isdefined( var_1 ) )
        return undefined;

    if ( !isdefined( var_1._id_A91E ) )
        return 0;

    if ( level.gametype != "br" )
    {
        var_2 = scripts\mp\utility\_perk::_hasperk( "specialty_extraoffhandammo" );
        var_3 = _func_027A( var_1._id_A91E, var_2 );

        switch ( var_0 )
        {
            case "equip_tac_insert":
            case "equip_tac_cover":
            case "equip_hb_sensor":
                break;
            default:
                var_3--;
                break;
        }

        var_4 = _id_5AEA( var_0 );

        if ( scripts\mp\utility\_perk::_hasperk( "specialty_extra_deadly" ) && var_4 == "primary" )
            var_3++;

        if ( scripts\mp\utility\_perk::_hasperk( "specialty_extra_tactical" ) && var_4 == "secondary" )
            var_3++;
    }
    else
        var_3 = level.br_pickups._id_9C60[level.br_pickups._id_2A43[var_1._id_C189]];

    return var_3;
}

_id_6A16( var_0 )
{
    var_1 = _id_6A17( var_0 );

    if ( !isdefined( var_1 ) )
        return undefined;

    if ( !isdefined( var_1._id_A91E ) )
        return 0;

    var_2 = scripts\mp\utility\_perk::_hasperk( "specialty_extraoffhandammo" );
    var_3 = _func_027C( var_1._id_A91E, var_2 );

    if ( isdefined( self.equipment["primary"] ) && self.equipment["primary"] == var_0 && scripts\mp\utility\_perk::_hasperk( "specialty_extra_deadly" ) )
        var_3 += 1;

    if ( isdefined( self.equipment["primary"] ) && self.equipment["primary"] == var_0 && scripts\mp\utility\_perk::_hasperk( "specialty_van_demolition" ) )
        var_3 += 1;

    if ( isdefined( self.equipment["secondary"] ) && self.equipment["secondary"] == var_0 && scripts\mp\utility\_perk::_hasperk( "specialty_extra_tactical" ) )
        var_3 += 1;

    return var_3;
}

_id_6A0F( var_0 )
{
    var_1 = _id_6A17( var_0 );

    if ( !isdefined( var_1 ) )
        return undefined;

    if ( !isdefined( var_1._id_A91E ) )
        return 0;

    return self _meth_8109( var_1._id_A91E );
}

_id_D543( var_0, var_1 )
{
    var_2 = _id_6A17( var_0 );

    if ( !isdefined( var_2._id_A91E ) )
        return;

    self setweaponammoclip( var_2._id_A91E, var_1 );
    _id_FD74( _id_5AEA( var_0 ) );
}

_id_7DED( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_0 ) )
        return;

    var_2 = _id_6A0F( var_0 );
    var_3 = int( _func_0149( var_2 + var_1, _id_6A12( var_0 ) ) );
    waitframe;
    _id_D543( var_0, var_3 );
}

_id_4558( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    var_2 = _id_6A0F( var_0 );
    var_1 = int( _func_0149( var_1, var_2 ) );

    if ( var_1 > 0 )
    {
        var_3 = int( _func_0149( var_2 - var_1, _id_6A12( var_0 ) ) );
        _id_D543( var_0, var_3 );
    }
}

_id_7DEE( var_0, var_1 )
{
    var_2 = _id_69A4( var_0 );

    if ( !isdefined( var_2 ) )
        return undefined;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    var_3 = _id_6A0F( var_2 );
    var_4 = int( _func_0149( var_3 + var_1, _id_6A12( var_2 ) ) );
    _id_D543( var_2, var_4 );
}

_id_4559( var_0, var_1 )
{
    var_2 = _id_69A4( var_0 );

    if ( !isdefined( var_2 ) )
        return undefined;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    var_3 = _id_6A0F( var_2 );
    var_4 = int( _func_0149( var_3 - var_1, _id_6A12( var_2 ) ) );
    _id_D543( var_2, var_4 );
}

_id_6A15( var_0 )
{
    var_1 = _id_69A4( var_0 );

    if ( !isdefined( var_1 ) )
        return undefined;

    return _id_6A0F( var_1 );
}

_id_D545( var_0, var_1 )
{
    var_2 = _id_69A4( var_0 );

    if ( !isdefined( var_2 ) )
        return undefined;

    return _id_D543( var_2, var_1 );
}

_id_9AB6( var_0 )
{
    switch ( var_0.basename )
    {
        case "claymore_radial_mp":
            return makeweapon( "claymore_mp" );
        case "at_mine_ap_mp":
            return makeweapon( "at_mine_mp" );
        case "thermite_av_mp":
        case "thermite_ap_mp":
            return makeweapon( "s4_thermite_mp" );
    }

    return var_0;
}

_id_6A14( var_0 )
{
    var_0 = _id_9AB6( var_0 );

    foreach ( var_2 in level.equipment.table )
    {
        if ( isdefined( var_2._id_A91E ) && var_0 == var_2._id_A91E )
            return var_2._id_C189;
    }

    return undefined;
}

_id_6E73( var_0 )
{
    foreach ( var_2 in level.equipment.table )
    {
        if ( isdefined( var_2._id_C189 ) && var_0 == var_2._id_C189 )
            return var_2._id_A91E;
    }

    return undefined;
}

_id_755B( var_0 )
{
    if ( !isdefined( self.equipment ) )
        return 0;

    foreach ( var_2 in self.equipment )
    {
        if ( var_2 == var_0 )
            return 1;
    }

    return 0;
}

_id_5AEA( var_0 )
{
    if ( !isdefined( self.equipment ) )
        return undefined;

    foreach ( var_3, var_2 in self.equipment )
    {
        if ( var_2 == var_0 )
            return var_3;
    }
}

_id_8836( var_0 )
{
    return _id_8837( var_0 );
}

_id_8837( var_0 )
{
    if ( isdefined( level.equipment.table[var_0] ) )
        return level.equipment.table[var_0].defaultslot == "primary";
    else
        return 0;
}

_id_883B( var_0 )
{
    return _id_8838( var_0 );
}

_id_8838( var_0 )
{
    if ( isdefined( level.equipment.table[var_0] ) )
        return level.equipment.table[var_0].defaultslot == "secondary";
    else
        return 0;
}

_id_8839( var_0 )
{
    if ( isdefined( level.equipment.table[var_0] ) )
        return istrue( level.equipment.table[var_0]._id_8A20 );
    else
        return 0;
}

_id_883C( var_0 )
{
    if ( isdefined( level.equipment.table[var_0] ) )
        return istrue( level.equipment.table[var_0]._id_8B15 );
    else
        return 0;
}

_id_FD74( var_0 )
{
    if ( !isdefined( self.equipment ) || !isdefined( var_0 ) )
        return;

    var_1 = 0;
    var_2 = 0;
    var_3 = _id_69A4( var_0 );

    if ( isdefined( var_3 ) )
    {
        var_1 = _id_6A15( var_0 );
        var_2 = _id_6A12( var_3 );
    }

    if ( var_0 == "primary" )
    {
        self setclientomnvar( "ui_power_num_charges", var_1 );
        self _meth_8758( "primary", var_1, var_2 );
    }
    else if ( var_0 == "secondary" )
    {
        self setclientomnvar( "ui_power_secondary_num_charges", var_1 );
        self _meth_8758( "secondary", var_1, var_2 );
    }
    else if ( var_0 == "health" && scripts\mp\utility\_game::getgametype() != "base" )
        self setclientomnvar( "ui_equipment_id_health_numCharges", var_1 );
}

_id_558F()
{
    thread _id_10BB5();
}

_id_C611()
{
    self.equipment = [];
}

_id_56EF( var_0 )
{
    foreach ( var_7, var_2 in self.equipment )
    {
        var_3 = _id_6A17( var_2 );

        if ( isdefined( var_3._id_A91E ) && var_0 == var_3._id_A91E )
        {
            if ( scripts\mp\utility\_game::getgametype() == "br" )
                scripts\mp\gametypes\br_analytics.gsc::_id_2AF1( self, var_0 );

            var_4 = _id_6A14( var_0 );
            scripts\mp\_damage::_id_3ABA( var_4 );
            var_5 = _id_6942( var_2, "onFired" );

            if ( isdefined( var_5 ) )
                self thread [[ var_5 ]]( var_2, var_7, var_0 );

            _id_FD74( var_7 );
            var_6 = "tacticalsUsed";

            if ( _id_8836( var_4 ) )
                var_6 = "lethalsUsed";

            if ( isdefined( self.pers[var_6] ) )
                scripts\mp\utility\_stats::incpersstat( var_6, 1 );

            break;
        }
    }
}

_id_10BB5()
{
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );

    for (;;)
    {
        self waittill( "offhand_fired", var_0 );
        _id_56EF( var_0 );
    }
}

_id_6FE2()
{
    foreach ( var_3, var_1 in self.equipment )
    {
        var_2 = _id_6A17( var_1 );

        if ( var_2._id_CBA6 > 0 )
            _id_7DED( var_1, var_2._id_CBA6 );
    }
}

_id_69D6( var_0 )
{
    var_1 = _id_6A17( var_0 );

    if ( !isdefined( var_1 ) )
        return undefined;

    return var_1.defaultslot;
}

_id_10B99()
{
    level endon( "lethal_delay_end" );
    level endon( "round_end" );
    level endon( "game_ended" );
    scripts\mp\_flags::_id_60C2( "prematch_done" );
    var_0 = scripts\mp\utility\_game::gametypestopsclock();

    if ( var_0 )
        level._id_91E4 = gettime();
    else
        level._id_91E4 = scripts\mp\utility\_game::_id_6DE6();

    if ( level._id_91E0 == 0 )
    {
        level._id_91E2 = level._id_91E4;
        level notify( "lethal_delay_end" );
    }

    level._id_91E2 = level._id_91E4 + level._id_91E0 * 1000;
    level notify( "lethal_delay_start" );

    for (;;)
    {
        var_1 = undefined;

        if ( var_0 )
            var_1 = gettime();
        else
            var_1 = scripts\mp\utility\_game::_id_6DE6();

        if ( var_1 >= level._id_91E2 )
            break;

        waitframe;
    }

    level notify( "lethal_delay_end" );
}

_id_10B9C( var_0, var_1 )
{
    self endon( "death_or_disconnect" );
    level endon( "round_end" );
    level endon( "game_ended" );

    if ( _id_91E3() )
        return;

    self notify( "watchLethalDelayPlayer_" + var_1 );
    self endon( "watchLethalDelayPlayer_" + var_1 );
    self endon( "equipment_taken_" + var_0 );

    if ( !isdefined( self._id_91E1 ) || !istrue( self._id_91E1[var_1] ) )
    {
        if ( !isdefined( self._id_91E1 ) )
            self._id_91E1 = [];

        self._id_91E1[var_1] = 1;
        _id_153B( var_1, 0 );

        if ( var_1 == "primary" )
            scripts\common\utility::_id_155E( 0 );
        else if ( var_1 == "secondary" )
            scripts\common\utility::_id_155F( 0 );
    }

    _id_10B9B( self, var_1 );

    if ( isdefined( self._id_91E1 ) && istrue( self._id_91E1[var_1] ) )
    {
        self._id_91E1[var_1] = undefined;

        if ( self._id_91E1.size == 0 )
            self._id_91E1 = undefined;

        _id_153B( var_1, 1 );

        if ( var_1 == "primary" )
            scripts\common\utility::_id_155E( 1 );
        else if ( var_1 == "secondary" )
            scripts\common\utility::_id_155F( 1 );
    }
}

_id_10B9B( var_0, var_1 )
{
    level endon( "lethal_delay_end" );

    if ( !istrue( scripts\mp\_flags::gameflag( "prematch_done" ) ) )
        level waittill( "lethal_delay_start" );

    var_2 = "+frag";

    if ( var_1 != "primary" )
        var_2 = "+smoke";

    if ( !isai( var_0 ) )
        var_0 _meth_824A( "lethal_attempt_" + var_1, var_2 );

    var_3 = scripts\mp\utility\_game::gametypestopsclock();

    for (;;)
    {
        self waittill( "lethal_attempt_" + var_1 );
        var_4 = undefined;

        if ( var_3 )
            var_4 = gettime();
        else
            var_4 = scripts\mp\utility\_game::_id_6DE6();

        var_5 = ( level._id_91E2 - var_4 ) / 1000;
        var_5 = int( max( 0, _func_0037( var_5 ) ) );
        var_0 scripts\mp\_hud_message::_id_DCA2( "MP/LETHALS_UNAVAILABLE_FOR_N", var_5 );
    }
}

_id_3160()
{
    level._id_91E0 = 0;

    if ( scripts\mp\utility\_game::gametypestopsclock() )
        level._id_91E4 = gettime();
    else
        level._id_91E4 = scripts\mp\utility\_game::_id_6DE6();

    level._id_91E2 = level._id_91E4;
    level notify( "lethal_delay_end" );
}

_id_91E3()
{
    if ( isdefined( level._id_91E0 ) && level._id_91E0 == 0 )
        return 1;

    if ( isdefined( level._id_91E2 ) )
    {
        var_0 = undefined;

        if ( scripts\mp\utility\_game::gametypestopsclock() )
            var_0 = gettime();
        else
            var_0 = scripts\mp\utility\_game::_id_6DE6();

        return var_0 > level._id_91E2;
    }

    return 0;
}

_id_AB49( var_0 )
{
    var_1 = var_0 scripts\mp\_weapons::_id_68A5();

    foreach ( var_3 in var_1 )
        var_3 notify( "owner_disconnect" );
}

_id_735E( var_0 )
{
    self._id_888A = 1;
    var_0 scripts\mp\_gamelogic::sethasdonecombat( var_0, 1 );
    var_0 scripts\cp_mp\challenges::_id_AAFB( self._id_5562 );
    _id_33E2( var_0 );

    if ( level._id_EF65 )
        self _meth_8705( var_0.team );
    else
        self _meth_8705( var_0 );

    var_0 scripts\mp\killstreaks\_killstreaks::_id_6FEB();
}

_id_33E2( var_0 )
{
    var_1 = self.owner;
    self _meth_8312( var_0 );
    self.owner = var_0;
    self.team = var_0.team;
    self _meth_835F( var_0 );
    var_1 scripts\mp\_weapons::_id_C498( self );
    self.owner scripts\mp\_weapons::_id_FCF3( self );
    var_2 = _id_6942( self._id_5562, "onOwnerChanged" );
    self notify( "ownerChanged" );

    if ( isdefined( var_2 ) )
        self [[ var_2 ]]( var_1 );
    else
    {

    }

    changedownervo( var_1 );
}

changedownervo( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_1 = "";
    var_2 = "";
    var_3 = var_0 _meth_8130();
    var_4 = "";

    switch ( self._id_5562 )
    {
        case "equip_jammer":
            var_1 = "ja";
            var_4 = "jammer";

            if ( level._id_8B78[var_3].size > 0 )
                var_2 = "m";
            else
                var_2 = "s";

            break;
        case "equip_field_mic":
            var_1 = "fm";
            var_4 = "mic";

            if ( level._id_5A20[var_3].size > 0 )
                var_2 = "m";
            else
                var_2 = "s";

            break;
        case "equip_at_mine_stun":
            var_1 = "sm";
            var_4 = "mine";

            if ( isdefined( var_0 ) && var_0._id_B1D0.size >= 1 )
                var_2 = "m";
            else
                var_2 = "s";

            break;
        default:
            break;
    }

    if ( var_1 != "" && var_2 != "" && isdefined( var_0 ) )
        var_0 thread scripts\mp\utility\_dialog::_id_9137( var_1 + "_hijacked_" + var_2 );

    if ( var_4 != "" && isdefined( self.owner ) )
        level thread scripts\mp\_battlechatter_mp::_id_F759( self.owner, "hijack_" + var_4 );
}

_id_44D3()
{
    for (;;)
    {
        if ( getdvarint( "#x3d73d4086f273fc33" ) != 0 )
        {
            var_0 = level.players[0];
            var_1 = undefined;

            for ( var_2 = 1; var_2 < level.players.size; var_2++ )
            {
                if ( var_0 scripts\mp\utility\_player::_id_881D( level.players[var_2] ) )
                {
                    var_1 = level.players[var_2];
                    break;
                }
            }

            if ( !isdefined( var_1 ) )
            {
                _func_0101( "Need a player on the other team to scr_debugHackEquipment" );
                continue;
            }

            var_3 = var_0 scripts\mp\_weapons::_id_68A5();
            var_4 = undefined;

            if ( var_3.size > 0 )
                var_4 = var_3[0];

            if ( !isdefined( var_4 ) )
            {
                _func_0101( "First player must have at least one piece of equipment to scr_debugHackEquipment" );
                continue;
            }

            var_4 _id_735E( var_1 );
        }

        waitframe;
    }
}

_id_44C8()
{
    for (;;)
    {
        if ( getdvarint( "#x3b0f9d81f78017c05" ) != 0 )
        {
            if ( level.players.size < 2 )
            {
                _func_0101( "Need at least two players to scr_testEMPGrenade" );
                continue;
            }

            var_0 = level.players[1];
            var_0 scripts\mp\utility\_weapon::_id_0C48( "emp_grenade_mp", ( 0, 0, 0 ), ( 0, 0, 0 ), 0.05, 0 );
        }

        waitframe;
    }
}

_id_44C9()
{
    for (;;)
    {
        if ( getdvarint( "#x3619c1edfbbb5b689" ) != 0 )
        {
            if ( level.players.size < 2 )
            {
                _func_0101( "Need at least two players to scr_testEMPDrone" );
                continue;
            }

            var_0 = level.players[0];
            var_1 = level.players[1];
            var_2 = spawnstruct();
            var_2._id_EA12 = "emp_drone";
            var_2.owner = var_1;
            var_2._id_7C8C = scripts\cp_mp\utility\killstreak_utility::_id_6E22( var_1 );
            var_2._id_936C = 0;
            var_3 = var_0.origin;
            var_4 = var_1 _id_09B1::_id_5199( var_2, var_3 );
        }

        waitframe;
    }
}

_id_44C5()
{
    for (;;)
    {
        if ( getdvarint( "#x373b32b546fe85421" ) != 0 )
        {
            foreach ( var_1 in level._id_0F4C )
            {
                if ( isdefined( var_1._id_EA0E ) && var_1._id_EA0E._id_EA12 == "emp_drone" )
                    var_1 _id_09B0::_id_519B();
            }
        }

        waitframe;
    }
}

initequipmentoob()
{
    var_0 = _func_0097( "trigger_hurt", "classname" );

    if ( isdefined( level._id_AD0F ) && _func_0106( level._id_AD0F ) && isdefined( var_0 ) && _func_0106( var_0 ) )
        level.equipmentoutofboundstriggers = scripts\engine\_utility::_id_1B9A( level._id_AD0F, var_0 );
    else if ( isdefined( var_0 ) && _func_0106( var_0 ) )
        level.equipmentoutofboundstriggers = var_0;
}

equipmentwatchoob( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        if ( equipmentistouchingoobtrigger() )
            self [[ var_0 ]]();

        waitframe;
    }
}

equipmentistouchingoobtrigger()
{
    if ( !isdefined( level.equipmentoutofboundstriggers ) )
        return 0;

    foreach ( var_1 in level.equipmentoutofboundstriggers )
    {
        if ( !scripts\mp\_outofbounds::_id_83B3( var_1, self ) )
            continue;

        if ( self _meth_81EF( var_1 ) )
            return 1;
    }

    return 0;
}
