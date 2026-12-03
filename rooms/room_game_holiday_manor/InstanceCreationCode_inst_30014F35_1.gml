if memory_get("cutscenes", id) {
    instance_destroy()
    exit
}

global.party_names = ["kris"]

var instn = actor_create(party_get_obj("noelle"), 666, 530)
instn.s_override = true
instn.sprite_index = spr_noelle_left_light
instn.image_speed = 0
fader_fade(1, 1, 10);
trigger_code = function() {
	cutscene_create()
	cutscene_player_canmove(false)
	cutscene_set_variable(o_camera, "target", noone)
	cutscene_sleep(20);	
	cutscene_audio_play(snd_dooropen);
	cutscene_sleep(20);
	cutscene_audio_play(snd_doorclose);
	cutscene_func(fader_fade, [1, 0, 30]);
	cutscene_actor_move(actor_find(o_actor_kris, 777, 530), new actor_movement(
	        760,
	        530,
	        20,,, DIR.LEFT, true
	    ), false)
	cutscene_sleep(20);
	cutscene_actor_move(actor_find(o_actor_noelle), new actor_movement(
	        668,
	        530,
	        5,,, DIR.RIGHT, true
	    ), false)
	cutscene_sleep(10);
	cutscene_audio_play(snd_exclamation);
	cutscene_instance_create(o_exclamation, 668, 489, -9999);
	cutscene_sleep(10);
	cutscene_dialogue(["{char(noelle, 4)}* Kris! ",
	"{char(noelle, 2)}* You won't believe what just happened!{br}There was a dog and-", 
	"{char(noelle, 20)}* it trashed the whole place! Right when I was about to leave!",
	"{char(noelle, 18)}* And if I don't go now- I'll let down the whole Cross Country Team!",
	"{char(noelle, 17)}* Kris, you are my ONLY hope. If my mom comes home early...",
	"{char(noelle, 34)}* And if she sees this mess... I will be the dead girl walking!!"],,false);
	cutscene_wait_dialogue_boxes(1)
	cutscene_actor_move(actor_find(o_actor_noelle), new actor_movement(
	        730,
	        530,
	        5,,10, DIR.RIGHT, true
	    ), false)
	cutscene_animate(5, 0, 10, "linear", actor_find(o_actor_noelle), "shake")	
	cutscene_wait_dialogue_boxes(1)
	cutscene_animate(5, 0, 10, "linear", actor_find(o_actor_noelle), "shake")	
	cutscene_wait_dialogue_boxes(1)
	cutscene_animate(5, 0, 10, "linear", actor_find(o_actor_noelle), "shake")
	cutscene_wait_dialogue_boxes(1)
	cutscene_animate(5, 0, 10, "linear", actor_find(o_actor_noelle), "shake")
	cutscene_wait_dialogue_boxes(1)
	cutscene_animate(5, 0, 10, "linear", actor_find(o_actor_noelle), "shake")
	cutscene_wait_dialogue_finish()
	cutscene_choicer([
            new text_typer_choice("I'll help."),
            new text_typer_choice("I don't\nbelive you.")
        ], true);
	
	cutscene_func(function(){
	if global.temp_choice == 1 {
		cutscene_create()
		cutscene_player_canmove(false)
    	cutscene_dialogue(["{char(noelle, 15)}* H-Huh?? I-I don't-- What do you mean??? I don't have time for this!!", 
		"{char(noelle, 14)}* Just!! Put things in its place while I am gone! Please??",
		"{char(noelle, 25)}* I promise I will make it worth your while! I am gone! BYE KRIS."],, false)
		cutscene_actor_override(actor_find(o_actor_noelle), true);
		cutscene_set_variable(o_actor_noelle, "image_speed", 3)
		cutscene_play()
	}
		
	if global.temp_choice == 0 {
		cutscene_create()
		cutscene_player_canmove(false)
		cutscene_dialogue(["{char(noelle, 26)}* Oh thank you Kris! I will make it worth your while, I  promise!!",
		"{char(noelle, 27)}* Just move stuff to its rightful places! And I won't be long!" ,
		"{char(noelle, 28)}* I'll run as fast as I can to help you clean up okay? Bye, Kris!",
		],, false)
		cutscene_actor_override(actor_find(o_actor_noelle), true);
		cutscene_set_variable(o_actor_noelle, "image_speed", 2)
		cutscene_play()
	}
		cutscene_create()
		cutscene_player_canmove(false)
		cutscene_wait_dialogue_boxes(2)
		cutscene_wait_dialogue_finish()
		cutscene_actor_override(actor_find(o_actor_kris), true);
		cutscene_actor_move(actor_find(o_actor_kris), new actor_movement(
		760,
		520,
		5,,20, DIR.DOWN, true
		), false)
		cutscene_actor_move(actor_find(o_actor_noelle), new actor_movement(
		800,
		530,
		10,,10, DIR.RIGHT, true
		), true)
		cutscene_func(function(){
			instance_destroy(actor_find(o_actor_noelle))
		})
		cutscene_audio_play(snd_dooropen);
		cutscene_sleep(5);
		cutscene_audio_play(snd_doorclose);
		cutscene_sleep(10);
		cutscene_actor_move(actor_find(o_actor_kris), new actor_movement(
		760,
		520,
		1,,1, DIR.LEFT, true
		), false)
		cutscene_sleep(10);
		cutscene_camera_pan(240, 530, 100, true)
		cutscene_camera_pan(760, 520, 100, true)
		cutscene_set_variable(o_camera, "target", o_actor_kris)
		cutscene_actor_move(actor_find(o_actor_kris), new actor_movement(
		760,
		520,
		1,,1, DIR.DOWN, true
		), false)
		
		cutscene_func(music_play, [snd_gingerbreadhouse, 1, true, 1, 0.9])
		cutscene_player_canmove(true)
		cutscene_play()
	}
)
	
	memory_flick("cutscenes", id);
	cutscene_player_canmove(true);
	cutscene_play();
}
