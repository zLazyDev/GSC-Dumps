
_id_21FD()
{
    level._id_2900 = 14000;
    level._id_28FE = 7000;
    level._id_28FF = 1500;
    level._id_32A2 = [];
    level._id_252A["predator_missile"] = ::_id_3F7D;
    level._id_3168["explode"] = _func_007D( "fx/explosions/aerial_explosion" );
}

_id_3F7D( var_0, var_1 )
{
    _id_0454::_id_37A8( "remotemissile" );
    var_2 = _id_04B6::_id_22C7();

    if ( var_2 != "success" )
    {
        if ( var_2 != "disconnect" )
            _id_0454::_id_0F50();

        return 0;
    }

    self _meth_8132( "ui_predator_missile", 1 );
    level thread _id_0522( var_0, self );
    return 1;
}

_id_1C61( var_0 )
{
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];
        var_3._id_41B9 = [];
        var_3._id_3A78 = 0;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_5 = level._id_2EEE;

    for ( var_12 = _func_00B7( var_5 ); _func_0012( var_12 ); var_12 = _func_00B8( var_5, var_12 ) )
    {
        var_6 = var_5[var_12];

        if ( !_id_0454::_id_2430( var_6 ) )
            continue;

        if ( var_6._id_0278 == self._id_0278 )
            continue;

        if ( var_6._id_0278 == "spectator" )
            continue;

        var_7 = 999999999;
        var_8 = undefined;
        var_9 = var_0;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_3 = var_9[var_11];
            var_3._id_41B9[var_3._id_41B9.size] = var_6;
            var_10 = _func_0056( var_3._id_3D69._id_01A8, var_6._id_01A8 );

            if ( var_10 <= var_7 )
            {
                var_7 = var_10;
                var_8 = var_3;
            }
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )
        var_8._id_3A78 += 2;
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
    var_13 = var_0[0];
    var_14 = var_0;

    for ( var_17 = _func_00B7( var_14 ); _func_0012( var_17 ); var_17 = _func_00B8( var_14, var_17 ) )
    {
        var_3 = var_14[var_17];
        var_15 = var_3._id_41B9;

        for ( var_16 = _func_00B7( var_15 ); _func_0012( var_16 ); var_16 = _func_00B8( var_15, var_16 ) )
        {
            var_6 = var_15[var_16];
            var_3._id_3A78 += 1;

            if ( _func_0031( var_6._id_01A8 + ( 0, 0, 32 ), var_3._id_01A8, 0, var_6 ) )
                var_3._id_3A78 += 3;

            if ( var_3._id_3A78 > var_13._id_3A78 )
            {
                var_13 = var_3;
                continue;
            }

            if ( var_3._id_3A78 == var_13._id_3A78 )
            {
                if ( _id_0362::_id_0F7C() )
                    var_13 = var_3;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 1 )
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
    return var_13;
}

_id_0522( var_0, var_1 )
{
    var_2 = _func_00E0( "remoteMissileSpawn", "targetname" );
    var_3 = var_2;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( _func_0012( var_4._id_0275 ) )
            var_4._id_3D69 = _func_00DF( var_4._id_0275, "targetname" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( var_2.size > 0 )
        var_6 = var_1 _id_1C61( var_2 );
    else
        var_6 = undefined;

    if ( _func_0012( var_6 ) )
    {
        var_7 = var_6._id_01A8;
        var_8 = var_6._id_3D69._id_01A8;
        var_9 = _func_005F( var_7 - var_8 );
        var_7 = var_9 * 14000 + var_8;
        var_10 = _func_00C1( "remotemissile_projectile_mp", var_7, var_8, var_1 );
    }
    else
    {
        var_11 = ( 0, 0, level._id_2900 );
        var_12 = level._id_28FE;
        var_13 = level._id_28FF;
        var_14 = _func_0066( var_1._id_002F );
        var_7 = var_1._id_01A8 + var_11 + var_14 * var_12 * -1;
        var_8 = var_1._id_01A8 + var_14 * var_13;
        var_10 = _func_00C1( "remotemissile_projectile_mp", var_7, var_8, var_1 );
    }

    if ( !_func_0012( var_10 ) )
    {
        var_1 _id_0454::_id_0F50();
        return;
    }

    var_10._id_0278 = var_1._id_0278;
    var_10 thread _id_1F86();
    var_10._id_266D = var_0;
    var_10._id_029D = "remote";
    level._id_316A = 1;
    _id_28FB( var_1, var_10 );
}

_id_1F86()
{
    self endon( "death" );
    self endon( "deleted" );
    self _meth_8177( 1 );

    for (;;)
        self waittill( "damage" );
}

_id_28FB( var_0, var_1 )
{
    var_0 endon( "joined_team" );
    var_0 endon( "joined_spectators" );
    var_1 thread _id_32A0();
    var_0 thread _id_2E0C( var_1 );
    var_0 thread _id_2E0D( var_1 );
    var_0 _meth_8149( "black_bw", 0 );
    var_0 endon( "disconnect" );

    if ( _func_0012( var_1 ) )
    {
        var_0 _meth_8149( game["thermal_vision"], 1.0 );
        var_0 _meth_8031();
        var_0 thread _id_12F9();
        var_0 _meth_808E( var_1, "tag_origin" );
        var_0 _meth_8090( var_1 );

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 0 );

        var_1 waittill( "death" );
        var_0 _meth_8033();

        if ( _func_0012( var_1 ) )
            var_0 _id_044A::_id_26FD( "predator_missile", var_1._id_01A8 );

        var_0 _meth_8091();
        var_0 _id_0454::_id_1A08( 1 );

        if ( !level._id_1ABD || _func_0012( var_0._id_18B0 ) )
            var_0 _meth_8132( "ui_predator_missile_static", 1 );

        wait 0.5;
        var_0 _meth_8035();
        var_0 _meth_808F();

        if ( _func_001D( "camera_thirdPerson" ) )
            var_0 _id_0454::_id_3750( 1 );
    }

    var_0 _meth_8132( "ui_predator_missile", 0 );
    var_0 _meth_8132( "ui_predator_missile_static", 0 );
    var_0 _id_0454::_id_0F50();
}

_id_12F9()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait 0.15;
    self _meth_8034();
}

_id_2E0D( var_0 )
{
    var_0 endon( "death" );
    self endon( "disconnect" );
    _id_0362::_id_435E( "joined_team", "joined_spectators" );

    if ( self._id_0278 != "spectator" )
    {
        self _meth_8035();
        self _meth_8091();
        self _meth_808F();

        if ( _func_001D( "camera_thirdPerson" ) )
            _id_0454::_id_3750( 1 );
    }

    _id_0454::_id_0F50();
    level._id_316A = undefined;
}

_id_32A0()
{
    var_0 = self _meth_807B();
    level._id_32A2[var_0] = self;
    self waittill( "death" );
    level._id_32A2[var_0] = undefined;
    level._id_316A = undefined;
}

_id_2E0C( var_0 )
{
    var_0 endon( "death" );
    self endon( "death" );
    level waittill( "game_ended" );
    self _meth_8035();
    self _meth_8091();
    self _meth_808F();

    if ( _func_001D( "camera_thirdPerson" ) )
        _id_0454::_id_3750( 1 );
}
