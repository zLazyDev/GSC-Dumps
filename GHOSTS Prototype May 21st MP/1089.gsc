
_id_21FD()
{
    _id_048D::_id_3144( "headshot", 50 );
    _id_048D::_id_3144( "execution", 100 );
    _id_048D::_id_3144( "avenger", 50 );
    _id_048D::_id_3144( "defender", 50 );
    _id_048D::_id_3144( "posthumous", 25 );
    _id_048D::_id_3144( "revenge", 50 );
    _id_048D::_id_3144( "double", 50 );
    _id_048D::_id_3144( "triple", 75 );
    _id_048D::_id_3144( "multi", 100 );
    _id_048D::_id_3144( "buzzkill", 100 );
    _id_048D::_id_3144( "firstblood", 100 );
    _id_048D::_id_3144( "comeback", 100 );
    _id_048D::_id_3144( "longshot", 50 );
    _id_048D::_id_3144( "assistedsuicide", 100 );
    _id_048D::_id_3144( "knifethrow", 100 );
    _id_04B6::_id_3137( "damage", 0 );
    _id_04B6::_id_3137( "heavy_damage", 0 );
    _id_04B6::_id_3137( "damaged", 0 );
    _id_04B6::_id_3137( "kill", 1 );
    _id_04B6::_id_3137( "killed", 0 );
    _id_04B6::_id_3137( "healed", 0 );
    _id_04B6::_id_3137( "headshot", 0 );
    _id_04B6::_id_3137( "melee", 0 );
    _id_04B6::_id_3137( "backstab", 0 );
    _id_04B6::_id_3137( "longshot", 0 );
    _id_04B6::_id_3137( "assistedsuicide", 0 );
    _id_04B6::_id_3137( "defender", 0 );
    _id_04B6::_id_3137( "avenger", 0 );
    _id_04B6::_id_3137( "execution", 0 );
    _id_04B6::_id_3137( "comeback", 0 );
    _id_04B6::_id_3137( "revenge", 0 );
    _id_04B6::_id_3137( "buzzkill", 0 );
    _id_04B6::_id_3137( "double", 0 );
    _id_04B6::_id_3137( "triple", 0 );
    _id_04B6::_id_3137( "multi", 0 );
    _id_04B6::_id_3137( "assist", 0 );
    _id_04B6::_id_3137( "firstBlood", 0 );
    _id_04B6::_id_3137( "capture", 1 );
    _id_04B6::_id_3137( "assistedCapture", 1 );
    _id_04B6::_id_3137( "plant", 1 );
    _id_04B6::_id_3137( "defuse", 1 );
    _id_04B6::_id_3137( "vehicleDestroyed", 1 );
    _id_04B6::_id_3137( "3streak", 0 );
    _id_04B6::_id_3137( "4streak", 0 );
    _id_04B6::_id_3137( "5streak", 0 );
    _id_04B6::_id_3137( "6streak", 0 );
    _id_04B6::_id_3137( "7streak", 0 );
    _id_04B6::_id_3137( "8streak", 0 );
    _id_04B6::_id_3137( "9streak", 0 );
    _id_04B6::_id_3137( "10streak", 0 );
    _id_04B6::_id_3137( "regen", 0 );
    _func_0077( "crosshair_red" );
    level._id_0514["money"] = _func_007D( "fx/props/cash_player_drop" );
    level._id_2B86 = 0;
    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_2514 = [];
        var_0._id_2515 = [];
        var_0._id_2511 = [];
        var_0._id_25AC = undefined;
        var_0._id_1EFA = 0;
        var_0._id_30FA = 0;
        var_0._id_25B0 = 0;
        var_0._id_120E = [];
        var_0 thread _id_2963();
        var_0 thread _id_297E();
        var_0 thread _id_2972();
    }
}

_id_120D( var_0, var_1, var_2 )
{
    if ( var_1 < 50 && var_1 > 10 )
        _id_04B6::_id_1E8E( "damage" );
    else
        _id_04B6::_id_1E8E( "heavy_damage" );
}

