extends Node
var creep_scene = preload("res://creep.tscn")
var player_scene = preload("res://player.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_game() -> void:
	$MobSpawnTimer.start()
	spawn_player()

func spawn_mob() -> void:
	# Get a random spawn position
	var spawn_point: PathFollow2D = $MobSpawnPath/MobSpawner
	spawn_point.progress_ratio = randf()

	# Create a new instance of Creep
	var new_creep: RigidBody2D = creep_scene.instantiate()
	new_creep.position = spawn_point.position

	# Set the rotation perpendicular to our spawn point
	var creep_rotation = spawn_point.rotation + PI / 2
	new_creep.rotation = creep_rotation

	# Add velocity
	var creep_velocity = Vector2(250, 0)
	new_creep.linear_velocity = creep_velocity.rotated(creep_rotation)

	# Add to the game world
	add_child(new_creep)

func spawn_player() -> void:
	var player = player_scene.instantiate()
	player.position = $PlayerSpawn.position
	add_child(player)