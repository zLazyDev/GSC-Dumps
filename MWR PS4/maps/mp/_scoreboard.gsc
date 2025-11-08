// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

processlobbyscoreboards()
{
    var_0 = level.placement["all"];

    for ( var_2 = getnextarraykey( var_0 ); isdefined( var_2 ); var_2 = getfirstarraykey( var_0, var_2 ) )
    {
        var_1 = var_0[var_2];
        var_1 setplayerscoreboardinfo();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )

    if ( level.multiteambased )
    {
        buildscoreboardtype( "multiteam" );
        var_3 = level.players;

        for ( var_4 = getnextarraykey( var_3 ); isdefined( var_4 ); var_4 = getfirstarraykey( var_3, var_4 ) )
        {
            var_1 = var_3[var_4];
            var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreboardType", "multiteam" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        setclientmatchdata( "alliesScore", -1 );
        setclientmatchdata( "axisScore", -1 );
        setclientmatchdata( "alliesFaction", "none" );
        setclientmatchdata( "axisFaction", "none" );
    }
    else if ( level.teambased )
    {
        var_5 = getteamscore( "allies" );
        var_6 = getteamscore( "axis" );

        if ( var_5 == var_6 )
            var_7 = "tied";
        else if ( var_5 > var_6 )
            var_7 = "allies";
        else
            var_7 = "axis";

        setclientmatchdata( "alliesScore", var_5 );
        setclientmatchdata( "axisScore", var_6 );
        setclientmatchdata( "alliesFaction", game["allies"] );
        setclientmatchdata( "axisFaction", game["axis"] );

        if ( var_7 == "tied" )
        {
            buildscoreboardtype( "allies" );
            buildscoreboardtype( "axis" );
            var_8 = level.players;

            for ( var_10 = getnextarraykey( var_8 ); isdefined( var_10 ); var_10 = getfirstarraykey( var_8, var_10 ) )
            {
                var_1 = var_8[var_10];
                var_9 = var_1.pers["team"];

                if ( !isdefined( var_9 ) )
                    continue;

                if ( var_9 == "spectator" )
                {
                    var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreboardType", "allies" );
                    continue;
                }

                var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreboardType", var_9 );
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
        }
        else
        {
            buildscoreboardtype( var_7 );
            var_11 = level.players;

            for ( var_12 = getnextarraykey( var_11 ); isdefined( var_12 ); var_12 = getfirstarraykey( var_11, var_12 ) )
            {
                var_1 = var_11[var_12];
                var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreboardType", var_7 );
            }

            __asm_var_clear( 1 )
            __asm_var_clear( 0 )
        }
    }
    else
    {
        buildscoreboardtype( "neutral" );
        var_13 = level.players;

        for ( var_14 = getnextarraykey( var_13 ); isdefined( var_14 ); var_14 = getfirstarraykey( var_13, var_14 ) )
        {
            var_1 = var_13[var_14];
            var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreboardType", "neutral" );
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        setclientmatchdata( "alliesScore", -1 );
        setclientmatchdata( "axisScore", -1 );
        setclientmatchdata( "alliesFaction", "none" );
        setclientmatchdata( "axisFaction", "none" );
    }

    var_15 = level.players;

    for ( var_24 = getnextarraykey( var_15 ); isdefined( var_24 ); var_24 = getfirstarraykey( var_15, var_24 ) )
    {
        var_1 = var_15[var_24];
        var_16 = 0;

        if ( !var_1 maps\mp\_utility::rankingenabled() )
            var_16 = var_1.pers["summary"]["xp"];
        else
            var_16 = var_1 gettotalmpxp() - var_1.pers["summary"]["matchStartXp"];

        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "totalXp", var_16 );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "scoreXp", var_1.pers["summary"]["score"] );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "challengeXp", var_1.pers["summary"]["challenge"] );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "matchXp", var_1.pers["summary"]["match"] );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "miscXp", var_1.pers["summary"]["misc"] );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "entitlementXp", var_1.pers["summary"]["entitlementXP"] );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "clanWarsXp", var_1.pers["summary"]["clanWarsXP"] );
        var_17 = "";
        var_18 = 0;
        var_19 = 0;

        if ( var_1.pers["nemesis_guid"] != "" )
        {
            var_20 = var_1.pers["nemesis_guid"];
            var_17 = getplayerxuidfromguid( var_20 );

            if ( isdefined( var_1.pers["killed_players"][var_20] ) )
                var_18 = maps\mp\_utility::clamptoshort( var_1.pers["killed_players"][var_20] );

            if ( isdefined( var_1.pers["killed_by"][var_20] ) )
                var_19 = maps\mp\_utility::clamptoshort( var_1.pers["killed_by"][var_20] );
        }

        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "nemesisXuid", var_17 );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "nemesisKills", var_18 );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "nemesisKilledBy", var_19 );
        var_21 = "";
        var_22 = 0;

        if ( var_1.pers["prey_guid"] != "" )
        {
            var_23 = var_1.pers["prey_guid"];
            var_21 = getplayerxuidfromguid( var_23 );

            if ( isdefined( var_1.pers["killed_players"][var_23] ) )
                var_22 = maps\mp\_utility::clamptoshort( var_1.pers["killed_players"][var_23] );
        }

        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "preyXuid", var_21 );
        var_1 setplayerdata( common_scripts\utility::getstatsgroup_common(), "round", "preyKills", var_22 );
    }

    __asm_var_clear( 7 )
    __asm_var_clear( 0 )
}

