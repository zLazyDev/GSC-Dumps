
_id_1EAB( var_0 )
{
    var_1 = var_0;

    for ( var_4 = _func_00B7( var_1 ); _func_0012( var_4 ); var_4 = _func_00B8( var_1, var_4 ) )
    {
        var_2 = var_1[var_4];

        if ( _func_006C( var_2, "lightweight" ) || _func_006C( var_2, "bulletaccuracy" ) || _func_006C( var_2, "marksman" ) )
        {
            var_3 = _func_0070( var_2, "_" );
            _id_0454::_id_1EA8( var_3[0] + "_" + var_3[1], 0, var_3[2] );
            continue;
        }

        if ( _func_006C( var_2, "specialty_stun_resistance" ) )
        {
            var_3 = _func_0070( var_2, "_" );
            _id_0454::_id_1EA8( var_3[0] + "_" + var_3[1] + "_" + var_3[2], 0, var_3[3] );
            continue;
        }

        _id_0454::_id_1EA8( var_2, 0 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_1EB3( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_lightweight_3";
            break;
        case 2:
            var_1[var_1.size] = "specialty_lightweight_3";
            var_1[var_1.size] = "specialty_fastreload";
            break;
        case 3:
            var_1[var_1.size] = "specialty_lightweight_4";
            var_1[var_1.size] = "specialty_marathon";
            var_1[var_1.size] = "specialty_fastreload";
            break;
        case 4:
            var_1[var_1.size] = "specialty_lightweight_7";
            var_1[var_1.size] = "specialty_marathon";
            var_1[var_1.size] = "specialty_fastreload";
            break;
        case 5:
            var_1[var_1.size] = "specialty_lightweight_7";
            var_1[var_1.size] = "specialty_marathon";
            var_1[var_1.size] = "specialty_stalker";
            var_1[var_1.size] = "specialty_fastreload";
            break;
    }

    self._id_01BC["loadoutPerks"] = var_1;
    _id_1EAB( var_1 );
}

_id_1E9B( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_bulletaccuracy_10";
            break;
        case 2:
            var_1[var_1.size] = "specialty_bulletaccuracy_10";
            var_1[var_1.size] = "specialty_reducedsway";
            break;
        case 3:
            var_1[var_1.size] = "specialty_bulletaccuracy_10";
            var_1[var_1.size] = "specialty_reducedsway";
            var_1[var_1.size] = "specialty_quickswap";
            break;
        case 4:
            var_1[var_1.size] = "specialty_bulletaccuracy_10";
            var_1[var_1.size] = "specialty_reducedsway";
            var_1[var_1.size] = "specialty_quickswap";
            var_1[var_1.size] = "specialty_marksman_10";
            break;
        case 5:
            var_1[var_1.size] = "specialty_bulletaccuracy_10";
            var_1[var_1.size] = "specialty_reducedsway";
            var_1[var_1.size] = "specialty_quickswap";
            var_1[var_1.size] = "specialty_marksman_10";
            var_1[var_1.size] = "specialty_quickdraw";
            break;
    }

    var_2 = _id_0454::_id_0FB4( var_1, self._id_01BC["loadoutPerks"] );
    self._id_01BC["loadoutPerks"] = var_2;
    _id_1EAB( var_1 );
}

_id_1EB4( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_spygame";
            break;
        case 2:
            var_1[var_1.size] = "specialty_blindeye";
            var_1[var_1.size] = "specialty_spygame";
            break;
        case 3:
            var_1[var_1.size] = "specialty_spygame";
            var_1[var_1.size] = "specialty_blindeye";
            var_1[var_1.size] = "specialty_coldblooded";
            break;
        case 4:
            var_1[var_1.size] = "specialty_spygame";
            var_1[var_1.size] = "specialty_quieter";
            var_1[var_1.size] = "specialty_blindeye";
            var_1[var_1.size] = "specialty_coldblooded";
            var_1[var_1.size] = "specialty_heartbreaker";
            break;
        case 5:
            var_1[var_1.size] = "specialty_spygame";
            var_1[var_1.size] = "specialty_quieter";
            var_1[var_1.size] = "specialty_blindeye";
            var_1[var_1.size] = "specialty_coldblooded";
            var_1[var_1.size] = "specialty_heartbreaker";
            var_1[var_1.size] = "specialty_quieter";
            break;
    }

    var_2 = _id_0454::_id_0FB4( var_1, self._id_01BC["loadoutPerks"] );
    self._id_01BC["loadoutPerks"] = var_2;
    _id_1EAB( var_1 );
}

