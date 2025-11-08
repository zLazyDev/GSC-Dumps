
init()
{
    level._id_0BCC["helmet_pop"] = _func_013A( "vfx/iw7/core/human/helmet_sdf_army_split.vfx" );
}

_id_C4CC( var_0, var_1 )
{
    self notify( "remove_headgear" );
    self._id_756C = undefined;
}

_id_CA3F( var_0, var_1 )
{
    self endon( "death_or_disconnect" );
    self endon( "remove_headgear" );
    self._id_756C = 1;
    self waittill( "headgear_save" );
    self._id_756C = 0;

    if ( var_0 != "" )
        scripts\mp\_equipment::_id_D543( var_0, 0 );

    _id_CA40();
}

_id_CA40()
{
    _func_019B( level._id_0BCC["helmet_pop"], self, "j_head" );
    self _meth_809D( self._id_7611, "" );
    self _meth_8525( self._id_25E5, self._id_20C6 );
    self._id_7611 = self._id_20C6;
    self _meth_801F( self._id_20C6, "", 1 );
}

_id_69C0()
{
    return 0.1;
}

_id_6B3A()
{
    return 20;
}
