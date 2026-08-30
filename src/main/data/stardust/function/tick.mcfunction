# Enter the function code here


#Add regen effect
execute as @a[scores={rightclick=1.., effectCooldown=-1}] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[custom_data={effect:"regen"},item_name= "Regen ring"] run effect give @s minecraft:regeneration
execute as @a[scores={rightclick=1.., effectCooldown=-1}] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[custom_data={effect:"regen"},item_name= "Regen ring"] run scoreboard players set @s effectCooldown 1350

execute as @a[scores={rightclick=1.., effectCooldown=-1}] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[custom_data={effect:"luck"},item_name= "Luck ring"] run effect give @s minecraft:luck
execute as @a[scores={rightclick=1.., effectCooldown=-1}] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[custom_data={effect:"luck"},item_name= "Luck ring"] run scoreboard players set @s effectCooldown 1350


#Lower cooldown
execute as @a[scores={effectCooldown=1..}] run scoreboard players remove @s effectCooldown 1




#Calculate in seconds
execute as @a[scores={effectCooldown=0..}] run scoreboard players set @s effectSeconds 20
execute as @a[scores={effectCooldown=0..}] run scoreboard players operation @s effectSeconds = @s effectCooldown
execute as @a[scores={effectCooldown=0..}] run scoreboard players operation @s effectSeconds /= #20 dummy

#Display cooldown text
execute as @a[scores={effectCooldown=1..}] run title @s actionbar [{"text":"Cooldown: ","color":"red"},{"score":{"name":"@s","objective":"effectSeconds"}},{"text":"s","color":"red"}]
execute as @a[scores={effectCooldown=0}] run title @s actionbar [{"text":"Cooldown: ","color":"red"},{"score":{"name":"@s","objective":"effectCooldown"}}]
execute as @a[scores={effectCooldown=0}] run scoreboard players set @s effectCooldown -1

say tick


#Reset right click
scoreboard players set @a rightclick 0