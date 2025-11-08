
_id_307A()
{
    var_0 = _func_00E0( "radiation", "targetname" );

    if ( var_0.size > 0 )
    {
        var_1 = var_0;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            var_2 thread _id_035E::_id_3F1B( ::_id_2ED3, ::_id_2EE5 );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        thread _id_2C54();
    }
}

_id_2C54()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0._id_2B77 = 0;
    }
}

_id_2ED3( var_0 )
{
    self._id_2B77++;

    if ( self._id_2B77 == 1 )
        _id_307C();
}

_id_2EE5( var_0 )
{
    self._id_2B77--;

    if ( self._id_2B77 != 0 )
        return;

    self._id_2F53 = 0;
    self notify( "leftTrigger" );

    if ( _func_0012( self._id_307D ) )
        self._id_307D _id_185E( 0.1, 0 );
}

_id_39D4( var_0 )
{
    _id_0362::_id_435E( "death", "leftTrigger" );
    self _meth_8026();
}

_id_307C()
{
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "leftTrigger" );
    self._id_2F53 = 0;
    thread _id_39D4( self );

    for (;;)
    {
        self._id_2F53++;

        switch ( self._id_2F53 )
        {
            case 1:
                self._id_307E = "item_geigercouner_level2";
                self _meth_82DE( self._id_307E );
                self _meth_8079( 1, self._id_01A8 );
                break;
            case 3:
                self _meth_8070( "mp_radiation_low", 4 );
                self._id_307E = "item_geigercouner_level3";
                self _meth_8026();
                self _meth_82DE( self._id_307E );
                self _meth_8079( 3, self._id_01A8 );
                _id_1567( 15 );
                break;
            case 4:
                self _meth_8070( "mp_radiation_med", 5 );
                self._id_307E = "item_geigercouner_level3";
                self _meth_8026();
                self _meth_82DE( self._id_307E );
                self _meth_8079( 15, self._id_01A8 );
                thread _id_0B17();
                _id_1567( 25 );
                break;
            case 6:
                self _meth_8070( "mp_radiation_high", 5 );
                self._id_307E = "item_geigercouner_level4";
                self _meth_8026();
                self _meth_82DE( self._id_307E );
                self _meth_8079( 75, self._id_01A8 );
                _id_1567( 45 );
                break;
            case 8:
                self _meth_8070( "mp_radiation_high", 5 );
                self._id_307E = "item_geigercouner_level4";
                self _meth_8026();
                self _meth_82DE( self._id_307E );
                self _meth_8079( 127, self._id_01A8 );
                _id_1567( 175 );
                break;
        }

        wait 1;
    }

    wait 5;
}

_id_0B17()
{
    self endon( "disconnect" );
    self endon( "game_ended" );
    self endon( "death" );
    self endon( "leftTrigger" );

    if ( !_func_0012( self._id_307D ) )
    {
        self._id_307D = _func_00EE( self );
        self._id_307D._id_02D0 = 0;
        self._id_307D._id_02D1 = 0;
        self._id_307D _meth_82AD( "black", 640, 480 );
        self._id_307D._id_0020 = "left";
        self._id_307D._id_0021 = "top";
        self._id_307D._id_0115 = "fullscreen";
        self._id_307D._id_02B5 = "fullscreen";
        self._id_307D._id_0028 = 0;
    }

    var_0 = 1;
    var_1 = 2;
    var_2 = 0.25;
    var_3 = 1;
    var_4 = 5;
    var_5 = 100;
    var_6 = 0;

    for (;;)
    {
        while ( self._id_2F53 > 1 )
        {
            var_7 = var_5 - var_4;
            var_6 = ( self._id_2F53 - var_4 ) / var_7;

            if ( var_6 < 0 )
                var_6 = 0;
            else if ( var_6 > 1 )
                var_6 = 1;

            var_8 = var_1 - var_0;
            var_9 = var_0 + var_8 * ( 1 - var_6 );
            var_10 = var_3 - var_2;
            var_11 = var_2 + var_10 * var_6;
            var_12 = var_6 * 0.5;

            if ( var_6 == 1 )
                break;

            var_13 = var_9 / 2;
            self._id_307D _id_185D( var_13, var_11 );
            self._id_307D _id_185E( var_13, var_12 );
            wait( var_6 * 0.5 );
        }

        if ( var_6 == 1 )
            break;

        if ( self._id_307D._id_0028 != 0 )
            self._id_307D _id_185E( 1, 0 );

        wait 0.05;
    }

    self._id_307D _id_185D( 2, 0 );
}

_id_1567( var_0 )
{
    self thread [[ level._id_0D92 ]]( self, self, var_0, 0, "MOD_SUICIDE", "claymore_mp", self._id_01A8, ( 0, 0, 0 ) - self._id_01A8, "none", 0 );
}

_id_185D( var_0, var_1 )
{
    self _meth_82BD( var_0 );
    self._id_0028 = var_1;
    wait( var_0 );
}

_id_185E( var_0, var_1 )
{
    self _meth_82BD( var_0 );
    self._id_0028 = var_1;
    wait( var_0 );
}
