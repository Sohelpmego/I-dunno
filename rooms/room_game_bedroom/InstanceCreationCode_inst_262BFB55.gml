interaction_code = function() {
	cutscene_create()
	cutscene_player_canmove(false)
	
	cutscene_dialogue("* It's Noelle's computer. See the browser history?{p}{c}{choice(Yes, No)}", "{e}", true)
	
	cutscene_func(function(){
		if global.temp_choice == 0 {
		cutscene_create()
		cutscene_player_canmove(false)
    	cutscene_dialogue(["* There are a great number of searches for \"horror stories\", \"murder mysteries\"...", 
		"* \"how long until missing person is declared dead\", \"serial killer childhood signs\"...", 
		"* \"body farm research\", \"how to discreetly ask someone about their alibi\"...",
		"* \"tiddy\".",
		"* You are filled with the power of {col(y)}INVASIVE CURIOSITY{reset_col}."],, true)
		cutscene_player_canmove(true)
		cutscene_play()
		}
		if global.temp_choice == 1 {
		cutscene_create()
		cutscene_player_canmove(false)
		cutscene_func(function(){exit})
		cutscene_player_canmove(true)
		cutscene_play()
		}
	})
	cutscene_player_canmove(true)
	cutscene_play()
}