killedplayernotifysys( var_0, var_1, var_2, var_3 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self notify( "killedPlayerNotify" );
    self endon( "killedPlayerNotify" );

    if ( !_func_0012( self.killsinaframecount ) )
        self.killsinaframecount = 0;

    self.killsinaframecount++;
    wait 0.05;

    if ( self.killsinaframecount > 1 )
        thread notifykilledplayer( var_0, var_1, var_2, var_3, self.killsinaframecount );
    else
        self notify( "got_a_kill", var_1, var_2, var_3 );

    self.killsinaframecount = 0;
}

notifykilledplayer( var_0, var_1, var_2, var_3, var_4 )
{
    for ( var_5 = 0; var_5 < var_4; var_5++ )
    {
        self notify( "got_a_kill", var_1, var_2, var_3 );
        wait 0.05;
    }
}

_id_2513( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1._id_1F28;
    var_5 = self._id_1F28;
    var_6 = _func_0020();
    thread killedplayernotifysys( var_0, var_1, var_2, var_3 );
    thread _id_4103( var_0 );
    self._id_25B0 = _func_0020();
    self._id_25AD = var_1;
    self._id_293C = [];
    level._id_2B86++;
    self._id_120E[var_4] = undefined;

    if ( !_id_0454::_id_2401( var_2 ) && !_id_0454::_id_23F6() && !_id_0454::_id_0536( "specialty_explosivebullets" ) )
    {
        if ( var_2 == "none" )
            return 0;

        if ( var_1._id_0994.size == 1 && !_func_0012( var_1._id_0994[var_1._id_1F28] ) )
        {
            var_10 = _id_0454::_id_1E5B( var_2 );

            if ( var_10 == "weapon_sniper" && var_3 != "MOD_MELEE" && _func_0020() == var_1._id_098D[self._id_1F28]._id_1932 )
            {
                self._id_293C["oneshotkill"] = 1;
                thread _id_048D::_id_44DC( &"SPLASHES_ONE_SHOT_KILL" );
            }
        }

        if ( _func_0012( var_1._id_3DE8 ) && var_1._id_3DE8 == "frag_grenade_mp" )
            self._id_293C["cooking"] = 1;

        if ( _func_0012( self._id_095B ) && self._id_095B )
            _id_095B( var_0, var_2, var_3 );

        if ( level._id_2B86 == 1 )
            _id_192C( var_0, var_2, var_3 );

        if ( self._id_01BC["cur_death_streak"] > 3 )
            _id_0FB5( var_0, var_2, var_3 );

        if ( var_3 == "MOD_HEAD_SHOT" )
        {
            if ( _func_0012( var_1._id_0148 ) )
                _id_17D3( var_0, var_2, var_3 );
            else
                _id_2000( var_0, var_2, var_3 );
        }

        if ( _func_0012( self._id_43E1 ) && self._id_43E1 && _func_0020() - self._id_3A7B <= 5000 )
            self._id_293C["jackintheboxkill"] = 1;

        if ( !_func_00E5( self ) && self._id_125E + 800 < _func_0020() )
            _id_2F6E( var_0 );

        var_11 = 0;

        if ( level._id_3D7E && var_6 - var_1._id_25B0 < 500 )
        {
            if ( var_1._id_25AD != self )
                _id_0A14( var_0, var_2, var_3 );
        }

        var_12 = var_1._id_120E;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( var_14 == self._id_1F28 )
                continue;

            if ( level._id_3D7E && var_6 - var_13 < 500 )
                _id_12DF( var_0, var_2, var_3 );
        }

        __asm_var_clear( 2 )

        if ( _func_0012( var_1._id_0993 ) )
            var_15 = var_1._id_0993;
        else
            var_15 = self._id_01A8;

        if ( _id_2408( self, var_2, var_3, var_15, var_1 ) )
            thread _id_270A( var_0, var_2, var_3 );

        if ( var_1._id_01BC["cur_kill_streak"] > 0 && _func_0012( var_1._id_2530[var_1._id_01BC["cur_kill_streak"] + 1] ) )
            _id_0D44( var_0, var_1, var_2, var_3 );

        thread _id_0EB1( var_0, var_1, var_2, var_3 );
    }

    if ( !_func_0012( self._id_2514[var_4] ) )
        self._id_2514[var_4] = 0;

    if ( !_func_0012( self._id_2515[var_4] ) )
        self._id_2515[var_4] = 0;

    if ( !_func_0012( var_1._id_2511[var_5] ) )
        var_1._id_2511[var_5] = 0;

    self._id_2514[var_4]++;

    if ( self._id_2514[var_4] > self._id_1EFA )
        _id_0454::_id_370F( "killedsameplayer", self._id_2514[var_4] );

    self._id_2515[var_4]++;
    var_1._id_2511[var_5]++;
    var_1._id_25AC = self;
}

