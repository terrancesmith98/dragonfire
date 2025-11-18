extends Control

@onready var shop_items_container: VBoxContainer = $Panel/VBoxContainer/ShopItemsContainer
@onready var player_gold_label: Label = $Panel/VBoxContainer/PlayerGoldLabel
@onready var close_button: Button = $Panel/VBoxContainer/CloseButton

var shop_items: Array = []
var player_gold: int = 100  # Starting gold

func _ready():
	visible = false
	if close_button:
		close_button.pressed.connect(_on_close_pressed)

func open_shop(items: Array):
	shop_items = items
	visible = true
	update_shop_display()
	update_gold_display()

func close_shop():
	visible = false

func update_shop_display():
	# Clear existing items
	for child in shop_items_container.get_children():
		child.queue_free()
	
	# Create shop item entries
	for item_data in shop_items:
		var item = item_data.get("item")
		
		if not item:
			continue
		
		var price = item_data.get("price", item.value)
		
		var item_row = HBoxContainer.new()
		
		var icon = TextureRect.new()
		icon.texture = item.icon
		icon.custom_minimum_size = Vector2(32, 32)
		item_row.add_child(icon)
		
		var info = VBoxContainer.new()
		var name_label = Label.new()
		name_label.text = item.name
		info.add_child(name_label)
		
		var desc_label = Label.new()
		desc_label.text = item.description
		desc_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		info.add_child(desc_label)
		
		item_row.add_child(info)
		
		var price_label = Label.new()
		price_label.text = str(price) + " gold"
		item_row.add_child(price_label)
		
		var buy_button = Button.new()
		buy_button.text = "Buy"
		# Store item and price in local variables for lambda capture
		var buy_item = item
		var buy_price = price
		buy_button.pressed.connect(func(): _on_buy_item(buy_item, buy_price))
		item_row.add_child(buy_button)
		
		shop_items_container.add_child(item_row)

func update_gold_display():
	if player_gold_label:
		player_gold_label.text = "Gold: " + str(player_gold)

func _on_buy_item(item: Item, price: int):
	if player_gold >= price:
		if Inventory and Inventory.add_item(item.id, 1):
			player_gold -= price
			update_gold_display()
		else:
			print("Cannot add item to inventory")
	else:
		print("Not enough gold")

func _on_close_pressed():
	close_shop()

