
get_text_safe( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
        return var_0 + "";

    if ( isdefined( var_1 ) )
        return var_1;

    return "";
}

waittill_buttonpressedandreleased_debug( var_0, var_1, var_2 )
{
    self endon( "death" );

    for (;;)
    {
        if ( !self _meth_805E( var_0 ) )
            break;

        waitframe;
    }

    for (;;)
    {
        if ( isdefined( var_1 ) )
        {

        }

        if ( self _meth_805E( var_0 ) )
            break;

        waitframe;
    }

    if ( isdefined( var_2 ) )
        _func_0101( var_2 );
    else if ( isdefined( var_1 ) )
        _func_0101( "Performed:" + var_1 );
}
