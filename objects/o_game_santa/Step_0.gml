
if (carried && instance_exists(o_actor_kris)) {
    x = o_actor_kris.x + carry_xoffset;
    y = o_actor_kris.y + carry_yoffset;
    image_angle = 0;
    depth = o_actor_kris.depth - 10;
    image_speed = santa_speed;

    if (!audio_is_playing(santa_sound_inst)) {
        santa_sound_inst = audio_play_sound(
            snd_santa_laugh, 1, true, 1, 0, santa_sound_speed
        );
    }
}
else {
    depth = -2000 - y;
    image_speed = 0;

    if (audio_is_playing(santa_sound_inst)) {
        audio_stop_sound(santa_sound_inst);
    }
    santa_sound_inst = -1;
}