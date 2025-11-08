
_id_1DE6( var_0 )
{
    var_0 = _id_0E9F( var_0 );
    var_1["primary"] = [];
    var_1["secondary"] = [];
    var_1["bad"] = [];
    var_2 = var_0;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        _id_22CB( var_3 );
        var_4 = _id_1149( var_3 );
        var_1[var_4][var_1[var_4].size] = var_3;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_1["primary"].size )
        return scorespawns_nearteam( var_1["primary"] );

    if ( var_1["secondary"].size )
        return scorespawns_nearteam( var_1["secondary"] );

    return _id_3568( var_0[0], var_0 );
}

scorespawns_nearteam( var_0 )
{
    var_1 = var_0[0];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        _id_3369( var_3 );

        if ( var_3._id_3E36 > var_1._id_3E36 )
            var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_1 = _id_3568( var_1, var_0 );
    return var_1;
}

_id_0E9F( var_0 )
{
    if ( _func_0012( level._id_1645 ) )
        var_0 = [[ level._id_1645 ]]( var_0 );

    return var_0;
}

_id_3568( var_0, var_1 )
{
    var_2 = var_0;
    var_3 = 0;
    var_4 = var_1;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( var_5._id_3E36 > 0 )
            var_3++;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_3 > 3 )
    {
        if ( _func_0012( self._id_25C9 ) && var_2 == self._id_25C9 )
            var_2 = _id_18E0( var_0, var_1 );
    }

    if ( var_3 == 0 || level._id_19DC )
    {
        if ( level._id_3D7E )
        {
            var_7 = _id_18D9();

            if ( var_7._id_0CE6 )
                var_2 = var_7;
        }

        if ( var_2._id_3E36 == 0 )
            var_2 = var_1[_func_003B( var_1.size )];
    }

    return var_2;
}

_id_18E0( var_0, var_1 )
{
    if ( var_1.size < 2 )
        return var_0;

    var_2 = var_1[0];

    if ( var_2 == var_0 )
        var_2 = var_1[1];

    var_3 = var_1;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( var_4 == var_0 )
            continue;

        if ( var_4._id_3E36 > var_2._id_3E36 )
            var_2 = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_2;
}

