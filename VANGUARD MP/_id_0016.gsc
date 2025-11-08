
_id_028F()
{
    if ( isdefined( level._id_3FD9 ) && level._id_3FD9 )
        return;

    if ( level.gametype == "br" )
        return;

    _id_D795();
    level._id_20EE = ::_func_0018;
    level._id_20EF = ::_func_0019;
    level thread _id_0015::init();
    level thread _id_0A2E::init();
}

_id_D795()
{
    if ( !isdefined( level._id_11EF ) )
        level._id_11EF = [];

    level._id_11EF["player"] = [];
    level._id_11EF["player"]["spawn"] = ::_id_E0AD;
    level._id_11EF["player"]["think"] = scripts\mp\bots\bots_gametype_war.gsc::_id_291F;
    level._id_11EF["player"]["on_killed"] = ::_id_AA48;
    level._id_11EF["player"]["on_damaged"] = ::_id_AA47;
    level._id_11EF["player"]["on_damaged_finished"] = ::_id_11EC;
    _id_0A46::_id_D795();
    _id_0A34::_id_D795();
    _id_0A57::_id_D795();
    scripts\mp\agents\krampus\s4_krampus.gsc::_id_D795();
    scripts\mp\agents\elf\s4_mp_codmas_elf.gsc::_id_D795();
}

_id_107A6()
{
    while ( !isdefined( level._id_11EF ) )
        wait 0.05;
}

_id_0FE1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    var_14 = _id_0015::_id_3B84( var_0, var_1, var_2 );

    if ( isdefined( var_9 ) )
        var_14._id_3802 = var_9;

    if ( isdefined( var_14 ) )
        var_14 thread [[ var_14 _id_09EF::_id_1215( "spawn" ) ]]( var_3, var_4, var_5, var_6, var_7, var_8, var_10, var_11, var_12, var_13 );

    return var_14;
}

_id_E0AD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "disconnect" );

    while ( !isdefined( level._id_6D4A ) )
        waitframe;

    if ( self._id_7552 )
        wait(randomintrange( 6, 10 ));

    _id_09EF::_id_826D( 1 );

    if ( isdefined( var_0 ) && isdefined( var_1 ) )
    {
        var_10 = var_0;
        var_11 = var_1;
        self._id_904C = spawnstruct();
        self._id_904C.origin = var_10;
        self._id_904C.angles = var_11;
    }
    else
    {
        var_12 = self [[ level._id_6D4A ]]();
        var_10 = var_12.origin;
        var_11 = var_12.angles;
        self._id_904C = var_12;
    }

    _id_09EF::_id_0EE4();
    self._id_904F = gettime();
    self._id_E393 = gettime();
    var_13 = var_10 + ( 0, 0, 25 );
    var_14 = var_10;
    var_15 = _func_0199( var_13, var_14 );

    if ( distancesquared( var_15, var_13 ) > 1 )
        var_10 = var_15;

    self _meth_83D0( var_10, var_11 );

    if ( isdefined( var_3 ) && var_3 )
        _id_09F7::_id_2701();
    else
        scripts\mp\bots\_bots_util::_id_28C8( "default" );

    if ( isdefined( var_5 ) )
        scripts\mp\bots\_bots_util::_id_28C4( var_5 );

    _id_825E();
    _id_0015::_id_D132( 100 );

    if ( isdefined( var_4 ) && var_4 )
        self._id_C684 = 1;

    if ( isdefined( var_2 ) )
        _id_09EF::_id_D136( var_2.team, var_2 );

    if ( isdefined( self.owner ) )
        thread _id_485E( self.owner );

    self _meth_80D2( 0 );
    self _meth_8401();
    self [[ level._id_ABA4 ]]();

    if ( !istrue( var_6 ) )
        scripts\mp\_class::_id_6FB1( self.team, self.class, 1 );

    thread _id_0018::_id_2904( 1 );
    thread _id_0018::_id_28F9();
    thread _id_09F9::_id_2902();
    self thread [[ _id_09EF::_id_1215( "think" ) ]]();

    if ( !self._id_7552 )
        scripts\mp\_spawnlogic::_id_1165();

    self._id_7552 = 0;

    if ( !istrue( var_7 ) )
        thread scripts\mp\_weapons::onplayerspawned();

    if ( !istrue( var_8 ) )
        thread _id_07DD::_id_9A29();

    if ( !istrue( var_9 ) )
        thread scripts\mp\_battlechatter_mp::onplayerspawned();

    level notify( "spawned_agent_player", self );
    level notify( "spawned_agent", self );
    self notify( "spawned_player" );
}

_id_485E( var_0 )
{
    self endon( "death" );
    childthread _id_10BC5( "disconnect", var_0 );
    childthread _id_10BC5( "joined_team", var_0 );
    childthread _id_10BC5( "joined_spectators", var_0 );
}

_id_10BC5( var_0, var_1 )
{
    var_1 waittill( var_0 );
    self notify( "owner_disconnect" );

    if ( scripts\mp\_hostmigration::_id_10958() )
        wait 0.05;

    self _meth_83FD();
}

