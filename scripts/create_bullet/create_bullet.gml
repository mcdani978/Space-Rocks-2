/// @DnDAction : YoYo Games.Common.Function
/// @DnDVersion : 1
/// @DnDHash : 155C52C4
/// @DnDComment : // Script assets have changed for v2.3.0 see$(13_10)// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// @DnDInput : 5
/// @DnDArgument : "funcName" "create_bullet"
/// @DnDArgument : "arg" "dir=arguement[0]"
/// @DnDArgument : "arg_1" "spd=arguement[1]"
/// @DnDArgument : "arg_2" "fac=faction"
/// @DnDArgument : "arg_3" "col=image_blend"
/// @DnDArgument : "arg_4" "creator_id=id"
function create_bullet(dir=arguement[0], spd=arguement[1], fac=faction, col=image_blend, creator_id=id) 
{
	/// @DnDAction : YoYo Games.Audio.Play_Audio
	/// @DnDVersion : 1.1
	/// @DnDHash : 451E700B
	/// @DnDParent : 155C52C4
	/// @DnDArgument : "soundid" "snd_zap"
	/// @DnDSaveInfo : "soundid" "snd_zap"
	audio_play_sound(snd_zap, 0, 0, 1.0, undefined, 1.0);

	/// @DnDAction : YoYo Games.Instances.Create_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 1CDBB803
	/// @DnDParent : 155C52C4
	/// @DnDArgument : "xpos_relative" "1"
	/// @DnDArgument : "ypos_relative" "1"
	/// @DnDArgument : "var" "newBullet"
	/// @DnDArgument : "var_temp" "1"
	/// @DnDArgument : "objectid" "Obj_Bullet"
	/// @DnDSaveInfo : "objectid" "Obj_Bullet"
	var newBullet = instance_create_layer(x + 0, y + 0, "Instances", Obj_Bullet);

	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 26CAD9A3
	/// @DnDInput : 5
	/// @DnDApplyTo : newBullet
	/// @DnDParent : 155C52C4
	/// @DnDArgument : "expr" "dir"
	/// @DnDArgument : "expr_1" "spd"
	/// @DnDArgument : "expr_2" "fac"
	/// @DnDArgument : "expr_3" "col"
	/// @DnDArgument : "expr_4" "creator_id"
	/// @DnDArgument : "var" "direction"
	/// @DnDArgument : "var_1" "speed"
	/// @DnDArgument : "var_2" "faction"
	/// @DnDArgument : "var_3" "image_blend"
	/// @DnDArgument : "var_4" "creator"
	with(newBullet) {
	direction = dir;
	speed = spd;
	faction = fac;
	image_blend = col;
	creator = creator_id;
	
	}
}