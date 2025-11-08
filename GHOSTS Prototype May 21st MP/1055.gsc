
#using_animtree("animated_props");

_id_275E()
{
    if ( !_func_0012( level._id_0851 ) )
        level._id_0851 = [];

    var_0 = "machinery_windmill";

    if ( _id_0362::_id_2447() )
        level._id_0851[var_0]["self.wind"] = %windmill_spin_med;
    else
        level._id_0851[var_0]["self.wind"] = "windmill_spin_med";
}
