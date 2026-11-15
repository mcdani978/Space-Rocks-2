/// @DnDAction : YoYo Games.Common.Apply_To
/// @DnDVersion : 1
/// @DnDHash : 0785D905
/// @DnDApplyTo : other
with(other) {
	/// @DnDAction : YoYo Games.Common.Temp_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7A558AA9
	/// @DnDParent : 0785D905
	/// @DnDArgument : "var" "powerup_type"
	/// @DnDArgument : "value" "image_index"
	var powerup_type = image_index;

	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 7DDCBCD9
	/// @DnDParent : 0785D905
	instance_destroy();
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 26564AFD
/// @DnDArgument : "var" "powerup_type"
/// @DnDArgument : "value" "5"
if(powerup_type == 5)
{
	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 3A346F3A
	/// @DnDParent : 26564AFD
	/// @DnDArgument : "expr" "true"
	/// @DnDArgument : "var" "invincible"
	invincible = true;

	/// @DnDAction : YoYo Games.Instances.Set_Alarm
	/// @DnDVersion : 1
	/// @DnDHash : 5D2C180A
	/// @DnDParent : 26564AFD
	/// @DnDArgument : "steps" "8 * 60"
	alarm_set(0, 8 * 60);
}

/// @DnDAction : YoYo Games.Common.Else
/// @DnDVersion : 1
/// @DnDHash : 0757B9A1
else
{
	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 51DB9808
	/// @DnDParent : 0757B9A1
	/// @DnDArgument : "expr" "powerup_type"
	/// @DnDArgument : "var" "guns"
	guns = powerup_type;

	/// @DnDAction : YoYo Games.Instances.Set_Alarm
	/// @DnDVersion : 1
	/// @DnDHash : 3C0F3AD2
	/// @DnDParent : 0757B9A1
	/// @DnDArgument : "steps" "5 * 60"
	/// @DnDArgument : "alarm" "1"
	alarm_set(1, 5 * 60);
}