
_id_21FD()
{
    level._id_0EF5["class0"] = 0;
    level._id_0EF5["class1"] = 1;
    level._id_0EF5["class2"] = 2;
    level._id_0EF5["class3"] = 3;
    level._id_0EF5["class4"] = 4;
    level._id_0EF5["class5"] = 5;
    level._id_0EF5["class6"] = 6;
    level._id_0EF5["class7"] = 7;
    level._id_0EF5["class8"] = 8;
    level._id_0EF5["class9"] = 9;
    level._id_0EF5["class10"] = 10;
    level._id_0EF5["class11"] = 11;
    level._id_0EF5["class12"] = 12;
    level._id_0EF5["class13"] = 13;
    level._id_0EF5["class14"] = 14;
    level._id_0EF5["custom1"] = 0;
    level._id_0EF5["custom2"] = 1;
    level._id_0EF5["custom3"] = 2;
    level._id_0EF5["custom4"] = 3;
    level._id_0EF5["custom5"] = 4;
    level._id_0EF5["custom6"] = 5;
    level._id_0EF5["custom7"] = 6;
    level._id_0EF5["custom8"] = 7;
    level._id_0EF5["custom9"] = 8;
    level._id_0EF5["custom10"] = 9;
    level._id_0EF5["custom11"] = 10;
    level._id_0EF5["custom12"] = 11;
    level._id_0EF5["custom13"] = 12;
    level._id_0EF5["custom14"] = 13;
    level._id_0EF5["custom15"] = 14;
    level._id_0EF5["axis_recipe1"] = 0;
    level._id_0EF5["axis_recipe2"] = 1;
    level._id_0EF5["axis_recipe3"] = 2;
    level._id_0EF5["axis_recipe4"] = 3;
    level._id_0EF5["axis_recipe5"] = 4;
    level._id_0EF5["allies_recipe1"] = 0;
    level._id_0EF5["allies_recipe2"] = 1;
    level._id_0EF5["allies_recipe3"] = 2;
    level._id_0EF5["allies_recipe4"] = 3;
    level._id_0EF5["allies_recipe5"] = 4;
    level._id_0EF5["gamemode"] = 0;
    level._id_0EF5["callback"] = 0;
    level._id_12CB = "CLASS_ASSAULT";
    level._id_0EF6 = "mp/classTable.csv";
    level thread _id_2C56();
}

_id_1C77( var_0 )
{
    return var_0;
}

_id_1E5A( var_0 )
{
    var_1 = _func_0070( var_0, "," );

    if ( var_1.size > 1 )
        return _func_0045( var_1[1] );
    else
        return 0;
}

_id_26F8( var_0, var_1, var_2, var_3 )
{
    if ( var_0 == self._id_2590 )
        return;

    self _meth_831E( "choseclass: " + var_0 + " weapon: " + var_1 + " special: " + var_2 );

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
        self _meth_831E( "perk" + var_4 + ": " + var_3[var_4] );

    self._id_2590 = var_0;
}

_id_0D5F( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "weapon" );
}

_id_0D60( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "attachment", 0 );
}

_id_0D61( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "attachment", 1 );
}

_id_0D62( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "buff" );
}

_id_0D63( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "camo" );
}

_id_0D64( var_0, var_1 )
{
    return self _meth_80BC( var_0, "weaponSetups", var_1, "reticle" );
}

_id_0D5C( var_0, var_1 )
{
    return self _meth_80BC( var_0, "perks", var_1 );
}

_id_0D59( var_0, var_1 )
{
    return self _meth_80BC( var_0, "killstreaks", var_1 );
}

_id_0D5A( var_0, var_1, var_2 )
{
    var_3 = undefined;

    switch ( var_1 )
    {
        case "streaktype_support":
            var_3 = "supportStreaks";
            break;
        case "streaktype_specialist":
            var_3 = "specialistStreaks";
            break;
        default:
            var_3 = "assaultStreaks";
            break;
    }

    return self _meth_80BC( var_0, var_3, var_2 );
}

_id_0D57( var_0 )
{
    return self _meth_80BC( var_0, "type" );
}

_id_0D5D( var_0 )
{
    return self _meth_80BC( var_0, "perks", 0 );
}

_id_0D5E( var_0 )
{
    return self _meth_80BC( var_0, "perks", 1 );
}

_id_3100( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;

    switch ( var_2 )
    {
        case "streaktype_support":
            var_4 = "supportStreaks";
            break;
        case "streaktype_specialist":
            var_4 = "specialistStreaks";
            break;
        default:
            var_4 = "assaultStreaks";
            break;
    }

    return _func_012D( "defaultClasses", var_0, var_1, "class", var_4, var_3 );
}

_id_3CF2( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        return _func_00BA( var_0, 0, "loadoutPrimary", var_1 + 1 );
    else
        return _func_00BA( var_0, 0, "loadoutSecondary", var_1 + 1 );
}

_id_3CF3( var_0, var_1, var_2, var_3 )
{
    var_4 = "none";

    if ( var_2 == 0 )
    {
        if ( !_func_0012( var_3 ) || var_3 == 0 )
            var_4 = _func_00BA( var_0, 0, "loadoutPrimaryAttachment", var_1 + 1 );
        else
            var_4 = _func_00BA( var_0, 0, "loadoutPrimaryAttachment2", var_1 + 1 );
    }
    else if ( !_func_0012( var_3 ) || var_3 == 0 )
        var_4 = _func_00BA( var_0, 0, "loadoutSecondaryAttachment", var_1 + 1 );
    else
        var_4 = _func_00BA( var_0, 0, "loadoutSecondaryAttachment2", var_1 + 1 );

    if ( var_4 == "" || var_4 == "none" )
        return "none";
    else
        return var_4;
}

_id_3CF4( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        return _func_00BA( var_0, 0, "loadoutPrimaryBuff", var_1 + 1 );
    else
        return _func_00BA( var_0, 0, "loadoutSecondaryBuff", var_1 + 1 );
}

_id_3CF5( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        return _func_00BA( var_0, 0, "loadoutPrimaryCamo", var_1 + 1 );
    else
        return _func_00BA( var_0, 0, "loadoutSecondaryCamo", var_1 + 1 );
}

_id_3CF6( var_0, var_1, var_2 )
{
    return "none";
}

_id_3CEC( var_0, var_1, var_2 )
{
    return _func_00BA( var_0, 0, "loadoutEquipment", var_1 + 1 );
}

_id_3CF0( var_0, var_1, var_2 )
{
    return _func_00BA( var_0, 0, "loadoutPerk" + var_2, var_1 + 1 );
}

_id_3CF1( var_0, var_1 )
{
    return _func_00BA( var_0, 0, "loadoutTeamPerk", var_1 + 1 );
}

_id_3CEE( var_0, var_1 )
{
    return _func_00BA( var_0, 0, "loadoutOffhand", var_1 + 1 );
}

_id_3CED( var_0, var_1, var_2 )
{
    return _func_00BA( var_0, 0, "loadoutStreak" + var_2, var_1 + 1 );
}

_id_3CEB( var_0, var_1 )
{
    return _func_00BA( var_0, 0, "loadoutCharacterType", var_1 + 1 );
}

