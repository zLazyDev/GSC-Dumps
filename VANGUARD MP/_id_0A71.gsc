
_id_EB15()
{
    if ( getdvarint( "#x3d9a3bde669953456", 0 ) == 1 )
        return 0;

    if ( !scripts\mp\utility\_perk::_hasperk( "specialty_ninja" ) )
    {
        scripts\mp\utility\_perk::giveperk( "specialty_quieter" );
        scripts\mp\utility\_perk::giveperk( "specialty_no_battle_chatter" );
    }

    if ( !scripts\mp\utility\_perk::_hasperk( "specialty_scout" ) )
        scripts\mp\utility\_perk::giveperk( "specialty_ghost" );

    self._id_43A1 = 0;

    if ( isdefined( self.pers["deadSilenceTime"] ) )
        self.deadsilencestarttime = gettime();

    scripts\mp\_damagefeedback::_id_7B6B( "scout" );
    thread _id_EB1B();
    return 1;
}

_id_EB17( var_0 )
{
    if ( !scripts\mp\utility\_perk::_hasperk( "specialty_ninja" ) )
    {
        scripts\mp\utility\_perk::_id_C4FD( "specialty_quieter" );
        scripts\mp\utility\_perk::_id_C4FD( "specialty_no_battle_chatter" );
    }

    if ( !scripts\mp\utility\_perk::_hasperk( "specialty_scout" ) )
        scripts\mp\utility\_perk::_id_C4FD( "specialty_ghost" );

    if ( isdefined( self.pers["deadSilenceTime"] ) )
    {
        var_1 = gettime();
        var_2 = var_1 - self.deadsilencestarttime;
        scripts\mp\utility\_stats::incpersstat( "deadSilenceTime", var_2 );
    }

    scripts\cp_mp\challenges::_id_AAE7( "super_deadsilence", self._id_43A1 );

    if ( scripts\mp\utility\_game::getgametype() != "infect" )
        scripts\mp\_analyticslog::_id_9768( self, level._id_EB2B._id_E76D["super_deadsilence"]._id_7C8C, self._id_43A1, istrue( var_0 ) );

    thread _id_EB16();

    if ( scripts\cp_mp\utility\script_utility::issharedfuncdefined( "br", "superSlotCleanUp" ) )
        [[ scripts\cp_mp\utility\script_utility::getsharedfunc( "br", "superSlotCleanUp" ) ]]( self );

    return 0;
}

_id_EB18()
{
    if ( scripts\mp\utility\_game::getgametype() != "infect" )
    {
        scripts\mp\utility\_stats::incpersstat( "deadSilenceKills", 1 );
        scripts\mp\_supers::_id_3AC0( "super_deadsilence" );
        self._id_43A1++;
        var_0 = scripts\mp\_supers::_id_697D( "super_deadsilence" );

        if ( self._id_43A1 > var_0 )
        {
            var_1 = self._id_43A1 - var_0;
            scripts\mp\_supers::_id_3AC1( "super_deadsilence", var_1 );
        }
    }

    scripts\mp\_supers::_id_C64A();
    thread _id_19D4();
}

_id_EB16()
{
    self endon( "disconnect" );
    wait 1;
}

_id_EB1A( var_0 )
{
    self._id_43A2 = var_0;
    self setclientomnvar( "ui_deadsilence_overlay", var_0 );
}

_id_19D4()
{
    self endon( "death_or_disconnect" );
    self notify( "applyFOVPresentation" );
    self endon( "applyFOVPresentation" );
    self _meth_8576( "zombiedefault" );

    if ( isdefined( self._id_EB09._id_E76B._id_FEE7 ) )
        var_0 = self._id_EB09._id_E76B._id_FEE7;
    else
        var_0 = 15;

    var_1 = var_0 - 2;
    scripts\engine\_utility::_id_108AE( var_1, "super_use_finished" );
    self _meth_8576( "default_2seconds" );
}

_id_EB1B()
{
    self endon( "death_or_disconnect" );
    self endon( "super_use_finished" );
    self notify( "superDeadsilence_watchForGameEnded" );
    self endon( "superDeadsilence_watchForGameEnded" );
    level scripts\engine\_utility::_id_10880( "game_ended", "prematch_cleanup" );
    thread scripts\mp\_supers::_id_EB50();
}
