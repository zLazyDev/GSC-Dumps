
_id_21FD()
{
    level thread _id_2F5A();
    level._id_22F3 = 0;

    if ( !_func_0012( level._id_3C82 ) || level._id_3C82 )
        level thread _id_2C54();
}

_id_2F5A()
{
    level endon( "game_ended" );
    wait 0.05;
    level._id_22F6 = _func_00E3();
    level._id_22F6._id_0E55 = [];
    level._id_22F6._id_0E56 = [];
    level._id_22F6._id_0E59 = [];
    var_0 = "temp";

    for ( var_1 = 0; var_0 != ""; var_1++ )
    {
        var_2 = 1;

        if ( level._id_1AD1 == "sd" )
            var_2 = _func_0045( _func_00BB( "mp/intelChallenges.csv", var_1, 4 ) ) == 1;

        var_0 = _func_00BB( "mp/intelChallenges.csv", var_1, 0 );

        if ( var_0 == "" )
            break;

        if ( var_2 )
            level._id_22F6._id_0E55[level._id_22F6._id_0E55.size] = var_0;
    }

    var_0 = "temp";

    for ( var_1 = 0; var_0 != ""; var_1++ )
    {
        var_2 = 1;

        if ( level._id_1AD1 == "sd" )
            var_2 = _func_0045( _func_00BB( "mp/intelChallenges.csv", var_1, 4 ) ) == 1;

        var_0 = _func_00BB( "mp/intelChallenges.csv", var_1, 2 );

        if ( var_0 == "" )
            break;

        if ( var_2 )
            level._id_22F6._id_0E56[level._id_22F6._id_0E56.size] = var_0;
    }

    var_0 = "temp";

    for ( var_1 = 0; var_0 != ""; var_1++ )
    {
        var_2 = 1;

        if ( level._id_1AD1 == "sd" )
            var_2 = _func_0045( _func_00BB( "mp/intelChallenges.csv", var_1, 4 ) ) == 1;

        var_0 = _func_00BB( "mp/intelChallenges.csv", var_1, 3 );

        if ( var_0 == "" )
            break;

        if ( var_2 )
            level._id_22F6._id_0E59[level._id_22F6._id_0E59.size] = var_0;
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 _meth_8132( "ui_intelActiveIndex", -1 );
        var_0 _meth_8132( "ui_intelTargetPlayer", -1 );
        var_0 thread _id_22F8();
    }
}

_id_22F8()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "intelFailed" );

    for (;;)
    {
        self waittill( "death", var_0 );

        if ( _func_0012( self._id_0ECD ) )
        {
            level thread _id_30A8();
            continue;
        }

        if ( !level._id_22F3 )
        {
            if ( level._id_3D7E && _func_0012( var_0._id_0278 ) && var_0._id_0278 == self._id_0278 )
                continue;

            level._id_22F3 = 1;
            _id_3A44();
            continue;
        }

        if ( _func_0012( self._id_1FE5 ) && self._id_1FE5 )
        {
            self._id_1FE5 = 0;
            _id_2C1C();
        }
    }
}

_id_22FB()
{
    self notify( "intel_failed" );
    thread _id_047F::_id_3AAA( "ch_intel_failed" );

    if ( _func_0012( self._id_3D6E ) )
        _func_00CE( self._id_3D6E );

    if ( _func_0012( self._id_2EF9 ) )
    {
        self._id_2EF9 _meth_8132( "ui_intelActiveIndex", -1 );
        self._id_2EF9 _meth_8132( "ui_intelTargetPlayer", -1 );
        self._id_2EF9 = undefined;
    }

    self _meth_8132( "ui_intelActiveIndex", -1 );
    self _meth_8132( "ui_intelTargetPlayer", -1 );

    if ( !level._id_22F3 )
    {
        level._id_22F3 = 1;
        _id_3A44();
    }

    if ( _func_0012( self._id_1FE5 ) && self._id_1FE5 )
    {
        self._id_1FE5 = 0;
        level _id_30A8();
    }
}

