
_id_275E()
{
    if ( _func_0012( level._id_2DA6 ) )
        return;

    level._id_2DA6 = 1;
    var_0 = _func_00E0( "pipe_shootable", "targetname" );

    if ( !var_0.size )
        return;

    level._id_0555 = _func_00E3();
    level._id_0555._id_2B74 = 0;
    var_0 thread _id_2F7F();
    var_0 thread _id_288E();
    thread _id_2F6B( var_0 );
}

_id_2F6B( var_0 )
{
    waittillframeend;

    if ( level._id_1102 )
        return;

    _id_0362::_id_0908( var_0, ::_id_2DA8 );
}

_id_2DA8()
{
    self _meth_8177( 1 );
    self _meth_8178( 0 );
    self._id_2DA0 = [];
    var_0 = undefined;

    if ( _func_0012( self._id_0275 ) )
    {
        var_0 = _id_0362::_id_1E07( self._id_0275, "targetname" );
        self._id_058F = var_0._id_01A8;
        var_1 = _func_0066( var_0._id_002F );
        var_1 *= 128;
        self._id_0A2B = self._id_058F + var_1;
    }
    else
    {
        var_1 = _func_0066( self._id_002F );
        var_2 = var_1 * 64;
        self._id_058F = self._id_01A8 + var_2;
        var_2 = var_1 * -64;
        self._id_0A2B = self._id_01A8 + var_2;
    }

    thread _id_2DA2();
}

_id_2DA2()
{
    var_0 = ( 0, 0, 0 );
    var_1 = 0;
    var_2 = 4;

    for (;;)
    {
        self waittill( "damage", var_3, var_4, var_5, var_0, var_6 );

        if ( var_1 )
        {
            if ( _func_003B( 100 ) <= 33 )
                continue;
        }

        var_1 = 1;
        var_7 = _id_2DA1( var_5, var_0, var_6, var_4 );

        if ( var_7 )
            var_2--;

        if ( var_2 <= 0 )
            break;
    }

    self _meth_8177( 0 );
}

_id_2DA1( var_0, var_1, var_2, var_3 )
{
    if ( level._id_0555._id_2B74 > 8 )
        return 0;

    if ( !_func_0012( level._id_0555._id_0554[var_2] ) )
        var_1 = _id_2D9B( var_1, var_2 );
    else
        var_1 = self [[ level._id_0555._id_0554[var_2] ]]( var_1, var_2 );

    if ( !_func_0012( var_1 ) )
        return 0;

    if ( _func_0012( var_3._id_0061 ) && var_3._id_0061 == "worldspawn" )
        return 0;

    var_4 = self._id_2DA0;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( _func_0057( var_1, var_5._id_01A8 ) < 25 )
            return 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_7 = undefined;

    if ( _func_0161( var_3 ) )
        var_7 = var_3 _meth_8023();
    else
        var_7 = var_3._id_01A8;

    var_8 = var_1 - var_7;
    var_9 = _func_0030( var_7, var_7 + 1.5 * var_8, 0, var_3, 0 );

    if ( _func_0012( var_9["normal"] ) && _func_0012( var_9["entity"] ) && var_9["entity"] == self )
    {
        var_10 = var_9["normal"];
        thread _id_2DA5( var_1, var_10, var_3 );
        return 1;
    }

    return 0;
}

