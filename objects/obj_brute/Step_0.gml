/// @DnDAction : YoYo Games.Instances.Inherit_Event
/// @DnDVersion : 1
/// @DnDHash : 519663BB
event_inherited();

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0FD11EDA
/// @DnDArgument : "expr" "HP - 1"
/// @DnDArgument : "var" "image_index"
image_index = HP - 1;

/// @DnDAction : YoYo Games.Instances.If_Instance_Exists
/// @DnDVersion : 1
/// @DnDHash : 24C08F39
/// @DnDArgument : "obj" "Obj_Ship"
/// @DnDArgument : "not" "1"
/// @DnDSaveInfo : "obj" "Obj_Ship"
var l24C08F39_0 = false;
l24C08F39_0 = instance_exists(Obj_Ship);
if(!l24C08F39_0)
{
	/// @DnDAction : YoYo Games.Common.Exit_Event
	/// @DnDVersion : 1
	/// @DnDHash : 3FB48F46
	/// @DnDParent : 24C08F39
	exit;
}

/// @DnDAction : YoYo Games.Common.Function_Call
/// @DnDVersion : 1
/// @DnDHash : 64B5913D
/// @DnDInput : 4
/// @DnDArgument : "var" "dist"
/// @DnDArgument : "var_temp" "1"
/// @DnDArgument : "function" "point_distance"
/// @DnDArgument : "arg" "x"
/// @DnDArgument : "arg_1" "y"
/// @DnDArgument : "arg_2" "Obj_Ship.x"
/// @DnDArgument : "arg_3" "Obj_Ship.y"
var dist = point_distance(x, y, Obj_Ship.x, Obj_Ship.y);

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 70256DD8
/// @DnDArgument : "var" "dist"
/// @DnDArgument : "op" "1"
/// @DnDArgument : "value" "250"
if(dist < 250)
{
	/// @DnDAction : YoYo Games.Common.Function_Call
	/// @DnDVersion : 1
	/// @DnDHash : 1E1D202A
	/// @DnDInput : 4
	/// @DnDParent : 70256DD8
	/// @DnDArgument : "var" "dir"
	/// @DnDArgument : "var_temp" "1"
	/// @DnDArgument : "function" "point_direction"
	/// @DnDArgument : "arg" "x"
	/// @DnDArgument : "arg_1" "y"
	/// @DnDArgument : "arg_2" "Obj_Ship.x"
	/// @DnDArgument : "arg_3" "Obj_Ship.y"
	var dir = point_direction(x, y, Obj_Ship.x, Obj_Ship.y);

	/// @DnDAction : YoYo Games.Instances.Sprite_Rotate
	/// @DnDVersion : 1
	/// @DnDHash : 024DFA59
	/// @DnDParent : 70256DD8
	/// @DnDArgument : "angle" "dir"
	image_angle = dir;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 6A1488B5
	/// @DnDParent : 70256DD8
	/// @DnDArgument : "expr" "dir"
	/// @DnDArgument : "var" "direction"
	direction = dir;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 46449518
	/// @DnDParent : 70256DD8
	/// @DnDArgument : "expr" "0.01"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "speed"
	speed += 0.01;
}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 59350803
else
{
	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7E741B1A
	/// @DnDParent : 59350803
	/// @DnDArgument : "expr" "2"
	/// @DnDArgument : "var" "speed"
	speed = 2;
}