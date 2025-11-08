
init()
{
    level._id_0BCC["serum"] = _func_013A( "vfx/s4/equipment/vfx_xserum_scrn.vfx" );
}

_id_AAD0( var_0, var_1 )
{
    self notify( "serum_finished" );
}

_id_AACE( var_0, var_1, var_2 )
{
    useserum();
}

useserum()
{
    self endon( "disconnect" );
    self setclientomnvar( "ui_health_regen_hud", 1 );
    _func_019C( level._id_0BCC["serum"], self, "tag_origin", self );
    thread watchspeedboost();
    thread watchunset();
}

watchspeedboost()
{
    self endon( "death_or_disconnect" );
    self endon( "serum_finished" );
    self._id_A25F += 2.5;
    scripts\mp\_weapons::_id_FCCC();
    wait 5;
    self notify( "serum_finished" );
}

watchunset()
{
    scripts\engine\_utility::_id_10880( "death_or_disconnect", "serum_finished" );
    removeserum();
}

removeserum()
{
    self._id_A25F = max( 1, self._id_A25F - 2.5 );
    scripts\mp\_weapons::_id_FCCC();
}
