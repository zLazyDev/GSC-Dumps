
_id_275E()
{

}

_id_3B7F()
{
    thread _id_296E();
}

_id_3C0D( var_0 )
{
    self notify( "stop_monitoring_flash" );
}

_id_1983( var_0 )
{
    self endon( "stop_monitoring_flash" );
    self endon( "flash_rumble_loop" );
    self notify( "flash_rumble_loop" );
    var_1 = _func_0020() + var_0 * 1000;

    while ( _func_0020() < var_1 )
    {
        self _meth_8028( "damage_heavy" );
        wait 0.05;
    }
}

_id_296E()
{
    self endon( "disconnect" );
    self notify( "monitorFlash" );
    self endon( "monitorFlash" );
    self._id_1979 = 0;
    var_0 = 1;

    for (;;)
    {
        self waittill( "flashbang", var_1, var_2, var_3, var_4, var_5, var_6 );

        if ( !_func_00E5( self ) )
            break;

        if ( _func_0012( self._id_4196 ) )
            continue;

        if ( _func_0012( self._id_01AB ) && _func_0012( var_4 ) && var_4 == self._id_01AB )
            continue;

        if ( !_func_0012( var_6 ) )
            var_6 = 0;

        var_7 = 0;
        var_8 = 1;
        var_3 = 1;
        var_9 = var_2 * var_3 * var_0;
        var_9 += var_6;
        var_9 = _id_04CA::applystunresistence( var_9 );

        if ( var_9 < 0.25 )
            continue;

        var_10 = undefined;

        if ( var_9 > 2 )
            var_10 = 0.75;
        else
            var_10 = 0.25;

        if ( level._id_3D7E && _func_0012( var_4 ) && _func_0012( var_4._id_01BC["team"] ) && var_4._id_01BC["team"] == self._id_01BC["team"] && var_4 != self )
        {
            if ( level._id_1A35 == 0 )
                continue;
            else if ( level._id_1A35 == 1 )
            {

            }
            else if ( level._id_1A35 == 2 )
            {
                var_9 *= 0.5;
                var_10 *= 0.5;
                var_8 = 0;
                var_7 = 1;
            }
            else if ( level._id_1A35 == 3 )
            {
                var_9 *= 0.5;
                var_10 *= 0.5;
                var_7 = 1;
            }
        }
        else if ( _func_0012( var_4 ) )
        {
            var_4 notify( "flash_hit" );

            if ( var_4 != self )
                var_4 _id_0485::_id_2FF7( "ch_indecentexposure" );
        }

        if ( var_8 && _func_0012( self ) )
        {
            thread _id_08BE( var_9, var_10 );

            if ( _func_0012( var_4 ) && var_4 != self )
            {
                var_4 thread _id_0471::_id_40C6( "flash" );
                var_11 = self;

                if ( _func_00F1( var_4 ) && var_4 _meth_80B1( "specialty_paint" ) && var_4 _id_0454::_id_0536( "specialty_paint" ) )
                {
                    if ( !var_11 _id_04CA::_id_241C() )
                        var_4 _id_0485::_id_2FF7( "ch_paint_pro" );

                    var_11 thread _id_04CA::_id_3703();
                }
                else if ( _func_00F1( var_4 ) && var_4 _meth_80F3() == "killstreak_odin_support_mp" )
                    var_11 thread _id_04CA::_id_3703();
            }
        }

        if ( var_7 && _func_0012( var_4 ) )
            var_4 thread _id_08BE( var_9, var_10 );
    }
}

_id_08BE( var_0, var_1 )
{
    if ( !_func_0012( self._id_1977 ) || var_0 > self._id_1977 )
        self._id_1977 = var_0;

    if ( !_func_0012( self._id_1982 ) || var_1 > self._id_1982 )
        self._id_1982 = var_1;

    wait 0.05;

    if ( _func_0012( self._id_1977 ) )
    {
        self _meth_8070( "flashbang_mp", self._id_1977 );
        self._id_1979 = _func_0020() + self._id_1977 * 1000;
    }

    if ( _func_0012( self._id_1982 ) )
        thread _id_1983( self._id_1982 );

    self._id_1977 = undefined;
    self._id_1982 = undefined;
}

_id_23D0()
{
    return _func_0012( self._id_1979 ) && _func_0020() < self._id_1979;
}
