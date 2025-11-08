
_id_D7CE( var_0 )
{
    var_1 = var_0._id_0481;

    if ( !isdefined( var_1 ) )
        var_1 = "";

    if ( _id_57C9( var_0 ) )
    {
        var_0 _meth_81A5();
        return;
    }

    if ( _id_57C3( var_0 ) )
    {
        var_0 _meth_81A5();
        var_0 notsolid();

        if ( isdefined( var_0._id_03EA ) && var_0._id_03EA & 1 )
        {
            if ( isdefined( var_0._id_CD0F ) )
                var_0 _meth_8093();
        }

        return;
    }

    if ( _id_57C2( var_0 ) )
    {
        var_0 _meth_81A5();
        var_0 notsolid();

        if ( isdefined( var_0._id_03EA ) && var_0._id_03EA & 1 )
            var_0 _meth_8093();

        return;
    }
}

_id_10C4( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2 ) )
            continue;

        if ( isdefined( var_2._id_CE28 ) )
        {
            var_2._id_0397 = var_2._id_CE28;
            level._id_7F7B[level._id_7F7B.size] = var_2;
            continue;
        }

        if ( isdefined( var_2._id_0397 ) )
        {
            var_3 = 1;

            if ( !isdefined( var_2.angles ) )
                var_2.angles = ( 0, 0, 0 );

            level._id_7F7B[level._id_7F7B.size] = var_2;
        }
    }
}

_id_C48E( var_0 )
{
    foreach ( var_3, var_2 in var_0 )
    {
        if ( isdefined( var_2._id_0394 ) && var_2._id_0394 )
            level._id_EA6A[var_3] = undefined;
    }
}

_id_D86A()
{
    level._id_7F7B = [];
    level._id_57CC = [];
    var_0 = _func_0097( "script_brushmodel", "classname" );
    var_1 = _func_0097( "script_model", "classname" );

    foreach ( var_3 in var_1 )
        var_0[var_0.size] = var_3;

    foreach ( var_6 in var_0 )
    {
        if ( isdefined( var_6._id_CE28 ) )
            var_6._id_0397 = var_6._id_CE28;

        if ( isdefined( var_6._id_9B9C ) )
            continue;

        if ( isdefined( var_6._id_0397 ) )
            _id_D7CE( var_6 );
    }

    _id_10C4( _func_0097( "script_brushmodel", "classname" ) );
    _id_10C4( _func_0097( "script_model", "classname" ) );
    _id_10C4( level._id_EA6A );

    if ( !isdefined( level._id_3FE3 ) )
        level._id_3FE3 = [];

    var_8 = [];
    var_8["exploderchunk visible"] = 1;
    var_8["exploderchunk"] = 1;
    var_8["exploder"] = 1;

    foreach ( var_10 in level._id_7F7B )
    {
        var_6 = scripts\engine\_utility::_id_3FC9( var_10._id_CD65, 1 );
        var_6._id_FF27 = [];
        var_6._id_FF27["origin"] = var_10.origin;
        var_6._id_FF27["angles"] = var_10.angles;
        var_6._id_FF27["delay"] = var_10._id_0393;
        var_6._id_FF27["delay_post"] = var_10._id_CCFF;
        var_6._id_FF27["firefx"] = var_10._id_CD3E;
        var_6._id_FF27["firefxdelay"] = var_10._id_CD3F;
        var_6._id_FF27["firefxsound"] = var_10._id_CD40;
        var_6._id_FF27["earthquake"] = var_10._id_0395;
        var_6._id_FF27["rumble"] = var_10._id_03A1;
        var_6._id_FF27["damage"] = var_10._id_0392;
        var_6._id_FF27["damage_radius"] = var_10._id_03A0;
        var_6._id_FF27["soundalias"] = var_10._id_CE4B;
        var_6._id_FF27["repeat"] = var_10._id_CE31;
        var_6._id_FF27["delay_min"] = var_10._id_CCFD;
        var_6._id_FF27["delay_max"] = var_10._id_CCFB;
        var_6._id_FF27["target"] = var_10._id_047E;
        var_6._id_FF27["ender"] = var_10._id_CD2A;
        var_6._id_FF27["physics"] = var_10._id_CE1E;
        var_6._id_FF27["type"] = "exploder";
        var_6._id_FF27["dotraces"] = var_10._id_03A2;
        var_6._id_FF27["envonly"] = var_10._id_0396;

        if ( !isdefined( var_6._id_FF27["angles"] ) )
            var_6._id_FF27["angles"] = ( 0, 0, 0 );

        var_6 _id_06CE::_id_D216();

        if ( !isdefined( var_10._id_CD65 ) )
            var_6._id_FF27["fxid"] = "No FX";
        else
            var_6._id_FF27["fxid"] = var_10._id_CD65;

        var_6._id_FF27["exploder"] = var_10._id_0397;

        if ( !isdefined( var_6._id_FF27["delay"] ) )
            var_6._id_FF27["delay"] = 0;

        if ( isdefined( var_10._id_047E ) )
        {
            var_11 = _func_0097( var_6._id_FF27["target"], "targetname" )[0];

            if ( isdefined( var_11 ) )
            {
                var_12 = var_11.origin;
                var_6._id_FF27["angles"] = vectortoangles( var_12 - var_6._id_FF27["origin"] );
            }
            else
            {
                var_11 = scripts\engine\_utility::_id_67AA( var_6._id_FF27["target"] );

                if ( isdefined( var_11 ) )
                {
                    var_12 = var_11.origin;
                    var_6._id_FF27["angles"] = vectortoangles( var_12 - var_6._id_FF27["origin"] );
                }
            }
        }

        if ( _func_02DD( var_10 ) )
        {
            var_6.model = var_10;

            if ( isdefined( var_6.model._id_CDC1 ) )
                _func_01AC( var_6.model._id_CDC1 );
        }
        else if ( var_10._id_00EC == "script_brushmodel" || isdefined( var_10.model ) )
        {
            var_6.model = var_10;
            var_6.model._id_4B13 = var_10._id_CD0F;
        }

        if ( isdefined( var_10._id_0481 ) && isdefined( var_8[var_10._id_0481] ) )
            var_6._id_FF27["exploder_type"] = var_10._id_0481;
        else
            var_6._id_FF27["exploder_type"] = "normal";

        if ( isdefined( var_10._id_9B9C ) )
        {
            var_6._id_FF27["masked_exploder"] = var_10.model;
            var_6._id_FF27["masked_exploder_spawnflags"] = var_10._id_03EA;
            var_6._id_FF27["masked_exploder_script_disconnectpaths"] = var_10._id_CD0F;
            var_10 delete();
        }

        var_6 _id_06CE::_id_BA24();
        var_13 = var_6._id_FF27["exploder"];

        if ( !isdefined( level._id_57CC[var_13] ) )
            level._id_57CC[var_13] = [];

        level._id_57CC[var_13][level._id_57CC[var_13].size] = var_6;
    }

    level._id_7F7B = undefined;
    _id_C48E( level._id_EA6A );
}

