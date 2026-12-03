
interaction_code = function() {
    if (memory_get("cutscenes", id)) {
        cutscene_create();
        cutscene_player_canmove(false);
        cutscene_dialogue("* Enough piano for today.");
        cutscene_player_canmove(true);
        cutscene_play();
        return;
    }

    cutscene_create();
    cutscene_player_canmove(false);

    cutscene_dialogue(
        "* A piano... It has been some time since you played. Play the piano?{p}{c}{choice(Yes, No)}",
        "{e}",
        true
    );

    // Check the choice.
    cutscene_func(function() {
        if (global.temp_choice != 0) {
            // No: restore movement and cancel all remaining events.
            get_leader().moveable = true;
            cutscene_get_current().queue = [];
            return;
        }

        global.piano_interrupted = false;
        global.piano_songs = [
                snd_kris_piano_lanser_waltz,
                snd_kris_piano_last_prophecy,
                snd_kris_piano_lower,
                snd_kris_piano_prophecy,
                snd_kris_piano_quiz,
                snd_kris_piano_rouxls,
                snd_kris_piano_sevenfour,
                snd_kris_piano_shop,
                snd_kris_piano_waitingroom
        ];

        global.piano_song_index = 0;

        // Stop the existing background music.
        music_fade(1, 0 ,10);

        // Fade to black BEFORE the performance.
        fader_fade(0, 1, 10);
    });
	
    // Wait for the initial fade to finish.
    cutscene_wait_until(function() {
        return global.temp_choice != 0
            || !instance_exists(o_fader)
            || o_fader.image_alpha >= 1;
    });
	cutscene_sleep(10)
    // Start the first song. Stay black during the performance.
    cutscene_func(function() {
        if (global.temp_choice == 0) {
            global.piano_song_handle = audio_play(
                global.piano_songs[0],
                false, 1, 1, false, AUDIO.MUSIC
            );
        }
    });

    // Wait for all songs or Z.
    cutscene_wait_until(function() {
        if (global.temp_choice != 0) return true;

        if (InputPressed(INPUT_VERB.SELECT)) {
            global.piano_interrupted = true;
            audio_stop_sound(global.piano_song_handle);

            return true;
        }

        if (!audio_is_playing(global.piano_song_handle)) {
            global.piano_song_index++;

            if (global.piano_song_index >= array_length(global.piano_songs)) {
                return true;
            }

            global.piano_song_handle = audio_play(
                global.piano_songs[global.piano_song_index],
                false, 1, 1, false, AUDIO.MUSIC
            );
        }

        return false;
    });
	
    // Interrupted: play the interruption sound and fade back in.
    cutscene_func(function() {
        if (global.piano_interrupted) {
            audio_play(snd_pianonoise);
			memory_set("cutscenes", id, true);
            fader_fade(1, 0, 10);
        }
    });

    // Wait for the interruption fade only.
    cutscene_wait_until(function() {
        return !global.piano_interrupted
            || !instance_exists(o_fader)
            || o_fader.image_alpha <= 0;
    });
	cutscene_sleep(20)
    // Restore control if interrupted.
    cutscene_func(function() {
        if (global.piano_interrupted) {
			music_fade(1, 1, 10);
            get_leader().moveable = true;
        }
    });

    // Successful performance: pause, set memory and return to Holiday Manor.
    cutscene_wait_until(function() {
        return global.piano_interrupted
            || !audio_is_playing(global.piano_song_handle);
    });

    cutscene_sleep(20);

    cutscene_func(function() {
        if (!global.piano_interrupted) {
            memory_set("holiday_manor", "done", true);
            memory_flick("cutscenes", id);
            room_goto(room_game_holiday_manor);
        }
    });

    cutscene_play();
}
