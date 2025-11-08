
_id_B17E( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;

    if ( isweapon( var_0 ) )
    {
        var_3 = var_0;
        var_4 = _func_0351( var_0 );
    }
    else
    {
        var_3 = _func_037C( var_0 );
        var_4 = var_0;
    }

    self notify( "weapon_position_change" );
    var_5 = self.weaponinfo[var_4]._id_033E;

    if ( var_1 != "none" && isdefined( self._id_0DDF._id_10DC1[var_1] ) && self._id_0DDF._id_10DC1[var_1] == var_3 )
        return;

    _id_4889();

    if ( var_5 != "none" )
        _id_4891( var_3 );

    if ( var_1 == "none" )
    {
        _id_FC0F();
        return;
    }

    if ( !_func_0375( self._id_0DDF._id_10DC1[var_1] ) )
        _id_4891( self._id_0DDF._id_10DC1[var_1] );

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( var_2 && ( var_1 == "left" || var_1 == "right" ) )
    {
        _id_1DBE( var_3, var_1 );
        self.weapon = var_3;
    }
    else
        _id_1DBE( var_3, var_1 );

    _id_FC0F();
}

_id_4891( var_0 )
{
    var_1 = _func_0351( var_0 );
    self._id_0DDF._id_10DC1[self.weaponinfo[var_1]._id_033E] = undefined;
    self.weaponinfo[var_1]._id_033E = "none";
}

_id_1DBE( var_0, var_1 )
{
    var_2 = _func_0351( var_0 );
    self.weaponinfo[var_2]._id_033E = var_1;
    self._id_0DDF._id_10DC1[var_1] = var_0;

    if ( !_func_0375( self._id_0DDF._id_10DC2[var_1] ) )
    {
        self notify( "end_weapon_drop_" + var_1 );
        self._id_0DDF._id_10DC2[var_1] = undefined;
    }
}

_id_6E72( var_0 )
{
    var_1 = self._id_0DDF._id_10DC1[var_0];

    if ( _func_0375( var_1 ) )
        return self._id_0DDF._id_10DC2[var_0];

    return var_1;
}

_id_4889()
{
    var_0 = [];
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";
    var_0[var_0.size] = "thigh";
    self _meth_8201();

    foreach ( var_2 in var_0 )
    {
        var_3 = _id_6E72( var_2 );

        if ( _func_0375( var_3 ) )
            continue;

        if ( _func_027D( var_3 ) == "riotshield" && isdefined( self._id_D9DC ) )
        {
            if ( isdefined( self._id_D9D6 ) && self._id_D9D6 )
            {
                _func_019B( scripts\engine\_utility::_id_6A5F( "riot_shield_dmg" ), self, "TAG_BRASS" );
                self._id_D9D6 = undefined;
            }
        }
    }

    self _meth_8418();
}

_id_FC0F()
{
    var_0 = [];
    var_1 = [];
    var_2 = [];
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";
    var_0[var_0.size] = "thigh";

    foreach ( var_4 in var_0 )
    {
        var_5 = var_1.size;
        var_6 = _id_6E72( var_4 );

        if ( !_func_0375( var_6 ) && !_func_0373( var_6 ) )
        {
            var_7 = _func_0351( var_6 );

            if ( self.weaponinfo[var_7]._id_FE32 && !self.weaponinfo[var_7]._id_754D )
                var_6 = var_6 _meth_8669( var_6._id_028D );
        }

        if ( isdefined( var_6 ) )
        {
            var_8 = _id_6DB4( var_4 );

            if ( self _meth_817E( var_8 ) )
            {
                var_1[var_5] = var_6;
                var_2[var_2.size] = var_8;
            }
        }
    }

    self _meth_8418( var_1[0], var_2[0], var_1[1], var_2[1], var_1[2], var_2[2], var_1[3], var_2[3] );
    self _meth_886C();
}

_id_6DB4( var_0 )
{
    switch ( var_0 )
    {
        case "chest":
            return "tag_stowed_chest";
        case "back":
            return "tag_stowed_back";
        case "left":
            return "tag_weapon_left";
        case "right":
            return "tag_weapon_right";
        case "hand":
            return "tag_accessory_right";
        case "thigh":
            return "tag_stowed_thigh";
        default:
            break;
    }
}

