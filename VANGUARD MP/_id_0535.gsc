#using_animtree("dog");

_id_028F()
{
    self setmodel( "c_s4_ger_shepherd_01" );
    self._id_24FB = 0;
    self._id_18F3 = "dog";
    self._id_189C = "dog";
    self._id_10691 = "unitednations";
    self _meth_82FF( "vestlight" );
    self _meth_884D( "millghtgr" );

    if ( _func_011C( self ) )
        self _meth_84C3( "ai_lochit_dmgtable" );

    self _meth_841D( #animtree );
}

_id_0340()
{
    _func_01AC( "c_s4_ger_shepherd_01" );
}

_id_9967()
{
    self._id_189C = "dog";
    self._id_10691 = "unitednations";
    self setmodel( "c_s4_ger_shepherd_01" );
}

_id_BB60( var_0 )
{
    level._id_11ED[var_0]["animclass"] = "dog";
}
