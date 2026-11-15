/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 18C96A76
/// @DnDArgument : "var" "room"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "Rm_Game"
if(!(room == Rm_Game))
{
	/// @DnDAction : YoYo Games.Common.Exit_Event
	/// @DnDVersion : 1
	/// @DnDHash : 6B8CDA0A
	/// @DnDParent : 18C96A76
	exit;
}

/// @DnDAction : YoYo Games.Instances.Set_Alarm
/// @DnDVersion : 1
/// @DnDHash : 33CCC4D2
/// @DnDArgument : "steps" "room_speed*1"
alarm_set(0, room_speed*1);

/// @DnDAction : YoYo Games.Common.Execute_Script
/// @DnDVersion : 1.1
/// @DnDHash : 1A78441E
/// @DnDInput : 2
/// @DnDArgument : "script" "spawn_off_camera"
/// @DnDArgument : "arg" "Obj_Asteriod"
/// @DnDArgument : "arg_1" "1"
/// @DnDSaveInfo : "script" "spawn_off_camera"
script_execute(spawn_off_camera, Obj_Asteriod, 1);