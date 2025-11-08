
_id_C24D( var_0, var_1 )
{
    _id_0A8F::_id_C2CB( "crankedBombTimer", var_1 );
}

_id_D4ED()
{

}

_id_9A01( var_0 )
{
    scripts\mp\utility\_dialog::_id_9137( var_0 );
    _id_D4EE( "kill" );
    self._id_3E59 = 1;
    scripts\mp\utility\_perk::giveperk( "specialty_fastreload" );
    scripts\mp\utility\_perk::giveperk( "specialty_quickdraw" );
    scripts\mp\utility\_perk::giveperk( "specialty_fastoffhand" );
    scripts\mp\utility\_perk::giveperk( "specialty_fastsprintrecovery" );
    scripts\mp\utility\_perk::giveperk( "specialty_marathon" );
    scripts\mp\utility\_perk::giveperk( "specialty_quickswap" );
    scripts\mp\utility\_perk::giveperk( "specialty_stalker" );
    scripts\mp\utility\_perk::giveperk( "specialty_sprintfire" );
    self._id_A25F = 1.2;
    scripts\mp\_weapons::_id_FCCC();
}

_id_AA91( var_0, var_1, var_2 )
{
    if ( isdefined( var_0 ) )
        var_0 thread _id_387A();

    self setclientomnvar( "ui_cranked_bomb_timer_final_seconds", 0 );

    if ( isdefined( var_1._id_3E59 ) )
    {
        var_3 = "kill_cranked";
        var_1 thread scripts\mp\_rank::_id_CC00( "kill_cranked" );
        var_1 thread scripts\mp\_rank::_id_CC00( "time_added" );
        var_1 thread _id_AA94( var_3 );

        if ( !istrue( scripts\cp_mp\utility\game_utility::_id_89EC() ) )
            var_1 playsoundtoplayer( "mp_cranked_splash", var_1 );
    }
    else if ( scripts\mp\utility\_player::_id_89ED( var_1 ) )
    {
        var_1 _id_9A01( "begin_cranked" );
        var_1 thread scripts\mp\_rank::_id_CC00( "begin_cranked" );

        if ( !istrue( scripts\cp_mp\utility\game_utility::_id_89EC() ) )
            var_1 playsoundtoplayer( "mp_cranked_start_splash", var_1 );
    }

    if ( isdefined( var_0 ) && isdefined( var_0._id_1DDE ) && !isdefined( level._id_1D2C ) )
    {
        foreach ( var_5 in var_0._id_1DDE )
        {
            if ( !isdefined( scripts\mp\utility\_damage::_id_0DB6( var_5 ) ) )
                continue;

            if ( var_5 == var_1 )
                continue;

            if ( var_0 == var_5 )
                continue;

            if ( !isdefined( var_5._id_3E59 ) )
                continue;

            var_5 thread _id_AA92( "assist_cranked" );
            var_5 thread scripts\mp\_rank::_id_CC00( "assist_cranked" );
            var_5 thread scripts\mp\_rank::_id_CC00( "time_added" );

            if ( !istrue( scripts\cp_mp\utility\game_utility::_id_89EC() ) )
                var_5 playsoundtoplayer( "mp_cranked_splash", var_5 );
        }
    }
}

_id_AA93( var_0 )
{
    if ( self == var_0 )
        return;

    _id_D4EE( "hit" );
}

_id_387A()
{
    self setclientomnvar( "ui_cranked_bomb_timer_final_seconds", 0 );
    self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", 0 );
    self._id_3E59 = undefined;
    self._id_3E5A = undefined;
    thread _id_10873();
}

_id_10873()
{
    waitframe;
    self notify( "stop_cranked" );
}

_id_AA94( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    while ( !isdefined( self.pers ) )
        waitframe;

    _id_D4EE( "kill" );
}

_id_AA92( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    _id_D4EE( "assist" );
}

