
_id_21FD()
{
    if ( !_func_0012( game["gamestarted"] ) )
    {
        _func_0123( "mp/matchdata.def" );
        _func_011F( "map", level._id_01F0 );

        if ( level._id_1FB0 )
        {
            var_0 = level._id_1AD1 + " hc";
            _func_011F( "gametype", var_0 );
        }
        else
            _func_011F( "gametype", level._id_1AD1 );

        _func_011F( "buildVersion", _func_012A() );
        _func_011F( "buildNumber", _func_012B() );
        _func_011F( "dateTime", _func_012C() );
        _func_0125();
    }

    level._id_27E1 = 285;
    level._id_27E6 = 26;
    level._id_27D8 = 150;
    level._id_27DF = 125;
    level._id_27E2 = 30;
    level._id_27E8 = 10;
    level._id_27E7 = 10;
    level thread _id_1ABE();
    level thread _id_16FE();
}

_id_1D33()
{
    return _func_0120( "dateTime" );
}

_id_26FD( var_0, var_1 )
{
    if ( !_id_0DE4( self ) || !_id_0DE6() )
        return;

    var_2 = _func_0120( "killstreakCount" );
    _func_011F( "killstreakCount", var_2 + 1 );
    _func_011F( "killstreaks", var_2, "eventType", var_0 );
    _func_011F( "killstreaks", var_2, "player", self._id_0F51 );
    _func_011F( "killstreaks", var_2, "eventTime", _func_0020() );
    _func_011F( "killstreaks", var_2, "eventPos", 0, _func_0045( var_1[0] ) );
    _func_011F( "killstreaks", var_2, "eventPos", 1, _func_0045( var_1[1] ) );
    _func_011F( "killstreaks", var_2, "eventPos", 2, _func_0045( var_1[2] ) );
}

_id_26F9( var_0, var_1 )
{
    if ( !_id_0DE4( self ) || !_id_0DE5() )
        return;

    var_2 = _func_0120( "eventCount" );
    _func_011F( "eventCount", var_2 + 1 );
    _func_011F( "events", var_2, "eventType", var_0 );
    _func_011F( "events", var_2, "player", self._id_0F51 );
    _func_011F( "events", var_2, "eventTime", _func_0020() );
    _func_011F( "events", var_2, "eventPos", 0, _func_0045( var_1[0] ) );
    _func_011F( "events", var_2, "eventPos", 1, _func_0045( var_1[1] ) );
    _func_011F( "events", var_2, "eventPos", 2, _func_0045( var_1[2] ) );
}

_id_26FA( var_0, var_1 )
{
    if ( !_id_0DE7( var_0 ) )
        return;

    _func_011F( "lives", var_0, "modifiers", var_1, 1 );
}

_id_26FF( var_0, var_1 )
{
    if ( !_id_0DE7( var_0 ) )
        return;

    _func_011F( "lives", var_0, "multikill", var_1 );
}

_id_2702( var_0 )
{
    if ( !_id_0DE4( self ) || !_id_0DE7( var_0 ) )
        return;

    _func_011F( "lives", var_0, "player", self._id_0F51 );
    _func_011F( "lives", var_0, "spawnPos", 0, _func_0045( self._id_3A76[0] ) );
    _func_011F( "lives", var_0, "spawnPos", 1, _func_0045( self._id_3A76[1] ) );
    _func_011F( "lives", var_0, "spawnPos", 2, _func_0045( self._id_3A76[2] ) );
    _func_011F( "lives", var_0, "wasTacticalInsertion", self._id_43E1 );
    _func_011F( "lives", var_0, "team", self._id_0278 );
    _func_011F( "lives", var_0, "spawnTime", self._id_3A7B );
    _func_011F( "lives", var_0, "duration", _func_0020() - self._id_3A7B );
    _id_26FE( var_0 );
}

_id_2703( var_0, var_1 )
{
    if ( !_id_0DE4( self ) )
        return;

    _func_011F( "players", self._id_0F51, var_1, var_0 );
}

