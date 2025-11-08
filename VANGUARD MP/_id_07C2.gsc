
_id_3FD1()
{
    level._id_6028 = scripts\engine\_utility::_id_10699;
    level._id_6029 = ::_id_6029;
    level._id_6023 = _id_06D6::_id_9838;
    level._id_6024 = _id_06D6::_id_AAD2;
    level._id_601B = _id_06D6::_id_3F3A;
    level._id_6034 = _id_06CE::_id_C6DA;
    level._id_602A = _id_06CE::_id_BD4F;
    level._id_6026 = ::_id_6026;
    level._id_A294 = 1;
    level._id_2F59 = scripts\engine\_utility::_id_10699;
    level._id_2F4A = scripts\engine\_utility::_id_10699;
    level._id_2F4B = scripts\engine\_utility::_id_10699;
    level._id_2F4D = scripts\engine\_utility::_id_10699;
    level._id_2F4C = scripts\engine\_utility::_id_10699;
    level._id_2F4F = scripts\engine\_utility::_id_10699;
    level._id_2F50 = scripts\engine\_utility::_id_10699;
    level._id_2F4B = ::callback_playerconnect;
    level._id_2F51 = scripts\engine\_utility::_id_10699;
    thread _id_C19A();
    thread _id_C199();
    thread _id_06CE::_id_601D();
    _id_06CE::_id_3FD6();
    level waittill( "eternity" );
}

_id_6029( var_0 )
{
    return level._id_032F.origin;
}

callback_playerconnect()
{
    self waittill( "begin" );

    if ( !isdefined( level._id_032F ) )
    {
        var_0 = _func_0097( "mp_global_intermission", "classname" );
        self _meth_83CF( var_0[0].origin, var_0[0].angles );
        scripts\mp\utility\_player::_id_FD26( "playing", "" );
        self._id_029D = 10000000;
        self._id_0219 = 10000000;
        level._id_032F = self;
        thread _id_06CE::_id_3FE5();
    }
    else
        _func_012D( self _meth_8130() );
}

_id_6026()
{
    var_0 = level._id_0BA7._id_B5E1 / 190;
    level._id_032F _meth_8353( var_0 );
    setdvar( "#x364b5ba414a36852d", level._id_0BA7._id_B5E1 );
}

_id_C19A()
{

}

_id_C199()
{

}
