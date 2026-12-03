event_inherited();

if (memory_get("cutscenes", "nightmare")) {
    instance_destroy();
    exit;
}

interaction_code = function() {

    if (memory_get("cutscenes", "nightmare0")) {

        dialogue_start([
            "* ...?{s(20)} {br} * The door doesn't open."
        ]);

        // Destroy the nightmare, NOT the door.
        with (o_game_nightmare) {
            instance_destroy();
        }

        if (!memory_get("cutscenes", "nightmare1")) {
            memory_flick("cutscenes", "nightmare1");
        }
    }
};