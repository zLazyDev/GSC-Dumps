
_id_BD75()
{
    if ( level._id_A2FC )
    {
        _id_2D0A( "multiteam" );

        foreach ( var_1 in level.players )
            var_1 setplayerdata( "common", "round", "scoreboardType", "multiteam" );

        if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
        {
            _func_01D0( "alliesScore", -1 );
            _func_01D0( "axisScore", -1 );
            _func_01D0( "alliesKills", -1 );
            _func_01D0( "alliesDeaths", -1 );
        }
    }
    else if ( level._id_EF65 )
    {
        var_3 = _func_00DB( "allies" );
        var_4 = _func_00DB( "axis" );
        var_5 = 0;
        var_6 = 0;

        foreach ( var_1 in level.players )
        {
            if ( isdefined( var_1.pers["team"] ) && var_1.pers["team"] == "allies" )
            {
                var_5 += var_1.pers["kills"];
                var_6 += var_1.pers["deaths"];
            }
        }

        var_9 = "tie";

        if ( scripts\mp\utility\_game::_id_82D1() )
        {
            if ( scripts\mp\utility\_game::_id_8AA1() )
            {
                if ( game["timeToBeatTeam"] == "none" )
                {
                    if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
                    {
                        _func_01D0( "alliesTTB", 0 );
                        _func_01D0( "axisTTB", 0 );
                    }

                    var_9 = "tie";
                }
                else
                {
                    if ( "allies" == game["timeToBeatTeam"] )
                        var_3++;
                    else
                        var_4++;

                    if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
                    {
                        _func_01D0( "alliesTTB", scripts\engine\_utility::_id_F082( "allies" == game["timeToBeatTeam"], game["timeToBeat"], game["timeToBeatOld"] ) );
                        _func_01D0( "axisTTB", scripts\engine\_utility::_id_F082( "axis" == game["timeToBeatTeam"], game["timeToBeat"], game["timeToBeatOld"] ) );
                    }

                    var_9 = game["timeToBeatTeam"];
                }
            }
            else if ( scripts\mp\utility\_game::_id_8A16() )
            {

            }
        }
        else if ( var_3 == var_4 )
            var_9 = "tie";
        else if ( var_3 > var_4 )
            var_9 = "allies";
        else
            var_9 = "axis";

        if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
        {
            _func_01D0( "alliesScore", var_3 );
            _func_01D0( "axisScore", var_4 );
            _func_01D0( "alliesKills", var_5 );
            _func_01D0( "alliesDeaths", var_6 );
        }

        if ( var_9 == "tie" )
        {
            _id_2D0A( "allies" );
            _id_2D0A( "axis" );

            foreach ( var_1 in level.players )
            {
                var_11 = var_1.pers["team"];

                if ( !isdefined( var_11 ) )
                    continue;

                if ( var_11 == "spectator" || var_11 == "follower" )
                {
                    var_1 setplayerdata( "common", "round", "scoreboardType", "allies" );
                    continue;
                }

                var_1 setplayerdata( "common", "round", "scoreboardType", var_11 );
            }
        }
        else
        {
            _id_2D0A( var_9 );

            foreach ( var_1 in level.players )
                var_1 setplayerdata( "common", "round", "scoreboardType", var_9 );
        }
    }
    else
    {
        _id_2D0A( "neutral" );

        foreach ( var_1 in level.players )
            var_1 setplayerdata( "common", "round", "scoreboardType", "neutral" );

        if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
        {
            _func_01D0( "alliesScore", -1 );
            _func_01D0( "axisScore", -1 );
            _func_01D0( "alliesKills", -1 );
            _func_01D0( "alliesDeaths", -1 );
        }
    }

    if ( getdvarint( "#x36325d0d09e7e5310" ) != 0 )
        _func_01D0( "maxClients", level._id_9C5D );

    foreach ( var_1 in level.players )
    {
        if ( isdefined( var_1.pers["summary"] ) )
        {
            var_1 setplayerdata( "common", "round", "totalXp", var_1.pers["summary"]["xp"] );
            var_1 setplayerdata( "common", "round", "scoreXp", var_1.pers["summary"]["score"] );
            var_1 setplayerdata( "common", "round", "challengeXp", var_1.pers["summary"]["challenge"] );
            var_1 setplayerdata( "common", "round", "matchXp", var_1.pers["summary"]["match"] );
            var_1 setplayerdata( "common", "round", "miscXp", var_1.pers["summary"]["misc"] );
            var_1 setplayerdata( "common", "round", "medalXp", var_1.pers["summary"]["medal"] );
            var_1 setplayerdata( "common", "common_entitlement_xp", var_1.pers["summary"]["bonusXP"] );
        }
    }
}

