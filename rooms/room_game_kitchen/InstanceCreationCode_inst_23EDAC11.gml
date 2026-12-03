interaction_code = function() {
    if memory_get("cutscenes", id) {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue(["* ...Come to think of it, why do they even need a fridge?", 
		"* It's not like outside is warmer than inside."])
        cutscene_player_canmove(true)
        cutscene_play()
    } else {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue(["* The fridge is packed with festive foods.",
		"* You can't imagine what it would feel like to eat this every day."])
        memory_flick("cutscenes", id);
        cutscene_player_canmove(true)
        cutscene_play()
    }
}