_id_18D9()
{
    var_0 = _func_00E3();
    _id_22CB( var_0 );
    var_1 = _id_1E28( self._id_0278 );
    var_2 = _func_00E3();
    var_2._id_27F1 = 18;
    var_2._id_11BB = 0;
    var_3 = var_1;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        var_5 = _id_18E1( var_4 );

        if ( !_func_0012( var_5 ) )
            continue;

        if ( _id_243B( var_4, var_5, var_2 ) )
        {
            var_0._id_3E36 = 999;
            var_0._id_0CE6 = 1;
            var_0._id_01A8 = var_5;
            var_0._id_002F = _id_1C68( var_4, var_0._id_01A8 );
            break;
        }

        if ( var_2._id_11BB == var_2._id_27F1 )
            break;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_1C68( var_0, var_1 )
{
    var_2 = ( 0, var_0._id_002F[1], 0 );
    var_3 = _func_01FA( var_1 );

    if ( _func_0012( var_3 ) && var_3.size > 0 )
        var_2 = _func_0060( var_3[0]._id_01A8 - var_1 );

    return var_2;
}

_id_1E28( var_0 )
{
    var_1 = [];
    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3._id_0278 != var_0 )
            continue;

        if ( var_3._id_0201 != "playing" )
            continue;

        if ( !_id_0454::_id_2430( var_3 ) )
            continue;

        if ( var_3 == self )
            continue;

        if ( _id_2427( var_3 ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return _id_0362::_id_08F3( var_1 );
}

_id_2427( var_0 )
{
    if ( var_0 _meth_80E5() )
        return 1;

    if ( !var_0 _meth_810A() )
        return 1;

    if ( var_0 _meth_8336() )
        return 1;

    if ( var_0 _id_0362::_id_23D1() )
        return 1;

    if ( var_0._id_010C < var_0._id_0163 )
        return 1;

    if ( !_id_0491::_id_0A19( var_0 ) )
        return 1;

    if ( !_id_0491::_id_0A1D( var_0 ) )
        return 1;

    return 0;
}

_id_18E1( var_0 )
{
    var_1 = _id_0492::_id_1DA0( var_0, 1 );
    var_2 = _id_18D8( var_0, var_1 );

    if ( _func_0012( var_2 ) )
        return var_2._id_01A8;

    return undefined;
}

_id_18D8( var_0, var_1 )
{
    var_2 = _func_0159( var_0._id_01A8, 192, 64, var_1, "Path" );
    var_3 = undefined;

    if ( _func_0012( var_2 ) && var_2.size > 0 )
    {
        var_4 = _func_0066( var_0._id_002F );
        var_5 = var_2;

        for ( var_9 = _func_00B7( var_5 ); _func_0012( var_9 ); var_9 = _func_00B8( var_5, var_9 ) )
        {
            var_6 = var_5[var_9];
            var_7 = _func_005F( var_6._id_01A8 - var_0._id_01A8 );
            var_8 = _func_005D( var_4, var_7 );

            if ( var_8 < 0.525 && !_func_00FF( var_6._id_01A8 ) )
            {
                if ( _func_0032( var_0._id_01A8 + ( 0, 0, var_1 ), var_6._id_01A8 + ( 0, 0, var_1 ), 0, var_0 ) )
                {
                    var_3 = var_6;
                    break;
                }
            }
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }

    return var_3;
}

_id_243B( var_0, var_1, var_2 )
{
    if ( var_0 _meth_80E5() )
        return 0;

    var_3 = level._id_2EEE;

    for ( var_7 = _func_00B7( var_3 ); _func_0012( var_7 ); var_7 = _func_00B8( var_3, var_7 ) )
    {
        var_4 = var_3[var_7];

        if ( var_2._id_11BB == var_2._id_27F1 )
            return 0;

        if ( var_4._id_0278 == self._id_0278 )
            continue;

        if ( var_4._id_0201 != "playing" )
            continue;

        if ( !_id_0454::_id_2430( var_4 ) )
            continue;

        if ( var_4 == self )
            continue;

        var_2._id_11BB++;
        var_5 = _id_0492::_id_1DA0( var_4 );
        var_6 = _func_013B( var_2, var_1 + ( 0, 0, var_5 ), var_4._id_01A8 + ( 0, 0, var_5 ) );

        if ( var_6 > 0 )
            return 0;
    }

    __asm_var_clear( 4 )
    __asm_var_clear( 0 )
    return 1;
}

_id_22CB( var_0 )
{
    var_0._id_3E36 = 0;
    var_0._id_2B79 = 0;
    var_0._id_0CE6 = 0;
}

_id_1149( var_0 )
{
    if ( !_id_0491::_id_1146( _id_0491::avoidfullvisibleenemies, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A19, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A1D, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A15, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A16, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A1F, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::_id_0A18, var_0 ) )
        return "bad";

    if ( !_id_0491::_id_1146( _id_0491::avoidcornervisibleenemies, var_0 ) )
        return "secondary";

    return "primary";
}

_id_3369( var_0 )
{
    var_1 = _id_0491::_id_3366( 2.5, _id_0491::_id_2F8D, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 1.25, _id_0491::_id_0A17, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1C, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1B, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1E, var_0 );
    var_0._id_3E36 += var_1;
}

_id_1DE4( var_0, var_1 )
{
    var_0 = _id_0E9F( var_0 );
    var_2["primary"] = [];
    var_2["secondary"] = [];
    var_2["bad"] = [];
    var_3 = var_0;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        _id_22CB( var_4 );
        var_5 = _id_1147( var_4 );
        var_2[var_5][var_2[var_5].size] = var_4;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_2["primary"].size )
        return scorespawns_domination( var_2["primary"], var_1 );

    if ( var_2["secondary"].size )
        return scorespawns_domination( var_2["secondary"], var_1 );

    return _id_3568( var_0[0], var_0 );
}

scorespawns_domination( var_0, var_1 )
{
    var_2 = var_0[0];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        _id_3367( var_4, var_1 );

        if ( var_4._id_3E36 > var_2._id_3E36 )
            var_2 = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_2 = _id_3568( var_2, var_0 );
    return var_2;
}

_id_1147( var_0 )
{
    return _id_1149( var_0 );
}

_id_3367( var_0, var_1 )
{
    var_2 = _id_0491::_id_3366( 2.5, _id_0491::_id_2F8F, var_0, var_1 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 1.0, _id_0491::_id_2F8D, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 1.0, _id_0491::_id_0A17, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1C, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1B, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1E, var_0 );
    var_0._id_3E36 += var_2;
}

_id_1DE5( var_0 )
{
    var_0 = _id_0E9F( var_0 );
    var_1["primary"] = [];
    var_1["secondary"] = [];
    var_1["bad"] = [];
    var_2 = var_0;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        _id_22CB( var_3 );
        var_4 = _id_1148( var_3 );
        var_1[var_4][var_1[var_4].size] = var_3;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_1["primary"].size )
        return scorespawns_freeforall( var_1["primary"] );

    if ( var_1["secondary"].size )
        return scorespawns_freeforall( var_1["secondary"] );

    return _id_3568( var_0[0], var_0 );
}

scorespawns_freeforall( var_0 )
{
    var_1 = var_0[0];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        _id_3368( var_3 );

        if ( var_3._id_3E36 > var_1._id_3E36 )
            var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_1 = _id_3568( var_1, var_0 );
    return var_1;
}

_id_1148( var_0 )
{
    return _id_1149( var_0 );
}

_id_3368( var_0 )
{
    var_1 = _id_0491::_id_3366( 3.0, _id_0491::_id_0A17, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.5, _id_0491::_id_0A1C, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.5, _id_0491::_id_0A1B, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.5, _id_0491::_id_0A1E, var_0 );
    var_0._id_3E36 += var_1;
}

_id_1DE9( var_0 )
{
    var_0 = _id_0E9F( var_0 );
    var_1["primary"] = [];
    var_1["secondary"] = [];
    var_1["bad"] = [];
    var_2 = var_0;

    for ( var_5 = _func_00B7( var_2 ); _func_0012( var_5 ); var_5 = _func_00B8( var_2, var_5 ) )
    {
        var_3 = var_2[var_5];
        _id_22CB( var_3 );
        var_4 = _id_114B( var_3 );
        var_1[var_4][var_1[var_4].size] = var_3;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_1["primary"].size )
        return scorespawns_searchandrescue( var_1["primary"] );

    if ( var_1["secondary"].size )
        return scorespawns_searchandrescue( var_1["secondary"] );

    return _id_3568( var_0[0], var_0 );
}

scorespawns_searchandrescue( var_0 )
{
    var_1 = var_0[0];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        _id_336B( var_3 );

        if ( var_3._id_3E36 > var_1._id_3E36 )
            var_1 = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_1 = _id_3568( var_1, var_0 );
    return var_1;
}

_id_114B( var_0 )
{
    return _id_1149( var_0 );
}

_id_336B( var_0 )
{
    var_1 = _id_0491::_id_3366( 3.0, _id_0491::_id_0A17, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 1.0, _id_0491::_id_2F8D, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.5, _id_0491::_id_0A1C, var_0 );
    var_0._id_3E36 += var_1;
    var_1 = _id_0491::_id_3366( 0.5, _id_0491::_id_0A1B, var_0 );
    var_0._id_3E36 += var_1;
}

getspawnpoint_awayfromenemies( var_0, var_1 )
{
    var_0 = _id_0E9F( var_0 );
    var_2["primary"] = [];
    var_2["secondary"] = [];
    var_2["bad"] = [];
    var_3 = var_0;

    for ( var_6 = _func_00B7( var_3 ); _func_0012( var_6 ); var_6 = _func_00B8( var_3, var_6 ) )
    {
        var_4 = var_3[var_6];
        _id_22CB( var_4 );
        var_5 = criticalfactors_awayfromenemies( var_4 );
        var_2[var_5][var_2[var_5].size] = var_4;
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( var_2["primary"].size )
        return scorespawns_awayfromenemies( var_2["primary"], var_1 );

    if ( var_2["secondary"].size )
        return scorespawns_awayfromenemies( var_2["secondary"], var_1 );

    return _id_3568( var_0[0], var_0 );
}

scorespawns_awayfromenemies( var_0, var_1 )
{
    var_2 = var_0[0];
    var_3 = var_0;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        scorefactors_awayfromenemies( var_4, var_1 );

        if ( var_4._id_3E36 > var_2._id_3E36 )
            var_2 = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_2 = _id_3568( var_2, var_0 );
    return var_2;
}

criticalfactors_awayfromenemies( var_0 )
{
    return _id_1149( var_0 );
}

scorefactors_awayfromenemies( var_0, var_1 )
{
    var_2 = _id_0491::_id_3366( 2.5, _id_0491::_id_0A17, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 1.0, _id_0491::_id_0A1B, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 1.0, _id_0491::_id_2F8D, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1C, var_0 );
    var_0._id_3E36 += var_2;
    var_2 = _id_0491::_id_3366( 0.25, _id_0491::_id_0A1E, var_0 );
    var_0._id_3E36 += var_2;
}
