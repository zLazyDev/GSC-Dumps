
_id_21FD()
{
    level._id_3AB2 = _func_0130();
    _id_0454::_id_35E5();
    level._id_2C49 = _func_001D( "onlinegame" );
    level._id_30C3 = !level._id_2C49 || !_func_001D( "xblive_privatematch" );
    level._id_01F0 = _func_006F( _func_001C( "mapname" ) );
    level._id_1AD1 = _func_006F( _func_001C( "g_gametype" ) );
    level._id_3D88 = [ "axis", "allies" ];
    level._id_2CB8["allies"] = "axis";
    level._id_2CB8["axis"] = "allies";
    level._id_2A31 = 0;
    level._id_3D7E = 0;
    level._id_2B9A = 0;
    level._id_16F4 = 1;
    level._id_38DE = 0;
    level._id_3E0D = _func_001D( "scr_tispawndelay" );

    if ( !_func_0012( level._id_4007 ) )
        _id_0496::_id_21FD();

    level._id_1F6E = "halftime";
    level._id_1F6D = &"MP_SWITCHING_SIDES";
    level._id_25E8 = 0;
    level._id_43E2 = "none";
    level._id_25C8 = 0;
    level._id_2DB1["allies"] = [];
    level._id_2DB1["axis"] = [];
    level._id_2DB1["all"] = [];
    level._id_2F72 = 5.0;
    level._id_2EF4 = [];
    _id_313A();
    level._id_1A6F = _func_007D( "fx/fire/jet_afterburner" );
    level._id_1A70 = _func_007D( "fx/smoke/jet_contrail" );

    if ( _id_0454::_id_27B1() )
    {
        var_0 = " LB_MAP_" + _func_001C( "ui_mapname" );
        var_1 = " LB_GM_" + level._id_1AD1;

        if ( _func_001D( "g_hardcore" ) )
            var_1 += "_HC";

        _func_007C( "LB_GB_TOTALXP_AT LB_GB_TOTALXP_LT LB_GB_WINS_AT LB_GB_WINS_LT LB_GB_KILLS_AT LB_GB_KILLS_LT LB_GB_ACCURACY_AT LB_ACCOLADES" + var_1 + var_0 );
    }

    level._id_3D80["allies"] = 0;
    level._id_3D80["axis"] = 0;
    level._id_3D80["spectator"] = 0;
    level._id_07B1["allies"] = 0;
    level._id_07B1["axis"] = 0;
    level._id_07B1["spectator"] = 0;
    level._id_26B4["allies"] = 0;
    level._id_26B4["axis"] = 0;
    level._id_2C1F = [];
    level._id_1FEE["allies"] = 0;
    level._id_1FEE["axis"] = 0;
    var_2 = 9;
    _id_2255( var_2 );
}

_id_2255( var_0 )
{
    for ( var_1 = 0; var_1 < var_0; var_1++ )
    {
        var_2 = "team_" + var_1;
        level._id_2DB1[var_2] = [];
        level._id_3D80[var_2] = 0;
        level._id_07B1[var_2] = 0;
        level._id_26B4[var_2] = 0;
        level._id_1FEE[var_2] = 0;
    }
}

_id_313A()
{
    _func_0017( "ui_bomb_timer", 0 );

    if ( _func_001C( "r_reflectionProbeGenerate" ) != "1" )
        _func_0015( "ui_nuke_end_milliseconds", 0 );

    _func_0017( "ui_danger_team", "" );
    _func_0017( "ui_inhostmigration", 0 );
    _func_0017( "ui_inprematch", 0 );
    _func_0017( "ui_override_halftime", 0 );
    _func_0017( "camera_thirdPerson", _func_001D( "scr_thirdPerson" ) );
}

_id_378E()
{
    level._id_2C7A = ::_id_2C7A;
    level._id_1DE3 = ::_id_0B18;
    level._id_2C66 = ::_id_0B18;
    level._id_2C5F = ::_id_0B18;
    level._id_2C6F = _id_0476::_id_12C3;
    level._id_2C42 = _id_0476::_id_12C1;
    level._id_2C11 = _id_0476::_id_12C0;
    level._id_2C4F = _id_0476::_id_12C2;
    level._id_2C5D = ::_id_0B18;
    level._id_2C69 = ::_id_0B18;
    level._id_2C59 = ::_id_0B18;
}

_id_0B18( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{

}

_id_3DB0()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        wait 10.0;
        var_0 = _func_00E3();
        var_0._id_3E12 = &"MP_CHALLENGE_COMPLETED";
        var_0._id_2B51 = "wheee";
        var_0._id_39BB = "mp_challenge_complete";
        thread _id_047F::_id_2B49( var_0 );
    }
}

_id_3DB1()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        wait 3.0;
        var_0 = _func_003B( 6 );

        for ( var_1 = 0; var_1 < var_0; var_1++ )
        {
            _func_00DD( var_0 );
            self _meth_8070( "frag_grenade_mp", 0.2 );
            wait 0.1;
        }
    }
}

_id_2C7A( var_0 )
{
    thread _id_048D::_id_1EAD( var_0 );
}

_id_129A( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 50; var_2++ )
        wait 0.05;
}