_id_26FE( var_0 )
{
    if ( !_id_0DE4( self ) || !_id_0DE7( var_0 ) || self._id_118F == "gamemode" )
        return;

    var_1 = self._id_118F;

    if ( _func_006C( var_1, "custom" ) )
    {
        var_2 = _id_0454::_id_1C78( var_1 );
        var_3 = _id_046E::_id_0D5F( var_2, 0 );
        var_4 = _id_046E::_id_0D60( var_2, 0 );
        var_5 = _id_046E::_id_0D61( var_2, 0 );
        var_6 = _id_046E::_id_0D5F( var_2, 1 );
        var_7 = _id_046E::_id_0D60( var_2, 1 );
        var_8 = _id_046E::_id_0D61( var_2, 1 );
        var_9 = "specialty_null";
        var_10 = _id_046E::_id_0D5C( var_2, 0 );
        var_11 = "specialty_null";
        var_12 = "specialty_null";
        var_13 = "specialty_null";
        var_14 = "specialty_null";
        var_15 = "specialty_null";
        var_16 = "specialty_null";
        var_17 = "none";
        var_18 = "none";
        var_19 = "none";
    }
    else
    {
        var_2 = _id_0454::_id_1C78( var_1 );
        var_3 = _id_046E::_id_3CF2( level._id_0EF6, var_2, 0 );
        var_4 = _id_046E::_id_3CF3( level._id_0EF6, var_2, 0, 0 );
        var_5 = _id_046E::_id_3CF3( level._id_0EF6, var_2, 0, 1 );
        var_6 = _id_046E::_id_3CF2( level._id_0EF6, var_2, 1 );
        var_7 = _id_046E::_id_3CF3( level._id_0EF6, var_2, 1, 0 );
        var_8 = _id_046E::_id_3CF3( level._id_0EF6, var_2, 1, 1 );
        var_9 = _id_046E::_id_3CEE( level._id_0EF6, var_2 );
        var_10 = _id_046E::_id_3CEC( level._id_0EF6, var_2, 0 );
        var_11 = _id_046E::_id_3CF0( level._id_0EF6, var_2, 1 );
        var_12 = _id_046E::_id_3CF0( level._id_0EF6, var_2, 2 );
        var_13 = _id_046E::_id_3CF0( level._id_0EF6, var_2, 3 );
        var_14 = _id_046E::_id_3CF0( level._id_0EF6, var_2, 5 );
        var_15 = _id_046E::_id_3CF4( level._id_0EF6, var_2, 0 );
        var_16 = _id_046E::_id_3CF4( level._id_0EF6, var_2, 1 );
        var_17 = _id_046E::_id_3CED( level._id_0EF6, var_2, 1 );
        var_18 = _id_046E::_id_3CED( level._id_0EF6, var_2, 2 );
        var_19 = _id_046E::_id_3CED( level._id_0EF6, var_2, 3 );
    }

    var_4 = _id_0454::_id_41B4( var_4 );
    var_5 = _id_0454::_id_41B4( var_5 );
    var_7 = _id_0454::_id_41B4( var_7 );
    var_8 = _id_0454::_id_41B4( var_8 );
    _func_011F( "lives", var_0, "primaryWeapon", var_3 );
    _func_011F( "lives", var_0, "primaryAttachments", 0, var_4 );
    _func_011F( "lives", var_0, "primaryAttachments", 1, var_5 );
    _func_011F( "lives", var_0, "secondaryWeapon", var_6 );
    _func_011F( "lives", var_0, "secondaryAttachments", 0, var_7 );
    _func_011F( "lives", var_0, "secondaryAttachments", 1, var_7 );
    _func_011F( "lives", var_0, "offhandWeapon", var_9 );
    _func_011F( "lives", var_0, "equipment", var_10 );
}

