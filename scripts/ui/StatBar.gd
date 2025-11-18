extends Control

@export var stat_name: String = "Health"
@export var stat_color: Color = Color.RED

@onready var bar: ProgressBar = $ProgressBar
@onready var label: Label = $Label

var current_value: int = 100
var max_value: int = 100

func _ready():
	if bar:
		bar.max_value = max_value
		bar.value = current_value
		bar.fill_mode = ProgressBar.FILL_BEGIN_TO_END
		var style = StyleBoxFlat.new()
		style.bg_color = stat_color
		bar.add_theme_stylebox_override("fill", style)
	
	if label:
		update_label()

func set_stat(current: int, max_val: int):
	current_value = current
	max_value = max_val
	
	if bar:
		bar.max_value = max_val
		bar.value = current
	
	update_label()

func update_label():
	if label:
		label.text = "%s: %d / %d" % [stat_name, current_value, max_value]

