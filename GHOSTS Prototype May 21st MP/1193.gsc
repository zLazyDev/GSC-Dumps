
_id_21FD()
{
    level._id_252A["guard_dog"] = ::_id_3F63;
}

_id_375E()
{
    level._id_06ED["dog"] = level._id_06ED["player"];
    level._id_06ED["dog"]["spawn"] = ::_id_39EE;
    level._id_06ED["dog"]["on_killed"] = ::_id_2BF9;
    level._id_06ED["dog"]["on_damaged"] = maps\mp\agents\_agents::_id_2BFA;
    level._id_06ED["dog"]["on_damaged_finished"] = ::_id_2BFF;
}

_id_3F63( var_0, var_1 )
{
    return _id_4159();
}

_id_4159()
{
    if ( _id_045A::_id_1D65( "dog" ) >= 5 )
    {
        self _meth_80CA( &"KILLSTREAKS_TOO_MANY_DOGS" );
        return 0;
    }

    if ( _id_045A::_id_1D67( self, "dog" ) >= 1 )
    {
        self _meth_80CA( &"KILLSTREAKS_ALREADY_HAVE_DOG" );
        return 0;
    }

    var_0 = _func_01EA();

    if ( _id_045A::_id_1D65() >= var_0 )
    {
        self _meth_80CA( &"KILLSTREAKS_UNAVAILABLE" );
        return 0;
    }

    if ( !_id_0454::_id_2430( self ) )
        return 0;

    var_1 = _id_045A::_id_1D8A();

    if ( !_func_0012( var_1 ) )
        return 0;

    var_2 = _id_045A::_id_1CCC( "dog" );

    if ( !_func_0012( var_2 ) )
        return 0;

    var_2 _id_045A::_id_35B7( self._id_0278, self );
    var_3 = var_1._id_01A8;
    var_4 = _func_0060( self._id_01A8 - var_1._id_01A8 );
    var_2 thread [[ var_2 _id_045A::_id_06F7( "spawn" ) ]]( var_3, var_4, self );
    var_2._id_0015 = self._id_0186 + " [dog]";
    return 1;
}

_id_2BF9( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    self._id_2388 = 0;
    self._id_1FD9 = 0;
    self._id_01AB = undefined;

    if ( _func_0012( self._id_088B._id_2C30[self._id_0764] ) )
        self [[ self._id_088B._id_2C30[self._id_0764] ]]();

    self _meth_8398( "death" );
    var_9 = self _meth_8399();
    var_10 = _func_002A( var_9 );
    var_8 = _func_0045( var_10 * 1000 );
    self._id_0B48 = self _meth_837C( var_8 );
    self _meth_82D3( "anml_dog_shot_death" );
    thread _id_0470::_id_1301( self._id_0B48, var_6, var_5, var_4, var_0, var_3 );

    if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
    {
        var_1 thread _id_048D::_id_1EAD( "kill", 100, var_4, var_3 );
        var_1 thread _id_04B6::_id_1E8E( "vehicleDestroyed" );
    }

    maps\mp\agents\_agents::_id_31E5();
    _id_045A::_id_1232();
    self notify( "killanimscript" );
}

_id_2BFF( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self _meth_82D3( "anml_dog_shot_pain" );

    if ( _func_00F1( var_1 ) )
    {
        if ( self._id_09AF != "attacking" )
        {
            if ( _func_0057( self._id_01A8, var_1._id_01A8 ) <= self._id_14EC )
            {
                self._id_00D0 = var_1;
                self._id_19DB = 1;
                thread _id_04D9::_id_440A();
            }
        }
    }

    maps\mp\agents\_agents::_id_06EC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_39EE( var_0, var_1, var_2 )
{
    self _meth_802C( "fullbody_dog_a" );
    self._id_3A92 = "dog";
    self._id_2C23 = _id_04D9::_id_2C23;

    while ( !_func_0012( level._id_1DE3 ) )
        _id_0362::_id_4341();

    if ( self._id_1FD9 )
        wait( _func_003D( 6, 10 ) );

    if ( _func_0012( var_0 ) && _func_0012( var_1 ) )
    {
        var_3 = var_0;
        var_4 = var_1;
    }
    else
    {
        var_5 = self [[ level._id_1DE3 ]]();
        var_3 = var_5._id_01A8;
        var_4 = var_5._id_002F;
    }

    self._id_2388 = 1;
    self._id_3A7B = _func_0020();
    _id_04D9::_id_21FD();
    self _meth_8379( var_3, var_4, "dog_animclass", 15, 40 );
    maps\mp\agents\_agents::_id_35B6( 250 );

    if ( _func_0012( var_2 ) )
        _id_045A::_id_35B7( var_2._id_0278, var_2 );

    self _meth_8247( "Dogs" );
    self _meth_80F2();
    maps\mp\agents\_agents::_id_1116();
    thread _id_04D9::_id_275E();
}
