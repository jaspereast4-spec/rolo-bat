Add-Type -Assemblyname system.speech
$jerkbot = New-object System.Speech.Synthesis.SpeechSynthesizer

$jerkbot.speak('hello human')
