
_id_D6C2( var_0 )
{
    self makeusable();

    foreach ( var_2 in level.players )
    {
        if ( var_2 != var_0 )
        {
            self disableplayeruse( var_2 );
            continue;
        }

        self enableplayeruse( var_2 );
    }
}

_id_D46B()
{
    foreach ( var_1 in level.players )
        self disableplayeruse( var_1 );
}

_id_9A0F( var_0 )
{
    self makeusable();
    thread _id_0DAF( var_0 );
}

_id_0DAF( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        foreach ( var_2 in level.players )
        {
            if ( var_2.team == var_0 )
            {
                self enableplayeruse( var_2 );
                continue;
            }

            self disableplayeruse( var_2 );
        }

        level waittill( "joined_team" );
    }
}

_id_99E7( var_0, var_1 )
{
    self makeusable();
    thread _id_0DA8( var_0, var_1 );
}

_id_0DA8( var_0, var_1 )
{
    self endon( "death" );
    var_2 = var_0.team;

    for (;;)
    {
        if ( level._id_EF65 )
        {
            foreach ( var_4 in level.players )
            {
                if ( istrue( var_1 ) )
                {
                    if ( var_4.team != var_2 || var_4 == var_0 )
                        self enableplayeruse( var_4 );
                    else
                        self disableplayeruse( var_4 );

                    continue;
                }

                if ( var_4.team != var_2 )
                {
                    self enableplayeruse( var_4 );
                    continue;
                }

                self disableplayeruse( var_4 );
            }
        }
        else
        {
            foreach ( var_4 in level.players )
            {
                if ( istrue( var_1 ) )
                {
                    self enableplayeruse( var_4 );
                    continue;
                }

                if ( var_4 != var_0 )
                {
                    self enableplayeruse( var_4 );
                    continue;
                }

                self disableplayeruse( var_4 );
            }
        }

        level waittill( "joined_team" );
    }
}

_id_A6C3( var_0 )
{
    self notify( "notusablejoiningplayers" );
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "death_or_disconnect" );
    self endon( "notusablejoiningplayers" );
    self endon( "makeExplosiveUnusable" );

    for (;;)
    {
        level waittill( "player_spawned", var_1 );

        if ( isdefined( var_1 ) && var_1 != var_0 )
            self disableplayeruse( var_1 );
    }
}

_id_A6C2( var_0, var_1 )
{
    self notify( "notusableafterownerchange" );
    self endon( "death" );
    level endon( "game_ended" );
    var_0 endon( "death_or_disconnect" );
    self endon( "notusableafterownerchange" );
    self endon( "makeExplosiveUnusable" );

    for (;;)
    {
        var_1 waittill( "ownerChanged" );
        self disableplayeruse( var_0 );
    }
}
