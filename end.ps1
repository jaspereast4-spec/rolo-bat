Add-Type -Assemblyname system.speech
$jerkbot = New-object System.Speech.Synthesis.SpeechSynthesizer
$jerkbot.speak('I')
Start-Sleep -Milliseconds 1000
$jerkbot.speak('am')
Start-Sleep -Milliseconds 1000
$jerkbot.speak('Defeated')
Start-Sleep -Milliseconds 2000
$jerkbot.speak('Congratulations')
Start-Sleep -Milliseconds 2000
$jerkbot.speak('human')
