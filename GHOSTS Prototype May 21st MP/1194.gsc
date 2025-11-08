
_id_21FD()
{
    level._id_252A["drone_hive"] = ::_id_3F64;
    level._id_15F1 = _func_00E0( "remoteMissileSpawn", "targetname" );
    var_0 = level._id_15F1;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1._id_3D69 = _func_00DF( var_1._id_0275, "targetname" );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

_id_3F64( var_0, var_1 )
{
    return _id_415B( self, var_0 );
}

_id_415B( var_0, var_1 )
{
    var_0 _id_0454::_id_37A8( "remotemissile" );
    var_2 = var_0 _id_04B6::_id_22C7();

    if ( var_2 != "success" )
    {
        if ( var_2 != "disconnect" )
            _id_0454::_id_0F50();

        return 0;
    }

    level thread _id_32F6( var_0, var_1 );
    level thread _id_2967( var_0 );
    level thread monitorgameend( var_0 );
    return 1;
}

_id_32F6( var_0, var_1 )
{
    var_0 endon( "killstreak_disowned" );
    level endon( "game_ended" );
    var_0 _meth_8150( "missileTargetSet", "+attack" );
    var_2 = _id_1C5E( var_0, level._id_15F1 );

    for ( var_3 = 0; var_3 < 3; var_3++ )
    {
        var_4 = var_2._id_01A8;
        var_5 = var_2._id_3D69._id_01A8;
        var_6 = _func_005F( var_4 - var_5 );
        var_4 = var_6 * 14000 + var_5;
        var_7 = _func_00C1( "drone_hive_projectile_mp", var_4, var_5, var_0 );
        var_7 _meth_8177( 1 );
        var_7._id_0278 = var_0._id_0278;
        var_7._id_266D = var_1;
        var_7._id_029D = "remote";
        var_7._id_01AB = var_0;
        var_7._id_1774 = var_7 _meth_807B();
        level._id_32A2[var_7._id_1774] = var_7;
        level._id_316A = 1;
        level thread _id_2965( var_7 );
        level thread _id_2961( var_7 );
        _id_28FB( var_0, var_7, var_3 );

        if ( var_3 == 0 )
            var_0 _meth_8132( "ui_predator_missile", 1 );

        var_8 = var_7 _id_0362::_id_4364( "death" );

        if ( var_3 < 2 )
        {
            var_0 _id_0454::_id_1A08( 1 );
            var_0 _meth_8132( "ui_predator_missile", 0 );
            var_0 _meth_8149( "black_bw", 0 );
            wait 0.35;
            continue;
        }

        if ( var_8 != "death" )
            var_7 waittill( "death" );
    }

    level thread _id_3277( var_0 );
}

_id_1D51( var_0 )
{
    var_1 = var_0 + 1;

    if ( var_1 == level._id_15F1.size )
        var_1 = 0;

    return var_1;
}

_id_2961( var_0 )
{
    var_0 endon( "death" );
    var_0._id_01AB waittill( "missileTargetSet" );
    var_0 notify( "missileTargetSet" );
}

_id_1C5E( var_0, var_1 )
{
    var_2 = [];
    var_3 = level._id_2EEE;

    for ( var_5 = _func_00B7( var_3 ); _func_0012( var_5 ); var_5 = _func_00B8( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];

        if ( !_id_0454::_id_2430( var_4 ) )
            continue;

        if ( var_4._id_0278 == var_0._id_0278 )
            continue;

        if ( var_4._id_0278 == "spectator" )
            continue;

        var_2[var_2.size] = var_4;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( !var_2.size )
        return var_1[_func_003B( var_1.size )];

    var_6 = var_1[0];
    var_7 = var_1;

    for ( var_12 = _func_00B7( var_7 ); _func_0012( var_12 ); var_12 = _func_00B8( var_7, var_12 ) )
    {
        var_8 = var_7[var_12];
        var_8._id_3900 = 0;
        var_9 = var_2;

        for ( var_11 = _func_00B7( var_9 ); _func_0012( var_11 ); var_11 = _func_00B8( var_9, var_11 ) )
        {
            var_10 = var_9[var_11];

            if ( _func_0031( var_10._id_01A8 + ( 0, 0, 32 ), var_8._id_01A8, 0, var_10 ) )
                var_8._id_3900 += 1;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 1 )

        if ( var_8._id_3900 > var_6._id_3900 )
            var_6 = var_8;
    }

    __asm_var_clear( 5 )
    __asm_var_clear( 0 )
    return var_6;
}

_id_28FB( var_0, var_1, var_2 )
{
    var_0 _meth_8091();
    var_3 = 1.0;
    _id_0362::_id_4341();
    var_0 _meth_8034();
    var_0 _meth_808E( var_1, "tag_origin" );
    var_0 _meth_8090( var_1 );
    var_0 _meth_8149( "default", var_3 );
    level thread unfreezecontrols( var_0, var_3, var_2 );
}

unfreezecontrols( var_0, var_1, var_2 )
{
    wait( var_1 - 0.35 );
    var_0 _id_0454::_id_1A08( 0 );

    if ( var_2 != 0 )
        var_0 _meth_8132( "ui_predator_missile", 1 );
}

_id_2967( var_0 )
{
    var_0 endon( "end_kill_streak" );
    var_0 waittill( "killstreak_disowned" );
    level thread _id_3277( var_0 );
}

monitorgameend( var_0 )
{
    var_0 endon( "end_kill_streak" );
    level waittill( "game_ended" );
    level thread _id_3277( var_0 );
}

_id_2965( var_0 )
{
    var_0 waittill( "death" );
    level._id_32A2[var_0._id_1774] = undefined;
    level._id_316A = undefined;
}

_id_3277( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return;

    var_0 notify( "end_kill_streak" );
    var_0 _meth_8035();
    var_0 _meth_808F();
    var_0 _meth_8091();
    var_0 _id_0454::_id_0F50();
    var_0 _meth_8132( "ui_predator_missile", 0 );
}
