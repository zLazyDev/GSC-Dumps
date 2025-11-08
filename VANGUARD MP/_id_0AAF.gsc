
init()
{
    level._id_1032B = spawnstruct();
    _id_7FB5();
    _id_7FFD();
    _id_7F4D();
}

_id_7F4D()
{
    level._id_1032B._id_42E9 = ::_id_2F40;
    level._id_1032B._id_43DB = ::_id_2F42;
    var_0 = spawnstruct();
    var_0._id_BBB7 = [];
    var_0._id_BA54 = [];
    var_0._id_43DC = [];
    level._id_1032B._id_42EA = var_0;
}

_id_66BF( var_0 )
{
    return level._id_1032B._id_42EA._id_BBB7[var_0];
}

_id_66B8( var_0 )
{
    return level._id_1032B._id_42EA._id_BA54[var_0];
}

_id_643E( var_0 )
{
    return level._id_1032B._id_42EA._id_43DC[var_0];
}

_id_D35F( var_0, var_1 )
{
    level._id_1032B._id_42EA._id_BBB7[var_0] = var_1;
}

_id_D35C( var_0, var_1 )
{
    level._id_1032B._id_42EA._id_BA54[var_0] = var_1;
}

_id_D1AC( var_0, var_1 )
{
    level._id_1032B._id_42EA._id_43DC[var_0] = var_1;
}

_id_2F40( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    self endon( "death" );
    var_14 = _id_09BF::_id_ADCA( var_1, self, var_2, var_5, var_4, var_0, var_6, var_7, var_10, var_11, undefined, var_3, var_12 );
    var_14._id_79A8 = var_8;
    var_14._id_F21F = var_9;
    var_14._id_79B8 = var_13;
    _id_2F41( var_14 );
}

