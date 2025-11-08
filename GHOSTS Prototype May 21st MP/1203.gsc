
_id_21FD()
{
    level._id_252A["ims"] = ::_id_3F6D;
    level._id_21BD = [];
    level._id_21BD["ims"] = _func_00E3();
    level._id_21BD["ims"]._id_02EC = "ims_projectile_mp";
    level._id_21BD["ims"]._id_2925 = "ims_scorpion_body";
    level._id_21BD["ims"]._id_2938 = "ims_scorpion_body_placement";
    level._id_21BD["ims"]._id_2939 = "ims_scorpion_body_placement_failed";
    level._id_21BD["ims"]._id_2928 = "ims_scorpion_body";
    level._id_21BD["ims"]._id_2927 = "ims_scorpion_body_bombsquad";
    level._id_21BD["ims"]._id_2100 = &"KILLSTREAKS_IMS_PICKUP";
    level._id_21BD["ims"]._id_2DB3 = &"KILLSTREAKS_IMS_PLACE";
    level._id_21BD["ims"]._id_0DEB = &"KILLSTREAKS_IMS_CANNOT_PLACE";
    level._id_21BD["ims"]._id_3C23 = "ims";
    level._id_21BD["ims"]._id_3AA8 = "used_ims";
    level._id_21BD["ims"]._id_266E = 90.0;
    level._id_21BD["ims"]._id_1EF6 = 0.4;
    level._id_21BD["ims"]._id_09AE = 4;
    level._id_21BD["ims"]._id_292B = "ims_scorpion_explosive1";
    level._id_21BD["ims"]._id_292C = "ims_scorpion_explosive2";
    level._id_21BD["ims"]._id_292D = "ims_scorpion_explosive3";
    level._id_21BD["ims"]._id_292E = "ims_scorpion_explosive4";
    level._id_21BD["ims"]._id_2932 = "ims_scorpion_lid1";
    level._id_21BD["ims"]._id_2933 = "ims_scorpion_lid2";
    level._id_21BD["ims"]._id_2934 = "ims_scorpion_lid3";
    level._id_21BD["ims"]._id_2935 = "ims_scorpion_lid4";
    level._id_21BD["ims"]._id_3D05 = "tag_explosive1";
    level._id_21BD["ims"]._id_3D06 = "tag_explosive2";
    level._id_21BD["ims"]._id_3D07 = "tag_explosive3";
    level._id_21BD["ims"]._id_3D08 = "tag_explosive4";
    level._id_21BD["ims"]._id_3D0C = "tag_lid1";
    level._id_21BD["ims"]._id_3D0D = "tag_lid2";
    level._id_21BD["ims"]._id_3D0E = "tag_lid3";
    level._id_21BD["ims"]._id_3D0F = "tag_lid4";
    level._id_0514["ims_explode_mp"] = _func_007D( "fx/explosions/sentry_gun_explosion" );
    level._id_0514["ims_smoke_mp"] = _func_007D( "fx/smoke/car_damage_blacksmoke" );
    level._id_0514["ims_sensor_trail"] = _func_007D( "fx/smoke/smoke_geotrail_rpg" );
    level._id_0514["ims_sensor_explode"] = _func_007D( "fx/explosions/generator_sparks_d" );
    level._id_0514["ims_antenna_light_mp"] = _func_007D( "fx/lights/light_detonator_blink" );
}

_id_3F6D( var_0, var_1 )
{
    var_2 = [];

    if ( _func_0012( self._id_21BC ) )
        var_2 = self._id_21BC;

    var_3 = _id_1E9D( "ims" );

    if ( !_func_0012( var_3 ) )
    {
        var_3 = 0;

        if ( _func_0012( self._id_21BC ) )
        {
            if ( !var_2.size && self._id_21BC.size )
                var_3 = 1;

            if ( var_2.size && var_2[0] != self._id_21BC[0] )
                var_3 = 1;
        }
    }

    if ( var_3 )
        _id_044A::_id_26FD( level._id_21BD["ims"]._id_3C23, self._id_01A8 );

    self._id_23B1 = 0;
    return var_3;
}

_id_1E9D( var_0 )
{
    var_1 = _id_1114( var_0, self );
    _id_31EC();
    self.carriedims = var_1;
    var_2 = _id_368F( var_1, 1 );
    self.carriedims = undefined;
    thread _id_3261();
    return var_2;
}

