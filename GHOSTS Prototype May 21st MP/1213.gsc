
_id_21FD()
{
    if ( !_func_0012( level._id_2F5F ) )
    {
        level._id_2F5F = [];
        level._id_1ADE = [];
    }
}

_id_37AC( var_0 )
{
    var_1 = level._id_2F5F[var_0];
    self _meth_810F( "flash" );
    _id_0454::_id_0532( var_1._id_4486, 0 );
    self _meth_80FA( var_1._id_4486 );

    if ( !_func_0012( self._id_1340 ) )
        self._id_1340 = [];

    thread _id_2971( var_0 );
}

_id_4085( var_0 )
{
    self notify( "end_monitorUse_" + var_0 );
}

_id_1326( var_0, var_1 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_2 = level._id_2EEE;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3 ) && _func_0012( var_3._id_21FA ) )
            var_3._id_21FA[var_1] = undefined;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    _id_313B( var_0, var_1, undefined );
    var_0 notify( "death" );
    var_0 _meth_802B();
}

_id_313B( var_0, var_1, var_2 )
{
    if ( _func_0012( var_2 ) && var_2 )
        self._id_1340[var_1] = var_0;
    else
    {
        self._id_1340[var_1] = undefined;
        var_2 = undefined;
    }

    var_3 = level._id_1ADE[var_1];

    if ( !_func_0012( var_3 ) )
    {
        level._id_1ADE[var_1] = [];
        var_3 = level._id_1ADE[var_1];
    }

    var_4 = _id_1CE6( var_0 );
    var_3[var_4] = var_2;
}

_id_2971( var_0 )
{
    self notify( "end_monitorUse_" + var_0 );
    self endon( "end_monitorUse_" + var_0 );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_1 = level._id_2F5F[var_0];

    for (;;)
    {
        self waittill( "grenade_fire", var_2, var_3 );

        if ( var_3 == var_1._id_4486 || var_3 == var_0 )
        {
            if ( !_func_00E5( self ) )
            {
                var_2 _meth_802B();
                return;
            }

            if ( _id_0EA9( var_2, var_1._id_2DB2 ) )
            {
                var_4 = self._id_1340[var_0];

                if ( _func_0012( var_4 ) )
                    _id_1326( var_4, var_0 );

                var_5 = _id_3A6C( var_0, var_2._id_01A8 );
                var_6 = var_2 _meth_83B2();

                if ( _func_0012( var_6 ) )
                    var_5 _meth_800F( var_6 );

                if ( _func_0012( var_2 ) )
                    var_2 _meth_802B();

                continue;
            }

            self _meth_812D( var_1._id_4486, self _meth_812F( "trophy_mp" ) + 1 );
        }
    }
}

_id_0EA9( var_0, var_1 )
{
    var_0 _meth_82E8();
    var_0 waittill( "missile_stuck" );

    if ( var_1 * var_1 < _func_0057( var_0._id_01A8, self._id_01A8 ) )
    {
        var_2 = _func_0030( self._id_01A8, self._id_01A8 - ( 0, 0, var_1 ), 0, self );

        if ( var_2["fraction"] == 1 )
        {
            var_0 _meth_802B();
            return 0;
        }

        var_0._id_01A8 = var_2["position"];
    }

    var_0 _meth_82E7();
    return 1;
}

_id_3A6C( var_0, var_1 )
{
    var_2 = level._id_2F5F[var_0];
    var_3 = _func_002D( "script_model", var_1 );
    var_3._id_010C = var_2._id_010C;
    var_3._id_0278 = self._id_0278;
    var_3._id_01AB = self;
    var_3 _meth_8177( 1 );
    var_3 _meth_802C( var_2._id_2DB0 );

    if ( level._id_3D7E )
        var_3 _id_0440::_id_3749( self._id_0278, ( 0, 0, var_2._id_1FFC ) );
    else
        var_3 _id_0440::_id_370C( self, ( 0, 0, var_2._id_1FFC ) );

    var_3 thread _id_442C( self, var_0 );
    var_3 thread _id_4403( self, var_0 );
    var_3 thread _id_4454( self, var_0 );
    var_3 thread _id_0454::_id_2B56( self );

    if ( _func_0012( var_2._id_2C16 ) )
        var_3 [[ var_2._id_2C16 ]]( self, var_0 );

    var_3 thread _id_0497::_id_10E8( var_2._id_0B69, "tag_origin", self );
    _id_313B( var_3, var_0, 1 );
    self._id_0E69 = undefined;
    wait 0.05;
}