_id_2408( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_00E5( var_0 ) && !var_0 _id_0454::_id_246D() && ( var_2 == "MOD_RIFLE_BULLET" || var_2 == "MOD_PISTOL_BULLET" || var_2 == "MOD_HEAD_SHOT" ) && !_id_0454::_id_2401( var_1 ) && !_func_0012( var_0._id_095B ) )
    {
        var_5 = _id_0454::_id_1E5B( var_1 );

        switch ( var_5 )
        {
            case "weapon_pistol":
                var_6 = 800;
                break;
            case "weapon_smg":
                var_6 = 1200;
                break;
            case "weapon_lmg":
            case "weapon_dmr":
            case "weapon_assault":
                var_6 = 1500;
                break;
            case "weapon_sniper":
                var_6 = 2000;
                break;
            case "weapon_shotgun":
                var_6 = 500;
                break;
            case "weapon_projectile":
            default:
                var_6 = 1536;
                break;
        }

        if ( _func_0055( var_3, var_4._id_01A8 ) > var_6 )
        {
            if ( var_0 _meth_80B1( "specialty_holdbreath" ) && var_0 _id_0454::_id_0536( "specialty_holdbreath" ) )
                var_0 _id_0485::_id_2FF7( "ch_longdistance" );

            return 1;
        }
    }

    return 0;
}

_id_0EB1( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0454::_id_1E5B( var_2 );
    var_5 = 0;
    thread _id_0DA8();

    if ( _func_0012( self._id_25AC ) && self._id_25AC == var_1 )
    {
        self._id_25AC = undefined;
        _id_327B( var_0 );
    }

    if ( var_1._id_216A & level._id_2170 )
        _id_0454::_id_21D3( "bulletpenkills", 1 );

    if ( self._id_01BC["rank"] < var_1._id_01BC["rank"] )
        _id_0454::_id_21D3( "higherrankkills", 1 );

    if ( self._id_01BC["rank"] > var_1._id_01BC["rank"] )
        _id_0454::_id_21D3( "lowerrankkills", 1 );

    if ( _func_0012( self._id_21F0 ) && self._id_21F0 )
        _id_0454::_id_21D3( "laststandkills", 1 );

    if ( _func_0012( var_1._id_21F0 ) && var_1._id_21F0 )
        _id_0454::_id_21D3( "laststanderkills", 1 );

    if ( self _meth_80F3() != self._id_2FC7 && self _meth_80F3() != self._id_3556 )
        _id_0454::_id_21D3( "otherweaponkills", 1 );

    var_6 = _func_0020() - var_1._id_3A7B;

    if ( !_id_0454::_id_27B1() )
        var_1 _id_0454::_id_3711( "shortestlife", var_6 );

    var_1 _id_0454::_id_3710( "longestlife", var_6 );

    if ( var_3 != "MOD_MELEE" )
    {
        switch ( var_4 )
        {
            case "weapon_pistol":
            case "weapon_projectile":
            case "weapon_shotgun":
            case "weapon_lmg":
            case "weapon_dmr":
            case "weapon_sniper":
            case "weapon_assault":
            case "weapon_smg":
                _id_0EB2( var_1, var_2, var_3, var_4 );
                break;
            case "weapon_explosive":
            case "weapon_grenade":
                _id_0EB0( var_1, var_2, var_3 );
                break;
            default:
                break;
        }
    }
}