_id_D66F()
{
    if ( getdvarint( "#x36325d0d09e7e5310" ) == 0 )
        return;

    var_0 = _func_007F( "scoreboardPlayerCount" );

    if ( var_0 < 200 )
    {
        if ( isdefined( self.pers["score"] ) )
            _func_01D0( "players", self._id_39A2, "score", self.pers["score"] );

        if ( isdefined( self.pers["kills"] ) )
        {
            var_1 = self.pers["kills"];
            _func_01D0( "players", self._id_39A2, "kills", var_1 );
        }

        if ( scripts\mp\utility\_game::getgametype() == "dm" || scripts\mp\utility\_game::getgametype() == "gun" )
            var_2 = self._id_006F;
        else if ( isdefined( self.pers["assists"] ) )
            var_2 = self.pers["assists"];
        else
            var_2 = 0;

        _func_01D0( "players", self._id_39A2, "assists", var_2 );

        if ( isdefined( self.pers["deaths"] ) )
        {
            var_3 = self.pers["deaths"];
            _func_01D0( "players", self._id_39A2, "deaths", var_3 );
        }

        if ( isdefined( self.pers["team"] ) )
        {
            var_4 = self.pers["team"];
            _func_01D0( "players", self._id_39A2, "team", var_4 );

            if ( isdefined( game[self.pers["team"]] ) )
            {
                var_5 = game[self.pers["team"]];
                _func_01D0( "players", self._id_39A2, "faction", var_5 );
            }
        }

        if ( isdefined( self.pers["extrascore0"] ) )
        {
            var_6 = self.pers["extrascore0"];
            _func_01D0( "players", self._id_39A2, "extrascore0", var_6 );
        }

        if ( isdefined( self.pers["extrascore1"] ) )
        {
            var_7 = self.pers["extrascore1"];
            _func_01D0( "players", self._id_39A2, "extrascore1", var_7 );
        }

        if ( isdefined( self._id_F242["total"] ) )
        {
            var_8 = self._id_F242["total"];
            _func_01D0( "players", self._id_39A2, "timeplayed", var_8 );
        }

        if ( isdefined( self.pers["rank"] ) && isdefined( self.pers["rankxp"] ) )
        {
            var_9 = scripts\mp\_rank::getrank();
            _func_01D0( "players", self._id_39A2, "rank", var_9 );
        }

        if ( isdefined( self.pers["prestige"] ) )
        {
            var_10 = scripts\mp\_rank::getprestigelevel();
            _func_01D0( "players", self._id_39A2, "prestige", var_10 );
        }

        if ( scripts\mp\utility\_game::getgametype() == "br" )
        {
            var_11 = scripts\mp\gametypes\br.gsc::_id_2EE1( self );

            for ( var_12 = 0; var_12 < var_11.size; var_12++ )
            {
                var_13 = "extrascore" + var_12;
                _func_01D0( "players", self._id_39A2, var_13, var_11[var_12] );
            }

            if ( scripts\mp\utility\_game::_id_6D9E() == "dmz" )
            {
                var_14 = scripts\mp\_gamescore::_id_6DD9();
                var_15 = var_14[self.team];
                _func_01D0( "players", self._id_39A2, "placement", var_15 );
                var_16 = scripts\mp\gametypes\br_gametype_dmz.gsc::_id_ADC9();
                _func_01D0( "players", self._id_39A2, "extrascore4", var_16 );
                var_17 = 0;

                if ( isdefined( self._id_9868 ) )
                    var_17 = self._id_9868;

                _func_01D0( "players", self._id_39A2, "extrascore5", var_17 );
            }
            else if ( isdefined( self._id_EF8C ) )
                _func_01D0( "players", self._id_39A2, "placement", self._id_EF8C );
        }

        if ( isdefined( self.pers["summary"]["xp"] ) )
        {
            var_18 = self.pers["summary"]["xp"];
            _func_01D0( "players", self._id_39A2, "totalXp", var_18 );
        }

        if ( isdefined( self.pers["summary"]["match"] ) )
        {
            var_19 = self.pers["summary"]["match"];
            _func_01D0( "players", self._id_39A2, "matchXp", var_19 );
        }

        if ( isdefined( self.pers["summary"]["medal"] ) )
        {
            var_20 = self.pers["summary"]["medal"];
            _func_01D0( "players", self._id_39A2, "medalXp", var_20 );
        }

        if ( isdefined( self.pers["summary"]["bonusXP"] ) )
        {
            var_21 = self.pers["summary"]["bonusXP"];
            _func_01D0( "players", self._id_39A2, "bonusXp", var_21 );
        }

        if ( isdefined( self.pers["summary"]["misc"] ) )
        {
            var_22 = self.pers["summary"]["misc"];
            _func_01D0( "players", self._id_39A2, "miscXp", var_22 );
        }

        if ( isdefined( self.pers["summary"]["accolade"] ) )
        {
            var_23 = self.pers["summary"]["accolade"];
            _func_01D0( "players", self._id_39A2, "accoladeXp", var_23 );
        }

        var_0++;
        _func_01D0( "scoreboardPlayerCount", var_0 );
    }
    else
    {

    }
}

_id_2D0A( var_0 )
{
    if ( getdvarint( "#x36325d0d09e7e5310" ) == 0 )
        return;

    if ( var_0 == "multiteam" )
    {
        var_1 = 0;

        foreach ( var_3 in level.teamnamelist )
        {
            foreach ( var_5 in level._id_B16C[var_3] )
            {
                _func_01D0( "scoreboards", var_1, var_5._id_39A2 );
                var_1++;
            }
        }
    }
    else if ( var_0 == "neutral" )
    {
        var_1 = 0;

        foreach ( var_5 in level._id_B16C["all"] )
        {
            _func_01D0( "scoreboards", var_1, var_5._id_39A2 );
            var_1++;
        }
    }
    else
    {
        var_10 = scripts\mp\utility\_game::_id_6BE2( var_0 )[0];
        var_1 = 0;

        foreach ( var_5 in level._id_B16C[var_0] )
        {
            _func_01D0( "scoreboards", var_1, var_5._id_39A2 );
            var_1++;
        }

        foreach ( var_5 in level._id_B16C[var_10] )
        {
            _func_01D0( "scoreboards", var_1, var_5._id_39A2 );
            var_1++;
        }
    }
}
