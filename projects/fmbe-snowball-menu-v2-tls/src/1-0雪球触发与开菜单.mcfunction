#{0}execute unless score #fm_snowball lab_mute matches 1 if entity @e[type=snowball]
execute as @e[type=snowball,tag=!fm_ball] at @s run tp @s ~ ~ ~
scoreboard players set fm_mod fm_ch 8
tag @a[tag=fm_c0] remove fm_c0
tag @a[tag=fm_init] remove fm_init
tag @e[type=snowball,tag=fm_ball] remove fm_ball
tag @e[type=snowball,tag=!fm_ball,c=1] add fm_ball
execute at @e[type=snowball,tag=fm_ball] run tag @p[r=4.5] add fm_c0
tag @a[tag=fm_c0,tag=fm_open] add fm_close
tag @a[tag=fm_c0,tag=!fm_open] add fm_init
execute as @a[tag=fm_c0,m=!c] run give @s snowball 1
kill @e[type=snowball,tag=fm_ball]
execute if entity @a[tag=fm_init] run scoreboard players add fm_next fm_id 1
execute as @a[tag=fm_init] run scoreboard players operation @s fm_id = fm_next fm_id
execute as @a[tag=fm_init] run scoreboard players operation @s fm_ch = @s fm_id
execute as @a[tag=fm_init] run scoreboard players operation @s fm_ch %= fm_mod fm_ch
scoreboard players set @a[tag=fm_init] fm_age 0
scoreboard players set @a[tag=fm_init] fm_slot 0
scoreboard players set @a[tag=fm_init] fm_prev -1
scoreboard players set @a[tag=fm_init] fm_ab 0
tag @a[tag=fm_init] add fm_open
tag @a[tag=fm_init] remove fm_shown
tag @a[tag=fm_init] remove fm_polled
tag @a[tag=fm_init] remove fm_stood
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon ender_crystal ~ ~80 ~ ~ 0
execute as @a[tag=fm_init] at @s positioned ~ ~80 ~ run tag @e[type=ender_crystal,tag=!fm_anchor,r=0.05,c=1] add fm_new_anc
execute as @e[tag=fm_new_anc] run scoreboard players operation @s fm_id = fm_next fm_id
scoreboard players set @e[tag=fm_new_anc] fm_age 0
scoreboard players set @e[tag=fm_new_anc] fm_tmp -1
tag @e[tag=fm_new_anc] add fm_anchor
tag @e[tag=fm_new_anc] add fm_carrier
tag @e[tag=fm_new_anc] remove fm_new_anc
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^1.81 ^1.6 ^1.87 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^1.81 ^1.6 ^1.87 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 1
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 bookshelf 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^0.97 ^1.6 ^2.41 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^0.97 ^1.6 ^2.41 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 2
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 crying_obsidian 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^0 ^1.6 ^2.6 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^0 ^1.6 ^2.6 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 3
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 emerald_block 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^-0.97 ^1.6 ^2.41 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^-0.97 ^1.6 ^2.41 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 4
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 lodestone 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^-1.81 ^1.6 ^1.87 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^-1.81 ^1.6 ^1.87 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 5
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 smithing_table 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @e[tag=fm_init_fox,tag=!fm_deployed] run scoreboard players operation @s fm_id = fm_next fm_id
tag @e[tag=fm_init_fox] add fm_deployed
tag @a[tag=fm_init] remove fm_init
tag @a[tag=fm_c0] remove fm_c0
# 第二颗球独立发号，更多雪球留到下一刻
tag @e[type=snowball,tag=!fm_ball,c=1] add fm_ball
execute at @e[type=snowball,tag=fm_ball] run tag @p[r=4.5] add fm_c0
tag @a[tag=fm_c0,tag=fm_open] add fm_close
tag @a[tag=fm_c0,tag=!fm_open] add fm_init
execute as @a[tag=fm_c0,m=!c] run give @s snowball 1
kill @e[type=snowball,tag=fm_ball]
execute if entity @a[tag=fm_init] run scoreboard players add fm_next fm_id 1
execute as @a[tag=fm_init] run scoreboard players operation @s fm_id = fm_next fm_id
execute as @a[tag=fm_init] run scoreboard players operation @s fm_ch = @s fm_id
execute as @a[tag=fm_init] run scoreboard players operation @s fm_ch %= fm_mod fm_ch
scoreboard players set @a[tag=fm_init] fm_age 0
scoreboard players set @a[tag=fm_init] fm_slot 0
scoreboard players set @a[tag=fm_init] fm_prev -1
scoreboard players set @a[tag=fm_init] fm_ab 0
tag @a[tag=fm_init] add fm_open
tag @a[tag=fm_init] remove fm_shown
tag @a[tag=fm_init] remove fm_polled
tag @a[tag=fm_init] remove fm_stood
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon ender_crystal ~ ~80 ~ ~ 0
execute as @a[tag=fm_init] at @s positioned ~ ~80 ~ run tag @e[type=ender_crystal,tag=!fm_anchor,r=0.05,c=1] add fm_new_anc
execute as @e[tag=fm_new_anc] run scoreboard players operation @s fm_id = fm_next fm_id
scoreboard players set @e[tag=fm_new_anc] fm_age 0
scoreboard players set @e[tag=fm_new_anc] fm_tmp -1
tag @e[tag=fm_new_anc] add fm_anchor
tag @e[tag=fm_new_anc] add fm_carrier
tag @e[tag=fm_new_anc] remove fm_new_anc
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^1.81 ^1.6 ^1.87 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^1.81 ^1.6 ^1.87 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 1
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 bookshelf 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^0.97 ^1.6 ^2.41 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^0.97 ^1.6 ^2.41 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 2
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 crying_obsidian 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^0 ^1.6 ^2.6 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^0 ^1.6 ^2.6 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 3
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 emerald_block 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^-0.97 ^1.6 ^2.41 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^-0.97 ^1.6 ^2.41 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 4
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 lodestone 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @a[tag=fm_init] at @s rotated ~ 0 run summon fox ^-1.81 ^1.6 ^1.87 0 0 minecraft:ageable_grow_up
execute as @a[tag=fm_init] at @s rotated ~ 0 positioned ^-1.81 ^1.6 ^1.87 run tag @e[type=fox,tag=!fm_fox,r=0.05,c=1] add fm_new
scoreboard players set @e[tag=fm_new] fm_slot 5
replaceitem entity @e[tag=fm_new] slot.weapon.mainhand 0 smithing_table 1 0 {"minecraft:item_lock":{"mode":"lock_in_slot"},"minecraft:keep_on_death":{}}
tag @e[tag=fm_new] add fm_init_fox
tag @e[tag=fm_new] add fm_fox
tag @e[tag=fm_new] remove fm_new
execute as @e[tag=fm_init_fox,tag=!fm_deployed] run scoreboard players operation @s fm_id = fm_next fm_id
tag @e[tag=fm_init_fox] add fm_deployed
tag @a[tag=fm_init] remove fm_init
tag @a[tag=fm_c0] remove fm_c0
execute as @e[tag=fm_init_fox] run scoreboard players operation @s fm_ch = @s fm_id
execute as @e[tag=fm_init_fox] run scoreboard players operation @s fm_ch %= fm_mod fm_ch
scoreboard players set @e[tag=fm_init_fox] fm_age 0
scoreboard players set @e[tag=fm_init_fox] fm_tmp -1
tag @e[tag=fm_init_fox] add fm_carrier
# 两批已分别绑定 ID，统一施加效果
effect @e[tag=fm_init_fox] invisibility 1000000 0 true
effect @e[tag=fm_init_fox] resistance 1000000 255 true
effect @e[tag=fm_init_fox] water_breathing 1000000 0 true
effect @e[tag=fm_init_fox] fire_resistance 1000000 0 true
effect @e[tag=fm_init_fox] slow_falling 1000000 0 true
effect @e[tag=fm_init_fox] slowness 1000000 255 true
event entity @e[tag=fm_init_fox] minecraft:fox_configure_day
tag @e[tag=fm_init_fox] remove fm_init_fox