getplayerxuidfromguid( var_0 )
{
    var_1 = level.players;

    for ( var_3 = getnextarraykey( var_1 ); isdefined( var_3 ); var_3 = getfirstarraykey( var_1, var_3 ) )
    {
        var_2 = var_1[var_3];

        if ( var_2.guid == var_0 )
            return var_2.xuid;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    return "";
}

setplayerscoreboardinfo()
{
    var_0 = getclientmatchdata( "scoreboardPlayerCount" );

    if ( var_0 <= 24 )
    {
        setclientmatchdata( "players", self.clientmatchdataid, "score", self.pers["score"] );
        var_1 = self.pers["kills"];
        setclientmatchdata( "players", self.clientmatchdataid, "kills", var_1 );

        if ( level.gametype == "ctf" || level.gametype == "sr" || level.gametype == "gun" )
            var_2 = self.assists;
        else
            var_2 = self.pers["assists"];

        setclientmatchdata( "players", self.clientmatchdataid, "assists", var_2 );
        var_3 = self.pers["deaths"];
        setclientmatchdata( "players", self.clientmatchdataid, "deaths", var_3 );
        var_4 = self.pers["headshots"];
        setclientmatchdata( "players", self.clientmatchdataid, "headshots", var_4 );
        var_5 = self.pers["team"];
        setclientmatchdata( "players", self.clientmatchdataid, "team", var_5 );
        var_6 = game[self.pers["team"]];
        setclientmatchdata( "players", self.clientmatchdataid, "faction", var_6 );
        var_7 = self.pers["extrascore0"];
        setclientmatchdata( "players", self.clientmatchdataid, "extrascore0", var_7 );
        var_8 = self.pers["extrascore1"];
        setclientmatchdata( "players", self.clientmatchdataid, "extrascore1", var_8 );
        var_9 = 0;

        if ( isdefined( self.pers["division"] ) && isdefined( self.pers["division"]["index"] ) )
            var_9 = self.pers["division"]["index"];

        setclientmatchdata( "players", self.clientmatchdataid, "division", var_9 );
        var_10 = self getplayerdata( common_scripts\utility::getstatsgroup_common(), "callingCardIndex" );
        setclientmatchdata( "players", self.clientmatchdataid, "callingCardIndex", var_10 );
        var_11 = self getplayerdata( common_scripts\utility::getstatsgroup_common(), "emblemPatchIndex" );
        setclientmatchdata( "players", self.clientmatchdataid, "emblemPatchIndex", var_11 );
        var_0++;
        setclientmatchdata( "scoreboardPlayerCount", var_0 );
    }
    else
    {

    }
}

buildscoreboardtype( var_0 )
{
    if ( var_0 == "multiteam" )
    {
        var_1 = 0;
        var_2 = level.teamnamelist;

        for ( var_7 = getnextarraykey( var_2 ); isdefined( var_7 ); var_7 = getfirstarraykey( var_2, var_7 ) )
        {
            var_3 = var_2[var_7];
            var_4 = level.placement[var_3];

            for ( var_6 = getnextarraykey( var_4 ); isdefined( var_6 ); var_6 = getfirstarraykey( var_4, var_6 ) )
            {
                var_5 = var_4[var_6];
                setclientmatchdata( "scoreboards", "multiteam", "scoreboard", var_1, var_5.clientmatchdataid );
                var_1++;
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 4 )
        __asm_var_clear( 0 )
    }
    else if ( var_0 == "neutral" )
    {
        var_1 = 0;
        var_8 = level.placement["all"];

        for ( var_9 = getnextarraykey( var_8 ); isdefined( var_9 ); var_9 = getfirstarraykey( var_8, var_9 ) )
        {
            var_5 = var_8[var_9];
            setclientmatchdata( "scoreboards", var_0, "scoreboard", var_1, var_5.clientmatchdataid );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
    else
    {
        var_10 = maps\mp\_utility::getotherteam( var_0 );
        var_1 = 0;
        var_11 = level.placement[var_0];

        for ( var_12 = getnextarraykey( var_11 ); isdefined( var_12 ); var_12 = getfirstarraykey( var_11, var_12 ) )
        {
            var_5 = var_11[var_12];
            setclientmatchdata( "scoreboards", var_0, "scoreboard", var_1, var_5.clientmatchdataid );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
        var_13 = level.placement[var_10];

        for ( var_14 = getnextarraykey( var_13 ); isdefined( var_14 ); var_14 = getfirstarraykey( var_13, var_14 ) )
        {
            var_5 = var_13[var_14];
            setclientmatchdata( "scoreboards", var_0, "scoreboard", var_1, var_5.clientmatchdataid );
            var_1++;
        }

        __asm_var_clear( 1 )
        __asm_var_clear( 0 )
    }
}