_id_1E92( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_paint";
            var_1[var_1.size] = "specialty_paint_pro";
            break;
        case 2:
            var_1[var_1.size] = "specialty_paint";
            var_1[var_1.size] = "specialty_paint_pro";
            var_1[var_1.size] = "specialty_scavenger";
            break;
        case 3:
            var_1[var_1.size] = "specialty_paint";
            var_1[var_1.size] = "specialty_paint_pro";
            var_1[var_1.size] = "specialty_scavenger";
            var_1[var_1.size] = "specialty_detectexplosive";
            break;
        case 4:
            var_1[var_1.size] = "specialty_selectivehearing";
            var_1[var_1.size] = "specialty_paint";
            var_1[var_1.size] = "specialty_paint_pro";
            var_1[var_1.size] = "specialty_scavenger";
            var_1[var_1.size] = "specialty_detectexplosive";
            break;
        case 5:
            var_1[var_1.size] = "specialty_autospot";
            var_1[var_1.size] = "specialty_selectivehearing";
            var_1[var_1.size] = "specialty_paint";
            var_1[var_1.size] = "specialty_paint_pro";
            var_1[var_1.size] = "specialty_scavenger";
            var_1[var_1.size] = "specialty_detectexplosive";
            break;
    }

    var_2 = _id_0454::_id_0FB4( var_1, self._id_01BC["loadoutPerks"] );
    self._id_01BC["loadoutPerks"] = var_2;
    _id_1EAB( var_1 );
}

_id_1EB0( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_stun_resistance_6";
            break;
        case 2:
            var_1[var_1.size] = "specialty_stun_resistance_6";
            var_1[var_1.size] = "_specialty_blastshield";
            self._id_0B19 = 0.65;
            break;
        case 3:
            var_1[var_1.size] = "specialty_stun_resistance_6";
            var_1[var_1.size] = "_specialty_blastshield";
            var_1[var_1.size] = "specialty_delaymine";
            self._id_0B19 = 0.65;
            break;
        case 4:
            var_1[var_1.size] = "specialty_stun_resistance_6";
            var_1[var_1.size] = "_specialty_blastshield";
            var_1[var_1.size] = "specialty_delaymine";
            var_1[var_1.size] = "specialty_sharp_focus";
            self._id_0B19 = 0.65;
            break;
        case 5:
            var_1[var_1.size] = "specialty_stun_resistance_10";
            var_1[var_1.size] = "_specialty_blastshield";
            var_1[var_1.size] = "specialty_delaymine";
            var_1[var_1.size] = "specialty_sharp_focus";
            self._id_0B19 = 0.85;
            break;
    }

    var_2 = _id_0454::_id_0FB4( var_1, self._id_01BC["loadoutPerks"] );
    self._id_01BC["loadoutPerks"] = var_2;
    _id_1EAB( var_1 );
}

_id_1E98( var_0 )
{
    var_1 = [];

    switch ( var_0 )
    {
        case 0:
            break;
        case 1:
            var_1[var_1.size] = "specialty_extraammo";
            break;
        case 2:
            var_1[var_1.size] = "specialty_extraammo";
            var_1[var_1.size] = "specialty_extra_equipment";
            break;
        case 3:
            var_1[var_1.size] = "specialty_extraammo";
            var_1[var_1.size] = "specialty_extra_equipment";
            var_1[var_1.size] = "specialty_fastsprintrecovery";
            break;
        case 4:
            var_1[var_1.size] = "specialty_extraammo";
            var_1[var_1.size] = "specialty_extra_equipment";
            var_1[var_1.size] = "specialty_extra_deadly";
            var_1[var_1.size] = "specialty_fastsprintrecovery";
            break;
        case 5:
            var_1[var_1.size] = "specialty_extraammo";
            var_1[var_1.size] = "specialty_extra_equipment";
            var_1[var_1.size] = "specialty_extra_deadly";
            var_1[var_1.size] = "specialty_fastsprintrecovery";
            var_1[var_1.size] = "specialty_hardline";
            break;
    }

    var_2 = _id_0454::_id_0FB4( var_1, self._id_01BC["loadoutPerks"] );
    self._id_01BC["loadoutPerks"] = var_2;
    _id_1EAB( var_1 );
}
