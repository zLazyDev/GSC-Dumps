
setmodelfromarray( var_0 )
{
    if ( !scripts\common\utility::issp() )
        self setmodel( var_0[randomint( var_0.size )] );
    else
    {
        if ( !isdefined( level.character_model_cache ) )
            level.character_model_cache = [];

        var_1 = _id_654B( var_0 );

        if ( !isdefined( var_1 ) )
            var_1 = var_0[randomint( var_0.size )];

        level.character_model_cache["last_used"] = var_1;
        level.character_model_cache[var_1]++;
        self setmodel( var_1 );
    }
}

_id_654B( var_0 )
{
    var_1 = [];
    var_2 = 999999;
    var_1[0] = 0;

    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        if ( !isdefined( level.character_model_cache[var_0[var_3]] ) )
            level.character_model_cache[var_0[var_3]] = 0;

        var_4 = level.character_model_cache[var_0[var_3]];

        if ( var_4 > var_2 )
            continue;

        if ( var_4 < var_2 )
        {
            var_1 = [];
            var_2 = var_4;
        }

        var_1[var_1.size] = var_3;
    }

    var_5 = _id_BFD5( var_1 );
    return var_0[var_5];
}

_id_BB6B( var_0 )
{
    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        _func_01AC( var_0[var_1] );
}

_id_1D8B( var_0, var_1 )
{
    if ( !isdefined( level._id_33F9 ) )
        level._id_33F9 = [];

    if ( !isdefined( level._id_33F9[var_0] ) )
        level._id_33F9[var_0] = randomint( var_1.size );

    var_2 = ( level._id_33F9[var_0] + 1 ) % var_1.size;

    if ( isdefined( self._id_CCD9 ) )
        var_2 = self._id_CCD9 % var_1.size;

    level._id_33F9[var_0] = var_2;
    self _meth_801F( var_1[var_2], "", 1 );
    self._id_7611 = var_1[var_2];
}

_id_1D8A( var_0, var_1 )
{
    if ( !isdefined( level._id_33F8 ) )
        level._id_33F8 = [];

    if ( !isdefined( level._id_33F8[var_0] ) )
        level._id_33F8[var_0] = randomint( var_1.size );

    var_2 = ( level._id_33F8[var_0] + 1 ) % var_1.size;
    level._id_33F8[var_0] = var_2;
    self _meth_801F( var_1[var_2] );
    self.hatmodel = var_1[var_2];
}

_id_A445()
{
    self _meth_809E();
    var_0 = self.anim_gunhand;

    if ( !isdefined( var_0 ) )
        return;

    self.anim_gunhand = "none";
    self [[ anim._id_BE6F ]]( var_0 );
}

_id_CB31()
{
    var_0["gunHand"] = self.anim_gunhand;
    var_0["gunInHand"] = self.anim_guninhand;
    var_0["model"] = self.model;
    var_0["hatModel"] = self.hatmodel;

    if ( isdefined( self._id_02DA ) )
        var_0["name"] = self._id_02DA;
    else
    {

    }

    var_1 = self _meth_8117();

    for ( var_2 = 0; var_2 < var_1; var_2++ )
    {
        var_0["attach"][var_2]["model"] = self _meth_8115( var_2 );
        var_0["attach"][var_2]["tag"] = self _meth_8118( var_2 );
    }

    return var_0;
}

_id_95A8( var_0 )
{
    self _meth_809E();
    self.anim_gunhand = var_0["gunHand"];
    self.anim_guninhand = var_0["gunInHand"];
    self setmodel( var_0["model"] );
    self.hatmodel = var_0["hatModel"];

    if ( isdefined( var_0["name"] ) )
        self._id_02DA = var_0["name"];
    else
    {

    }

    var_1 = var_0["attach"];
    var_2 = var_1.size;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
        self _meth_801F( var_1[var_3]["model"], var_1[var_3]["tag"] );
}

_id_0340( var_0 )
{
    if ( isdefined( var_0["name"] ) )
    {

    }
    else
    {

    }

    _func_01AC( var_0["model"] );
    var_1 = var_0["attach"];
    var_2 = var_1.size;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
        _func_01AC( var_1[var_3]["model"] );
}

_id_66D6( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;

    if ( isdefined( var_3 ) )
        var_5 = strtok( var_3, "_" );
    else
        var_5 = strtok( self._id_00E8, "_" );

    if ( !scripts\common\utility::issp() )
    {
        if ( isdefined( self.pers["modelIndex"] ) && self.pers["modelIndex"] < var_0 )
            return self.pers["modelIndex"];

        var_4 = randomint( var_0 );
        self.pers["modelIndex"] = var_4;
        return var_4;
    }
    else if ( var_5.size <= 2 )
        return randomint( var_0 );

    var_6 = "auto";

    if ( isdefined( self._id_CCD9 ) )
        var_4 = self._id_CCD9;
    else if ( isdefined( var_1 ) )
        var_4 = _id_66EA( var_1 );

    if ( isdefined( self._id_CCD8 ) )
        var_6 = "group_" + self._id_CCD8;

    if ( !isdefined( level._id_33FA ) )
        level._id_33FA = [];

    if ( !isdefined( level._id_33FA[var_6] ) )
        level._id_33FA[var_6] = [];

    if ( !isdefined( var_4 ) )
    {
        var_4 = _id_654A( var_2, var_6 );

        if ( !isdefined( var_4 ) )
            var_4 = randomint( var_2.size );
    }

    if ( !isdefined( level._id_33FA[var_6][var_2[var_4]] ) )
        level._id_33FA[var_6][var_2[var_4]] = 0;

    level._id_33FA[var_6][var_2[var_4]]++;
    return var_4;
}

_id_654A( var_0, var_1 )
{
    var_2 = [];
    var_3 = 999999;
    var_2[0] = 0;

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        if ( !isdefined( level._id_33FA[var_1][var_0[var_4]] ) )
            level._id_33FA[var_1][var_0[var_4]] = 0;

        var_5 = level._id_33FA[var_1][var_0[var_4]];

        if ( var_5 > var_3 )
            continue;

        if ( var_5 < var_3 )
        {
            var_2 = [];
            var_3 = var_5;
        }

        var_2[var_2.size] = var_4;
    }

    return _id_BFD5( var_2 );
}

_id_81CC( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < var_2; var_3++ )
        level._id_33FA[var_0][var_1][var_3] = 0;
}

_id_66E6( var_0 )
{
    return randomint( var_0 );
}

_id_BFD5( var_0 )
{
    return var_0[randomint( var_0.size )];
}

_id_66EA( var_0 )
{
    var_1 = randomfloat( 1 );

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( var_1 < var_0[var_2] )
            return var_2;
    }

    return 0;
}