_id_57C1( var_0, var_1 )
{
    if ( !scripts\engine\_utility::_id_5C0C( var_0 ) )
        scripts\engine\_utility::_id_5C11( var_0 );

    scripts\engine\_utility::_id_5C24( var_0 );

    foreach ( var_3 in var_1 )
    {
        foreach ( var_5 in level._id_3FE4[var_3] )
            var_5 scripts\engine\_utility::_id_0EB3();
    }
}

_id_57C3( var_0 )
{
    return isdefined( var_0._id_0481 ) && var_0._id_0481 == "exploder";
}

_id_57C9( var_0 )
{
    return var_0.model == "fx" && ( !isdefined( var_0._id_0481 ) || var_0._id_0481 != "exploderchunk" );
}

_id_57C2( var_0 )
{
    return isdefined( var_0._id_0481 ) && var_0._id_0481 == "exploderchunk";
}

_id_DC3C( var_0 )
{
    var_0 += "";
    var_1 = _id_6495();

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( _func_02DD( var_3.model ) )
                continue;

            if ( !_id_57C9( var_3.model ) && !_id_57C3( var_3.model ) && !_id_57C2( var_3.model ) )
                var_3.model _meth_83C3();

            if ( isdefined( var_3._id_2C3F ) )
                var_3.model _meth_83C3();
        }
    }
}

