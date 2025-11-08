
init()
{
    level._id_ABB9 = ::_id_ABB9;
    level._id_C7F4 = [];
    level._id_A790 = scripts\mp\utility\_game::_id_6A65();
    level._id_A797 = getdvarint( _func_0482( "#x3ecead486797add6d", scripts\mp\utility\_game::getgametype(), "_numRevives" ), 0 );
    level._id_4AE7 = 1;
    level thread onplayerconnect();
}

onplayerconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_A797 = level._id_A797;
    }
}

_id_ABB9( var_0 )
{
    if ( var_0.team != "spectator" )
        level thread _id_E35E( var_0, var_0, "new_trigger_spawned", "MOD_SUICIDE" );
}

_id_FD13()
{
    self endon( "death_or_disconnect" );
    level endon( "game_ended" );

    if ( !istrue( scripts\mp\_flags::gameflag( "prematch_done" ) ) )
    {
        if ( scripts\mp\_flags::gameflag( "infil_will_run" ) )
        {
            level scripts\engine\_utility::_id_10881( "prematch_done", "start_mode_setup", "infil_started" );
            var_0 = int( max( level._id_BBAE - 5, 5 ) );
            wait(var_0);
        }
        else
            level scripts\engine\_utility::_id_10881( "prematch_done", "start_mode_setup", "match_start_real_countdown" );
    }

    while ( scripts\mp\utility\_player::_id_89ED( self ) )
    {
        if ( _id_8AEC() )
            _id_D8D5();

        waitframe;
    }
}

_id_D8D5()
{
    var_0 = self.origin;

    if ( isbot( self ) )
    {
        var_1 = self _meth_815E();

        if ( !isdefined( var_1 ) )
            var_0 = self.origin;
        else
            var_0 = var_1.origin;
    }
    else
    {
        var_1 = self _meth_815E();

        if ( !isdefined( var_1 ) )
            var_1 = self.origin;
        else
            var_1 = var_1.origin;
    }

    if ( !isdefined( self._id_C7E8 ) )
        self._id_BC5D = var_0;
    else
        self._id_BC5D = self._id_C7E8;

    self._id_C7E8 = var_0;
    self._id_C7F6 = var_0;
    self._id_A3FE = var_1;
}

_id_8AEC()
{
    var_0 = self.origin + ( 0, 0, 3 );

    if ( _func_0034( var_0 ) && self _meth_81D7() && !scripts\mp\utility\_entity::_id_F394() )
        return 1;
    else
        return 0;
}

