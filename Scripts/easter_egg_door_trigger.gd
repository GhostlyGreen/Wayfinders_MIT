extends Area3D

@export var connected_Nodes: Array[NodePath] = [] #Set nodepaths in inspector
@onready var resolved_Nodes: Array[Node] = [] #Convert to nodes

func _ready():
	for path in connected_Nodes:
		if has_node(path):
			resolved_Nodes.append(get_node(path))

func _on_body_entered(body):
	if body.is_in_group("player"):
		if resolved_Nodes.size() > 0:
			for object in resolved_Nodes:
				object.TurnOff()
		queue_free()