_id_368F( var_0, var_1 )
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 thread _id_21B6( self );
    _id_0362::_id_0511();
    self _meth_8150( "place_ims", "+attack" );
    self _meth_8150( "place_ims", "+attack_akimbo_accessible" );
    self _meth_8150( "cancel_ims", "+actionslot 4" );

    if ( !level._id_0FEF )
    {
        self _meth_8150( "cancel_ims", "+actionslot 5" );
        self _meth_8150( "cancel_ims", "+actionslot 6" );
        self _meth_8150( "cancel_ims", "+actionslot 7" );
    }

    for (;;)
    {
        var_2 = _id_0362::_id_4364( "place_ims", "cancel_ims", "force_cancel_placement" );

        if ( var_2 == "cancel_ims" || var_2 == "force_cancel_placement" )
        {
            if ( !var_1 && var_2 == "cancel_ims" )
                continue;

            if ( level._id_0FEF )
            {
                var_3 = _id_0454::_id_1D18( level._id_21BD[var_0._id_21BE]._id_3C23 );

                if ( _func_0012( self._id_252C ) && var_3 == _id_0454::_id_1D18( self._id_01BC["killstreaks"][self._id_252C]._id_3C23 ) && !self _meth_8142().size )
                {
                    _id_0454::_id_0532( var_3, 0 );
                    _id_0454::_id_0563( 4, "weapon", var_3 );
                }
            }

            var_0 _id_21B5();
            _id_0362::_id_0518();
            return 0;
        }

        if ( !var_0._id_0DBC )
            continue;

        var_0 thread _id_21B8();
        _id_0362::_id_0518();
        return 1;
    }
}

_id_31FF()
{
    if ( self _meth_80F6( "iw6_riotshield_mp" ) )
    {
        self._id_3265 = "iw6_riotshield_mp";
        self _meth_80F1( "iw6_riotshield_mp" );
    }
}

_id_31EC()
{
    if ( _id_0454::_id_0536( "specialty_explosivebullets" ) )
    {
        self._id_3260 = "specialty_explosivebullets";
        _id_0454::_id_057A( "specialty_explosivebullets" );
    }
}

_id_3267()
{
    if ( _func_0012( self._id_3265 ) )
    {
        _id_0454::_id_0532( self._id_3265 );
        self._id_3265 = undefined;
    }
}

_id_3261()
{
    if ( _func_0012( self._id_3260 ) )
    {
        _id_0454::_id_1EA8( self._id_3260, 0 );
        self._id_3260 = undefined;
    }
}

_id_434E()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    wait 0.05;
    _id_3261();
}

_id_1114( var_0, var_1 )
{
    if ( _func_0012( var_1._id_23B1 ) && var_1._id_23B1 )
        return;

    var_2 = _func_000D( "misc_turret", var_1._id_01A8 + ( 0, 0, 25 ), "sentry_minigun_mp" );
    var_2._id_002F = var_1._id_002F;
    var_2._id_21BE = var_0;
    var_2._id_01AB = var_1;
    var_2 _meth_802C( level._id_21BD[var_0]._id_2925 );
    var_2 _meth_805D();
    var_2 _meth_8068( 1 );
    var_2 _meth_82FB( "sentry_offline" );
    var_2 _meth_803C();
    var_2 _meth_804E( var_1 );
    return var_2;
}

