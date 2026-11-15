/// @DnDAction : YoYo Games.Random.Get_Random_Number
/// @DnDVersion : 1
/// @DnDHash : 1A4CC7F1
/// @DnDArgument : "var" "powerup"
/// @DnDArgument : "var_temp" "1"
/// @DnDArgument : "type" "1"
/// @DnDArgument : "max" "5"
var powerup = floor(random_range(0, 5 + 1));

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 69CCDEC4
/// @DnDArgument : "expr" "powerup"
/// @DnDArgument : "var" "image_index"
image_index = powerup;

/// @DnDAction : YoYo Games.Instances.Color_Sprite
/// @DnDVersion : 1
/// @DnDHash : 43D712DD
/// @DnDArgument : "colour" "$FF15FF00"
image_blend = $FF15FF00 & $ffffff;
image_alpha = ($FF15FF00 >> 24) / $ff;

/// @DnDAction : YoYo Games.Instances.Sprite_Animation_Speed
/// @DnDVersion : 1
/// @DnDHash : 43B3D5A5
/// @DnDArgument : "speed" "0"
image_speed = 0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 3E856C07
/// @DnDArgument : "expr" "5"
/// @DnDArgument : "var" "image_index"
image_index = 5;