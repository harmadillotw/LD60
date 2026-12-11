extends Node

const CONTOUR_GAP = 50      # Height gap between contours on map
const HEIGHT_SCALE = 5      # Multiple to convert height map into meters
const ACTIVE_COLOR = Color.GOLDENROD
var current_height_map : Image
var current_display_map : Texture2D
var current_gen_map : Image

var map_configs : Array[MapConfig]      # Array of level/map configs
var gen_map_config : MapConfig          # Current procedurally generated map/config
var current_map : int
var generated_level : bool              # Is the proc generated map being run

var contour_colour : Color

#var color_height = ["#ff0000",
var color_height = ["#96bee1",

"#1aa14a",
"#42af3b",
"#6dbe39",
"#afd755",
"#efee6f",
"#f4e669",
"#f4db5f",
"#f4d156",
"#f4c64c",
"#f3bb45",
"#e8a946",
"#df9a47",
"#d58848",
"#cc7949",
"#bf7458",
"#aa8083",
"#968caa",
"#b3acc1",
"#d0ccd9",
"#efedf2",
"#ffffff"]
