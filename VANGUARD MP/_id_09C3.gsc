
_id_0C14( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_1 ) )
        var_1 = -1;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    self _meth_819D( var_0, var_1, istrue( var_2 ), -1, var_3 );
}

_id_0D8F( var_0 )
{
    self _meth_83FF( var_0 );
}

_id_0D90( var_0 )
{
    self _meth_8400( var_0 );
}

_id_0D93( var_0 )
{
    var_1 = 0;

    if ( isweapon( var_0 ) )
        var_1 = self _meth_8589() == var_0;
    else
        var_1 = _func_0351( self _meth_8589() ) == var_0;

    if ( var_1 )
    {
        var_2 = scripts\engine\_utility::_id_F082( _func_0120( var_0 ), var_0, _func_0351( var_0 ) );
        self _meth_858C( var_0 );
    }

    self _meth_8402( var_0 );
}

_id_EDDF( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        var_1 = 0;

        if ( !_id_87E0( var_0 ) )
        {
            var_2 = self _meth_854C();

            if ( !_func_0373( var_2 ) && self._id_0133 == var_2 )
                var_1 = 0;
            else
                var_1 = 1;
        }

        if ( var_1 )
            break;

        waitframe;
    }

    _id_0D93( var_0 );
}

_id_69A6()
{
    _id_FF49();
    var_0 = self _meth_8589();

    if ( _func_0373( var_0 ) )
        return undefined;

    return var_0;
}

_id_8755()
{
    return isdefined( _id_69A6() );
}

_id_8A86( var_0 )
{
    if ( _func_0120( var_0 ) )
        var_0 = _func_037C( var_0 );

    var_1 = _id_69A6();
    return isdefined( var_1 ) && var_1 == var_0 && !_id_87E0( var_0 );
}

_id_317E( var_0, var_1 )
{
    if ( !self _meth_81A4( var_0 ) )
        return 0;

    if ( !scripts\common\utility::_id_871C() )
        return 0;

    if ( !istrue( var_1 ) && !scripts\common\utility::_id_8724() && !scripts\common\utility::_id_86AC() )
        return 0;

    var_2 = _id_69A6();

    if ( isdefined( var_2 ) )
    {
        var_3 = _func_00EC( var_0 );
        var_4 = 0;

        if ( var_3 == "briefcase_bomb_mp" || var_3 == "briefcase_bomb_defuse_mp" || var_3 == "iw8_cyberemp_mp" || var_3 == "iw7_tdefball_mp" || var_3 == "s4_bomb_remote_mp" || var_3 == "s4_remote_bomb_defuse_mp" || var_3 == "s4_bomb_remote_holiday_mp" || var_3 == "s4_remote_bomb_defuse_holiday_mp" || var_0 == "s4_remote_bomb_defuse_vday_mp" )
            var_4 = 1;
        else if ( _func_0275( var_2 ) == "primary" )
            var_4 = 1;

        if ( !var_4 )
            return 0;
    }

    if ( _id_87E0( var_0 ) )
        return 0;

    return 1;
}

_id_0E0C( var_0 )
{
    if ( self _meth_8589() == var_0 )
        self _meth_858C( var_0 );

    _id_0D93( var_0 );
    return;
}

_id_4D41( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self endon( "death" );

    if ( !_id_317E( var_0, var_2 ) )
        return 0;

    if ( _id_8755() )
        self _meth_858C( _id_69A6() );

    self _meth_858B( var_0 );

    if ( istrue( var_1 ) )
        _id_0D90( var_0 );

    for (;;)
    {
        if ( _id_87E0( var_0 ) )
        {
            _id_FF49();
            return 1;
        }

        if ( !self _meth_858A( var_0 ) || !self _meth_81A4( var_0 ) )
            return 0;

        if ( !scripts\common\utility::_id_871C() || !istrue( var_2 ) && !scripts\common\utility::_id_8724() && !scripts\common\utility::_id_86AC() )
        {
            self _meth_858C( var_0 );
            return 0;
        }

        waitframe;
    }
}

_id_FF49()
{
    var_0 = self _meth_8126();

    if ( self _meth_858A( var_0 ) )
        self _meth_858C( var_0 );
}

_id_6CF7( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );

    if ( !self _meth_81A4( var_0 ) )
        return 0;

    if ( !_id_87E0( var_0 ) )
    {
        _id_0D93( var_0 );
        return 1;
    }

    while ( _id_8755() )
        waitframe;

    if ( !_id_87E0( var_0 ) )
    {
        _id_0D93( var_0 );
        return 1;
    }

    var_2 = _id_4D41( self._id_8FC2, var_1 );

    if ( isbot( self ) )
    {
        self _meth_8400( _func_0374() );
        var_2 = 1;
    }

    _id_0D93( var_0 );
    self notify( "bomb_allow_offhands" );

    if ( !var_2 )
        _id_5ED6();

    return 1;
}

_id_5ED6( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );

    while ( _func_0373( self _meth_8126() ) )
    {
        if ( self _meth_81EA() || _id_8755() )
        {
            waitframe;
            continue;
        }

        var_1 = _id_69A9();
        var_2 = var_0;

        if ( !isdefined( var_2 ) || !self _meth_81A4( var_2 ) )
        {
            if ( !isdefined( self._id_8FC2 ) || self._id_8FC2.basename == "none" )
                break;

            if ( self _meth_81A4( self._id_8FC2 ) )
                var_2 = self._id_8FC2;
            else if ( var_1.size > 0 )
                var_2 = var_1[0];
        }

        if ( isdefined( var_2 ) && _func_00EC( var_2 ) == "iw7_axe_mp" && self _meth_818E( var_2 ) == 0 && var_1.size == 1 )
            var_2.basename = "iw8_fists_mp";

        _id_4D41( var_2 );
        waitframe;
    }
}

_id_87E0( var_0 )
{
    if ( _func_0120( var_0 ) )
        var_0 = _func_037C( var_0 );

    return _func_0372( self _meth_8126(), var_0, 1 );
}

_id_69A9()
{
    var_0 = [];
    var_1 = self _meth_8196();

    foreach ( var_3 in var_1 )
    {
        if ( !var_3._id_0245 )
            var_0[var_0.size] = var_3;
    }

    return var_0;
}
