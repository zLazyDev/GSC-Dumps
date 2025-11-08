
_id_1215( var_0 )
{
    return level._id_11EF[self._id_1210][var_0];
}

_id_D136( var_0, var_1 )
{
    self.team = var_0;
    self._id_002E = var_0;
    self.pers["team"] = var_0;
    self.owner = var_1;
    self _meth_835F( var_1 );
    self _meth_8312( var_1 );
}

_id_812C()
{
    self._id_1210 = "player";
    self.pers = [];
    self._id_7552 = 0;
    self._id_8730 = 0;
    self._id_8735 = 1;
    self._id_10A22 = 0;
    self._id_E393 = 0;
    self._id_5501 = self _meth_8130();
    self._id_120F = 0;
    self._id_11F0 = 0;
    self._id_002D = undefined;
    self._id_0229 = 0;
    self._id_022D = 0;
    self _meth_809E();
    _id_826D( 0 );
}

_id_826D( var_0 )
{
    if ( !var_0 )
    {
        self.class = undefined;
        self._id_8FAF = undefined;
        self._id_A25F = undefined;
        self._id_1FAF = undefined;
        self._id_725C = undefined;
        self._id_02DA = undefined;
        self._id_AFF7 = undefined;
        self._id_10DA9 = undefined;
        self._id_A8EC = undefined;
        self._id_F398 = undefined;
        self._id_32EC = undefined;
        self._id_31AC = undefined;
        self._id_03B9 = undefined;
        self._id_03B8 = undefined;
        self._id_904F = undefined;
        self._id_904C = undefined;
        scripts\common\input_allow::_id_38B0( "weapon" );
        scripts\common\input_allow::_id_38B0( "weaponSwitch" );
        scripts\common\input_allow::_id_38B0( "offhandWeaps" );
        scripts\common\input_allow::_id_38B0( "usability" );
        self._id_D9D7 = undefined;
        self._id_C0FB = undefined;
    }
    else
    {
        self._id_A25F = 1;
        self._id_1FAF = 5;
        self._id_725C = scripts\mp\utility\_player::_id_6E21();
        self._id_02DA = self._id_725C;
        self._id_03B9 = self.team;
        self._id_03B8 = "playing";
        self._id_D9D7 = 0;
        self._id_C0FB = 0;
        self._id_11F0 = 1;

        if ( scripts\mp\utility\_entity::_id_8877( self ) )
        {
            self._id_A8EC = 1;
            scripts\mp\_gameobjects::_id_805E();
        }
    }
}

_id_6A56( var_0 )
{
    var_1 = undefined;

    if ( isdefined( level._id_1212 ) )
    {
        foreach ( var_3 in level._id_1212 )
        {
            if ( !isdefined( var_3._id_8730 ) || !var_3._id_8730 )
            {
                if ( isdefined( var_3._id_10847 ) && var_3._id_10847 )
                    continue;

                var_1 = var_3;
                var_1 _id_812C();

                if ( isdefined( var_0 ) )
                    var_1._id_1210 = var_0;

                break;
            }
        }
    }

    return var_1;
}

_id_0EE4()
{
    self._id_8730 = 1;
}

_id_4386()
{
    thread _id_4387();
}

_id_4387()
{
    self notify( "deactivateAgentDelayed" );
    self endon( "deactivateAgentDelayed" );

    if ( scripts\mp\utility\_entity::_id_8877( self ) )
        scripts\mp\_spawnlogic::_id_C4B0();

    scripts\mp\_spawnlogic::_id_C4A7();
    wait 0.05;
    self._id_8730 = 0;
    self._id_7552 = 0;
    self.owner = undefined;
    self._id_3B86 = undefined;
    self._id_10847 = undefined;

    foreach ( var_1 in level._id_33FD )
    {
        if ( isdefined( var_1._id_1DDE ) )
        {
            foreach ( var_4, var_3 in var_1._id_1DDE )
            {
                if ( var_3 == self )
                    var_1._id_1DDE[var_4] = undefined;
            }
        }
    }

    if ( isdefined( self._id_7611 ) )
    {
        self _meth_809D( self._id_7611 );
        self._id_7611 = undefined;
    }

    self notify( "disconnect" );
}

_id_6BAB( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "all";

    var_1 = _id_6882( var_0 );
    return var_1.size;
}

_id_6882( var_0 )
{
    var_1 = [];

    if ( !isdefined( level._id_1212 ) )
        return var_1;

    foreach ( var_3 in level._id_1212 )
    {
        if ( isdefined( var_3._id_8730 ) && var_3._id_8730 )
        {
            if ( var_0 == "all" || var_3._id_1210 == var_0 )
                var_1[var_1.size] = var_3;
        }
    }

    return var_1;
}

