/// @DnDAction : YoYo Games.Common.Function
/// @DnDVersion : 1
/// @DnDHash : 6AF2C18A
/// @DnDComment : // Script assets have changed for v2.3.0 see$(13_10)// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
/// @DnDInput : 3
/// @DnDArgument : "funcName" "spawn_off_camera"
/// @DnDArgument : "arg" "obj=arguement[0]"
/// @DnDArgument : "arg_1" "number=arguement[1]"
/// @DnDArgument : "arg_2" "pad=64"
function spawn_off_camera(obj=arguement[0], number=arguement[1], pad=64) 
{
	/// @DnDAction : YoYo Games.Loops.Repeat
	/// @DnDVersion : 1
	/// @DnDHash : 7443872B
	/// @DnDParent : 6AF2C18A
	/// @DnDArgument : "times" "number"
	repeat(number)
	{
		/// @DnDAction : YoYo Games.Common.Temp_Variable
		/// @DnDVersion : 1
		/// @DnDHash : 4E48C182
		/// @DnDParent : 7443872B
		/// @DnDArgument : "var" "boundCheck"
		/// @DnDArgument : "value" "true"
		var boundCheck = true;
	
		/// @DnDAction : YoYo Games.Loops.While_Loop
		/// @DnDVersion : 1
		/// @DnDHash : 74C5C2FD
		/// @DnDParent : 7443872B
		/// @DnDArgument : "var" "boundCheck"
		/// @DnDArgument : "value" "true"
		while ((boundCheck == true)) {
			/// @DnDAction : YoYo Games.Random.Get_Random_Number
			/// @DnDVersion : 1
			/// @DnDHash : 5964662E
			/// @DnDParent : 74C5C2FD
			/// @DnDArgument : "var" "xx"
			/// @DnDArgument : "var_temp" "1"
			/// @DnDArgument : "max" "room_width"
			var xx = (random_range(0, room_width));
		
			/// @DnDAction : YoYo Games.Random.Get_Random_Number
			/// @DnDVersion : 1
			/// @DnDHash : 29CA48F0
			/// @DnDParent : 74C5C2FD
			/// @DnDArgument : "var" "yy"
			/// @DnDArgument : "var_temp" "1"
			/// @DnDArgument : "max" "room_height"
			var yy = (random_range(0, room_height));
		
			/// @DnDAction : YoYo Games.Common.Function_Call
			/// @DnDVersion : 1
			/// @DnDHash : 4AE04EFC
			/// @DnDInput : 6
			/// @DnDApplyTo : {Obj_camera}
			/// @DnDParent : 74C5C2FD
			/// @DnDArgument : "var" "boundCheck"
			/// @DnDArgument : "var_temp" "1"
			/// @DnDArgument : "function" "point_in_rectangle"
			/// @DnDArgument : "arg" "xx"
			/// @DnDArgument : "arg_1" "yy"
			/// @DnDArgument : "arg_2" "cameraX - pad"
			/// @DnDArgument : "arg_3" "cameraY - pad"
			/// @DnDArgument : "arg_4" "cameraX + cameraWidth + pad"
			/// @DnDArgument : "arg_5" "cameraY + cameraHeight + pad"
			with(Obj_camera) {
				var boundCheck = point_in_rectangle(xx, yy, cameraX - pad, cameraY - pad, cameraX + cameraWidth + pad, cameraY + cameraHeight + pad);
			}
		}
	
		/// @DnDAction : YoYo Games.Instances.Create_Instance
		/// @DnDVersion : 1
		/// @DnDHash : 060EA14E
		/// @DnDParent : 7443872B
		/// @DnDArgument : "xpos" "xx"
		/// @DnDArgument : "ypos" "yy"
		/// @DnDArgument : "objectid" "obj"
		instance_create_layer(xx, yy, "Instances", obj);
	}
}