_id_2F41( var_0 )
{
    if ( isdefined( var_0._id_0073 ) && isdefined( var_0._id_0073._id_00E8 ) && var_0._id_0073._id_00E8 == "worldspawn" )
        var_0._id_0073 = undefined;

    if ( !isdefined( var_0._id_0073 ) || !isplayer( var_0._id_0073 ) )
    {
        if ( isdefined( var_0._id_0073 ) && isdefined( var_0._id_0073.owner ) )
            var_0._id_0073 = var_0._id_0073.owner;
        else if ( isdefined( var_0._id_7E93 ) )
        {
            if ( isplayer( var_0._id_7E93 ) )
                var_0._id_0073 = var_0._id_7E93;
            else
                var_0._id_0073 = var_0._id_7E93.owner;
        }
        else
            var_0._id_0073 = undefined;
    }

    if ( isdefined( level._id_7AAE ) )
        return;

    if ( isdefined( var_0._id_0073 ) && !isdefined( scripts\mp\utility\_damage::_id_0DB6( var_0._id_0073 ) ) )
        return;

    if ( game["state"] == "postgame" )
        return;

    if ( var_0._id_0145 <= 0 )
        return;

    if ( _id_DAA2( var_0 ) )
    {
        if ( _id_5A42( self, var_0._id_0073 ) )
            return;
    }

    var_1 = scripts\engine\_utility::_id_8794( var_0._id_9CD6 );

    if ( var_1 )
    {
        if ( isdefined( var_0._id_0073 ) && isplayer( var_0._id_0073 ) && ( !isdefined( var_0._id_7E93 ) || var_0._id_7E93 == var_0._id_0073 ) )
        {
            var_2 = var_0._id_0073 scripts\cp_mp\utility\player_utility::_id_6E38();

            if ( isdefined( var_2 ) && var_2 == self )
                return;
        }
    }

    var_3 = var_0._id_0145;
    var_4 = self._id_1031E;

    if ( isdefined( var_4 ) )
    {
        var_5 = _id_66BF( var_4 );

        if ( isdefined( var_5 ) )
        {
            var_6 = self [[ var_5 ]]( var_0 );

            if ( !istrue( var_6 ) )
                return;
        }
    }

    if ( scripts\mp\utility\_damage::_id_A5A7( var_0._id_0073, var_0._id_A91E, var_0._id_7E93, var_0._id_9CD6 ) )
        return;

    if ( var_0._id_0145 <= 0 )
        return;

    if ( var_0._id_9CD6 == "MOD_MELEE" )
    {
        if ( isdefined( var_4 ) && var_4 == "radar_drone_recon" )
        {

        }
        else
            var_0._id_0145 = 0;
    }
    else if ( var_0._id_9CD6 == "MOD_IMPACT" )
    {
        if ( isdefined( var_0._id_7E93 ) && isai( var_0._id_7E93 ) && isdefined( var_0._id_7E93._id_04B9 ) && var_0._id_7E93._id_04B9 == "zombie" )
        {

        }
        else
            var_0._id_0145 = 0;
    }
    else if ( ( _func_010E( var_0._id_9CD6 ) || var_0._id_9CD6 == "MOD_FIRE" ) && var_0._id_9CD6 != "MOD_PROJECTILE_SPLASH" )
    {
        if ( isdefined( var_4 ) )
            var_0._id_0145 = _id_64EC( var_0._id_0145, self, var_0._id_A91E );
    }
    else if ( var_1 )
    {
        if ( scripts\mp\_damage::_id_8A5B( var_0._id_A91E ) )
            var_0._id_0145 = scripts\mp\_damage::_id_E44B( self, var_0._id_0073, var_0._id_A91E, var_0._id_0145, var_0._id_7C97 );
        else if ( scripts\mp\_damage::_id_87DC( var_0._id_A91E ) )
        {
            if ( scripts\mp\_damage::_id_DB1A( var_0._id_A91E ) )
                var_0._id_0145 = 1;
            else
                var_0._id_0145 = 0;
        }
        else if ( isdefined( var_4 ) )
            var_0._id_0145 = _id_65AC( var_0._id_0145, self, var_0._id_A91E, var_0._id_0073 );
    }

    _id_09DF::_id_1005B( self, var_0 );

    if ( isdefined( var_4 ) )
    {
        var_7 = _id_66B8( var_4 );

        if ( isdefined( var_7 ) )
        {
            var_6 = self [[ var_7 ]]( var_0 );

            if ( !istrue( var_6 ) )
                return;
        }
    }

    var_8 = _id_09DF::_id_10078( var_0 );

    if ( !var_8 )
    {
        var_9 = _id_09DF::_id_10046();

        if ( isdefined( var_9 ) && var_9 == "heavy" )
        {
            var_10 = scripts\engine\_utility::_id_F082( _func_010E( var_0._id_9CD6 ) || var_0._id_9CD6 == "MOD_FIRE", 0.15, 0.25 );
            var_0._id_0145 *= var_10;
        }
    }

    if ( isdefined( var_0._id_A91E ) && var_0._id_A91E.basename != "none" )
        var_0._id_0145 *= _func_048F( var_0._id_A91E );

    if ( scripts\mp\utility\_game::getgametype() == "br" )
        _id_09DF::_id_1007A( var_0, 1 );
    else
        _id_09DF::_id_10079( var_0, var_8, 1 );

    _id_09CA::_id_10392( self, var_0 );

    if ( var_0._id_0145 <= 0 )
        return;

    if ( istrue( level._id_10308 ) )
        var_0._id_0145 = 0;

    scripts\mp\utility\_damage::_id_A5A5( var_0 );
    var_11 = var_0._id_0145;
    var_12 = 1 - max( var_3 - var_11, 0 ) / var_3;
    var_13 = "hitequip";
    var_14 = var_0._id_0145 >= self._id_0219;
    var_15 = istrue( var_0._id_89EE ) || istrue( var_0._id_8A33 );

    if ( var_15 && isdefined( var_0._id_A91E.basename ) )
    {
        switch ( var_0._id_A91E.basename )
        {
            case "pac_sentry_turret_mp":
                break;
            case "s4_tank_tur_mp":
            case "lighttank_tur_mp":
            case "lighttank_tur_ks_mp":
                if ( isdefined( var_0._id_9CD6 ) && var_0._id_9CD6 != "MOD_RIFLE_BULLET" )
                    var_0._id_0073 thread scripts\mp\utility\_points::_id_700C( "critical_vehicle_damage" );

                break;
            default:
                var_0._id_0073 thread scripts\mp\utility\_points::_id_700C( "critical_vehicle_damage" );
                break;
        }
    }

    if ( isdefined( var_0._id_0073 ) )
        var_0._id_0073 scripts\mp\_damagefeedback::_id_FC47( "hitequip", var_14, var_15, var_13, undefined, 1, var_0._id_79B8 );

    _id_09E3::_id_10208( var_0 );

    if ( var_14 )
    {
        if ( isdefined( self._id_43DB ) )
            self thread [[ self._id_43DB ]]( var_0._id_7E93, var_0._id_0073, var_0._id_0145, var_0._id_7C97, var_0._id_9CD6, var_0._id_A91E, var_0._id_033D, var_0._id_49C1, var_0._id_79A8, var_0._id_F21F, var_0._id_9FDA, var_0._id_031A );
        else if ( isdefined( level._id_1032B ) && isdefined( level._id_1032B._id_43DB ) )
            self thread [[ level._id_1032B._id_43DB ]]( var_0 );
        else
            self _meth_842B( var_0._id_7E93, var_0._id_0073, int( var_0._id_0145 ), var_0._id_7C97, var_0._id_9CD6, var_0._id_A91E, var_0._id_033D, var_0._id_49CA, var_0._id_79A8, var_0._id_F21F, var_0._id_02CF, var_0._id_031A );

        return;
    }

    var_16 = "";

    switch ( var_0._id_031A )
    {
        case "tag_wheel_center_front_left":
            var_16 = "blowUpTire0";
            break;
        case "tag_wheel_center_front_right":
            var_16 = "blowUpTire1";
            break;
        case "tag_wheel_center_back_left":
            var_16 = "blowUpTire2";
            break;
        case "tag_wheel_center_back_right":
            var_16 = "blowUpTire3";
            break;
    }

    if ( self _meth_8678( var_16 ) )
    {
        if ( self _meth_8679( var_16, "blowUp" ) )
            self setscriptablepartstate( var_16, "blowUp", 1 );
    }

    self _meth_842B( var_0._id_7E93, var_0._id_0073, int( var_0._id_0145 ), var_0._id_4304, var_0._id_9CD6, var_0._id_A91E, var_0._id_033D, var_0._id_49CA, var_0._id_79A8, var_0._id_F21F, var_0._id_02CF, var_0._id_031A );
}