_id_26C3( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "streaktype_support":
            self._id_3C28 = "support";
            break;
        case "streaktype_specialist":
            self._id_3C28 = "specialist";
            break;
        default:
            self._id_3C28 = "assault";
    }
}

_id_1D28( var_0 )
{
    if ( !_func_0012( var_0 ) )
        return "streaktype_assault";

    switch ( var_0 )
    {
        case "support":
            return "streaktype_support";
        case "specialist":
            return "streaktype_specialist";
        case "assault":
            return "streaktype_assault";
        default:
            return "streaktype_assault";
    }
}

_id_1EA2( var_0, var_1, var_2 )
{
    self _meth_80F2();
    self._id_0E69 = undefined;
    var_3 = "none";

    if ( !_func_0012( var_2 ) )
        var_2 = 1;

    var_4 = 0;
    self._id_3A91 = [];
    var_5 = undefined;
    var_6 = 0;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;

    if ( _func_006C( var_1, "axis" ) )
        var_3 = "axis";
    else if ( _func_006C( var_1, "allies" ) )
        var_3 = "allies";

    if ( var_3 != "none" )
    {
        var_10 = _id_0454::_id_1C78( var_1 );
        var_11 = "none";
        var_12 = "none";
        var_13 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "weapon" );
        var_14 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "attachment", 0 );
        var_11 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "attachment", 1 );
        var_15 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "buff" );
        var_16 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "camo" );
        var_17 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 0, "reticle" );
        var_18 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "weapon" );
        var_19 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "attachment", 0 );
        var_12 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "attachment", 1 );
        var_20 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "buff" );
        var_21 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "camo" );
        var_22 = _func_012D( "defaultClasses", var_3, var_10, "class", "weaponSetups", 1, "reticle" );

        if ( ( var_13 == "throwingknife" || var_13 == "none" ) && var_18 != "none" )
        {
            var_13 = var_18;
            var_14 = var_19;
            var_11 = var_12;
            var_15 = var_20;
            var_16 = var_21;
            var_17 = var_22;
            var_18 = "none";
            var_19 = "none";
            var_12 = "none";
            var_20 = "specialty_null";
            var_21 = "none";
            var_22 = "none";
        }
        else if ( ( var_13 == "throwingknife" || var_13 == "none" ) && var_18 == "none" )
        {
            var_6 = 1;
            var_13 = "iw6_p226";
            var_14 = "tactical";
        }

        var_23 = _func_012D( "defaultClasses", var_3, var_10, "class", "perks", 0 );

        if ( var_18 != "none" && !_id_247F( var_18, 0 ) )
        {
            var_18 = _id_3CF2( level._id_0EF6, 10, 1 );
            var_19 = "none";
            var_12 = "none";
            var_20 = "specialty_null";
            var_21 = "none";
            var_22 = "none";
        }

        var_24 = _func_012D( "defaultClasses", var_3, var_10, "class", "perks", 5 );

        if ( var_24 == "specialty_null" )
        {
            var_7 = "none";
            var_8 = "none";
            var_9 = "none";
        }
        else
        {
            var_7 = _id_3100( var_3, var_10, var_24, 0 );
            var_8 = _id_3100( var_3, var_10, var_24, 1 );
            var_9 = _id_3100( var_3, var_10, var_24, 2 );
        }

        var_25 = _func_012D( "defaultClasses", var_3, var_10, "class", "perks", 6 );

        if ( var_25 == "specialty_null" )
            var_25 = "none";

        if ( _func_012D( "defaultClasses", var_3, var_10, "juggernaut" ) )
        {
            thread _id_0454::_id_3101( _id_0454::_id_23F6() );
            self._id_23F6 = 1;
            self._id_24C5 = 0.7;
        }
        else if ( _id_0454::_id_23F6() )
        {
            self notify( "lost_juggernaut" );
            self._id_23F6 = 0;
            self._id_29D3 = 1;
        }
    }
    else if ( _func_006C( var_1, "custom" ) )
    {
        var_26 = _id_0454::_id_1C78( var_1 );
        self._id_0EF1 = var_26;
        var_13 = _id_0D5F( var_26, 0 );
        var_14 = _id_0D60( var_26, 0 );
        var_11 = _id_0D61( var_26, 0 );
        var_15 = _id_0D62( var_26, 0 );
        var_16 = _id_0D63( var_26, 0 );
        var_17 = _id_0D64( var_26, 0 );
        var_18 = _id_0D5F( var_26, 1 );
        var_19 = _id_0D60( var_26, 1 );
        var_12 = _id_0D61( var_26, 1 );
        var_20 = _id_0D62( var_26, 1 );
        var_21 = _id_0D63( var_26, 1 );
        var_22 = _id_0D64( var_26, 1 );
        var_23 = _id_0D5D( var_26 );
        var_25 = _id_0D5E( var_26 );
        var_24 = _id_0D5C( var_26, 5 );
        self._id_0E6D = _id_0D57( var_26 );
    }
    else if ( var_1 == "gamemode" )
    {
        var_26 = _id_0454::_id_1C78( var_1 );
        self._id_0EF1 = var_26;
        var_27 = self._id_01BC["gamemodeLoadout"];
        var_13 = var_27["loadoutPrimary"];
        var_14 = var_27["loadoutPrimaryAttachment"];
        var_11 = var_27["loadoutPrimaryAttachment2"];
        var_15 = var_27["loadoutPrimaryBuff"];
        var_16 = var_27["loadoutPrimaryCamo"];
        var_17 = var_27["loadoutPrimaryReticle"];
        var_18 = var_27["loadoutSecondary"];
        var_19 = var_27["loadoutSecondaryAttachment"];
        var_12 = var_27["loadoutSecondaryAttachment2"];
        var_20 = var_27["loadoutSecondaryBuff"];
        var_21 = var_27["loadoutSecondaryCamo"];
        var_22 = var_27["loadoutSecondaryReticle"];

        if ( ( var_13 == "throwingknife" || var_13 == "none" ) && var_18 != "none" )
        {
            var_13 = var_18;
            var_14 = var_19;
            var_11 = var_12;
            var_15 = var_20;
            var_16 = var_21;
            var_17 = var_22;
            var_18 = "none";
            var_19 = "none";
            var_12 = "none";
            var_20 = "specialty_null";
            var_21 = "none";
            var_22 = "none";
        }
        else if ( ( var_13 == "throwingknife" || var_13 == "none" ) && var_18 == "none" )
        {
            var_6 = 1;
            var_13 = "iw6_p226";
            var_14 = "tactical";
        }

        var_23 = var_27["loadoutEquipment"];
        var_25 = var_27["loadoutOffhand"];

        if ( var_25 == "specialty_null" )
            var_25 = "none";

        if ( var_18 != "none" && !_id_247F( var_18, 0 ) )
        {
            var_18 = _id_3CF2( level._id_0EF6, 10, 1 );
            var_19 = "none";
            var_12 = "none";
            var_20 = "specialty_null";
            var_21 = "none";
            var_22 = "none";
        }

        if ( level._id_252E && _func_0012( var_27["loadoutStreakType"] ) && var_27["loadoutStreakType"] != "specialty_null" )
        {
            var_24 = var_27["loadoutStreakType"];
            var_7 = var_27["loadoutKillstreak1"];
            var_8 = var_27["loadoutKillstreak2"];
            var_9 = var_27["loadoutKillstreak3"];
        }
        else if ( level._id_252E && _func_0012( self._id_3C28 ) )
            var_24 = _id_1D28( self._id_3C28 );
        else
        {
            var_24 = "streaktype_assault";
            var_7 = "none";
            var_8 = "none";
            var_9 = "none";
        }

        if ( var_27["loadoutJuggernaut"] )
        {
            self._id_010C = self._id_0163;
            thread _id_0454::_id_3101( _id_0454::_id_23F6() );
            self._id_23F6 = 1;
            self._id_24C5 = 0.7;
        }
        else if ( _id_0454::_id_23F6() )
        {
            self notify( "lost_juggernaut" );
            self._id_23F6 = 0;
            self._id_29D3 = 1;
        }
    }
    else if ( var_1 == "juggernaut" )
    {
        var_13 = "iw5_m60jugg";
        var_14 = "none";
        var_11 = "none";
        var_15 = "specialty_null";
        var_16 = "none";
        var_17 = "none";
        var_18 = "iw5_mp412jugg";
        var_19 = "none";
        var_12 = "none";
        var_20 = "specialty_null";
        var_21 = "none";
        var_22 = "none";
        var_23 = "mortar_shelljugg_mp";
        var_24 = _id_1D28( self._id_3C28 );
        var_25 = "none";
    }
    else if ( var_1 == "juggernaut_recon" )
    {
        var_13 = "iw6_riotshieldjugg";
        var_14 = "none";
        var_11 = "none";
        var_15 = "specialty_null";
        var_16 = "none";
        var_17 = "none";
        var_18 = "iw5_usp45jugg";
        var_19 = "none";
        var_12 = "none";
        var_20 = "specialty_null";
        var_21 = "none";
        var_22 = "none";
        var_23 = "specialty_portable_radar";
        var_24 = _id_1D28( self._id_3C28 );
        var_25 = "smoke_grenadejugg_mp";
    }
    else if ( var_1 == "juggernaut_maniac" )
    {
        var_13 = "iw6_knifeonlyjugg";
        var_14 = "none";
        var_11 = "none";
        var_15 = "specialty_null";
        var_16 = "none";
        var_17 = "none";
        var_18 = "none";
        var_19 = "none";
        var_12 = "none";
        var_20 = "specialty_null";
        var_21 = "none";
        var_22 = "none";
        var_23 = "throwingknifejugg_mp";
        var_24 = _id_1D28( self._id_3C28 );
        var_25 = "none";
    }
    else if ( var_1 == "callback" )
    {
        if ( !_func_0012( self._id_0EF2 ) )
            _id_0362::_id_178A( "self.classCallback function reference required for class 'callback'" );

        var_28 = [[ self._id_0EF2 ]]();

        if ( !_func_0012( var_28 ) )
            _id_0362::_id_178A( "array required from self.classCallback for class 'callback'" );

        var_13 = var_28["loadoutPrimary"];
        var_14 = var_28["loadoutPrimaryAttachment"];
        var_11 = var_28["loadoutPrimaryAttachment2"];
        var_15 = var_28["loadoutPrimaryBuff"];
        var_16 = var_28["loadoutPrimaryCamo"];
        var_17 = var_28["loadoutPrimaryReticle"];
        var_18 = var_28["loadoutSecondary"];
        var_19 = var_28["loadoutSecondaryAttachment"];
        var_12 = var_28["loadoutSecondaryAttachment2"];
        var_20 = var_28["loadoutSecondaryBuff"];
        var_21 = var_28["loadoutSecondaryCamo"];
        var_22 = var_28["loadoutSecondaryReticle"];
        var_23 = var_28["loadoutEquipment"];
        var_25 = var_28["loadoutOffhand"];
        var_24 = var_28["loadoutStreakType"];
        var_7 = var_28["loadoutStreak1"];
        var_8 = var_28["loadoutStreak2"];
        var_9 = var_28["loadoutStreak3"];
        self._id_0E6D = var_28["loadoutCharacterType"];
    }
    else
    {
        var_26 = _id_0454::_id_1C78( var_1 );
        self._id_0EF1 = var_26;
        var_13 = _id_3CF2( level._id_0EF6, var_26, 0 );
        var_14 = _id_3CF3( level._id_0EF6, var_26, 0, 0 );
        var_11 = _id_3CF3( level._id_0EF6, var_26, 0, 1 );
        var_15 = _id_3CF4( level._id_0EF6, var_26, 0 );
        var_16 = _id_3CF5( level._id_0EF6, var_26, 0 );
        var_17 = _id_3CF6( level._id_0EF6, var_26, 0 );
        var_18 = _id_3CF2( level._id_0EF6, var_26, 1 );
        var_19 = _id_3CF3( level._id_0EF6, var_26, 1, 0 );
        var_12 = _id_3CF3( level._id_0EF6, var_26, 1, 1 );
        var_20 = _id_3CF4( level._id_0EF6, var_26, 1 );
        var_21 = _id_3CF5( level._id_0EF6, var_26, 1 );
        var_22 = _id_3CF6( level._id_0EF6, var_26, 1 );
        var_23 = _id_3CEC( level._id_0EF6, var_26, 0 );
        var_24 = "specialty_null";
        var_25 = "specialty_null";
        self._id_0E6D = _id_3CEB( level._id_0EF6, var_26 );
    }

    _id_26C3( var_24 );
    var_29 = _func_006C( var_1, "custom" );
    var_30 = _func_006C( var_1, "recipe" );
    var_31 = var_1 == "gamemode";
    var_32 = var_1 == "callback";

    if ( !var_31 && !var_30 && !var_32 )
    {
        if ( !_id_247D( var_13 ) || level._id_30C3 && var_29 && !self _meth_80B1( var_13 ) )
            var_13 = _id_3CF2( level._id_0EF6, 10, 0 );

        if ( !_id_2470( var_14 ) || level._id_30C3 && var_29 && !_id_239E( var_13, var_14 ) )
            var_14 = _id_3CF3( level._id_0EF6, 10, 0, 0 );

        if ( !_id_2470( var_11 ) || level._id_30C3 && var_29 && !_id_239E( var_13, var_11 ) )
            var_11 = _id_3CF3( level._id_0EF6, 10, 0, 1 );

        if ( !_id_2485( var_15, var_13 ) || level._id_30C3 && var_29 && !_id_248A( var_13, var_15 ) )
            var_15 = _id_3CF4( level._id_0EF6, 10, 0 );

        if ( !_id_2472( var_16 ) || level._id_30C3 && var_29 && !_id_23AF( var_13, var_16 ) )
            var_16 = _id_3CF5( level._id_0EF6, 10, 0 );

        if ( !_id_247E( var_17 ) )
            var_17 = _id_3CF6( level._id_0EF7, 10, 0 );

        if ( !_id_247F( var_18 ) || level._id_30C3 && level._id_30C3 && var_29 && !self _meth_80B1( var_18 ) )
        {
            var_18 = _id_3CF2( level._id_0EF6, 10, 1 );
            var_19 = "none";
            var_12 = "none";
            var_20 = "specialty_null";
            var_21 = "none";
            var_22 = "none";
        }

        if ( !_id_2470( var_19 ) || level._id_30C3 && var_29 && !_id_239E( var_18, var_19 ) )
            var_19 = _id_3CF3( level._id_0EF6, 10, 1, 0 );

        if ( !_id_2470( var_12 ) || level._id_30C3 && var_29 && !_id_239E( var_18, var_12 ) )
            var_12 = _id_3CF3( level._id_0EF6, 10, 1, 1 );

        if ( !_id_2485( var_20, var_18 ) || level._id_30C3 && var_29 && !self _meth_80B1( var_18 + " " + var_20 ) )
            var_20 = _id_3CF4( level._id_0EF6, 10, 1 );

        if ( !_id_2472( var_21 ) || level._id_30C3 && var_29 && !_id_23AF( var_18, var_21 ) )
            var_21 = _id_3CF5( level._id_0EF6, 10, 1 );

        if ( !_id_247E( var_22 ) )
            var_22 = _id_3CF6( level._id_0EF6, 10, 1 );

        if ( !_id_2475( var_23 ) || level._id_30C3 && var_29 && !self _meth_80B1( var_23 ) )
            var_23 = _id_3CEC( level._id_0EF6, 10, 0 );

        if ( !_id_2479( var_25 ) )
            var_25 = _id_3CEE( level._id_0EF6, 10 );
    }

    self._id_26CA = var_13;
    self._id_26CE = _func_0045( _func_00BA( "mp/camoTable.csv", 1, var_16, 0 ) );
    self._id_26D1 = var_18;
    self._id_26D5 = _func_0045( _func_00BA( "mp/camoTable.csv", 1, var_21, 0 ) );

    if ( !_func_006C( var_13, "iw5" ) && !_func_006C( var_13, "iw6" ) )
        self._id_26CE = 0;

    if ( !_func_006C( var_18, "iw5" ) && !_func_006C( var_18, "iw6" ) )
        self._id_26D5 = 0;

    self._id_26CF = _func_0045( _func_00BA( "mp/reticleTable.csv", 1, var_17, 0 ) );
    self._id_26D6 = _func_0045( _func_00BA( "mp/reticleTable.csv", 1, var_22, 0 ) );

    if ( !_func_006C( var_13, "iw5" ) && !_func_006C( var_13, "iw6" ) )
        self._id_26CF = 0;

    if ( !_func_006C( var_18, "iw5" ) && !_func_006C( var_18, "iw6" ) )
        self._id_26D6 = 0;

    _id_0454::_id_0563( 1, "" );
    _id_0454::_id_0563( 2, "" );
    _id_0454::_id_0563( 3, "altMode" );
    _id_0454::_id_0563( 4, "" );

    if ( !level._id_0FEF )
    {
        _id_0454::_id_0563( 5, "" );
        _id_0454::_id_0563( 6, "" );
        _id_0454::_id_0563( 7, "" );
    }

    _id_0454::_id_04FC();
    _id_050E();

    if ( level._id_1410 )
        _id_0454::_id_1EA8( "specialty_pistoldeath", 0 );

    _id_26C0( var_23, var_25, var_15, var_20 );
    self._id_3A6E = 0;

    if ( !_id_0454::_id_0536( "specialty_blindeye" ) && self._id_0A1A > 0 )
        thread _id_04CB::_id_1E93();

    if ( level._id_252E && !_func_0012( var_7 ) && !_func_0012( var_8 ) && !_func_0012( var_9 ) )
    {
        var_33 = undefined;
        var_34 = undefined;
        var_35 = undefined;
        var_36 = undefined;

        switch ( self._id_3C28 )
        {
            case "support":
                var_33 = _id_3CED( level._id_0EF6, 2, 1 );
                var_34 = _id_3CED( level._id_0EF6, 2, 2 );
                var_35 = _id_3CED( level._id_0EF6, 2, 3 );
                var_36 = "supportStreaks";
                break;
            case "specialist":
                var_33 = _id_3CED( level._id_0EF6, 1, 1 );
                var_34 = _id_3CED( level._id_0EF6, 1, 2 );
                var_35 = _id_3CED( level._id_0EF6, 1, 3 );
                var_36 = "specialistStreaks";
                break;
            default:
                var_33 = _id_3CED( level._id_0EF6, 0, 1 );
                var_34 = _id_3CED( level._id_0EF6, 0, 2 );
                var_35 = _id_3CED( level._id_0EF6, 0, 3 );
                var_36 = "assaultStreaks";
                break;
        }

        var_7 = undefined;
        var_8 = undefined;
        var_9 = undefined;

        if ( _func_006C( var_1, "custom" ) )
        {
            var_7 = self _meth_80BC( self._id_0EF1, var_36, 0 );
            var_8 = self _meth_80BC( self._id_0EF1, var_36, 1 );
            var_9 = self _meth_80BC( self._id_0EF1, var_36, 2 );
        }

        if ( _func_006C( var_1, "juggernaut" ) || var_31 )
        {
            var_37 = self._id_2530;

            for ( var_39 = _func_00B7( var_37 ); _func_0012( var_39 ); var_39 = _func_00B8( var_37, var_39 ) )
            {
                var_38 = var_37[var_39];

                if ( !_func_0012( var_7 ) )
                {
                    var_7 = var_38;
                    continue;
                }

                if ( !_func_0012( var_8 ) )
                {
                    var_8 = var_38;
                    continue;
                }

                if ( !_func_0012( var_9 ) )
                    var_9 = var_38;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )

            if ( var_31 && self._id_3C28 == "specialist" )
            {
                self._id_01BC["gamemodeLoadout"]["loadoutKillstreak1"] = var_7;
                self._id_01BC["gamemodeLoadout"]["loadoutKillstreak2"] = var_8;
                self._id_01BC["gamemodeLoadout"]["loadoutKillstreak3"] = var_9;
            }
        }

        if ( !_func_006C( var_1, "custom" ) && !_func_006C( var_1, "juggernaut" ) && !var_31 )
        {
            var_7 = var_33;
            var_8 = var_34;
            var_9 = var_35;
        }

        if ( !_func_0012( var_7 ) )
            var_7 = "none";

        if ( !_func_0012( var_8 ) )
            var_8 = "none";

        if ( !_func_0012( var_9 ) )
            var_9 = "none";

        if ( !_id_2478( var_7 ) || var_29 && !self _meth_80B1( var_7 ) )
            var_7 = _id_3CED( level._id_0EF6, 0, 1 );

        if ( !_id_2478( var_8 ) || var_29 && !self _meth_80B1( var_8 ) )
            var_8 = _id_3CED( level._id_0EF6, 0, 2 );

        if ( !_id_2478( var_9 ) || var_29 && !self _meth_80B1( var_9 ) )
            var_9 = _id_3CED( level._id_0EF6, 0, 3 );
    }
    else if ( !level._id_252E )
    {
        var_7 = "none";
        var_8 = "none";
        var_9 = "none";
    }

    _id_36DC( var_7, var_8, var_9 );

    if ( !_func_01E9( self ) && ( haschangedclass() || self._id_0EF0 == "callback" ) && !_func_006C( self._id_0EF0, "juggernaut" ) && !_func_006C( self._id_2590, "juggernaut" ) && !_func_006C( var_1, "juggernaut" ) )
    {
        if ( _id_0454::_id_43DE() || self._id_2590 != "" )
        {
            var_40 = [];
            var_41 = 0;
            var_42 = self._id_01BC["killstreaks"];

            if ( var_42.size > 5 )
            {
                for ( var_43 = 5; var_43 < var_42.size; var_43++ )
                {
                    var_40[var_41] = var_42[var_43]._id_3C23;
                    var_41++;
                }
            }

            if ( var_42.size )
            {
                for ( var_43 = 1; var_43 < 4; var_43++ )
                {
                    if ( _func_0012( var_42[var_43] ) && _func_0012( var_42[var_43]._id_3C23 ) && var_42[var_43]._id_0A12 && !var_42[var_43]._id_244D )
                    {
                        var_40[var_41] = var_42[var_43]._id_3C23;
                        var_41++;
                    }
                }
            }

            self notify( "givingLoadout" );
            _id_04B6::_id_0F3E();

            for ( var_43 = 0; var_43 < var_40.size; var_43++ )
                _id_04B6::_id_1E9F( var_40[var_43] );
        }
    }

    if ( !_func_006C( var_1, "juggernaut" ) )
    {
        if ( haschangedclass() )
        {
            _id_0454::_id_21D3( "mostclasseschanged", 1 );
            self notify( "changed_class" );
        }

        self._id_01BC["lastClass"] = self._id_0EF0;
        self._id_2590 = self._id_0EF0;
    }

    if ( _func_0012( self._id_1AC6 ) )
    {
        self._id_01BC["class"] = self._id_1AC6;
        self._id_01BC["lastClass"] = self._id_1AC6;
        self._id_0EF0 = self._id_1AC6;
        self._id_2590 = self._id_1AC6;
        self._id_1AC6 = undefined;
    }

    var_44 = _id_0D22( var_13, var_14, var_11, self._id_26CE, self._id_26CF );
    _id_0454::_id_0532( var_44 );

    if ( !_func_0161( self ) )
    {
        self._id_334B = undefined;
        self _meth_80F7( var_44 );
    }

    var_45 = _id_0454::_id_1C59( var_44 );

    if ( _func_00F1( self ) && !_id_0454::is_aliens() )
    {
        var_46 = _id_048D::_id_1E60( var_45 );
        var_47 = self _meth_80B2( "weaponRank", var_45 );

        if ( var_46 != var_47 )
            self _meth_80B7( "weaponRank", var_45, var_46 );
    }

    if ( _id_2437( var_44 ) && level._id_21FB )
        self notify( "weapon_change", var_44 );

    if ( _id_0454::_id_0536( "specialty_extraammo" ) )
        self _meth_80FB( var_44 );

    if ( var_2 )
        self _meth_80C3( var_44 );

    self._id_01BC["primaryWeapon"] = var_45;

    if ( var_6 )
    {
        self _meth_812C( self._id_2FC7, 0 );
        self _meth_812D( self._id_2FC7, 0 );
    }

    if ( var_18 == "none" )
        var_48 = "none";
    else
    {
        var_48 = _id_0D22( var_18, var_19, var_12, self._id_26D5, self._id_26D6 );
        _id_0454::_id_0532( var_48 );

        if ( var_48 == "rpg_mp" )
            self _meth_812D( var_48, 0 );

        var_45 = _id_0454::_id_1C59( var_48 );

        if ( _func_00F1( self ) && !_id_0454::is_aliens() )
        {
            var_46 = _id_048D::_id_1E60( var_45 );
            var_47 = self _meth_80B2( "weaponRank", var_45 );

            if ( var_46 != var_47 )
                self _meth_80B7( "weaponRank", var_45, var_46 );
        }

        if ( _id_0454::_id_0536( "specialty_extraammo" ) && var_48 != "none" && _id_0454::_id_1E5B( var_48 ) != "weapon_projectile" )
            self _meth_80FB( var_48 );
    }

    self._id_2FC7 = var_44;
    self._id_3556 = var_48;
    _id_0495::_id_2EE9();
    self._id_2445 = _func_009A( self._id_2FC7 ) == "sniper";
    _id_0497::_id_40ED();
    _id_04CB::_id_0D66();
    self notify( "changed_kit" );
    self notify( "giveLoadout" );
}

