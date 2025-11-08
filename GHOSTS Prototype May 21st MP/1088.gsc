
_id_21FD()
{
    if ( _func_0012( level._id_229E ) )
        return;

    level._id_229E = 1;

    if ( level._id_2A31 )
    {
        var_0 = level._id_3D88;

        for ( var_3 = _func_00B7( var_0 ); _func_0012( var_3 ); var_3 = _func_00B8( var_0, var_3 ) )
        {
            var_1 = var_0[var_3];
            var_2 = "entity_headicon_" + var_1;
            game[var_2] = _id_0495::_id_29FA( var_1 );
            _func_0077( game[var_2] );
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }
    else
    {
        game["entity_headicon_allies"] = _id_0495::_id_1E24( "allies" );
        game["entity_headicon_axis"] = _id_0495::_id_1E24( "axis" );
        _func_0077( game["entity_headicon_allies"] );
        _func_0077( game["entity_headicon_axis"] );
    }
}

_id_36CD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( _id_0454::_id_23DA( var_0 ) && !_func_00F1( var_0 ) )
        return;

    if ( !_func_0012( self._id_1772 ) )
        self._id_1772 = [];

    if ( !_func_0012( var_5 ) )
        var_5 = 1;

    if ( !_func_0012( var_6 ) )
        var_6 = 0.05;

    if ( !_func_0012( var_7 ) )
        var_7 = 1;

    if ( !_func_0012( var_8 ) )
        var_8 = 1;

    if ( !_func_0012( var_9 ) )
        var_9 = 0;

    if ( !_func_0012( var_10 ) )
        var_10 = 1;

    if ( !_func_00F1( var_0 ) && var_0 == "none" )
    {
        var_11 = self._id_1772;

        for ( var_13 = _func_00B7( var_11 ); _func_0012( var_13 ); var_13 = _func_00B8( var_11, var_13 ) )
        {
            var_12 = var_11[var_13];

            if ( _func_0012( var_12 ) )
                var_12 _meth_82C1();

            self._id_1772[var_13] = undefined;
        }

        __asm_var_clear( 2 )
    }
    else
    {
        if ( _func_00F1( var_0 ) )
        {
            if ( _func_0012( self._id_1772[var_0._id_1F28] ) )
            {
                self._id_1772[var_0._id_1F28] _meth_82C1();
                self._id_1772[var_0._id_1F28] = undefined;
            }

            if ( var_1 == "" )
                return;

            if ( _func_0012( self._id_1772[var_0._id_0278] ) )
            {
                self._id_1772[var_0._id_0278] _meth_82C1();
                self._id_1772[var_0._id_0278] = undefined;
            }

            var_12 = _func_00EE( var_0 );
            self._id_1772[var_0._id_1F28] = var_12;
        }
        else
        {
            if ( _func_0012( self._id_1772[var_0] ) )
            {
                self._id_1772[var_0] _meth_82C1();
                self._id_1772[var_0] = undefined;
            }

            if ( var_1 == "" )
                return;

            var_14 = self._id_1772;

            for ( var_13 = _func_00B7( var_14 ); _func_0012( var_13 ); var_13 = _func_00B8( var_14, var_13 ) )
            {
                var_15 = var_14[var_13];

                if ( var_13 == "axis" || var_13 == "allies" )
                    continue;

                var_16 = _id_0454::_id_1D9B( var_13 );

                if ( var_16._id_0278 == var_0 )
                {
                    self._id_1772[var_13] _meth_82C1();
                    self._id_1772[var_13] = undefined;
                }
            }

            __asm_var_clear( 3 )
            var_12 = _func_00EF( var_0 );
            self._id_1772[var_0] = var_12;
        }

        if ( !_func_0012( var_3 ) || !_func_0012( var_4 ) )
        {
            var_3 = 10;
            var_4 = 10;
        }

        var_12._id_0035 = var_5;
        var_12._id_02D0 = self._id_01A8[0] + var_2[0];
        var_12._id_02D1 = self._id_01A8[1] + var_2[1];
        var_12._id_02D2 = self._id_01A8[2] + var_2[2];
        var_12._id_0028 = 0.85;
        var_12 _meth_82AD( var_1, var_3, var_4 );
        var_12 _meth_82B9( var_7, var_8, var_9, var_10 );
        var_12 thread _id_24E9( self, var_2, var_6 );
        thread _id_1385();

        if ( _func_00F1( var_0 ) )
            var_12 thread _id_1386( var_0 );

        if ( _func_00F1( self ) )
            var_12 thread _id_1386( self );
    }
}

