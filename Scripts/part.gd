# Part class
# Carter Horton
# 10-3-2026
# Establishes a class for a single part. If every part 
# has it, it's in here.

class_name part;

# Instance Variables
var partID # [CPU, RAM, DRV, COL, BATTERY]
var partLife 	# Life left of the part
# Calvin mentioned a bag system for inventory
var bagH	 	# hieght of part in bag
var bagW		# width of the part in bag
var associatedSprite
var isBroken 	# Percent chance to break is tied to partLife
var partBreakPoint

func _init(I_partID: String = "ERR", I_partLife: int = 0, I_bagH: int = 1, I_bagW: int = 1,
			I_partBreakPoint: int = 10):
	partID = I_partID
	partLife = I_partLife
	if partLife == 0:
		partLife = randi_range(1,100) # If no part is defined then random
	partBreakPoint = I_partBreakPoint # define when a part should break
	bagH = I_bagH
	bagW = I_bagW
	if partLife > 0:
		isBroken = false
	else:
		print("This should not happen")
		isBroken = true
	print("Created New part")
	print(toString())

func AttachSprite(newSprite):
	associatedSprite = newSprite
	
# Parts drain faster on more complex task
func usePart(Complexity):
	if (!isBroken):
		partLife -= Complexity
		isBroken = (partLife * randf_range(.5,1)) <= partBreakPoint
	
func checkIfBroken():
	# Should put a breaking sound effect in if it breaks
	return isBroken
	
func toString():
	return ("partName: " + partID + " partLife: " + str(partLife) 
	+ " partBreakPoint: " +
	str(partBreakPoint) + " bagH: " + str(bagH) + " bagW: " + str(bagW))
