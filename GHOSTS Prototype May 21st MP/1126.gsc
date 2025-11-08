
_id_21FD()
{
    init_template_table();
    init_class_table();
    level._id_0C12 = 1;
}

init_class_table()
{
    var_0 = "mp/botClassTable.csv";
    level._id_0C79 = [];
    var_1 = _id_0C0E();
    var_2 = 0;

    for (;;)
    {
        var_2++;
        var_3 = _func_00BA( var_0, 0, "botPersonalities", var_2 );
        var_4 = _func_00BA( var_0, 0, "botDifficulties", var_2 );

        if ( !_func_0012( var_3 ) || var_3 == "" )
            break;

        if ( !_func_0012( var_4 ) || var_4 == "" )
            break;

        var_5 = [];
        var_6 = var_1;

        for ( var_8 = _func_00B7( var_6 ); _func_0012( var_8 ); var_8 = _func_00B8( var_6, var_8 ) )
        {
            var_7 = var_6[var_8];
            var_5[var_7] = _func_00BA( var_0, 0, var_7, var_2 );
        }

        __asm_var_clear( 12 )
        __asm_var_clear( 10 )
        var_9 = _func_0070( var_3, "| " );
        var_10 = _func_0070( var_4, "| " );
        var_11 = var_9;

        for ( var_18 = _func_00B7( var_11 ); _func_0012( var_18 ); var_18 = _func_00B8( var_11, var_18 ) )
        {
            var_12 = var_11[var_18];
            var_13 = var_10;

            for ( var_17 = _func_00B7( var_13 ); _func_0012( var_17 ); var_17 = _func_00B8( var_13, var_17 ) )
            {
                var_14 = var_13[var_17];
                var_15 = _id_0C10( var_12, var_14, 1 );
                var_16 = _func_00E3();
                var_16._id_26D7 = var_5;
                var_15._id_26D0[var_15._id_26D0.size] = var_16;
            }

            __asm_var_clear( 5 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 7 )
        __asm_var_clear( 0 )
    }
}

init_template_table()
{
    var_0 = "mp/botTemplateTable.csv";
    level.botloadouttemplates = [];
    var_1 = _id_0C0E();
    var_2 = 0;

    for (;;)
    {
        var_2++;
        var_3 = _func_00BA( var_0, 0, "template_", var_2 );

        if ( !_func_0012( var_3 ) || var_3 == "" )
            break;

        var_4 = "template_" + var_3;
        level.botloadouttemplates[var_4] = [];
        var_5 = var_1;

        for ( var_8 = _func_00B7( var_5 ); _func_0012( var_8 ); var_8 = _func_00B8( var_5, var_8 ) )
        {
            var_6 = var_5[var_8];
            var_7 = _func_00BA( var_0, 0, var_6, var_2 );

            if ( _func_0012( var_7 ) && var_7 != "" )
                level.botloadouttemplates[var_4][var_6] = var_7;
        }

        __asm_var_clear( 3 )
        __asm_var_clear( 0 )
    }
}

_id_0C0E()
{
    var_0 = [];
    var_0[var_0.size] = "loadoutPrimary";
    var_0[var_0.size] = "loadoutPrimaryBuff";
    var_0[var_0.size] = "loadoutPrimaryAttachment";
    var_0[var_0.size] = "loadoutPrimaryAttachment2";
    var_0[var_0.size] = "loadoutPrimaryCamo";
    var_0[var_0.size] = "loadoutPrimaryReticle";
    var_0[var_0.size] = "loadoutSecondary";
    var_0[var_0.size] = "loadoutSecondaryBuff";
    var_0[var_0.size] = "loadoutSecondaryAttachment";
    var_0[var_0.size] = "loadoutSecondaryAttachment2";
    var_0[var_0.size] = "loadoutSecondaryCamo";
    var_0[var_0.size] = "loadoutSecondaryReticle";
    var_0[var_0.size] = "loadoutEquipment";
    var_0[var_0.size] = "loadoutPerk1";
    var_0[var_0.size] = "loadoutPerk2";
    var_0[var_0.size] = "loadoutPerk3";
    var_0[var_0.size] = "loadoutPerk4";
    var_0[var_0.size] = "loadoutPerk5";
    var_0[var_0.size] = "loadoutPerk6";
    var_0[var_0.size] = "loadoutPerk7";
    var_0[var_0.size] = "loadoutPerk8";
    var_0[var_0.size] = "loadoutOffhand";
    var_0[var_0.size] = "loadoutStreakType";
    var_0[var_0.size] = "loadoutStreak1";
    var_0[var_0.size] = "loadoutStreak2";
    var_0[var_0.size] = "loadoutStreak3";
    var_0[var_0.size] = "loadoutCharacterType";
    var_0[var_0.size] = "loadoutCharacterImage";
    return var_0;
}

_id_0C10( var_0, var_1, var_2 )
{
    var_3 = var_1 + "_" + var_0;

    if ( !_func_0012( level._id_0C79 ) )
        level._id_0C79 = [];

    if ( !_func_0012( level._id_0C79[var_3] ) && var_2 )
    {
        level._id_0C79[var_3] = _func_00E3();
        level._id_0C79[var_3]._id_26D0 = [];
    }

    if ( _func_0012( level._id_0C79[var_3] ) )
        return level._id_0C79[var_3];
}

_id_0C0F( var_0, var_1 )
{
    var_2 = _id_0C10( var_0, var_1, 0 );

    if ( _func_0012( var_2 ) && _func_0012( var_2._id_26D0 ) && var_2._id_26D0.size > 0 )
    {
        var_3 = _func_003B( var_2._id_26D0.size );
        return var_2._id_26D0[var_3]._id_26D7;
    }
}

_id_0C68( var_0, var_1, var_2 )
{
    var_3 = "mp/attachmentcombos.csv";
    var_4 = _id_0454::_id_1E55( var_0 );

    if ( var_1 != "none" && !_id_0362::_id_08E4( var_4, var_1 ) )
        return 0;

    if ( var_2 != "none" && !_id_0362::_id_08E4( var_4, var_2 ) )
        return 0;

    if ( var_1 == "none" || var_2 == "none" )
        return 1;

    var_5 = _func_00BE( var_3, 0, var_1 );

    if ( var_5 >= 0 )
    {
        var_6 = "no";

        for ( var_7 = 0; var_6 != ""; var_7++ )
        {
            var_6 = _func_00BB( var_3, 0, var_7 );

            if ( var_6 == var_2 )
            {
                var_8 = _func_00BB( var_3, var_5, var_7 );

                if ( var_8 == "no" )
                    return 0;
                else
                    return 1;
            }
        }
    }

    return 1;
}

bot_perk_cost( var_0 )
{
    return _func_0045( _func_00BA( "mp/perktable.csv", 1, var_0, 10 ) );
}

bot_validate_perk( var_0, var_1, var_2 )
{
    var_3 = 8;
    var_4 = 0;
    var_5 = _func_0045( _func_006E( var_1, 11 ) );

    for ( var_6 = var_5 - 1; var_6 > 0; var_6-- )
    {
        var_7 = "loadoutPerk" + var_6;

        if ( var_0 == var_2[var_7] )
            return 0;

        var_4 += bot_perk_cost( var_2[var_7] );
    }

    if ( var_4 + bot_perk_cost( var_0 ) > var_3 )
        return 0;

    return 1;
}

_id_0C11( var_0, var_1, var_2, var_3 )
{
    var_4 = 1;

    switch ( var_2 )
    {
        case "loadoutPrimaryBuff":
            var_4 = _id_046E::_id_2485( var_3, var_1["loadoutPrimary"] );
            break;
        case "loadoutPrimaryAttachment":
            var_4 = _id_0C68( var_1["loadoutPrimary"], var_3, "none" );
            break;
        case "loadoutPrimaryAttachment2":
            var_4 = _id_0C68( var_1["loadoutPrimary"], var_1["loadoutPrimaryAttachment"], var_3 );
            break;
        case "loadoutSecondaryBuff":
            var_4 = _id_046E::_id_2485( var_3, var_1["loadoutSecondary"] );
            break;
        case "loadoutSecondaryAttachment":
            var_4 = _id_0C68( var_1["loadoutSecondary"], var_3, "none" );
            break;
        case "loadoutSecondaryAttachment2":
            var_4 = _id_0C68( var_1["loadoutSecondary"], var_1["loadoutSecondaryAttachment"], var_3 );
            break;
        case "loadoutPrimaryCamo":
            var_4 = !_func_0012( self._id_0C78 ) || var_3 == self._id_0C78;
            break;
        case "loadoutStreak3":
        case "loadoutStreak2":
        case "loadoutStreak1":
            var_4 = _id_0465::_id_0C00( var_3, "bots", undefined, var_1["loadoutStreakType"] );
            break;
        case "loadoutPerk8":
        case "loadoutPerk7":
        case "loadoutPerk6":
        case "loadoutPerk5":
        case "loadoutPerk4":
        case "loadoutPerk3":
        case "loadoutPerk2":
        case "loadoutPerk1":
            var_4 = bot_validate_perk( var_3, var_2, var_1 );
            break;
    }

    return var_4;
}

bot_loadout_choose_from_set( var_0, var_1, var_2, var_3 )
{
    var_4 = "none";
    var_5 = undefined;
    var_6 = 0.0;

    if ( _id_0362::_id_08E4( var_0, "specialty_null" ) )
        var_4 = "specialty_null";

    var_7 = var_0;

    for ( var_11 = _func_00B7( var_7 ); _func_0012( var_11 ); var_11 = _func_00B8( var_7, var_11 ) )
    {
        var_8 = var_7[var_11];
        var_9 = undefined;

        if ( _func_006E( var_8, 0, 9 ) == "template_" )
        {
            var_9 = var_8;
            var_10 = level.botloadouttemplates[var_8][var_3];
            var_8 = bot_loadout_choose_from_set( _func_0070( var_10, "| " ), var_1, var_2, var_3 );

            if ( _func_0012( var_9 ) && _func_0012( self.chosentemplates[var_9] ) )
                return var_8;
        }

        if ( _id_0C11( var_1, var_2, var_3, var_8 ) )
        {
            var_6 += 1.0;

            if ( _func_003C( 1.0 ) <= 1.0 / var_6 )
            {
                var_4 = var_8;
                var_5 = var_9;
            }
        }
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )

    if ( _func_0012( var_5 ) )
        self.chosentemplates[var_5] = 1;

    return var_4;
}

_id_0C0C( var_0 )
{
    self.chosentemplates = [];
    var_1 = var_0;

    for ( var_6 = _func_00B7( var_1 ); _func_0012( var_6 ); var_6 = _func_00B8( var_1, var_6 ) )
    {
        var_2 = var_1[var_6];
        var_3 = _func_0070( var_2, "| " );
        var_4 = bot_loadout_choose_from_set( var_3, var_2, var_0, var_6 );
        var_5 = _func_001C( "bot_Debug" + var_6, "" );

        if ( _func_0012( var_5 ) && var_5 != "" )
            var_4 = var_5;

        var_0[var_6] = var_4;
    }

    __asm_var_clear( 5 )
    return var_0;
}

_id_0C0D()
{
    var_0 = self _meth_8355();
    var_1 = self _meth_835A();

    if ( _func_0012( self._id_0C75 ) )
    {
        var_2 = self._id_0C76 == var_1;
        var_3 = self._id_0C77 == var_0;

        if ( var_2 && var_3 && ( !_func_0012( self._id_1FD9 ) || self._id_1FD9 ) && !_func_0012( self._id_3243 ) )
        {
            if ( _func_003C( 1.0 ) > 0.25 )
                return self._id_0C75;
        }
    }

    var_4 = _id_0C0F( var_0, var_1 );
    var_4 = _id_0C0C( var_4 );

    if ( _func_001C( "squad_match" ) == "1" )
        var_4 = bot_loadout_setup_squad_match( var_4 );

    self._id_0C75 = var_4;
    self._id_0C76 = var_1;
    self._id_0C77 = var_0;

    if ( _func_0012( var_4["loadoutPrimaryCamo"] ) && var_4["loadoutPrimaryCamo"] != "none" )
        self._id_0C78 = var_4["loadoutPrimaryCamo"];

    if ( _func_0012( self._id_3243 ) )
    {
        var_4["loadoutSecondary"] = level._id_0C13;
        self._id_3243 = undefined;
        self._id_0C75 = undefined;
    }

    self._id_01BC["loadoutPerks"] = [];
    var_5 = var_4;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_6 = var_5[var_7];

        if ( _func_006E( var_7, 0, 11 ) == "loadoutPerk" && var_6 != "specialty_null" && var_6 != "none" )
            self._id_01BC["loadoutPerks"][self._id_01BC["loadoutPerks"].size] = var_6;
    }

    __asm_var_clear( 2 )
    return var_4;
}

