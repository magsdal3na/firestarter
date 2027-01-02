extends Node

signal MUSIC_VOLUME_UPDATED(new_value)
signal AMBIANCE_VOLUME_UPDATED(new_value)

enum AudioBusChannels { Master, Music, Ambiance }

var music_volume = 1.0:
	set(value):
		if (music_volume != value):
			music_volume = value
			setBusVolume(AudioBusChannels.Music, music_volume)

var ambiance_volume = 1.0:
	set(value):
		if (ambiance_volume != value):
			ambiance_volume = value
			setBusVolume(AudioBusChannels.Ambiance, ambiance_volume)

func setBusVolume(bus, value):
	var volume_db = -72.0 - (-72.0 * value)
	AudioServer.set_bus_volume_db(bus, volume_db)
