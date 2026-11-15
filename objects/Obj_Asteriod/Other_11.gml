/// @DnDAction : YoYo Games.Audio.Play_Audio
/// @DnDVersion : 1.1
/// @DnDHash : 2208E8EB
/// @DnDArgument : "soundid" "snd_hurt"
/// @DnDSaveInfo : "soundid" "snd_hurt"
audio_play_sound(snd_hurt, 0, 0, 1.0, undefined, 1.0);

/// @DnDAction : YoYo Games.Common.Apply_To
/// @DnDVersion : 1
/// @DnDHash : 243172F3
/// @DnDApplyTo : {Obj_Game}
with(Obj_Game) {
	/// @DnDAction : YoYo Games.Instance Variables.Set_Score
	/// @DnDVersion : 1
	/// @DnDHash : 43A3650F
	/// @DnDParent : 243172F3
	/// @DnDArgument : "score" "10"
	/// @DnDArgument : "score_relative" "1"
	if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
	__dnd_score += real(10);
}

/// @DnDAction : YoYo Games.Instances.Destroy_Instance
/// @DnDVersion : 1
/// @DnDHash : 64FD4B5D
instance_destroy();

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 43EB7B9D
/// @DnDArgument : "var" "sprite_index"
/// @DnDArgument : "value" "Spr_Asteroid_Huge"
if(sprite_index == Spr_Asteroid_Huge)
{
	/// @DnDAction : YoYo Games.Loops.Repeat
	/// @DnDVersion : 1
	/// @DnDHash : 780BEDEC
	/// @DnDParent : 43EB7B9D
	/// @DnDArgument : "times" "2"
	repeat(2)
	{
		/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 2FE06A8F
		/// @DnDParent : 780BEDEC
		/// @DnDArgument : "xpos_relative" "1"
		/// @DnDArgument : "ypos_relative" "1"
		/// @DnDArgument : "var" "newAsteroid"
		/// @DnDArgument : "var_temp" "1"
		/// @DnDArgument : "objectid" "Obj_Asteriod"
		/// @DnDSaveInfo : "objectid" "Obj_Asteriod"
		var newAsteroid = instance_create_layer(x + 0, y + 0, "Instances", Obj_Asteriod);
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 3D87CA84
		/// @DnDParent : 780BEDEC
		/// @DnDArgument : "expr" "Spr_Asteroid_Medium"
		/// @DnDArgument : "var" "newAsteroid.sprite_index"
		newAsteroid.sprite_index = Spr_Asteroid_Medium;
	}
}

/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 0336A160
/// @DnDArgument : "var" "sprite_index"
/// @DnDArgument : "value" "Spr_Asteroid_Medium"
if(sprite_index == Spr_Asteroid_Medium)
{
	/// @DnDAction : YoYo Games.Loops.Repeat
	/// @DnDVersion : 1
	/// @DnDHash : 43F9D6BC
	/// @DnDParent : 0336A160
	/// @DnDArgument : "times" "2"
	repeat(2)
	{
		/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 296B9334
		/// @DnDParent : 43F9D6BC
		/// @DnDArgument : "xpos_relative" "1"
		/// @DnDArgument : "ypos_relative" "1"
		/// @DnDArgument : "var" "newAsteroid"
		/// @DnDArgument : "var_temp" "1"
		/// @DnDArgument : "objectid" "Obj_Asteriod"
		/// @DnDSaveInfo : "objectid" "Obj_Asteriod"
		var newAsteroid = instance_create_layer(x + 0, y + 0, "Instances", Obj_Asteriod);
	
		/// @DnDAction : YoYo Games.Common.Variable
		/// @DnDVersion : 1
		/// @DnDHash : 363FE320
		/// @DnDParent : 43F9D6BC
		/// @DnDArgument : "expr" "Spr_Asteroid_Small"
		/// @DnDArgument : "var" "newAsteroid.sprite_index"
		newAsteroid.sprite_index = Spr_Asteroid_Small;
	}
}

/// @DnDAction : YoYo Games.Loops.Repeat
/// @DnDVersion : 1
/// @DnDHash : 7A116B2D
/// @DnDArgument : "times" "10"
repeat(10)
{
	/// @DnDAction : YoYo Games.Instances.Create_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 572E2589
	/// @DnDParent : 7A116B2D
	/// @DnDArgument : "xpos_relative" "1"
	/// @DnDArgument : "ypos_relative" "1"
	/// @DnDArgument : "objectid" "Obj_Debris"
	/// @DnDSaveInfo : "objectid" "Obj_Debris"
	instance_create_layer(x + 0, y + 0, "Instances", Obj_Debris);
}