_id_E35E( var_0, var_1, var_2, var_3 )
{
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_4 = var_0.origin;
    var_0.pers["useNVG"] = 0;

    if ( var_0 _meth_8631() )
        var_0.pers["useNVG"] = 1;

    var_5 = 1;

    if ( istrue( level._id_A790 ) )
    {
        waitframe;
        var_5 = !scripts\mp\utility\_player::_id_89ED( var_0 ) && !istrue( var_0._id_82C6 );

        if ( var_5 )
            var_5 = var_5 && !var_0 scripts\mp\_playerlogic::_id_9CCD();
    }

    var_6 = level._id_908E;

    if ( var_6 != 0 )
        var_0._id_F283 = var_6;

    if ( var_0 scripts\mp\utility\_player::_id_8ACE() )
    {
        var_0._id_C7EF = 1;
        var_0 waittill( "stopped_using_remote" );
        var_0._id_C7EE = 1;
    }
    else
    {
        var_0._id_C7EE = 1;
        wait 3;
    }

    if ( istrue( var_0._id_F283 ) )
        var_0 thread _id_C7ED( var_6 );

    if ( !var_5 )
        return;

    if ( _func_0102( var_0 ) || !isdefined( var_0 ) )
        return;
    else
    {
        if ( !isdefined( var_0._id_C7BC ) )
            var_0._id_C7BC = var_0.class;

        var_7 = var_0 scripts\mp\_class::_id_962E( var_0._id_C7BC );
        var_8 = var_0 scripts\mp\_playerlogic::_id_6C42( var_7 );
        var_0 scripts\mp\_playerlogic::_id_96A6( [ var_8 ], 1 );
    }

    if ( isdefined( var_1 ) && _func_0102( var_1 ) )
        var_1 = var_1.owner;

    var_9[0] = spawn( "script_model", ( 0, 0, 0 ) );
    var_10 = var_9[0];
    var_9[0] setmodel( "tag_origin" );

    if ( istrue( level._id_A790 ) )
        var_9[0] _meth_82F8( var_0 );

    var_9[0] _meth_85A3();
    var_11 = 0;
    var_12 = var_0.team;
    var_11 = level._id_908B;

    if ( isdefined( var_0._id_0073 ) && isdefined( var_0._id_0073._id_00E8 ) && var_0._id_0073._id_00E8 == "trigger_hurt" && isdefined( var_0._id_A3FE ) )
        var_4 = var_0._id_A3FE;
    else if ( isdefined( var_0._id_C7F6 ) )
        var_4 = var_0._id_C7F6;
    else
    {
        var_13 = var_0 _meth_815E();

        if ( isdefined( var_13 ) )
            var_4 = var_13.origin;
        else
            var_4 = var_0.origin;
    }

    var_14 = [ "physicscontents_playerclip" ];
    var_15 = _func_02C8( var_14 );
    var_16 = scripts\engine\_trace::_id_E409( var_4 + ( 0, 0, 10 ), var_4 + ( 0, 0, 30 ), 2.0, undefined, var_15, 1 );
    var_4 = var_16["position"];
    var_10.team = var_0.team;
    var_10._id_4823 = var_4;
    level._id_C7F4[var_0._id_725C] = scripts\mp\_gameobjects::_id_3FF1( var_12, var_10, var_9, ( 0, 0, 0 ) );
    level._id_C7F4[var_0._id_725C]._id_04A1 _id_9A0C( var_0.team, istrue( level._id_A797 ) );
    level._id_C7F4[var_0._id_725C].ownerteam = var_0.team;
    level._id_C7F4[var_0._id_725C]._id_04A1.owner = var_0;
    level._id_C7F4[var_0._id_725C]._id_04A1._id_7C8C = "laststand_reviver";
    level._id_C7F4[var_0._id_725C]._id_83B6 = "friendly";
    level._id_C7F4[var_0._id_725C]._id_4143 = 0;
    level._id_C7F4[var_0._id_725C]._id_FEE7 = var_11;
    level._id_C7F4[var_0._id_725C]._id_45CC = var_11;
    level._id_C7F4[var_0._id_725C]._id_FEB1 = 1;
    level._id_C7F4[var_0._id_725C]._id_7C8C = "laststand_reviver";
    level._id_C7F4[var_0._id_725C]._id_56E2 = 0;
    level._id_C7F4[var_0._id_725C]._id_56E1 = 1;
    level._id_C7F4[var_0._id_725C]._id_DDC9 = 1;
    level._id_C7F4[var_0._id_725C]._id_DDB5 = 1;
    level._id_C7F4[var_0._id_725C]._id_AA79 = ::_id_C7F1;
    level._id_C7F4[var_0._id_725C]._id_ABCB = ::_id_C7F0;
    level._id_C7F4[var_0._id_725C]._id_AAC2 = ::_id_C7F2;
    level._id_C7F4[var_0._id_725C]._id_AA80 = ::_id_C7F3;
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_8305( "HINT_BUTTON" );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84CF( "duration_none" );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D0( 1 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D6( "tag_origin" );
    level._id_C7F4[var_0._id_725C]._id_04A1 setusepriority( -2 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D3( 96 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D5( 120 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84CE( 96 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D4( 360 );
    level._id_C7F4[var_0._id_725C]._id_04A1 _meth_84D8( "hide" );
    level._id_C7F4[var_0._id_725C]._id_04A1._id_0481 = "revive_trigger";

    if ( !scripts\cp_mp\utility\game_utility::_id_89EC() )
        level._id_C7F4[var_0._id_725C]._id_04A1 sethintstring( &"MP/LASTSTAND_REVIVE_USE" );
    else
    {

    }

    level._id_C7F4[var_0._id_725C] scripts\mp\_gameobjects::_id_D8D2( var_11 );
    level._id_C7F4[var_0._id_725C]._id_103C2 = var_0;
    level._id_C7F4[var_0._id_725C]._id_103CC = var_0.team;
    var_0 thread _id_C7F8( level._id_C7F4[var_0._id_725C] );
    var_0 thread _id_C7F7( level._id_C7F4[var_0._id_725C] );
    level._id_C7F4[var_0._id_725C]._id_43EF = 1;
    level._id_C7F4[var_0._id_725C]._id_4140 = var_4;
    level._id_C7F4[var_0._id_725C]._id_04A1.origin = var_4;
    level._id_C7F4[var_0._id_725C]._id_10430[0].origin = var_4;
    level._id_C7F4[var_0._id_725C] scripts\mp\_gameobjects::_id_81EA();

    if ( isdefined( var_1 ) )
    {
        level._id_C7F4[var_0._id_725C]._id_0073 = var_1;
        level._id_C7F4[var_0._id_725C]._id_1DE3 = var_1.team;
    }

    var_0._id_5EC7 = var_4;
    var_0._id_5EC2 = var_0.angles;
    var_0 thread _id_117E( level._id_C7F4[var_0._id_725C], var_0, var_0.team );
    level notify( var_2, level._id_C7F4[var_0._id_725C] );
    level notify( "player_last_stand" );
    var_0 scripts\mp\_playerlogic::_id_D496( 0 );

    if ( isdefined( level._id_A790 ) && level._id_A790 )
        var_0._id_0407 = "hud_status_revive_wh";
}

_id_9A0C( var_0, var_1 )
{
    self makeusable();
    thread _id_0DAE( var_0, var_1 );
}

_id_0DAE( var_0, var_1 )
{
    self notify( "start_team_trigger" );
    self endon( "start_team_trigger" );
    self endon( "death" );

    for (;;)
    {
        foreach ( var_3 in level.players )
        {
            if ( !var_1 )
                var_3._id_A797 = 1;

            if ( var_3.team == var_0 && var_3._id_A797 && !istrue( var_3 scripts\mp\utility\_perk::_hasperk( "specialty_revive_use_weapon" ) ) )
                self enableplayeruse( var_3 );
            else
                self disableplayeruse( var_3 );

            if ( istrue( var_3 scripts\mp\utility\_perk::_hasperk( "specialty_revive_use_weapon" ) ) )
                var_3._id_7888[self _meth_8130()] = self;
        }

        level waittill( "joined_team" );
    }
}

_id_0DAD( var_0 )
{
    self endon( "death" );

    foreach ( var_2 in level.players )
    {
        if ( var_2 != var_0 )
        {
            self disableplayeruse( var_2 );
            self _meth_847B( var_2 );
        }
    }
}

_id_C7ED( var_0 )
{
    self endon( "death_or_disconnect" );
    self endon( "last_stand_finished" );
    self endon( "trigger_removed" );
    level endon( "game_ended" );
    self endon( "team_eliminated" );
    var_1 = level._id_C7F4[self._id_725C];
    level waittill( "new_trigger_spawned", var_1 );
    var_2 = var_0;

    for (;;)
    {
        waitframe;
        var_3 = var_0;

        if ( !istrue( scripts\mp\_playerlogic::_id_690A() ) )
        {
            var_0 -= level._id_5F3A;
            self._id_F215 = var_0;
            self setclientomnvar( "ui_securing_progress", _func_0149( var_0 / var_3, 0.01 ) );
            self setclientomnvar( "ui_securing", 0 );
        }

        if ( level._id_EF6A[self.team]["aliveCount"] > 0 )
            _id_0A99::_id_D5EA( 5, int( gettime() + var_0 * 1000 ) );

        if ( istrue( self._id_5144 ) )
        {
            thread _id_C536( self._id_725C, 1 );
            self notify( "trigger_removed" );
            return;
        }

        if ( var_0 <= level._id_5F3A )
        {
            self notify( "last_stand_bleedout" );
            thread _id_C536( self._id_725C, 1, 1 );

            if ( scripts\mp\utility\_game::getgametype() == "arm" )
                _id_0A99::_id_D5EA( 18 );
            else
            {
                _id_0A99::_id_D5EA( 2 );
                thread scripts\mp\_playerlogic::_id_C522( 3.0 );
            }

            self notify( "trigger_removed" );
            break;
        }
        else if ( istrue( self._id_24C6 ) )
        {
            thread _id_C536( self._id_725C, 1 );
            _id_0A99::_id_D5EA( 0 );
            self notify( "trigger_removed" );
            break;
        }
    }
}

_id_C536( var_0, var_1, var_2 )
{
    self._id_C7EE = undefined;

    if ( isdefined( level._id_C7F4[var_0] ) )
    {
        if ( isdefined( level._id_C7F4[var_0]._id_5430 ) )
            level._id_C7F4[var_0]._id_5430 _id_C538( self );

        level._id_C7F4[var_0] _id_C538( self );
        waitframe;

        if ( isdefined( level._id_C7F4[var_0]._id_5430 ) )
        {
            level._id_C7F4[var_0]._id_5430 _id_C53C();
            level._id_C7F4[var_0]._id_5430 = undefined;
        }

        if ( isdefined( level._id_C7F4[var_0] ) )
            level._id_C7F4[var_0] _id_C53C();

        level._id_C7F4[var_0] = undefined;

        if ( isdefined( var_2 ) )
        {
            self._id_5EC7 = undefined;
            self._id_5EC2 = undefined;
        }
    }
}

_id_C538( var_0 )
{
    self notify( "disabled" );

    if ( isdefined( self._id_43EF ) )
    {
        if ( isdefined( var_0._id_8FE8 ) )
            var_0._id_8FE8 delete();

        self._id_43EF = undefined;
    }

    scripts\mp\_gameobjects::_id_15DF( "none" );
    self notify( "reset" );
}

_id_C53C()
{
    self notify( "death" );

    for ( var_0 = 0; var_0 < self._id_10430.size; var_0++ )
    {
        if ( isdefined( self._id_10430[var_0] ) )
            self._id_10430[var_0] delete();
    }

    if ( !isdefined( self._id_DDB5 ) )
        thread scripts\mp\_gameobjects::_id_479D();
}

_id_C31E( var_0 )
{
    var_1 = var_0 + ( 0, 0, 5 );
    var_2 = level._id_C7F4[self._id_725C]._id_04A1;
    var_2._id_4823 = var_1;
    var_2._id_4140 = var_1;
    var_2.origin = var_1;
    level._id_C7F4[self._id_725C]._id_10430[0].origin = var_1;
    self._id_5EC7 = var_1;
    self._id_8FE8.origin = var_1;
}

_id_C7F8( var_0 )
{
    level endon( "game_ended" );
    self endon( "trigger_removed" );
    var_0 endon( "death" );

    for (;;)
    {
        scripts\engine\_utility::_id_10880( "disconnect", "joined_team" );
        thread _id_C536( self._id_725C, 1, 1 );
    }
}

_id_C7F7( var_0 )
{
    level endon( "game_ended" );
    self endon( "trigger_removed" );
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( "joined_spectators" );

        if ( self.team == "spectator" )
            thread _id_C536( self._id_725C, 1, 1 );
    }
}

_id_AB8E( var_0, var_1 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    while ( !isdefined( self.pers ) )
        waitframe;

    var_2 = scripts\mp\_rank::getscoreinfovalue( var_0 );

    if ( istrue( var_1._id_EAF5 ) )
        var_2 = 0;

    thread scripts\mp\utility\_points::_id_7003( var_0, undefined, var_2 );
}

_id_936D( var_0 )
{
    if ( istrue( level._id_A797 ) )
        var_0._id_A797--;

    if ( isdefined( var_0.pers["rescues"] ) )
    {
        var_0.pers["rescues"]++;
        var_0 _id_07FE::_id_E770( "round", "rescues", var_0.pers["rescues"] );

        switch ( scripts\mp\utility\_game::getgametype() )
        {
            case "sr":
            case "siege":
            case "cyber":
                var_0 scripts\mp\utility\_stats::setextrascore1( var_0.pers["rescues"] );
        }
    }

    var_1 = [];
    var_1[var_1.size] = self._id_103C2;

    if ( isdefined( self._id_103C2 ) )
    {
        level notify( "tr_player_respawned", self._id_103C2 );
        self._id_103C2 thread scripts\mp\_rank::_id_CC00( "revived" );
        self._id_103C2 scripts\mp\utility\_dialog::_id_9137( "revived" );

        if ( !level._id_60BA )
        {
            self._id_103C2 scripts\mp\utility\_player::_id_0BED( 0 );

            if ( istrue( self._id_9075 ) )
                scripts\mp\utility\_stats::incpersstat( "clutchRevives", 1 );

            self._id_103C2 thread _id_C671();
        }

        self._id_103C2._id_C7EE = undefined;
        self._id_103C2._id_0407 = "";
        scripts\cp_mp\challenges::_id_AB7C( var_0, self._id_103C2 );
    }

    var_0 thread _id_AB8E( "reviver", self._id_103C2 );

    if ( !isdefined( var_0._id_C596 ) )
        var_0._id_C596 = [];

    var_0._id_C596[self._id_103C2._id_725C] = 1;
    _id_07CE::_id_C7E1( var_0, self._id_103C2 );
}

_id_936E( var_0 )
{
    if ( isdefined( self._id_103C2 ) )
    {
        self._id_103C2 thread scripts\mp\_hud_message::showsplash( "sr_eliminated" );
        level notify( "sr_player_eliminated", self._id_103C2 );
    }

    var_1 = [];
    var_1[var_1.size] = self._id_103C2;
    scripts\mp\_hud_message::_id_A6B6( "sr_ally_eliminated", "sr_enemy_eliminated", self._id_103C2.team, var_1 );

    if ( isdefined( self._id_103C2 ) )
    {
        if ( !level._id_60BA )
        {
            self._id_103C2 _id_0A99::_id_D5EA( 2 );
            self._id_103C2 thread scripts\mp\_playerlogic::_id_C522( 3.0 );
        }

        self._id_103C2._id_C7EE = undefined;
        self._id_103C2._id_0407 = "hud_status_dead";
    }

    if ( self._id_0073 != var_0 )
        self._id_0073 thread _id_AB8E( "kill_confirmed" );

    var_0 thread _id_AB8E( "kill_confirmed" );
    var_0 scripts\mp\utility\_dialog::_id_9137( "kill_confirmed" );
}

_id_C671()
{
    self._id_1643 = 1;
    scripts\mp\_playerlogic::_id_7DE8( self.team, 1 );
    thread scripts\mp\_playerlogic::_id_1094C( 1 );
}

_id_C7F0( var_0 )
{
    if ( isdefined( var_0.owner ) )
        var_0 = var_0.owner;

    if ( var_0.pers["team"] == self._id_103CC )
    {
        if ( isdefined( self._id_103C2._id_25CA ) )
            self._id_103C2._id_25CA delete();

        var_0 scripts\mp\utility\_stats::incpersstat( "denied", 1 );
        var_0 _id_07FE::_id_E770( "round", "denied", var_0.pers["denied"] );

        if ( istrue( level._id_A790 ) )
            _id_936D( var_0 );
    }
    else if ( level._id_A790 )
    {
        _id_936E( var_0 );
        var_0 _id_0A99::_id_D5EA( 2 );
    }

    var_0 setclientomnvar( "ui_securing", 0 );
    var_0 setclientomnvar( "ui_securing_progress", 0.01 );
    var_0._id_F913 = undefined;
    self._id_103C2 notify( "trigger_removed" );
    self._id_103C2 thread _id_C536( self._id_103C2._id_725C );
}

_id_C7F1( var_0, var_1 )
{
    var_2 = self._id_04A1.owner;
    var_2 scripts\mp\_playerlogic::_id_D496( 1 );

    if ( var_0 scripts\mp\utility\_perk::_hasperk( "specialty_medic" ) )
    {
        var_3 = level._id_C7F4[var_2._id_725C]._id_45CC;
        level._id_C7F4[var_2._id_725C] scripts\mp\_gameobjects::_id_D8D2( var_3 * getdvarfloat( "#x32c934f652434d3aa" ) );
    }

    self._id_04A1 thread _id_0DAD( var_0 );
    var_2._id_C7E9 = var_0;
    var_2 scripts\mp\_playerlogic::_id_D496( 1 );
    level thread scripts\mp\_battlechatter_mp::_id_F759( var_0, "reviving" );

    if ( !istrue( var_1 ) )
        var_0 thread _id_15B3( 0 );

    var_2 scripts\mp\utility\_player::_id_BD21( "teamrevive::reviveTriggerHoldOnUseBegin() Killcam SKIPPED" );
    var_2 notify( "abort_killcam" );
    var_2._id_315D = 1;
    var_2 scripts\mp\utility\_player::_id_0BED( 1 );
    var_4 = var_0 _meth_8132();
    var_5 = _id_6CF3( var_2, var_0 );
    var_6 = var_5.origin;
    var_7 = var_5.angles;
    var_2._id_5EC2 = ( 0, var_7[1], 0 );
    waitframe;
    var_2 scripts\mp\utility\_player::_id_FD26( "spectator" );
    var_2 _id_081A::_id_D512();
    waitframe;

    if ( isdefined( level._id_C7F4[var_2._id_725C]._id_75ED ) )
    {
        if ( scripts\cp_mp\utility\game_utility::_id_89EC() )
            var_8 = "hud_realism_head_reviving";
        else
            var_8 = "hud_icon_cyber_reviving";

        _func_0355( level._id_C7F4[var_2._id_725C]._id_75ED, var_8 );
    }

    var_9 = spawn( "script_model", var_6 );
    var_9 setmodel( "tag_origin" );
    var_9.angles = var_7;
    var_2._id_C7DD = var_9;
    var_2 _meth_805F( var_9, "tag_origin", 1 );
    var_2 thread _id_C7DE();

    if ( scripts\cp_mp\utility\game_utility::_id_8940() )
        var_2 thread _id_19DF();

    var_2 thread _id_CA72();
}

_id_6CF3( var_0, var_1 )
{
    var_2 = level._id_C7F4[var_0._id_725C]._id_4140;
    var_3 = var_2;
    var_4 = vectornormalize( var_1.origin - var_3 );
    var_5 = 2;
    var_6 = 30;
    var_7 = 360 / var_6;
    var_8 = 1;
    var_9 = 1;
    var_10 = 100;
    var_11 = _func_0309( var_4, ( 0, 0, 1 ) );
    var_12 = 0;
    var_13 = undefined;
    var_14 = 0;
    var_15 = var_3;
    var_16 = var_11;

    while ( var_8 < var_7 )
    {
        if ( var_12 )
        {
            var_12 = 0;
            var_13 = anglestoforward( var_11 );
        }
        else
        {
            var_13 = anglestoforward( var_11 + ( 0, scripts\engine\_utility::_id_F082( var_9, var_6, var_6 * -1 ) * var_8, 0 ) );
            var_9 = !var_9;

            if ( var_9 == 1 )
                var_8++;
        }

        var_17 = var_3 + ( 0, 0, 12 );
        var_18 = var_3 + var_13 * var_10 + ( 0, 0, 100 );
        var_19 = scripts\engine\_trace::_id_E409( var_17, var_18, var_5, [ var_1 ] );
        var_20 = 30;
        var_21 = var_19["position"];
        var_22 = 0;

        if ( var_19["fraction"] < 1 )
        {
            var_21 += var_13 * var_5;
            var_22 = 1;
        }

        if ( var_19["fraction"] > 0.99 )
        {
            var_15 = var_21;
            var_16 = vectortoangles( var_13 );
            break;
        }
    }

    var_23 = spawnstruct();
    var_23.origin = var_15;
    var_24 = vectornormalize( var_3 - var_15 );
    var_23.angles = vectortoangles( var_24 );
    return var_23;
}

_id_C7DE( var_0 )
{
    var_1 = self._id_C7DD.origin + anglestoforward( self._id_C7DD.angles ) * 3.0;
    var_2 = self._id_C7DD.origin + anglestoforward( self._id_C7DD.angles ) * 50.0;
    var_3 = scripts\engine\_trace::_id_E409( var_1, var_2, 2.0, undefined )["position"];
    var_4 = level._id_C7F4[self._id_725C]._id_FEE7 / 1000;
    self._id_C7DD _meth_823B( var_3, var_4, var_4 * 0.3, var_4 * 0.3 );
}

_id_19DF()
{
    self notify( "stopNVGOnRevive" );
    self endon( "stopNVGOnRevive" );
    wait 1;
    self _meth_8248( 1 );
}

_id_477E( var_0 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self waittill( "spawned_player" );
    var_0 delete();
}

_id_15B3( var_0 )
{
    scripts\common\utility::_id_1554( var_0 );
    scripts\common\utility::_id_154E( var_0 );
    scripts\mp\utility\_player::_id_1543( var_0 );
    scripts\common\utility::_id_1562( var_0 );
}

_id_A228( var_0, var_1, var_2 )
{
    var_3 = 1.0;
    var_4 = 1.0;
    self _meth_823B( var_0, 1.0, 0.5, 0.5 );
    var_1 = ( -9.5111, var_2.angles[1], 0 );
    self _meth_82A5( var_1, 1.0, 0.5, 0.5 );
}

_id_C7F2( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( self._id_04A1.owner ) )
    {
        var_4 = self._id_04A1.owner;
        var_5 = level._id_C7F4[var_4._id_725C]._id_45CC;
        level._id_C7F4[var_4._id_725C] scripts\mp\_gameobjects::_id_D8D2( var_5 );
        var_4 scripts\mp\_playerlogic::_id_D496( 0 );

        if ( var_2 )
        {
            if ( !isdefined( var_4._id_C7DF ) )
                var_4._id_C7DF = 1;
            else
                var_4._id_C7DF++;

            var_6 = _id_0A8F::_id_6E55( "lastStandReviveHealth" );
            scripts\mp\_analyticslog::_id_977B( var_4, var_6, var_1 );
            var_4 setclientomnvar( "ui_reviver_id", -1 );
            var_4 setclientomnvar( "ui_securing", 0 );
        }
        else
        {
            self._id_04A1 thread _id_0DAE( var_4.team, istrue( level._id_A797 ) );

            if ( scripts\cp_mp\utility\game_utility::_id_89EC() )
                var_7 = "hud_realism_head_revive";
            else
                var_7 = "hud_icon_cyber_revive";

            if ( isdefined( level._id_C7F4[var_4._id_725C]._id_75ED ) )
                _func_0355( level._id_C7F4[var_4._id_725C]._id_75ED, var_7 );

            var_4 scripts\mp\utility\_player::_id_0BED( 0 );
            var_4 scripts\mp\utility\_player::_id_FD26( "spectator" );
            var_4 _meth_8060();
            var_4._id_C7DD delete();

            if ( isdefined( var_4.team ) && var_4.team != "spectator" )
            {
                var_4 _meth_8013( var_4.team, 1 );

                foreach ( var_9 in level.teamnamelist )
                {
                    if ( var_9 != var_4.team )
                        var_4 _meth_8013( var_9, 0 );
                }

                var_4 _meth_8605( var_1 _meth_8130() );
            }
        }
    }

    if ( !istrue( var_3 ) )
        var_1 thread _id_15B3( 1 );

    if ( isplayer( var_1 ) )
    {
        var_1 setclientomnvar( "ui_securing", 0 );
        var_1 setclientomnvar( "ui_securing_progress", 0.01 );
        var_1._id_F913 = undefined;
    }

    if ( var_2 )
    {
        var_1 scripts\mp\utility\_stats::incpersstat( "revives", 1 );

        if ( istrue( var_1._id_9075 ) )
            var_1 scripts\mp\utility\_stats::incpersstat( "clutchRevives", 1 );
    }
}

_id_C7F3( var_0 )
{
    var_0 scripts\mp\_hud_message::_id_DCA2( "MP/PLAYER_ALREADY_BEING_REVIVED" );
}

_id_117E( var_0, var_1, var_2 )
{
    if ( !level._id_EF65 )
        return;

    var_3 = var_0._id_10430[0].origin;
    var_1 endon( "spawned_player" );
    var_1 endon( "disconnect" );
    wait 0.05;
    scripts\mp\utility\_script::waittillslowprocessallowed();

    if ( getdvar( "#x3c7bd43665e01a790" ) == "0" )
        return;

    _id_078F::_id_D593( self._id_8FE7 );

    if ( isdefined( self._id_8FE8 ) )
        self._id_8FE8 delete();

    self notify( "revived_death_icon" );

    if ( !isdefined( var_2 ) || var_2 == "spectator" )
        return;

    self._id_8FE8 = spawn( "script_model", var_3 );
    self._id_8FE8 setmodel( "tag_origin" );
    self._id_8FE8.team = var_2;

    if ( scripts\cp_mp\utility\game_utility::_id_89EC() || level._id_74C4 )
    {
        var_4 = 0;
        var_5 = 500;
        var_6 = 100;
        var_7 = "hud_realism_head_revive";
    }
    else
    {
        var_4 = 1;
        var_5 = 8000;
        var_6 = 100;
        var_7 = "hud_icon_cyber_revive";
    }

    var_0._id_75ED = self._id_8FE8 thread _id_078F::_id_D598( var_2, var_7, undefined, undefined, 0, var_4, var_5, var_6 );

    if ( level._id_DCA1 )
    {
        _func_0356( var_0._id_75ED, "hud_icon_death_hunter_spawn" );

        foreach ( var_9 in level.teamnamelist )
            _func_035E( var_0._id_75ED, var_9 );
    }
}

_id_CA72()
{
    self notify( "end_spawn_zoom" );
    self endon( "end_spawn_zoom" );
    level endon( "game_ended" );
    self waittill( "spawned_player" );
    var_0 = self _meth_8132();
    var_1 = self.angles;
    self _meth_805F( self._id_C7DD, "tag_origin", 1 );
    self._id_C7DD _meth_823B( var_0, 0.25, 0.1, 0.1 );
    self._id_C7DD _meth_82A5( var_1, 0.25, 0.1, 0.1 );
    wait 0.25;
    self visionsetnakedforplayer( "", 0.1 );
    self _meth_8060();
    self._id_C7DD delete();
    level thread scripts\mp\_battlechatter_mp::_id_F759( self, "revived" );
}

_id_B8DB()
{
    var_0 = _func_0153( self );
    var_0._id_0507 = 0;
    var_0._id_050A = 0;
    var_0._id_003B = "left";
    var_0._id_003C = "top";
    var_0._id_03E4 = 1;
    var_0._id_0226 = "fullscreen";
    var_0._id_04E0 = "fullscreen";
    var_0._id_0048 = 1;
    var_0._id_01D6 = 1;
    var_0 _meth_8378( "white", 640, 480 );
    var_0 _meth_80EB( 0.4 );
    var_0._id_0048 = 0.0;
    wait 0.4;
    var_0 _meth_809C();
}

_id_389C()
{
    foreach ( var_1 in level._id_C7F4 )
    {
        var_1 scripts\mp\_gameobjects::_id_15DF( "none" );
        var_1 notify( "reset" );
        _id_078F::_id_D593( var_1._id_8FE7 );

        if ( isdefined( var_1._id_8FE8 ) )
            var_1._id_8FE8 delete();
    }
}

_id_FD67()
{

}

_id_1D27( var_0 )
{
    self._id_83B7 = var_0;

    foreach ( var_2 in level.players )
        _id_19EF( var_2 );
}

_id_19EF( var_0 )
{
    if ( var_0.team == self.ownerteam )
        self._id_10430[0] _meth_83CA( var_0 );
    else
        self._id_10430[0] _meth_847B( var_0 );
}

_id_1085B()
{
    self endon( "disconnect" );
    self endon( "started_spawnPlayer" );
    self endon( "team_eliminated" );
    var_0 = 0;

    for (;;)
    {
        if ( self _meth_841E() )
        {
            while ( self _meth_841E() )
            {
                var_0 += 0.05;

                if ( var_0 >= 1.0 )
                    break;

                wait 0.05;
            }

            if ( var_0 >= 0.5 )
                var_0 += 0.05;
        }

        var_0 = 0;
        wait 0.05;
    }
}
