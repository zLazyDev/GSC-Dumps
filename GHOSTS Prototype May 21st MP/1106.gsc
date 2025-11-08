
_id_21FD()
{
    level thread _id_2C54();
    level thread _id_2C57();
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_0FEA = _func_0020();
        var_0._id_3D71 = [];
        var_0 thread _id_2C79();
        var_0 thread _id_2C12();
    }
}

_id_2C57()
{
    for (;;)
    {
        level waittill( "disconnected", var_0 );
        var_0._id_3D71 = [];
    }
}

_id_2C79()
{
    level endon( "game_ended" );
    self endon( "disconnected" );

    for (;;)
        self waittill( "weapon_fired" );
}

_id_2C12()
{
    level endon( "game_ended" );
    self endon( "disconnected" );

    for (;;)
        self waittill( "death" );
}
