
_id_0ACF()
{
    level._id_0ACD = [];
    _id_0ACE();
    _id_0ADB();
    level._id_0ACD = undefined;
    anim._id_26E0 = [];
}

_id_0ADB()
{
    anim._id_0AD0 = [];
    var_0 = _func_00E0();
    var_1 = [];
    var_2 = var_0;

    for ( var_4 = _func_00B7( var_2 ); _func_0012( var_4 ); var_4 = _func_00B8( var_2, var_4 ) )
    {
        var_3 = var_2[var_4];

        if ( _func_0012( var_3._id_0061 ) && _func_006C( var_3._id_0061, "trigger_multiple_bcs" ) )
            var_1[var_1.size] = var_3;
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
    var_5 = var_1;

    for ( var_7 = _func_00B7( var_5 ); _func_0012( var_7 ); var_7 = _func_00B8( var_5, var_7 ) )
    {
        var_3 = var_5[var_7];

        if ( !_func_0012( level._id_0ACD[var_3._id_0061] ) )
            continue;

        var_6 = _id_2D13( level._id_0ACD[var_3._id_0061] );

        if ( var_6.size > 1 )
            var_6 = _id_0362::_id_08F3( var_6 );

        var_3._id_26DF = var_6;
    }

    __asm_var_clear( 1 )
    __asm_var_clear( 0 )
    anim._id_0AD0 = var_1;
}

_id_2D13( var_0 )
{
    var_1 = _func_0070( var_0, " " );
    return var_1;
}

_id_061D( var_0, var_1 )
{
    if ( _func_0012( level._id_0ACD[var_0] ) )
    {
        var_2 = level._id_0ACD[var_0];
        var_3 = _id_2D13( var_2 );
        var_4 = _id_2D13( var_1 );
        var_5 = var_4;

        for ( var_10 = _func_00B7( var_5 ); _func_0012( var_10 ); var_10 = _func_00B8( var_5, var_10 ) )
        {
            var_6 = var_5[var_10];
            var_7 = var_3;

            for ( var_9 = _func_00B7( var_7 ); _func_0012( var_9 ); var_9 = _func_00B8( var_7, var_9 ) )
            {
                var_8 = var_7[var_9];

                if ( var_6 == var_8 )
                    return;
            }

            __asm_var_clear( 3 )
            __asm_var_clear( 1 )
        }

        __asm_var_clear( 5 )
        __asm_var_clear( 0 )
        var_2 += ( " " + var_1 );
        level._id_0ACD[var_0] = var_2;
        return;
    }

    level._id_0ACD[var_0] = var_1;
}

_id_0ACE()
{
    _id_1AEB();
    _id_2FE9();
    _id_2BD7();
}

_id_1AEB()
{
    _id_061D( "trigger_multiple_bcs_generic_doorway_generic", "doorway_generic" );
    _id_061D( "trigger_multiple_bcs_generic_window_generic", "window_generic" );
    _id_061D( "trigger_multiple_bcs_generic_1stfloor_generic", "1stfloor_generic" );
    _id_061D( "trigger_multiple_bcs_generic_1stfloor_doorway", "1stfloor_doorway" );
    _id_061D( "trigger_multiple_bcs_generic_1stfloor_window", "1stfloor_window" );
    _id_061D( "trigger_multiple_bcs_generic_2ndfloor_generic", "2ndfloor_generic" );
    _id_061D( "trigger_multiple_bcs_generic_2ndfloor_window", "2ndfloor_window" );
    _id_061D( "trigger_multiple_bcs_generic_rooftop", "rooftop" );
    _id_061D( "trigger_multiple_bcs_generic_2ndfloor_balcony", "2ndfloor_balcony" );
}

_id_2881()
{
    _id_061D( "trigger_multiple_bcs_mp_merida_radiotower", "radiotower" );
    _id_061D( "trigger_multiple_bcs_mp_merida_embassy_generic", "embassy_generic" );
    _id_061D( "trigger_multiple_bcs_mp_merida_aaguns", "aaguns" );
    _id_061D( "trigger_multiple_bcs_mp_merida_tunnel", "tunnel" );
    _id_061D( "trigger_multiple_bcs_mp_merida_cannons_generic", "cannons_generic" );
    _id_061D( "trigger_multiple_bcs_mp_merida_pool", "pool" );
    _id_061D( "trigger_multiple_bcs_mp_merida_embassy_north", "embassy_north" );
    _id_061D( "trigger_multiple_bcs_mp_merida_embassy_south", "embassy_south" );
    _id_061D( "trigger_multiple_bcs_mp_merida_embassy_east", "embassy_east" );
    _id_061D( "trigger_multiple_bcs_mp_merida_embassy_west", "embassy_west" );
    _id_061D( "trigger_multiple_bcs_mp_merida_cannons_embassy", "cannons_embassy" );
    _id_061D( "trigger_multiple_bcs_mp_merida_cannons_radiotower", "cannons_radiotower" );
}

_id_2FE9()
{
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_ridge", "ridge" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_constructionyard", "constructionyard" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_guardtower_generic", "guardtower_generic" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_guardtower_2ndfloor", "guardtower_2ndfloor" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_pipes_blue", "pipes_blue" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_securitystation", "securitystation" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_trailer_red", "trailer_red" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_trailer_blue", "trailer_blue" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_road", "road" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_river", "river" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_loggingcamp", "loggingcamp" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_catwalk", "catwalk" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_logstack", "logstack" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_tirestack", "tirestack" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_loggingtruck", "loggingtruck" );
    _id_061D( "trigger_multiple_bcs_mp_prisonbreak_bridge", "bridge" );
}

_id_2BD7()
{
    _id_061D( "trigger_multiple_bcs_ns_acrosschasm", "acrosschasm" );
    _id_061D( "trigger_multiple_bcs_ns_amcrt_stck", "amcrt_stck" );
    _id_061D( "trigger_multiple_bcs_ns_barr_conc", "barr_conc" );
    _id_061D( "trigger_multiple_bcs_ns_brls", "brls" );
    _id_061D( "trigger_multiple_bcs_ns_catwlk", "catwlk" );
    _id_061D( "trigger_multiple_bcs_ns_cell_l", "cell_l" );
    _id_061D( "trigger_multiple_bcs_ns_cell_r", "cell_r" );
    _id_061D( "trigger_multiple_bcs_ns_celldr_endhl", "celldr_endhl" );
    _id_061D( "trigger_multiple_bcs_ns_corrgatedmtl", "corrgatedmtl" );
    _id_061D( "trigger_multiple_bcs_ns_cot", "cot" );
    _id_061D( "trigger_multiple_bcs_ns_crt_stck", "crt_stck" );
    _id_061D( "trigger_multiple_bcs_ns_crtstk_nrldge", "crtstk_nrldge" );
    _id_061D( "trigger_multiple_bcs_ns_cv_cent", "cv_cent" );
    _id_061D( "trigger_multiple_bcs_ns_cv_cent_concsup", "cv_cent_concsup" );
    _id_061D( "trigger_multiple_bcs_ns_cv_cent_tv", "cv_cent_tv" );
    _id_061D( "trigger_multiple_bcs_ns_cv_small_l", "cv_small_l" );
    _id_061D( "trigger_multiple_bcs_ns_cv_wall_inside", "cv_wall_inside" );
    _id_061D( "trigger_multiple_bcs_ns_cv_wall_outside", "cv_wall_outside" );
    _id_061D( "trigger_multiple_bcs_ns_dpstr", "dpstr" );
    _id_061D( "trigger_multiple_bcs_ns_drvwy", "drvwy" );
    _id_061D( "trigger_multiple_bcs_ns_dsk_lg", "dsk_lg" );
    _id_061D( "trigger_multiple_bcs_ns_dsk_stck", "dsk_stck" );
    _id_061D( "trigger_multiple_bcs_ns_fuelcont", "fuelcont" );
    _id_061D( "trigger_multiple_bcs_ns_fuelconts", "fuelconts" );
    _id_061D( "trigger_multiple_bcs_ns_gbgcns", "gbgcns" );
    _id_061D( "trigger_multiple_bcs_ns_hdghog", "hdghog" );
    _id_061D( "trigger_multiple_bcs_ns_hesco_nrledge", "hesco_nrledge" );
    _id_061D( "trigger_multiple_bcs_ns_hescobarr", "hescobarr" );
    _id_061D( "trigger_multiple_bcs_ns_icemach", "icemach" );
    _id_061D( "trigger_multiple_bcs_ns_intsec_3w", "intsec_3w" );
    _id_061D( "trigger_multiple_bcs_ns_lckr_cntr", "lckr_cntr" );
    _id_061D( "trigger_multiple_bcs_ns_lckr_l", "lckr_l" );
    _id_061D( "trigger_multiple_bcs_ns_lckr_ne", "lckr_ne" );
    _id_061D( "trigger_multiple_bcs_ns_lckr_r", "lckr_r" );
    _id_061D( "trigger_multiple_bcs_ns_lckr_sw", "lckr_sw" );
    _id_061D( "trigger_multiple_bcs_ns_lowwall_bwire", "lowwall_bwire" );
    _id_061D( "trigger_multiple_bcs_ns_newsbox", "newsbox" );
    _id_061D( "trigger_multiple_bcs_ns_phnbth", "phnbth" );
    _id_061D( "trigger_multiple_bcs_ns_pipes_behind", "pipes_behind" );
    _id_061D( "trigger_multiple_bcs_ns_pipes_nside", "pipes_nside" );
    _id_061D( "trigger_multiple_bcs_ns_rappel_left", "rappel_left" );
    _id_061D( "trigger_multiple_bcs_ns_samlnchr", "samlnchr" );
    _id_061D( "trigger_multiple_bcs_ns_sentrygun", "sentrygun" );
    _id_061D( "trigger_multiple_bcs_ns_shwr_cntr", "shwr_cntr" );
    _id_061D( "trigger_multiple_bcs_ns_shwr_ne", "shwr_ne" );
    _id_061D( "trigger_multiple_bcs_ns_shwr_sw", "shwr_sw" );
    _id_061D( "trigger_multiple_bcs_ns_sndbgs", "sndbgs" );
    _id_061D( "trigger_multiple_bcs_ns_stairs_down", "stairs_down" );
    _id_061D( "trigger_multiple_bcs_ns_stairs_up", "stairs_up" );
    _id_061D( "trigger_multiple_bcs_ns_stairs_ylw", "stairs_ylw" );
    _id_061D( "trigger_multiple_bcs_ns_tun_leadoutside", "tun_leadoutside" );
    _id_061D( "trigger_multiple_bcs_ns_vendmach", "vendmach" );
    _id_061D( "trigger_multiple_bcs_ns_wirespl_lg", "wirespl_lg" );
    _id_061D( "trigger_multiple_bcs_ns_wlkwy_abv_archs", "wlkwy_abv_archs" );
    _id_061D( "trigger_multiple_bcs_df_monument_courtyard", "monument_courtyard" );
    _id_061D( "trigger_multiple_bcs_df_monument_top", "monument_top" );
    _id_061D( "trigger_multiple_bcs_df_car_parked", "car_parked" );
    _id_061D( "trigger_multiple_bcs_df_embassy", "embassy" );
    _id_061D( "trigger_multiple_bcs_df_embassy_1st", "embassy_1st" );
    _id_061D( "trigger_multiple_bcs_df_embassy_3rd", "embassy_3rd" );
    _id_061D( "trigger_multiple_bcs_df_vehicle_snowcat", "vehicle_snowcat" );
    _id_061D( "trigger_multiple_bcs_df_vehicle_dumptruck", "vehicle_dumptruck" );
    _id_061D( "trigger_multiple_bcs_df_building_red", "building_red" );
    _id_061D( "trigger_multiple_bcs_df_vehicle_snowmobile", "vehicle_snowmobile" );
    _id_061D( "trigger_multiple_bcs_df_scaffolding_generic", "scaffolding_generic" );
    _id_061D( "trigger_multiple_bcs_df_container_red", "container_red" );
    _id_061D( "trigger_multiple_bcs_df_tires_large", "tires_large" );
    _id_061D( "trigger_multiple_bcs_df_memorial_building", "memorial_building" );
    _id_061D( "trigger_multiple_bcs_df_stand_hotdog", "stand_hotdog" );
    _id_061D( "trigger_multiple_bcs_df_stand_trading", "stand_trading" );
    _id_061D( "trigger_multiple_bcs_df_subway_entrance", "subway_entrance" );
    _id_061D( "trigger_multiple_bcs_df_rubble_generic", "rubble_generic" );
    _id_061D( "trigger_multiple_bcs_df_cases_right", "cases_right" );
    _id_061D( "trigger_multiple_bcs_df_cases_left", "cases_left" );
    _id_061D( "trigger_multiple_bcs_df_cases_generic", "cases_generic" );
    _id_061D( "trigger_multiple_bcs_df_barrier_orange", "barrier_orange" );
    _id_061D( "trigger_multiple_bcs_df_barrier_hesco", "barrier_hesco" );
    _id_061D( "trigger_multiple_bcs_df_stryker_destroyed", "stryker_destroyed" );
    _id_061D( "trigger_multiple_bcs_df_fan_exhaust", "fan_exhaust" );
    _id_061D( "trigger_multiple_bcs_df_tower_jamming", "tower_jamming" );
    _id_061D( "trigger_multiple_bcs_df_ac_generic", "ac_generic" );
    _id_061D( "trigger_multiple_bcs_df_table_computer", "table_computer" );
    _id_061D( "trigger_multiple_bcs_df_bulkhead_generic", "bulkhead_generic" );
    _id_061D( "trigger_multiple_bcs_df_bunk_generic", "bunk_generic" );
    _id_061D( "trigger_multiple_bcs_df_console_generic", "console_generic" );
    _id_061D( "trigger_multiple_bcs_df_deck_generic", "deck_generic" );
}

_id_2BD8()
{
    _id_061D( "trigger_multiple_bcs_mp_dome_bunker", "bunker" );
    _id_061D( "trigger_multiple_bcs_mp_dome_bunker_back", "bunker_back" );
    _id_061D( "trigger_multiple_bcs_mp_dome_office", "office" );
    _id_061D( "trigger_multiple_bcs_mp_dome_dome", "dome" );
    _id_061D( "trigger_multiple_bcs_mp_dome_catwalk", "catwalk" );
    _id_061D( "trigger_multiple_bcs_mp_dome_loadingbay", "loadingbay" );
    _id_061D( "trigger_multiple_bcs_mp_dome_hallway", "hallway" );
    _id_061D( "trigger_multiple_bcs_mp_dome_hallway_loadingbay", "hallway_loadingbay" );
    _id_061D( "trigger_multiple_bcs_mp_dome_hallway_office", "hallway_office" );
    _id_061D( "trigger_multiple_bcs_mp_dome_wall_broken", "wall_broken" );
    _id_061D( "trigger_multiple_bcs_mp_dome_tank", "tank" );
    _id_061D( "trigger_multiple_bcs_mp_dome_radar", "radar" );
    _id_061D( "trigger_multiple_bcs_mp_dome_humvee", "humvee" );
}