_id_1113( var_0 )
{
    var_1 = var_0._id_01AB;
    var_2 = var_0._id_21BE;
    var_3 = _func_002D( "script_model", var_0._id_01A8 );
    var_3 _meth_802C( level._id_21BD[var_2]._id_2925 );
    var_3._id_335E = 3;
    var_3._id_010C = 1000;
    var_3._id_002F = var_1._id_002F;
    var_3._id_21BE = var_2;
    var_3._id_01AB = var_1;
    var_3 _meth_8372( var_1 );
    var_3._id_0278 = var_1._id_0278;
    var_3._id_38BC = 0;
    var_3._id_20CB = 0;
    var_3._id_09AE = level._id_21BD[var_2]._id_09AE;
    var_3._id_2669 = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D0C + "_attach" ) );
    var_3._id_2669 _meth_802C( level._id_21BD[var_2]._id_2932 );
    var_3._id_2669._id_0230 = level._id_21BD[var_2]._id_3D0C;
    var_3._id_2669 _meth_800F( var_3 );
    var_3._id_266A = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D0D + "_attach" ) );
    var_3._id_266A _meth_802C( level._id_21BD[var_2]._id_2933 );
    var_3._id_266A._id_0230 = level._id_21BD[var_2]._id_3D0D;
    var_3._id_266A _meth_800F( var_3 );
    var_3._id_266B = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D0E + "_attach" ) );
    var_3._id_266B _meth_802C( level._id_21BD[var_2]._id_2934 );
    var_3._id_266B._id_0230 = level._id_21BD[var_2]._id_3D0E;
    var_3._id_266B _meth_800F( var_3 );
    var_3._id_266C = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D0F + "_attach" ) );
    var_3._id_266C _meth_802C( level._id_21BD[var_2]._id_2935 );
    var_3._id_266C._id_0230 = level._id_21BD[var_2]._id_3D0F;
    var_3._id_266C _meth_800F( var_3 );
    var_3._id_181A = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D05 + "_attach" ) );
    var_3._id_181A _meth_802C( level._id_21BD[var_2]._id_292B );
    var_3._id_181A._id_0230 = level._id_21BD[var_2]._id_3D05;
    var_3._id_181A _meth_800F( var_3 );
    var_3._id_181B = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D06 + "_attach" ) );
    var_3._id_181B _meth_802C( level._id_21BD[var_2]._id_292C );
    var_3._id_181B._id_0230 = level._id_21BD[var_2]._id_3D06;
    var_3._id_181B _meth_800F( var_3 );
    var_3._id_181C = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D07 + "_attach" ) );
    var_3._id_181C _meth_802C( level._id_21BD[var_2]._id_292D );
    var_3._id_181C._id_0230 = level._id_21BD[var_2]._id_3D07;
    var_3._id_181C _meth_800F( var_3 );
    var_3._id_181D = _func_002D( "script_model", var_3 _meth_806E( level._id_21BD[var_2]._id_3D08 + "_attach" ) );
    var_3._id_181D _meth_802C( level._id_21BD[var_2]._id_292E );
    var_3._id_181D._id_0230 = level._id_21BD[var_2]._id_3D08;
    var_3._id_181D _meth_800F( var_3 );
    var_3 _id_21B7();
    var_3 thread _id_21AC();
    var_3 thread _id_21AB();
    var_3 thread _id_21AD();
    var_3 thread _id_21AA();
    var_3 thread _id_21BA();
    var_3 thread _id_21A8();
    return var_3;
}

_id_21A8()
{
    var_0 = _func_002D( "script_model", self._id_01A8 );
    var_0._id_002F = self._id_002F;
    var_0 _meth_82E8();
    var_0 thread _id_0497::_id_0B6A( self._id_01AB );
    var_0 _meth_802C( level._id_21BD[self._id_21BE]._id_2927 );
    var_0 _meth_800F( self );
    var_0 _meth_803A( 0 );
    self._id_0B69 = var_0;
    self waittill( "death" );
    var_0 _meth_802B();
}

_id_21A9()
{
    self endon( "carried" );
    _id_044E::_id_348D( 0 );
    self._id_21A3 = 1;
    self notify( "death" );
}

_id_21AA()
{
    self endon( "death" );
    level endon( "game_ended" );
    self._id_010C = 999999;
    self._id_0163 = 300;
    self._id_008D = 0;

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );

        if ( !_id_0497::_id_1A3E( self._id_01AB, var_1 ) )
            continue;

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "ims_projectile_mp":
                case "concussion_grenade_mp":
                case "smoke_grenadejugg_mp":
                case "smoke_grenade_mp":
                case "flash_grenade_mp":
                    continue;
            }
        }

        if ( !_func_0012( self ) )
            return;

        if ( self._id_20CB )
            continue;

        if ( var_4 == "MOD_MELEE" )
            self._id_008D += self._id_0163;

        if ( _func_008B( var_4 ) )
            var_0 *= 1.5;

        if ( _func_0012( var_8 ) && var_8 & level._id_2170 )
            self._id_43DA = 1;

        self._id_43D8 = 1;
        var_10 = var_0;

        if ( _func_00F1( var_1 ) )
        {
            var_1 _id_0471::_id_40C6( "ims" );

            if ( var_1 _id_0454::_id_0536( "specialty_armorpiercing" ) )
                var_10 = var_0 * level._id_08D0;
        }

        if ( _func_0012( var_1._id_01AB ) && _func_00F1( var_1._id_01AB ) )
            var_1._id_01AB _id_0471::_id_40C6( "ims" );

        if ( _func_0012( var_9 ) )
        {
            switch ( var_9 )
            {
                case "javelin_mp":
                case "stinger_mp":
                case "remotemissile_projectile_mp":
                case "ac130_40mm_mp":
                case "ac130_105mm_mp":
                case "remote_mortar_missile_mp":
                    self._id_254D = 1;
                    var_10 = self._id_0163 + 1;
                    break;
                case "stealth_bomb_mp":
                case "artillery_mp":
                    self._id_254D = 0;
                    var_10 += var_0 * 4;
                    break;
                case "bomb_site_mp":
                case "emp_grenade_mp":
                    self._id_254D = 0;
                    var_10 = self._id_0163 + 1;
                    break;
            }

            _id_04B6::_id_252B( var_1, var_9, self );
        }

        self._id_008D += var_10;

        if ( self._id_008D >= self._id_0163 )
        {
            thread _id_0485::_id_4273( self._id_01AB, self, undefined, var_1, var_0, var_4, var_9 );

            if ( _func_00F1( var_1 ) && ( !_func_0012( self._id_01AB ) || var_1 != self._id_01AB ) )
            {
                var_1 thread _id_048D::_id_1EAD( "kill", 100, var_9, var_4 );
                var_1 notify( "destroyed_killstreak" );
                var_1 notify( "destroyed_explosive" );
            }

            if ( _func_0012( self._id_01AB ) )
                self._id_01AB thread _id_0454::_id_262D( "ims_destroyed", undefined, undefined, self._id_01A8 );

            self notify( "death" );
            return;
        }
    }
}

