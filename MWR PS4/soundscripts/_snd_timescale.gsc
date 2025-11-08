// H1 GSC SOURCE
// Dumped by https://github.com/xensik/gsc-tool

snd_timescale_init()
{
    snd_load_timescale_presets();
    snd_set_current_timescale_preset_name( "" );
}

snd_set_current_timescale_preset_name( var_0 )
{
    level._snd.timescale.current_preset_name = var_0;
}

snd_get_current_timescale_preset_name()
{
    return level._snd.timescale.current_preset_name;
}

snd_load_timescale_presets()
{
    level._snd.timescale = spawnstruct();
    var_0 = [];
    var_0[var_0.size] = "soundtables/sp_defaults.csv";
    var_0[var_0.size] = "soundtables/" + level.script + ".csv";
    level._snd.timescale.presets = soundscripts\_snd::snd_parse_soundtables( "Timescale", var_0, 3, "timescale_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );
}

snd_set_timescale( var_0 )
{
    var_1 = snd_get_timescale_preset( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    if ( snd_get_current_timescale_preset_name() != var_0 )
        thread snd_set_timescale_threaded( var_1 );
}

snd_get_timescale_preset( var_0 )
{
    if ( isdefined( level._snd.timescale.presets ) && isdefined( level._snd.timescale.presets[var_0] ) )
        return level._snd.timescale.presets[var_0];

    return undefined;
}

snd_set_timescale_threaded( var_0 )
{
    var_1 = soundscripts\_snd::snd_get_throttler();
    var_2 = var_0.settings;

    for ( var_9 = getnextarraykey( var_2 ); isdefined( var_9 ); var_9 = getfirstarraykey( var_2, var_9 ) )
    {
        var_3 = var_2[var_9];
        var_4 = var_3["dsp_bus_name"];

        if ( var_4 == "all" )
        {
            var_5 = soundscripts\_snd_filters::snd_get_dsp_buses();
            var_6 = var_5;

            for ( var_8 = getnextarraykey( var_6 ); isdefined( var_8 ); var_8 = getfirstarraykey( var_6, var_8 ) )
            {
                var_7 = var_6[var_8];
                soundsettimescalefactor( var_7, var_3["scalefactor"] );
                var_1 soundscripts\_snd::snd_throttle_wait();
            }

            __asm_var_clear( 2 )
            __asm_var_clear( 0 )
            continue;
        }

        soundsettimescalefactor( var_4, var_3["scalefactor"] );
    }

    __asm_var_clear( 3 )
    __asm_var_clear( 0 )
}

snd_set_timescale_all( var_0 )
{
    thread snd_set_timescale_all_threaded( var_0 );
}

snd_set_timescale_all_threaded( var_0 )
{
    var_1 = soundscripts\_snd::snd_get_throttler();
    var_2 = soundscripts\_snd_filters::snd_get_dsp_buses();
    var_3 = var_2;

    for ( var_5 = getnextarraykey( var_3 ); isdefined( var_5 ); var_5 = getfirstarraykey( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        soundsettimescalefactor( var_4, var_0 );
        var_1 soundscripts\_snd::snd_throttle_wait();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}

snd_set_timescale_array_to_value( var_0, var_1 )
{
    thread snd_set_timescale_array_to_value_threaded( var_0, var_1 );
}

snd_set_timescale_array_to_value_threaded( var_0, var_1 )
{
    var_2 = soundscripts\_snd::snd_get_throttler();
    var_3 = var_0;

    for ( var_5 = getnextarraykey( var_3 ); isdefined( var_5 ); var_5 = getfirstarraykey( var_3, var_5 ) )
    {
        var_4 = var_3[var_5];
        soundsettimescalefactor( var_4, var_1 );
        var_2 soundscripts\_snd::snd_throttle_wait();
    }

    __asm_var_clear( 2 )
    __asm_var_clear( 0 )
}
