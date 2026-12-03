// ======================================================
// REGISTER ANY NEW OBJECTS IN THIS ROOM
// ======================================================

with (o_game_interactable_stuff)
{
    var _key = string(object_id);

    if (!ds_map_exists(global.object_states, _key))
    {
        global.object_states[? _key] = {
            object_id: object_id,
            object_type: object_index,
            sprite: sprite_index,

            room: room,
            x: x,
            y: y,
            angle: image_angle,

            carried: false
        };
    }
}


// ======================================================
// RESTORE OBJECTS FOR CURRENT ROOM
// ======================================================

var _current_room = room;


// ======================================================
// REMOVE ROOM EDITOR OBJECTS THAT DON'T BELONG HERE
// ======================================================

with (o_game_interactable_stuff)
{
    var _key = string(object_id);

    if (ds_map_exists(global.object_states, _key))
    {
        var _state = global.object_states[? _key];


        // ==============================================
        // OBJECT IS CURRENTLY BEING CARRIED
        // ==============================================

        if (_state.carried)
        {
            // The persistent instance is the real one.
            // Remove the room-editor duplicate.

            if (!persistent)
            {
                instance_destroy();
            }
        }


        // ==============================================
        // OBJECT IS NOT CARRIED
        // ==============================================

        else
        {
            // This object belongs to another room.
            if (_state.room != room)
            {
                instance_destroy();
            }
        }
    }
}


// ======================================================
// RESTORE OBJECTS BELONGING TO THIS ROOM
// ======================================================

var _keys = ds_map_keys_to_array(global.object_states);

for (var i = 0; i < array_length(_keys); i++)
{
    var _key = _keys[i];
    var _state = global.object_states[? _key];


    // Carried objects are NOT recreated.
    // The persistent instance is travelling with Kris.

    if (!_state.carried && _state.room == _current_room)
    {
        var _found = noone;


        with (o_game_interactable_stuff)
        {
            if (object_id == _state.object_id)
            {
                _found = id;
            }
        }


        // ==============================================
        // OBJECT ALREADY EXISTS IN THIS ROOM
        // ==============================================

        if (_found != noone && instance_exists(_found))
        {
            _found.x = _state.x;
            _found.y = _state.y;
            _found.image_angle = _state.angle;
            _found.sprite_index = _state.sprite;
        }


        // ==============================================
        // OBJECT DOESN'T EXIST → CREATE IT
        // ==============================================

        else
        {
            var _new_obj = instance_create_depth(
                _state.x,
                _state.y,
                0,
                _state.object_type
            );

            _new_obj.object_id = _state.object_id;
            _new_obj.sprite_index = _state.sprite;
            _new_obj.image_angle = _state.angle;
            _new_obj.carried = false;
            _new_obj.persistent = false;
        }
    }
} 