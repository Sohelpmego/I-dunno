interaction_code = function() {
    if (irandom(9) == 0) {   // 1 in 10
        dialogue_start("* It's a thermostat. The only option is... dog?")
    } else {
        dialogue_start("* It's a thermostat. The only option is cold.")
    }
}