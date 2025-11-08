
_id_2249()
{
    level._id_0505._id_2C9F = [];
    _id_06A3( "string", "fxid", "FX id", "nil", "fx" );
    _id_06A3( "float", "delay", "Repeat rate/start delay", 0.5, "fx" );
    _id_06A3( "float", "fire_range", "Fire damage range", 0, "fx" );
    _id_06A3( "string", "flag", "Flag", "nil", "exploder" );
    _id_06A3( "string", "firefx", "2nd FX id", "nil", "exploder" );
    _id_06A3( "float", "firefxdelay", "2nd FX id repeat rate", 0.5, "exploder" );
    _id_06A3( "float", "firefxtimeout", "2nd FX timeout", 5, "exploder" );
    _id_06A3( "string", "firefxsound", "2nd FX soundalias", "nil", "exploder" );
    _id_06A3( "float", "damage", "Radius damage", 150, "exploder" );
    _id_06A3( "float", "damage_radius", "Radius of radius damage", 250, "exploder" );
    _id_06A3( "float", "delay_min", "Minimimum time between repeats", 1, "soundfx_interval" );
    _id_06A3( "float", "delay_max", "Maximum time between repeats", 2, "soundfx_interval" );
    _id_06A3( "int", "repeat", "Number of times to repeat", 5, "exploder" );
    _id_06A3( "string", "exploder", "Exploder", "1", "exploder" );
    _id_06A3( "string", "earthquake", "Earthquake", "nil", "exploder" );
    _id_06A3( "string", "ender", "Level notify for ending 2nd FX", "nil", "exploder" );
    _id_06A3( "string", "soundalias", "Soundalias", "nil", "all" );
    _id_06A3( "string", "loopsound", "Loopsound", "nil", "exploder" );
    _id_06A3( "int", "reactive_radius", "Reactive Radius", 100, "reactive_fx", ::_id_22DF );

    if ( !level._id_29F8 )
    {
        _id_06A3( "string", "rumble", "Rumble", "nil", "exploder" );
        _id_06A3( "int", "stoppable", "Can be stopped from script", "1", "all" );
    }

    level._id_1657 = 0;
    level._id_1658 = 10;
    level._id_110E = [];
    level._id_110E["all"] = [];
    level._id_110E["all"]["exploder"] = 1;
    level._id_110E["all"]["oneshotfx"] = 1;
    level._id_110E["all"]["loopfx"] = 1;
    level._id_110E["all"]["soundfx"] = 1;
    level._id_110E["all"]["soundfx_interval"] = 1;
    level._id_110E["all"]["reactive_fx"] = 1;
    level._id_110E["fx"] = [];
    level._id_110E["fx"]["exploder"] = 1;
    level._id_110E["fx"]["oneshotfx"] = 1;
    level._id_110E["fx"]["loopfx"] = 1;
    level._id_110E["exploder"] = [];
    level._id_110E["exploder"]["exploder"] = 1;
    level._id_110E["loopfx"] = [];
    level._id_110E["loopfx"]["loopfx"] = 1;
    level._id_110E["oneshotfx"] = [];
    level._id_110E["oneshotfx"]["oneshotfx"] = 1;
    level._id_110E["soundfx"] = [];
    level._id_110E["soundfx"]["soundalias"] = 1;
    level._id_110E["soundfx_interval"] = [];
    level._id_110E["soundfx_interval"]["soundfx_interval"] = 1;
    level._id_110E["reactive_fx"] = [];
    level._id_110E["reactive_fx"]["reactive_fx"] = 1;
    var_0 = [];
    var_0["creation"] = ::_id_2876;
    var_0["create_oneshot"] = ::_id_2875;
    var_0["create_loopfx"] = ::_id_2875;
    var_0["change_fxid"] = ::_id_2875;
    var_0["none"] = ::_id_2879;
    var_0["add_options"] = ::_id_2873;
    var_0["select_by_name"] = ::_id_287A;
    level._id_0505._id_287F = var_0;
}

_id_2872( var_0 )
{
    return level._id_10B6 == var_0;
}

