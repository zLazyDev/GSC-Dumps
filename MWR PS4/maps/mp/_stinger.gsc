// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

initstingerusage()
{
    self.stingerstage = undefined;
    self.stingertarget = undefined;
    self.stingerlockstarttime = undefined;
    self.stingerlostsightlinetime = undefined;
    thread resetstingerlockingondeath();
}

resetstingerlocking()
{
    if ( !isdefined( self.stingeruseentered ) )
        return;

    self.stingeruseentered = undefined;
    self notify( "stop_javelin_locking_feedback" );
    self notify( "stop_javelin_locked_feedback" );
    self weaponlockfree();
    initstingerusage();
}

resetstingerlockingondeath()
{
    self endon( "disconnect" );
    self notify( "ResetStingerLockingOnDeath" );
    self endon( "ResetStingerLockingOnDeath" );

    for (;;)
    {
        self waittill( "death" );
        resetstingerlocking();
    }
}

stillvalidstingerlock( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !self worldpointinreticle_circle( var_0.origin, 65, 85 ) )
        return 0;

    if ( isdefined( level.ac130 ) && self.stingertarget == level.ac130.planemodel && !isdefined( level.ac130player ) )
        return 0;

    return 1;
}

loopstingerlockingfeedback()
{
    self endon( "faux_spawn" );
    self endon( "stop_javelin_locking_feedback" );

    for (;;)
    {
        if ( isdefined( level.chopper ) && isdefined( level.chopper.gunner ) && isdefined( self.stingertarget ) && self.stingertarget == level.chopper.gunner )
            level.chopper.gunner playlocalsound( "missile_locking" );

        if ( isdefined( level.ac130player ) && isdefined( self.stingertarget ) && self.stingertarget == level.ac130.planemodel )
            level.ac130player playlocalsound( "missile_locking" );

        self playlocalsound( "stinger_locking" );
        self playrumbleonentity( "ac130_25mm_fire" );
        wait 0.6;
    }
}

loopstingerlockedfeedback()
{
    self endon( "faux_spawn" );
    self endon( "stop_javelin_locked_feedback" );

    for (;;)
    {
        if ( isdefined( level.chopper ) && isdefined( level.chopper.gunner ) && isdefined( self.stingertarget ) && self.stingertarget == level.chopper.gunner )
            level.chopper.gunner playlocalsound( "missile_locking" );

        if ( isdefined( level.ac130player ) && isdefined( self.stingertarget ) && self.stingertarget == level.ac130.planemodel )
            level.ac130player playlocalsound( "missile_locking" );

        self playlocalsound( "stinger_locked" );
        self playrumbleonentity( "ac130_25mm_fire" );
        wait 0.25;
    }
}

locksighttest( var_0 )
{
    var_1 = self geteye();

    if ( !isdefined( var_0 ) )
        return 0;

    var_2 = sighttracepassed( var_1, var_0.origin, 0, var_0 );

    if ( var_2 )
        return 1;

    var_3 = var_0 getpointinbounds( 1, 0, 0 );
    var_2 = sighttracepassed( var_1, var_3, 0, var_0 );

    if ( var_2 )
        return 1;

    var_4 = var_0 getpointinbounds( -1, 0, 0 );
    var_2 = sighttracepassed( var_1, var_4, 0, var_0 );

    if ( var_2 )
        return 1;

    return 0;
}

stingerdebugdraw( var_0 )
{

}

softsighttest()
{
    var_0 = 500;

    if ( locksighttest( self.stingertarget ) )
    {
        self.stingerlostsightlinetime = 0;
        return 1;
    }

    if ( self.stingerlostsightlinetime == 0 )
        self.stingerlostsightlinetime = gettime();

    var_1 = gettime() - self.stingerlostsightlinetime;

    if ( var_1 >= var_0 )
    {
        resetstingerlocking();
        return 0;
    }

    return 1;
}

