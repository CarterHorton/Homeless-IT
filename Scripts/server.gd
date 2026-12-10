

class_name server

var serverName = ""
var CPU = part.new("CPU", 50)
var RAM = part.new("RAM", 50)
var DRV = part.new("DRV", 50)
var BAT = part.new("BAT", 50)
var COL = part.new("COL", 50)
var parts = []

func _init(serverName_I, CPU_I, RAM_I, DRV_I, BAT_I, COL_I) -> void:
	serverName = serverName_I
	CPU = CPU_I
	RAM = RAM_I
	DRV = DRV_I
	BAT = BAT_I
	COL = COL_I
	parts.append(CPU)
	parts.append(RAM)
	parts.append(DRV)
	parts.append(BAT)
	parts.append(COL)


# Run compute on this server
func runServer(complexity):
	var isBroken = false
	for p in parts:
		if p.usePart(complexity):
			isBroken = true
	if isBroken:
		return false
	return true

func name():
	return serverName
