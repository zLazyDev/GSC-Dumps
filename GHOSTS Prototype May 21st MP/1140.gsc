
_id_4450()
{
    self endon( "spawned_player" );
    self endon( "disconnect" );
    self._id_3F23 = [];

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "trophy" || var_1 == "trophy_mp" || var_1 == "alientrophy_mp" )
        {
            if ( !_func_00E5( self ) )
            {
                var_0 _meth_802B();
                return;
            }

            var_0 _meth_82E8();
            var_0 waittill( "missile_stuck" );
            var_2 = 40;

            if ( var_2 * var_2 < _func_0057( var_0._id_01A8, self._id_01A8 ) )
            {
                var_3 = _func_0030( self._id_01A8, self._id_01A8 - ( 0, 0, var_2 ), 0, self );

                if ( var_3["fraction"] == 1 )
                {
                    var_0 _meth_802B();

                    if ( _id_0454::is_aliens() )
                        self _meth_812D( "alientrophy_mp", self _meth_812F( "alientrophy_mp" ) + 1 );
                    else
                        self _meth_812D( "trophy_mp", self _meth_812F( "trophy_mp" ) + 1 );

                    continue;
                }

                var_0._id_01A8 = var_3["position"];
            }

            var_0 _meth_82E7();
            self._id_3F23 = _id_0362::_id_08FD( self._id_3F23 );

            if ( self._id_3F23.size >= level._id_27EA )
                self._id_3F23[0] thread _id_3F24();

            var_4 = _func_002D( "script_model", var_0._id_01A8 );
            var_4 _meth_802C( "mp_trophy_system" );
            var_4 thread _id_0497::_id_10E8( "mp_trophy_system_bombsquad", "tag_origin", self );
            var_4._id_002F = var_0._id_002F;
            self._id_3F23[self._id_3F23.size] = var_4;
            var_4._id_01AB = self;
            var_4._id_0278 = self._id_0278;
            var_4._id_4486 = var_1;

            if ( _func_0012( self._id_3F28 ) && self._id_3F28 > 0 )
                var_4._id_080A = self._id_3F28;
            else
                var_4._id_080A = 2;

            var_4._id_028B = _func_002D( "script_origin", var_4._id_01A8 );
            var_4 thread _id_3F25( self );
            var_4 thread _id_3F22( self );
            var_4 thread _id_3F26( self );
            var_4 thread _id_3F27( self );
            var_4 thread _id_3F29( self );
            var_5 = var_0 _meth_83B2();

            if ( _func_0012( var_5 ) )
                var_4 _meth_800F( var_5 );

            var_4 thread _id_0497::_id_0D54();

            if ( level._id_3D7E )
                var_4 _id_0440::_id_3749( var_4._id_0278, ( 0, 0, 65 ) );
            else
                var_4 _id_0440::_id_370C( var_4._id_01AB, ( 0, 0, 65 ) );

            wait 0.05;
            var_4 thread _id_044E::_id_348D( 1 );

            if ( _func_0012( var_0 ) )
                var_0 _meth_802B();
        }
    }
}

_id_3F29( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "disconnect" );
    var_0 endon( "death" );
    self._id_028B _meth_803D( "HINT_NOICON" );
    self._id_028B _meth_803E( &"MP_PICKUP_TROPHY" );
    self._id_028B _id_0454::_id_3729( var_0 );
    self._id_028B thread _id_0454::_id_2B56( var_0 );

    for (;;)
    {
        self._id_028B waittill( "trigger", var_0 );
        var_0 _meth_812A( "scavenger_pack_pickup" );

        if ( !var_0 _id_0454::_id_23F6() )
        {
            if ( _id_0454::is_aliens() )
                var_0 _id_0454::_id_1EAA( "alientrophy_mp", 0 );
            else
                var_0 _id_0454::_id_1EAA( "trophy_mp", 0 );

            var_0._id_3F28 = self._id_080A;
        }

        self._id_028B _meth_802B();
        self _meth_802B();
        self notify( "death" );
    }
}

_id_3F27( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    var_0 waittill( "spawned" );
    thread _id_3F24();
}

_id_3F26( var_0 )
{
    self endon( "death" );
    var_0 waittill( "disconnect" );
    thread _id_3F24();
}