_id_442C( var_0, var_1 )
{
    self endon( "death" );
    level endon( "game_ended" );

    if ( _id_0454::_id_0BF7() )
        var_0 waittill( "killstreak_disowned" );
    else
        var_0 _id_0362::_id_4373( "killstreak_disowned", "death" );

    level thread _id_1326( self, var_1 );
}

_id_4403( var_0, var_1 )
{
    self endon( "death" );
    var_2 = level._id_2F5F[var_1];
    self._id_010C = 999999;
    self._id_0163 = var_2._id_010C;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_4 ) )
            continue;

        if ( _func_0012( var_12 ) )
        {
            switch ( var_12 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        if ( !_func_0012( self ) )
            return;

        self._id_43D8 = 1;

        if ( var_7 == "MOD_MELEE" )
            self._id_008D += self._id_0163;
        else if ( _func_0012( var_12 ) && var_12 == "emp_grenade_mp" )
            self._id_008D += self._id_0163;

        if ( _func_0012( var_11 ) && var_11 & level._id_2170 )
            self._id_43DA = 1;

        self._id_008D += var_3;

        if ( _func_00F1( var_4 ) )
            var_4 _id_0471::_id_40C6( var_2._id_1211 );

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_0012( var_0 ) && var_4 != var_0 )
                var_4 notify( "destroyed_explosive" );

            if ( _func_0012( var_2._id_2C17 ) )
                var_0 [[ var_2._id_2C17 ]]( self, var_1 );

            var_4 thread _id_1326( self, var_1 );
        }
    }
}

_id_4454( var_0, var_1 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_2 = level._id_2F5F[var_1];
    self _meth_803D( "HINT_NOICON" );
    self _meth_803E( var_2._id_4165 );
    _id_0454::_id_3729( var_0 );

    for (;;)
    {
        self waittill( "trigger", var_3 );
        var_3 _meth_812A( var_2._id_4176 );

        if ( var_3 _meth_806D( var_2._id_4486 ) == 0 && !var_3 _id_0454::_id_23F6() )
            var_3 _id_37AC( var_1 );

        var_3 thread _id_1326( self, var_1 );
    }
}

_id_1ADD()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    level endon( "game_ended" );
    var_0 = _func_003C( 0.5 );
    wait( var_0 );
    self._id_21FA = [];

    for (;;)
    {
        wait 0.05;
        var_1 = level._id_2F5F;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            _id_0E94( var_2._id_1ADF );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }
}

_id_0E94( var_0 )
{
    var_1 = level._id_2F5F[var_0];
    var_2 = var_1._id_08B1 * var_1._id_08B1;
    var_3 = level._id_1ADE[var_0];

    if ( _func_0012( var_3 ) )
    {
        var_4 = undefined;
        var_5 = var_3;

        for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
        {
            var_6 = var_5[var_8];

            if ( _func_0012( var_6 ) && _id_0454::_id_2430( var_6 ) )
            {
                if ( level._id_3D7E && _id_27AB( var_6._id_0278, self._id_0278, var_1._id_3D74 ) || !level._id_3D7E && _id_27AA( var_6._id_01AB, self, var_1._id_3D74 ) )
                {
                    var_7 = _func_0057( var_6._id_01A8, self._id_01A8 );

                    if ( var_7 < var_2 )
                    {
                        var_4 = var_6;
                        break;
                    }
                }
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( _func_0012( var_4 ) && !_func_0012( self._id_21FA[var_0] ) )
            self [[ var_1._id_2C24 ]]();
        else if ( !_func_0012( var_4 ) && _func_0012( self._id_21FA[var_0] ) )
            self [[ var_1._id_2C32 ]]();

        self._id_21FA[var_0] = var_4;
    }
}

_id_27AB( var_0, var_1, var_2 )
{
    return var_2 == "all" || var_2 == "friendly" && var_0 == var_1 || var_2 == "enemy" && var_0 != var_1;
}

_id_27AA( var_0, var_1, var_2 )
{
    return var_2 == "all" || var_2 == "friendly" && var_0 == var_1 || var_2 == "enemy" && var_0 != var_1;
}

_id_1CE6( var_0 )
{
    return var_0._id_01AB._id_1F28 + var_0._id_004E;
}
