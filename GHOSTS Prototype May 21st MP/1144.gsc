
_id_1CE1()
{
    _id_40F4();

    if ( !level._id_2DB1["all"].size )
        return undefined;
    else
        return level._id_2DB1["all"][0];
}

_id_1D2C()
{
    _id_40F4();
    var_0 = level._id_2DB1["all"];
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( var_3 == level._id_2DB1["all"][0] )
            continue;

        var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_1EAC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0012( var_1._id_01AB ) && !_func_01E8( var_1 ) )
        var_1 = var_1._id_01AB;

    if ( !_func_01E8( var_1 ) )
    {
        if ( _func_0012( var_1._id_0FD5 ) )
            var_1 = var_1._id_0FD5;
    }

    if ( !_func_00F1( var_1 ) )
        return;

    if ( !_func_0012( var_3 ) )
        var_3 = 0;

    if ( !_func_0012( var_4 ) )
        var_4 = 0;

    var_5 = var_1._id_01BC["score"];
    _id_2C5B( var_0, var_1, var_2 );

    if ( var_5 == var_1._id_01BC["score"] )
        return;

    if ( !var_1 _id_0454::_id_30C5() && !level._id_1FB0 && !var_4 )
        var_1 thread _id_048D::_id_44E5( var_1._id_01BC["score"] - var_5, 0, ( 0.85, 0.85, 0.85 ), 0 );

    var_1 _id_0488::_id_3B9D( "score", var_1._id_01BC["score"] - var_5 );
    var_1._id_01EF = var_1._id_01BC["score"];
    var_1 _id_0488::_id_3BB2( "round", "score", var_1._id_01EF );

    if ( !level._id_3D7E )
        thread _id_3586();

    if ( !var_3 )
        var_1 _id_0476::_id_0EB6();

    var_6 = var_1 _id_0476::_id_0EB9();
}

_id_2C5B( var_0, var_1, var_2 )
{
    var_3 = undefined;

    if ( _func_0012( level._id_2C5B ) )
        var_3 = [[ level._id_2C5B ]]( var_0, var_1, var_2 );

    if ( !_func_0012( var_3 ) )
        var_3 = _id_048D::_id_1DD7( var_0 );

    var_1._id_01BC["score"] += var_3 * level._id_2B9C;
}

_id_0568( var_0, var_1 )
{
    if ( var_1 == var_0._id_01BC["score"] )
        return;

    var_0._id_01BC["score"] = var_1;
    var_0._id_01EF = var_0._id_01BC["score"];
    var_0 thread _id_0476::_id_0EB9();
}

_id_052D( var_0 )
{
    if ( !_func_0012( var_0 ) )
        var_0 = self;

    return var_0._id_01BC["score"];
}

_id_1EB8( var_0, var_1 )
{
    var_1 *= level._id_2B9C;
    _id_056A( var_0, _id_052F( var_0 ) + var_1 );
    var_2 = _id_1E69();

    if ( !level._id_3AB2 && var_2 != "none" && var_2 != level._id_43E2 && _func_0020() - level._id_25E8 > 5000 && _id_0454::_id_1DD8() != 1 )
    {
        level._id_25E8 = _func_0020();
        _id_0454::_id_2626( "lead_taken", var_2, "status" );

        if ( level._id_43E2 != "none" )
            _id_0454::_id_2626( "lead_lost", level._id_43E2, "status" );
    }

    if ( var_2 != "none" )
        level._id_43E2 = var_2;
}

_id_1E69()
{
    var_0 = level._id_3D88;

    if ( !_func_0012( level._id_43E2 ) )
        level._id_43E2 = "none";

    var_1 = "none";
    var_2 = 0;

    if ( level._id_43E2 != "none" )
    {
        var_1 = level._id_43E2;
        var_2 = game["teamScores"][level._id_43E2];
    }

    var_3 = 1;
    var_4 = var_0;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( var_5 == level._id_43E2 )
            continue;

        if ( game["teamScores"][var_5] > var_2 )
        {
            var_1 = var_5;
            var_2 = game["teamScores"][var_5];
            var_3 = 1;
            continue;
        }

        if ( game["teamScores"][var_5] == var_2 )
        {
            var_3 += 1;
            var_1 = "none";
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_1;
}

_id_056A( var_0, var_1 )
{
    if ( var_1 == game["teamScores"][var_0] )
        return;

    game["teamScores"][var_0] = var_1;
    _id_4119( var_0 );

    if ( game["status"] == "overtime" && !_func_0012( level._id_2CD5 ) || _func_0012( level._id_2CD5 ) && !level._id_2CD5 )
        thread _id_0476::_id_2C63();
    else
    {
        thread _id_0476::_id_0EBB( var_0 );
        thread _id_0476::_id_0EB9();
    }
}

_id_4119( var_0 )
{
    var_1 = 0;

    if ( !_id_0454::_id_2439() || !_id_0454::_id_2417() )
        var_1 = _id_052F( var_0 );
    else
        var_1 = game["roundsWon"][var_0];

    _func_00F8( var_0, var_1 );
}

_id_052F( var_0 )
{
    return game["teamScores"][var_0];
}

_id_3587()
{
    level notify( "updating_scores" );
    level endon( "updating_scores" );
    wait 0.05;
    _id_0454::_id_43B0();
    var_0 = level._id_2EEE;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 _meth_80D5();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3586()
{
    level notify( "updating_dm_scores" );
    level endon( "updating_dm_scores" );
    wait 0.05;
    _id_0454::_id_43B0();

    for ( var_0 = 0; var_0 < level._id_2EEE.size; var_0++ )
    {
        level._id_2EEE[var_0] _meth_80D6();
        level._id_2EEE[var_0]._id_40C7 = 1;
    }
}

_id_31D3()
{
    var_0 = 0;
    var_1 = level._id_2DB1["all"].size;
    var_2 = 0;

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        if ( level._id_2DB1["all"][var_3] == self )
            var_2 = 1;

        if ( var_2 )
            level._id_2DB1["all"][var_3] = level._id_2DB1["all"][var_3 + 1];
    }

    if ( !var_2 )
        return;

    level._id_2DB1["all"][var_1 - 1] = undefined;

    if ( level._id_2A31 )
        _id_29FE();

    if ( level._id_3D7E )
    {
        _id_4118();
        return;
    }

    var_1 = level._id_2DB1["all"].size;

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        var_4 = level._id_2DB1["all"][var_3];
        var_4 notify( "update_outcome" );
    }
}

