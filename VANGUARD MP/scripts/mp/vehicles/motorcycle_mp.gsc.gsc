
motorcycle_mp_init()
{
    scripts\cp_mp\utility\script_utility::registersharedfunc( "motorcycle", "spawnCallback", ::motorcycle_mp_spawncallback );
    motorcycle_mp_initmines();
    motorcycle_mp_initspawning();
    _id_0AC1::_id_1022A( "motorcycle", scripts\cp_mp\vehicles\motorcycle.gsc::motorcycle_explode );
}

motorcycle_mp_initspawning()
{
    var_0 = _id_09E4::_id_10276( "motorcycle", 1 );
    var_0._id_0E01 = _id_09E4::_id_10267;
}

motorcycle_mp_initmines()
{
    var_0 = _id_09E2::_id_10144( "motorcycle", 1 );
    var_0._id_5FDC = 45;
    var_0._id_2093 = 45;
    var_0._id_919A = 28;
    var_0._id_C862 = 28;
    var_0._id_2954 = 15;
    var_0._id_4B96 = 30;
    var_0._id_98A0 = ( 0, 0, 30 );
}

motorcycle_mp_spawncallback( var_0, var_1 )
{
    var_2 = scripts\cp_mp\vehicles\motorcycle.gsc::motorcycle_create( var_0, var_1 );

    if ( isdefined( var_2 ) && _id_09E4::_id_10272() )
        var_2._id_AAA9 = ::motorcycle_mp_ondeathrespawncallback;

    return var_2;
}

motorcycle_mp_ondeathrespawncallback()
{
    thread motorcycle_mp_waitandspawn();
}

motorcycle_mp_waitandspawn()
{
    var_0 = _id_09E5::_id_6E3F( self );
    var_1 = spawnstruct();
    _id_09E5::_id_3D67( var_0, var_1 );
    var_2 = spawnstruct();
    var_3 = _id_09E4::_id_10290( "motorcycle", var_1, var_2 );
}
