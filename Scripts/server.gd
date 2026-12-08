extends Node2D

var CPU = part.new("CPU", 50)
var RAM = part.new("RAM", 50)
var DRV = part.new("DRV", 50)
var BAT = part.new("BAT", 50)
var COL = part.new("COL", 50)
var parts = [CPU, RAM, DRV, BAT, COL]


# Run compute on this server
func runServer(complexity):
	var isBroken = false
	for p in parts:
		if p.usePart(complexity):
			isBroken = true
	if isBroken:
		return false
	return true