_id_6495( var_0 )
{
    var_1 = [];

    if ( level._id_3FD9 )
        var_1 = _id_641E( var_0 );
    else if ( isdefined( level._id_3FE4 ) && isdefined( level._id_3FE4[var_0] ) )
        var_1 = level._id_3FE4[var_0];

    if ( isdefined( level._id_57CC ) && isdefined( level._id_57CC[var_0] ) )
    {
        foreach ( var_3 in level._id_57CC[var_0] )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_641E( var_0 )
{

}

_id_E894( var_0, var_1, var_2 )
{
    var_0 += "";
    var_3 = 0;
    var_4 = _id_6495( var_0 );

    if ( isdefined( var_4 ) )
    {
        foreach ( var_6 in var_4 )
        {
            if ( !isdefined( var_6._id_9834 ) )
                continue;

            if ( isdefined( var_6._id_9845 ) )
            {
                var_6._id_9845 _meth_83F0();
                var_6._id_9845 delete();
            }

            var_6._id_9834 delete();
            var_3 = 1;
        }
    }

    if ( !_id_DBCB() && ( _func_03B0() || !var_3 ) )
        _id_E889( var_0, var_1, var_2 );
}

_id_E889( var_0, var_1, var_2 )
{
    if ( _func_03B0() )
    {
        _func_039C( var_0, var_1, var_2 );
        return;
    }

    if ( !_id_8705( var_0 ) )
        return;

    var_3 = int( var_0 );
    _func_039C( var_3, var_1, var_2 );
}

_id_6494( var_0 )
{
    var_0 += "";
    var_1 = [];
    var_2 = _id_6495( var_0 );

    if ( isdefined( var_2 ) )
        var_1 = var_2;

    return var_1;
}

_id_78AD( var_0 )
{
    var_0 += "";
    var_1 = _id_6495( var_0 );

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( _func_02DD( var_3.model ) )
                continue;

            if ( isdefined( var_3.model ) )
                var_3.model _meth_81A5();
        }
    }
}

_id_4712( var_0 )
{
    var_0 += "";
    var_1 = _id_6495( var_0 );

    if ( isdefined( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            if ( _func_02DD( var_3.model ) )
                continue;

            if ( isdefined( var_3.model ) )
                var_3.model delete();
        }
    }

    level notify( "killexplodertridgers" + var_0 );
}

_id_57BD()
{
    if ( isdefined( self._id_FF27["delay"] ) )
        var_0 = self._id_FF27["delay"];
    else
        var_0 = 0;

    if ( isdefined( self._id_FF27["damage_radius"] ) )
        var_1 = self._id_FF27["damage_radius"];
    else
        var_1 = 128;

    var_2 = self._id_FF27["damage"];
    var_3 = self._id_FF27["origin"];

    if ( isdefined( self._id_FF27["envonly"] ) )
        var_4 = self._id_FF27["envonly"];
    else
        var_4 = 0;

    if ( isdefined( self._id_FF27["dotraces"] ) )
        var_5 = self._id_FF27["dotraces"];
    else
        var_5 = 1;

    if ( var_2 <= 0 )
        return;

    wait(var_0);
    _func_01B9( var_3, var_1, var_2, var_2, undefined, "MOD_EXPLOSIVE", undefined, var_4, var_5 );
}

_id_0EB4()
{
    if ( isdefined( self._id_FF27["firefx"] ) )
        thread _id_5B2F();

    if ( isdefined( self._id_FF27["fxid"] ) && self._id_FF27["fxid"] != "No FX" )
        thread _id_319C();
    else if ( isdefined( self._id_FF27["soundalias"] ) && self._id_FF27["soundalias"] != "nil" )
        thread _id_E052();

    if ( isdefined( self._id_FF27["loopsound"] ) && self._id_FF27["loopsound"] != "nil" )
        thread _id_5109();

    if ( isdefined( self._id_FF27["damage"] ) )
        thread _id_57BD();

    if ( isdefined( self._id_FF27["earthquake"] ) )
        thread _id_57BF();

    if ( isdefined( self._id_FF27["rumble"] ) )
        thread _id_57C7();

    if ( self._id_FF27["exploder_type"] == "exploder" )
        thread _id_2C3E();
    else if ( self._id_FF27["exploder_type"] == "exploderchunk" || self._id_FF27["exploder_type"] == "exploderchunk visible" )
        thread _id_2C40();
    else
        thread _id_2C3D();
}

_id_2C3D()
{
    var_0 = self._id_FF27["exploder"];

    if ( isdefined( self._id_FF27["delay"] ) )
        wait(self._id_FF27["delay"]);
    else
        waitframe;

    if ( !isdefined( self.model ) )
        return;

    if ( _func_02DD( self.model ) )
        return;

    if ( scripts\common\utility::issp() && isdefined( self.model._id_00E8 ) )
    {
        if ( self.model._id_03EA & 1 )
            self.model call [[ level._id_6016["connectPaths"] ]]();
    }

    if ( level._id_3FD9 )
    {
        if ( isdefined( self._id_57B7 ) )
            return;

        self._id_57B7 = 1;
        self.model _meth_81A5();
        self.model notsolid();
        wait 3;
        self._id_57B7 = undefined;
        self.model _meth_83C3();
        self.model solid();
        return;
    }

    if ( !isdefined( self._id_FF27["fxid"] ) || self._id_FF27["fxid"] == "No FX" )
        self._id_FF27["exploder"] = undefined;

    waittillframeend;
    self.model delete();
}

