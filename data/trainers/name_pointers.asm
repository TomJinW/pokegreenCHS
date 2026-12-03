TrainerNamePointers:
; These are shortened variants of some trainer class names, used for trainers' defeat speeches.
; If no short name exists, points to the full opponent's name stored in wTrainerName.
; CHS: pokeredCHS's: a short name only where the Chinese class name is long
	table_width 2
	dw .YoungsterName
	dw .BugCatcherName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw .JrTrainerFName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw .BurglarName
	dw .EngineerName
	dw .UnusedJugglerName
	dw wTrainerName
	dw .SwimmerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw .PsychicName
	dw .RockerName
	dw .JugglerName
	dw wTrainerName
	dw wTrainerName
	dw .BlackbeltName
	dw wTrainerName
	dw .ProfOakName
	dw wTrainerName
	dw .ScientistName
	dw wTrainerName
	dw .RocketName
	dw .CooltrainerMName
	dw .CooltrainerFName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	dw wTrainerName
	assert_table_length NUM_TRAINERS

.YoungsterName:      db "短裤@"
.BugCatcherName:     db "捕虫@"
.JrTrainerFName:     db "女童军@"
.BurglarName:        db "打劫者@"
.EngineerName:       db "大叔@"
.UnusedJugglerName:  db "杂耍@"
.SwimmerName:        db "泳裤@"
.PsychicName:        db "超能力@"
.RockerName:         db "摇滚团@"
.JugglerName:        db "杂耍@"
.BlackbeltName:      db "空手道@"
.ProfOakName:        db "大木@"
.ScientistName:      db "研究员@"
.RocketName:         db "队员@"
.CooltrainerMName:   db "精英♂@"
.CooltrainerFName:   db "精英♀@"
