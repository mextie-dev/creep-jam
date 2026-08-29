extends CharacterBody3D

@export var speed = 5.0
@export var mouse_sensitivity = 0.5

@onready var head: Node3D = $Head
@onready var pause_menu: CanvasLayer = $Head/PauseMenu

@onready var foot_step_cast: RayCast3D = $FootStepCast
@onready var footstep_manager: FootstepManager = $FootstepManager
@onready var blackout: MeshInstance3D = $Head/Blackout

@onready var interact_cast: RayCast3D = $Head/InteractCast

@export var step_interval: float = 0.4

@export var inventory : Inventory


@onready var door_close: AudioStreamPlayer = $DoorClose
@onready var item_pickup_sound: AudioStreamPlayer = $ItemPickupSound

@onready var music: AudioStreamPlayer = $Music
@onready var ambience: AudioStreamPlayer = $Ambience

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var started := false

var step_timer := 0.0

var in_inventory := true

func _ready():
	PlayerRef.player = self
	
	
	
	
	pause_menu.hide()
	
	

func start():
	started = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	in_inventory = false
	animation_player.play("show_hints")

func _input(event):
	if event.is_action_pressed("ui_cancel"): 
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if !in_inventory:
		if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotation_degrees.y -= event.relative.x * mouse_sensitivity
			#head.rotation_degrees.x -= event.relative.y * mouse_sensitivity
			# clamp vertical rotation
			#head.rotation_degrees.x = clamp(head.rotation_degrees.x, -90, 90)
	
	if Input.is_action_just_pressed("inventory"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		pause_menu.show()
		
		if in_inventory:
			pause_menu.close_inv()
			in_inventory = false
		else:
			pause_menu.open_inv()
			in_inventory = true
		print (in_inventory)
	
	if Input.is_action_just_pressed("interact"):
		if !in_inventory:
			var c_hitting = interact_cast.get_collider()
			if c_hitting:
				pickup_item(c_hitting)
				
				if c_hitting.is_in_group("door"):
					c_hitting = c_hitting.get_parent()
					c_hitting.open()

func change_room(door):
	pass
	

func do_blackout():
	blackout.visible = !blackout.visible
	music.playing = !music.playing
	ambience.playing = !ambience.playing


func _physics_process(delta: float) -> void:
	mouse_sensitivity = Settings.mouse_sensitivity
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	var moving := Vector2(velocity.x, velocity.z).length() > 0.5 and is_on_floor()
	if moving:
		step_timer -= delta
		if step_timer <= 0.0 and foot_step_cast.is_colliding():
			footstep_manager.play_footstep(foot_step_cast.get_collider(), foot_step_cast.get_collision_point())
			step_timer = step_interval
	else:
		step_timer = 0.0
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	if !in_inventory:
		move_and_slide()

func pickup_item(collider):
	if collider.is_in_group("item"):
		print("hits")
		collider = collider.get_parent()
		if inventory.check_space():
			print("hits2")
			inventory.add_item(collider.data)
			collider.queue_free()
			item_pickup_sound.play()