_id_0EB2( var_0, var_1, var_2, var_3 )
{
    var_4 = self;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;

    switch ( var_3 )
    {
        case "weapon_pistol":
            var_5 = "pistolkills";
            var_6 = "pistolheadshots";
            break;
        case "weapon_smg":
            var_5 = "smgkills";
            var_6 = "smgheadshots";
            break;
        case "weapon_assault":
            var_5 = "arkills";
            var_6 = "arheadshots";
            break;
        case "weapon_projectile":
            if ( _func_009A( var_1 ) == "rocketlauncher" )
                var_5 = "rocketkills";

            break;
        case "weapon_dmr":
            var_5 = "dmrkills";
            var_6 = "dmrheadshots";
            break;
        case "weapon_sniper":
            var_5 = "sniperkills";
            var_6 = "sniperheadshots";
            break;
        case "weapon_shotgun":
            var_5 = "shotgunkills";
            var_6 = "shotgunheadshots";
            var_7 = "shotgundeaths";
            break;
        case "weapon_lmg":
            var_5 = "lmgkills";
            var_6 = "lmgheadshots";
            break;
        default:
            break;
    }

    if ( _func_0012( var_5 ) )
        var_4 _id_0454::_id_21D3( var_5, 1 );

    if ( _func_0012( var_6 ) && var_2 == "MOD_HEAD_SHOT" )
        var_4 _id_0454::_id_21D3( var_6, 1 );

    if ( _func_0012( var_7 ) && !_id_0454::_id_27B1() )
        var_0 _id_0454::_id_21D3( var_7, 1 );

    if ( var_4 _meth_8109() > 0.5 )
    {
        var_4 _id_0454::_id_21D3( "adskills", 1 );
        var_8 = _func_006C( var_1, "thermal" );

        if ( var_8 || _func_006C( var_1, "acog" ) || _func_006C( var_1, "scope" ) )
            var_4 _id_0454::_id_21D3( "scopedkills", 1 );

        if ( var_8 )
        {
            var_4 _id_0454::_id_21D3( "thermalkills", 1 );
            return;
        }
    }
    else
        var_4 _id_0454::_id_21D3( "hipfirekills", 1 );
}

_id_0EB0( var_0, var_1, var_2 )
{
    var_3 = self;

    switch ( var_1 )
    {
        case "frag_grenade_mp":
            var_3 _id_0454::_id_21D3( "fragkills", 1 );
            var_3 _id_0454::_id_21D3( "grenadekills", 1 );
            var_4 = 1;
            break;
        case "c4_mp":
            var_3 _id_0454::_id_21D3( "c4kills", 1 );
            var_4 = 1;
            break;
        case "semtex_mp":
            var_3 _id_0454::_id_21D3( "semtexkills", 1 );
            var_3 _id_0454::_id_21D3( "grenadekills", 1 );
            var_4 = 1;
            break;
        case "claymore_mp":
            var_3 _id_0454::_id_21D3( "claymorekills", 1 );
            var_4 = 1;
            break;
        case "throwingknife_mp":
            var_3 _id_0454::_id_21D3( "throwingknifekills", 1 );
            thread _id_048D::_id_44DC( &"SPLASHES_KNIFETHROW" );
            var_4 = 1;
            break;
        default:
            var_4 = 0;
            break;
    }

    if ( var_4 )
        var_3 _id_0454::_id_21D3( "equipmentkills", 1 );
}

_id_0DA8()
{
    self._id_25B1 = 0;

    if ( !_func_0012( self._id_25AE ) )
    {
        self._id_25AE = self._id_01A8;
        self._id_2588 = _func_0020();
        return;
    }

    if ( _func_0055( self._id_25AE, self._id_01A8 ) < 512 && _func_0020() - self._id_2588 > 5000 )
    {
        _id_0454::_id_21D3( "mostcamperkills", 1 );
        self._id_25B1 = 1;
    }

    self._id_25AE = self._id_01A8;
    self._id_2588 = _func_0020();
}

