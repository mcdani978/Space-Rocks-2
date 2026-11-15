/// @DnDAction : YoYo Games.Common.If_Variable
/// @DnDVersion : 1
/// @DnDHash : 6DAC4638
/// @DnDArgument : "var" "other.id"
/// @DnDArgument : "not" "1"
/// @DnDArgument : "value" "creator"
if(!(other.id == creator))
{
	/// @DnDAction : YoYo Games.Instances.Destroy_Instance
	/// @DnDVersion : 1
	/// @DnDHash : 139C1FEA
	/// @DnDParent : 6DAC4638
	instance_destroy();

	/// @DnDAction : YoYo Games.Common.If_Variable
	/// @DnDVersion : 1
	/// @DnDHash : 0A2D7D57
	/// @DnDParent : 6DAC4638
	/// @DnDArgument : "var" "other.faction"
	/// @DnDArgument : "not" "1"
	/// @DnDArgument : "value" "faction"
	if(!(other.faction == faction))
	{
		/// @DnDAction : YoYo Games.Instances.Call_User_Event
		/// @DnDVersion : 1
		/// @DnDHash : 6EC776DD
		/// @DnDApplyTo : other
		/// @DnDParent : 0A2D7D57
		/// @DnDArgument : "event" "1"
		with(other) {
		event_user(1);
		}
	}
}