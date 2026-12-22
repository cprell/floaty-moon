extends Node

@warning_ignore_start("unused_signal")

signal gate_passed
signal score_increased
signal time_increased
signal difficulty_increased

var score: int = 0
var score_bonus: int = 0
var time: int = 0

const START_SPEED := 120.0
var obstacle_speed := START_SPEED

@warning_ignore_restore("unused_signal")