_id_050E()
{
    if ( _func_0012( self._id_1FEB ) && self._id_1FEB )
    {
        if ( self._id_1FEC )
        {
            self _meth_8003( "weapon_riot_shield_mp", "tag_inhand" );
            self._id_1FEC = 0;
        }
        else
            self _meth_8003( "weapon_riot_shield_mp", "tag_shield_back" );

        self._id_1FEB = 0;
    }

    self _meth_8005();
}

_id_2424( var_0 )
{
    var_1 = _func_00BA( "mp/perktable.csv", 1, var_0, 8 );

    if ( var_1 == "" || var_1 == "specialty_null" )
        return 0;

    if ( !self _meth_80B1( var_1 ) )
        return 0;

    return 1;
}

_id_1D90( var_0 )
{
    var_1 = _func_00BA( "mp/perktable.csv", 1, var_0, 8 );

    if ( var_1 == "" || var_1 == "specialty_null" )
        return "specialty_null";

    if ( !self _meth_80B1( var_1 ) )
        return "specialty_null";

    return var_1;
}

_id_26C0( var_0, var_1, var_2, var_3 )
{
    var_4 = self;

    if ( _id_0454::_id_0BF7() && _func_01E8( self ) )
    {
        if ( !_func_0012( self._id_1913 ) )
            return;

        var_4 = self._id_1913;
    }
    else if ( _func_0161( self ) )
    {
        var_0 = _id_04CB::_id_41B6( 1, var_0 );
        var_1 = _id_04CB::_id_41B6( 0, var_1 );
        self._id_26C7 = var_0;
        self._id_26C8 = var_1;
        _id_0454::_id_1EA9( var_0, 1 );
        _id_0454::_id_1EAA( var_1, 0 );
        var_5 = self._id_01BC["loadoutPerks"];

        if ( _func_0012( var_5 ) && var_5.size > 0 )
            _id_04C9::_id_1EAB( var_5 );

        return;
    }

    if ( !_func_0012( self._id_0EF1 ) )
        return;

    var_6 = [];

    if ( haschangedclass() )
    {
        for ( var_7 = 0; var_7 < 7; var_7++ )
        {
            for ( var_8 = 0; var_8 < 5; var_8++ )
            {
                var_9 = self _meth_80BC( self._id_0EF1, "abilitiesPicked", var_7, var_8 );

                if ( var_9 )
                {
                    var_10 = _func_00BA( "mp/cacAbilityTable.csv", 0, var_7 + 1, 4 + var_8 );
                    var_6[var_6.size] = var_10;
                }
            }
        }

        self._id_01BC["loadoutPerks"] = var_6;
    }
    else
        var_6 = self._id_01BC["loadoutPerks"];

    _id_04C9::_id_1EAB( var_6 );
    var_0 = _id_04CB::_id_41B6( 1, var_0 );
    var_1 = _id_04CB::_id_41B6( 0, var_1 );
    self._id_26C7 = var_0;
    self._id_26C8 = var_1;
    _id_0454::_id_1EA9( var_0, 1 );
    _id_0454::_id_1EAA( var_1, 0 );
}