_id_2F42( var_0 )
{
    var_1 = self._id_1031E;

    if ( isdefined( var_1 ) )
    {
        var_2 = _id_643E( var_1 );

        if ( isdefined( var_2 ) )
        {
            var_3 = gettime();
            var_4 = self [[ var_2 ]]( var_0 );

            if ( !istrue( var_4 ) )
                return;
        }
    }

    self._id_0219 = 0;
    _id_09DF::_id_1006D( 0 );
    _id_09DF::_id_10030( undefined, undefined, 1 );
    scripts\mp\utility\_damage::_id_A5A2();
    _id_07CE::_id_10316( var_0 );
}

_id_5A42( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) && !isdefined( var_2 ) )
        return 0;

    if ( _id_09DF::_id_10053( var_0 ) )
    {
        if ( isdefined( var_1 ) && isdefined( var_0.owner ) && var_1 == var_0.owner )
            return 0;
    }

    var_3 = istrue( level._id_10306 ) || 0;

    if ( level._id_EF65 )
    {
        if ( !var_3 )
        {
            if ( isdefined( var_2 ) && !isdefined( var_1 ) )
                return _id_09DD::_id_10125( var_0, var_2 );
            else
                return _id_09DD::_id_10124( var_0, var_1 );
        }

        return 0;
    }
    else
    {
        if ( !var_3 )
        {
            if ( isdefined( var_1 ) )
                return _id_09DD::_id_10124( var_0, var_1 );

            return 0;
        }

        return 0;
    }
}

_id_DAA2( var_0 )
{
    if ( isdefined( var_0._id_A91E ) )
    {
        var_1 = undefined;

        if ( _func_0120( var_0._id_A91E ) )
            var_1 = var_0._id_A91E;
        else
            var_1 = var_0._id_A91E.basename;

        if ( var_1 == "s4_v2_mp" )
            return 0;
    }

    return 1;
}

