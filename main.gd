extends Node
var creep_scene = preload("res://creep.tscn")
var player_scene = preload("res://player.tscn")

var score = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_score_display()

func start_game() -> void:
	$MobSpawnTimer.start()
	$ScoreTimer.start()

	# Hide the non-important parts of the HUD
	clear_message()
	$HUD/Button.hide()

	score = 0
	spawn_player()

func end_game() -> void:
	$MobSpawnTimer.stop()
	$ScoreTimer.stop()

	show_message("Game over!")

	# Show the start button again so we can restart
	$HUD/Button.show()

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
	player.hit.connect(end_game)
	add_child(player)

func add_score() -> void:
	score += 1

func update_score_display() -> void:
	$HUD/Score.text = "%d" % score

func show_message(message: String) -> void:
	$HUD/Message.text = message

func clear_message() -> void:
	show_message("")