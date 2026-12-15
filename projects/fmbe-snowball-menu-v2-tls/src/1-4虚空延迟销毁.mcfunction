#{4}execute if entity @e[tag=fm_die]
scoreboard players add @e[tag=fm_die] fm_die 1
tag @e[tag=fm_die,scores={fm_die=2..}] add fm_kill_now
scoreboard players reset @e[tag=fm_kill_now]
kill @e[tag=fm_kill_now]