_id_2437( var_0 )
{
    return _func_006C( var_0, "riotshield" );
}

_id_1FEB()
{
    var_0 = 0;
    var_1 = self _meth_8140();
    var_2 = var_1;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _id_2437( var_3 ) )
        {
            var_0 = 1;
            break;
        }
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return var_0;
}

_id_3E6C()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    self._id_1FEB = _id_1FEB();
    self._id_1FEC = _id_2437( self._id_11BE );

    if ( self._id_1FEB )
    {
        if ( _id_2437( self._id_2FC7 ) && _id_2437( self._id_3556 ) )
        {
            self _meth_8001( "weapon_riot_shield_mp", "tag_inhand" );
            self _meth_8001( "weapon_riot_shield_mp", "tag_shield_back" );
        }
        else if ( self._id_1FEC )
            self _meth_8001( "weapon_riot_shield_mp", "tag_inhand" );
        else
            self _meth_8001( "weapon_riot_shield_mp", "tag_shield_back" );
    }

    for (;;)
    {
        self waittill( "weapon_change", var_0 );

        if ( _id_2437( var_0 ) )
        {
            if ( self._id_1FEC )
                continue;

            if ( _id_2437( self._id_2FC7 ) && _id_2437( self._id_3556 ) )
                continue;
            else if ( self._id_1FEB )
                self _meth_8004( "weapon_riot_shield_mp", "tag_shield_back", "tag_inhand" );
            else
                self _meth_8001( "weapon_riot_shield_mp", "tag_inhand" );

            self._id_1FEB = 1;
            self._id_1FEC = 1;
            continue;
        }

        if ( self _meth_8153() && var_0 == "none" )
            continue;

        if ( self._id_1FEC )
        {
            self._id_1FEB = _id_1FEB();

            if ( self._id_1FEB )
                self _meth_8004( "weapon_riot_shield_mp", "tag_inhand", "tag_shield_back" );
            else
                self _meth_8003( "weapon_riot_shield_mp", "tag_inhand" );

            self._id_1FEC = 0;
            continue;
        }

        if ( self._id_1FEB )
        {
            if ( !_id_1FEB() )
            {
                self _meth_8003( "weapon_riot_shield_mp", "tag_shield_back" );
                self._id_1FEB = 0;
            }
        }
    }
}

