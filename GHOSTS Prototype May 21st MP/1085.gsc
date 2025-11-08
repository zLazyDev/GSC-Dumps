
_id_21FD()
{
    if ( !_func_0012( level._id_12D7 ) || level._id_12D7 == 0 )
        return;

    if ( !_func_0012( game["defcon"] ) )
        game["defcon"] = 4;

    _func_0017( "scr_defcon", game["defcon"] );
    level._id_12DA[5] = 0;
    level._id_12DA[4] = 0;
    level._id_12DA[3] = -1;
    level._id_12DA[2] = -1;
    level._id_12DA[1] = -1;
    level._id_12D8[5] = 1;
    level._id_12D8[4] = 1;
    level._id_12D8[3] = 1;
    level._id_12D8[2] = 1;
    level._id_12D8[1] = 2;
    _id_40C9( game["defcon"] );
    thread _id_12D5();
}

_id_12D6( var_0 )
{
    for (;;)
    {
        level waittill( "player_got_killstreak_" + var_0, var_1 );
        level notify( "defcon_killstreak", var_0, var_1 );
    }
}

_id_12D5()
{
    level endon( "game_ended" );
    var_0 = 10;
    level thread _id_12D6( var_0 );
    level thread _id_12D6( var_0 - 1 );
    level thread _id_12D6( var_0 - 2 );
    level thread _id_12D6( var_0 * 2 );
    level thread _id_12D6( var_0 * 2 - 1 );
    level thread _id_12D6( var_0 * 2 - 2 );
    level thread _id_12D6( var_0 * 3 );
    level thread _id_12D6( var_0 * 3 - 1 );
    level thread _id_12D6( var_0 * 3 - 2 );

    for (;;)
    {
        level waittill( "defcon_killstreak", var_1, var_2 );

        if ( game["defcon"] <= 1 )
            continue;

        if ( var_1 % var_0 == var_0 - 2 )
        {
            var_3 = level._id_2EEE;

            for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
            {
                var_4 = var_3[var_5];

                if ( !_func_00E5( var_4 ) )
                    continue;

                var_4 thread _id_047F::_id_2EC5( "two_from_defcon", var_2 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            continue;
        }

        if ( var_1 % var_0 == var_0 - 1 )
        {
            var_6 = level._id_2EEE;

            for ( var_7 = _func_00B7( var_6 ); _func_0012( var_7 ); var_7 = _func_00B8( var_6, var_7 ) )
            {
                var_4 = var_6[var_7];

                if ( !_func_00E5( var_4 ) )
                    continue;

                var_4 thread _id_047F::_id_2EC5( "one_from_defcon", var_2 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            continue;
        }

        _id_40C9( game["defcon"] - 1, var_2, var_1 );
    }
}

_id_40C9( var_0, var_1, var_2 )
{
    var_0 = _func_0045( var_0 );
    var_3 = game["defcon"];
    game["defcon"] = var_0;
    level._id_2B9C = level._id_12D8[var_0];
    _func_0017( "scr_defcon", game["defcon"] );

    if ( _func_0012( var_1 ) )
        var_1 notify( "changed_defcon" );

    if ( var_0 == var_3 )
        return;

    if ( game["defcon"] == 3 && _func_0012( var_1 ) )
    {
        var_1 _id_04B6::_id_1E9F( "airdrop_mega" );
        var_1 thread _id_047F::_id_3AA9( "caused_defcon", var_2 );
    }

    var_4 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( _func_00E5( var_5 ) )
        {
            var_5 thread _id_047F::_id_12D9( game["defcon"], var_0 < var_3 );

            if ( _func_0012( var_1 ) )
                var_5 thread _id_047F::_id_2EC5( "changed_defcon", var_1 );
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}
