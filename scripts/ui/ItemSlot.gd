extends Control

@export var slot_index: int = 0
var inventory_ui: Control = null

@onready var item_icon: TextureRect = $ItemIcon
@onready var quantity_label: Label = $QuantityLabel
@onready var button: Button = $Button

var current_item: Item = null
var current_quantity: int = 0

func _ready():
	if button:
		button.pressed.connect(_on_button_pressed)

func set_item(item: Item, quantity: int):
	current_item = item
	current_quantity = quantity
	
	if item_icon and item:
		item_icon.texture = item.icon
		item_icon.visible = true
	else:
		item_icon.visible = false
	
	if quantity_label:
		if quantity > 1:
			quantity_label.text = str(quantity)
			quantity_label.visible = true
		else:
			quantity_label.visible = false

func clear_item():
	current_item = null
	current_quantity = 0
	if item_icon:
		item_icon.visible = false
	if quantity_label:
		quantity_label.visible = false

func _on_button_pressed():
	if inventory_ui:
		inventory_ui.on_slot_clicked(slot_index)

