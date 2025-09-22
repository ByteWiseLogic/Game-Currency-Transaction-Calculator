extends PanelContainer

var items: Array[Item]


var gold_total: int
var silver_total: int
var copper_total: int

const ITEM_CONTAINER = preload("uid://d34gg2dpxdrjt")
@onready var container = $BoxContainer/ScrollContainer/BoxContainer3
@onready var gold_label: Label = $BoxContainer/BoxContainer/BoxContainer/GoldLabel
@onready var silver_label: Label = $BoxContainer/BoxContainer/BoxContainer/SilverLabel
@onready var copper_label: Label = $BoxContainer/BoxContainer/BoxContainer/CopperLabel


var ids: Array[int]


func _ready() -> void:
	randomize()


func _on_add_item_pressed() -> void:
	var item = Item.new()
	var id: int = randi()
	while ids.has(id):
		id = randi()
	item.id = id

	items.append(item)

	var new_container = ITEM_CONTAINER.instantiate()
	new_container.connect(&"item_deleted", Callable(self, &"item_deleted"))
	new_container.connect(&"item_changed", Callable(self, &"item_changed"))
	new_container.item = item
	container.add_child(new_container)


func item_changed() -> void:
	gold_total = 0
	silver_total = 0
	copper_total = 0

	for item in items:
		gold_total += item.gold_value
		silver_total += item.silver_value
		copper_total += item.copper_value

	var cd : int = floori(float(copper_total) / 100.0)
	copper_total -= 100 * cd
	silver_total += cd
	var sd : int = floori(float(silver_total) / 100.0)
	silver_total -= 100 * sd
	gold_total += sd

	gold_label.text = str(gold_total)
	silver_label.text = str(silver_total)
	copper_label.text = str(copper_total)


func item_deleted(item: Item) -> void:
	items.erase(item)
