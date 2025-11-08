
_id_21FD()
{
    level._id_252A["specialty_longersprint_ks"] = ::_id_3F67;
    level._id_252A["specialty_fastreload_ks"] = ::_id_3F8B;
    level._id_252A["specialty_scavenger_ks"] = ::_id_3F88;
    level._id_252A["specialty_blindeye_ks"] = ::_id_3F59;
    level._id_252A["specialty_paint_ks"] = ::_id_3F7A;
    level._id_252A["specialty_hardline_ks"] = ::_id_3F68;
    level._id_252A["specialty_coldblooded_ks"] = ::_id_3F5B;
    level._id_252A["specialty_quickdraw_ks"] = ::_id_3F7E;
    level._id_252A["specialty_assists_ks"] = ::_id_3F52;
    level._id_252A["_specialty_blastshield_ks"] = ::_id_3F58;
    level._id_252A["specialty_detectexplosive_ks"] = ::_id_3F8A;
    level._id_252A["specialty_autospot_ks"] = ::_id_3F6E;
    level._id_252A["specialty_bulletaccuracy_ks"] = ::_id_3F8F;
    level._id_252A["specialty_quieter_ks"] = ::_id_3F5D;
    level._id_252A["specialty_stalker_ks"] = ::_id_3F8E;
    level._id_252A["specialty_marathon_ks"] = ::_id_3F75;
    level._id_252A["specialty_bulletpenetration_ks"] = ::_id_3F5A;
    level._id_252A["specialty_explosivedamage_ks"] = ::_id_3F66;
    level._id_252A["all_perks_bonus"] = ::_id_3F4F;
    level._id_252A["speed_boost"] = ::_id_3F8C;
    level._id_252A["refill_grenades"] = ::_id_3F80;
    level._id_252A["refill_ammo"] = ::_id_3F7F;
    level._id_252A["regen_faster"] = ::_id_3F81;
}

_id_3F8C( var_0, var_1 )
{
    _id_1507( "specialty_juiced", "speed_boost" );
    return 1;
}

_id_3F80( var_0, var_1 )
{
    _id_1507( "specialty_refill_grenades", "refill_grenades" );
    return 1;
}

_id_3F7F( var_0, var_1 )
{
    _id_1507( "specialty_refill_ammo", "refill_ammo" );
    return 1;
}

_id_3F81( var_0, var_1 )
{
    _id_1507( "specialty_regenfaster", "regen_faster" );
    return 1;
}

_id_3F4F()
{

}

_id_3F59( var_0, var_1 )
{
    _id_1562( "specialty_blindeye" );
}

_id_3F7A( var_0, var_1 )
{
    _id_1562( "specialty_paint" );
}

_id_3F52( var_0, var_1 )
{
    _id_1562( "specialty_assists" );
}

_id_3F8F( var_0, var_1 )
{
    _id_1562( "specialty_bulletaccuracy" );
}

_id_3F8E( var_0, var_1 )
{
    _id_1562( "specialty_stalker" );
}

_id_3F67( var_0, var_1 )
{
    _id_1562( "specialty_longersprint" );
}

_id_3F8B( var_0, var_1 )
{
    _id_1562( "specialty_fastreload" );
}

_id_3F88( var_0, var_1 )
{
    _id_1562( "specialty_scavenger" );
}

_id_3F68( var_0, var_1 )
{
    _id_1562( "specialty_hardline" );
    _id_04B6::_id_373F();
}

_id_3F5B( var_0, var_1 )
{
    _id_1562( "specialty_coldblooded" );
}

_id_3F7E( var_0, var_1 )
{
    _id_1562( "specialty_quickdraw" );
}

_id_3F58( var_0, var_1 )
{
    _id_1562( "_specialty_blastshield" );
}

_id_3F8A( var_0, var_1 )
{
    _id_1562( "specialty_detectexplosive" );
}

_id_3F6E( var_0, var_1 )
{
    _id_1562( "specialty_autospot" );
}

_id_3F50( var_0, var_1 )
{
    _id_1562( "specialty_heartbreaker" );
}

_id_3F5D( var_0, var_1 )
{
    _id_1562( "specialty_quieter" );
}

_id_3F75( var_0, var_1 )
{
    _id_1562( "specialty_marathon" );
}

_id_3F5A( var_0, var_1 )
{
    _id_1562( "specialty_bulletpenetration" );
}

_id_3F66( var_0, var_1 )
{
    _id_1562( "specialty_explosivedamage" );
}

_id_1562( var_0 )
{
    _id_0454::_id_1EA8( var_0, 0 );
    thread _id_4404( var_0 );
    thread _id_0EA7( var_0 );
    _id_044A::_id_26FD( var_0 + "_ks", self._id_01A8 );
}

_id_1507( var_0, var_1 )
{
    _id_0454::_id_1EA8( var_0, 0 );

    if ( _func_0012( var_1 ) )
        _id_044A::_id_26FD( var_1, self._id_01A8 );
}

_id_4404( var_0 )
{
    self endon( "disconnect" );
    self waittill( "death" );
    _id_0454::_id_057A( var_0 );
}

_id_0EA7( var_0 )
{
    var_1 = _id_046E::_id_1D90( var_0 );

    if ( var_1 != "specialty_null" )
    {
        _id_0454::_id_1EA8( var_1, 0 );
        thread _id_4404( var_1 );
    }
}

_id_2423( var_0 )
{
    for ( var_1 = 1; var_1 < 4; var_1++ )
    {
        if ( _func_0012( self._id_01BC["killstreaks"][var_1]._id_3C23 ) && self._id_01BC["killstreaks"][var_1]._id_3C23 == var_0 )
        {
            if ( self._id_01BC["killstreaks"][var_1]._id_0A12 )
                return 1;
        }
    }

    return 0;
}
