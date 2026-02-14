extends Control
@onready var scroll_container: ScrollContainer = $VBoxContainer/ScrollContainer
@onready var line_edit: LineEdit = $VBoxContainer/HBoxContainer/LineEdit
@onready var send: Button = $VBoxContainer/HBoxContainer/Send
@onready var v_box_container: VBoxContainer = $VBoxContainer/ScrollContainer/VBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	send.pressed.connect(_on_send_button_pressed)
	pass

func _on_send_button_pressed() -> void:
	send_message.rpc(line_edit.text)
	
	
@rpc("any_peer", "call_local")
func send_message(msg: String) -> void:
	var label = Label.new()
	label.text = msg
	v_box_container.add_child(label)
