# speak.ps1 "text" [-Rate -1]
# speak.ps1 -Stop
param([string]$Text, [int]$Rate = -1, [switch]$Stop, [switch]$Play)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\in-call.ps1"
Add-Type -AssemblyName System.Speech
$tts = New-Object System.Speech.Synthesis.SpeechSynthesizer
$voice = $tts.GetInstalledVoices() | Where-Object { $_.Enabled -and $_.VoiceInfo.Culture -like 'en-*' } | Select-Object -First 1

if ($Play) {
    $tts.SelectVoice($voice.VoiceInfo.Name)
    $tts.Rate = $Rate
    $job = $tts.SpeakAsync($env:SPEAK_TEXT)
    while (-not $job.IsCompleted -and -not (Test-InCall)) { Start-Sleep -Milliseconds 200 }
    $tts.SpeakAsyncCancelAll()
    return
}

# kill the previous one first
Get-CimInstance Win32_Process -Filter "Name='powershell.exe' AND ProcessId<>$PID AND CommandLine LIKE '%speak.ps1% -Play %'" |
    ForEach-Object { Stop-Process $_.ProcessId -Force -ErrorAction SilentlyContinue }

if ($Stop) { return 'Stopped.' }
if (Test-InCall) { return 'Not read: a voice call is open.' }
if (-not $Text.Trim()) { throw 'No text to read.' }
if (-not $voice) { throw 'No English voice. Add one in Settings > Time & language > Speech.' }

$env:SPEAK_TEXT = $Text   # the hidden window below picks it up
Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Play -Rate $Rate" -WindowStyle Hidden
'Reading.'
