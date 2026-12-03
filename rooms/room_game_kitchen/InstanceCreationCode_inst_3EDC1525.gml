interaction_code = function() {
    if memory_get("cutscenes", id) {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* You wonder what microwaved Noelle would say about this.")
        cutscene_player_canmove(true)
        cutscene_play()
    } else {
        cutscene_create()
        cutscene_player_canmove(false)
        cutscene_dialogue("* You want to microwave forest rocks. It's cold outside.")
        memory_flick("cutscenes", id);
        cutscene_player_canmove(true)
        cutscene_play()
    }
}