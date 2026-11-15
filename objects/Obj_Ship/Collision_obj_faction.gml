/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 651C7BBC
/// @DnDArgument : "var" "other.faction"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "faction"
if(!(other.faction == faction))
{
	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 306E5EC0
	/// @DnDParent : 651C7BBC
	/// @DnDArgument : "var" "invincible"
	/// @DnDArgument : "value" "true"
	if(invincible == true)
	{
		/// @DnDAction : YoYo Games.Instances.Call_User_Event
		/// @DnDVersion : 1
		/// @DnDHash : 6F6D1AE8
		/// @DnDApplyTo : other
		/// @DnDParent : 306E5EC0
		/// @DnDArgument : "event" "1"
		with(other) {
		event_user(1);
		}
	}

	/// @DnDAction : YoYo Games.Common.Else
	/// @DnDVersion : 1
	/// @DnDHash : 7A6BB50C
	/// @DnDParent : 651C7BBC
	else
	{
		/// @DnDAction : YoYo Games.Instances.Call_User_Event
		/// @DnDVersion : 1
		/// @DnDHash : 27FAFCC1
		/// @DnDParent : 7A6BB50C
		/// @DnDArgument : "event" "1"
		event_user(1);
	}
}