gettargetlist()
{
    var_0 = [];

    if ( maps\mp\_utility::invirtuallobby() )
        return var_0;

    if ( level.teambased )
    {
        if ( isdefined( level.chopper ) && ( level.chopper.team != self.team || isdefined( level.chopper.owner ) && level.chopper.owner == self ) )
            var_0[var_0.size] = level.chopper;

        if ( isdefined( level.ac130player ) && level.ac130player.team != self.team )
            var_0[var_0.size] = level.ac130.planemodel;

        if ( isdefined( level.harriers ) )
        {
            var_1 = level.harriers;

            for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
            {
                var_2 = var_1[var_3];

                if ( isdefined( var_2 ) && ( var_2.team != self.team || isdefined( var_2.owner ) && var_2.owner == self ) )
                    var_0[var_0.size] = var_2;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( level.multiteambased )
        {
            for ( var_4 = 0; var_4 < level.teamnamelist.size; var_4++ )
            {
                if ( self.team != level.teamnamelist[var_4] )
                {
                    if ( level.uavmodels[level.teamnamelist[var_4]].size )
                    {
                        var_5 = level.uavmodels[level.teamnamelist[var_4]];

                        for ( var_7 = getnextarraykey( var_5 ); isdefined( var_7 ); var_7 = getfirstarraykey( var_5, var_7 ) )
                        {
                            var_6 = var_5[var_7];
                            var_0[var_0.size] = var_6;
                        }

                        __asm_var_clear( 2 )
                        __asm_var_clear( 0 )
                    }
                }
            }
        }
        else if ( level.uavmodels[level.otherteam[self.team]].size )
        {
            var_8 = level.uavmodels[level.otherteam[self.team]];

            for ( var_9 = getnextarraykey( var_8 ); isdefined( var_9 ); var_9 = getfirstarraykey( var_8, var_9 ) )
            {
                var_6 = var_8[var_9];
                var_0[var_0.size] = var_6;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( isdefined( level.littlebirds ) )
        {
            var_10 = level.littlebirds;

            for ( var_12 = getnextarraykey( var_10 ); isdefined( var_12 ); var_12 = getfirstarraykey( var_10, var_12 ) )
            {
                var_11 = var_10[var_12];

                if ( isdefined( var_11 ) && ( var_11.team != self.team || isdefined( var_11.owner ) && var_11.owner == self ) )
                    var_0[var_0.size] = var_11;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( isdefined( level.ugvs ) )
        {
            var_13 = level.ugvs;

            for ( var_15 = getnextarraykey( var_13 ); isdefined( var_15 ); var_15 = getfirstarraykey( var_13, var_15 ) )
            {
                var_14 = var_13[var_15];

                if ( isdefined( var_14 ) && ( var_14.team != self.team || isdefined( var_14.owner ) && var_14.owner == self ) )
                    var_0[var_0.size] = var_14;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }
    else
    {
        if ( isdefined( level.chopper ) )
            var_0[var_0.size] = level.chopper;

        if ( isdefined( level.ac130player ) )
            var_0[var_0.size] = level.ac130.planemodel;

        if ( isdefined( level.harriers ) )
        {
            var_16 = level.harriers;

            for ( var_17 = getnextarraykey( var_16 ); isdefined( var_17 ); var_17 = getfirstarraykey( var_16, var_17 ) )
            {
                var_2 = var_16[var_17];

                if ( isdefined( var_2 ) )
                    var_0[var_0.size] = var_2;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( level.uavmodels.size )
        {
            var_18 = level.uavmodels;

            for ( var_19 = getnextarraykey( var_18 ); isdefined( var_19 ); var_19 = getfirstarraykey( var_18, var_19 ) )
            {
                var_6 = var_18[var_19];

                if ( isdefined( var_6.owner ) && var_6.owner == self )
                    continue;

                var_0[var_0.size] = var_6;
            }

            __asm_var_clear( 2 )
        }

        if ( isdefined( level.littlebirds ) )
        {
            var_20 = level.littlebirds;

            for ( var_21 = getnextarraykey( var_20 ); isdefined( var_21 ); var_21 = getfirstarraykey( var_20, var_21 ) )
            {
                var_11 = var_20[var_21];

                if ( !isdefined( var_11 ) )
                    continue;

                var_0[var_0.size] = var_11;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }

        if ( isdefined( level.ugvs ) )
        {
            var_22 = level.ugvs;

            for ( var_23 = getnextarraykey( var_22 ); isdefined( var_23 ); var_23 = getfirstarraykey( var_22, var_23 ) )
            {
                var_14 = var_22[var_23];

                if ( !isdefined( var_14 ) )
                    continue;

                var_0[var_0.size] = var_14;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
    }

    return var_0;
}

stingerusageloop()
{
    if ( !isplayer( self ) )
        return;

    self endon( "death" );
    self endon( "disconnect" );
    self endon( "faux_spawn" );
    var_0 = 1000;
    initstingerusage();

    for (;;)
    {
        wait 0.05;

        if ( self playerads() < 0.95 )
        {
            resetstingerlocking();
            continue;
        }

        var_1 = self getcurrentweapon();

        if ( issubstr( var_1, "stingerm7" ) )
            continue;

        if ( var_1 != "stinger_mp" )
        {
            resetstingerlocking();
            continue;
        }

        self.stingeruseentered = 1;

        if ( !isdefined( self.stingerstage ) )
            self.stingerstage = 0;

        stingerdebugdraw( self.stingertarget );

        if ( self.stingerstage == 0 )
        {
            var_2 = gettargetlist();

            if ( var_2.size == 0 )
                continue;

            var_3 = [];
            var_4 = var_2;

            for ( var_7 = getnextarraykey( var_4 ); isdefined( var_7 ); var_7 = getfirstarraykey( var_4, var_7 ) )
            {
                var_5 = var_4[var_7];

                if ( !isdefined( var_5 ) )
                    continue;

                var_6 = self worldpointinreticle_circle( var_5.origin, 65, 75 );

                if ( var_6 )
                    var_3[var_3.size] = var_5;
            }

            __asm_var_clear( 6 )
            __asm_var_clear( 3 )

            if ( var_3.size == 0 )
                continue;

            var_8 = sortbydistance( var_3, self.origin );

            if ( !locksighttest( var_8[0] ) )
                continue;

            thread loopstingerlockingfeedback();
            self.stingertarget = var_8[0];
            self.stingerlockstarttime = gettime();
            self.stingerstage = 1;
            self.stingerlostsightlinetime = 0;
        }

        if ( self.stingerstage == 1 )
        {
            if ( !stillvalidstingerlock( self.stingertarget ) )
            {
                resetstingerlocking();
                continue;
            }

            var_9 = softsighttest();

            if ( !var_9 )
                continue;

            var_10 = gettime() - self.stingerlockstarttime;

            if ( maps\mp\_utility::_hasperk( "specialty_fasterlockon" ) )
            {
                if ( var_10 < var_0 * 0.5 )
                    continue;
            }
            else if ( var_10 < var_0 )
                continue;

            self notify( "stop_javelin_locking_feedback" );
            thread loopstingerlockedfeedback();
            self weaponlockfinalize( self.stingertarget );
            self.stingerstage = 2;
        }

        if ( self.stingerstage == 2 )
        {
            var_9 = softsighttest();

            if ( !var_9 )
                continue;

            if ( !stillvalidstingerlock( self.stingertarget ) )
            {
                resetstingerlocking();
                continue;
            }
        }
    }
}