_id_11EC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( isalive( self ) )
    {
        if ( isdefined( var_0 ) || isdefined( var_1 ) )
        {
            if ( !isdefined( var_0 ) )
                var_0 = var_1;

            if ( isdefined( self._id_15E0 ) && !self._id_15E0 )
            {
                if ( isdefined( var_0._id_00E8 ) && var_0._id_00E8 == "script_vehicle" )
                    return 0;
            }

            if ( isdefined( var_0._id_00E8 ) && var_0._id_00E8 == "auto_turret" )
                var_1 = var_0;

            if ( isdefined( var_1 ) && var_4 != "MOD_FALLING" && var_4 != "MOD_SUICIDE" )
            {
                if ( level._id_EF65 )
                {
                    if ( isdefined( var_1.team ) && var_1.team != self.team )
                        self _meth_82D1( var_1 );
                }
                else
                    self _meth_82D1( var_1 );
            }
        }

        self _meth_80F1( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, 0.0, var_10, var_11 );

        if ( !isdefined( self._id_8730 ) )
            self._id_10847 = 1;

        return 1;
    }
}

_id_AA45( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    var_13 = isdefined( var_1 ) && isdefined( self.owner ) && self.owner == var_1;
    var_14 = scripts\mp\utility\_damage::_id_1DD9( self.owner, var_1 ) || var_13;

    if ( isdefined( self.candamage ) && !self.candamage )
        return 0;

    if ( !( var_13 && self._id_1210 == "playerProxy" ) )
    {
        if ( level._id_EF65 && var_14 && !level._id_5FA5 )
            return 0;

        if ( !level._id_EF65 && var_13 )
            return 0;
    }

    if ( isdefined( var_4 ) && var_4 == "MOD_CRUSH" && isdefined( var_0 ) && isdefined( var_0._id_00E8 ) && var_0._id_00E8 == "script_vehicle" )
        return 0;

    if ( !isdefined( self ) || !scripts\cp_mp\utility\player_utility::_id_0C3D() )
        return 0;

    if ( isdefined( var_1 ) && var_1._id_00E8 == "script_origin" && isdefined( var_1._id_04B6 ) && var_1._id_04B6 == "soft_landing" )
        return 0;

    if ( isdefined( var_0 ) && isdefined( var_0._id_EA8F ) && var_0._id_EA8F == self )
        var_2 = self._id_0219 + 1;

    if ( var_2 <= 0 )
        return 0;

    if ( isdefined( var_1 ) && var_1 != self && var_2 > 0 && ( !isdefined( var_8 ) || var_8 != "shield" ) )
    {
        if ( var_3 & level._id_7CA8 )
            var_15 = "stun";
        else
            var_15 = "standard";

        var_1 thread scripts\mp\_damagefeedback::_id_FC47( var_15, var_2 >= self._id_0219 );
    }

    if ( isdefined( level._id_A00B ) )
        var_2 = [[ level._id_A00B ]]( var_0, self, var_1, var_2, var_4, var_5, var_6, var_7, var_8 );

    return self [[ _id_09EF::_id_1215( "on_damaged_finished" ) ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_AA47( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    var_13 = isdefined( var_1 ) && isdefined( self.owner ) && self.owner == var_1;

    if ( !level._id_EF65 && var_13 )
        return 0;

    if ( isweapon( var_5 ) )
        var_14 = _func_0351( var_5 );
    else
        var_14 = var_5;

    var_12 = _func_037C( var_14 );

    if ( isdefined( level._id_10DB1 ) )
        [[ level._id_10DB1 ]]( var_12, var_0 );

    scripts\mp\_damage::callback_playerdamage( var_0, var_1, var_2, var_3, var_4, var_12, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_AA48( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    _id_AA54( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, 1 );

    if ( isplayer( var_1 ) && ( !isdefined( self.owner ) || var_1 != self.owner ) )
        scripts\mp\_damage::_id_AB18( "squad_mate", var_1, var_4, var_3, var_2, "destroyed_squad_mate" );

    thread scripts\mp\_weapons::_id_5057( var_1 );

    if ( self._id_8730 )
    {
        self._id_7552 = 1;

        if ( scripts\mp\utility\_game::_id_6A65() != 1 && ( isdefined( self._id_C684 ) && self._id_C684 ) )
            self thread [[ _id_09EF::_id_1215( "spawn" ) ]]();
        else
            _id_09EF::_id_4386();
    }
}

_id_AA54( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    if ( isdefined( self._id_75A6 ) && self._id_75A6 )
    {
        scripts\mp\_damage::_id_90FE( var_2, var_3 );

        if ( !var_9 )
        {
            var_10 = self _meth_80C3( self _meth_8126() );

            if ( isdefined( var_10 ) )
            {
                var_10 thread scripts\mp\_weapons::_id_4783();
                var_10.owner = self;
                var_10._id_ADAD = var_1;
                var_10 makeunusable();
            }
        }
    }

    if ( var_9 )
        self [[ level._id_10D7D ]]( var_1, var_3, undefined, var_2 );

    _id_080B::_id_C877();

    if ( isdefined( self.nocorpse ) )
        return;

    self._id_25CA = self _meth_808C( var_8 );
    thread scripts\mp\_damage::_id_0D84( self._id_25CA, var_3, var_0 );
}

_id_825E()
{
    if ( isdefined( self._id_3800 ) )
        self.class = self._id_3800;
    else if ( _id_09F6::_id_28CF() )
        self.class = "callback";
    else
        self.class = "class1";
}
