
if (memory_get("cutscenes", id)) {
    instance_destroy();
    exit;
}

if (!memory_get("holiday_manor", "done")) {
    instance_destroy();
    exit;
}


trigger_code = function()
{
    var repair_controller = instance_find(o_controller_fix, 0);
    var repair_score = 0;

    if (repair_controller != noone) {
        repair_score = repair_controller.fixed_points;
    }
	
	var instn2 = actor_create(party_get_obj("noelle"), 800, 530) 
	instn2.s_override = true
	instn2.sprite_index = spr_noelle_left_light
	instn2.image_speed = 0
	
    // Save the result.
    memory_flick("holiday_manor", "good", repair_score >= 21);
    memory_flick("holiday_manor", "mediocre",
        repair_score >= 11 && repair_score < 20);
    memory_flick("holiday_manor", "bad", repair_score < 10);


    cutscene_create();
    cutscene_player_canmove(false);
	cutscene_set_variable(o_camera, "target", noone)
	cutscene_actor_move(actor_find(o_actor_kris, 777, 530), new actor_movement(
	        610,
	        530,
	        1,,999, DIR.RIGHT, true
	    ), false)
    cutscene_sleep(20);
    cutscene_audio_play(snd_dooropen);
    cutscene_sleep(20);
    cutscene_audio_play(snd_doorclose);
	cutscene_actor_move(actor_find(o_actor_kris, 610, 530), new actor_movement(
	        680,
	        530,
	        60,,1, DIR.RIGHT, true
	    ), false)
	cutscene_actor_move(actor_find(o_actor_noelle, 800, 530), new actor_movement(
	        730,
	        530,
	        30,,1.5, DIR.LEFT, true
	    ), false)	
    cutscene_func(fader_fade, [1, 0, 30]);
    cutscene_sleep(30);

    // Mark this trigger as completed.
    memory_flick("cutscenes", id);

    // =====================================
    // GOOD ENDING: 20 OR MORE POINTS
    // =====================================

    if (repair_score >= 21) {

        cutscene_dialogue([
            "{char(noelle, 4)}* Kris...! I am home!",
            "{char(noelle, 26)}(* For some reason that sounds so silly and...)",
            "{char(noelle, 39)}(* So right.)"
        ]);

    }

    // =====================================
    // MEDIOCRE ENDING: 10-20 POINTS
    // =====================================

    else if (repair_score >= 11) {

        cutscene_dialogue([
            "{char(noelle, 4)}* Kris...! I am home!",
            "{char(noelle, 26)}(* For some reason that sounds so silly and...)",
            "{char(noelle, 39)}(* So right.)"
        ]);

    }

    // =====================================
    // BAD ENDING: 0-10 POINTS
    // =====================================

    else {

        cutscene_dialogue([
            "{char(noelle, 4)}* Kris...! I am home!",
            "{char(noelle, 26)}(* For some reason that sounds so silly and...)",
            "{char(noelle, 39)}(* So right.)"
        ]);

    }

    cutscene_player_canmove(true);
    cutscene_play();
};
