extends Node


# Converts linear sRGB to Oklab color space
func srgb_to_oklab(c: Color) -> Vector3:
	var l: float = 0.4122214708 * c.r + 0.5363325363 * c.g + 0.0514459929 * c.b
	var m: float = 0.2119034982 * c.r + 0.6806995451 * c.g + 0.1073969566 * c.b
	var s: float = 0.0883024619 * c.r + 0.2817188376 * c.g + 0.6302613616 * c.b
	
	var l_: float = pow(l, 1.0 / 3.0)
	var m_: float = pow(m, 1.0 / 3.0)
	var s_: float = pow(s, 1.0 / 3.0)
	
	return Vector3(
		0.2104542553 * l_ + 0.7936177850 * m_ - 0.0040720468 * s_,
		1.9779984951 * l_ - 2.4285922050 * m_ + 0.4505937099 * s_,
		0.0259040371 * l_ + 0.7827717662 * m_ - 0.8086757660 * s_
	)


# Converts Oklab color space back to linear sRGB
func oklab_to_srgb(c: Vector3) -> Color:
	var l_: float = c.x + 0.3963377774 * c.y + 0.2158037573 * c.z
	var m_: float = c.x - 0.1055613458 * c.y - 0.0638541728 * c.z
	var s_: float = c.x - 0.0894841775 * c.y - 1.2914855480 * c.z
	
	var l : float= l_ * l_ * l_
	var m : float= m_ * m_ * m_
	var s : float= s_ * s_ * s_
	
	return Color(
		+4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
		-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
		-0.0041960863 * l - 0.7034186147 * m + 1.7076246479 * s
	)
