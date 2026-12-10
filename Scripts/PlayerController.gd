extends Node2D

@onready var Player = $CharacterBody2D
@onready var TestServer = $Server
@onready var MoneyLabel = $CharacterBody2D/Camera2D/Label
@onready var BreakLabel = $CharacterBody2D/Camera2D/BreakLabel
@onready var serverSelector = $CharacterBody2D/serverSelector


var money = 0
var servers = {}
# Name, RunTime, Makes, Complexity
var computeOptions = {
		"WebServer": {	
			"runTime": 5,
			"makes":   1,
			"complexity": 1
		},
		"AI": {	
			"runTime": 1,
			"makes":   3,
			"complexity": 5
		},
		"Broken": {
			"runTime": 1,
			"makes":   0,
			"complexity": 0
		},
		"Nothing": {
			"runTime": 1,
			"makes": 0,
			"complexity": 0
		}
	}# Options the servers can run
var computeRunning = {} # Where we track if a computer is running
var isServerOn = false
var UI_SelectedServer = 0

@export var inv: Inv = preload("res://Scripts/Resources/playerInv.tres")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	UpdateMoneyLabel()
	serverSelector.btnClicked.connect(_on_option_selected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	runCompute()
	if Input.is_action_just_pressed("Server"):
		isServerOn = !isServerOn
		runServerUI()
	serverSelector.visible = isServerOn

func _on_option_selected(newActivity):
	if newActivity == "Next" and UI_SelectedServer < len(servers) - 1:
		print("Next")
		UI_SelectedServer += 1
	elif newActivity == "Back" and UI_SelectedServer > 0:
		print("Back")
		UI_SelectedServer -= 1
	elif newActivity != "Next" and newActivity != "Back":
		print("Assigning to " + newActivity)
		servers[servers.keys()[UI_SelectedServer]] = newActivity
	runServerUI() # Update the UI

func runServerUI():
	if len(servers) > 0:
		var selectedServer = servers.keys()[UI_SelectedServer]
		serverSelector.changeMainLabel("What should the computer run?")
		var currentlyRunning = servers[selectedServer]
		if currentlyRunning == "Broken" or currentlyRunning == "Nothing":
			currentlyRunning = currentlyRunning
		serverSelector.changeServerName(selectedServer.name() + " " + currentlyRunning)
		serverSelector.showButtons()
	else:
		serverSelector.changeMainLabel("You have no servers to run")
		serverSelector.changeServerName("")
		serverSelector.hideButtons()

func runCompute():
	for server in servers:
		if !computeRunning.has(server) and servers[server] != "Broken":
			runServer(server, computeOptions[servers[server]])
				
func addNewServer(newServer):
	servers[newServer] = "Nothing"
	
func spinWheel():
	return await Player.spinWheel()
	
# This function should not stay in here, and should be moved to a computer node
func runServer(server, settings):
	computeRunning[server] = "running"
	await get_tree().create_timer(settings["runTime"]).timeout # leave it up for a sec
	if !server.runServer(settings["complexity"]): # Command to run webserver
		print("ServerBroke")
		# Update the server to run on Broken
		breakServer()
		servers[server] = "Broken"
	else:
		money += settings["makes"]
		UpdateMoneyLabel()
	computeRunning.erase(server)

func UpdateMoneyLabel():
	MoneyLabel.text = "Money: $" + str(money)

func breakServer():
	BreakLabel.text = "A SERVER BROKE!!!"
	await get_tree().create_timer(1).timeout # leave it up for a sec
	BreakLabel.text = ""

func openWorkbench():
	Player.canMove = false
	
	
func collect(item):
	inv.insert(item)
	
