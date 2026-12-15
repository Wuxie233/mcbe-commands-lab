#{20}execute if entity @e[tag=fm_carrier]
tag @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] add fm_die
scoreboard players set @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] fm_die 0
execute as @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] at @s run tp @s ~ -200 ~
tag @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] remove fm_fox
tag @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] remove fm_deployed
tag @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] remove fm_is_hi
tag @e[type=fox,tag=fm_carrier,scores={fm_age=640..}] remove fm_carrier
tag @e[type=ender_crystal,tag=fm_carrier,scores={fm_age=640..}] add fm_kill_anc
scoreboard players reset @e[tag=fm_kill_anc]
kill @e[tag=fm_kill_anc]
