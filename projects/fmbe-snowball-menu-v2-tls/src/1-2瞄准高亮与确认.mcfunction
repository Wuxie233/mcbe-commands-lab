#{0}execute if entity @e[type=player,tag=fm_open,tag=fm_shown]
execute unless entity @e[type=player,tag=fm_open,tag=fm_shown,tag=!fm_polled] run tag @a[tag=fm_open] remove fm_polled
tag @r[tag=fm_open,tag=fm_shown,scores={fm_alive=1},tag=!fm_polled] add fm_c2
execute if entity @a[tag=fm_c2] as @e[type=fox,tag=fm_deployed] run scoreboard players operation @s fm_tmp = @s fm_id
execute as @a[tag=fm_c2] run scoreboard players operation @e[type=fox,tag=fm_deployed] fm_tmp -= @s fm_id
execute if entity @a[tag=fm_c2] run tag @e[type=fox,tag=fm_deployed,scores={fm_tmp=0}] add fm_m2
execute if entity @a[tag=fm_c2] as @e[tag=fm_anchor] run scoreboard players operation @s fm_tmp = @s fm_id
execute as @a[tag=fm_c2] run scoreboard players operation @e[tag=fm_anchor] fm_tmp -= @s fm_id
execute if entity @a[tag=fm_c2] run tag @e[tag=fm_anchor,scores={fm_tmp=0}] add fm_a2
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] run tp @e[tag=fm_m2,scores={fm_slot=1}] ^1.81 ^-78.4 ^1.87
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] run tp @e[tag=fm_m2,scores={fm_slot=2}] ^0.97 ^-78.4 ^2.41
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] run tp @e[tag=fm_m2,scores={fm_slot=3}] ^0 ^-78.4 ^2.60
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] run tp @e[tag=fm_m2,scores={fm_slot=4}] ^-0.97 ^-78.4 ^2.41
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] run tp @e[tag=fm_m2,scores={fm_slot=5}] ^-1.81 ^-78.4 ^1.87
scoreboard players set @a[tag=fm_c2] fm_slot 0
execute as @a[tag=fm_c2] at @s anchored eyes positioned ^ ^ ^2.6 run tag @e[tag=fm_m2,r=0.65,c=1] add fm_want_hi
execute as @a[tag=fm_c2] if entity @e[tag=fm_want_hi] run scoreboard players operation @s fm_slot = @e[tag=fm_want_hi,c=1] fm_slot
execute if entity @a[tag=fm_c2] run playanimation @e[tag=fm_m2,tag=fm_want_hi,tag=!fm_is_hi] animation.player.bob _ 0 "1" fm_lo
execute if entity @a[tag=fm_c2] run playanimation @e[tag=fm_m2,tag=fm_want_hi,tag=!fm_is_hi] animation.player.attack.positions _ 0 "v.tgt_s=0.80;v.tgt_y=0.18;0;" fm_hi
execute if entity @a[tag=fm_c2] run tag @e[tag=fm_m2,tag=fm_want_hi,tag=!fm_is_hi] add fm_is_hi
execute if entity @a[tag=fm_c2] run playanimation @e[tag=fm_m2,tag=!fm_want_hi,tag=fm_is_hi] animation.player.bob _ 0 "1" fm_hi
execute if entity @a[tag=fm_c2] run playanimation @e[tag=fm_m2,tag=!fm_want_hi,tag=fm_is_hi] animation.player.attack.positions _ 0 "v.tgt_s=0.55;v.tgt_y=0;0;" fm_lo
execute if entity @a[tag=fm_c2] run tag @e[tag=fm_m2,tag=!fm_want_hi,tag=fm_is_hi] remove fm_is_hi
scoreboard players add @a[tag=fm_c2] fm_ab 1
execute as @a[tag=fm_c2] unless score @s fm_slot = @s fm_prev run tag @s add fm_chg
tag @a[tag=fm_c2,scores={fm_ab=40..}] add fm_ab_ref
tag @a[tag=fm_chg] add fm_ab_ref
title @a[tag=fm_ab_ref,scores={fm_slot=0}] actionbar §bV2·TLS §7转头瞄准选项 · 潜行确认
title @a[tag=fm_ab_ref,scores={fm_slot=1}] actionbar §bV2·TLS §f[ §b查询数据 §f]  §7潜行确认
title @a[tag=fm_ab_ref,scores={fm_slot=2}] actionbar §bV2·TLS §f[ §d返回重生点 §f]  §7潜行确认
title @a[tag=fm_ab_ref,scores={fm_slot=3}] actionbar §bV2·TLS §f[ §a签到奖励 §f]  §7潜行确认
title @a[tag=fm_ab_ref,scores={fm_slot=4}] actionbar §bV2·TLS §f[ §e设置传送点 §f]  §7潜行确认
title @a[tag=fm_ab_ref,scores={fm_slot=5}] actionbar §bV2·TLS §f[ §6专属空间 §f]  §7潜行确认
execute as @a[tag=fm_chg,scores={fm_slot=1..5}] at @s run playsound note.hat @s ~ ~ ~ 0.6 1.5
execute as @a[tag=fm_chg] run scoreboard players operation @s fm_prev = @s fm_slot
scoreboard players set @a[tag=fm_ab_ref] fm_ab 0
tag @a[tag=fm_chg] remove fm_chg
tag @a[tag=fm_ab_ref] remove fm_ab_ref
execute as @a[tag=fm_c2,tag=!fm_stood] at @s if entity @s[y=~1.51,dx=0,dy=0,dz=0] run tag @s add fm_stood
execute as @a[tag=fm_c2,tag=fm_stood,scores={fm_age=8..,fm_slot=1..5}] at @s unless entity @s[y=~1.51,dx=0,dy=0,dz=0] if entity @s[y=~1.49,dx=0,dy=0,dz=0] run tag @s add fm_confirm
tellraw @a[tag=fm_confirm,scores={fm_slot=1}] {"rawtext":[{"text":"§b[V2·TLS] §f已选择：§b查询数据"}]}
tellraw @a[tag=fm_confirm,scores={fm_slot=2}] {"rawtext":[{"text":"§b[V2·TLS] §f已选择：§d返回重生点"}]}
tellraw @a[tag=fm_confirm,scores={fm_slot=3}] {"rawtext":[{"text":"§b[V2·TLS] §f已选择：§a签到奖励"}]}
tellraw @a[tag=fm_confirm,scores={fm_slot=4}] {"rawtext":[{"text":"§b[V2·TLS] §f已选择：§e设置传送点"}]}
tellraw @a[tag=fm_confirm,scores={fm_slot=5}] {"rawtext":[{"text":"§b[V2·TLS] §f已选择：§6专属空间"}]}
execute as @a[tag=fm_confirm] at @s run playsound random.orb @s ~ ~ ~ 0.8 1.2
tag @a[tag=fm_confirm] add fm_close
tag @a[tag=fm_confirm] remove fm_confirm
execute as @a[tag=fm_c2] unless entity @e[tag=fm_a2] run tag @s add fm_close
execute if entity @a[tag=fm_c2] at @e[tag=fm_a2] positioned ~ ~-80 ~ unless entity @a[tag=fm_c2,r=4.2] run tag @a[tag=fm_c2] add fm_close
scoreboard players set @e[tag=fm_m2] fm_tmp -1
scoreboard players set @e[tag=fm_a2] fm_tmp -1
tag @a[tag=fm_c2] add fm_polled
tag @e[tag=fm_want_hi] remove fm_want_hi
tag @e[tag=fm_m2] remove fm_m2
tag @e[tag=fm_a2] remove fm_a2
tag @a[tag=fm_c2] remove fm_c2
