
#using_animtree("animated_props");

_id_275E()
{
    if ( !_func_0012( level._id_0851 ) )
        level._id_0851 = [];

    var_0 = "accessories_windsock_large";

    if ( _id_0362::_id_2447() )
        level._id_0851[var_0]["self.wind"] = %windsock_large_wind_medium;
    else
        level._id_0851[var_0]["self.wind"] = "windsock_large_wind_medium";
}
