/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 05D92F3E
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Rm_Game"
if(room == Rm_Game)
{
	/// @DnDAction : YoYo Games.Audio.If_Audio_Playing
	/// @DnDVersion : 1
	/// @DnDHash : 3ABF2C12
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "soundid" "new_spacemods_music"
	/// @DnDSaveInfo : "soundid" "new_spacemods_music"
	var l3ABF2C12_0 = new_spacemods_music;
	if (audio_is_playing(l3ABF2C12_0))
	{
		/// @DnDAction : YoYo Games.Audio.Stop_Audio
		/// @DnDVersion : 1
		/// @DnDHash : 1638A655
		/// @DnDParent : 3ABF2C12
		/// @DnDArgument : "soundid" "new_spacemods_music"
		/// @DnDSaveInfo : "soundid" "new_spacemods_music"
		audio_stop_sound(new_spacemods_music);
	}

	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 54C5FD63
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "soundid" "new_spacemods_music"
	/// @DnDArgument : "loop" "1"
	/// @DnDArgument : "gain" ""
	/// @DnDArgument : "pitch" ""
	/// @DnDSaveInfo : "soundid" "new_spacemods_music"
	audio_play_sound(new_spacemods_music, 0, 1, 1.0, undefined, undefined);

	/// @DnDAction : YoYo Games.Instances.Set_Alarm
	/// @DnDVersion : 1
	/// @DnDHash : 3A21B481
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "steps" "60"
	alarm_set(0, 60);

	/// @DnDAction : YoYo Games.Common.Execute_Script
	/// @DnDVersion : 1.1
	/// @DnDHash : 038665E7
	/// @DnDInput : 2
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "script" "spawn_off_camera"
	/// @DnDArgument : "arg" "Obj_Asteriod"
	/// @DnDArgument : "arg_1" "40"
	/// @DnDSaveInfo : "script" "spawn_off_camera"
	script_execute(spawn_off_camera, Obj_Asteriod, 40);

	/// @DnDAction : YoYo Games.Common.Execute_Script
	/// @DnDVersion : 1.1
	/// @DnDHash : 5624B922
	/// @DnDInput : 2
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "script" "spawn_off_camera"
	/// @DnDArgument : "arg" "obj_raider"
	/// @DnDArgument : "arg_1" "8"
	/// @DnDSaveInfo : "script" "spawn_off_camera"
	script_execute(spawn_off_camera, obj_raider, 8);

	/// @DnDAction : YoYo Games.Common.Execute_Script
	/// @DnDVersion : 1.1
	/// @DnDHash : 27BBCFF5
	/// @DnDInput : 2
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "script" "spawn_off_camera"
	/// @DnDArgument : "arg" "Obj_hunter"
	/// @DnDArgument : "arg_1" "5"
	/// @DnDSaveInfo : "script" "spawn_off_camera"
	script_execute(spawn_off_camera, Obj_hunter, 5);

	/// @DnDAction : YoYo Games.Common.Execute_Script
	/// @DnDVersion : 1.1
	/// @DnDHash : 31B1EEA1
	/// @DnDInput : 2
	/// @DnDParent : 05D92F3E
	/// @DnDArgument : "script" "spawn_off_camera"
	/// @DnDArgument : "arg" "obj_brute"
	/// @DnDArgument : "arg_1" "3"
	/// @DnDSaveInfo : "script" "spawn_off_camera"
	script_execute(spawn_off_camera, obj_brute, 3);
}