_id_2701( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !_id_0DE4( self ) || _func_00F1( var_1 ) && !_id_0DE4( var_1 ) || !_id_0DE7( var_0 ) )
        return;

    if ( var_0 >= level._id_27E1 )
        return;

    if ( var_4 == "none" )
    {
        var_7 = "none";
        var_8 = "none";
    }
    else
    {
        var_7 = _func_009B( var_4 );
        var_8 = _func_009A( var_4 );
    }

    if ( _func_006C( var_4, "destructible" ) )
        var_4 = "destructible";

    if ( _func_0012( var_7 ) && ( var_7 == "primary" || var_7 == "altmode" ) && ( var_8 == "pistol" || var_8 == "smg" || var_8 == "rifle" || var_8 == "spread" || var_8 == "mg" || var_8 == "grenade" || var_8 == "rocketlauncher" || var_8 == "sniper" ) )
    {
        var_9 = undefined;

        if ( var_7 == "altmode" )
        {
            var_9 = var_4;
            var_4 = var_5;
            _func_011F( "lives", var_0, "altMode", 1 );
        }

        var_10 = _func_0070( var_4, "_" );

        if ( var_10[0] == "iw5" || var_10[0] == "iw6" )
        {
            var_15 = var_10[0] + "_" + var_10[1];
            _func_011F( "lives", var_0, "weapon", var_15 );

            if ( _id_0454::isattachmentsniperscopedefaulttokenized( var_10, var_10[3] ) )
                var_10[3] = undefined;
            else if ( _id_0454::isattachmentsniperscopedefaulttokenized( var_10, var_10[4] ) )
                var_10[4] = undefined;

            if ( _func_0012( var_10[3] ) && _id_0454::_id_239D( var_10[3] ) )
            {
                var_16 = _id_0454::_id_41B4( var_10[3] );
                _func_011F( "lives", var_0, "attachments", 0, var_16 );
            }

            if ( _func_0012( var_10[4] ) && _id_0454::_id_239D( var_10[4] ) )
            {
                var_16 = _id_0454::_id_41B4( var_10[4] );
                _func_011F( "lives", var_0, "attachments", 1, var_16 );
            }
        }
        else if ( var_10[0] == "alt" )
        {
            var_15 = var_10[1] + "_" + var_10[2];
            _func_011F( "lives", var_0, "weapon", var_15 );

            if ( _func_0012( var_10[4] ) && _id_0454::_id_239D( var_10[4] ) )
            {
                var_16 = _id_0454::_id_41B4( var_10[4] );
                _func_011F( "lives", var_0, "attachments", 0, var_16 );
            }

            if ( _func_0012( var_10[5] ) && _id_0454::_id_239D( var_10[5] ) )
            {
                var_16 = _id_0454::_id_41B4( var_10[5] );
                _func_011F( "lives", var_0, "attachments", 1, var_16 );
            }
        }
        else
        {
            var_10[var_10.size - 1] = undefined;
            _func_011F( "lives", var_0, "weapon", var_10[0] );

            if ( _func_0012( var_10[1] ) && var_7 != "altmode" )
            {
                var_16 = _id_0454::_id_41B4( var_10[1] );
                _func_011F( "lives", var_0, "attachments", 0, var_16 );
            }

            if ( _func_0012( var_10[2] ) && var_7 != "altmode" )
            {
                var_16 = _id_0454::_id_41B4( var_10[2] );
                _func_011F( "lives", var_0, "attachments", 1, var_16 );
            }
        }
    }
    else if ( var_7 == "item" || var_7 == "offhand" )
    {
        var_17 = _id_0454::_id_3C37( var_4, "_mp" );
        _func_011F( "lives", var_0, "weapon", var_17 );
    }
    else
        _func_011F( "lives", var_0, "weapon", var_4 );

    if ( _id_0454::_id_2401( var_4 ) )
        _func_011F( "lives", var_0, "modifiers", "killstreak", 1 );

    _func_011F( "lives", var_0, "mod", var_3 );

    if ( _func_00F1( var_1 ) )
    {
        _func_011F( "lives", var_0, "attacker", var_1._id_0F51 );
        _func_011F( "lives", var_0, "attackerPos", 0, _func_0045( var_1._id_01A8[0] ) );
        _func_011F( "lives", var_0, "attackerPos", 1, _func_0045( var_1._id_01A8[1] ) );
        _func_011F( "lives", var_0, "attackerPos", 2, _func_0045( var_1._id_01A8[2] ) );
        var_18 = _func_0066( ( 0, self._id_002F[1], 0 ) );
        var_19 = self._id_01A8 - var_1._id_01A8;
        var_19 = _func_005F( ( var_19[0], var_19[1], 0 ) );
        _func_011F( "lives", var_0, "dotOfDeath", _func_005D( var_18, var_19 ) );

        if ( var_1 _id_0454::_id_23F6() )
            _func_011F( "lives", var_0, "attackerIsJuggernaut", 1 );
    }
    else
    {
        _func_011F( "lives", var_0, "attacker", 255 );
        _func_011F( "lives", var_0, "attackerPos", 0, _func_0045( self._id_01A8[0] ) );
        _func_011F( "lives", var_0, "attackerPos", 1, _func_0045( self._id_01A8[1] ) );
        _func_011F( "lives", var_0, "attackerPos", 2, _func_0045( self._id_01A8[2] ) );
    }

    _func_011F( "lives", var_0, "player", self._id_0F51 );
    _func_011F( "lives", var_0, "deathPos", 0, _func_0045( self._id_01A8[0] ) );
    _func_011F( "lives", var_0, "deathPos", 1, _func_0045( self._id_01A8[1] ) );
    _func_011F( "lives", var_0, "deathPos", 2, _func_0045( self._id_01A8[2] ) );
    _func_011F( "lives", var_0, "deathAngles", 0, _func_0045( self._id_002F[0] ) );
    _func_011F( "lives", var_0, "deathAngles", 1, _func_0045( self._id_002F[1] ) );
    _func_011F( "lives", var_0, "deathAngles", 2, _func_0045( self._id_002F[2] ) );
}

