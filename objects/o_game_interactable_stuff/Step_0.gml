if (carried && instance_exists(o_actor_kris)) {
    x = o_actor_kris.x + carry_xoffset;
    y = o_actor_kris.y + carry_yoffset;
    image_angle = 0;
	depth = o_actor_kris.depth - 10;
} else{
	depth = -2000 - y;
}
