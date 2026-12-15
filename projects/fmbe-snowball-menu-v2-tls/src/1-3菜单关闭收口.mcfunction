#{0}execute if entity @a[tag=fm_close]
tag @r[tag=fm_close] add fm_c3
execute if entity @a[tag=fm_c3] as @e[type=fox,tag=fm_fox] run scoreboard players operation @s fm_tmp = @s fm_id
execute as @a[tag=fm_c3] run scoreboard players operation @e[type=fox,tag=fm_fox] fm_tmp -= @s fm_id
execute if entity @a[tag=fm_c3] run tag @e[type=fox,tag=fm_fox,scores={fm_tmp=0}] add fm_m3
execute if entity @a[tag=fm_c3] as @e[tag=fm_anchor] run scoreboard players operation @s fm_tmp = @s fm_id
execute as @a[tag=fm_c3] run scoreboard players operation @e[tag=fm_anchor] fm_tmp -= @s fm_id
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_anchor,scores={fm_tmp=0}] add fm_a3
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] add fm_die
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] remove fm_fox
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] remove fm_carrier
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] remove fm_deployed
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] remove fm_is_hi
execute if entity @a[tag=fm_c3] run scoreboard players set @e[tag=fm_m3] fm_die 0
execute if entity @a[tag=fm_c3] as @e[tag=fm_m3] at @s run tp @s ~ -200 ~
execute if entity @a[tag=fm_c3] run tag @e[tag=fm_m3] remove fm_m3
execute if entity @a[tag=fm_c3] run scoreboard players reset @e[tag=fm_a3]
execute if entity @a[tag=fm_c3] run kill @e[tag=fm_a3]
title @a[tag=fm_c3] actionbar §r
tag @a[tag=fm_c3] remove fm_open
tag @a[tag=fm_c3] remove fm_shown
tag @a[tag=fm_c3] remove fm_polled
tag @a[tag=fm_c3] remove fm_stood
tag @a[tag=fm_c3] remove fm_close
tag @a[tag=fm_c3] remove fm_c3
execute unless entity @e[type=player,tag=fm_close] run tag @a[tag=fm_close] remove fm_open
execute unless entity @e[type=player,tag=fm_close] run tag @a[tag=fm_close] remove fm_shown
execute unless entity @e[type=player,tag=fm_close] run tag @a[tag=fm_close] remove fm_polled
execute unless entity @e[type=player,tag=fm_close] run tag @a[tag=fm_close] remove fm_stood
execute unless entity @e[type=player,tag=fm_close] run tag @a[tag=fm_close] remove fm_close
