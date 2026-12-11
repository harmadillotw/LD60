shader_type canvas_item;
uniform vec4 outline_color : source_color; //= vec4(0.0,0.0,0.0,1.0);
uniform bool contour_pixel = true;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	if (contour_pixel){
		vec2 pixel_size = 1.0 / vec2(textureSize(TEXTURE, 0));
		vec4 base = texture(TEXTURE, UV);
	    for(int y = -1; y <= 1; y++)
	    for(int x = -1; x <= 1; x++)
	    {
	        vec2 pixel_off = vec2(float(x), float(y));
	        vec4 tex = texture(TEXTURE, UV + pixel_off * pixel_size);
	        if(tex.rgba != base.rgba)
	        {
	            COLOR = outline_color;//vec4(0.0, 0.0, 0.0, 1.0);
	            break;
	        }
	    }
	}
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
