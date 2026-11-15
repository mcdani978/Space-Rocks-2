/// @DnDAction : YoYo Games.Switch.Switch
/// @DnDVersion : 1
/// @DnDHash : 2F8C2F6D
/// @DnDArgument : "expr" "room"
var l2F8C2F6D_0 = room;
switch(l2F8C2F6D_0)
{
	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 008086F9
	/// @DnDParent : 2F8C2F6D
	/// @DnDArgument : "const" "Rm_Start"
	case Rm_Start:
		/// @DnDAction : YoYo Games.Rooms.Go_To_Room
		/// @DnDVersion : 1
		/// @DnDHash : 6CC8DFBC
		/// @DnDParent : 008086F9
		/// @DnDArgument : "room" "Rm_Game"
		/// @DnDSaveInfo : "room" "Rm_Game"
		room_goto(Rm_Game);
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 3874DC44
	/// @DnDParent : 2F8C2F6D
	/// @DnDArgument : "const" "Rm_Gameover"
	case Rm_Gameover:
		/// @DnDAction : YoYo Games.Game.Restart_Game
		/// @DnDVersion : 1
		/// @DnDHash : 78D3B7A3
		/// @DnDParent : 3874DC44
		game_restart();
		break;

	/// @DnDAction : YoYo Games.Switch.Case
	/// @DnDVersion : 1
	/// @DnDHash : 649EEFE1
	/// @DnDParent : 2F8C2F6D
	/// @DnDArgument : "const" "Rm_Win"
	case Rm_Win:
		/// @DnDAction : YoYo Games.Game.Restart_Game
		/// @DnDVersion : 1
		/// @DnDHash : 5F5C16CB
		/// @DnDParent : 649EEFE1
		game_restart();
		break;
}