_id_5008( var_0 )
{
    var_1 = _func_0351( var_0 );
    var_2 = self.weaponinfo[var_1]._id_033E;

    if ( !istrue( self._id_A57F ) && self._id_0188 && var_2 != "none" )
        thread _id_5077( var_0, var_2 );

    _id_4891( var_0 );

    if ( var_0 == self.weapon )
        self.weapon = _func_0374();

    if ( var_0 == self._id_034C )
        self._id_034C = _func_0374();

    if ( var_0 == self._id_03B5 )
        self._id_03B5 = _func_0374();

    if ( var_0 == self._id_03D6 )
    {
        if ( !_func_0373( self._id_034C ) )
            _id_5008( self._id_034C );

        self._id_03D6 = _func_0374();
    }
}

_id_5007( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self.weapon;

    if ( _func_0373( var_0 ) )
        return;

    _id_4889();
    _id_5008( var_0 );

    if ( _func_0373( self._id_034C ) )
    {
        if ( !_func_0373( self.weapon ) )
            self._id_034C = self.weapon;
        else if ( !_func_0373( self._id_03B5 ) )
            self._id_034C = self._id_03B5;
        else if ( !_func_0373( self._id_03D6 ) )
            self._id_034C = self._id_03D6;

        if ( self._id_034C == self._id_03B5 )
            self._id_03B5 = _func_0374();
    }

    _id_FC0F();
}

_id_5009()
{
    if ( !isdefined( self._id_0DDF ) || !isdefined( self._id_0DDF._id_10DC1 ) )
        return;

    var_0 = [];
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";
    var_0[var_0.size] = "thigh";
    _id_4889();

    foreach ( var_2 in var_0 )
    {
        var_3 = self._id_0DDF._id_10DC1[var_2];

        if ( _func_0375( var_3 ) )
            continue;

        var_4 = _func_0351( var_3 );
        self.weaponinfo[var_4]._id_033E = "none";
        self._id_0DDF._id_10DC1[var_2] = undefined;

        if ( !istrue( self._id_A57F ) && self._id_0188 )
            thread _id_5077( var_3, var_2 );
    }

    self.weapon = _func_0374();
    _id_FC0F();
}

_id_5077( var_0, var_1 )
{
    if ( self _meth_81DE() )
        return "none";

    self._id_0DDF._id_10DC2[var_1] = var_0;
    var_2 = var_0;
    var_3 = var_0.basename;

    if ( issubstr( tolower( var_3 ), "_ai" ) )
    {
        var_3 = _func_00D6( var_3, 0, var_3.size - 3 );
        var_2 = makeweapon( var_3, var_0._id_0070 );
    }

    thread _id_D538( var_2 );

    if ( _func_0102( self ) )
    {
        if ( isdefined( level._id_5044 ) )
            self thread [[ level._id_5044 ]]( var_2, var_1 );
        else
            self _meth_862D( var_2, var_1 );
    }
    else if ( _id_3111( self ) )
    {
        if ( var_1 == "back" || var_1 == "thigh" )
            var_4 = "tag_stowed_" + var_1;
        else
            var_4 = "tag_weapon_" + var_1;

        if ( !scripts\engine\_utility::_id_75BB( self.model, var_4 ) )
        {
            self _meth_80C5( var_2, var_1, 0 );
            self endon( "end_weapon_drop_" + var_1 );
            waitframe;
            return;
        }

        var_5 = self _meth_817B( var_4 );
        self endon( "end_weapon_drop_" + var_1 );
        waitframe;

        if ( !isdefined( self ) )
            return;

        var_6 = self _meth_817B( var_4 );
        var_7 = self _meth_817A( var_4 );
        var_8 = _func_0351( var_2 );
        var_9 = spawn( "weapon_" + var_8, var_6 );
        var_9.angles = var_7;
        var_10 = var_6 - var_5;
        var_11 = vectornormalize( var_10 );
        var_12 = 20;
        var_13 = 50;
        var_14 = _func_0149( _func_0131( var_10 ) * var_12, var_13 );
        var_15 = var_11 * var_14;
        var_16 = ( 0, 0, 950 );
        var_17 = var_6 + var_11 * -1;
        var_18 = var_15 + var_16;

        if ( weaponclass( var_2 ) == "pistol" )
            var_18 *= 0.5;

        var_9 _meth_8255( var_17, var_18 );
    }
    else
    {
        self _meth_80C5( var_2, var_1, 0 );
        self endon( "end_weapon_drop_" + var_1 );
        waitframe;
    }

    if ( !isdefined( self ) )
        return;

    if ( _func_0102( self ) && !isalive( self ) )
        return;

    _id_4889();
    self._id_0DDF._id_10DC2[var_1] = undefined;
    _id_FC0F();
}