_id_7FFD()
{
    var_0 = spawnstruct();
    level._id_1032B._id_9FC6 = var_0;
    var_0._id_1032B = [];
    var_0._id_10D6C = [];
    var_0._id_AFF7 = [];
    var_0._id_0070 = [];
}

_id_65AC( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_65AD( var_1, var_2, var_3 );
    return _func_0037( var_0 * var_4 );
}

_id_65AD( var_0, var_1, var_2 )
{
    var_3 = 0;
    var_4 = 1;
    var_5 = var_0._id_1031E;
    var_6 = _id_6817( var_0._id_1031E );

    if ( isdefined( var_6 ) )
    {
        var_7 = var_1._id_00E8;
        var_8 = _id_6839( var_7 );

        if ( isdefined( var_8 ) )
        {
            var_9 = var_6._id_10D6B[var_7];

            if ( isdefined( var_9 ) )
                var_8 = var_9;

            if ( var_8._id_02D0 != 0 )
            {
                if ( var_8._id_893C )
                    var_4 *= var_8._id_02D0;
                else
                    var_3 += var_8._id_02D0;
            }
        }

        if ( isdefined( var_2 ) && isdefined( var_2._id_AFF7 ) )
        {
            foreach ( var_14, var_11 in var_2._id_AFF7 )
            {
                var_12 = _id_6654( var_14 );

                if ( isdefined( var_12 ) )
                {
                    var_13 = var_6._id_AFC9[var_14];

                    if ( isdefined( var_13 ) )
                        var_12 = var_13;

                    if ( var_12._id_02D0 != 0 )
                    {
                        if ( var_12._id_893C )
                            var_4 *= var_12._id_02D0;
                        else
                            var_3 += var_12._id_02D0;
                    }
                }
            }
        }

        if ( isdefined( var_1._id_0070 ) )
        {
            foreach ( var_16 in var_1._id_0070 )
            {
                var_16 = scripts\mp\utility\_weapon::_id_1DA5( var_16 );
                var_17 = _id_6375( var_16 );

                if ( isdefined( var_17 ) )
                {
                    var_18 = var_6._id_1D92[var_16];

                    if ( isdefined( var_18 ) )
                        var_17 = var_18;

                    if ( var_17._id_02D0 != 0 )
                    {
                        if ( var_17._id_893C )
                            var_4 *= var_17._id_02D0;
                        else
                            var_3 += var_17._id_02D0;
                    }
                }
            }
        }
    }

    return var_3 + var_4;
}

_id_6817( var_0, var_1 )
{
    var_2 = level._id_1032B._id_9FC6._id_1032B[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = spawnstruct();
        var_2._id_10D6B = [];
        var_2._id_AFC9 = [];
        var_2._id_1D92 = [];
        level._id_1032B._id_9FC6._id_1032B[var_0] = var_2;
    }

    return var_2;
}

_id_6839( var_0, var_1 )
{
    var_2 = level._id_1032B._id_9FC6._id_10D6C[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = _id_3F44();
        level._id_1032B._id_9FC6._id_10D6C[var_0] = var_2;
    }

    return var_2;
}

_id_6654( var_0, var_1 )
{
    var_2 = level._id_1032B._id_9FC6._id_AFF7[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = _id_3F44();
        level._id_1032B._id_9FC6._id_AFF7[var_0] = var_2;
    }

    return var_2;
}

_id_6375( var_0, var_1 )
{
    var_2 = level._id_1032B._id_9FC6._id_0070[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = _id_3F44();
        level._id_1032B._id_9FC6._id_0070[var_0] = var_2;
    }

    return var_2;
}

_id_D444( var_0, var_1, var_2 )
{
    if ( var_2 )
    {

    }

    var_3 = _id_6839( var_0, 1 );
    var_3._id_02D0 = var_1;
    var_3._id_893C = var_2;
}

_id_D445( var_0, var_1, var_2, var_3 )
{
    if ( var_2 )
    {

    }

    var_4 = _id_6817( var_3, 1 );
    _id_6839( var_0, 1 );
    var_5 = var_4._id_10D6B[var_0];

    if ( !isdefined( var_5 ) )
        var_5 = _id_3F44();

    var_5._id_02D0 = var_1;
    var_5._id_893C = var_2;
    var_4._id_10D6B[var_0] = var_5;
}