_id_3F33( var_0 )
{
    if ( !_func_0012( var_0 ) || var_0 != "back" )
        var_1 = "tag_inhand";
    else
        var_1 = "tag_shield_back";

    var_2 = self _meth_8006();

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = self _meth_8008( var_3 );

        if ( var_4 == var_1 && self _meth_8007( var_3 ) == "weapon_riot_shield_mp" )
            return;
    }

    self _meth_8001( "weapon_riot_shield_mp", var_1 );
}

_id_0D22( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_001D( "scr_game_perks" ) == 0 )
        var_2 = "none";

    if ( _func_0012( var_4 ) && var_4 != 0 && _id_0454::_id_1C4E( var_1 ) != "rail" && _id_0454::_id_1C4E( var_2 ) != "rail" )
        var_4 = undefined;

    var_1 = _id_0454::_id_0971( var_1, var_0 );
    var_2 = _id_0454::_id_0971( var_2, var_0 );
    var_5 = "";

    if ( _func_006C( var_0, "iw5" ) || _func_006C( var_0, "iw6" ) )
    {
        var_6 = var_0 + "_mp";
        var_7 = var_0.size;
        var_5 = _func_006E( var_0, 4, var_7 );
    }
    else
        var_6 = var_0;

    var_8 = _id_0454::_id_1E5B( var_0 );
    var_9 = var_8 == "weapon_sniper" || var_8 == "weapon_dmr";
    var_10 = [];

    if ( var_1 != "none" )
        var_10[var_10.size] = var_1;

    if ( var_2 != "none" )
        var_10[var_10.size] = var_2;

    if ( var_9 )
    {
        var_11 = 0;
        var_12 = var_10;

        for ( var_14 = _func_00B7( var_12 ); _func_0012( var_14 ); var_14 = _func_00B8( var_12, var_14 ) )
        {
            var_13 = var_12[var_14];

            if ( _id_0454::_id_1C4E( var_13 ) == "rail" )
            {
                var_11 = 1;
                break;
            }
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )

        if ( !var_11 )
            var_10[var_10.size] = var_5 + "scope";
    }

    if ( _func_0012( var_10.size ) && var_10.size )
        var_10 = _id_0362::_id_07EF( var_10 );

    var_15 = var_10;

    for ( var_16 = _func_00B7( var_15 ); _func_0012( var_16 ); var_16 = _func_00B8( var_15, var_16 ) )
    {
        var_13 = var_15[var_16];
        var_6 += ( "_" + var_13 );
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( _func_006C( var_6, "iw5" ) || _func_006C( var_6, "iw6" ) )
    {
        var_6 = _id_0D23( var_6, var_3 );
        var_6 = _id_0D24( var_6, var_4 );
    }
    else if ( !_id_2484( var_6 + "_mp" ) )
        var_6 = var_0 + "_mp";
    else
    {
        var_6 = _id_0D23( var_6, var_3 );
        var_6 = _id_0D24( var_6, var_4 );
        var_6 += "_mp";
    }

    return var_6;
}

