
_id_21FD()
{
    level thread _id_2C54();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_1 = var_0 _meth_80B6( "cardIcon" );
        var_2 = _func_00BB( "mp/cardIconTable.csv", var_1, 0 );
        var_0 _meth_80D9( var_2 );
        var_3 = var_0 _meth_80B6( "cardTitle" );
        var_4 = _func_00BB( "mp/cardTitleTable.csv", var_3, 0 );
        var_0 _meth_80D8( var_4 );
        var_5 = var_0 _meth_80B6( "cardNameplate" );
        var_0 _meth_80DA( var_5 );
    }
}