_id_6BB4( var_0 )
{
    return _id_6BB5( var_0, "all" );
}

_id_6BB5( var_0, var_1 )
{
    var_2 = 0;

    if ( !isdefined( level._id_1212 ) )
        return var_2;

    foreach ( var_4 in level._id_1212 )
    {
        if ( isdefined( var_4._id_8730 ) && var_4._id_8730 )
        {
            if ( isdefined( var_4.owner ) && var_4.owner == var_0 )
            {
                if ( var_1 == "all" && var_4._id_1210 != "alien" || var_4._id_1210 == var_1 )
                    var_2++;
            }
        }
    }

    return var_2;
}

_id_6BB6( var_0, var_1 )
{
    var_2 = 0;

    if ( !isdefined( level._id_1212 ) )
        return var_2;

    foreach ( var_4 in level._id_1212 )
    {
        if ( isdefined( var_4._id_8730 ) && var_4._id_8730 )
        {
            if ( isdefined( var_4.team ) && var_4.team == var_0 )
            {
                if ( var_1 == "all" && var_4._id_1210 != "alien" || var_4._id_1210 == var_1 )
                    var_2++;
            }
        }
    }

    return var_2;
}

_id_6DF2( var_0, var_1, var_2 )
{
    var_3 = _func_00B4( self.origin, 350, 64, 128, "Path" );

    if ( !isdefined( var_3 ) || var_3.size == 0 )
        return undefined;

    if ( isdefined( level._id_10C5D ) && isdefined( level._id_F63D ) )
    {
        var_4 = var_3;
        var_3 = [];

        foreach ( var_6 in var_4 )
        {
            if ( var_6.origin[2] > level._id_10C5D || !_func_0119( var_6.origin, level._id_F63D ) )
                var_3[var_3.size] = var_6;
        }
    }

    var_8 = anglestoforward( self.angles );
    var_9 = -10;
    var_10 = scripts\mp\_spawnlogic::_id_6C6C( self );
    var_11 = ( 0, 0, var_10 );

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_12 = [];
    var_13 = [];

    foreach ( var_15 in var_3 )
    {
        if ( !var_15 _meth_80B9( "stand" ) || isdefined( var_15._id_A502 ) )
            continue;

        if ( isdefined( level._id_20EC ) && scripts\engine\_utility::_id_1BA0( level._id_20EC, var_15 ) )
            continue;

        var_16 = vectornormalize( var_15.origin - self.origin );
        var_17 = _func_025B( var_8, var_16 );

        for ( var_18 = 0; var_18 < var_13.size; var_18++ )
        {
            if ( var_17 > var_13[var_18] )
            {
                for ( var_19 = var_13.size; var_19 > var_18; var_19-- )
                {
                    var_13[var_19] = var_13[var_19 - 1];
                    var_12[var_19] = var_12[var_19 - 1];
                }

                break;
            }
        }

        var_12[var_18] = var_15;
        var_13[var_18] = var_17;
    }

    var_21 = [];

    for ( var_18 = 0; var_18 < var_12.size; var_18++ )
    {
        var_15 = var_12[var_18];
        var_22 = self.origin + var_11;
        var_23 = var_15.origin + var_11;

        if ( var_18 > 0 )
            wait 0.05;

        if ( !_func_0201( var_22, var_23, 0, self ) )
            continue;

        if ( var_1 )
        {
            if ( var_18 > 0 )
                wait 0.05;

            var_24 = _func_0199( var_15.origin + var_11, var_15.origin );

            if ( distancesquared( var_24, var_15.origin ) > 1 )
                continue;
        }

        if ( var_0 )
        {
            if ( var_18 > 0 )
                wait 0.05;

            var_24 = _func_0197( var_22, var_23 );

            if ( distancesquared( var_24, var_23 ) > 1 )
                continue;
        }

        var_21[var_21.size] = var_15;

        if ( var_21.size == var_2 )
            return var_21;
    }

    return undefined;
}

_id_6E33( var_0, var_1 )
{
    var_2 = _id_6DF2( var_0, var_1, 1 );

    if ( !isdefined( var_2 ) )
        return undefined;

    return var_2[0];
}

_id_8D5E( var_0 )
{
    var_0 _meth_80B8( var_0._id_0219 + 500000, var_0.origin );
}

_id_8D71()
{
    self [[ _id_1215( "on_damaged" ) ]]( level, undefined, self._id_0219 + 1, 0, "MOD_CRUSH", "none", ( 0, 0, 0 ), ( 0, 0, 0 ), "none", 0 );
}