_id_0D23( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        return var_0;

    if ( var_1 <= 0 )
        return var_0;

    if ( var_1 < 10 )
        var_0 += "_camo0";
    else
        var_0 += "_camo";

    var_0 += var_1;
    return var_0;
}

_id_0D24( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        return var_0;

    if ( var_1 <= 0 )
        return var_0;

    var_0 += "_scope";
    var_0 += var_1;
    return var_0;
}

_id_36DC( var_0, var_1, var_2 )
{
    self._id_2530 = [];
    var_3 = [];

    if ( _func_0012( var_0 ) && var_0 != "none" )
    {
        var_4 = _id_04B6::_id_1E05( var_0 );
        var_3[var_4] = var_0;
    }

    if ( _func_0012( var_1 ) && var_1 != "none" )
    {
        var_4 = _id_04B6::_id_1E05( var_1 );
        var_3[var_4] = var_1;
    }

    if ( _func_0012( var_2 ) && var_2 != "none" )
    {
        var_4 = _id_04B6::_id_1E05( var_2 );
        var_3[var_4] = var_2;
    }

    var_5 = 0;
    var_6 = var_3;

    for ( var_4 = _func_00B7( var_6 ); _func_0012( var_4 ); var_4 = _func_00B8( var_6, var_4 ) )
    {
        var_7 = var_6[var_4];

        if ( var_4 > var_5 )
            var_5 = var_4;
    }

    __asm_var_clear( 2 )

    for ( var_8 = 0; var_8 <= var_5; var_8++ )
    {
        if ( !_func_0012( var_3[var_8] ) )
            continue;

        var_7 = var_3[var_8];
        self._id_2530[var_8] = var_3[var_8];
    }
}

