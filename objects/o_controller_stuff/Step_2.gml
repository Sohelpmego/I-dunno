// ==================================================
// CHECK WHETHER KRIS CAN USE CARRYABLE OBJECTS
// ==================================================

if (!instance_exists(o_actor_kris)) {
    exit;
}


// ==================================================
// BLOCK INPUT WHILE MENUS, PHOTOS OR DIALOGUE ARE ACTIVE
// ==================================================

if (
    instance_exists(o_ui_dialogue)
    || instance_exists(o_ui_menu)
    || instance_exists(o_ui_menu_lw)
    || instance_exists(o_photo_viewer)
) {
    exit;
}


// ==================================================
// Z BUTTON
// ==================================================

if (keyboard_check_pressed(ord("Z"))) {

    // An actual interaction already used this press.
    if (global.kris_used_select) {
        exit;
    }


    // ==================================================
    // DROP
    // ==================================================

    if (
        global.carried_object != noone
        && instance_exists(global.carried_object)
    ) {

        var _obj = global.carried_object;

        var _dir_x = 0;
        var _dir_y = 0;
        var _drop_distance = 0;

        switch (o_actor_kris.dir) {

            case DIR.UP:
                _dir_y = -1;
                _drop_distance = _obj.drop_distance_up;
                break;

            case DIR.DOWN:
                _dir_y = 1;
                _drop_distance = _obj.drop_distance_down;
                break;

            case DIR.LEFT:
                _dir_x = -1;
                _drop_distance = _obj.drop_distance_left;
                break;

            case DIR.RIGHT:
                _dir_x = 1;
                _drop_distance = _obj.drop_distance_right;
                break;
        }


        // --------------------------------------------------
        // INTENDED DROP POSITION
        // --------------------------------------------------

        var _target_x =
            o_actor_kris.x + (_dir_x * _drop_distance);

        var _target_y =
            o_actor_kris.y + (_dir_y * _drop_distance);

        var _drop_x = _target_x;
        var _drop_y = _target_y;
        var _found_position = false;


        // --------------------------------------------------
        // TEST THE INTENDED POSITION
        // --------------------------------------------------

        var _old_x = _obj.x;
        var _old_y = _obj.y;

        _obj.x = _target_x;
        _obj.y = _target_y;

        var _left = _obj.bbox_left;
        var _right = _obj.bbox_right;
        var _top = _obj.bbox_top;
        var _bottom = _obj.bbox_bottom;

        var _wall = collision_rectangle(
            _left, _top, _right, _bottom,
            o_block, false, true
        );

        var _other_vase = collision_rectangle(
            _left, _top, _right, _bottom,
            o_game_interactable_vase, false, true
        );

        var _other_bell = collision_rectangle(
            _left, _top, _right, _bottom,
            o_game_interactable_bell, false, true
        );

        var _no_wall_place = noone;

        if (!_obj.can_touch_wall) {
            _no_wall_place = collision_rectangle(
                _left, _top, _right, _bottom,
                o_wall_block, false, true
            );
        }

        _obj.x = _old_x;
        _obj.y = _old_y;


        var _blocked_by_wall = (_wall != noone);
        var _blocked_by_object = false;

        if (_other_vase != noone && _other_vase != _obj) {
            _blocked_by_object = true;
        }

        if (_other_bell != noone && _other_bell != _obj) {
            _blocked_by_object = true;
        }

        var _blocked_by_no_wall_place =
            (!_obj.can_touch_wall && _no_wall_place != noone);


        if (
            !_blocked_by_wall
            && !_blocked_by_object
            && !_blocked_by_no_wall_place
        ) {
            _drop_x = _target_x;
            _drop_y = _target_y;
            _found_position = true;
        }


        // --------------------------------------------------
        // SEARCH FOR AN ALTERNATIVE DROP POSITION
        // --------------------------------------------------

        if (!_found_position) {

            for (var _search = 1; _search <= 40; _search++) {

                for (var _sx = -_search; _sx <= _search; _sx++) {

                    for (var _sy = -_search; _sy <= _search; _sy++) {

                        if (
                            abs(_sx) != _search
                            && abs(_sy) != _search
                        ) {
                            continue;
                        }

                        var _test_x = _target_x + _sx;
                        var _test_y = _target_y + _sy;

                        var _search_old_x = _obj.x;
                        var _search_old_y = _obj.y;

                        _obj.x = _test_x;
                        _obj.y = _test_y;

                        var _search_left = _obj.bbox_left;
                        var _search_right = _obj.bbox_right;
                        var _search_top = _obj.bbox_top;
                        var _search_bottom = _obj.bbox_bottom;

                        var _search_wall = collision_rectangle(
                            _search_left,
                            _search_top,
                            _search_right,
                            _search_bottom,
                            o_block, false, true
                        );

                        var _search_vase = collision_rectangle(
                            _search_left,
                            _search_top,
                            _search_right,
                            _search_bottom,
                            o_game_interactable_vase, false, true
                        );

                        var _search_bell = collision_rectangle(
                            _search_left,
                            _search_top,
                            _search_right,
                            _search_bottom,
                            o_game_interactable_bell, false, true
                        );

                        var _search_no_wall = noone;

                        if (!_obj.can_touch_wall) {
                            _search_no_wall = collision_rectangle(
                                _search_left,
                                _search_top,
                                _search_right,
                                _search_bottom,
                                o_wall_block, false, true
                            );
                        }

                        _obj.x = _search_old_x;
                        _obj.y = _search_old_y;

                        var _search_blocked_wall =
                            (_search_wall != noone);

                        var _search_blocked_object = false;

                        if (
                            _search_vase != noone
                            && _search_vase != _obj
                        ) {
                            _search_blocked_object = true;
                        }

                        if (
                            _search_bell != noone
                            && _search_bell != _obj
                        ) {
                            _search_blocked_object = true;
                        }

                        var _search_blocked_no_wall =
                            (
                                !_obj.can_touch_wall
                                && _search_no_wall != noone
                            );

                        if (
                            !_search_blocked_wall
                            && !_search_blocked_object
                            && !_search_blocked_no_wall
                        ) {
                            _drop_x = _test_x;
                            _drop_y = _test_y;
                            _found_position = true;
                            break;
                        }
                    }

                    if (_found_position) {
                        break;
                    }
                }

                if (_found_position) {
                    break;
                }
            }
        }


        // --------------------------------------------------
        // COMPLETE DROP
        // --------------------------------------------------

        if (_found_position) {

            with (_obj) {

                carried = false;
                persistent = false;

                x = _drop_x;
                y = _drop_y;

                image_angle = 0;

                var _key = string(object_id);

                if (ds_map_exists(global.object_states, _key)) {

                    var _state = global.object_states[? _key];

                    _state.room = room;
                    _state.x = x;
                    _state.y = y;
                    _state.angle = 0;
                    _state.carried = false;
                }
            }

            global.carried_object = noone;
        }

        exit;
    }


    // ==================================================
    // PICKUP
    // ==================================================

    var _nearest = instance_nearest(
        o_actor_kris.x,
        o_actor_kris.y,
        o_game_interactable_stuff
    );

    if (instance_exists(_nearest)) {

        var _distance = point_distance(
            o_actor_kris.x,
            o_actor_kris.y,
            _nearest.x,
            _nearest.y
        );

        if (_distance < 70) {

            var _in_front = false;

            switch (o_actor_kris.dir) {

                case DIR.UP:
                    if (_nearest.y < o_actor_kris.y) {
                        _in_front = true;
                    }
                    break;

                case DIR.DOWN:
                    if (_nearest.y > o_actor_kris.y) {
                        _in_front = true;
                    }
                    break;

                case DIR.LEFT:
                    if (_nearest.x < o_actor_kris.x) {
                        _in_front = true;
                    }
                    break;

                case DIR.RIGHT:
                    if (_nearest.x > o_actor_kris.x) {
                        _in_front = true;
                    }
                    break;
            }

            if (_in_front && !_nearest.carried) {

                with (_nearest) {

                    carried = true;
                    persistent = true;
                    image_angle = 0;

                    var _key = string(object_id);

                    if (ds_map_exists(global.object_states, _key)) {

                        var _state = global.object_states[? _key];
                        _state.carried = true;
                    }
                }

                global.carried_object = _nearest;
            }
        }
    }
}