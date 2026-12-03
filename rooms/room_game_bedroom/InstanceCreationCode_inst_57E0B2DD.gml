interaction_code = function() {
    if memory_get("cutscenes", id) {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* The wet plant with sharp outside and soft inside.")
        cutscene_player_canmove(true)
        cutscene_play()
    } else {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* The Christmas cactus. It's been recently watered.")
        memory_flick("cutscenes", id);
        cutscene_player_canmove(true)
        cutscene_play()
    }
}