_id_3F22( var_0 )
{
    var_0 endon( "disconnect" );
    self endon( "death" );
    var_1 = self._id_01A8;
    var_2 = 65536;
    var_3 = 147456;

    for (;;)
    {
        if ( !_func_0012( level._id_1F10 ) || level._id_1F10.size < 1 && level._id_2901.size < 1 || _func_0012( self._id_1453 ) )
        {
            wait 0.05;
            continue;
        }

        var_4 = _id_0454::_id_0FB4( level._id_1F10, level._id_2901 );
        var_5 = var_4;

        for ( var_9 = _func_00B7( var_5 ); _func_0012( var_9 ); var_9 = _func_00B8( var_5, var_9 ) )
        {
            var_6 = var_5[var_9];
            wait 0.05;

            if ( !_func_0012( var_6 ) )
                continue;

            if ( var_6 == self )
                continue;

            if ( _func_0012( var_6._id_4486 ) )
            {
                switch ( var_6._id_4486 )
                {
                    case "claymore_mp":
                        continue;
                }
            }

            switch ( var_6._id_0182 )
            {
                case "weapon_parabolic_knife":
                case "weapon_jammer":
                case "weapon_radar":
                case "mp_trophy_system":
                    continue;
            }

            if ( !_func_0012( var_6._id_01AB ) )
                var_6._id_01AB = _func_00C0( var_6 );

            if ( !_id_0454::is_aliens() )
            {
                if ( _func_0012( var_6._id_01AB ) && level._id_3D7E && var_6._id_01AB._id_0278 == var_0._id_0278 )
                    continue;
            }

            if ( _func_0012( var_6._id_01AB ) && var_6._id_01AB == var_0 )
                continue;

            var_7 = _func_0057( var_6._id_01A8, self._id_01A8 );
            var_8 = var_2;

            if ( _id_3F21( var_6 ) )
                var_8 = var_3;

            if ( var_7 < var_8 )
            {
                if ( _func_0031( var_6._id_01A8, self._id_01A8, 0, self ) )
                {
                    _func_007E( level._id_358E, self._id_01A8 + ( 0, 0, 32 ), var_6._id_01A8 - self._id_01A8, _func_0064( self._id_002F ) );
                    self _meth_82D3( "trophy_detect_projectile" );

                    if ( _id_3F21( var_6 ) )
                    {
                        if ( _func_0012( var_6._id_029D ) && var_6._id_029D == "remote" )
                        {
                            level thread _id_0485::_id_4273( var_6._id_01AB, var_0, undefined, var_0, undefined, "MOD_EXPLOSIVE", "trophy_mp" );
                            level thread _id_0454::_id_3D8C( "callout_destroyed_predator_missile", var_0 );
                            var_0 thread _id_048D::_id_1EAD( "kill", 100, "trophy_mp", "MOD_EXPLOSIVE" );
                            var_0 notify( "destroyed_killstreak", "trophy_mp" );
                        }

                        if ( _func_0012( level._id_0ECE["explode"]["medium"] ) )
                            _func_007E( level._id_0ECE["explode"]["medium"], var_6._id_01A8 );

                        if ( _func_0012( level._id_0A8A ) )
                            var_6 _meth_82D3( level._id_0A8A );
                    }

                    var_0 thread _id_3000( var_6, self );
                    var_0 _id_0485::_id_2FF7( "ch_noboomforyou" );
                    self._id_080A--;

                    if ( self._id_080A <= 0 )
                        thread _id_3F24();
                }
            }
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }
}

_id_3F21( var_0 )
{
    return _func_0012( var_0._id_0061 ) && var_0._id_0061 == "rocket" && ( _func_0012( var_0._id_029D ) && ( var_0._id_029D == "remote" || var_0._id_029D == "remote_mortar" ) );
}

_id_3000( var_0, var_1 )
{
    self endon( "death" );
    var_2 = var_0._id_01A8;
    var_3 = var_0._id_0182;
    var_4 = var_0._id_002F;

    if ( var_3 == "weapon_light_marker" )
    {
        _func_007E( level._id_1691, var_2, _func_0066( var_4 ), _func_0064( var_4 ) );
        var_1 thread _id_3F24();
        var_0 _meth_802B();
    }
    else
    {
        var_0 _meth_802B();
        var_1 _meth_82D3( "trophy_fire" );
        _func_007E( level._id_28BE, var_2, _func_0066( var_4 ), _func_0064( var_4 ) );

        if ( _id_0454::is_aliens() )
        {
            _func_008C( var_2, 128, 105, 10, self, "MOD_EXPLOSIVE", "alientrophy_mp" );
            return;
        }

        _func_008C( var_2, 128, 105, 10, self, "MOD_EXPLOSIVE", "trophy_mp" );
    }
}

_id_3F25( var_0 )
{
    self endon( "death" );
    var_0 endon( "death" );
    self _meth_8177( 1 );
    self._id_010C = 999999;
    self._id_0163 = 100;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );

        if ( !_func_00F1( var_2 ) )
            continue;

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_2 ) )
            continue;

        if ( _func_0012( var_10 ) )
        {
            switch ( var_10 )
            {
                case "concussion_grenade_mp":
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        if ( !_func_0012( self ) )
            return;

        if ( var_5 == "MOD_MELEE" )
            self._id_008D += self._id_0163;

        if ( _func_0012( var_9 ) && var_9 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;

        if ( _func_0012( var_10 ) && var_10 == "emp_grenade_mp" )
            self._id_008D += self._id_0163;

        self._id_008D += var_1;

        if ( _func_00F1( var_2 ) )
            var_2 _id_0471::_id_40C6( "trophy" );

        if ( self._id_008D >= self._id_0163 )
        {
            if ( _func_0012( var_0 ) && var_2 != var_0 )
                var_2 notify( "destroyed_explosive" );

            thread _id_3F24();
        }
    }
}

_id_3F24()
{
    _func_007F( _id_0362::_id_1CD0( "sentry_explode_mp" ), self, "tag_origin" );
    _func_007F( _id_0362::_id_1CD0( "sentry_smoke_mp" ), self, "tag_origin" );
    self _meth_82D3( "sentry_explode" );
    self notify( "death" );
    var_0 = self._id_01A8;
    self._id_028B _meth_803C();
    wait 3;

    if ( _func_0012( self._id_028B ) )
        self._id_028B _meth_802B();

    if ( _func_0012( self ) )
        self _meth_802B();
}

_id_1118()
{
    switch ( level._id_01F0 )
    {
        case "mp_dome":
            _id_1117( ( 65.2303, 284.217, -307.954 ), 20, 64 );
            _id_1117( ( 550.941, 1778.53, -108.78 ), 120, 64 );
            break;
        case "mp_hardhat":
            _id_1117( ( 916.224, -1911.95, 332.625 ), 230, 64 );
            _id_1117( ( 78.2076, 800.055, 498.384 ), 120, 32 );
            _id_1117( ( 165.7, -208.641, 408.544 ), 90, 64 );
            _id_1117( ( 647.502, -619.168, 318.386 ), 70, 64 );
            _id_1117( ( 1353.14, 1379.13, 500.502 ), 100, 64 );
            break;
        case "mp_paris":
            _id_1117( ( 442.346, -895.006, 128.819 ), 14, 32 );
            _id_1117( ( 277.62, -972.828, 129.303 ), 32, 64 );
            _id_1117( ( 1717.79, 549.294, 144.871 ), 20, 32 );
            _id_1117( ( 130.734, 2027.64, 95.1856 ), 32, 64 );
            _id_1117( ( -2077.26, 602.075, 646.415 ), 300, 64 );
            break;
        case "mp_plaza2":
            _id_1117( ( -1355.79, -56.389, 952.179 ), 50, 32 );
            _id_1117( ( -1354.92, 147.436, 914.707 ), 40, 32 );
            _id_1117( ( -266.038, 976.432, 761.29 ), 30, 32 );
            _id_1117( ( 189.786, -472.274, 738.957 ), 60, 40 );
            _id_1117( ( 652.957, -398.834, 687.308 ), 60, 40 );
            _id_1117( ( 480.709, -1961.1, 742.611 ), 110, 40 );
            _id_1117( ( -990.873, -140.348, 905.785 ), 45, 64 );
            _id_1117( ( -1215.71, -140.041, 905.785 ), 45, 64 );
            _id_1117( ( -485.723, 559.951, 801.125 ), 50, 64 );
            _id_1117( ( -350.711, 559.951, 801.125 ), 50, 64 );
            _id_1117( ( 369.49, 912.654, 798.966 ), 200, 64 );
            _id_1117( ( -738.525, 1698.84, 796.122 ), 100, 200 );
            break;
        case "mp_seatown":
            _id_1117( ( -1965.25, -862.286, 273.747 ), 100, 120 );
            _id_1117( ( -583.448, 582.223, 375.4 ), 20, 64 );
            _id_1117( ( -1400.83, 1367.31, 391.082 ), 200, 100 );
            break;
        case "mp_lambeth":
            _id_1117( ( 202.69, 1447.83, -85.4053 ), 100, 64 );
            _id_1117( ( 1487.4, 1713.4, -141.171 ), 20, 120 );
            _id_1117( ( 1375.03, 2067.73, 3.36294 ), 20, 64 );
            _id_1117( ( 333.856, 2020.39, 14.2658 ), 32, 64 );
            break;
        case "mp_alpha":
            _id_1117( ( -768, 1277.92, 162.01 ), 8, 40 );
            _id_1117( ( -768, 1151.35, 162.01 ), 8, 40 );
            _id_1117( ( -768, 1024.97, 162.01 ), 8, 40 );
            _id_1117( ( -768, 896.526, 162.01 ), 8, 40 );
            _id_1117( ( -115.306, -423.98, 188.944 ), 50, 72 );
            break;
        case "mp_underground":
            _id_1117( ( 975.678, 1727.09, -121.848 ), 20, 72 );
            _id_1117( ( 273.891, 1933.97, -97.8215 ), 12, 72 );
            _id_1117( ( -44.8348, 1878.63, -108.455 ), 30, 64 );
            _id_1117( ( -287.736, 3014.45, 60.6556 ), 300, 200 );
            break;
        case "mp_bootleg":
            _id_1117( ( -1353.36, 33.4733, 49.2629 ), 60, 32 );
            _id_1117( ( -1360.71, -37.7305, 49.2629 ), 60, 32 );
            _id_1117( ( -1553.97, -744.555, 113.469 ), 14, 64 );
            _id_1117( ( 52.7655, -257.007, -48.4873 ), 40, 64 );
            _id_1117( ( -952.634, 1634.85, -68.327 ), 50, 64 );
            _id_1117( ( -894.218, 1518.04, -68.327 ), 55, 64 );
            _id_1117( ( 44.5985, -1871.56, 226.461 ), 200, 64 );
            _id_1117( ( -1476.79, -730.554, 87.178 ), 30, 64 );
            _id_1117( ( -1336.19, 141.716, 61.0992 ), 70, 64 );
            break;
        case "mp_radar":
            _id_1117( ( -4213.97, 2374.97, 1287.35 ), 120, 64 );
            _id_1117( ( -4340.14, 3693.87, 1299.49 ), 120, 64 );
            _id_1117( ( -4832.37, 4363.34, 1365.7 ), 120, 64 );
            _id_1117( ( -3837.91, 1665.4, 1256 ), 68, 64 );
            _id_1117( ( -3841.18, 1537.42, 1267.05 ), 68, 64 );
            _id_1117( ( -6917.44, 4752.67, 1498.9 ), 200, 64 );
            _id_1117( ( -5801.42, 3119.02, 1638.7 ), 300, 300 );
            break;
        case "mp_mogadishu":
            _id_1117( ( -87.1578, 483.38, 152.515 ), 24, 64 );
            _id_1117( ( -140.927, 129.438, 84.5235 ), 16, 64 );
            _id_1117( ( 1514.97, 2500.66, 171.984 ), 32, 32 );
            _id_1117( ( 238.065, 249.291, 75.904 ), 100, 64 );
            _id_1117( ( 564.572, 1132.1, 65.043 ), 12, 64 );
            _id_1117( ( -32.8942, 297.377, 88.8334 ), 52, 64 );
            _id_1117( ( 219.136, 1207.01, 121.441 ), 130, 64 );
            _id_1117( ( 722.165, 1210.59, 73.5508 ), 150, 64 );
            _id_1117( ( 98.2886, -869.883, 138.138 ), 100, 64 );
            break;
        case "mp_carbon":
            _id_1117( ( -1933.36, -4337.14, 3890.75 ), 14, 90 );
            _id_1117( ( -2676.72, -3496.48, 3694.44 ), 14, 14 );
            _id_1117( ( -3377.57, -4567.52, 3785.84 ), 40, 80 );
            break;
        case "mp_bravo":
            _id_1117( ( 878.518, -539.478, 1171.53 ), 14, 64 );
            _id_1117( ( -1275.65, 984.295, 1394.08 ), 200, 64 );
            break;
        case "mp_interchange":
            _id_1117( ( -712.089, 1183.13, 192.016 ), 100, 64 );
            break;
        case "mp_exchange":
            _id_1117( ( 76.163, -1513.53, 265.376 ), 600, 64 );
            _id_1117( ( -1078.77, -1040.27, 196.185 ), 250, 64 );
            _id_1117( ( 1705.31, 1012.04, 238.247 ), 40, 64 );
            _id_1117( ( 1706.24, 881.525, 238.247 ), 40, 64 );
            _id_1117( ( 918.001, -1387.3, 192.754 ), 40, 64 );
            _id_1117( ( 1039.45, -1420.39, 192.754 ), 40, 64 );
            _id_1117( ( -270.995, -691.246, 184.239 ), 40, 64 );
            _id_1117( ( -511.649, -1104.71, 169.967 ), 40, 64 );
            _id_1117( ( -841.228, -522.82, 147.096 ), 50, 64 );
            _id_1117( ( 445.223, 1552.75, 234.433 ), 40, 64 );
            _id_1117( ( 261.291, 814.016, 204.573 ), 50, 64 );
            break;
    }
}

_id_1117( var_0, var_1, var_2 )
{
    thread _id_0454::_id_253D( var_0, var_1, var_2 );
}