_id_1386( var_0 )
{
    self endon( "death" );
    var_0 waittill( "disconnect" );
    self _meth_82C1();
}

_id_1385()
{
    self notify( "destroyIconsOnDeath" );
    self endon( "destroyIconsOnDeath" );
    self waittill( "death" );
    var_0 = self._id_1772;

    for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];

        if ( !_func_0012( var_1 ) )
            continue;

        var_1 _meth_82C1();
    }

    __asm_var_clear( 2 )
}

_id_24E9( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    if ( _func_0012( var_0._id_0061 ) )
        self _meth_83B1( var_0, var_1 );

    for (;;)
    {
        if ( !_func_0012( var_0 ) )
            return;

        if ( !_func_0012( var_0._id_0061 ) )
        {
            var_3 = var_0._id_01A8;
            self._id_02D0 = var_3[0] + var_1[0];
            self._id_02D1 = var_3[1] + var_1[1];
            self._id_02D2 = var_3[2] + var_1[2];
        }

        if ( var_2 > 0.05 )
        {
            self._id_0028 = 0.85;
            self _meth_82BD( var_2 );
            self._id_0028 = 0;
        }

        wait( var_2 );
    }
}

_id_3749( var_0, var_1 )
{
    if ( !level._id_3D7E )
        return;

    if ( !_func_0012( self._id_1773 ) )
    {
        self._id_1773 = "none";
        self._id_176F = undefined;
    }

    var_2 = game["entity_headicon_" + var_0];
    self._id_1773 = var_0;

    if ( _func_0012( var_1 ) )
        self._id_1770 = var_1;
    else
        self._id_1770 = ( 0, 0, 0 );

    self notify( "kill_entity_headicon_thread" );

    if ( var_0 == "none" )
    {
        if ( _func_0012( self._id_176F ) )
            self._id_176F _meth_82C1();

        return;
    }

    var_3 = _func_00EF( var_0 );
    var_3._id_0035 = 1;
    var_3._id_02D0 = self._id_01A8[0] + self._id_1770[0];
    var_3._id_02D1 = self._id_01A8[1] + self._id_1770[1];
    var_3._id_02D2 = self._id_01A8[2] + self._id_1770[2];
    var_3._id_0028 = 0.8;
    var_3 _meth_82AD( var_2, 10, 10 );
    var_3 _meth_82B9( 0, 0, 0, 1 );
    self._id_176F = var_3;
    thread _id_24E7();
    thread _id_1384();
}

_id_370C( var_0, var_1 )
{
    if ( level._id_3D7E )
        return;

    if ( !_func_0012( self._id_1773 ) )
    {
        self._id_1773 = "none";
        self._id_176F = undefined;
    }

    self notify( "kill_entity_headicon_thread" );

    if ( !_func_0012( var_0 ) )
    {
        if ( _func_0012( self._id_176F ) )
            self._id_176F _meth_82C1();

        return;
    }

    var_2 = var_0._id_0278;
    self._id_1773 = var_2;

    if ( _func_0012( var_1 ) )
        self._id_1770 = var_1;
    else
        self._id_1770 = ( 0, 0, 0 );

    var_3 = game["entity_headicon_" + var_2];
    var_4 = _func_00EE( var_0 );
    var_4._id_0035 = 1;
    var_4._id_02D0 = self._id_01A8[0] + self._id_1770[0];
    var_4._id_02D1 = self._id_01A8[1] + self._id_1770[1];
    var_4._id_02D2 = self._id_01A8[2] + self._id_1770[2];
    var_4._id_0028 = 0.8;
    var_4 _meth_82AD( var_3, 10, 10 );
    var_4 _meth_82B9( 0, 0, 0, 1 );
    self._id_176F = var_4;
    thread _id_24E7();
    thread _id_1384();
}

_id_24E7()
{
    self._id_176F _meth_83B1( self, self._id_1770 );
}

_id_1384()
{
    self endon( "kill_entity_headicon_thread" );
    self waittill( "death" );

    if ( !_func_0012( self._id_176F ) )
        return;

    self._id_176F _meth_82C1();
}
