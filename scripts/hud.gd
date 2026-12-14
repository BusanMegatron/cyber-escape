
extends CanvasLayer

var card_label: Label


func _ready() -> void:
	card_label = Label.new()
	card_label.position = Vector2(16, 10)
	card_label.add_theme_font_size_override("font_size", 22)
	card_label.add_theme_color_override("font_color", Color("#E9C65E"))
	add_child(card_label)

	Inventory.inventory_changed.connect(update_hud)
	update_hud()


func update_hud() -> void:
	var count = Inventory.items.count("access_card")
	card_label.text = "Access cards: " + str(count)
