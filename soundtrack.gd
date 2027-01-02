extends AudioStreamPlayer2D

var soundtrack_file := AudioStreamPlayer2D.new()
var current_track_path: String = ""

func _ready():
	add_child(soundtrack_file)
	
func play_music(music_stream: String, bus_name: String = "Master") -> void:
	if current_track_path == music_stream and soundtrack_file.playing:
		soundtrack_file.bus = bus_name
		return
	
	current_track_path = music_stream
	soundtrack_file.bus = bus_name
	soundtrack_file.stream = load(music_stream)
	soundtrack_file.play()
	
func stop_music():
	current_track_path = ""
	soundtrack_file.stop()