_id_2C40()
{
    if ( isdefined( self._id_FF27["delay"] ) )
        wait(self._id_FF27["delay"]);

    var_0 = undefined;

    if ( isdefined( self._id_FF27["target"] ) )
        var_0 = scripts\engine\_utility::_id_67AA( self._id_FF27["target"] );

    if ( !isdefined( var_0 ) )
    {
        self.model delete();
        return;
    }

    self.model _meth_83C3();

    if ( isdefined( self._id_FF27["delay_post"] ) )
        wait(self._id_FF27["delay_post"]);

    var_1 = self._id_FF27["origin"];
    var_2 = self._id_FF27["angles"];
    var_3 = var_0.origin;
    var_4 = isdefined( self._id_FF27["physics"] );

    if ( var_4 )
    {
        var_5 = undefined;

        if ( isdefined( var_0._id_047E ) )
            var_5 = var_0 scripts\engine\_utility::_id_67AA();

        if ( isdefined( var_5 ) )
        {
            var_6 = var_0.origin;
            var_7 = vectornormalize( var_5.origin - var_0.origin );
        }
        else
        {
            var_6 = self.model.origin;
            var_7 = vectornormalize( var_3 - self.model.origin );
        }

        var_7 *= self._id_FF27["physics"];
        self.model _meth_8254( var_6, var_7 );
        return;
    }
    else
    {
        var_7 = var_3 - self.model.origin;
        self.model _meth_82A7( var_7, 12 );
        self.model _meth_8237( var_7, 12 );
    }

    if ( level._id_3FD9 )
    {
        if ( isdefined( self._id_57B7 ) )
            return;

        self._id_57B7 = 1;
        wait 3;
        self._id_57B7 = undefined;
        self._id_FF27["origin"] = var_1;
        self._id_FF27["angles"] = var_2;
        self.model _meth_81A5();
        return;
    }

    self._id_FF27["exploder"] = undefined;
    wait 6;
    self.model delete();
}

_id_2C3E()
{
    if ( isdefined( self._id_FF27["delay"] ) )
        wait(self._id_FF27["delay"]);

    var_0 = 0;
    var_1 = undefined;

    if ( !isdefined( self.model._id_CDC1 ) )
    {
        self.model _meth_83C3();
        self.model solid();
    }
    else
    {
        var_0 = 1;
        var_1 = spawn( "script_model", self.model.origin );
        var_1.angles = self.model.angles;
        var_1 setmodel( self.model._id_CDC1 );

        if ( isdefined( self.model._id_0398 ) )
            var_1._id_0398 = self.model._id_0398;
    }

    self._id_2C3F = 1;

    if ( !var_0 && scripts\common\utility::issp() && self.model._id_03EA & 1 )
    {
        if ( !isdefined( self.model._id_4B13 ) )
            self.model call [[ level._id_6016["connectPaths"] ]]();
        else
            self.model call [[ level._id_6016["disconnectPaths"] ]]();
    }

    if ( level._id_3FD9 )
    {
        if ( isdefined( self._id_57B7 ) )
            return;

        self._id_57B7 = 1;
        wait 3;
        self._id_57B7 = undefined;

        if ( !var_0 )
        {
            self.model _meth_81A5();
            self.model notsolid();
        }
        else
            var_1 delete();
    }
}

_id_57C7()
{
    if ( !scripts\common\utility::issp() )
        return;

    _id_57BE();
    level._id_032F _meth_8278( self._id_FF27["rumble"] );
}

_id_57BE()
{
    if ( !isdefined( self._id_FF27["delay"] ) )
        self._id_FF27["delay"] = 0;

    var_0 = self._id_FF27["delay"];
    var_1 = self._id_FF27["delay"] + 0.001;

    if ( isdefined( self._id_FF27["delay_min"] ) )
        var_0 = self._id_FF27["delay_min"];

    if ( isdefined( self._id_FF27["delay_max"] ) )
        var_1 = self._id_FF27["delay_max"];

    if ( var_0 > 0 )
        wait(randomfloatrange( var_0, var_1 ));
}

