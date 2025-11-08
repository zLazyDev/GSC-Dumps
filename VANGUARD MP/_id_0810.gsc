
_id_CF0B()
{
    scripts\engine\_scriptable::_id_CF14( ::_id_CF0A );
}

_id_CF0A()
{
    scripts\mp\_flags::levelflagset( "scriptables_ready" );
    scripts\engine\_scriptable::_id_CEC7( ::_id_CF0F );
}

_id_CF0F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 )
{
    var_0 notify( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14 );
}