_id_D30A( var_0, var_1, var_2 )
{
    if ( var_2 )
    {

    }

    var_3 = _id_6654( var_0, 1 );
    var_3._id_02D0 = var_1;
    var_3._id_893C = var_2;
}

_id_D30B( var_0, var_1, var_2, var_3 )
{
    if ( var_2 )
    {

    }

    var_4 = _id_6817( var_3, 1 );
    _id_6654( var_0, 1 );
    var_5 = var_4._id_AFC9[var_0];

    if ( !isdefined( var_5 ) )
        var_5 = _id_3F44();

    var_5._id_02D0 = var_1;
    var_5._id_893C = var_2;
    var_4._id_AFC9[var_0] = var_5;
}

_id_D167( var_0, var_1, var_2 )
{
    if ( var_2 )
    {

    }

    var_3 = _id_6375( var_0, 1 );
    var_3._id_02D0 = var_1;
    var_3._id_893C = var_2;
}

_id_D168( var_0, var_1, var_2, var_3 )
{
    if ( var_2 )
    {

    }

    var_4 = _id_6817( var_3, 1 );
    _id_6375( var_0, 1 );
    var_5 = var_4._id_1D92[var_0];

    if ( !isdefined( var_5 ) )
        var_5 = _id_3F44();

    var_5._id_02D0 = var_1;
    var_5._id_893C = var_2;
    var_4._id_1D92[var_0] = var_5;
}

_id_3F44()
{
    var_0 = spawnstruct();
    var_0._id_02D0 = 0;
    var_0._id_893C = 0;
    return var_0;
}

_id_7FB5()
{
    var_0 = spawnstruct();
    level._id_1032B._id_79A4 = var_0;
    var_0._id_1032B = [];
    var_0._id_10DC9 = [];
}

_id_64EC( var_0, var_1, var_2 )
{
    var_3 = var_1._id_1031E;
    var_4 = var_2.basename;
    var_5 = _id_6814( var_3 );
    var_6 = _id_683B( var_4 );

    if ( isdefined( var_5 ) && isdefined( var_6 ) )
    {
        var_7 = var_6._id_1030D[var_3];

        if ( !isdefined( var_7 ) || var_7 == 0 )
            var_7 = var_5._id_79C0;

        var_8 = var_5._id_10DA0[var_4];

        if ( !isdefined( var_8 ) || var_8 == 0 )
            var_8 = var_6._id_79BA;

        if ( var_7 > 0 && var_8 > 0 )
        {
            var_9 = var_8 / var_7;
            var_0 = int( _func_0037( var_9 * var_1._id_029D ) );
        }
    }

    return var_0;
}

_id_6814( var_0, var_1 )
{
    var_2 = level._id_1032B._id_79A4._id_1032B[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = spawnstruct();
        var_2._id_C189 = var_0;
        var_2._id_79C0 = 0;
        var_2._id_10DA0 = [];
        level._id_1032B._id_79A4._id_1032B[var_0] = var_2;
    }

    return var_2;
}

_id_683B( var_0, var_1 )
{
    var_2 = level._id_1032B._id_79A4._id_10DC9[var_0];

    if ( !isdefined( var_2 ) && istrue( var_1 ) )
    {
        var_2 = spawnstruct();
        var_2._id_C189 = var_0;
        var_2._id_79BA = 0;
        var_2._id_1030D = [];
        level._id_1032B._id_79A4._id_10DC9[var_0] = var_2;
    }

    return var_2;
}

_id_D42B( var_0, var_1 )
{
    var_2 = _id_6814( var_0, 1 );
    var_2._id_79C0 = var_1;
}

_id_D42C( var_0, var_1, var_2 )
{
    var_3 = _id_6814( var_0, 1 );
    var_4 = _id_683B( var_2, 1 );
    var_4._id_1030D[var_0] = var_1;
}

_id_D446( var_0, var_1 )
{
    var_2 = _id_683B( var_0, 1 );
    var_2._id_79BA = var_1;
}

_id_D447( var_0, var_1, var_2 )
{
    var_3 = _id_683B( var_0, 1 );
    var_4 = _id_6814( var_2, 1 );
    var_4._id_10DA0[var_0] = var_1;
}
