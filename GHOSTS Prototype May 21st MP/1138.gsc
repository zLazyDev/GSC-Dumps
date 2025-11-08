
_id_21FD()
{
    if ( !level._id_3D7E )
        return;

    _func_0077( "headicon_dead" );
    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_357E = [];
    }
}

_id_40C8()
{

}

_id_067B( var_0, var_1, var_2, var_3 )
{
    if ( !level._id_3D7E )
        return;

    var_4 = var_0._id_01A8;
    var_1 endon( "spawned_player" );
    var_1 endon( "disconnect" );
    wait 0.05;
    _id_0454::_id_43B0();

    if ( _func_001C( "ui_hud_showdeathicons" ) == "0" )
        return;

    if ( level._id_1FB0 )
        return;

    if ( _func_0012( self._id_2595 ) )
        self._id_2595 _meth_82C1();

    var_5 = _func_00EF( var_2 );
    var_5._id_02D0 = var_4[0];
    var_5._id_02D1 = var_4[1];
    var_5._id_02D2 = var_4[2] + 54;
    var_5._id_0028 = 0.61;
    var_5._id_0035 = 1;

    if ( level._id_3AB2 )
        var_5 _meth_82AD( "headicon_dead", 14, 14 );
    else
        var_5 _meth_82AD( "headicon_dead", 7, 7 );

    var_5 _meth_82B9( 0 );
    self._id_2595 = var_5;
    var_5 thread _id_1388( var_3 );
}

_id_1388( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    self _meth_82BD( 1.0 );
    self._id_0028 = 0;
    wait 1.0;
    self _meth_82C1();
}
