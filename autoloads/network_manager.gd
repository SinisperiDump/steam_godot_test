extends Node

var peer: MultiplayerPeer = null
var dev_ip: String = "127.0.0.1"
var port: int = 3000

signal lobby_created(id: int, lobby_name: String)
signal lobby_joined(user_name: String)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	

func _on_lobby_created(response: int, lobby_id: int) -> void:
	if response == 1:
		Steam.setLobbyData(lobby_id, "name",  Steam.getPersonaName() + " 's Lbobby")
		lobby_created.emit(lobby_id, Steam.getPersonaName() + " 's Lbobby")
	pass
	
func _on_lobby_joined(lobby_id: int, _perminssions: int, _locked: bool, response: int) -> void:
	if response == Steam.CHAT_ROOM_ENTER_RESPONSE_SUCCESS:
		var host_id = Steam.getLobbyOwner(lobby_id)
		var user_id = Steam.getSteamID()
		if host_id != user_id:
			if peer is SteamMultiplayerPeer:
				peer.create_client(user_id)
				multiplayer.multiplayer_peer = peer
				lobby_joined.emit(Steam.getPersonaName())
		else:
			print("user is host attempting to joingasdf")



func _on_peer_connected(id: int) -> void:
	if peer is ENetMultiplayerPeer:
		lobby_joined.emit("Enet User")
	else:
		print("someone connected")
	



func _on_peer_disconnected(id: int) -> void:
	pass


func connect_with_steam() -> void:
	Steam.steamInitEx(480, true)
	Steam.lobby_joined.connect(_on_lobby_joined)
	Steam.lobby_created.connect(_on_lobby_created)
	peer = SteamMultiplayerPeer.new()


func connect_with_enet() -> void:
	peer = ENetMultiplayerPeer.new()
	


func host_game() -> void:
	if peer is ENetMultiplayerPeer:
		peer.create_server(port)
		
	elif peer is SteamMultiplayerPeer:
		peer.create_host()
		
	multiplayer.multiplayer_peer = peer
	create_lobby()


func create_lobby() -> void:
	if peer is ENetMultiplayerPeer:
		lobby_created.emit(69420, "Enet Lobby")
	elif peer is SteamMultiplayerPeer:
		Steam.createLobby(Steam.LOBBY_TYPE_PUBLIC, 2)


func join_lobby(lobby_id: int = 0) -> void:
	if peer is ENetMultiplayerPeer:
		peer.create_client(dev_ip, port)
		multiplayer.multiplayer_peer = peer
		
	elif peer is SteamMultiplayerPeer:
		Steam.joinLobby(lobby_id)
