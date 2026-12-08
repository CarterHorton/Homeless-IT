extends Node2D

@onready var Player = $CharacterBody2D
@onready var TestServer = $Server
@onready var MoneyLabel = $CharacterBody2D/Camera2D/Label
@onready var BreakLabel = $CharacterBody2D/Camera2D/BreakLabel
var money = 0
var servers = {}
# Name, RunTime, Makes, Complexity
var computeOptions = {
		"WebServer": {	
			"runTime": 5,
			"makes":   2,
			"complexity": 3
		},
		"AI": {	
			"runTime": 1,
			"makes":   5,
			"complexity": 8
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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	servers[TestServer] = "AI"
	UpdateMoneyLabel()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	runCompute()

func runCompute():
	for server in servers:
		if !computeRunning.has(server) and servers[server] != "Broken":
			runServer(server, computeOptions[servers[server]])
				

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