_id_3111( var_0 )
{
    if ( !getdvarint( "#x3acf4f82edff1b29f", 0 ) )
        return 0;

    if ( !scripts\common\utility::issp() )
        return 0;

    if ( !isdefined( var_0._id_026E ) )
        return 0;

    if ( !isplayer( var_0._id_026E ) )
        return 0;

    if ( _func_010E( var_0._id_0149 ) )
        return 1;

    var_1 = 300;

    if ( _func_0057( var_0._id_026E.origin, var_0.origin ) < var_1 )
        return 0;

    return 1;
}

_id_D538( var_0 )
{
    self waittill( "weapon_dropped", var_1 );
    var_1 endon( "death" );

    if ( isdefined( var_0 ) && _id_8AE3( var_0 ) )
    {
        if ( isdefined( var_1 ) )
        {
            var_1 _meth_84FB();
            var_1 thread _id_10D7A( var_0 );
            var_2 = _func_00D6( var_1._id_00E8, 7, var_1._id_00E8.size );
            var_1 _id_D6BE( var_2, self );
        }
    }
}

_id_8AE3( var_0 )
{
    if ( var_0._id_0249 )
        return 0;

    return 1;
}

_id_10D7A( var_0 )
{
    self endon( "death" );
    self endon( "timeout" );
    thread _id_10D7B( 2 );
    self waittill( "collision", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
    var_9 = _func_02C9( var_4 );
    var_10 = _func_00D6( var_9["name"], 9 );

    if ( var_10 == "user_terrain1" )
        var_10 = "user_terrain_1";

    if ( isdefined( var_0._id_00E8 ) && isdefined( self ) )
    {
        var_11 = "weap_drop_med";

        switch ( var_0._id_00E8 )
        {
            case "rifle":
                var_11 = "weap_drop_med";
                break;
            case "smg":
                var_11 = "weap_drop_small";
                break;
            case "mg":
                var_11 = "weap_drop_xlarge";
                break;
            case "spread":
                var_11 = "weap_drop_large";
                break;
            case "sniper":
                var_11 = "weap_drop_large";
                break;
            case "pistol":
                var_11 = "weap_drop_pistol";
                break;
            case "grenade":
                var_11 = "weap_drop_launcher";
                break;
            case "rocketlauncher":
                var_11 = "weap_drop_launcher";
                break;
        }

        if ( _func_0204( var_11 ) )
            self _meth_8280( var_11, var_10 );
        else if ( getdvarint( "#x35bc54bd882c1d8a6", 1 ) == 1 )
            return;
    }
}

_id_10D7B( var_0 )
{
    wait(var_0);
    self notify( "timeout" );
}

_id_6898()
{
    if ( !isdefined( self._id_DA2A ) )
    {
        if ( !isdefined( self._id_DA32 ) )
            return 0;

        return scripts\engine\_utility::_id_6896( self._id_DA32 );
    }

    return scripts\engine\_utility::_id_6896( self._id_DA2A _meth_8176() );
}

_id_6895()
{
    var_0 = _id_6C2C();

    if ( self.script == "cover_crouch" && isdefined( self._id_0DDF._id_3DE8 ) && self._id_0DDF._id_3DE8 == "lean" )
        var_0 -= anim._id_3DD7;

    return var_0;
}

_id_6C2C()
{
    if ( !isdefined( self._id_DA2A ) )
    {
        if ( !isdefined( self._id_DA32 ) )
            return 0;

        return scripts\anim\combat_utility.gsc::_id_6C2D( self._id_DA32 );
    }

    return scripts\anim\combat_utility.gsc::_id_6C2D( self._id_DA2A _meth_8176() );
}

_id_BFCB( var_0 )
{
    self endon( "killanimscript" );
    _id_BFCC( var_0 );
}

_id_BFCC( var_0 )
{

}

decidenumshotsforburst()
{
    var_0 = 0;
    var_1 = weaponburstcount( self.weapon );

    if ( var_1 )
        var_0 = var_1;
    else if ( scripts\anim\weaponlist.gsc::_id_FF1C() )
        var_0 = anim._id_D090[randomint( anim._id_D090.size )];
    else if ( self._id_59BA )
        var_0 = anim._id_59BB[randomint( anim._id_59BB.size )];
    else
        var_0 = anim._id_2DAE[randomint( anim._id_2DAE.size )];

    if ( var_0 <= self.bulletsinclip )
        return var_0;

    if ( self.bulletsinclip <= 0 )
        return 1;

    return self.bulletsinclip;
}

decidenumshotsforfull()
{
    var_0 = self.bulletsinclip;

    if ( weaponclass( self.weapon ) == "mg" )
    {
        var_1 = randomfloat( 10 );

        if ( var_1 < 3 )
            var_0 = randomintrange( 2, 6 );
        else if ( var_1 < 8 )
            var_0 = randomintrange( 6, 12 );
        else
            var_0 = randomintrange( 12, 20 );
    }

    return var_0;
}

_id_791B( var_0 )
{
    self.weaponinfo[var_0]._id_754D = 0;
    _id_FC0F();
}

_id_DCFE( var_0 )
{
    self.weaponinfo[var_0]._id_754D = 1;
    _id_FC0F();
}

_id_743C( var_0 )
{
    self endon( "abort_reload" );
    self endon( var_0 + "_finished" );
    var_1 = self.weapon;
    var_2 = _func_0351( var_1 );
    var_3 = undefined;

    if ( self.weaponinfo[var_2]._id_FE32 )
        var_3 = _func_00EE( self.weapon );

    if ( self.weaponinfo[var_2]._id_754D )
    {
        if ( scripts\anim\utility_common.gsc::_id_8AD4() )
            self _meth_827B( "weap_reload_pistol_clipout_npc" );
        else
            self _meth_827B( "weap_reload_smg_clipout_npc" );

        if ( isdefined( var_3 ) )
        {
            _id_791B( var_2 );
            thread _id_5025( var_3, "tag_clip" );
        }
    }

    var_4 = 0;

    while ( !var_4 )
    {
        self waittill( var_0, var_5 );

        if ( !_func_0106( var_5 ) )
            var_5 = [ var_5 ];

        foreach ( var_7 in var_5 )
        {
            switch ( var_7 )
            {
                case "attach clip left":
                    if ( isdefined( var_3 ) )
                    {
                        if ( !istrue( self.weaponinfo[var_2].clipattachedleft ) )
                        {
                            self _meth_801F( var_3, "tag_accessory_left" );

                            if ( isdefined( var_3 ) )
                                self _meth_81AB( "tag_offscreen", var_3 );

                            self.weaponinfo[var_2].clipattachedleft = 1;
                        }
                        else
                        {

                        }
                    }

                    scripts\anim\weaponlist.gsc::_id_C194();
                    continue;
                case "attach clip right":
                    if ( isdefined( var_3 ) )
                    {
                        if ( !istrue( self.weaponinfo[var_2].clipattachedright ) )
                        {
                            self _meth_801F( var_3, "tag_accessory_right" );

                            if ( isdefined( var_3 ) )
                                self _meth_81AB( "tag_offscreen", var_3 );

                            self.weaponinfo[var_2].clipattachedright = 1;
                        }
                        else
                        {

                        }
                    }

                    scripts\anim\weaponlist.gsc::_id_C194();
                    continue;
                case "detach clip nohand":
                    if ( isdefined( var_3 ) )
                    {
                        if ( istrue( self.weaponinfo[var_2].clipattachedright ) )
                        {
                            self _meth_809D( var_3, "tag_accessory_right" );
                            self.weaponinfo[var_2].clipattachedright = undefined;
                        }
                        else
                        {

                        }
                    }

                    continue;
                case "detach clip right":
                    if ( isdefined( var_3 ) )
                    {
                        if ( istrue( self.weaponinfo[var_2].clipattachedright ) )
                        {
                            self _meth_809D( var_3, "tag_accessory_right" );
                            self.weaponinfo[var_2].clipattachedright = undefined;
                        }
                        else
                        {

                        }

                        if ( var_1 == self.weapon )
                            _id_DCFE( var_2 );
                        else
                        {
                            self.weaponinfo[_func_0351( self.weapon )]._id_754D = 1;
                            self.weaponinfo[var_2]._id_754D = 1;
                        }

                        self notify( "clip_detached" );
                    }

                    self._id_0DDF._id_A411 = 0;
                    var_4 = 1;
                    continue;
                case "detach clip left":
                    if ( isdefined( var_3 ) )
                    {
                        if ( istrue( self.weaponinfo[var_2].clipattachedleft ) )
                        {
                            self _meth_809D( var_3, "tag_accessory_left" );
                            self.weaponinfo[var_2].clipattachedleft = undefined;
                        }
                        else
                        {

                        }

                        if ( var_1 == self.weapon )
                            _id_DCFE( var_2 );
                        else
                        {
                            self.weaponinfo[_func_0351( self.weapon )]._id_754D = 1;
                            self.weaponinfo[var_2]._id_754D = 1;
                        }

                        self notify( "clip_detached" );
                    }

                    self._id_0DDF._id_A411 = 0;
                    var_4 = 1;
                    continue;
            }
        }
    }
}

_id_5025( var_0, var_1 )
{

}

_id_A273( var_0, var_1 )
{
    self endon( "killanimscript" );
    var_2 = var_0.origin;
    var_3 = distancesquared( self.origin, var_2 );

    if ( var_3 < 1 )
    {
        self _meth_82A9( var_2 );
        return;
    }

    if ( var_3 > 256 && !self _meth_822C( var_2, !scripts\engine\_utility::_id_0F78() ) )
        return;

    self._id_0260 = 1;
    var_4 = _func_0057( self.origin, var_2 );
    var_5 = int( var_1 * 20 );

    for ( var_6 = 0; var_6 < var_5; var_6++ )
    {
        var_2 = var_0.origin;
        var_7 = self.origin - var_2;
        var_7 = vectornormalize( var_7 );
        var_8 = var_2 + var_7 * var_4;
        var_9 = var_8 + ( var_2 - var_8 ) * ( var_6 + 1 ) / var_5;
        self _meth_82A9( var_9 );
        wait 0.05;
    }

    self._id_0260 = 0;
}

_id_C7A0()
{
    return 1;
}
#using_animtree("generic_human");

_id_B882( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = ::_id_C7A0;

    for ( var_3 = 0; var_3 < var_1 * 10; var_3++ )
    {
        if ( isalive( self._id_0192 ) )
        {
            if ( scripts\anim\utility_common.gsc::_id_31CC() && [[ var_2 ]]() )
                return;
        }

        if ( scripts\anim\utility_common.gsc::_id_8A82() && [[ var_2 ]]() )
            return;

        self _meth_82DB( var_0, %body, 1, 0.1 );
        wait 0.1;
    }
}

_id_F18B( var_0 )
{
    self endon( "killanimscript" );
    _id_B17E( self._id_03B5, "right" );
    _id_06D7::_id_4979();
}

_id_C984()
{
    var_0 = _id_C986();

    if ( var_0 == 0 )
        return;

    self endon( "death" );

    for (;;)
    {
        level waittill( "an_enemy_shot", var_1 );

        if ( var_1 != self )
            continue;

        if ( !isdefined( var_1._id_0192 ) )
            continue;

        if ( !isplayer( var_1._id_0192 ) )
            continue;

        if ( isdefined( level._id_403F ) && level._id_403F == 0 )
            continue;

        thread _id_C985( var_1._id_0192 );
        var_0--;

        if ( var_0 <= 0 )
            return;
    }
}

_id_C986()
{
    var_0 = scripts\common\utility::_id_69DE();

    switch ( var_0 )
    {
        case "easy":
        case "gimp":
            return 2;
        case "medium":
        case "hard":
        case "difficult":
            return 1;
        case "fu":
            return 0;
    }

    return 2;
}

_id_C985( var_0 )
{
    var_1 = _func_014C( var_0, 5000, 800 );
    wait 4.0;
    _func_014E( var_1 );
}

_id_B066()
{
    if ( isdefined( self._id_10DB8 ) && self._id_10DB8 )
        return;

    if ( scripts\engine\_utility::_id_10E76( level._id_032F.origin, level._id_032F _meth_816B(), self.origin, 0.173648 ) )
        return;

    var_0 = undefined;

    if ( distancesquared( self.origin, self._id_0192.origin ) < self._id_39FA * self._id_39FA )
        var_0 = self._id_5E9A;
    else
        var_0 = self._id_5E9B;

    if ( var_0 != self.weapon )
    {
        _id_5ED5( var_0, "primary" );
        self._id_10D1B setmodel( _func_00F2( self._id_5E99 ) );
        self._id_5E99 = var_0;
    }
}

_id_5ED5( var_0, var_1 )
{
    var_2 = undefined;

    if ( isweapon( var_0 ) )
        var_2 = var_0;
    else
        var_2 = [[ level._id_5D69 ]]( var_0 );

    if ( istrue( self._id_CD38 ) || istrue( self._id_CD21 ) )
    {
        _id_06C5::_id_72A1();
        _id_06C5::_id_7292( _func_00EB( var_2 ) );
        return;
    }

    if ( !scripts\common\utility::_id_8B07( var_2 ) )
        scripts\common\utility::_id_82BA( var_2 );

    var_3 = !_func_0373( self.weapon );
    var_4 = scripts\anim\utility_common.gsc::_id_8ACD();
    var_5 = scripts\anim\utility_common.gsc::_id_8AD4();
    var_6 = var_1 == "sidearm";
    var_7 = var_1 == "secondary";
    var_8 = var_1 == "primary";

    if ( var_3 && var_5 != var_6 )
    {
        if ( var_5 )
            var_9 = "none";
        else
            var_9 = "back";

        _id_B17E( self.weapon, var_9 );
        self._id_90C6 = self.weapon;
    }
    else
        self._id_90C6 = var_2;

    if ( var_3 && ( var_4 && var_8 ) )
        self._id_90C6 = self.weapon;
    else
        _id_B17E( var_2, "right" );

    if ( var_6 )
        self._id_03D6 = var_2;
    else if ( var_7 )
        self._id_03B5 = var_2;
    else
        self._id_034C = var_2;

    self.weapon = var_2;
    self.bulletsinclip = _func_026F( self.weapon );
    self notify( "weapon_switch_done" );
    _id_FD87( weaponclass( self.weapon ) );
}

_id_FD87( var_0 )
{
    if ( !isdefined( self._blackboard ) || _id_06BD::_id_23CE() || !isdefined( self._id_1C30 ) || !isdefined( self._id_1C30._id_1A35 ) )
        return;

    var_1 = self _meth_87CD();

    if ( var_0 == "pistol" && _func_031A( var_1 + "_pistol" ) )
        self _meth_87CA( "weapon", var_1 + "_pistol" );
    else if ( var_0 == "mg" && _func_031A( var_1 + "_lmg" ) )
        self _meth_87CA( "weapon", var_1 + "_lmg" );
    else
        self _meth_87CB( "weapon" );
}

_id_56CC()
{
    if ( scripts\anim\utility_common.gsc::_id_8A2E( self._id_03B5 ) )
        return 1;

    if ( weaponclass( self._id_034C ) == "rocketlauncher" )
        return 1;

    return 0;
}

_id_459F( var_0 )
{
    if ( !isdefined( self._id_E9D1 ) )
    {
        if ( istrue( self._id_24FB ) )
            self._id_E9D1 = "thigh";
        else
            self._id_E9D1 = anim._id_E9D2;
    }

    if ( istrue( self._id_CF80 ) )
    {
        if ( isdefined( level._id_5DB9 ) )
        {
            if ( isdefined( self._id_CF81 ) )
            {
                self._id_034C = [[ level._id_5DB9 ]]( self._id_CF81 );
                self._id_CF81 = undefined;
            }

            if ( isdefined( self._id_CF83 ) )
            {
                self._id_03D6 = [[ level._id_5DB9 ]]( self._id_CF83, "sidearm" );
                self._id_CF83 = undefined;
            }

            if ( isdefined( self._id_CF82 ) )
            {
                self._id_03B5 = [[ level._id_5DB9 ]]( self._id_CF82 );
                self._id_CF82 = undefined;
            }
        }
    }
    else if ( !istrue( self._id_FEC7 ) && ( !isdefined( self._id_1210 ) || !( self._id_1210 == "actor_enemy_cp_rus_desert_ar_ak_laser" || self._id_1210 == "actor_enemy_cp_rus_desert_sniper_nvg" ) ) )
    {
        if ( !scripts\common\utility::issp() )
        {
            if ( isweapon( self._id_034C ) )
            {
                var_1 = _func_00EC( self._id_034C );

                if ( !scripts\common\utility::_id_87D4() )
                    var_1 = [[ level._id_5D91 ]]( var_1 );

                if ( var_1 != "none" )
                    self._id_034C = [[ level._id_5D69 ]]( var_1, [], "none", "none" );
            }
            else
                self._id_034C = [[ level._id_5D69 ]]( self._id_034C, [], "none", "none" );

            if ( isweapon( self._id_03B5 ) )
            {
                var_1 = _func_00EC( self._id_03B5 );

                if ( !scripts\common\utility::_id_87D4() )
                    var_1 = [[ level._id_5D91 ]]( var_1 );

                if ( var_1 != "none" )
                    self._id_03B5 = [[ level._id_5D69 ]]( var_1, [], "none", "none" );
            }
            else
                self._id_03B5 = [[ level._id_5D69 ]]( self._id_03B5, [], "none", "none" );

            if ( isweapon( self._id_03D6 ) )
            {
                var_1 = _func_00EC( self._id_03D6 );

                if ( !scripts\common\utility::_id_87D4() )
                    var_1 = [[ level._id_5D91 ]]( var_1 );

                if ( var_1 != "none" )
                    self._id_03D6 = [[ level._id_5D69 ]]( var_1, [], "none", "none" );
            }
            else
                self._id_03D6 = [[ level._id_5D69 ]]( self._id_03D6, [], "none", "none" );
        }
        else
        {
            self._id_034C = [[ level._id_5D69 ]]( self._id_034C, [] );
            self._id_03B5 = [[ level._id_5D69 ]]( self._id_03B5, [] );
            self._id_03D6 = [[ level._id_5D69 ]]( self._id_03D6, [] );
        }
    }

    self._id_10D1F = [];
    scripts\common\utility::_id_82BA( self._id_034C );
    scripts\common\utility::_id_82BA( self._id_03B5 );
    scripts\common\utility::_id_82BA( self._id_03D6 );
    var_2 = self._id_00E8;

    if ( _func_0102( self ) )
        var_2 = self._id_1210;

    var_3 = scripts\engine\_utility::_id_F082( isdefined( self._id_57EE ), self._id_57EE, "" );
    self _meth_8308();
    self._id_0DDF._id_10DC1 = [];
    self._id_0DDF._id_10DC2 = [];
    self._id_90C6 = self.weapon;
    var_4 = scripts\anim\utility_common.gsc::_id_FF1B();
    self._id_0DDF._id_A43F = var_4;

    if ( var_4 )
        thread _id_C984();

    self._id_037B = 100;
    _id_B17E( self._id_034C, "right" );

    if ( scripts\anim\utility_common.gsc::_id_8A2E( self._id_03B5 ) )
        _id_B17E( self._id_03B5, "back" );

    if ( !_func_0373( self._id_03D6 ) && isdefined( self._id_E9D1 ) )
        _id_B17E( self._id_03D6, self._id_E9D1 );

    if ( self.team != "allies" )
        self._id_7505 = 1;

    scripts\anim\weaponlist.gsc::_id_C194();
    _id_FD90( self.weapon );
    thread _id_ABD8();
}

_id_ABD8()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_change", var_0 );
        _id_FD90( var_0 );
    }
}

