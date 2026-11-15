/// @DnDAction : YoYo Games.Common.Temp_Variable
/// @DnDVersion : 1
/// @DnDHash : 005F7F17
/// @DnDInput : 2
/// @DnDArgument : "var" "xx"
/// @DnDArgument : "value" "x"
/// @DnDArgument : "var_1" "yy"
/// @DnDArgument : "value_1" "y"
var xx = x;
var yy = y;

/// @DnDAction : YoYo Games.Common.Function_Call
/// @DnDVersion : 1
/// @DnDHash : 123E5928
/// @DnDInput : 6
/// @DnDApplyTo : {Obj_camera}
/// @DnDArgument : "var" "bulletWithinCamera"
/// @DnDArgument : "var_temp" "1"
/// @DnDArgument : "function" "point_in_rectangle"
/// @DnDArgument : "arg" "xx"
/// @DnDArgument : "arg_1" "yy"
/// @DnDArgument : "arg_2" "cameraX"
/// @DnDArgument : "arg_3" "cameraY "
/// @DnDArgument : "arg_4" "cameraX + cameraWidth  "
/// @DnDArgument : "arg_5" "cameraY + cameraHeight "
with(Obj_camera) {
	var bulletWithinCamera = point_in_rectangle(xx, yy, cameraX, cameraY , cameraX + cameraWidth  , cameraY + cameraHeight );
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 5EC03E1E
/// @DnDArgument : "var" "bulletWithinCamera"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "true"
if(!(bulletWithinCamera == true))
{
	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 179483FF
	/// @DnDParent : 5EC03E1E
	instance_destroy();
}