_id_D4EE( var_0 )
{
    var_1 = level._id_3E5B;
    var_2 = 0;

    if ( scripts\mp\utility\_game::getgametype() == "conf" || scripts\mp\utility\_game::getgametype() == "grind" )
        var_2 = 1;

    if ( var_0 == "hit" )
    {
        var_1 = int( ( self._id_3E5A - gettime() ) / 1000 + 1 );

        if ( var_1 > level._id_3E5B )
            var_1 = level._id_3E5B;
    }
    else if ( var_0 == "assist" )
    {
        if ( var_2 )
            var_1 = int( _func_0149( ( self._id_3E5A - gettime() ) / 1000 + level._id_3E5B * 0.25, level._id_3E5B ) );
        else
            var_1 = int( _func_0149( ( self._id_3E5A - gettime() ) / 1000 + level._id_3E5B * 0.5, level._id_3E5B ) );
    }
    else if ( var_0 == "friendly_tag" )
        var_1 = int( _func_0149( ( self._id_3E5A - gettime() ) / 1000 + level._id_3E5B * 0.25, level._id_3E5B ) );
    else if ( var_2 )
    {
        if ( isdefined( self._id_3E59 ) && self._id_3E59 && isdefined( self._id_3E5A ) )
            var_1 = int( _func_0149( ( self._id_3E5A - gettime() ) / 1000 + level._id_3E5B * 0.5, level._id_3E5B ) );
        else
            var_1 = int( var_1 * 0.5 );
    }
    else
        var_1 = level._id_3E5B;

    var_3 = var_1 * 1000 + gettime();
    self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", var_3 );
    self._id_3E5A = var_3;
    thread _id_10AB7();
    thread _id_10AB4( var_1 );
    thread _id_10AB5();
}

_id_10AB7()
{
    self notify( "watchCrankedHostMigration" );
    self endon( "watchCrankedHostMigration" );
    level endon( "game_ended" );
    self endon( "death_or_disconnect" );
    self endon( "stop_cranked" );
    level waittill( "host_migration_begin" );
    var_0 = scripts\mp\_hostmigration::_id_10958();

    if ( self._id_3E5A + var_0 < 5 )
        self setclientomnvar( "ui_cranked_bomb_timer_final_seconds", 1 );

    if ( var_0 > 0 )
        self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", self._id_3E5A + var_0 );
    else
        self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", self._id_3E5A );
}

_id_10AB5()
{
    self notify( "watchEndGame" );
    self endon( "watchEndGame" );
    self endon( "death_or_disconnect" );
    self endon( "stop_cranked" );

    for (;;)
    {
        if ( game["state"] == "postgame" || level._id_60BA )
        {
            self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", 0 );
            break;
        }

        wait 0.1;
    }
}

_id_10AB4( var_0 )
{
    self notify( "watchBombTimer" );
    self endon( "watchBombTimer" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self endon( "stop_cranked" );
    var_1 = 5;
    var_2 = var_0 - var_1 - 1;

    if ( var_2 > 0 )
    {
        scripts\mp\_hostmigration::_id_1084E( var_2 );
        scripts\mp\_hostmigration::_id_1084E( 1.0 );
    }

    self setclientomnvar( "ui_cranked_bomb_timer_final_seconds", 1 );

    while ( var_1 > 0 )
    {
        self playsoundtoplayer( "ui_mp_cranked_timer", self );
        scripts\mp\_hostmigration::_id_1084E( 1.0 );
        var_1--;
    }

    if ( isdefined( self ) && scripts\mp\utility\_player::_id_89ED( self ) && scripts\mp\utility\_game::getgametype() != "tdef" )
    {
        self _meth_827B( "vest_expl_trans" );
        var_3 = self.origin + ( 0, 0, 32 );
        _func_019A( level._id_0BCC["cranked_explode"], var_3 );
        scripts\mp\utility\_damage::_id_0D8A();
        self _meth_8287( var_3, 256, 200, 100, self, "MOD_EXPLOSIVE", "bomb_site_mp" );
        self setclientomnvar( "ui_cranked_bomb_timer_end_milliseconds", 0 );

        if ( scripts\cp_mp\utility\player_utility::_id_0C3D() )
            self _meth_80B8( self._id_029D, var_3, self, undefined, "MOD_EXPLOSIVE", "bomb_site_mp" );
    }
}
