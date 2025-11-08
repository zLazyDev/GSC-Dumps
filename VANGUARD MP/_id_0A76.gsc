
_id_8E2C()
{
    if ( istrue( self._id_ED21 ) )
        _id_6FF4();
}

kittoicon( var_0 )
{
    switch ( var_0 )
    {
        case 1:
        default:
            return "popup_safeguard_levelup";
        case 2:
            return "icon_ks_heli_attack_hud";
        case 3:
        case 8:
            return "icon_ks_air_super_hud";
        case 4:
            return "icon_ks_jugg_hud";
        case 5:
            return "icon_ks_sat_com_hud";
        case 6:
            return "popup_safeguard_revived";
        case 7:
            return "icon_ks_skylark_uav_hud";
        case 9:
            return "icon_ks_sentry_gun_hud";
        case 10:
            return "icon_ks_maniac_hud";
    }
}

kittohintstring( var_0 )
{
    switch ( var_0 )
    {
        case 1:
        default:
            return &"MP/HOLD_TO_EQUIP_TACOPS_SPAWNER";
        case 2:
            return &"MP/HOLD_TO_EQUIP_TACOPS_COPTER";
        case 3:
        case 8:
            return &"MP/HOLD_TO_EQUIP_TACOPS_ARTILLERY";
        case 4:
            return &"MP/HOLD_TO_EQUIP_TACOPS_JUGG";
        case 5:
            return &"MP/HOLD_TO_EQUIP_TACOPS_SPOTTER";
        case 6:
            return &"MP/HOLD_TO_EQUIP_TACOPS_MEDIC";
        case 7:
            return &"MP/HOLD_TO_EQUIP_TACOPS_STEALTH";
        case 9:
            return &"MP/HOLD_TO_EQUIP_TACOPS_TURRET";
        case 10:
            return &"MP/HOLD_TO_EQUIP_TACOPS_GAS";
    }
}

_id_526F( var_0 )
{
    foreach ( var_2 in var_0 )
        var_2 enabletacopskit();
}

_id_827D()
{
    level._id_EFAE = [];
    level._id_EFAE["allies"] = [ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ];
    level._id_EFAE["axis"] = [ 11, 12, 13, 14, 15, 16, 17, 18, 19, 20 ];
    level thread _id_9A30();
}

createtacopskitstation( var_0, var_1, var_2, var_3 )
{
    var_4 = spawn( "script_model", var_1 );
    var_4 setmodel( "prop_suitcase_bomb" );
    var_4.kittype = var_0;
    var_4.forteam = var_2;

    if ( !istrue( var_3 ) )
        var_4 enabletacopskit();

    if ( !isdefined( level.tacopsstations ) )
        level.tacopsstations = [];

    level.tacopsstations[level.tacopsstations.size] = var_4;
}

enabletacopskit()
{
    self makeusable();
    thread tacopskitsuseteamupdater();
    var_0 = kittoicon( self.kittype );
    self.curobjid = createkitobjective( var_0, self.forteam );
    scripts\mp\_gameobjects::setusetext( &"MP/PLANTING_EXPLOSIVE" );
    self sethintstring( kittohintstring( self.kittype ) );
    self setusepriority( 0 );
    level thread tacopskitstationonuse( self );
}

tacopskitsuseteamupdater()
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        setusablebyteam( self.forteam );
        level waittill( "joined_team" );
    }
}

setusablebyteam( var_0 )
{
    foreach ( var_2 in level.players )
    {
        if ( var_2.team != var_0 || isdefined( var_2.tacopskit ) )
        {
            self disableplayeruse( var_2 );
            continue;
        }

        self enableplayeruse( var_2 );
    }
}

