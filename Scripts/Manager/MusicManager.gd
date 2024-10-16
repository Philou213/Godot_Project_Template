extends Node
class_name MusicManager

@export var crossfade_time: float = 2.0

var _isFirstAudioStreamPlayerPlaying: bool = false
@onready var _firstAudioStreamPlayer: AudioStreamPlayer = $AudioStreamPlayer
@onready var _secondAudioStreamPlayer: AudioStreamPlayer = $AudioStreamPlayer2
var _allStreamPlayers: Array[AudioStreamPlayer] = []

func _ready():
	_allStreamPlayers = [_firstAudioStreamPlayer, _secondAudioStreamPlayer]

func play_music(new_music_name : String) -> void:
	#Load the music stream
	var new_music_stream = load(new_music_name)
	
	#Checj if music stream exists
	if (new_music_stream == null):
		print(new_music_name + " does not exist")
		return 
	
	#Check if it is not already playing
	_crossfade(new_music_stream)
		
func stop_music() -> void:
	for streamPlayer in _allStreamPlayers:
		streamPlayer.stop()
	_isFirstAudioStreamPlayerPlaying = false
	
func _crossfade(new_music_stream) -> void:
	var tween = create_tween()
	if not _isFirstAudioStreamPlayerPlaying:
		# Crossfade to first streamPlayer
		_firstAudioStreamPlayer.stream = new_music_stream
		_firstAudioStreamPlayer.volume_db = -80  # Start at minimum volume
		_firstAudioStreamPlayer.play()
		tween.tween_property(_secondAudioStreamPlayer,"volume_db",-80, crossfade_time)
		tween.tween_property(_firstAudioStreamPlayer,"volume_db",0, crossfade_time)
		#_secondAudioStreamPlayer.stop()
		_isFirstAudioStreamPlayerPlaying = true
	else:
		# Crossfade to second streamPlayer
		_secondAudioStreamPlayer.stream = new_music_stream
		_secondAudioStreamPlayer.volume_db = -80  # Start at minimum volume
		_secondAudioStreamPlayer.play()
		tween.tween_property(_firstAudioStreamPlayer,"volume_db",-80, crossfade_time)
		tween.tween_property(_secondAudioStreamPlayer,"volume_db",0, crossfade_time)
		#_firstAudioStreamPlayer.stop()
		_isFirstAudioStreamPlayerPlaying = false