_id_36EA( var_0 )
{
    level._id_10B6 = var_0;
}

_id_10B6()
{
    if ( _id_0359::_id_0D3B( "escape", "x" ) )
    {
        _id_051F();
        return;
    }

    if ( _func_0012( level._id_0505._id_287F[level._id_10B6] ) )
        [[ level._id_0505._id_287F[level._id_10B6] ]]();
}

_id_2876()
{
    if ( _id_0359::_id_0D3B( "1" ) )
    {
        _id_36EA( "create_oneshot" );
        _id_1592();
        return;
    }
    else if ( _id_0359::_id_0D3B( "2" ) )
    {
        _id_36EA( "create_loopfx" );
        _id_1592();
        return;
    }
    else if ( _id_0359::_id_0D3B( "3" ) )
    {
        _id_36EA( "create_loopsound" );
        var_0 = _id_0359::_id_111D();
        _id_18E7( var_0 );
        return;
    }
    else if ( _id_0359::_id_0D3B( "4" ) )
    {
        _id_36EA( "create_exploder" );
        var_0 = _id_0359::_id_1121();
        _id_18E7( var_0 );
        return;
    }
    else if ( _id_0359::_id_0D3B( "5" ) )
    {
        _id_36EA( "create_interval_sound" );
        var_0 = _id_0359::_id_1115();
        _id_18E7( var_0 );
        return;
    }
    else if ( _id_0359::_id_0D3B( "6" ) )
    {
        var_0 = _id_0359::_id_1128();
        _id_18E7( var_0 );
        return;
    }
}

_id_2875()
{
    if ( _id_2A77() )
    {
        _id_21D8();
        _id_1592();
    }
    else if ( _id_2FAA() )
    {
        _id_12AF();
        _id_1592();
    }

    _id_2877();
}

_id_2879()
{
    if ( _id_0359::_id_0D3B( "m" ) )
        _id_21D8();

    _id_2874();

    if ( _id_176A() )
    {
        var_0 = _id_1B88();

        if ( !_func_0012( level._id_2561 ) || var_0 != level._id_2561 )
        {
            _id_1475( var_0 );
            level._id_2561 = var_0;
        }

        if ( _id_0359::_id_0D3B( "a" ) )
        {
            _id_0359::_id_0F2B();
            _id_36EA( "add_options" );
            return;
        }
    }
    else
        level._id_2561 = undefined;
}

_id_2873()
{
    if ( !_id_176A() )
    {
        _id_0359::_id_0F21();
        _id_36EA( "none" );
        return;
    }

    _id_1474( _id_1B88() );

    if ( _id_2A77() )
        _id_21D8();
}

_id_287A()
{
    if ( _id_2A77() )
    {
        _id_21D8();
        _id_1592( "Select by name" );
    }
    else if ( _id_2FAA() )
    {
        _id_12AF();
        _id_1592( "Select by name" );
    }

    _id_3560();
}

_id_2A77()
{
    return _id_0359::_id_0D3B( "rightarrow" );
}

_id_2FAA()
{
    return _id_0359::_id_0D3B( "leftarrow" );
}

_id_051F()
{
    _id_0359::_id_0F21();
    _id_0359::_id_0F1D();
    _id_0359::_id_40A4();
    _id_36EA( "none" );
}

_id_2877()
{
    var_0 = 0;
    var_1 = undefined;
    var_2 = _id_0359::_id_1A5A();

    for ( var_3 = level._id_1657; var_3 < var_2.size; var_3++ )
    {
        var_0 += 1;
        var_4 = var_0;

        if ( var_4 == 10 )
            var_4 = 0;

        if ( _id_0359::_id_0D3B( var_4 + "" ) )
        {
            var_1 = var_2[var_3];
            break;
        }

        if ( var_0 > level._id_1658 )
            break;
    }

    if ( !_func_0012( var_1 ) )
        return;

    if ( _id_2872( "change_fxid" ) )
    {
        _id_08B7( _id_1BBA( "fxid" ), var_1 );
        level._id_1657 = 0;
        _id_0359::_id_0F21();
        _id_36EA( "none" );
        return;
    }

    var_5 = undefined;

    if ( _id_2872( "create_loopfx" ) )
        var_5 = _id_0362::_id_111C( var_1 );

    if ( _id_2872( "create_oneshot" ) )
        var_5 = _id_0362::_id_1122( var_1 );

    _id_18E7( var_5 );
}