_id_FD90( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        var_1 = var_0._id_00E8;

        if ( isdefined( self._id_10D1F[var_1] ) )
        {
            self._id_0500 = self._id_10D1F[var_1]._id_9CA8;
            self._id_0501 = self._id_10D1F[var_1].attackercountaccuracymodifier;
        }
        else
        {
            self._id_0500 = 512;
            self._id_0501 = 0.75;
        }
    }
}

_id_8179()
{
    anim._id_A77A = randomintrange( 0, 15 );
    anim._id_A779 = randomintrange( 0, 10 );
    anim._id_A499 = gettime() + randomintrange( 0, 20000 );
    anim._id_A49A = gettime() + randomintrange( 0, 10000 );
    anim._id_A496 = gettime() + randomintrange( 0, 15000 );
    anim._id_A490 = gettime() + randomintrange( 0, 1000 );
}

_id_812A()
{
    level._id_8F88 = [];
    level._id_8F88["axis"] = 0;
    level._id_8F88["allies"] = 0;
    level._id_8F88["team3"] = 0;
    level._id_8F88["neutral"] = 0;
    level._id_8F86 = [];
    level._id_8F86["axis"] = ( 0, 0, 0 );
    level._id_8F86["allies"] = ( 0, 0, 0 );
    level._id_8F86["team3"] = ( 0, 0, 0 );
    level._id_8F86["neutral"] = ( 0, 0, 0 );
    level._id_8F87 = [];
    level._id_8F87["axis"] = ( 0, 0, 0 );
    level._id_8F87["allies"] = ( 0, 0, 0 );
    level._id_8F87["team3"] = ( 0, 0, 0 );
    level._id_8F87["neutral"] = ( 0, 0, 0 );
    level._id_8F85 = [];
    level._id_11DA = [];
    level._id_11DA["axis"] = 0;
    level._id_11DA["allies"] = 0;
    level._id_11DA["team3"] = 0;
    level._id_11DA["neutral"] = 0;
    level._id_11DC = 2000;
    level._id_11DB = 3;
}

