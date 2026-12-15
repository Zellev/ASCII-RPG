@echo off
:: =====================================================
:: ENEMY DEFINITIONS (OVERWORLD + CAVE + DARK MOUNTAINS + BOSS)
:: SFX Convention: audio\sfx\enemies\<key>_intro.wav / _atk.wav / _die.wav
:: =====================================================

:: 1. Slime (Overworld) [SFX key: slime]
set slimeName=Slime
set slimeSprite=(_゜_゜_)
set slimeHP=20
set slimeATK=4
set slimeGoldMin=2
set slimeGoldMax=10
set slimeXP=8

:: 2. Goblin (Overworld) [SFX key: goblin]
set goblinName=Goblin
set goblinSprite=ヽ(｀Д´)ﾉ
set goblinHP=35
set goblinATK=8
set goblinGoldMin=10
set goblinGoldMax=28
set goblinXP=14

:: 3. Forest Wolf (Overworld) [SFX key: wolf]
set wolfName=Dire Wolf
set wolfSprite=/ᐠ - ˕ -マ
set wolfHP=28
set wolfATK=7
set wolfGoldMin=6
set wolfGoldMax=18
set wolfXP=11

:: 4. Wild Boar (Overworld - New) [SFX key: boar]
set boarName=Wild Boar
set boarSprite= {[｀(oo)´]}
set boarHP=24
set boarATK=6
set boarGoldMin=5
set boarGoldMax=14
set boarXP=10

:: 5. Cave Bat (Echoing Caverns) [SFX key: bat]
set batName=Cave Bat
set batSprite=/\(°w°)/\
set batHP=32
set batATK=9
set batGoldMin=12
set batGoldMax=25
set batXP=16

:: 6. Rock Crawler (Echoing Caverns) [SFX key: crawler]
set crawlerName=Rock Crawler
set crawlerSprite=く(ఠ_ఠ)っ
set crawlerHP=45
set crawlerATK=11
set crawlerGoldMin=16
set crawlerGoldMax=34
set crawlerXP=22

:: 7. Crystal Spider (Echoing Caverns) [SFX key: spider]
set spiderName=Crystal Spider
set spiderSprite=/╲/\( •̀ ω •́ )/\╱\
set spiderHP=40
set spiderATK=13
set spiderGoldMin=20
set spiderGoldMax=42
set spiderXP=25

:: 8. Spore Lurker (Echoing Caverns - New) [SFX key: fungus]
set fungusName=Spore Lurker
set fungusSprite=◉_◉♨
set fungusHP=36
set fungusATK=10
set fungusGoldMin=14
set fungusGoldMax=30
set fungusXP=19

:: 9. Stone Golem (Dark Mountains) [SFX key: golem]
set golemName=Stone Golem
set golemSprite=[╬ಠ益ಠ╬]
set golemHP=65
set golemATK=13
set golemGoldMin=25
set golemGoldMax=55
set golemXP=34

:: 10. Shadow Wraith (Dark Mountains) [SFX key: wraith]
set wraithName=Shadow Wraith
set wraithSprite=〜(꒪꒳꒪)〜
set wraithHP=50
set wraithATK=16
set wraithGoldMin=30
set wraithGoldMax=65
set wraithXP=38

:: 11. Iron Marauder (Dark Mountains - New) [SFX key: marauder]
set marauderName=Iron Marauder
set marauderSprite=[ò_ó]†
set marauderHP=58
set marauderATK=15
set marauderGoldMin=28
set marauderGoldMax=60
set marauderXP=36

:: 12. BOSS: The Usurper King (Dark Mountains Throne) [SFX key: boss]
set bossName=Corrupted ASCII Usurper
set bossSprite=♛(╬◣д◢)♛
set bossHP=180
set bossATK=22
set bossGoldMin=250
set bossGoldMax=500
set bossXP=200
