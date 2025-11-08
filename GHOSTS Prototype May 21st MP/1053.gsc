
#using_animtree("animated_props");

_id_275E()
{
    if ( !_func_0012( level._id_0851 ) )
        level._id_0851 = [];

    var_0 = "oil_pump_jack01";

    if ( _id_0362::_id_2447() )
        level._id_0851[var_0]["operate"] = %oilpump_pump01;
    else
        level._id_0851[var_0]["operate"] = "oilpump_pump01";
}
