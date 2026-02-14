extends Control
@onready var lobby_id_label: Label = $Control/LobbyIDLabel
@onready var host: Button = $Control/Host
@onready var connect_with_steam: Button = $Control/ConectWithSteam
@onready var connect_with_enet: Button = $Control/ConectWithENET
@onready var join: Button = $Control/Join
@onready var connection_type: Label = $Control/ConnectionType
@onready var line_edit: LineEdit = $Control/LineEdit
@onready var lobby_label: Label = $Control/LobbyLabel
@onready var load_chat: Button = $Control/LoadChat


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	host.pressed.connect(_on_host_pressed)
	join.pressed.connect(_on_join_pressed)
	connect_with_steam.pressed.connect(_on_connect_with_steam_pressed)
	connect_with_enet.pressed.connect(_on_connect_with_enet_pressed)
	NetworkManager.lobby_created.connect(_on_lobby_created)
	NetworkManager.lobby_joined.connect(_on_lobby_joined)
	load_chat.pressed.connect(func() -> void: load_chat_scene())
	
	


func _on_host_pressed() -> void:
	NetworkManager.host_game()

func _on_join_pressed() -> void:
	NetworkManager.join_lobby(int(line_edit.text))
	
func _on_connect_with_steam_pressed() -> void:
	NetworkManager.connect_with_steam()
	connection_type.text = "Steam"


func _on_connect_with_enet_pressed() -> void:
	NetworkManager.connect_with_enet()
	connection_type.text = "Enet"
	

func _on_lobby_created(lobby_id: int, lobby_name: String) -> void:
	lobby_id_label.text = str(lobby_id)
	lobby_label.text = lobby_name
	line_edit.text = str(lobby_id)

func _on_lobby_joined(user_name: String) -> void:
	prints(user_name, "joined")
	pass


func load_chat_scene() -> void:
	$Control.hide()
	$Chat.show()
	
	
	