tacopskitstationonuse( var_0 )
{
    level endon( "game_ended" );
    var_0 waittill( "trigger", var_1 );
    var_1.tacopskit = var_0.kittype;
    var_2 = [];

    switch ( var_0.kittype )
    {
        case 1:
        default:
            if ( var_1.team == "allies" )
                _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_beacons", var_1 );
            else
                _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_beacons", var_1 );

            var_1 scripts\mp\_supers::_id_6FF7( "super_tac_ops_spawn" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tac_ops_spawn";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_COMMAND_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_COMMAND_2";
            break;
        case 5:
            if ( var_1.team == "allies" )
                _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_sigint", var_1 );
            else
                _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_intel", var_1 );

            var_1 _id_711B();
            var_1 scripts\mp\_supers::_id_6FF7( "super_tacops_uav" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tacops_uav";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_SIGINT_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_SIGINT_2";
            var_2[2] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_SIGINT_3";
            break;
        case 2:
            _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_jtac", var_1 );
            var_1 scripts\mp\_supers::_id_6FF7( "super_tacops_heli" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tacops_heli";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_AIR_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_AIR_2";
            break;
        case 10:
            _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_bio", var_1 );
            var_1 scripts\mp\_supers::_id_6FF7( "super_tac_ops_gas" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tac_ops_gas";
            var_1._id_ED0E = 1;
            var_2[0] = &"MISC_MESSAGES_MP_TO_ALLY_ROLE_GAS_1";
            var_2[1] = &"MISC_MESSAGES_MP_TO_ALLY_ROLE_GAS_2";
            break;
        case 3:
        case 8:
            _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_artillery", var_1 );
            var_1 scripts\mp\_supers::_id_6FF7( "super_tacops_artillery" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tacops_artillery";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_ARTILLERY_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_ARTILLERY_2";
            break;
        case 4:
            _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_armor", var_1 );
            var_1 scripts\mp\_supers::_id_6FF7( "super_tacops_juggernaut" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tacops_juggernaut";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_JUGG_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_JUGG_2";
            break;
        case 7:
            _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_scout", var_1 );
            var_1 _id_6FF4();
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_STEALTH_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_STEALTH_2";
            break;
        case 6:
            if ( var_1.team == "allies" )
                _id_0A75::_id_BEC0( "dx_mpb_ovl_rolesa_medic8", var_1 );
            else
                _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_medic", var_1 );

            var_1 scripts\mp\_supers::_id_6FF7( "super_tac_ops_supply_pack" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tac_ops_supply_pack";
            var_1._id_ED19 = 1;
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_MEDIC_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_MEDIC_2";
            break;
        case 9:
            _id_0A75::_id_BEC0( "dx_mpb_aqcm_rolesb_engineer", var_1 );
            var_1 scripts\mp\_supers::_id_6FF7( "super_tacops_turret" );
            var_1 scripts\mp\_supers::_id_6FF9( 400000 );
            var_1.pers["tac_ops_super"] = "super_tacops_turret";
            var_2[0] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_ENGINEER_1";
            var_2[1] = &"MISC_MESSAGES_MP/TO_ALLY_ROLE_ENGINEER_2";
            break;
    }

    var_1 thread _id_480C( var_2 );
    var_1 _id_4AF1();
    var_0 delete();
}

_id_6FF4()
{
    self._id_ED21 = 1;
    scripts\mp\utility\_perk::giveperk( "specialty_coldblooded" );
    scripts\mp\utility\_perk::giveperk( "specialty_tracker_jammer" );
    scripts\mp\utility\_perk::giveperk( "specialty_blindeye" );
    scripts\mp\utility\_perk::giveperk( "specialty_engineer" );
    scripts\mp\utility\_perk::giveperk( "specialty_ghost" );
}

_id_480C( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        scripts\mp\gametypes\tac_ops.gsc::_id_F8D0( var_2, 5 );
        wait 0.5;
    }
}

_id_4AF1()
{
    for ( var_0 = 0; var_0 < level.tacopsstations.size; var_0++ )
    {
        if ( isdefined( level.tacopsstations[var_0] ) )
            level.tacopsstations[var_0] disableplayeruse( self );
    }

    var_1 = level._id_ED11[self.team];

    for ( var_0 = 0; var_0 < var_1.size; var_0++ )
    {
        if ( isdefined( var_1[var_0] ) )
            _id_07F9::_id_A89E( var_1[var_0], self );
    }
}

createkitobjective( var_0, var_1 )
{
    var_2 = _id_07F9::_id_C57D( 10 );

    if ( var_2 == -1 )
        return -1;

    _id_07F9::_id_A867( var_2, "invisible", ( 0, 0, 0 ), var_0 );
    _id_07F9::_id_FB93( var_2, self );
    _id_07F9::_id_FB9E( var_2, "active" );
    _id_07F9::_id_FB8F( var_2, var_0 );

    if ( isdefined( level._id_A91D ) )
        [[ level._id_A91D ]]( var_2 );

    if ( !isdefined( level._id_ED11 ) )
    {
        level._id_ED11 = [];
        level._id_ED11["allies"] = [];
        level._id_ED11["axis"] = [];
    }

    level._id_ED11[var_1][level._id_ED11[var_1].size] = var_2;
    _id_07F9::_id_A89F( var_2 );

    foreach ( var_4 in level.players )
    {
        if ( isdefined( var_4.team ) && var_4.team == var_1 )
        {
            _id_07F9::_id_A89D( var_2, var_4 );
            continue;
        }

        _id_07F9::_id_A89E( var_2, var_4 );
    }

    return var_2;
}

_id_90D2()
{
    if ( !isdefined( level._id_ED11 ) )
        return;

    foreach ( var_1 in level._id_ED11[self.team] )
        _id_07F9::_id_A89D( var_1, self );

    foreach ( var_1 in level._id_ED11[scripts\mp\utility\_game::_id_6BE2( self.team )[0]] )
        _id_07F9::_id_A89E( var_1, self );
}

_id_711B()
{
    thread _id_E444();
}

_id_9A30()
{
    level endon( "game_ended" );
    level._id_B7FF = [];
    level._id_B7FE["allies"] = [];
    level._id_B7FE["axis"] = [];
}

_id_9542()
{
    level endon( "game_ended" );
    self endon( "listenDisconnectSpotted" );
    self waittill( "disconnect" );
    _id_C160( self );
}

_id_C160( var_0 )
{
    var_1 = var_0 _meth_8130();

    if ( isdefined( level._id_B7FE["allies"][var_1] ) )
    {
        var_2 = level._id_B7FE["allies"][var_1];
        level._id_B7FE["allies"][var_1] = undefined;
        level._id_EFAE["allies"][level._id_EFAE["allies"].size] = var_2;
    }

    if ( isdefined( level._id_B7FE["axis"][var_1] ) )
    {
        var_2 = level._id_B7FE["axis"][var_1];
        level._id_B7FE["axis"][var_1] = undefined;
        level._id_EFAE["axis"][level._id_EFAE["axis"].size] = var_2;
    }
}

_id_E435( var_0 )
{
    if ( !isdefined( var_0._id_ED1F ) )
    {
        var_0 thread _id_E431();
        var_0._id_ED1F = scripts\mp\utility\_game::_id_6BE2( var_0.team )[0];
        var_1 = scripts\mp\utility\_teams::getteamdata( scripts\mp\utility\_game::_id_6BE2( var_0.team )[0], "players" );

        foreach ( var_3 in var_1 )
        {

        }
    }
    else
        _id_C1AC( var_0 );
}

_id_E431()
{
    self endon( "disconnect" );
    self endon( "refresh_spot_timer" );
    level endon( "game_ended" );
    scripts\engine\_utility::waittill_notify_or_timeout( "death", 3 );
    _id_FB28( self );
}

_id_C1AC( var_0 )
{
    var_0 notify( "refresh_spot_timer" );
    var_0 thread _id_E431();
}

_id_FB28( var_0 )
{
    if ( !isdefined( var_0._id_ED1F ) )
        return;

    var_1 = level._id_B7FE[scripts\mp\utility\_game::_id_6BE2( var_0._id_ED1F )[0]];
    var_2 = scripts\mp\utility\_teams::getteamdata( var_0._id_ED1F, "players" );
    var_0._id_ED1F = undefined;

    foreach ( var_4 in var_2 )
    {

    }
}

_id_7374( var_0 )
{
    wait 5;

    if ( isbot( var_0 ) == 0 )
        var_0 thread _id_E444();
}

_id_E444()
{
    for (;;)
    {
        var_0 = scripts\mp\utility\_teams::getteamdata( scripts\mp\utility\_game::_id_6BE2( self.team )[0], "players" );

        foreach ( var_2 in var_0 )
        {
            if ( !isdefined( var_2 ) || var_2 == self || !scripts\mp\utility\_player::_id_89ED( var_2 ) || istrue( var_2._id_ED21 ) )
                continue;

            if ( distancesquared( self _meth_8132(), var_2 _meth_8132() ) < 7290000 )
            {
                if ( _func_0201( self _meth_8132(), var_2 _meth_8132(), 0, self ) )
                    _id_E435( var_2 );
            }
        }

        wait 0.333;
    }
}

_id_F1D2( var_0 )
{
    if ( !isdefined( level._id_ED24 ) )
        level._id_ED24 = [];

    if ( !isdefined( level._id_ED24[var_0.owner.team] ) )
        level._id_ED24[var_0.owner.team] = [];

    var_1 = level._id_ED24[var_0.owner.team].size;

    if ( var_1 >= 4 )
    {
        var_2 = level._id_ED24[var_0.owner.team][0];
        level._id_ED24[var_0.owner.team] = scripts\engine\_utility::_id_1BC4( level._id_ED24[var_0.owner.team], 0 );
        var_2 _id_4EA7();
    }

    var_0.team = var_0.owner.team;
    var_0._id_F17A = ( var_0.angles[0], var_0.angles[1], 0 );
    var_0 waittill( "missile_stuck" );
    var_3 = _id_4059( self, var_0.origin );
    var_1 = level._id_ED24[var_3.owner.team].size;
    level._id_ED24[var_0.owner.team][var_1] = var_3;
    var_0 delete();
}

_id_4EA7()
{
    self delete();
}

_id_EB56()
{
    level endon( "game_ended" );
    self waittill( "death" );
    _id_4EA7();
}

_id_24BA()
{
    return 1;
}

_id_24BB()
{
    self _meth_8529( "tac_ops_supply_pack_grenade_mp" );
    return 1;
}

_id_4059( var_0, var_1 )
{
    var_2 = "equipment";
    var_3 = 20;
    var_4 = 20;
    var_5 = spawn( "script_model", var_1 + ( 0, 0, 10 ) );
    var_6 = "equipment_resupply_bag";
    var_5 _meth_85AE();
    var_5 setmodel( var_6 );
    var_5.owner = var_0;
    var_5.team = var_0.team;
    var_5._id_04B6 = var_2;
    var_7 = spawn( "trigger_radius", var_1, 0, var_3, var_4 );
    var_7 thread _id_10C10( var_5 );
    var_7 thread _id_10C0F( var_5 );
    return var_5;
}

_id_10C0F( var_0 )
{
    self endon( "death" );
    var_0 waittill( "death" );

    if ( isdefined( self ) )
        self delete();
}

_id_10C10( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "trigger", var_1 );

        if ( !isplayer( var_1 ) || !isalive( var_1 ) )
            continue;

        level._id_ED24[var_0.team] = scripts\engine\_utility::_id_1BBE( level._id_ED24[var_0.team], var_0 );
        var_1._id_0219 = var_1._id_029D;
        scripts\mp\_weapons::_id_CBAA( var_1 );
        var_1 playsoundtoplayer( "scavenger_pack_pickup", var_1, var_1 );
        var_0 delete();
    }
}

_id_711A()
{
    scripts\mp\_supers::_id_6FF7( "super_tacops_heli", 1 );
}

_id_FE79()
{
    return 1;
}

_id_FE27()
{
    return 1;
}

_id_FEEC()
{
    return 1;
}

_id_10C23( var_0 )
{
    self endon( "disconnect" );
    self endon( "microTurret_spawned" );
    self endon( "microTurret_end" );
    self waittill( "equip_deploy_end", var_1, var_2, var_3, var_4 );
    scripts\mp\_supers::_id_6FF9( 400000 );
}

_id_FEEF()
{
    return 1;
}

_id_FE87()
{
    thread scripts\mp\gametypes\cmd.gsc::_id_6FA8();
    return 1;
}
