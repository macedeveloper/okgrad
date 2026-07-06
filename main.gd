extends Control


@export var canvas: CanvasItem


"""
TODO:
- copy image to clipboard
- window scaling
- disable "Godot Game Engine" loader
- add to my main website

- make sliders draggable
- download image
- place user's own dots

"""


func _ready() -> void:
	#var a := Color("ed44bcff")
	#print("a = ", a)
	#var a_ok = OkColor.srgb_to_oklab(a)
	#print("a (ok) = ", a_ok)
	#var a_back = OkColor.oklab_to_srgb(a_ok)
	#print("a (to ok and to srgb) = ", a_back)
	
	$VersionText.text = " v" + ProjectSettings.get_setting("application/config/version")
	
	_on_slider_margin_value_changed()


func smooth_clamp(x: float, a := 0.0, b := 1.0, c := 1/12.) -> float:
	c *= abs(b-a)
	var m = (x+b)/2 - sqrt((x-b)**2+c)/2
	var y = (m+a)/2 + sqrt((m-a)**2+c)/2
	return y


func interpolate_srgb(c1: Color, c2: Color, x: float) -> Color:
	x = clamp(x, 0, 1)
	var c3: Color = lerp(c1, c2, x)
	return c3


func interpolate_oklab(c1: Color, c2: Color, x: float) -> Color:
	x = clamp(x, 0, 1)
	var o1 := OkColor.srgb_to_oklab(c1)
	var o2 := OkColor.srgb_to_oklab(c2)
	
	var o3: Vector3 = lerp(o1, o2, x)
	var c3 := OkColor.oklab_to_srgb(o3)
	
	return c3


func render(c1=Color("ffffffff"), c2=Color("000000ff"), width=512, height=512, resolution_x=1, resolution_y=513):
	for x in range(0, width, resolution_x):
		for y in range(0, height, resolution_y):
			var d: float
			if $CheckSmoothmax.button_pressed:
				d = sqrt(2) * $SliderMargin.value * (float(x)/width - 0.5) + 0.5
				d = smooth_clamp(d, 0, 0.992248, 1/32.)
			else:
				d = $SliderMargin.value * ((float(x)/width)-0.5) + 0.5
			
			var c: Color
			if $CheckOklab.button_pressed:
				c = interpolate_oklab(c1, c2, d)
			else:
				c = interpolate_srgb(c1, c2, d)
			
			if $CheckFixBanding.button_pressed:
				var fb = randf_range(-1, 1) / (256*3)
				c.r += fb
				c.g += fb
				c.b += fb
			
			canvas.draw_rect(Rect2(x, y, min(resolution_x, width), min(resolution_y, height)), c)


func _on_canvas_draw() -> void:
	var _canvas_parent = canvas.get_parent()
	#var target_size: int = min(canvas_parent.size.x, canvas_parent.size.y)
	#target_size = 256
	#canvas.custom_minimum_size = Vector2(target_size, target_size)
	
	#render(Color("#35b3ee"), Color("#eb3379"), canvas.size.y, 10)
	render($ColorPicker.color, $ColorPicker2.color, canvas.size.y)


func _options_changed(a) -> void:
	canvas.queue_redraw()


func _on_slider_margin_value_changed(v = null) -> void:
	var grad_margins: Array[float] = [(-1/$SliderMargin.value + 1) / 2, (1/$SliderMargin.value + 1) / 2]
	$MarginArrow.position.x = lerp(72, 584, grad_margins[0])
	$MarginArrow2.position.x = lerp(72, 584, grad_margins[1])


func _on_open_macedev_pressed() -> void:
	OS.shell_open("https://macestudios.ru/")


func _on_button_mouse_entered() -> void:
	$OpenMaceDev/ColorRect.visible = true


func _on_button_mouse_exited() -> void:
	$OpenMaceDev/ColorRect.visible = false
