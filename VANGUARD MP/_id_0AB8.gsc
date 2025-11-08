
_id_ECDD()
{
    scripts\cp_mp\utility\script_utility::registersharedfunc( "tac_rover", "spawnCallback", ::_id_ECE0 );
    _id_ED25();
    _id_ECDE();
    _id_0AC1::_id_1022A( "tac_rover", _id_09DA::_id_ECD0 );
}

_id_ECDE()
{
    var_0 = _id_09E4::_id_10276( "tac_rover", 1 );
    var_0._id_0E01 = _id_09E4::_id_10267;
}

_id_ED25()
{
    var_0 = _id_09E2::_id_10144( "tac_rover", 1 );
    var_0._id_5FDC = 90;
    var_0._id_2093 = 115;
    var_0._id_919A = 38;
    var_0._id_C862 = 38;
    var_0._id_2954 = 20;
    var_0._id_4B96 = 35;
    var_0._id_98A0 = ( 0, -8, 50 );
}

_id_ECE0( var_0, var_1 )
{
    var_2 = _id_09DA::_id_ECC9( var_0, var_1 );

    if ( isdefined( var_2 ) && _id_09E4::_id_10272() )
        var_2._id_AAA9 = ::_id_ECDF;

    return var_2;
}

_id_ECDF()
{
    thread _id_ECE1();
}

_id_ECE1()
{
    var_0 = _id_09E5::_id_6E3F( self );
    var_1 = spawnstruct();
    _id_09E5::_id_3D67( var_0, var_1 );
    var_2 = spawnstruct();
    var_3 = _id_09E4::_id_10290( "tac_rover", var_1, var_2 );
}
