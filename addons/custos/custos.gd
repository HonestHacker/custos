@tool
extends EditorPlugin


const ICON = preload("res://addons/custos/icons/saveload_system_icon.svg")

func _enter_tree() -> void:
	add_custom_type("Serializable", "Node", preload("res://addons/custos/serializable.gd"), ICON)
	add_custom_type("CustosSaveloadManager", "Node", preload("res://addons/custos/saveload_manager.gd"), ICON)
	add_autoload_singleton("SaveloadManager", "res://addons/custos/saveload_manager.gd")


func _exit_tree() -> void:
	remove_autoload_singleton("SaveloadManager")
	remove_custom_type("Serializable")
	remove_custom_type("CustosSaveloadManager")
