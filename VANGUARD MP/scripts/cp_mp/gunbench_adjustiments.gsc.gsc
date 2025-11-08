
lui_update_gunbench()
{
    self endon( "disconnect" );

    for (;;)
        self waittill( "luinotifyserver", var_0, var_1 );
}

gunbench_startup()
{
    level.primaryammo = _func_0096( "ammo_box_primary", "targetname" );

    if ( isdefined( level.primaryammo ) )
        level.primaryammo _meth_81A5();

    level.secondaryammo = _func_0096( "ammo_box_secondary", "targetname" );

    if ( isdefined( level.secondaryammo ) )
        level.secondaryammo _meth_81A5();
}
