extends Panel



func _on_main_tab_container_tab_changed(tab: int) -> void:
	if tab == 0:
		%BackgroungBlur.visible = false
	else:
		%BackgroungBlur.visible = true