_id_0C47()
{
    var_0 = self _meth_8355();
    var_1 = self _meth_835A();
    var_2 = _id_0C10( var_0, var_1, 0 );

    if ( _func_0012( var_2 ) && _func_0012( var_2._id_26D0 ) && var_2._id_26D0.size > 0 )
    {
        self._id_0EF2 = ::_id_0C0D;
        return 1;
    }

    var_3 = _func_006E( self._id_0186, 0, self._id_0186.size - 10 );
    self._id_0EF2 = undefined;
    return 0;
}

bot_loadout_setup_squad_match( var_0 )
{
    self._id_01BC["rankxp"] = 0;

    if ( self._id_0278 == "allies" )
    {
        var_1 = level._id_2EEE[0];
        var_2 = level._id_2EEE;

        for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
        {
            var_3 = var_2[var_4];

            if ( _func_00F1( var_3 ) )
            {
                var_1 = var_3;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
        var_5 = level._id_3AE2[self _meth_807B()];
        var_0["loadoutPrimary"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "weapon" );
        var_0["loadoutPrimaryAttachment"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "attachment", 0 );
        var_0["loadoutPrimaryAttachment2"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "attachment", 1 );
        var_0["loadoutPrimaryBuff"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "buff" );
        var_0["loadoutPrimaryCamo"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "camo" );
        var_0["loadoutPrimaryReticle"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 0, "reticle" );
        var_0["loadoutSecondary"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "weapon" );
        var_0["loadoutSecondaryAttachment"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "attachment", 0 );
        var_0["loadoutSecondaryAttachment2"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "attachment", 1 );
        var_0["loadoutSecondaryBuff"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "buff" );
        var_0["loadoutSecondaryCamo"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "camo" );
        var_0["loadoutSecondaryReticle"] = var_1 _meth_80B2( "customClasses", var_5, "weaponSetups", 1, "reticle" );
        var_0["loadoutEquipment"] = var_1 _meth_80B2( "customClasses", var_5, "perks", 0 );
        var_0["loadoutOffhand"] = var_1 _meth_80B2( "customClasses", var_5, "perks", 1 );
        var_0["loadoutCharacterType"] = var_1 _meth_80B2( "customClasses", var_5, "type" );
    }
    else
    {
        var_5 = level._id_3AE2[self _meth_807B()];
        var_0["loadoutPrimary"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "weapon" );
        var_0["loadoutPrimaryAttachment"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "attachment", 0 );
        var_0["loadoutPrimaryAttachment2"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "attachment", 1 );
        var_0["loadoutPrimaryBuff"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "buff" );
        var_0["loadoutPrimaryCamo"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "camo" );
        var_0["loadoutPrimaryReticle"] = _func_021B( "customClasses", var_5, "weaponSetups", 0, "reticle" );
        var_0["loadoutSecondary"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "weapon" );
        var_0["loadoutSecondaryAttachment"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "attachment", 0 );
        var_0["loadoutSecondaryAttachment2"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "attachment", 1 );
        var_0["loadoutSecondaryBuff"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "buff" );
        var_0["loadoutSecondaryCamo"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "camo" );
        var_0["loadoutSecondaryReticle"] = _func_021B( "customClasses", var_5, "weaponSetups", 1, "reticle" );
        var_0["loadoutEquipment"] = _func_021B( "customClasses", var_5, "perks", 0 );
        var_0["loadoutOffhand"] = _func_021B( "customClasses", var_5, "perks", 1 );
        var_0["loadoutCharacterType"] = _func_021B( "customClasses", var_5, "type" );
    }

    return var_0;
}
