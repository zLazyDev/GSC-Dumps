
_id_0F79()
{
    if ( _func_001C( "r_reflectionProbeGenerate" ) == "1" )
        level waittill( "eternity" );

    if ( !_func_0012( level._id_1AD2 ) || !level._id_1AD2 )
    {
        [[ level._id_0D97 ]]();
        level._id_1AD2 = 1;
    }
}

_id_0F73()
{
    if ( _func_001C( "r_reflectionProbeGenerate" ) == "1" )
        level waittill( "eternity" );

    self endon( "disconnect" );
    [[ level._id_0D91 ]]();
}

_id_0F75()
{
    self notify( "disconnect" );
    [[ level._id_0D93 ]]();
}

_id_0F74( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    self endon( "disconnect" );
    [[ level._id_0D92 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_0F76( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    self endon( "disconnect" );
    [[ level._id_0D94 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_0F7A( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( _func_0012( self._id_120B ) )
        self [[ self._id_120B ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
    else
        self _meth_8186( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 );
}

_id_0F71()
{
    self endon( "disconnect" );
    [[ level._id_0D8F ]]();
}

_id_0F77( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    self endon( "disconnect" );
    [[ level._id_0D95 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_0F78()
{
    self endon( "disconnect" );
    [[ level._id_0D96 ]]();
}

_id_0F72()
{
    [[ level._id_0D90 ]]();
}

_id_3791()
{
    level._id_2171 = 1;
    level._id_216B = 2;
    level._id_216C = 4;
    level._id_2170 = 8;
    level._id_2175 = 16;
    level._id_2172 = 32;
    level._id_2173 = 64;
    level._id_2174 = 128;
    level._id_216E = 256;
    level._id_216D = 512;
    level._id_216F = 1024;
}

_id_378E()
{
    _id_36A3();
    _id_3791();
}

_id_36A3()
{
    level._id_0D97 = _id_0476::_id_0D8D;
    level._id_0D91 = _id_048A::_id_0D85;
    level._id_0D93 = _id_048A::_id_0D88;
    level._id_0D92 = _id_0470::_id_0D86;
    level._id_0D94 = _id_0470::_id_0D89;
    level._id_0D8F = _id_0476::_id_0D82;
    level._id_0D95 = _id_0470::_id_0D8A;
    level._id_0D96 = _id_048A::_id_0D8C;
    level._id_0D90 = _id_047D::_id_0D83;
}

_id_05C8()
{
    level._id_0D97 = ::_id_0D98;
    level._id_0D91 = ::_id_0D98;
    level._id_0D93 = ::_id_0D98;
    level._id_0D92 = ::_id_0D98;
    level._id_0D94 = ::_id_0D98;
    level._id_0D8F = ::_id_0D98;
    level._id_0D95 = ::_id_0D98;
    level._id_0D96 = ::_id_0D98;
    level._id_0D90 = ::_id_0D98;
    _func_0017( "g_gametype", "dm" );
    _func_0107( 0 );
}

_id_0D98()
{

}
