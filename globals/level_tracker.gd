extends Node

const level_folder : String = "res://levels/"

var level_data : Dictionary[String, Dictionary]
var completion_data : Dictionary[String, Dictionary]

func update_data(level : Level) -> Dictionary:
	if not level_data.has(level.name):
		level_data[level.name] = {
			"snowflakes_atlas" : level.snowflakes_atlas,
			"any_percent_base_time" : level.any_percent_base_time,
			"any_percent_great_time" : level.any_percent_great_time,
			"full_percent_base_time" : level.full_percent_base_time,
			"full_percent_great_time" : level.full_percent_great_time,
		}
		completion_data[level.name] = {
			"best_collection"  : Vector3i(0,0,0),
			"best_any_percent" : -1.0,
			"best_full_percent" : -1.0,
			"any_percent_rank" : 0,
			"full_percent_rank" : 0,
			
		}
	return level_data[level.name]

func update_completion(level_name : String, time : float, collected_snowflakes : Vector3i) -> void:
	var level_comps : Dictionary = level_data[level_name]
	var time_comp : float = completion_data[level_name]["best_full_percent"]
	var rank_comp : Array[float] = [level_comps["any_percent_base_time"],level_comps["any_percent_great_time"], time]
	if collected_snowflakes == Vector3i(1,1,1) :
		completion_data[level_name]["best_collection"] = Vector3i(1,1,1)
		if time_comp == -1.0 or time < time_comp:
			completion_data[level_name]["best_full_percent"] = time
			rank_comp.sort()
			completion_data[level_name]["full_percent_rank"] = 3 - rank_comp.find(time)
	elif collected_snowflakes.length() > completion_data[level_name]["best_collection"].length():
		completion_data[level_name]["best_collection"] = collected_snowflakes
	time_comp = completion_data[level_name]["best_any_percent"]
	if time_comp == -1.0 or time < time_comp:
		completion_data[level_name]["best_any_percent"] = time
		rank_comp = [level_comps["any_percent_base_time"],level_comps["any_percent_great_time"], time]
		rank_comp.sort()
		completion_data[level_name]["any_percent_rank"] = 3 - rank_comp.find(time)
	return