_id_2DA5( var_0, var_1, var_2 )
{
    var_3 = level._id_0555._id_1A8D[self._id_01F4];
    var_4 = level._id_0555._id_0553[self._id_01F4];
    var_5 = _func_0045( var_4 / var_3 );
    var_6 = 30;
    var_7 = level._id_0555._id_056E[self._id_01F4 + "_hit"];
    var_8 = level._id_0555._id_056E[self._id_01F4 + "_loop"];
    var_9 = level._id_0555._id_056E[self._id_01F4 + "_end"];
    var_10 = _func_002D( "script_origin", var_0 );
    var_10 _meth_82E8();
    var_10 _meth_82D3( var_7 );
    var_10 _meth_82DE( var_8 );
    self._id_2DA0[self._id_2DA0.size] = var_10;

    if ( _id_0362::_id_2447() || self._id_01F4 != "steam" )
        thread _id_2D9D( var_0, var_1, var_2, var_10 );

    if ( self._id_01F4 == "oil_leak" )
    {
        var_11 = _func_002D( "script_model", var_0 );
        var_11 _meth_802C( "tag_origin" );
        var_11._id_002F = _func_0060( var_1 );
        _func_007F( level._id_0555._id_0514[self._id_01F4], var_11, "tag_origin" );
        level._id_0555._id_2B74++;
        var_11 _meth_816D( 90, var_3, 1, 1 );
        wait( var_3 );
        _func_0080( level._id_0555._id_0514[self._id_01F4], var_11, "tag_origin" );
        var_5--;
    }
    else
    {
        _func_007E( level._id_0555._id_0514[self._id_01F4], var_0, var_1 );
        level._id_0555._id_2B74++;
        wait( var_3 );
        var_5--;
    }

    while ( level._id_0555._id_2B74 <= 8 && var_5 > 0 )
    {
        if ( self._id_01F4 == "oil_leak" )
        {
            var_11 = _func_002D( "script_model", var_0 );
            var_11 _meth_802C( "tag_origin" );
            var_11._id_002F = _func_0060( var_1 );
            _func_007F( level._id_0555._id_0514[self._id_01F4], var_11, "tag_origin" );
            level._id_0555._id_2B74++;
            var_11 _meth_816D( 90, var_3, 1, 1 );
            wait( var_3 );
            _func_0080( level._id_0555._id_0514[self._id_01F4], var_11, "tag_origin" );
            continue;
        }

        _func_007E( level._id_0555._id_0514[self._id_01F4], var_0, var_1 );
        wait( var_3 );
        var_5--;
    }

    var_10 _meth_82D3( var_9 );
    wait 0.5;
    var_10 _meth_8026( var_8 );
    var_10 _meth_802B();
    self._id_2DA0 = _id_0362::_id_08FD( self._id_2DA0 );
    level._id_0555._id_2B74--;
}

_id_2D9D( var_0, var_1, var_2, var_3 )
{
    if ( !_id_07C7() )
        return;

    var_3 endon( "death" );
    var_4 = var_3._id_01A8 + _func_005F( var_1 ) * 40;
    var_5 = level._id_0555._id_0513[self._id_01F4];

    for (;;)
    {
        if ( !_func_0012( self._id_121C ) )
            self _meth_8081( var_4, 36, var_5, var_5 * 0.75, undefined, "MOD_TRIGGER_HURT" );
        else
            self _meth_8081( var_4, 36, var_5, var_5 * 0.75, var_2, "MOD_TRIGGER_HURT" );

        wait 0.4;
    }
}

_id_07C7()
{
    if ( !_id_0362::_id_2447() )
        return 0;

    if ( !_func_0012( level._id_2DA7 ) )
        return 1;

    return level._id_2DA7;
}

