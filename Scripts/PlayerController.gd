extends Node2D

@onready var Player = $CharacterBody2D
var money = 0
var servers = {}
var computeOptions = ["WebServer"] # Options the servers can run
var computeRunning = {} # Where we track if a computer is running

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	servers["Server1"] = computeOptions[0]
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	runCompute()

func runCompute():
	# Check for non-broken computers 
	# Look at compute options
	# run those compute options
	for server in servers:
		if !computeRunning.has(server):
			match servers[server]:
				"WebServer":
					# Set the compute to running the servers run request
					computeRunning[server] = servers[server]
					runWebServer(server)
				

func spinWheel():
	return await Player.spinWheel()
	
# This function should not stay in here, and should be moved to a computer node
func runWebServer(server):
	const webServerRunTime = 3
	await get_tree().create_timer(webServerRunTime).timeout # leave it up for a sec
	print("WebServer Ran") # Command to run webserver
	computeRunning.erase(server)
