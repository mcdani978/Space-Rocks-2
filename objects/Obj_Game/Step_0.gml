/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 6E0EE076
/// @DnDArgument : "var" "room"
/// @DnDArgument : "value" "Rm_Game"
if(room == Rm_Game)
{
	/// @DnDAction : YoYo Games.Instance Variables.If_Score
	/// @DnDVersion : 1
	/// @DnDHash : 4F5E2134
	/// @DnDParent : 6E0EE076
	/// @DnDArgument : "op" "4"
	/// @DnDArgument : "value" "5000"
	if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
	if(__dnd_score >= 5000)
	{
		/// @DnDAction : YoYo Games.Audio.Play_Audio
		/// @DnDVersion : 1.1
		/// @DnDHash : 2313377E
		/// @DnDParent : 4F5E2134
		/// @DnDArgument : "soundid" "snd_win"
		/// @DnDSaveInfo : "soundid" "snd_win"
		audio_play_sound(snd_win, 0, 0, 1.0, undefined, 1.0);
	
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 16C62AF0
		/// @DnDParent : 4F5E2134
		/// @DnDArgument : "room" "Rm_Win"
		/// @DnDSaveInfo : "room" "Rm_Win"
		room_goto(Rm_Win);
	}

	/// @DnDAction : YoYo Games.Instance Variables.If_Lives
	/// @DnDVersion : 1
	/// @DnDHash : 7762FB0C
	/// @DnDParent : 6E0EE076
	/// @DnDArgument : "op" "3"
	if(!variable_instance_exists(id, "__dnd_lives")) __dnd_lives = 0;
	if(__dnd_lives <= 0)
	{
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 509BD7B2
		/// @DnDParent : 7762FB0C
		/// @DnDArgument : "room" "Rm_Gameover"
		/// @DnDSaveInfo : "room" "Rm_Gameover"
		room_goto(Rm_Gameover);
	
		/// @DnDAction : YoYo Games.Audio.Play_Audio
		/// @DnDVersion : 1.1
		/// @DnDHash : 07FA8CD4
		/// @DnDParent : 7762FB0C
		/// @DnDArgument : "soundid" "snd_lose"
		/// @DnDSaveInfo : "soundid" "snd_lose"
		audio_play_sound(snd_lose, 0, 0, 1.0, undefined, 1.0);
	}
}