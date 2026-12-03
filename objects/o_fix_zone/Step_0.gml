fixed = false;
if (required_object != noone){
	with (required_object){
		if (point_in_rectangle(
		x, y, 
		other.bbox_left,
		other.bbox_top,
		other.bbox_right,
		other.bbox_bottom
		)){
			other.fixed = true;
		}
	}
}