_id_21AB()
{
    var_0 = self _meth_807B();
    _id_06CD( var_0 );
    self waittill( "death" );
    _id_31DA( var_0 );

    if ( !_func_0012( self ) )
        return;

    self _meth_802C( level._id_21BD[self._id_21BE]._id_2928 );
    _id_21B7();
    self _meth_82D3( "ims_destroyed" );

    if ( _func_0012( self._id_2335 ) )
    {
        _func_007E( _id_0362::_id_1CD0( "ims_explode_mp" ), self._id_01A8 + ( 0, 0, 10 ) );
        _func_007E( _id_0362::_id_1CD0( "ims_smoke_mp" ), self._id_01A8 );
        self._id_2335 _id_3261();
        self._id_2335 _id_3267();
        self notify( "deleting" );
        wait 1.0;
    }
    else if ( _func_0012( self._id_21A3 ) )
    {
        _func_007E( _id_0362::_id_1CD0( "ims_explode_mp" ), self._id_01A8 + ( 0, 0, 10 ) );
        self notify( "deleting" );
    }
    else
    {
        _func_007E( _id_0362::_id_1CD0( "ims_explode_mp" ), self._id_01A8 + ( 0, 0, 10 ) );
        wait 1.5;
        self _meth_82D3( "ims_fire" );

        for ( var_1 = 8; var_1 > 0; var_1 -= 0.4 )
        {
            _func_007E( _id_0362::_id_1CD0( "ims_smoke_mp" ), self._id_01A8 );
            wait 0.4;
        }

        self notify( "deleting" );
    }

    if ( _func_0012( self._id_2BA3 ) )
        _id_0454::_id_0550( self._id_2BA3 );

    if ( _func_0012( self._id_2BA2 ) )
        _id_0454::_id_0550( self._id_2BA2 );

    if ( _func_0012( self._id_2669 ) )
        self._id_2669 _meth_802B();

    if ( _func_0012( self._id_266A ) )
        self._id_266A _meth_802B();

    if ( _func_0012( self._id_266B ) )
        self._id_266B _meth_802B();

    if ( _func_0012( self._id_266C ) )
        self._id_266C _meth_802B();

    if ( _func_0012( self._id_181A ) )
    {
        if ( _func_0012( self._id_181A._id_250A ) )
            self._id_181A._id_250A _meth_802B();

        self._id_181A _meth_802B();
    }

    if ( _func_0012( self._id_181B ) )
    {
        if ( _func_0012( self._id_181B._id_250A ) )
            self._id_181B._id_250A _meth_802B();

        self._id_181B _meth_802B();
    }

    if ( _func_0012( self._id_181C ) )
    {
        if ( _func_0012( self._id_181C._id_250A ) )
            self._id_181C._id_250A _meth_802B();

        self._id_181C _meth_802B();
    }

    if ( _func_0012( self._id_181D ) )
    {
        if ( _func_0012( self._id_181D._id_250A ) )
            self._id_181D._id_250A _meth_802B();

        self._id_181D _meth_802B();
    }

    self _meth_802B();
}

_id_21AD()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        self waittill( "trigger", var_0 );

        if ( !_id_0454::_id_2430( var_0 ) )
            continue;

        if ( self._id_008D >= self._id_0163 )
            continue;

        var_1 = _id_1114( self._id_21BE, var_0 );

        if ( !_func_0012( var_1 ) )
            continue;

        var_1._id_21A5 = self;
        _id_21B7();
        _id_21AE();
        var_0 _id_368F( var_1, 0 );
    }
}

_id_21AC()
{
    self endon( "death" );
    level endon( "game_ended" );
    self notify( "ims_handleOwner" );
    self endon( "ims_handleOwner" );
    self._id_01AB waittill( "killstreak_disowned" );
    self notify( "death" );
}

