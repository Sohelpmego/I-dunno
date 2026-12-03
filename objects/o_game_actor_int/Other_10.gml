/// @desc interact

var _old_image = image_index;

event_inherited();
if (image_index != _old_image)
{
	audio_play_sound(snd_noise, 2, false);
}