_id_2700()
{
    if ( !_id_0DE4( self ) )
        return;

    _func_011F( "players", self._id_0F51, "score", _id_0454::_id_1D94( "score" ) );

    if ( _id_0454::_id_1D94( "assists" ) > 255 )
        _func_011F( "players", self._id_0F51, "assists", 255 );
    else
        _func_011F( "players", self._id_0F51, "assists", _id_0454::_id_1D94( "assists" ) );

    if ( _id_0454::_id_1D94( "longestStreak" ) > 255 )
        _func_011F( "players", self._id_0F51, "longestStreak", 255 );
    else
        _func_011F( "players", self._id_0F51, "longestStreak", _id_0454::_id_1D94( "longestStreak" ) );
}

_id_16FE()
{
    level waittill( "game_ended" );
    var_0 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_0 ); _func_0012( var_4 ); var_4 = _func_00B8( var_0, var_4 ) )
    {
        var_1 = var_0[var_4];
        wait 0.05;

        if ( !_func_0012( var_1 ) )
            continue;

        if ( _func_0012( var_1._id_13D9 ) && var_1._id_13D9 )
            var_1 _meth_80B7( "restXPGoal", var_1._id_13D9 );

        if ( _func_0012( var_1._id_4495 ) )
        {
            var_1 _id_157C();
            var_2 = 0;

            if ( var_1._id_4495.size > 3 )
            {
                for ( var_3 = var_1._id_4495.size - 1; var_3 > var_1._id_4495.size - 3; var_3-- )
                {
                    var_1 _meth_80BB( "round", "weaponsUsed", var_2, var_1._id_4495[var_3] );
                    var_1 _meth_80BB( "round", "weaponXpEarned", var_2, var_1._id_449A[var_3] );
                    var_2++;
                }
            }
            else
            {
                for ( var_3 = var_1._id_4495.size - 1; var_3 >= 0; var_3-- )
                {
                    var_1 _meth_80BB( "round", "weaponsUsed", var_2, var_1._id_4495[var_3] );
                    var_1 _meth_80BB( "round", "weaponXpEarned", var_2, var_1._id_449A[var_3] );
                    var_2++;
                }
            }
        }
        else
        {
            var_1 _meth_80BB( "round", "weaponsUsed", 0, "none" );
            var_1 _meth_80BB( "round", "weaponsUsed", 1, "none" );
            var_1 _meth_80BB( "round", "weaponsUsed", 2, "none" );
            var_1 _meth_80BB( "round", "weaponXpEarned", 0, 0 );
            var_1 _meth_80BB( "round", "weaponXpEarned", 1, 0 );
            var_1 _meth_80BB( "round", "weaponXpEarned", 2, 0 );
        }

        if ( _func_0012( var_1._id_0E57 ) )
            var_1 _meth_80BB( "round", "challengeNumCompleted", var_1._id_0E57.size );
        else
            var_1 _meth_80BB( "round", "challengeNumCompleted", 0 );

        for ( var_3 = 0; var_3 < 20; var_3++ )
        {
            if ( _func_0012( var_1._id_0E57 ) && _func_0012( var_1._id_0E57[var_3] ) && var_1._id_0E57[var_3] != "ch_prestige" && !_func_006C( var_1._id_0E57[var_3], "_daily" ) && !_func_006C( var_1._id_0E57[var_3], "_weekly" ) )
            {
                var_1 _meth_80BB( "round", "challengesCompleted", var_3, var_1._id_0E57[var_3] );
                continue;
            }

            var_1 _meth_80BB( "round", "challengesCompleted", var_3, "" );
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_157C()
{
    var_0 = self._id_449A;
    var_1 = self._id_449A.size;

    for ( var_2 = var_1 - 1; var_2 > 0; var_2-- )
    {
        for ( var_3 = 1; var_3 <= var_2; var_3++ )
        {
            if ( var_0[var_3 - 1] < var_0[var_3] )
            {
                var_4 = self._id_4495[var_3];
                self._id_4495[var_3] = self._id_4495[var_3 - 1];
                self._id_4495[var_3 - 1] = var_4;
                var_5 = self._id_449A[var_3];
                self._id_449A[var_3] = self._id_449A[var_3 - 1];
                self._id_449A[var_3 - 1] = var_5;
                var_0 = self._id_449A;
            }
        }
    }
}

_id_1ABE()
{
    level waittill( "game_ended" );
    var_0 = level._id_2EEE;

    for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
    {
        var_1 = var_0[var_3];
        var_1 _id_2700();

        if ( !_func_00E5( var_1 ) )
            continue;

        var_2 = _id_0454::_id_1D50();
        var_1 _id_2702( var_2 );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

_id_0DE4( var_0 )
{
    if ( _func_01E9( var_0 ) )
        return 0;

    return var_0._id_0F51 < level._id_27E2;
}

_id_0DE5()
{
    return _func_0120( "eventCount" ) < level._id_27D8;
}

_id_0DE6()
{
    return _func_0120( "killstreakCount" ) < level._id_27DF;
}

_id_0DE7( var_0 )
{
    return _func_0120( "lifeCount" ) < level._id_27E1;
}

_id_2705( var_0, var_1, var_2 )
{
    if ( !_id_0DE4( self ) )
        return;

    if ( _id_0454::_id_2401( var_0 ) )
        return;

    var_3 = _func_0120( "players", self._id_0F51, "weaponStats", var_0, var_1 );

    if ( var_1 == "kills" || var_1 == "deaths" || var_1 == "headShots" )
    {
        if ( var_3 + var_2 > 255 )
            _func_011F( "players", self._id_0F51, "weaponStats", var_0, var_1, 255 );
        else
            _func_011F( "players", self._id_0F51, "weaponStats", var_0, var_1, var_3 + var_2 );
    }

    _func_011F( "players", self._id_0F51, "weaponStats", var_0, var_1, var_3 + var_2 );
}

_id_26F5( var_0, var_1, var_2 )
{
    if ( !_id_0DE4( self ) )
        return;

    var_3 = _func_0120( "players", self._id_0F51, "attachmentsStats", var_0, var_1 );
    _func_011F( "players", self._id_0F51, "attachmentsStats", var_0, var_1, var_3 + var_2 );
}

_id_0D19()
{
    var_0 = [];
    var_1 = 149;

    for ( var_2 = 0; var_2 <= var_1; var_2++ )
    {
        var_3 = _func_00BA( "mp/statstable.csv", 0, var_2, 4 );

        if ( var_3 == "" )
            continue;

        if ( !_func_006C( _func_00BA( "mp/statsTable.csv", 0, var_2, 2 ), "weapon_" ) )
            continue;

        if ( _func_00BA( "mp/statsTable.csv", 0, var_2, 2 ) == "weapon_other" )
            continue;

        var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_26F7( var_0, var_1 )
{
    if ( !_id_0DE4( self ) )
        return;

    if ( _func_006C( var_0, "_daily" ) || _func_006C( var_0, "_weekly" ) )
        return;

    var_2 = _func_0120( "players", self._id_0F51, "challengeCount" );

    if ( var_2 < level._id_27E8 )
    {
        _func_011F( "players", self._id_0F51, "challenge", var_2, var_0 );
        _func_011F( "players", self._id_0F51, "tier", var_2, var_1 );
        _func_011F( "players", self._id_0F51, "challengeCount", var_2 + 1 );
    }
}

_id_26F6( var_0 )
{
    if ( !_id_0DE4( self ) )
        return;

    var_1 = _func_0120( "players", self._id_0F51, "awardCount" );

    if ( var_1 < level._id_27E7 )
    {
        _func_011F( "players", self._id_0F51, "awards", var_1, var_0 );
        _func_011F( "players", self._id_0F51, "awardCount", var_1 + 1 );
    }
}

_id_26FB()
{
    if ( !_id_0DE4( self ) )
        return;

    _func_011F( "players", self._id_0F51, "killsConfirmed", self._id_01BC["confirmed"] );
}

_id_26FC()
{
    if ( !_id_0DE4( self ) )
        return;

    _func_011F( "players", self._id_0F51, "killsDenied", self._id_01BC["denied"] );
}
