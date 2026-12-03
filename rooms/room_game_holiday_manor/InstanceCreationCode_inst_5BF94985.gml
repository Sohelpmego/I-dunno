if memory_get("cutscenes", id) {
    instance_destroy()
    exit
}
interaction_code = function() {
	cutscene_create()
	cutscene_player_canmove(false)
	cutscene_dialogue([
	"* This is a photo album. You flip through the pages...",
	"* Most of the photos are missing, but there are a few that you don't recognize.",
	"* Those are the photos of the Holiday home. They look new.",
	"* They might help you clean the place and restore its former glory.",
	"* Got the Holiday Manor Photo album."
	],,true)
	cutscene_func(function(){
		item_add(new item_lw_holiday_photo(), ITEM_TYPE.LIGHT);
		instance_destroy()
	})
	memory_flick("cutscenes", id);
	cutscene_player_canmove(true)
	cutscene_play()
}


