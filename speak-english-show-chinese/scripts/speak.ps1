# Reads English text aloud with a Windows voice, in the background. -Stop ends it. -OutFile saves a wav instead of playing.
param([string]$Text, [int]$Rate = -1, [switch]$Stop, [string]$OutFile, [string]$TextFile)
$ErrorActionPreference = 'Stop'
$dir = Join-Path ([IO.Path]::GetTempPath()) 'speak-english'
$pidFile = Join-Path $dir 'pid.txt'
. (Join-Path $PSScriptRoot 'in-call.ps1')
if ($env:SPEAK_TEST_CALL) { function Test-InCall { Test-Path $env:SPEAK_TEST_CALL } }   # tests only: a file stands in for an open call
if ($TextFile) {   # background part
    Add-Type -AssemblyName System.Speech
    $s = New-Object System.Speech.Synthesis.SpeechSynthesizer
    $v = $s.GetInstalledVoices() | Where-Object { $_.Enabled -and $_.VoiceInfo.Culture.Name -like 'en-*' } | Select-Object -First 1
    $s.SelectVoice($v.VoiceInfo.Name); $s.Rate = $Rate
    if ($OutFile) { $s.SetOutputToWaveFile($OutFile) }
    # the call always comes first: stop as soon as one opens
    $job = $s.SpeakAsync([IO.File]::ReadAllText($TextFile))
    while (-not $job.IsCompleted) { if (Test-InCall) { $s.SpeakAsyncCancelAll(); break }; Start-Sleep -Milliseconds 200 }
    $s.Dispose(); return
}
New-Item -ItemType Directory -Force $dir | Out-Null
if (Test-Path $pidFile) {   # stop only a voice that this script started
    $old = Get-CimInstance Win32_Process -Filter "ProcessId=$([int](Get-Content $pidFile))"
    if ($old -and $old.CommandLine -like '*speak.ps1*') { Stop-Process -Id $old.ProcessId -Force -ErrorAction SilentlyContinue }
    Remove-Item $pidFile
}
if ($Stop) { 'Stopped.'; return }
if (Test-InCall) { 'Not read: a voice call is open.'; return }
if (-not $Text.Trim()) { throw 'No text to read.' }
Add-Type -AssemblyName System.Speech
$c = New-Object System.Speech.Synthesis.SpeechSynthesizer
$has = $c.GetInstalledVoices() | Where-Object { $_.Enabled -and $_.VoiceInfo.Culture.Name -like 'en-*' }; $c.Dispose()
if (-not $has) { throw 'No English voice is installed. Add one in Windows Settings, Time and language, Speech, Add voices.' }
$f = Join-Path $dir 'text.txt'; [IO.File]::WriteAllText($f, $Text)
$a = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -TextFile `"$f`" -Rate $Rate"
if ($OutFile) { $a += " -OutFile `"$OutFile`"" }
$p = Start-Process powershell.exe -ArgumentList $a -WindowStyle Hidden -PassThru
$p.Id | Set-Content $pidFile
"Reading $(($Text -split '\s+').Count) words."