_id_18E7( var_0 )
{
    var_0._id_41B2["angles"] = _func_0060( var_0._id_41B2["origin"] + ( 0, 0, 100 ) - var_0._id_41B2["origin"] );
    var_0 _id_0359::_id_2F6A();
    _id_0359::_id_0F1D();
    _id_0359::_id_3565();
    _id_0359::_id_29A6();
    _id_0359::_id_40A4();
    _id_36EA( "none" );
}

_id_176A()
{
    return level._id_0505._id_356D.size > 0;
}

_id_2874()
{
    if ( !level._id_0505._id_356D.size )
        return;

    var_0 = 0;
    var_1 = 0;
    var_2 = _id_1B88();

    for ( var_3 = 0; var_3 < level._id_0505._id_2C9F.size; var_3++ )
    {
        var_4 = level._id_0505._id_2C9F[var_3];

        if ( !_func_0012( var_2._id_41B2[var_4["name"]] ) )
            continue;

        var_0++;

        if ( var_0 < level._id_1657 )
            continue;

        var_1++;
        var_5 = var_1;

        if ( var_5 == 10 )
            var_5 = 0;

        if ( _id_0359::_id_0D3B( var_5 + "" ) )
        {
            _id_2F99( var_4, var_1 );
            break;
        }

        if ( var_1 > level._id_1658 )
        {
            var_6 = 1;
            break;
        }
    }
}

_id_2F99( var_0, var_1 )
{
    if ( var_0["name"] == "fxid" )
    {
        _id_36EA( "change_fxid" );
        _id_1592();
        return;
    }

    level._id_1104 = 1;
    level._id_0505._id_2145[var_1 + 3][0]._id_0067 = ( 1, 1, 0 );

    if ( _func_0012( var_0["input_func"] ) )
        thread [[ var_0["input_func"] ]]( var_1 + 3 );
    else
        _id_0359::_id_10FE( "To change " + var_0["description"] + " on selected entities, type /fx newvalue" );

    _id_3645( var_0["name"] );
    _func_0017( "fx", "nil" );
}

_id_2878()
{
    if ( _func_001C( "fx" ) == "nil" )
        return;

    var_0 = _id_1BF0();
    var_1 = undefined;

    if ( var_0["type"] == "string" )
        var_1 = _func_001C( "fx" );

    if ( var_0["type"] == "int" )
        var_1 = _func_001D( "fx" );

    if ( var_0["type"] == "float" )
        var_1 = _func_001E( "fx" );

    _id_08B7( var_0, var_1 );
}

_id_08B7( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < level._id_0505._id_356D.size; var_2++ )
    {
        var_3 = level._id_0505._id_356D[var_2];

        if ( _id_279F( var_0["mask"], var_3._id_41B2["type"] ) )
            var_3._id_41B2[var_0["name"]] = var_1;
    }

    level._id_2561 = undefined;
    _id_0359::_id_40A4();
    _id_0359::_id_0F2B();
}

_id_3645( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_0505._id_2C9F.size; var_1++ )
    {
        if ( level._id_0505._id_2C9F[var_1]["name"] != var_0 )
            continue;

        level._id_0505._id_356E = var_1;
        return;
    }
}

_id_1BF0()
{
    return level._id_0505._id_2C9F[level._id_0505._id_356E];
}

_id_279F( var_0, var_1 )
{
    return _func_0012( level._id_110E[var_0][var_1] );
}

_id_06A3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = [];
    var_6["type"] = var_0;
    var_6["name"] = var_1;
    var_6["description"] = var_2;
    var_6["default"] = var_3;
    var_6["mask"] = var_4;

    if ( _func_0012( var_5 ) )
        var_6["input_func"] = var_5;

    level._id_0505._id_2C9F[level._id_0505._id_2C9F.size] = var_6;
}

