interaction_code = function() {
    if memory_get("cutscenes", id) {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* You never was outside of Hometown. Does anything outsde of it really exists?")
        cutscene_player_canmove(true)
        cutscene_play()
    } else {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* Unfamilliar landscape.")
        memory_flick("cutscenes", id);
        cutscene_player_canmove(true)
        cutscene_play()
    }
}