_id_288E()
{
    level._id_0555._id_0554 = [];
    level._id_0555._id_0554["MOD_UNKNOWN"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_PISTOL_BULLET"] = ::_id_2D9A;
    level._id_0555._id_0554["MOD_RIFLE_BULLET"] = ::_id_2D9A;
    level._id_0555._id_0554["MOD_GRENADE"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_GRENADE_SPLASH"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_PROJECTILE"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_PROJECTILE_SPLASH"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_TRIGGER_HURT"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_EXPLOSIVE"] = ::_id_2D9C;
    level._id_0555._id_0554["MOD_EXPLOSIVE_BULLET"] = ::_id_2D9C;
}

_id_2D9A( var_0, var_1 )
{
    return var_0;
}

_id_2D9C( var_0, var_1 )
{
    var_2 = _func_005F( _func_0053( self._id_058F, self._id_0A2B, var_0 ) );
    var_0 = _func_0054( self._id_058F, self._id_0A2B, var_0 );
    return var_0 + var_2 * 4;
}

_id_2D9B( var_0, var_1 )
{
    return undefined;
}

_id_2F7F()
{
    var_0 = 0;
    var_1 = 0;
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = self;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];

        if ( var_6._id_01F4 == "water" )
            var_6._id_01F4 = "steam";

        if ( var_6._id_01F4 == "steam" )
        {
            var_6 _meth_8043();
            var_0 = 1;
            continue;
        }

        if ( var_6._id_01F4 == "fire" )
        {
            var_6 _meth_8043();
            var_1 = 1;
            continue;
        }

        if ( var_6._id_01F4 == "steam_small" )
        {
            var_6 _meth_8043();
            var_2 = 1;
            continue;
        }

        if ( var_6._id_01F4 == "oil_leak" )
        {
            var_6 _meth_8043();
            var_3 = 1;
            continue;
        }

        if ( var_6._id_01F4 == "oil_cap" )
        {
            var_6 _meth_8043();
            var_4 = 1;
            continue;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_0 )
    {
        level._id_0555._id_0514["steam"] = _func_007D( "fx/impacts/pipe_steam" );
        level._id_0555._id_056E["steam_hit"] = "mtl_steam_pipe_hit";
        level._id_0555._id_056E["steam_loop"] = "mtl_steam_pipe_hiss_loop";
        level._id_0555._id_056E["steam_end"] = "mtl_steam_pipe_hiss_loop_end";
        level._id_0555._id_1A8D["steam"] = 3;
        level._id_0555._id_0513["steam"] = 5;
        level._id_0555._id_0553["steam"] = 25;
    }

    if ( var_2 )
    {
        level._id_0555._id_0514["steam_small"] = _func_007D( "fx/impacts/pipe_steam_small" );
        level._id_0555._id_056E["steam_small_hit"] = "mtl_steam_pipe_hit";
        level._id_0555._id_056E["steam_small_loop"] = "mtl_steam_pipe_hiss_loop";
        level._id_0555._id_056E["steam_small_end"] = "mtl_steam_pipe_hiss_loop_end";
        level._id_0555._id_1A8D["steam_small"] = 3;
        level._id_0555._id_0513["steam_small"] = 5;
        level._id_0555._id_0553["steam_small"] = 25;
    }

    if ( var_1 )
    {
        level._id_0555._id_0514["fire"] = _func_007D( "fx/impacts/pipe_fire" );
        level._id_0555._id_056E["fire_hit"] = "mtl_gas_pipe_hit";
        level._id_0555._id_056E["fire_loop"] = "mtl_gas_pipe_flame_loop";
        level._id_0555._id_056E["fire_end"] = "mtl_gas_pipe_flame_end";
        level._id_0555._id_1A8D["fire"] = 3;
        level._id_0555._id_0513["fire"] = 5;
        level._id_0555._id_0553["fire"] = 25;
    }

    if ( var_3 )
    {
        level._id_0555._id_0514["oil_leak"] = _func_007D( "fx/impacts/pipe_oil_barrel_spill" );
        level._id_0555._id_056E["oil_leak_hit"] = "mtl_steam_pipe_hit";
        level._id_0555._id_056E["oil_leak_loop"] = "mtl_steam_pipe_hiss_loop";
        level._id_0555._id_056E["oil_leak_end"] = "mtl_steam_pipe_hiss_loop_end";
        level._id_0555._id_1A8D["oil_leak"] = 6;
        level._id_0555._id_0553["oil_leak"] = 6;
        level._id_0555._id_0513["oil_leak"] = 5;
    }

    if ( var_4 )
    {
        level._id_0555._id_0514["oil_cap"] = _func_007D( "fx/impacts/pipe_oil_barrel_squirt" );
        level._id_0555._id_056E["oil_cap_hit"] = "mtl_steam_pipe_hit";
        level._id_0555._id_056E["oil_cap_loop"] = "mtl_steam_pipe_hiss_loop";
        level._id_0555._id_056E["oil_cap_end"] = "mtl_steam_pipe_hiss_loop_end";
        level._id_0555._id_1A8D["oil_cap"] = 3;
        level._id_0555._id_0513["oil_cap"] = 5;
        level._id_0555._id_0553["oil_cap"] = 5;
    }
}
