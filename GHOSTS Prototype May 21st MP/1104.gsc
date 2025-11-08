
_id_2FFC()
{
    var_0 = level._id_2DB1["all"];

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 _id_370E();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( level._id_2A31 )
    {
        _id_0D20( "multiteam" );
        var_3 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_3 ); _func_0012( var_4 ); var_4 = _func_00B8( var_3, var_4 ) )
        {
            var_1 = var_3[var_4];
            var_1 _meth_80BB( "round", "scoreboardType", "multiteam" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        _func_0126( "alliesScore", -1 );
        _func_0126( "axisScore", -1 );
    }
    else if ( level._id_3D7E )
    {
        var_5 = _func_00F7( "allies" );
        var_6 = _func_00F7( "axis" );

        if ( var_5 == var_6 )
            var_7 = "tied";
        else if ( var_5 > var_6 )
            var_7 = "allies";
        else
            var_7 = "axis";

        _func_0126( "alliesScore", var_5 );
        _func_0126( "axisScore", var_6 );

        if ( var_7 == "tied" )
        {
            _id_0D20( "allies" );
            _id_0D20( "axis" );
            var_8 = level._id_2EEE;

            for ( var_10 = _func_00B7( var_8 ); _func_0012( var_10 ); var_10 = _func_00B8( var_8, var_10 ) )
            {
                var_1 = var_8[var_10];
                var_9 = var_1._id_01BC["team"];

                if ( !_func_0012( var_9 ) )
                    continue;

                if ( var_9 == "spectator" )
                {
                    var_1 _meth_80BB( "round", "scoreboardType", "allies" );
                    continue;
                }

                var_1 _meth_80BB( "round", "scoreboardType", var_9 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
        else
        {
            _id_0D20( var_7 );
            var_11 = level._id_2EEE;

            for ( var_12 = _func_00B7( var_11 ); _func_0012( var_12 ); var_12 = _func_00B8( var_11, var_12 ) )
            {
                var_1 = var_11[var_12];
                var_1 _meth_80BB( "round", "scoreboardType", var_7 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
        }
    }
    else
    {
        _id_0D20( "neutral" );
        var_13 = level._id_2EEE;

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_1 = var_13[var_14];
            var_1 _meth_80BB( "round", "scoreboardType", "neutral" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        _func_0126( "alliesScore", -1 );
        _func_0126( "axisScore", -1 );
    }

    var_15 = level._id_2EEE;

    for ( var_16 = _func_00B7( var_15 ); _func_0012( var_16 ); var_16 = _func_00B8( var_15, var_16 ) )
    {
        var_1 = var_15[var_16];
        var_1 _meth_8133( "player_summary_xp", var_1._id_01BC["summary"]["xp"], "player_summary_score", var_1._id_01BC["summary"]["score"], "player_summary_challenge", var_1._id_01BC["summary"]["challenge"], "player_summary_match", var_1._id_01BC["summary"]["match"], "player_summary_misc", var_1._id_01BC["summary"]["misc"] );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_370E()
{
    var_0 = _func_0127( "scoreboardPlayerCount" );

    if ( var_0 <= 24 )
    {
        _func_0126( "players", self._id_0F52, "score", self._id_01BC["score"] );
        var_1 = self._id_01BC["kills"];
        _func_0126( "players", self._id_0F52, "kills", var_1 );
        var_2 = self._id_01BC["assists"];
        _func_0126( "players", self._id_0F52, "assists", var_2 );
        var_3 = self._id_01BC["deaths"];
        _func_0126( "players", self._id_0F52, "deaths", var_3 );
        var_4 = self._id_01BC["team"];
        _func_0126( "players", self._id_0F52, "team", var_4 );
        var_5 = game[self._id_01BC["team"]];
        _func_0126( "players", self._id_0F52, "faction", var_5 );
        var_0++;
        _func_0126( "scoreboardPlayerCount", var_0 );
    }
    else
    {

    }
}

_id_0D20( var_0 )
{
    if ( var_0 == "multiteam" )
    {
        var_1 = 0;
        var_2 = level._id_3D88;

        for ( var_7 = _func_00B7( var_2 ); _func_0012( var_7 ); var_7 = _func_00B8( var_2, var_7 ) )
        {
            var_3 = var_2[var_7];
            var_4 = level._id_2DB1[var_3];

            for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];
                _func_0126( "scoreboards", "multiteam", var_1, var_5._id_0F52 );
                var_1++;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }
    else if ( var_0 == "neutral" )
    {
        var_1 = 0;
        var_8 = level._id_2DB1["all"];

        for ( var_9 = _func_00B7( var_8 ); _func_0012( var_9 ); var_9 = _func_00B8( var_8, var_9 ) )
        {
            var_5 = var_8[var_9];
            _func_0126( "scoreboards", var_0, var_1, var_5._id_0F52 );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
    else
    {
        var_10 = _id_0454::_id_1D71( var_0 );
        var_1 = 0;
        var_11 = level._id_2DB1[var_0];

        for ( var_12 = _func_00B7( var_11 ); _func_0012( var_12 ); var_12 = _func_00B8( var_11, var_12 ) )
        {
            var_5 = var_11[var_12];
            _func_0126( "scoreboards", var_0, var_1, var_5._id_0F52 );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        var_13 = level._id_2DB1[var_10];

        for ( var_14 = _func_00B7( var_13 ); _func_0012( var_14 ); var_14 = _func_00B8( var_13, var_14 ) )
        {
            var_5 = var_13[var_14];
            _func_0126( "scoreboards", var_0, var_1, var_5._id_0F52 );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}