_id_40F4()
{
    var_0 = [];
    var_1 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( _func_0012( var_2._id_0FE8 ) )
            continue;

        if ( var_2._id_01BC["team"] == "spectator" || var_2._id_01BC["team"] == "none" )
            continue;

        var_0[var_0.size] = var_2;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    for ( var_4 = 1; var_4 < var_0.size; var_4++ )
    {
        var_2 = var_0[var_4];
        var_5 = var_2._id_01EF;

        for ( var_6 = var_4 - 1; var_6 >= 0 && _id_1C65( var_2, var_0[var_6] ) == var_2; var_6-- )
            var_0[var_6 + 1] = var_0[var_6];

        var_0[var_6 + 1] = var_2;
    }

    level._id_2DB1["all"] = var_0;

    if ( level._id_2A31 )
        _id_29FE();
    else if ( level._id_3D7E )
        _id_4118();
}

_id_1C65( var_0, var_1 )
{
    if ( var_0._id_01EF > var_1._id_01EF )
        return var_0;

    if ( var_1._id_01EF > var_0._id_01EF )
        return var_1;

    if ( var_0._id_0095 < var_1._id_0095 )
        return var_0;

    if ( var_1._id_0095 < var_0._id_0095 )
        return var_1;

    if ( _id_0362::_id_0F7C() )
        return var_0;
    else
        return var_1;
}

_id_4118()
{
    var_0["allies"] = [];
    var_0["axis"] = [];
    var_0["spectator"] = [];
    var_1 = level._id_2DB1["all"];
    var_2 = var_1.size;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = var_1[var_3];
        var_5 = var_4._id_01BC["team"];
        var_0[var_5][var_0[var_5].size] = var_4;
    }

    level._id_2DB1["allies"] = var_0["allies"];
    level._id_2DB1["axis"] = var_0["axis"];
}

_id_29FE()
{
    var_0["spectator"] = [];
    var_1 = level._id_3D88;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        var_0[var_2] = [];
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_4 = level._id_2DB1["all"];
    var_5 = var_4.size;

    for ( var_6 = 0; var_6 < var_5; var_6++ )
    {
        var_7 = var_4[var_6];
        var_8 = var_7._id_01BC["team"];
        var_0[var_8][var_0[var_8].size] = var_7;
    }

    var_9 = level._id_3D88;

    for ( var_10 = _func_00B7( var_9 ); _func_0012( var_10 ); var_10 = _func_00B8( var_9, var_10 ) )
    {
        var_2 = var_9[var_10];
        level._id_2DB1[var_2] = var_0[var_2];
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_22AA()
{
    wait 0.2;
    var_0 = 0;

    for (;;)
    {
        var_1 = 0;
        var_2 = level._id_2EEE;

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        {
            var_4 = var_2[var_3];

            if ( !_func_0012( var_4 ) )
                continue;

            if ( _func_0012( var_4._id_40C7 ) )
                continue;

            var_4._id_40C7 = 1;
            var_4 _meth_80D6();
            var_1 = 1;
            wait 0.5;
        }

        if ( !var_1 )
            wait 3;
    }
}

_id_2FF6( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "disconnect" );
    wait 0.05;
    _id_0454::_id_43B0();

    if ( self._id_01BC["team"] != "axis" && self._id_01BC["team"] != "allies" )
        return;

    if ( self._id_01BC["team"] == var_0._id_01BC["team"] )
        return;

    var_1 = self;

    if ( _func_0012( self._id_0FD5 ) )
        var_1 = self._id_0FD5;

    var_1 thread [[ level._id_2C7A ]]( "assist" );
    var_1 _id_0454::_id_21D1( "assists", 1 );
    var_1._id_0039 = var_1 _id_0454::_id_1D94( "assists" );
    var_1 _id_0454::_id_21D3( "assists", 1 );
    var_1 _id_0488::_id_3BB2( "round", "assists", var_1._id_0039 );
    _id_1EAC( "assist", self, var_0 );
    _id_04B6::_id_1E8E( "assist" );
    thread _id_0485::_id_2EC2();
}

_id_2FFD( var_0 )
{
    self endon( "disconnect" );
    var_0 endon( "disconnect" );
    wait 0.05;
    _id_0454::_id_43B0();

    if ( self._id_01BC["team"] != "axis" && self._id_01BC["team"] != "allies" )
        return;

    if ( self._id_01BC["team"] == var_0._id_01BC["team"] )
        return;

    self thread [[ level._id_2C7A ]]( "assist" );
    self thread [[ level._id_2C7A ]]( "assist" );
    _id_0454::_id_21D1( "assists", 1 );
    self._id_0039 = _id_0454::_id_1D94( "assists" );
    _id_0454::_id_21D3( "assists", 1 );
    _id_0488::_id_3BB2( "round", "assists", self._id_0039 );
    _id_1EAC( "assist", self, var_0 );
    thread _id_047F::_id_3AAA( "shield_assist" );
    thread _id_0485::_id_2EC2();
}
