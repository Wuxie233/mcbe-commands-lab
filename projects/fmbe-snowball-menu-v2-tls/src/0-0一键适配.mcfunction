#{20}scoreboard objectives add fm_ch dummy
scoreboard objectives add fm_id dummy "雪球菜单会话ID"
scoreboard objectives add fm_slot dummy "雪球菜单槽位"
scoreboard objectives add fm_prev dummy "雪球菜单上帧槽位"
scoreboard objectives add fm_age dummy "雪球菜单寿命"
scoreboard objectives add fm_die dummy "雪球菜单虚空销毁"
scoreboard objectives add fm_tmp dummy "雪球菜单临时配对"
scoreboard objectives add fm_alive dummy "雪球菜单存活检测"
scoreboard objectives add fm_ab dummy "雪球菜单动作栏刷新"
scoreboard players add fm_next fm_id 0
scoreboard players set fm_inited fm_id 1
tellraw @a {"rawtext":[{"text":"§b[V2·TLS] §f扔雪球打开菜单，再扔关闭"}]}
