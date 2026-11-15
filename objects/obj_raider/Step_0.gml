/// @DnDAction : YoYo Games.Instances.Inherit_Event
/// @DnDVersion : 1
/// @DnDHash : 66548A20
event_inherited();

/// @DnDAction : YoYo Games.Instances.If_Instance_Exists
/// @DnDVersion : 1
/// @DnDHash : 54437782
/// @DnDArgument : "obj" "Obj_Ship"
/// @DnDArgument : "not" "1"
/// @DnDSaveInfo : "obj" "Obj_Ship"
var l54437782_0 = false;
l54437782_0 = instance_exists(Obj_Ship);
if(!l54437782_0)
{
	/// @DnDAction : YoYo Games.Common.Exit_Event
	/// @DnDVersion : 1
	/// @DnDHash : 25B27F37
	/// @DnDParent : 54437782
	exit;
}

/// @DnDAction : YoYo Games.Common.Function_Call
/// @DnDVersion : 1
/// @DnDHash : 771F8A17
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
/// @DnDHash : 7F7807D1
/// @DnDArgument : "var" "dist"
/// @DnDArgument : "op" "1"
/// @DnDArgument : "value" "250"
if(dist < 250)
{
	/// @DnDAction : YoYo Games.Common.Function_Call
	/// @DnDVersion : 1
	/// @DnDHash : 67EF486B
	/// @DnDInput : 4
	/// @DnDParent : 7F7807D1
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
	/// @DnDHash : 600259B2
	/// @DnDParent : 7F7807D1
	/// @DnDArgument : "angle" "dir"
	image_angle = dir;

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 3519EC8F
	/// @DnDParent : 7F7807D1
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "bulletCounter"
	bulletCounter += 1;

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 2AAF19D9
	/// @DnDParent : 7F7807D1
	/// @DnDArgument : "var" "bulletCounter"
	/// @DnDArgument : "op" "4"
	/// @DnDArgument : "value" "60"
	if(bulletCounter >= 60)
	{
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 30F03D76
		/// @DnDParent : 2AAF19D9
		/// @DnDArgument : "var" "bullerCounter"
		bullerCounter = 0;
	
		/// @DnDAction : YoYo Games.Common.Execute_Script
		/// @DnDVersion : 1.1
		/// @DnDHash : 1BF92E97
		/// @DnDInput : 2
		/// @DnDParent : 2AAF19D9
		/// @DnDArgument : "script" "create_bullet"
		/// @DnDArgument : "arg" "dir"
		/// @DnDArgument : "arg_1" "4"
		/// @DnDSaveInfo : "script" "create_bullet"
		script_execute(create_bullet, dir, 4);
	}
}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 544ADB08
else
{
	/// @DnDAction : YoYo Games.Instances.Sprite_Rotate
	/// @DnDVersion : 1
	/// @DnDHash : 52702268
	/// @DnDParent : 544ADB08
	/// @DnDArgument : "angle" "direction"
	image_angle = direction;
}