_id_821E()
{
    anim._id_9D78["c6"] = 0;
    anim._id_9D75["c6"] = 9000;
    anim._id_9D77["c6"] = 0;
    anim._id_9D76["c6"] = 15000;
    anim._id_9D78["seeker"] = 0;
    anim._id_9D75["seeker"] = 9000;
    anim._id_9D77["seeker"] = 0;
    anim._id_9D76["seeker"] = 15000;
}

_id_80C0()
{
    if ( isdefined( anim._id_E497 ) && anim._id_E497 )
        return;

    anim._id_E48C = [];
    anim._id_E48D = [];
    anim._id_E4A8 = [];
    anim._id_E496 = [];
    anim._id_E4A6 = 0;
    anim._id_E497 = 1;
}

_id_8137()
{
    anim._id_18A7 = 0;
    anim._id_3AB5 = 10000;
    anim._id_3AB6 = 6000;
    anim._id_10DD1 = [];
    anim._id_10DD1["c12"] = ::_id_2E0D;
    anim._id_4B44 = [];
    anim._id_10DDB = ::_id_B066;

    if ( !isdefined( anim._id_AC55 ) )
        anim._id_AC55 = [];

    if ( !isdefined( anim._id_AC57 ) )
        anim._id_AC57 = [];

    if ( !isdefined( anim._id_AC52 ) )
        anim._id_AC52 = [];

    if ( !isdefined( anim._id_DA27 ) )
        anim._id_DA27 = scripts\anim\utility.gsc::_id_DA29;

    if ( !isdefined( anim._id_DA34 ) )
        anim._id_DA34 = scripts\anim\utility.gsc::_id_DA33;

    anim._id_5B46 = [];
    anim._id_8FA6 = -100000;
    anim._id_2DAE = scripts\anim\utility.gsc::_id_1B8A( 1, 2, 2, 2, 3, 3, 3, 3, 4, 4, 5 );
    anim._id_59BB = scripts\anim\utility.gsc::_id_1B8A( 2, 3, 3, 3, 4, 4, 4, 5, 5 );
    anim._id_D090 = scripts\anim\utility.gsc::_id_1B8A( 1, 2, 2, 3, 3, 4, 4, 4, 4, 5, 5, 5 );
    anim._id_20F5 = [];
    anim._id_20F4 = 0;
}