_id_1BBA( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_0505._id_2C9F.size; var_1++ )
    {
        if ( level._id_0505._id_2C9F[var_1]["name"] == var_0 )
            return level._id_0505._id_2C9F[var_1];
    }
}

_id_22DF( var_0 )
{
    for (;;)
    {
        wait 0.05;

        if ( level._id_01C2 _meth_80C0( "escape" ) || level._id_01C2 _meth_80C0( "x" ) )
            break;

        var_1 = 0;

        if ( level._id_01C2 _meth_80C0( "-" ) )
            var_1 = -10;
        else if ( level._id_01C2 _meth_80C0( "=" ) )
            var_1 = 10;

        if ( var_1 != 0 )
        {
            var_2 = level._id_0505._id_356D;

            for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
            {
                var_3 = var_2[var_4];

                if ( _func_0012( var_3._id_41B2["reactive_radius"] ) )
                {
                    var_3._id_41B2["reactive_radius"] += var_1;
                    var_3._id_41B2["reactive_radius"] = _func_0050( var_3._id_41B2["reactive_radius"], 10, 1000 );
                }
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    level._id_2561 = undefined;
    _id_0359::_id_40A4();
    _id_0359::_id_0F2B();
}

_id_1474( var_0 )
{
    _id_0359::_id_0F21();
    _id_0359::_id_3617( "Name: " + var_0._id_41B2["fxid"] );
    _id_0359::_id_3617( "Type: " + var_0._id_41B2["type"] );
    _id_0359::_id_3617( "Origin: " + var_0._id_41B2["origin"] );
    _id_0359::_id_3617( "Angles: " + var_0._id_41B2["angles"] );
    var_1 = 0;
    var_2 = 0;
    var_3 = 0;

    if ( level._id_1657 >= level._id_0505._id_2C9F.size )
        level._id_1657 = 0;

    for ( var_4 = 0; var_4 < level._id_0505._id_2C9F.size; var_4++ )
    {
        var_5 = level._id_0505._id_2C9F[var_4];

        if ( _func_0012( var_0._id_41B2[var_5["name"]] ) )
            continue;

        if ( !_id_279F( var_5["mask"], var_0._id_41B2["type"] ) )
            continue;

        var_1++;

        if ( var_1 < level._id_1657 )
            continue;

        if ( var_2 >= level._id_1658 )
            continue;

        var_2++;
        var_6 = var_2;

        if ( var_6 == 10 )
            var_6 = 0;

        if ( _id_0359::_id_0D3B( var_6 + "" ) )
        {
            _id_0648( var_5 );
            _id_287E();
            level._id_2561 = undefined;
            return;
        }

        _id_0359::_id_3617( var_6 + ". " + var_5["description"] );
    }

    if ( var_1 > level._id_1658 )
        _id_0359::_id_3617( "(->) More >" );

    _id_0359::_id_3617( "(x) Exit >" );
}

_id_0648( var_0 )
{
    var_1 = undefined;

    for ( var_2 = 0; var_2 < level._id_0505._id_356D.size; var_2++ )
    {
        var_3 = level._id_0505._id_356D[var_2];

        if ( _id_279F( var_0["mask"], var_3._id_41B2["type"] ) )
            var_3._id_41B2[var_0["name"]] = var_0["default"];
    }
}

_id_287E()
{
    level._id_1657 = 0;
    _id_0359::_id_0F21();
    _id_36EA( "none" );
}

_id_1475( var_0 )
{
    if ( !_id_2872( "none" ) )
        return;

    _id_0359::_id_0F21();
    _id_0359::_id_3617( "Name: " + var_0._id_41B2["fxid"] );
    _id_0359::_id_3617( "Type: " + var_0._id_41B2["type"] );
    _id_0359::_id_3617( "Origin: " + var_0._id_41B2["origin"] );
    _id_0359::_id_3617( "Angles: " + var_0._id_41B2["angles"] );

    if ( _id_176A() )
    {
        var_1 = 0;
        var_2 = 0;
        var_3 = 0;

        for ( var_4 = 0; var_4 < level._id_0505._id_2C9F.size; var_4++ )
        {
            var_5 = level._id_0505._id_2C9F[var_4];

            if ( !_func_0012( var_0._id_41B2[var_5["name"]] ) )
                continue;

            var_1++;

            if ( var_1 < level._id_1657 )
                continue;

            var_2++;
            _id_0359::_id_3617( var_2 + ". " + var_5["description"] + ": " + var_0._id_41B2[var_5["name"]] );

            if ( var_2 > level._id_1658 )
            {
                var_3 = 1;
                break;
            }
        }

        if ( var_1 > level._id_1658 )
            _id_0359::_id_3617( "(->) More >" );

        _id_0359::_id_3617( "(a) Add >" );
        _id_0359::_id_3617( "(x) Exit >" );
    }
    else
    {
        var_1 = 0;
        var_3 = 0;

        for ( var_4 = 0; var_4 < level._id_0505._id_2C9F.size; var_4++ )
        {
            var_5 = level._id_0505._id_2C9F[var_4];

            if ( !_func_0012( var_0._id_41B2[var_5["name"]] ) )
                continue;

            var_1++;
            _id_0359::_id_3617( var_5["description"] + ": " + var_0._id_41B2[var_5["name"]] );

            if ( var_1 > level._id_0505._id_2142 )
                break;
        }
    }
}

_id_1592( var_0 )
{
    _id_0359::_id_0F21();
    var_1 = 0;
    var_2 = 0;
    var_3 = _id_0359::_id_1A5A();

    if ( !_func_0012( var_0 ) )
        var_0 = "Pick an effect";

    _id_0359::_id_3617( var_0 + " [" + level._id_1657 + " - " + var_3.size + "]:" );

    for ( var_4 = level._id_1657; var_4 < var_3.size; var_4++ )
    {
        var_1 += 1;
        _id_0359::_id_3617( var_1 + ". " + var_3[var_4] );

        if ( var_1 >= level._id_1658 )
        {
            var_2 = 1;
            break;
        }
    }

    if ( var_3.size > level._id_1658 )
    {
        _id_0359::_id_3617( "(->) More >" );
        _id_0359::_id_3617( "(<-) Previous >" );
    }
}

_id_21D8()
{
    var_0 = _id_0359::_id_1A5A();

    if ( level._id_1657 >= var_0.size - level._id_1658 )
        level._id_1657 = 0;
    else
        level._id_1657 += level._id_1658;
}

_id_12AF()
{
    level._id_1657 -= level._id_1658;

    if ( level._id_1657 < 0 )
    {
        var_0 = _id_0359::_id_1A5A();
        level._id_1657 = var_0.size - level._id_1658;
    }
}

_id_3560()
{
    var_0 = 0;
    var_1 = undefined;
    var_2 = _id_0359::_id_1A5A();

    for ( var_3 = level._id_1657; var_3 < var_2.size; var_3++ )
    {
        var_0 += 1;
        var_4 = var_0;

        if ( var_4 == 10 )
            var_4 = 0;

        if ( _id_0359::_id_0D3B( var_4 + "" ) )
        {
            var_1 = var_2[var_3];
            break;
        }

        if ( var_0 > level._id_1658 )
            break;
    }

    if ( !_func_0012( var_1 ) )
        return;

    var_5 = [];
    var_6 = level._id_110B;

    for ( var_3 = _func_00B7( var_6 ); _func_0012( var_3 ); var_3 = _func_00B8( var_6, var_3 ) )
    {
        var_7 = var_6[var_3];

        if ( _func_006C( var_7._id_41B2["fxid"], var_1 ) )
            var_5[var_5.size] = var_3;
    }

    __asm_var_clear( 1 )
    _id_0359::_id_135B();
    _id_0359::_id_3564( var_5 );
    level._id_0505._id_3560 = 1;
}

_id_1B88()
{
    return level._id_0505._id_356D[level._id_0505._id_356D.size - 1];
}
