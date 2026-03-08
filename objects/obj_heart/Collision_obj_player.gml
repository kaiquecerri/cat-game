audio_play_sound(snd_cat_1,1,0, , ,random_range(0.5,1.2))
other.hp += 1
if other.hp > other.hp_max other.hp = other.hp_max
instance_destroy(self)
