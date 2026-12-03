interaction_code = function() {
    var doodles = [
        "* Small orbs with lines in them. It reminds you of Catti.",
        "* Stick figures in various poses. Drawn over the text.",
        "* Messy Christmas tree. You can't tell whether it's decorated or not.",
        "* Back of your head. It's... okay.",
        "* Dog.",
        "* Detailed flowers. Wow.",
        "* Stars with syllables you don't recognize.",
        "* Susie leaning against the wall. Badass.",
        "* Severed hand. It took a couple of tries...",
        "* Bells, candles and choir dresses.",
        "* Accurate Angel. Why.",
        "* Snowflakes. Some simple, some detailed.",
        "* Smudged Ice-E. It looks disturbing, as if someone tried to erase it.",
        "* You. ...And Susie."
    ];
    var i = irandom(array_length(doodles) - 1);
    dialogue_start(["* Noelle's homework desk. The notebook on it is filled with doodles of...{p}", + doodles[i]]);
}