_id_2E02()
{
    if ( scripts\anim\utility_common.gsc::_id_FF1B() )
        return "rocket";
    else if ( scripts\anim\utility_common.gsc::_id_FF1A() )
        return "minigun";

    return undefined;
}

_id_2E0D()
{
    self._id_10DC9 = [];

    if ( !_func_0373( self._id_034C ) )
    {
        self.weapon = self._id_034C;
        self._id_10DC9["right"] = _id_2E02();
    }

    if ( !_func_0373( self._id_03B5 ) )
    {
        self.weapon = self._id_03B5;
        self._id_10DC9["left"] = _id_2E02();
    }

    self.weapon = _func_0374();
    self.bulletsinclip = 1;
}

_id_82BD()
{
    level._id_10E3A[0] = -36.8552;
    level._id_10E3A[1] = -27.0095;
    level._id_10E3A[2] = -15.5981;
    level._id_10E3A[3] = -4.37769;
    level._id_10E3A[4] = 17.7776;
    level._id_10E3A[5] = 59.8499;
    level._id_10E3A[6] = 104.808;
    level._id_10E3A[7] = 152.325;
    level._id_10E3A[8] = 201.052;
    level._id_10E3A[9] = 250.244;
    level._id_10E3A[10] = 298.971;
    level._id_10E3A[11] = 330.681;
}

