
_id_21FD()
{
    level._id_2507 = _id_0496::_id_1E43( "game", "allowkillcam" );
}

_id_2507( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    self endon( "disconnect" );
    self endon( "spawned" );
    level endon( "game_ended" );

    if ( var_0 < 0 || !_func_0012( var_8 ) )
        return;

    if ( _func_001C( "scr_killcam_time" ) == "" )
    {
        if ( var_3 == "artillery_mp" || var_3 == "stealth_bomb_mp" )
            var_11 = ( _func_0020() - var_2 ) / 1000 - var_4 - 0.1;
        else if ( var_3 == "remote_mortar_missile_mp" )
            var_11 = 6.5;
        else if ( level._id_38DE || var_3 == "agent_mp" || var_3 == "guard_dog_mp" )
            var_11 = 4.0;
        else if ( var_3 == "apache_minigun_mp" )
            var_11 = 3.0;
        else if ( var_3 == "javelin_mp" )
            var_11 = 8;
        else if ( _func_006C( var_3, "remotemissile_" ) )
            var_11 = 5;
        else if ( !var_6 || var_6 > 5.0 )
            var_11 = 5.0;
        else if ( var_3 == "frag_grenade_mp" || var_3 == "frag_grenade_short_mp" || var_3 == "semtex_mp" || var_3 == "thermobaric_grenade_mp" || var_3 == "mortar_shell__mp" )
            var_11 = 4.25;
        else
            var_11 = 2.5;
    }
    else
        var_11 = _func_001E( "scr_killcam_time" );

    if ( _func_0012( var_7 ) )
    {
        if ( var_11 > var_7 )
            var_11 = var_7;

        if ( var_11 < 0.05 )
            var_11 = 0.05;
    }

    if ( _func_001C( "scr_killcam_posttime" ) == "" )
        var_12 = 2;
    else
    {
        var_12 = _func_001E( "scr_killcam_posttime" );

        if ( var_12 < 0.05 )
            var_12 = 0.05;
    }

    var_13 = var_11 + var_12;

    if ( _func_0012( var_7 ) && var_13 > var_7 )
    {
        if ( var_7 < 2 )
            return;

        if ( var_7 - var_11 >= 1 )
            var_12 = var_7 - var_11;
        else
        {
            var_12 = 1;
            var_11 = var_7 - 1;
        }

        var_13 = var_11 + var_12;
    }

    self _meth_8131( "ui_killcam_end_milliseconds", 0 );

    if ( _func_00F1( var_8 ) )
        self _meth_8131( "ui_killcam_killedby_id", var_8 _meth_807B() );

    if ( _id_0454::_id_2401( var_3 ) )
    {
        var_14 = _id_0454::_id_1D14( level._id_253B[var_3] );
        self _meth_8131( "ui_killcam_killedby_killstreak", var_14 );
        self _meth_8131( "ui_killcam_killedby_weapon", -1 );
        self _meth_8131( "ui_killcam_killedby_attachment1", -1 );
        self _meth_8131( "ui_killcam_killedby_attachment2", -1 );
        self _meth_8131( "ui_killcam_killedby_attachment3", -1 );
    }
    else
    {
        var_15 = [];
        var_16 = _func_0024( var_3 );

        if ( _func_0012( var_16 ) )
        {
            if ( var_10 == "MOD_MELEE" && !_id_0497::_id_2437( var_3 ) )
                var_16 = "iw6_knifeonly";
            else
                var_16 = _id_0454::_id_3C37( var_16, "_mp" );

            var_17 = _func_00BE( "mp/statsTable.csv", 4, var_16 );
            self _meth_8131( "ui_killcam_killedby_weapon", var_17 );
            self _meth_8131( "ui_killcam_killedby_killstreak", -1 );

            if ( var_16 != "iw6_knifeonly" )
                var_15 = _func_0025( var_3 );
        }
        else
        {
            self _meth_8131( "ui_killcam_killedby_weapon", -1 );
            self _meth_8131( "ui_killcam_killedby_killstreak", -1 );
        }

        for ( var_18 = 0; var_18 < 3; var_18++ )
        {
            if ( _func_0012( var_15[var_18] ) )
            {
                var_19 = _func_00BE( "mp/attachmentTable.csv", 4, _id_0454::_id_41B4( var_15[var_18] ) );
                self _meth_8131( "ui_killcam_killedby_attachment" + ( var_18 + 1 ), var_19 );
                continue;
            }

            self _meth_8131( "ui_killcam_killedby_attachment" + ( var_18 + 1 ), -1 );
        }
    }

    if ( var_6 && !level._id_1ABD || _func_0012( self ) && _func_0012( self._id_0AA1 ) && !level._id_1ABD )
        self _meth_8131( "ui_killcam_text", "skip" );
    else if ( !level._id_1ABD )
        self _meth_8131( "ui_killcam_text", "respawn" );
    else
        self _meth_8131( "ui_killcam_text", "none" );

    var_20 = var_11 + var_4;
    var_21 = _func_0020();
    self notify( "begin_killcam", var_21 );

    if ( !_func_01E9( var_8 ) && _func_0012( var_8 ) )
        var_8 _meth_815C( var_9 );

    _id_0454::_id_410A( "spectator" );
    self._id_0214 = 1;

    if ( _func_01E9( var_8 ) )
        var_0 = var_9 _meth_807B();

    self._id_00E0 = var_0;
    self._id_013E = -1;

    if ( var_1 >= 0 )
    {
        thread _id_36DB( var_1, var_20, var_2 );
        self _meth_8131( "cam_scene_name", "unknown" );
        self _meth_8131( "cam_scene_lead", -1 );
        self _meth_8131( "cam_scene_support", -1 );
    }
    else if ( level._id_38DE )
    {
        self _meth_8131( "cam_scene_name", "final_killcam" );
        self _meth_8131( "cam_scene_lead", var_0 );
        self _meth_8131( "cam_scene_support", var_9 _meth_807B() );
    }
    else
    {
        self _meth_8131( "cam_scene_name", "killcam" );
        self _meth_8131( "cam_scene_lead", var_0 );
        self _meth_8131( "cam_scene_support", -1 );
    }

    self._id_0036 = var_20;
    self._id_250C = var_13;
    self._id_01D1 = var_5;
    self _meth_80CF( "allies", 1 );
    self _meth_80CF( "axis", 1 );
    self _meth_80CF( "freelook", 1 );
    self _meth_80CF( "none", 1 );

    if ( level._id_2A31 )
    {
        var_22 = level._id_3D88;

        for ( var_24 = _func_00B7( var_22 ); _func_0012( var_24 ); var_24 = _func_00B8( var_22, var_24 ) )
        {
            var_23 = var_22[var_24];
            self _meth_80CF( var_23, 1 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    thread _id_16EC();
    wait 0.05;

    if ( !_func_0012( self ) )
        return;

    if ( self._id_0036 < var_20 )
    {

    }

    var_11 = self._id_0036 - 0.05 - var_4;
    var_13 = var_11 + var_12;
    self._id_250C = var_13;

    if ( var_11 <= 0 )
    {
        _id_0454::_id_410A( "dead" );
        _id_0454::_id_0F3D();
        self notify( "killcam_ended" );
        return;
    }

    self _meth_8131( "ui_killcam_end_milliseconds", _func_0045( var_13 * 1000 ) + _func_0020() );

    if ( level._id_38DE )
        thread _id_14C8( var_11, var_1 );

    self._id_2507 = 1;

    if ( _func_0012( self._id_0AA1 ) && !level._id_1ABD )
        self._id_0AA2 = _func_0020();

    thread _id_3A36();
    self._id_3917 = 0;

    if ( !level._id_38DE )
        thread _id_4353( var_6 );
    else
        self notify( "showing_final_killcam" );

    thread _id_16F9();
    _id_43AB();

    if ( level._id_38DE )
    {
        thread _id_048A::_id_3A37();
        return;
    }

    thread _id_0D7B( var_21 );
    thread _id_2508( 1 );
}

_id_14C8( var_0, var_1 )
{
    if ( _func_0012( level._id_1503 ) )
        return;

    level._id_1503 = 1;
    var_2 = var_1 < 0 && _func_001D( "cg_cinematicCameraEnabled", 1 ) > 0;

    if ( var_2 )
    {
        wait 1.125;
        var_0 -= 1.125;
        wait 0.45;
        var_0 -= 0.45;
        _func_003A( 1.0, 0.25, 0 );
        wait 0.5;
        var_0 -= 0.5;
        _func_003A( 0.25, 1.0, 0 );
    }

    var_3 = var_0;

    if ( var_3 > 1.0 )
    {
        var_3 = 1.0;
        wait( var_0 - 1.0 );
    }

    _func_003A( 1.0, 0.25, var_3 );
    wait( var_3 + 0.5 );
    _func_003A( 0.25, 1, 1.0 );
    level._id_1503 = undefined;
}

_id_0D7B( var_0 )
{
    var_1 = _func_0045( _func_0020() - var_0 );
    _id_0454::_id_21D3( "killcamtimewatched", var_1 );
}

_id_43AB()
{
    self endon( "abort_killcam" );
    wait( self._id_250C - 0.05 );
}

_id_36DB( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self endon( "killcam_ended" );
    var_3 = _func_0020() - var_1 * 1000;

    if ( var_2 > var_3 )
    {
        wait 0.05;
        var_1 = self._id_0036;
        var_3 = _func_0020() - var_1 * 1000;

        if ( var_2 > var_3 )
            wait( ( var_2 - var_3 ) / 1000 );
    }

    self._id_013E = var_0;
}

_id_4353( var_0 )
{
    self endon( "disconnect" );
    self endon( "killcam_ended" );

    while ( self _meth_8105() )
        wait 0.05;

    while ( !self _meth_8105() )
        wait 0.05;

    self._id_3917 = 1;

    if ( !_id_0454::_id_27B1() )
        _id_0454::_id_21D3( "killcamskipped", 1 );

    if ( var_0 <= 0 )
        _id_0454::_id_0F41( "kc_info" );

    self notify( "abort_killcam" );
}

_id_16F9()
{
    self endon( "disconnect" );
    self endon( "killcam_ended" );

    for (;;)
    {
        if ( self._id_0036 <= 0 )
            break;

        wait 0.05;
    }

    self notify( "abort_killcam" );
}

_id_3A36()
{
    self endon( "disconnect" );
    self endon( "killcam_ended" );
    self waittill( "spawned" );
    thread _id_2508( 0 );
}

_id_16EC()
{
    self endon( "disconnect" );
    self endon( "killcam_ended" );
    level waittill( "game_ended" );
    thread _id_2508( 1 );
}

_id_2508( var_0 )
{
    self _meth_8131( "ui_killcam_end_milliseconds", 0 );
    self._id_2507 = undefined;

    if ( !level._id_1ABD )
        _id_0454::_id_0F41( "kc_info" );

    thread _id_0494::_id_3739();
    self notify( "killcam_ended" );

    if ( !var_0 )
        return;

    _id_0454::_id_410A( "dead" );
    _id_0454::_id_0F3D();
}

_id_0DC4()
{
    self._id_0DC2 = 0;
    thread _id_0DC5( ::_id_0DC8, ::_id_0DC3 );
}

_id_0DC8()
{
    return self _meth_8105();
}

_id_0DC6()
{
    return self _meth_80E9();
}

_id_0DC3()
{
    self._id_0DC2 = 1;
}

_id_0DC7()
{
    self._id_0DC2 = 1;
    self._id_43C7 = 1;
}

_id_0DC5( var_0, var_1 )
{
    self endon( "death_delay_finished" );
    self endon( "disconnect" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !self [[ var_0 ]]() )
        {
            wait 0.05;
            continue;
        }

        var_2 = 0;

        while ( self [[ var_0 ]]() )
        {
            var_2 += 0.05;
            wait 0.05;
        }

        if ( var_2 >= 0.5 )
            continue;

        var_2 = 0;

        while ( !self [[ var_0 ]]() && var_2 < 0.5 )
        {
            var_2 += 0.05;
            wait 0.05;
        }

        if ( var_2 >= 0.5 )
            continue;

        self [[ var_1 ]]();
        return;
    }
}