_id_5109()
{
    if ( isdefined( self._id_9845 ) )
    {
        self._id_9845 _meth_83F0();
        self._id_9845 delete();
    }

    var_0 = self._id_FF27["origin"];
    var_1 = self._id_FF27["loopsound"];
    _id_57BE();
    self._id_9845 = scripts\engine\_utility::_id_B27F( var_1, var_0 );
}

_id_E052()
{
    _id_510A();
}

_id_510A()
{
    var_0 = self._id_FF27["origin"];
    var_1 = self._id_FF27["soundalias"];
    _id_57BE();
    scripts\engine\_utility::_id_B2DA( var_1, var_0 );
}

_id_57BF()
{
    _id_57BE();
    scripts\engine\_utility::_id_4BF4( self._id_FF27["earthquake"], self._id_FF27["origin"] );
}

_id_57C6()
{
    if ( !isdefined( self._id_FF27["soundalias"] ) || self._id_FF27["soundalias"] == "nil" )
        return;

    scripts\engine\_utility::_id_B2DA( self._id_FF27["soundalias"], self._id_FF27["origin"] );
}

_id_5B2F()
{
    var_0 = self._id_FF27["forward"];
    var_1 = self._id_FF27["up"];
    var_2 = undefined;
    var_3 = self._id_FF27["firefxsound"];
    var_4 = self._id_FF27["origin"];
    var_5 = self._id_FF27["firefx"];
    var_6 = self._id_FF27["ender"];

    if ( !isdefined( var_6 ) )
        var_6 = "createfx_effectStopper";

    var_7 = 0.5;

    if ( isdefined( self._id_FF27["firefxdelay"] ) )
        var_7 = self._id_FF27["firefxdelay"];

    _id_57BE();

    if ( isdefined( var_3 ) )
        scripts\engine\_utility::_id_9820( var_3, var_4, 1, var_6 );

    _func_019A( level._id_0BCC[var_5], self._id_FF27["origin"], var_0, var_1 );
}

_id_319C()
{
    if ( isdefined( self._id_FF27["repeat"] ) )
    {
        thread _id_57C6();

        for ( var_0 = 0; var_0 < self._id_FF27["repeat"]; var_0++ )
        {
            _func_019A( level._id_0BCC[self._id_FF27["fxid"]], self._id_FF27["origin"], self._id_FF27["forward"], self._id_FF27["up"] );
            _id_57BE();
        }

        return;
    }

    _id_57BE();

    if ( isdefined( self._id_9834 ) )
        self._id_9834 delete();

    self._id_9834 = _func_020B( scripts\engine\_utility::_id_6A5F( self._id_FF27["fxid"] ), self._id_FF27["origin"], self._id_FF27["forward"], self._id_FF27["up"] );
    _func_024F( self._id_9834 );
    _id_57C6();
}

_id_0EAD( var_0, var_1, var_2 )
{
    var_0 += "";
    level notify( "exploding_" + var_0 );
    var_3 = 0;
    var_4 = _id_6495( var_0 );

    if ( isdefined( var_4 ) )
    {
        foreach ( var_6 in var_4 )
        {
            var_6 scripts\engine\_utility::_id_0EB3();
            var_3 = 1;
        }
    }

    if ( !_id_DBCB() && ( _func_03B0() || !var_3 ) )
        _id_0EA0( var_0, var_1, var_2 );
}

_id_0EA0( var_0, var_1, var_2 )
{
    if ( _func_03B0() )
    {
        _func_0003( var_0, var_1, var_2 );
        return;
    }

    if ( !_id_8705( var_0 ) )
        return;

    var_3 = int( var_0 );
    _func_0003( var_3, var_1, var_2 );
}

_id_8705( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = var_0;

    if ( _func_0120( var_0 ) )
    {
        var_1 = int( var_0 );

        if ( var_1 == 0 && var_0 != "0" )
            return 0;
    }

    return var_1 >= 0;
}

_id_DBCB()
{
    if ( scripts\common\utility::issp() && !_func_03B0() )
        return 1;

    if ( !isdefined( level._id_3FD9 ) )
        scripts\engine\_utility::_id_D19F();

    if ( level._id_3FD9 )
        return 1;
    else
        return getdvar( "#x3e4eb4040dda2b10e" ) != "1";
}

_id_57BC( var_0, var_1, var_2 )
{
    waittillframeend;
    waittillframeend;
    _id_0EAD( var_0, var_1, var_2 );
}

_id_57BB( var_0, var_1, var_2 )
{
    _id_0EAD( var_0, var_1, var_2 );
}