_id_3205()
{
    var_0 = self._id_01BC["team"];
    var_1 = self._id_01BC["class"];
    var_2 = self _meth_813F();

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
    {
        var_4 = var_2[var_3];
        self _meth_80FB( var_4 );
        self _meth_812C( var_4, 9999 );

        if ( var_4 == "claymore_mp" || var_4 == "claymore_detonator_mp" )
            self _meth_812D( var_4, 2 );
    }

    if ( self _meth_806D( level._id_0EF3[var_1]["primary"]["type"] ) < level._id_0EF3[var_1]["primary"]["count"] )
        self _meth_812C( level._id_0EF3[var_1]["primary"]["type"], level._id_0EF3[var_1]["primary"]["count"] );

    if ( self _meth_806D( level._id_0EF3[var_1]["secondary"]["type"] ) < level._id_0EF3[var_1]["secondary"]["count"] )
        self _meth_812C( level._id_0EF3[var_1]["secondary"]["type"], level._id_0EF3[var_1]["secondary"]["count"] );
}

_id_2C56()
{
    for (;;)
    {
        level waittill( "connected", var_0 );

        if ( !_func_0012( var_0._id_01BC["class"] ) )
            var_0._id_01BC["class"] = "";

        if ( !_func_0012( var_0._id_01BC["lastClass"] ) )
            var_0._id_01BC["lastClass"] = "";

        var_0._id_0EF0 = var_0._id_01BC["class"];
        var_0._id_2590 = var_0._id_01BC["lastClass"];
        var_0._id_13DA = 0;
        var_0._id_0B67 = [];
        var_0._id_0B68 = [];
    }
}

_id_185A( var_0, var_1 )
{
    wait( var_0 );
    self _meth_82BD( var_1 );
    self._id_0028 = 0;
}

_id_3696( var_0 )
{
    self._id_118F = var_0;
}

_id_1D8D( var_0, var_1 )
{
    var_2 = _id_0454::_id_1C78( var_1 );

    if ( _func_006C( var_1, "custom" ) )
        return _id_0D5C( var_2, var_0 );
    else
        return _id_3CF0( level._id_0EF6, var_2, var_0 );
}

_id_0EF4( var_0, var_1 )
{
    return _id_1D8D( 0, var_0 ) == var_1 || _id_1D8D( 1, var_0 ) == var_1 || _id_1D8D( 2, var_0 ) == var_1;
}

_id_247D( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    switch ( var_0 )
    {
        case "alienaxe":
        case "iw5_knifeonly":
        case "iw5_riotshieldjugg":
        case "iw5_mg36":
        case "iw5_sa80":
        case "iw5_m60":
        case "xm45":
        case "xm25":
        case "iw5_1887":
        case "iw5_ksg":
        case "iw5_as50":
        case "iw5_barrett":
        case "iw5_p90":
        case "iw5_mp5":
        case "iw5_type95":
        case "iw5_acr":
        case "iw5_fad":
        case "iw5_m16":
        case "iw6_knifeonly":
        case "iw6_riotshield":
        case "iw6_microtar":
        case "iw6_l115a3":
        case "iw6_honeybadger":
        case "iw6_maul":
        case "iw6_fp6":
        case "iw6_imbel":
        case "iw6_vks":
        case "iw6_m27":
        case "iw6_cbjms":
        case "iw6_pp19":
        case "iw6_vepr":
        case "iw6_kriss":
        case "iw6_bren":
        case "iw6_sc2010":
        case "iw6_ak12":
        case "iw6_knifeonlyjugg":
        case "iw5_usp45jugg":
        case "iw6_riotshieldjugg":
        case "iw5_mp412jugg":
        case "iw5_m60jugg":
        case "iw6_riotshieldjugg_mp":
        case "iw6_knifeonlyjugg_mp":
            return 1;
        default:
            if ( var_1 )
            {

            }

            return 0;
    }
}

_id_247F( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    switch ( var_0 )
    {
        case "iw6_alienp226":
        case "javelin":
        case "stinger":
        case "iw5_smaw":
        case "rpg":
        case "iw5_44magnum":
        case "iw5_fnfiveseven":
        case "iw6_m9a1":
        case "alienaxe":
        case "xm45":
        case "xm25":
        case "iw5_usp45jugg":
        case "iw5_mp412jugg":
        case "iw6_p226":
        case "m320":
        case "none":
            return 1;
        case "iw5_l96a1":
        case "iw5_mg36":
        case "iw5_sa80":
        case "iw5_m60":
        case "iw5_1887":
        case "iw5_ksg":
        case "iw5_as50":
        case "iw5_barrett":
        case "iw5_p90":
        case "iw5_mp5":
        case "iw5_type95":
        case "iw5_acr":
        case "iw5_fad":
        case "iw5_m16":
        case "iw6_riotshield":
        case "iw6_fp6":
        case "iw6_imbel":
        case "iw6_vks":
        case "iw6_m27":
        case "iw6_cbjms":
        case "iw6_pp19":
        case "iw6_vepr":
        case "iw6_kriss":
        case "iw6_bren":
        case "iw6_sc2010":
        case "iw6_ak12":
            return 0;
        default:
            if ( var_1 )
            {

            }

            return 0;
    }
}

_id_2470( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    switch ( var_0 )
    {
        case "rshieldspikes":
        case "rshieldspeed":
        case "rshieldscrambler":
        case "rshieldradar":
        case "rshieldpistol":
        case "rshieldheartbeat":
        case "flashsuppress":
        case "ironsight":
        case "firetypeburstdmr":
        case "firetypeburstlight":
        case "firetypeburst":
        case "firetypesinglelight":
        case "firetypesingle":
        case "firetypeauto":
        case "barrelbored":
        case "ammoslug":
        case "hybrid":
        case "hamrhybrid":
        case "l115a3vzscope":
        case "vksvzscope":
        case "as50vzscope":
        case "barrettvzscope":
        case "vzscope":
        case "eotechlmg":
        case "eotechsmg":
        case "eotech":
        case "xmags":
        case "rof":
        case "fmj":
        case "heartbeat":
        case "thermalsmg":
        case "thermal":
        case "grip":
        case "silencerhide":
        case "silencerl115a3":
        case "silencer03":
        case "silencer02":
        case "silencer":
        case "reflexlmg":
        case "reflexsmg":
        case "reflex":
        case "acogsmg":
        case "acog":
        case "tactical":
        case "akimbo":
        case "shotgun":
        case "m320":
        case "gp25":
        case "gl":
        case "none":
            return 1;
        default:
            if ( var_1 )
            {

            }

            return 0;
    }
}

_id_239E( var_0, var_1 )
{
    if ( _func_001D( "systemlink" ) && _func_001D( "xblive_competitionmatch" ) )
        return 1;

    if ( 1 )
        return 1;

    var_2 = 0;
    var_3 = 2;
    var_4 = 4;
    var_5 = self _meth_80B2( "weaponRank", var_0 );
    var_6 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_2, _id_0454::_id_1E5B( var_0 ), var_3 ) );
    var_7 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_6, var_1, var_4 ) );

    if ( var_5 >= var_7 )
        return 1;

    return 0;
}

