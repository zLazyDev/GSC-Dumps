
initpersstat( var_0 )
{
    if ( !isdefined( self.pers[var_0] ) )
        self.pers[var_0] = 0;
}

getpersstat( var_0 )
{
    return self.pers[var_0];
}

incpersstat( var_0, var_1 )
{
    if ( disablepersupdates() )
        return;

    if ( !isplayer( self ) )
        return;

    if ( isdefined( self.leaderboarddata[var_0] ) )
        self.leaderboarddata[var_0] += var_1;

    _func_040F( self, var_0, var_1 );
}

initleaderboardstat( var_0 )
{
    if ( !isdefined( self.leaderboarddata[var_0] ) )
        self.leaderboarddata[var_0] = 0;
}

setextrascore0( var_0 )
{
    if ( disablepersupdates() )
        return;

    if ( var_0 >= 65000 )
        var_0 = 65000;

    self.extrascore0 = var_0;
    self.pers["extrascore0"] = var_0;
}

setextrascore1( var_0 )
{
    if ( disablepersupdates() )
        return;

    if ( var_0 >= 255 )
        var_0 = 255;

    self.extrascore1 = var_0;
    self.pers["extrascore1"] = var_0;
}

setextrascore2( var_0 )
{
    if ( disablepersupdates() )
        return;

    if ( var_0 >= 65000 )
        var_0 = 65000;

    self.extrascore2 = var_0;
    self.pers["extrascore2"] = var_0;
}

setextrascore3( var_0 )
{
    if ( disablepersupdates() )
        return;

    if ( var_0 >= 65000 )
        var_0 = 65000;

    self.extrascore3 = var_0;
    self.pers["extrascore3"] = var_0;
}

disablepersupdates()
{
    if ( istrue( game["practiceRound"] ) )
        return 1;

    if ( istrue( level.disablestattracking ) )
        return 1;

    return 0;
}

getplayerdataprogressiongroup()
{
    if ( level.leagueplaymatch )
        return "leagueplayprogression";

    return "mp";
}

getplayerdataloadoutgroup()
{
    if ( isgamebattlematch() )
        return "privateloadouts";

    if ( level.leagueplaymatch )
    {
        if ( getdvarint( "#x391b828c1f556b457", 0 ) )
            return "leagueplayloadouts";
        else
            return "rankedloadouts";
    }

    if ( level.rankedmatch && !scripts\mp\utility\_game::isanymlgmatch() )
        return "rankedloadouts";

    return "privateloadouts";
}

setplayerdatagroups()
{
    level.loadoutsgroup = getplayerdataloadoutgroup();
    level.progressiongroup = getplayerdataprogressiongroup();
}

canrecordcombatrecordstats()
{
    if ( scripts\mp\utility\_game::getgametype() == "infect" )
        return 0;

    if ( scripts\mp\utility\_game::getgametype() == "br" && !scripts\mp\_flags::gameflag( "prematch_done" ) )
        return 0;

    return level.rankedmatch && !istrue( level.ignorescoring );
}

getstreakrecordtype( var_0 )
{
    if ( isenumvaluevalid( "mp", "LethalScorestreakStatItems", var_0 ) )
        return "lethalScorestreakStats";

    if ( isenumvaluevalid( "mp", "SupportScorestreakStatItems", var_0 ) )
        return "supportScorestreakStats";

    return undefined;
}