_id_D8A9()
{
    anim._id_BFFF = 60;
    anim._id_BFFE = [];

    for ( var_0 = 0; var_0 < anim._id_BFFF; var_0++ )
        anim._id_BFFE[var_0] = var_0;

    for ( var_0 = 0; var_0 < anim._id_BFFF; var_0++ )
    {
        var_1 = randomint( anim._id_BFFF );
        var_2 = anim._id_BFFE[var_0];
        anim._id_BFFE[var_0] = anim._id_BFFE[var_1];
        anim._id_BFFE[var_1] = var_2;
    }
}

_id_D8C7()
{
    self endon( "death" );
    scripts\engine\_utility::_id_5C24( "load_finished" );

    if ( isdefined( anim._id_10DD1 ) && isdefined( anim._id_10DD1[self._id_04B9] ) )
        self [[ anim._id_10DD1[self._id_04B9] ]]();
    else
        _id_459F();
}

_id_D6BE( var_0, var_1, var_2 )
{
    if ( isdefined( var_1._id_CC97 ) )
        self _meth_81F5( var_1._id_CC97, var_1._id_CC98 );
    else if ( isdefined( var_1._id_CC98 ) )
        self _meth_81F5( var_1._id_CC97, var_1._id_CC98 );

    if ( isdefined( var_1._id_CC95 ) )
        self _meth_81F5( var_1._id_CC95, var_1._id_CC96, undefined, 1 );
    else if ( isdefined( var_1._id_CC96 ) )
        self _meth_81F5( var_1._id_CC95, var_1._id_CC96, undefined, 1 );

    if ( isdefined( var_1._id_CC99 ) )
        self _meth_81F5( _func_026F( self ), _func_027A( self ) );

    if ( istrue( var_2 ) )
        self _meth_81F5( 1, 6, 0, 1 );
    else if ( issubstr( var_0, "ub_golf25_sp" ) || issubstr( var_0, "ub_mike203_sp" ) )
        self _meth_81F5( 1, 1, 0, 1 );
}