_id_3A44()
{
    var_0 = _func_0035( self._id_01A8 + ( 0, 0, 32 ), 42 );
    var_1 = _func_002D( "script_model", var_0 + ( 0, 0, 20 ) );
    var_1._id_002F = ( 0, 0, 0 );
    var_1 _meth_802C( "com_metal_briefcase_intel" );
    var_2 = _func_002D( "trigger_radius", var_0, 0, 96, 60 );
    var_3 = [];
    var_3["visuals"] = var_1;
    var_3["trigger"] = var_2;
    var_3["owner"] = "none";
    var_3["isActive"] = 1;
    var_3["firstTriggerPlayer"] = undefined;
    var_3["useRate"] = 1;
    var_3["useTime"] = 0.5;
    var_3["useProgress"] = 0;
    var_3["dropped_time"] = _func_0020();
    var_3["visuals"] _meth_817D( "mp_briefcase_spin" );
    level._id_22FA = var_3;

    if ( _id_0454::_id_3E3A() )
    {
        level._id_22FA["isActive"] = 0;
        level._id_22FA["visuals"] _meth_82E8();
        level thread _id_30A8();
        return;
    }

    level._id_22FA thread _id_22F9();
    thread _id_2306();
}

_id_2306()
{
    level notify( "intelTriggerWatcher" );
    level endon( "intelTriggerWatcher" );
    level endon( "game_ended" );
    level._id_22FA["visuals"] endon( "pickedUp" );
    var_0 = level._id_22FA["trigger"];

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !_func_00F1( var_1 ) )
            continue;

        if ( _func_0161( var_1 ) )
            continue;

        if ( !_func_00E5( var_1 ) || _func_0012( var_1._id_1887 ) && var_1._id_1887 )
        {
            wait 0.25;
            continue;
        }

        if ( level._id_22FA["isActive"] )
        {
            if ( _func_0012( var_1._id_1FE5 ) && var_1._id_1FE5 )
                continue;

            var_2 = var_0 _id_3031( var_1 );

            if ( var_2 )
                var_1 _id_2C52();
        }
    }
}

_id_2C1C()
{
    var_0 = _func_0035( self._id_01A8 + ( 0, 0, 32 ), 42 );
    level._id_22FA["visuals"]._id_01A8 = var_0 + ( 0, 0, 20 );
    level._id_22FA["trigger"]._id_01A8 = var_0;

    if ( level._id_22FA["visuals"] _id_0454::_id_3E3A() )
    {
        level thread _id_30A8();
        return;
    }

    self._id_1FE5 = 0;
    level._id_22FA["owner"] = "none";
    level._id_22FA["isActive"] = 1;
    level._id_22FA["dropped_time"] = _func_0020();
    level._id_22FA["visuals"] _meth_82E7();
    level._id_22FA["visuals"] _meth_817D( "mp_briefcase_spin" );
    thread _id_2306();
    level._id_22FA thread _id_22F9();
}

_id_22F9()
{
    level._id_22FA["visuals"] endon( "pickedUp" );

    for (;;)
    {
        if ( _func_0020() > self["dropped_time"] + 60000 )
            break;

        wait 1;
    }

    level._id_22FA["isActive"] = 0;
    level._id_22FA["visuals"] _meth_82E8();
    level thread _id_30A8();
}

_id_2C52()
{
    self._id_1FE5 = 1;
    level._id_22FA["isActive"] = 0;
    level._id_22FA["visuals"] _meth_82E8();
    level._id_22FA["owner"] = self;
    var_0 = 99;

    for (;;)
    {
        var_0 = _func_003D( 0, level._id_22F6._id_0E55.size - 1 );

        if ( var_0 == 1 )
        {
            if ( level._id_3D7E && level._id_26B4[_id_0454::_id_1D71( self._id_0278 )] == 1 )
            {
                wait 0.05;
                continue;
            }
        }
        else
            break;
    }

    _id_0482::_id_1E95( var_0 );
    thread _id_4411();
    level._id_22FA["visuals"] notify( "pickedUp" );
}

