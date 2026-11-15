/// @DnDAction : YoYo Games.Audio.Play_Audio
/// @DnDVersion : 1.1
/// @DnDHash : 4DA3237C
/// @DnDArgument : "soundid" "snd_die"
/// @DnDSaveInfo : "soundid" "snd_die"
audio_play_sound(snd_die, 0, 0, 1.0, undefined, 1.0);

/// @DnDAction : YoYo Games.Switch.Switch
/// @DnDVersion : 1
/// @DnDHash : 7DA102A4
/// @DnDArgument : "expr" "object_index"
var l7DA102A4_0 = object_index;
switch(l7DA102A4_0)
{
	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 6FE776A0
	/// @DnDParent : 7DA102A4
	/// @DnDArgument : "const" "obj_raider"
	case obj_raider:
		/// @DnDAction : YoYo Games.Instance Variables.Set_Score
		/// @DnDVersion : 1
		/// @DnDHash : 059214DB
		/// @DnDApplyTo : {Obj_Game}
		/// @DnDParent : 6FE776A0
		/// @DnDArgument : "score" "15"
		/// @DnDArgument : "score_relative" "1"
		with(Obj_Game) {
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		__dnd_score += real(15);
		}
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 7D0537B5
	/// @DnDParent : 7DA102A4
	/// @DnDArgument : "const" "Obj_hunter"
	case Obj_hunter:
		/// @DnDAction : YoYo Games.Instance Variables.Set_Score
		/// @DnDVersion : 1
		/// @DnDHash : 5A9E218F
		/// @DnDApplyTo : {Obj_Game}
		/// @DnDParent : 7D0537B5
		/// @DnDArgument : "score" "30"
		/// @DnDArgument : "score_relative" "1"
		with(Obj_Game) {
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		__dnd_score += real(30);
		}
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 0F64CEB7
	/// @DnDParent : 7DA102A4
	/// @DnDArgument : "const" "obj_brute"
	case obj_brute:
		/// @DnDAction : YoYo Games.Instance Variables.Set_Score
		/// @DnDVersion : 1
		/// @DnDHash : 0DF44251
		/// @DnDApplyTo : {Obj_Game}
		/// @DnDParent : 0F64CEB7
		/// @DnDArgument : "score" "50"
		/// @DnDArgument : "score_relative" "1"
		with(Obj_Game) {
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		__dnd_score += real(50);
		}
		break;
}

/// @DnDAction : YoYo Games.Loops.Repeat
/// @DnDVersion : 1
/// @DnDHash : 51FF79E0
/// @DnDArgument : "times" "10"
repeat(10)
{
	/// @DnDAction : YoYo Games.Instances.Create_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 072F2337
	/// @DnDParent : 51FF79E0
	/// @DnDArgument : "xpos_relative" "1"
	/// @DnDArgument : "ypos_relative" "1"
	/// @DnDArgument : "objectid" "Obj_Debris"
	/// @DnDSaveInfo : "objectid" "Obj_Debris"
	instance_create_layer(x + 0, y + 0, "Instances", Obj_Debris);
}