_id_0FEE( var_0 )
{

}

_id_302F( var_0 )
{
    self._id_293C["proximityAssist"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_PROXIMITYASSIST" );
    thread _id_048D::_id_1EAD( "proximityassist" );
}

_id_3030( var_0 )
{
    self._id_293C["proximityKill"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_PROXIMITYKILL" );
    thread _id_048D::_id_1EAD( "proximitykill" );
}

_id_270A( var_0, var_1, var_2 )
{
    self._id_293C["longshot"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_LONGSHOT" );
    thread _id_048D::_id_1EAD( "longshot", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "longshot" );
    _id_0454::_id_21D3( "longshots", 1 );
    thread _id_044A::_id_26FA( var_0, "longshot" );
}

_id_17D3( var_0, var_1, var_2 )
{
    self._id_293C["execution"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_EXECUTION" );
    thread _id_048D::_id_1EAD( "execution", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "execution" );
    thread _id_044A::_id_26FA( var_0, "execution" );
}

_id_2000( var_0, var_1, var_2 )
{
    self._id_293C["headshot"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_HEADSHOT" );
    thread _id_048D::_id_1EAD( "headshot", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "headshot" );
    thread _id_044A::_id_26FA( var_0, "headshot" );
}

_id_0A14( var_0, var_1, var_2 )
{
    self._id_293C["avenger"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_AVENGER" );
    thread _id_048D::_id_1EAD( "avenger", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "avenger" );
    thread _id_044A::_id_26FA( var_0, "avenger" );
    _id_0454::_id_21D3( "avengekills", 1 );
}

_id_095B( var_0, var_1, var_2 )
{
    self._id_293C["assistedsuicide"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_ASSISTEDSUICIDE" );
    thread _id_048D::_id_1EAD( "assistedsuicide", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "assistedsuicide" );
    thread _id_044A::_id_26FA( var_0, "assistedsuicide" );
}

_id_12DF( var_0, var_1, var_2 )
{
    self._id_293C["defender"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_DEFENDER" );
    thread _id_048D::_id_1EAD( "defender", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "defender" );
    thread _id_044A::_id_26FA( var_0, "defender" );
    _id_0454::_id_21D3( "rescues", 1 );
}

_id_2F6E( var_0 )
{
    self._id_293C["posthumous"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_POSTHUMOUS" );
    thread _id_048D::_id_1EAD( "posthumous" );
    thread _id_044A::_id_26FA( var_0, "posthumous" );
}

_id_0A2F( var_0 )
{
    self _meth_80CA( "backstab" );
}

_id_327B( var_0 )
{
    self._id_293C["revenge"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_REVENGE" );
    thread _id_048D::_id_1EAD( "revenge" );
    _id_04B6::_id_1E8E( "revenge" );
    thread _id_044A::_id_26FA( var_0, "revenge" );
    _id_0454::_id_21D3( "revengekills", 1 );
}

_id_2A2B( var_0, var_1 )
{
    if ( var_1 == 2 )
    {
        thread _id_048D::_id_44DC( &"SPLASHES_DOUBLEKILL" );
        _id_04B6::_id_1E8E( "double" );
    }
    else if ( var_1 == 3 )
    {
        thread _id_048D::_id_44DC( &"SPLASHES_TRIPLEKILL" );
        _id_04B6::_id_1E8E( "triple" );
        thread _id_0454::_id_3D8C( "callout_3xkill", self );
    }
    else
    {
        thread _id_048D::_id_44DC( &"SPLASHES_MULTIKILL" );
        _id_04B6::_id_1E8E( "multi" );
        thread _id_0454::_id_3D8C( "callout_3xpluskill", self );
    }

    thread _id_044A::_id_26FF( var_0, var_1 );
    _id_0454::_id_3710( "multikill", var_1 );
    _id_0454::_id_21D3( "mostmultikills", 1 );
}

_id_192C( var_0, var_1, var_2 )
{
    self._id_293C["firstblood"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_FIRSTBLOOD" );
    thread _id_048D::_id_1EAD( "firstblood", undefined, var_1, var_2 );
    thread _id_044A::_id_26FA( var_0, "firstblood" );
    _id_04B6::_id_1E8E( "firstBlood" );
    thread _id_0454::_id_3D8C( "callout_firstblood", self );
}

_id_44B4( var_0 )
{

}

_id_0D44( var_0, var_1, var_2, var_3 )
{
    self._id_293C["buzzkill"] = var_1._id_01BC["cur_kill_streak"];
    thread _id_048D::_id_44DC( &"SPLASHES_BUZZKILL" );
    thread _id_048D::_id_1EAD( "buzzkill", undefined, var_2, var_3 );
    _id_04B6::_id_1E8E( "buzzkill" );
    thread _id_044A::_id_26FA( var_0, "buzzkill" );
}

_id_0FB5( var_0, var_1, var_2 )
{
    self._id_293C["comeback"] = 1;
    thread _id_048D::_id_44DC( &"SPLASHES_COMEBACK" );
    thread _id_048D::_id_1EAD( "comeback", undefined, var_1, var_2 );
    _id_04B6::_id_1E8E( "comeback" );
    thread _id_044A::_id_26FA( var_0, "comeback" );
    _id_0454::_id_21D3( "comebacks", 1 );
}

_id_146D()
{
    var_0 = self._id_1F28;

    for ( var_1 = 0; var_1 < level._id_2EEE.size; var_1++ )
    {
        if ( _func_0012( level._id_2EEE[var_1]._id_2514[var_0] ) )
            level._id_2EEE[var_1]._id_2514[var_0] = undefined;

        if ( _func_0012( level._id_2EEE[var_1]._id_2515[var_0] ) )
            level._id_2EEE[var_1]._id_2515[var_0] = undefined;

        if ( _func_0012( level._id_2EEE[var_1]._id_2511[var_0] ) )
            level._id_2EEE[var_1]._id_2511[var_0] = undefined;
    }
}

_id_2972()
{
    level endon( "end_game" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "healed" );
        _id_04B6::_id_1E8E( "healed" );
    }
}

_id_4103( var_0 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    self notify( "updateRecentKills" );
    self endon( "updateRecentKills" );
    self._id_30FA++;
    wait 1.0;

    if ( self._id_30FA > 1 )
        _id_2A2B( var_0, self._id_30FA );

    self._id_30FA = 0;
}

_id_2963()
{
    level endon( "end_game" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "hijacker", var_0, var_1 );
        thread _id_048D::_id_44DC( &"SPLASHES_HIJACKER" );
        thread _id_048D::_id_1EAD( "hijacker", 100 );
        var_2 = "hijacked_airdrop";
        var_3 = "ch_hijacker";

        switch ( var_0 )
        {
            case "sentry":
                var_2 = "hijacked_sentry";
                break;
            case "juggernaut":
                var_2 = "hijacked_juggernaut";
                break;
            case "remote_tank":
                var_2 = "hijacked_remote_tank";
                break;
            case "mega":
            case "emergency_airdrop":
                var_2 = "hijacked_emergency_airdrop";
                var_3 = "ch_newjack";
                break;
            default:
                break;
        }

        if ( _func_0012( var_1 ) )
            var_1 _id_047F::_id_2EC5( var_2, self );

        self notify( "process", var_3 );
    }
}

_id_297E()
{
    level endon( "end_game" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "objective", var_0 );

        switch ( var_0 )
        {
            case "captured":
                _id_04B6::_id_1E8E( "capture" );

                if ( _func_0012( self._id_0148 ) && self._id_0148 )
                {
                    thread _id_047F::_id_3AAA( "heroic", 100 );
                    thread _id_048D::_id_1EAD( "reviver", 100 );
                }

                break;
            case "assistedCapture":
                break;
            case "plant":
                _id_04B6::_id_1E8E( "plant" );
                break;
            case "defuse":
                _id_04B6::_id_1E8E( "defuse" );
                break;
        }
    }
}