_id_4411()
{
    self endon( "death" );
    self waittill( "disconnect" );
    level thread _id_30A8();
}

_id_30A8()
{
    wait 1;
    var_0 = _func_003D( 0, level._id_2EEE.size );
    level._id_2EEE[var_0]._id_1FE5 = 1;
    level._id_22FA["owner"] = level._id_2EEE[var_0];
}

_id_0A23( var_0 )
{
    self endon( "disconnect" );
    _id_3204();
    self._id_1FE5 = 0;
    var_1 = level._id_22F6._id_0E55[var_0];
    var_2 = _func_0045( level._id_22F6._id_0E56[var_0] );

    if ( _func_0012( self._id_3D6E ) )
        _func_00CE( self._id_3D6E );

    if ( _func_0012( self._id_2EF9 ) )
    {
        self._id_2EF9 _meth_8132( "ui_intelActiveIndex", -1 );
        self._id_2EF9 _meth_8132( "ui_intelTargetPlayer", -1 );
        self._id_2EF9 = undefined;
    }

    self _meth_8132( "ui_intelActiveIndex", -1 );
    self _meth_8132( "ui_intelTargetPlayer", -1 );
    thread _id_04B6::_id_1E9F( "airdrop_assault", 0, 0, self );
    thread _id_047F::_id_3AAA( var_1, var_2 );
    thread _id_048D::_id_1EAD( "intel", var_2 );
    level thread _id_30A8();
    self notify( "intel_challenge_complete" );
}

_id_3204()
{
    var_0 = self _meth_813F();
    var_1 = var_0;

    for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];
        self _meth_80FB( var_2 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3031( var_0 )
{
    if ( !_func_0012( self ) )
        return 0;

    self._id_2334 = 1;
    var_0 thread _id_2D74();
    var_1 = _id_3032( var_0 );

    if ( !_func_0012( self ) )
        return 0;

    level._id_22FA["useProgress"] = 0;

    if ( _func_0012( var_0._id_2307 ) )
    {
        var_0._id_2308 _id_0480::_id_1382();
        var_0._id_2307 _id_0480::_id_1382();
    }

    return var_1;
}

_id_2D74()
{
    self endon( "disconnect" );
    self._id_2307 = _id_0480::_id_1126( 0, 25 );
    self._id_2308 = _id_0480::_id_1127( 0, 25 );
    var_0 = &"LUA_MENU_ACQUIRING_INTEL";
    self._id_2308 _meth_82AB( var_0 );
    var_1 = level._id_22FA["useRate"];
    var_2 = level._id_22FA["useTime"];
    var_3 = -1;

    while ( _id_0454::_id_2430( self ) && !level._id_1ABD )
    {
        if ( var_3 != var_1 )
        {
            if ( level._id_22FA["useProgress"] > var_2 )
                level._id_22FA["useProgress"] = var_2;

            self._id_2307 _id_0480::_id_40B8( var_2, 1 / var_2 );

            if ( !var_1 )
            {
                self._id_2307 _id_0480::_id_20D5();
                self._id_2308 _id_0480::_id_20D5();
            }
            else
            {
                self._id_2307 _id_0480::_id_38D8();
                self._id_2308 _id_0480::_id_38D8();
            }
        }

        var_3 = var_1;
        wait 0.05;
    }

    if ( _func_0012( self._id_414E ) )
    {
        self._id_2307 _id_0480::_id_1382();
        self._id_2308 _id_0480::_id_1382();
    }
}

_id_3032( var_0 )
{
    var_1 = level._id_22FA["useRate"];
    var_2 = level._id_22FA["useTime"];

    while ( !level._id_1ABD && _func_0012( self ) && _id_0454::_id_2430( var_0 ) )
    {
        level._id_22FA["useProgress"] += 0.05;

        if ( level._id_22FA["useProgress"] >= var_2 )
            return _id_0454::_id_2430( var_0 );

        wait 0.05;
    }

    return 0;
}
