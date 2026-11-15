/// @DnDAction : YoYo Games.Switch.Switch
/// @DnDVersion : 1
/// @DnDHash : 16F8BF0F
/// @DnDArgument : "expr" "room"
var l16F8BF0F_0 = room;
switch(l16F8BF0F_0)
{
	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 5F940796
	/// @DnDParent : 16F8BF0F
	/// @DnDArgument : "const" "Rm_Start"
	case Rm_Start:
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 27C39397
		/// @DnDParent : 5F940796
		/// @DnDArgument : "halign" "fa_center"
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 06FD405C
		/// @DnDParent : 5F940796
		/// @DnDArgument : "color" "$FF00FFFF"
		draw_set_colour($FF00FFFF & $ffffff);
		var l06FD405C_0=($FF00FFFF >> 24);
		draw_set_alpha(l06FD405C_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
		/// @DnDVersion : 1
		/// @DnDHash : 78CE75AD
		/// @DnDParent : 5F940796
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "100"
		/// @DnDArgument : "xscale" "3"
		/// @DnDArgument : "yscale" "3"
		/// @DnDArgument : "caption" ""SPACE ROCKS""
		draw_text_transformed(250, 100, string("SPACE ROCKS") + "", 3, 3, 0);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 19E48C5F
		/// @DnDParent : 5F940796
		draw_set_colour($FFFFFFFF & $ffffff);
		var l19E48C5F_0=($FFFFFFFF >> 24);
		draw_set_alpha(l19E48C5F_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 5FAC472B
		/// @DnDParent : 5F940796
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "200"
		/// @DnDArgument : "caption" ""Score 5,000 points to win!""
		draw_text(250, 200, string("Score 5,000 points to win!") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 46466C83
		/// @DnDParent : 5F940796
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "230"
		/// @DnDArgument : "caption" ""Move with UP/LEFT/Right keys""
		draw_text(250, 230, string("Move with UP/LEFT/Right keys") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 34CBE06F
		/// @DnDParent : 5F940796
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "260"
		/// @DnDArgument : "caption" ""Press SPACE to shoot.""
		draw_text(250, 260, string("Press SPACE to shoot.") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 2482788D
		/// @DnDParent : 5F940796
		/// @DnDArgument : "color" "$FF00FFFF"
		draw_set_colour($FF00FFFF & $ffffff);
		var l2482788D_0=($FF00FFFF >> 24);
		draw_set_alpha(l2482788D_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 6E2E6C24
		/// @DnDParent : 5F940796
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "350"
		/// @DnDArgument : "caption" "">> PRESS ENTER TO START<<""
		draw_text(250, 350, string(">> PRESS ENTER TO START<<") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 3E5FBBB1
		/// @DnDParent : 5F940796
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 7CB22BF8
		/// @DnDParent : 5F940796
		draw_set_colour($FFFFFFFF & $ffffff);
		var l7CB22BF8_0=($FFFFFFFF >> 24);
		draw_set_alpha(l7CB22BF8_0 / $ff);
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 47093BE2
	/// @DnDParent : 16F8BF0F
	/// @DnDArgument : "const" "Rm_Game"
	case Rm_Game:
		/// @DnDAction : YoYo Games.Drawing.Draw_Instance_Score
		/// @DnDVersion : 1
		/// @DnDHash : 1DCAD546
		/// @DnDParent : 47093BE2
		/// @DnDArgument : "x" "20"
		/// @DnDArgument : "y" "20"
		/// @DnDArgument : "y_relative" "1"
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		draw_text(20, y + 20, string("Score: ") + string(__dnd_score));
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Instance_Lives
		/// @DnDVersion : 1
		/// @DnDHash : 4E93E018
		/// @DnDParent : 47093BE2
		/// @DnDArgument : "x" "20"
		/// @DnDArgument : "y" "40"
		/// @DnDArgument : "sprite" "Spr_lives"
		/// @DnDSaveInfo : "sprite" "Spr_lives"
		var l4E93E018_0 = sprite_get_width(Spr_lives);
		var l4E93E018_1 = 0;
		if(!variable_instance_exists(id, "__dnd_lives")) __dnd_lives = 0;
		for(var l4E93E018_2 = __dnd_lives; l4E93E018_2 > 0; --l4E93E018_2) {
			draw_sprite(Spr_lives, 0, 20 + l4E93E018_1, 40);
			l4E93E018_1 += l4E93E018_0;
		}
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 58265614
	/// @DnDParent : 16F8BF0F
	/// @DnDArgument : "const" "Rm_Win"
	case Rm_Win:
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 265EAAA8
		/// @DnDParent : 58265614
		/// @DnDArgument : "halign" "fa_center"
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 3ADBAEEA
		/// @DnDParent : 58265614
		/// @DnDArgument : "color" "$FF00FF00"
		draw_set_colour($FF00FF00 & $ffffff);
		var l3ADBAEEA_0=($FF00FF00 >> 24);
		draw_set_alpha(l3ADBAEEA_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
		/// @DnDVersion : 1
		/// @DnDHash : 24458A41
		/// @DnDParent : 58265614
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "150"
		/// @DnDArgument : "xscale" "3"
		/// @DnDArgument : "yscale" "3"
		/// @DnDArgument : "caption" ""YOU WIN""
		draw_text_transformed(250, 150, string("YOU WIN") + "", 3, 3, 0);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 35B01933
		/// @DnDParent : 58265614
		draw_set_colour($FFFFFFFF & $ffffff);
		var l35B01933_0=($FFFFFFFF >> 24);
		draw_set_alpha(l35B01933_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Instance_Score
		/// @DnDVersion : 1
		/// @DnDHash : 118EBEB7
		/// @DnDParent : 58265614
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "250"
		/// @DnDArgument : "caption" ""FINAL SCORE: ""
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		draw_text(250, 250, string("FINAL SCORE: ") + string(__dnd_score));
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 036F685F
		/// @DnDParent : 58265614
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "300"
		/// @DnDArgument : "caption" "">> PRESS ENTER TO RESTART<<""
		draw_text(250, 300, string(">> PRESS ENTER TO RESTART<<") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 3934B577
		/// @DnDParent : 58265614
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 71DF6137
	/// @DnDParent : 16F8BF0F
	/// @DnDArgument : "const" "Rm_Gameover"
	case Rm_Gameover:
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 66DF9F9E
		/// @DnDParent : 71DF6137
		/// @DnDArgument : "halign" "fa_center"
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 392101B2
		/// @DnDParent : 71DF6137
		/// @DnDArgument : "color" "$FF0000FF"
		draw_set_colour($FF0000FF & $ffffff);
		var l392101B2_0=($FF0000FF >> 24);
		draw_set_alpha(l392101B2_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value_Transformed
		/// @DnDVersion : 1
		/// @DnDHash : 57B55924
		/// @DnDParent : 71DF6137
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "150"
		/// @DnDArgument : "xscale" "3"
		/// @DnDArgument : "yscale" "3"
		/// @DnDArgument : "caption" ""YOU LOSE""
		draw_text_transformed(250, 150, string("YOU LOSE") + "", 3, 3, 0);
	
		/// @DnDAction : YoYo Games.Drawing.Set_Color
		/// @DnDVersion : 1
		/// @DnDHash : 0C9AB6E0
		/// @DnDParent : 71DF6137
		draw_set_colour($FFFFFFFF & $ffffff);
		var l0C9AB6E0_0=($FFFFFFFF >> 24);
		draw_set_alpha(l0C9AB6E0_0 / $ff);
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Instance_Score
		/// @DnDVersion : 1
		/// @DnDHash : 0BAC9D3E
		/// @DnDParent : 71DF6137
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "250"
		/// @DnDArgument : "caption" ""FINAL SCORE: ""
		if(!variable_instance_exists(id, "__dnd_score")) __dnd_score = 0;
		draw_text(250, 250, string("FINAL SCORE: ") + string(__dnd_score));
	
		/// @DnDAction : YoYo Games.Drawing.Draw_Value
		/// @DnDVersion : 1
		/// @DnDHash : 4EA56A64
		/// @DnDParent : 71DF6137
		/// @DnDArgument : "x" "250"
		/// @DnDArgument : "y" "300"
		/// @DnDArgument : "caption" "">> PRESS ENTER TO RESTART<<""
		draw_text(250, 300, string(">> PRESS ENTER TO RESTART<<") + "");
	
		/// @DnDAction : YoYo Games.Drawing.Set_Alignment
		/// @DnDVersion : 1.1
		/// @DnDHash : 0520F504
		/// @DnDParent : 71DF6137
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		break;
}