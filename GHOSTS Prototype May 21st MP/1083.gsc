
_id_10FB()
{
    level._id_1A60 = _id_0362::_id_42E1;
    level._id_1A61 = ::_id_1A61;
    level._id_1A5D = _id_0360::_id_272B;
    level._id_1A5E = _id_0360::_id_2C2F;
    level._id_1A58 = _id_0360::_id_10CC;
    level._id_1A63 = _id_0359::_id_324E;
    level._id_1A62 = _id_0359::_id_2FF3;
    level._id_1A5F = ::_id_1A5F;
    level._id_29F8 = 1;
    level._id_0D97 = _id_0362::_id_42E1;
    level._id_0D91 = _id_0362::_id_42E1;
    level._id_0D93 = _id_0362::_id_42E1;
    level._id_0D92 = _id_0362::_id_42E1;
    level._id_0D94 = _id_0362::_id_42E1;
    level._id_0D8F = _id_0362::_id_42E1;
    level._id_0D95 = _id_0362::_id_42E1;
    level._id_0D91 = ::_id_0D85;
    level._id_0D96 = _id_0362::_id_42E1;
    thread _id_0359::_id_1A5A();
    _id_0359::_id_1100();
    level waittill( "eternity" );
}

_id_1A61( var_0 )
{
    return level._id_01C2._id_01A8;
}

_id_0D85()
{
    self waittill( "begin" );

    if ( !_func_0012( level._id_01C2 ) )
    {
        var_0 = _func_00E0( "mp_global_intermission", "classname" );
        self _meth_80CB( var_0[0]._id_01A8, var_0[0]._id_002F );
        _id_0454::_id_410A( "playing", "" );
        self._id_0163 = 10000000;
        self._id_010C = 10000000;
        level._id_01C2 = self;
        thread _id_0359::_id_110D();
        thread _id_4022();
    }
    else
        _func_012F( self _meth_807B() );
}

_id_4022()
{
    level._id_01C2 _meth_8119( "painter_mp" );
    level._id_01C2 _meth_811B( "painter_mp" );
}

_id_1A5F()
{
    var_0 = level._id_0505._id_2E96 / 190;
    level._id_01C2 _meth_808D( var_0 );
}
