event_inherited()

required_image = 0;
fixed = (image_angle == required_image);
interaction_code = function() {
	if (global.carried_object != noone && instance_exists(global.carried_object)){
	exit;
}
    cutscene_create()
	cutscene_player_canmove(false)
	cutscene_sleep(10)
	screen_shake(5)
	cutscene_audio_play(snd_impact)
	if image_angle = 0 {
	cutscene_func(function(){
		image_angle = 90; 
	})
	}
	if image_angle = 90 {
	cutscene_func(function(){
		image_angle = 0; 
	})
	}
	cutscene_player_canmove(true)
	cutscene_play()
};