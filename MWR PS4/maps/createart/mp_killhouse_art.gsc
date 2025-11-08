// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

main()
{
    level.tweakfile = 1;

    if ( isusinghdr() )
        maps\createart\mp_killhouse_fog_hdr::main();
    else
        maps\createart\mp_killhouse_fog::main();

    visionsetnaked( "mp_killhouse", 0 );
}
