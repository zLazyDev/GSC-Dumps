
init()
{
    level._id_F923 = spawnstruct();
    level._id_F923._id_0226 = "left";
    level._id_F923._id_04E0 = "top";
    level._id_F923._id_003B = "left";
    level._id_F923._id_003C = "top";
    level._id_F923._id_0507 = 0;
    level._id_F923._id_050A = 0;
    level._id_F923._id_0504 = 0;
    level._id_F923._id_021B = 0;
    level._id_F923._id_357B = [];
    level._id_5E2F = 12;
    level._id_7B25["allies"] = spawnstruct();
    level._id_7B25["axis"] = spawnstruct();
    level._id_BCDC = -61;
    level._id_BCDB = 0;
    level._id_BCD7 = 9;
    level._id_BCDA = 120;
    level._id_BCD9 = -75;
    level._id_BCD8 = 0;
    level._id_BCD6 = 1.2;
    level._id_EF99 = 32;
    level._id_EF96 = 14;
    level._id_EF98 = 192;
    level._id_EF97 = 8;
    level._id_EF95 = 1.65;
    level._id_98CA = "BOTTOM";
    level._id_98C9 = -155;
    level._id_98C8 = 1.6;
}

_id_5E31( var_0 )
{
    self._id_22B8 = self._id_01CB;

    if ( isdefined( var_0 ) )
        self._id_9C72 = _func_0149( var_0, 6.3 );
    else
        self._id_9C72 = _func_0149( self._id_01CB * 2, 6.3 );

    self._id_7EAA = 2;
    self._id_ACAE = 4;
}

_id_5E30( var_0 )
{
    self notify( "fontPulse" );
    self endon( "fontPulse" );
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 endon( "joined_team" );
    var_0 endon( "joined_spectators" );
    self _meth_8070( self._id_7EAA * 0.05 );
    self._id_01CB = self._id_9C72;
    wait(self._id_7EAA * 0.05);
    self _meth_8070( self._id_ACAE * 0.05 );
    self._id_01CB = self._id_22B8;
}
