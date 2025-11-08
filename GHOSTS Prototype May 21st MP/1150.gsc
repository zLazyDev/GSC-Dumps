
_id_21FD()
{
    level._id_4024 = _func_00E3();
    level._id_4024._id_0115 = "left";
    level._id_4024._id_02B5 = "top";
    level._id_4024._id_0020 = "left";
    level._id_4024._id_0021 = "top";
    level._id_4024._id_02D0 = 0;
    level._id_4024._id_02D1 = 0;
    level._id_4024._id_02CD = 0;
    level._id_4024._id_010D = 0;
    level._id_4024._id_0EC2 = [];
    level._id_19C7 = 12;
    level._id_2120["allies"] = _func_00E3();
    level._id_2120["axis"] = _func_00E3();
    level._id_2FC4 = -61;
    level._id_2FC3 = 0;
    level._id_2FBF = 9;
    level._id_2FC2 = 120;
    level._id_2FC1 = -75;
    level._id_2FC0 = 0;
    level._id_2FBE = 0.6;
    level._id_3D91 = 32;
    level._id_3D8E = 14;
    level._id_3D90 = 192;
    level._id_3D8F = 8;
    level._id_3D8D = 1.65;
    level._id_2748 = "BOTTOM";
    level._id_2747 = -90;
    level._id_2746 = 1.6;
}

_id_19C9( var_0 )
{
    self._id_0A99 = self._id_00DB;

    if ( _func_0012( var_0 ) )
        self._id_27DB = _func_0048( var_0, 6.3 );
    else
        self._id_27DB = _func_0048( self._id_00DB * 2, 6.3 );

    self._id_21F9 = 2;
    self._id_2CC3 = 4;
}

_id_19C8( var_0 )
{
    self notify( "fontPulse" );
    self endon( "fontPulse" );
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "joined_team" );
    var_0 endon( "joined_spectators" );
    self _meth_82C4( self._id_21F9 * 0.05 );
    self._id_00DB = self._id_27DB;
    wait( self._id_21F9 * 0.05 );
    self _meth_82C4( self._id_2CC3 * 0.05 );
    self._id_00DB = self._id_0A99;
}