_id_2485( var_0, var_1 )
{
    var_2 = _id_0454::_id_1E5B( var_1 );

    if ( var_2 == "weapon_assault" )
    {
        switch ( var_0 )
        {
            case "specialty_reducedsway":
            case "specialty_holdbreathwhileads":
            case "specialty_sharp_focus":
            case "specialty_bling":
            case "specialty_marksman":
            case "specialty_bulletpenetration":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else if ( var_2 == "weapon_smg" )
    {
        switch ( var_0 )
        {
            case "specialty_fastermelee":
            case "specialty_longerrange":
            case "specialty_reducedsway":
            case "specialty_sharp_focus":
            case "specialty_bling":
            case "specialty_marksman":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else if ( var_2 == "weapon_lmg" )
    {
        switch ( var_0 )
        {
            case "specialty_lightweight":
            case "specialty_reducedsway":
            case "specialty_sharp_focus":
            case "specialty_bling":
            case "specialty_marksman":
            case "specialty_bulletpenetration":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else if ( var_2 == "weapon_sniper" )
    {
        switch ( var_0 )
        {
            case "specialty_lightweight":
            case "specialty_reducedsway":
            case "specialty_sharp_focus":
            case "specialty_bling":
            case "specialty_marksman":
            case "specialty_bulletpenetration":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else if ( var_2 == "weapon_shotgun" )
    {
        switch ( var_0 )
        {
            case "specialty_moredamage":
            case "specialty_fastermelee":
            case "specialty_longerrange":
            case "specialty_sharp_focus":
            case "specialty_bling":
            case "specialty_marksman":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else if ( var_2 == "weapon_riot" )
    {
        switch ( var_0 )
        {
            case "specialty_lightweight":
            case "specialty_fastermelee":
                return 1;
            default:
                self._id_13D9 = 250;
                return 0;
        }
    }
    else
    {
        self._id_13D9 = 250;
        return 0;
    }
}

_id_248A( var_0, var_1 )
{
    if ( _func_001D( "systemlink" ) && _func_001D( "xblive_competitionmatch" ) )
        return 1;

    var_2 = 0;
    var_3 = 4;
    var_4 = 4;
    var_5 = self _meth_80B2( "weaponRank", var_0 );
    var_6 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_2, _id_0454::_id_1E5B( var_0 ), var_3 ) );
    var_7 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_6, var_1, var_4 ) );

    if ( var_5 >= var_7 )
        return 1;

    return 0;
}

_id_2472( var_0 )
{
    switch ( var_0 )
    {
        case "gold":
        case "autumn":
        case "blue":
        case "winter":
        case "snake":
        case "marine":
        case "choco":
        case "hex":
        case "d_urban":
        case "multi":
        case "snow":
        case "classic":
        case "red":
        case "none":
            return 1;
        default:
            return 0;
    }
}

_id_247E( var_0 )
{
    switch ( var_0 )
    {
        case "ret6":
        case "ret5":
        case "ret4":
        case "ret3":
        case "ret2":
        case "ret1":
        case "none":
            return 1;
        default:
            return 0;
    }
}

_id_23AF( var_0, var_1 )
{
    if ( _func_001D( "systemlink" ) && _func_001D( "xblive_competitionmatch" ) )
        return 1;

    var_2 = 0;
    var_3 = 3;
    var_4 = 4;
    var_5 = self _meth_80B2( "weaponRank", var_0 );
    var_6 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_2, _id_0454::_id_1E5B( var_0 ), var_3 ) );
    var_7 = _func_0045( _func_00BA( "mp/weaponRankTable.csv", var_6, var_1, var_4 ) );

    if ( var_5 >= var_7 )
        return 1;

    return 0;
}

_id_2475( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    switch ( var_0 )
    {
        case "bouncingbetty_mp":
        case "c4_mp":
        case "semtex_mp":
        case "specialty_portable_radar":
        case "throwingknifejugg_mp":
        case "throwingknife_mp":
        case "mortar_shelljugg_mp":
        case "mortar_shell_mp":
        case "thermobaric_grenade_mp":
        case "frag_grenade_mp":
        case "claymore_mp":
            return 1;
        default:
            if ( var_1 )
            {

            }

            return 0;
    }
}

_id_2479( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) )
        var_1 = 1;

    switch ( var_0 )
    {
        case "specialty_scrambler":
        case "specialty_tacticalinsertion":
        case "specialty_portable_radar":
        case "concussion_grenade_mp":
        case "smoke_grenadejugg_mp":
        case "smoke_grenade_mp":
        case "motion_sensor_mp":
        case "emp_grenade_mp":
        case "flash_grenade_mp":
        case "trophy_mp":
        case "specialty_null":
        case "none":
            return 1;
        default:
            if ( var_1 )
            {

            }

            return 0;
    }
}

_id_2422( var_0 )
{
    return _func_0045( _func_00BA( "mp/perktable.csv", 1, var_0, 0 ) );
}

_id_23FE( var_0 )
{
    return _id_0454::_id_1D0F( var_0 ) != -1;
}

_id_247A( var_0 )
{
    switch ( var_0 )
    {
        case "specialty_paint":
        case "specialty_scavenger":
        case "specialty_fastreload":
        case "specialty_longersprint":
        case "specialty_blindeye":
            return 1;
        default:
            return 1;
    }
}

_id_247B( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) || var_1 != "specialty_anytwo" )
    {
        switch ( var_0 )
        {
            case "_specialty_blastshield":
            case "specialty_twoprimaries":
            case "specialty_quickdraw":
            case "specialty_hardline":
            case "specialty_assists":
            case "specialty_coldblooded":
                return 1;
            default:
                return 1;
        }
    }

    return 1;
}

_id_247C( var_0, var_1 )
{
    if ( !_func_0012( var_1 ) || var_1 != "specialty_anytwo" )
    {
        switch ( var_0 )
        {
            case "specialty_stalker":
            case "specialty_quieter":
            case "specialty_detectexplosive":
            case "specialty_paint":
            case "specialty_bulletaccuracy":
                return 1;
            default:
                return 1;
        }
    }

    return 1;
}

_id_2484( var_0 )
{
    if ( !_func_0012( level._id_448B ) )
    {
        level._id_448B = [];
        var_1 = level._id_4481;

        for ( var_3 = _func_00B7( var_1 ); _func_0012( var_3 ); var_3 = _func_00B8( var_1, var_3 ) )
        {
            var_2 = var_1[var_3];
            level._id_448B[var_2] = 1;
        }

        __asm_var_clear( 2 )
        __asm_var_clear( 0 )
    }

    if ( _func_0012( level._id_448B[var_0] ) )
        return 1;

    return 0;
}

_id_2478( var_0 )
{
    var_1 = _id_0454::_id_2398( var_0 ) || _id_0454::_id_2459( var_0 ) || _id_0454::_id_244E( var_0 ) || _id_0454::_id_245E( var_0 ) || var_0 == "none";

    if ( !var_1 )
    {

    }

    return var_1;
}

haschangedclass()
{
    return _func_0012( self._id_2590 ) && self._id_2590 != self._id_0EF0 || !_func_0012( self._id_2590 );
}

getnumabilitycategories()
{
    return 7;
}

getnumsubability()
{
    return 5;
}
