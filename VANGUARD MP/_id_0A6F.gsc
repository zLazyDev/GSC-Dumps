
_id_906A()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "lastStandHeal_unset" );
    waittillframeend;
    thread _id_906E();
    self._id_9068 = 1;

    for (;;)
    {
        if ( self._id_9068 && ( !istrue( self._id_82C6 ) || istrue( self._id_EA91 ) || istrue( scripts\mp\_playerlogic::_id_690A() ) ) )
        {
            var_0 = scripts\mp\_supers::_id_69AC()._id_E76B.weapon;
            self _meth_84E9();

            if ( isdefined( var_0 ) )
                _id_09C3::_id_0D93( var_0 );

            self._id_9068 = 0;
        }
        else if ( !self._id_9068 && istrue( self._id_82C6 ) && !istrue( self._id_EA91 ) && !istrue( scripts\mp\_playerlogic::_id_690A() ) )
        {
            var_0 = scripts\mp\_supers::_id_69AC()._id_E76B.weapon;
            _id_09C3::_id_0C14( var_0 );
            var_1 = scripts\engine\_utility::_id_F082( scripts\mp\_supers::_id_8A7B(), 1, 0 );
            self setweaponammoclip( var_0, var_1 );
            self _meth_84E8( var_0 );
            self._id_9068 = 1;
        }

        wait 0.05;
    }
}

_id_906D()
{
    self notify( "lastStandHeal_unset" );
}

_id_906E()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "lastStandHeal_unset" );

    for (;;)
    {
        self waittill( "spawned_player" );
        waittillframeend;
        _id_9069();
    }
}

_id_9069()
{
    var_0 = scripts\mp\_supers::_id_69AC()._id_E76B.weapon;
    self _meth_84E9();

    if ( isdefined( var_0 ) )
        _id_09C3::_id_0D93( var_0 );

    self._id_9068 = 0;
}

_id_9065()
{
    thread _id_906C();
    thread _id_906B();
    return 1;
}

_id_906C()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "last_stand_finished" );
    scripts\engine\_utility::_id_46E4( 0.05, ::_id_9066 );
    self._id_9070 = 1;
    self notify( "last_stand_heal_active" );
    self notify( "handle_revive_message" );
    scripts\common\utility::_id_1559( 0 );
    wait 0.45;
    self _meth_8275( "laststand_heal_start" );
    self notify( "force_regeneration" );

    while ( self._id_0219 < self._id_029D )
        waitframe;

    scripts\common\utility::_id_1559( 1 );
    scripts\mp\_supers::_id_EB50( undefined, undefined, undefined, 1 );
    self _meth_8275( "laststand_heal_done" );
    self notify( "last_stand_heal_success" );
    level thread scripts\mp\_battlechatter_mp::_id_F759( self, "use_self_revive" );
}

_id_9066()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "last_stand_heal_success" );

    for (;;)
    {
        scripts\mp\_supers::_id_C17E( 5, 0, 1 );
        var_0 = scripts\mp\_supers::_id_69AC();

        if ( var_0._id_FEA3 <= 0 )
            return;
    }
}

_id_906B()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    scripts\engine\_utility::_id_1089F( "death", "last_stand_finished" );
    self._id_9070 = 0;
}

_id_9067()
{
    return 2;
}