_id_21B8()
{
    self endon( "death" );
    level endon( "game_ended" );

    if ( _func_0012( self._id_0E20 ) )
        self._id_0E20 _meth_8040();

    self._id_0E20 = undefined;

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB._id_23B1 = 0;

    var_0 = undefined;

    if ( _func_0012( self._id_21A5 ) )
    {
        var_0 = self._id_21A5;
        var_0 endon( "death" );
        var_0._id_01A8 = self._id_01A8;
        var_0._id_002F = self._id_002F;
        var_0._id_0E20 = undefined;
        wait 0.05;
        var_0 _id_21B9();

        if ( _func_0012( var_0._id_0B69 ) )
        {
            var_0._id_0B69 _meth_82E7();
            level notify( "update_bombsquad" );
        }
    }
    else
        var_0 = _id_1113( self );

    var_0 _meth_8177( 1 );
    self _meth_82D3( "ims_plant" );
    self notify( "placed" );
    var_0 thread _id_21B4();
    var_0 thread _id_21A9();
    self _meth_802B();
}

_id_21B5()
{
    if ( _func_0012( self._id_0E20 ) )
    {
        self._id_0E20 _meth_8040();

        if ( _func_0012( self._id_0E20._id_21BC ) )
        {
            var_0 = self._id_0E20._id_21BC;

            for ( var_2 = _func_00B7( var_0 ); _func_0012( var_2 ); var_2 = _func_00B8( var_0, var_2 ) )
            {
                var_1 = var_0[var_2];

                if ( _func_0012( var_1._id_0B69 ) )
                    var_1._id_0B69 _meth_802B();
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    if ( _func_0012( self._id_01AB ) )
        self._id_01AB._id_23B1 = 0;

    if ( _func_0012( self._id_2669 ) )
        self._id_2669 _meth_802B();

    if ( _func_0012( self._id_266A ) )
        self._id_266A _meth_802B();

    if ( _func_0012( self._id_266B ) )
        self._id_266B _meth_802B();

    if ( _func_0012( self._id_266C ) )
        self._id_266C _meth_802B();

    if ( _func_0012( self._id_181A ) )
        self._id_181A _meth_802B();

    if ( _func_0012( self._id_181B ) )
        self._id_181B _meth_802B();

    if ( _func_0012( self._id_181C ) )
        self._id_181C _meth_802B();

    if ( _func_0012( self._id_181D ) )
        self._id_181D _meth_802B();

    self _meth_802B();
}

_id_21B6( var_0 )
{
    self _meth_802C( level._id_21BD[self._id_21BE]._id_2938 );
    self _meth_804F( var_0 );
    self _meth_803A( 0 );
    self _meth_8177( 0 );
    self._id_0E20 = var_0;
    var_0._id_23B1 = 1;
    var_0 thread _id_40DC( self );
    thread _id_21AF( var_0 );
    thread _id_21B0( var_0 );
    thread _id_21B1();
    self notify( "carried" );

    if ( _func_0012( self._id_21A5 ) )
    {
        self._id_21A5 notify( "carried" );
        self._id_21A5._id_0E20 = var_0;

        if ( _func_0012( self._id_21A5._id_0B69 ) )
            self._id_21A5._id_0B69 _meth_82E8();
    }
}

_id_40DC( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_0 endon( "placed" );
    var_0 endon( "death" );
    var_0._id_0DBC = 1;
    var_1 = -1;

    for (;;)
    {
        var_2 = self _meth_8145();
        var_0._id_01A8 = var_2["origin"];
        var_0._id_002F = var_2["angles"];
        var_0._id_0DBC = self _meth_810A() && var_2["result"] && _func_0047( var_0._id_01A8[2] - self._id_01A8[2] ) < 10;

        if ( var_0._id_0DBC != var_1 )
        {
            if ( var_0._id_0DBC )
            {
                var_0 _meth_802C( level._id_21BD[var_0._id_21BE]._id_2938 );
                self _meth_803F( level._id_21BD[var_0._id_21BE]._id_2DB3 );
            }
            else
            {
                var_0 _meth_802C( level._id_21BD[var_0._id_21BE]._id_2939 );
                self _meth_803F( level._id_21BD[var_0._id_21BE]._id_0DEB );
            }
        }

        var_1 = var_0._id_0DBC;
        wait 0.05;
    }
}

_id_21AF( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 endon( "disconnect" );
    var_0 waittill( "death" );

    if ( self._id_0DBC )
        thread _id_21B8();
    else
        _id_21B5();
}

_id_21B0( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    var_0 waittill( "disconnect" );
    _id_21B5();
}

_id_21B1( var_0 )
{
    self endon( "placed" );
    self endon( "death" );
    level waittill( "game_ended" );
    _id_21B5();
}

_id_21B4()
{
    self _meth_803D( "HINT_NOICON" );
    self _meth_803E( level._id_21BD[self._id_21BE]._id_2100 );
    var_0 = self._id_01AB;
    var_0 _meth_8040();

    if ( level._id_3D7E )
        _id_0440::_id_3749( self._id_0278, ( 0, 0, 45 ) );
    else
        _id_0440::_id_370C( var_0, ( 0, 0, 45 ) );

    self _meth_803B();
    self _meth_8177( 1 );
    _id_0362::_id_2776( var_0._id_0278 );

    if ( _func_0163( self ) )
        self _meth_8247( "DogsDontAttack" );

    if ( _func_0012( var_0._id_21BC ) )
    {
        var_1 = var_0._id_21BC;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];

            if ( var_2 == self )
                continue;

            var_2 notify( "death" );
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    var_0._id_21BC = [];
    var_0._id_21BC[0] = self;
    var_4 = level._id_2EEE;

    for ( var_6 = _func_00B7( var_4 ); _func_0012( var_6 ); var_6 = _func_00B8( var_4, var_6 ) )
    {
        var_5 = var_4[var_6];

        if ( var_5 == var_0 )
        {
            self _meth_8329( var_5 );
            continue;
        }

        self _meth_832A( var_5 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( self._id_38BC )
    {
        level thread _id_0454::_id_3D8C( level._id_21BD[self._id_21BE]._id_3AA8, var_0 );
        self._id_38BC = 0;
    }

    var_7 = ( 0, 0, 20 );
    var_8 = ( 0, 0, 256 );
    var_9 = [];
    var_10 = self _meth_806E( level._id_21BD[self._id_21BE]._id_3D05 ) + var_7;
    var_9[0] = _func_0030( var_10, var_10 + var_8 - var_7, 0, self );
    var_10 = self _meth_806E( level._id_21BD[self._id_21BE]._id_3D06 ) + var_7;
    var_9[1] = _func_0030( var_10, var_10 + var_8 - var_7, 0, self );
    var_10 = self _meth_806E( level._id_21BD[self._id_21BE]._id_3D07 ) + var_7;
    var_9[2] = _func_0030( var_10, var_10 + var_8 - var_7, 0, self );
    var_10 = self _meth_806E( level._id_21BD[self._id_21BE]._id_3D08 ) + var_7;
    var_9[3] = _func_0030( var_10, var_10 + var_8 - var_7, 0, self );
    var_11 = var_9[0];

    for ( var_12 = 0; var_12 < var_9.size; var_12++ )
    {
        if ( var_9[var_12]["position"][2] < var_11["position"][2] )
            var_11 = var_9[var_12];
    }

    self._id_0999 = var_11["position"] - ( 0, 0, 20 );
    var_13 = _func_002D( "trigger_radius", self._id_01A8, 0, 256, 100 );
    self._id_09B2 = var_13;
    self._id_09A9 = _func_0055( self._id_01A8, self._id_0999 ) / 200;
    self._id_250D = ( 0, 0, 12 );

    if ( _func_0012( self._id_181A._id_250A ) )
        self._id_181A._id_250A _meth_802B();

    if ( _func_0012( self._id_181B._id_250A ) )
        self._id_181B._id_250A _meth_802B();

    if ( _func_0012( self._id_181C._id_250A ) )
        self._id_181C._id_250A _meth_802B();

    if ( _func_0012( self._id_181D._id_250A ) )
        self._id_181D._id_250A _meth_802B();

    var_0._id_21BB = undefined;

    if ( _func_0012( self._id_181A ) )
    {
        self._id_181A._id_250A = _func_002D( "script_model", self._id_181A._id_01A8 + self._id_250D );
        self._id_181A._id_250A _meth_833C( "explosive" );

        if ( !_func_0012( var_0._id_21BB ) )
            var_0._id_21BB = self._id_181A._id_250A;
    }

    if ( _func_0012( self._id_181B ) )
    {
        self._id_181B._id_250A = _func_002D( "script_model", self._id_181B._id_01A8 + self._id_250D );
        self._id_181B._id_250A _meth_833C( "explosive" );

        if ( !_func_0012( var_0._id_21BB ) )
            var_0._id_21BB = self._id_181B._id_250A;
    }

    if ( _func_0012( self._id_181C ) )
    {
        self._id_181C._id_250A = _func_002D( "script_model", self._id_181C._id_01A8 + self._id_250D );
        self._id_181C._id_250A _meth_833C( "explosive" );

        if ( !_func_0012( var_0._id_21BB ) )
            var_0._id_21BB = self._id_181C._id_250A;
    }

    if ( _func_0012( self._id_181D ) )
    {
        self._id_181D._id_250A = _func_002D( "script_model", self._id_181D._id_01A8 + self._id_250D );
        self._id_181D._id_250A _meth_833C( "explosive" );

        if ( !_func_0012( var_0._id_21BB ) )
            var_0._id_21BB = self._id_181D._id_250A;
    }

    thread _id_21A7();
    thread _id_21A6();
    thread _id_21B2();
    var_14 = level._id_2EEE;

    for ( var_15 = _func_00B7( var_14 ); _func_0012( var_15 ); var_15 = _func_00B8( var_14, var_15 ) )
    {
        var_5 = var_14[var_15];
        thread _id_21B3( var_5 );
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
}

_id_21B2()
{
    self endon( "death" );
    level waittill( "connected", var_0 );
    var_0 waittill( "spawned_player" );
    self _meth_832A( var_0 );
}

_id_21B3( var_0 )
{
    self endon( "death" );
    var_0 endon( "disconnect" );

    for (;;)
    {
        var_0 waittill( "joined_team" );
        self _meth_832A( var_0 );
    }
}

_id_21A7()
{
    self endon( "death" );
    self endon( "carried" );

    for (;;)
    {
        _func_007F( _id_0362::_id_1CD0( "ims_antenna_light_mp" ), self, "tag_fx" );
        wait 1.0;
        _func_0080( _id_0362::_id_1CD0( "ims_antenna_light_mp" ), self, "tag_fx" );
    }
}

_id_21B7()
{
    self _meth_803C();

    if ( level._id_3D7E )
        _id_0440::_id_3749( "none", ( 0, 0, 0 ) );
    else if ( _func_0012( self._id_01AB ) )
        _id_0440::_id_370C( undefined, ( 0, 0, 0 ) );

    if ( _func_0012( self._id_09B2 ) )
        self._id_09B2 _meth_802B();
}

_id_23D8( var_0 )
{
    if ( level._id_3D7E && self._id_0278 == var_0._id_0278 )
        return 1;

    return 0;
}

_id_21A6()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        if ( !_func_0012( self._id_09B2 ) )
            break;

        self._id_09B2 waittill( "trigger", var_0 );

        if ( _func_00F1( var_0 ) )
        {
            if ( _func_0012( self._id_01AB ) && var_0 == self._id_01AB )
                continue;

            if ( level._id_3D7E && var_0._id_01BC["team"] == self._id_0278 )
                continue;

            if ( !_id_0454::_id_2430( var_0 ) )
                continue;
        }
        else if ( _func_0012( var_0._id_01AB ) )
        {
            if ( _func_0012( self._id_01AB ) && var_0._id_01AB == self._id_01AB )
                continue;

            if ( level._id_3D7E && var_0._id_01AB._id_01BC["team"] == self._id_0278 )
                continue;
        }

        if ( !_func_0032( self._id_0999, var_0._id_01A8 + ( 0, 0, 50 ), 0, self ) || !_func_0032( self _meth_806E( level._id_21BD[self._id_21BE]._id_3D0C ) + ( 0, 0, 5 ), var_0._id_01A8 + ( 0, 0, 50 ), 0, self ) && !_func_0032( self _meth_806E( level._id_21BD[self._id_21BE]._id_3D0D ) + ( 0, 0, 5 ), var_0._id_01A8 + ( 0, 0, 50 ), 0, self ) && !_func_0032( self _meth_806E( level._id_21BD[self._id_21BE]._id_3D0E ) + ( 0, 0, 5 ), var_0._id_01A8 + ( 0, 0, 50 ), 0, self ) && !_func_0032( self _meth_806E( level._id_21BD[self._id_21BE]._id_3D0F ) + ( 0, 0, 5 ), var_0._id_01A8 + ( 0, 0, 50 ), 0, self ) )
            continue;

        self _meth_82D3( "ims_trigger" );

        if ( _func_00F1( var_0 ) && var_0 _id_0454::_id_0536( "specialty_delaymine" ) )
        {
            var_0 notify( "triggered_ims" );
            wait( level._id_12FF );

            if ( !_func_0012( self._id_09B2 ) )
                break;
        }
        else
            wait( level._id_21BD[self._id_21BE]._id_1EF6 );

        if ( _func_0012( self._id_181A ) && !_func_0012( self._id_181A._id_190B ) )
            _id_18FD( var_0, self._id_181A, self._id_2669 );
        else if ( _func_0012( self._id_181B ) && !_func_0012( self._id_181B._id_190B ) )
            _id_18FD( var_0, self._id_181B, self._id_266A );
        else if ( _func_0012( self._id_181C ) && !_func_0012( self._id_181C._id_190B ) )
            _id_18FD( var_0, self._id_181C, self._id_266B );
        else if ( _func_0012( self._id_181D ) && !_func_0012( self._id_181D._id_190B ) )
            _id_18FD( var_0, self._id_181D, self._id_266C );

        self._id_09AE--;

        if ( self._id_09AE <= 0 )
            break;

        wait 2.0;

        if ( !_func_0012( self._id_01AB ) )
            break;
    }

    if ( _func_0012( self._id_0E20 ) && _func_0012( self._id_01AB ) && self._id_0E20 == self._id_01AB )
        return;

    self notify( "death" );
}

_id_18FD( var_0, var_1, var_2 )
{
    _func_007E( level._id_0514["ims_sensor_explode"], var_2._id_01A8 );
    var_2 _meth_82E8();
    var_1._id_190B = 1;
    var_1 _meth_8011();
    var_1 _meth_816E( 3600, self._id_09A9 );
    var_1 _meth_8165( self._id_0999, self._id_09A9, self._id_09A9 * 0.25, self._id_09A9 * 0.25 );

    if ( _func_0012( var_1._id_250A ) )
    {
        if ( _func_0012( self._id_01AB ) )
            self._id_01AB._id_21BB = var_1._id_250A;

        var_1._id_250A _meth_8165( self._id_0999 + self._id_250D, self._id_09A9, self._id_09A9 * 0.25, self._id_09A9 * 0.25 );
        var_1._id_250A thread _id_131F( 5.0 );
    }

    var_1 _meth_82D3( "ims_launch" );
    var_1 waittill( "movedone" );
    _func_007E( level._id_0514["ims_sensor_explode"], var_1._id_01A8 );
    var_3 = [];
    var_3[0] = var_0._id_01A8;

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        if ( _func_0012( self._id_01AB ) )
        {
            _func_00C1( "ims_projectile_mp", var_1._id_01A8, var_3[var_4], self._id_01AB );
            continue;
        }

        _func_00C1( "ims_projectile_mp", var_1._id_01A8, var_3[var_4] );
    }

    var_2 _meth_802B();
    var_1 _meth_802B();
}

_id_131F( var_0 )
{
    self endon( "death" );
    level _id_047D::_id_4349( var_0 );

    if ( _func_0012( self ) )
        self _meth_802B();
}

_id_21BA()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = level._id_21BD[self._id_21BE]._id_266E;

    while ( var_0 )
    {
        wait 1.0;
        _id_047D::_id_43A9();

        if ( !_func_0012( self._id_0E20 ) )
            var_0 = _func_0049( 0, var_0 - 1.0 );
    }

    self notify( "death" );
}

_id_06CD( var_0 )
{
    level._id_21A5[var_0] = self;
}

_id_31DA( var_0 )
{
    level._id_21A5[var_0] = undefined;
}

_id_21AE()
{
    if ( _func_0012( self._id_2669 ) )
        self._id_2669 _meth_82E8();

    if ( _func_0012( self._id_266A ) )
        self._id_266A _meth_82E8();

    if ( _func_0012( self._id_266B ) )
        self._id_266B _meth_82E8();

    if ( _func_0012( self._id_266C ) )
        self._id_266C _meth_82E8();

    if ( _func_0012( self._id_181A ) )
        self._id_181A _meth_82E8();

    if ( _func_0012( self._id_181B ) )
        self._id_181B _meth_82E8();

    if ( _func_0012( self._id_181C ) )
        self._id_181C _meth_82E8();

    if ( _func_0012( self._id_181D ) )
        self._id_181D _meth_82E8();

    self _meth_82E8();
    self._id_20CB = 1;
}

_id_21B9()
{
    if ( _func_0012( self._id_2669 ) )
        self._id_2669 _meth_82E7();

    if ( _func_0012( self._id_266A ) )
        self._id_266A _meth_82E7();

    if ( _func_0012( self._id_266B ) )
        self._id_266B _meth_82E7();

    if ( _func_0012( self._id_266C ) )
        self._id_266C _meth_82E7();

    if ( _func_0012( self._id_181A ) )
        self._id_181A _meth_82E7();

    if ( _func_0012( self._id_181B ) )
        self._id_181B _meth_82E7();

    if ( _func_0012( self._id_181C ) )
        self._id_181C _meth_82E7();

    if ( _func_0012( self._id_181D ) )
        self._id_181D _meth_82E7();

    self _meth_82E7();
    self._id_20CB = 0;
}
