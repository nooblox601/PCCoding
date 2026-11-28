$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Settings = Join-Path $Root "settings.ps1"
if (!(Test-Path $Settings)) {
  @('$Model = "qwen3.5:4b"','$Ollama = "http://localhost:11434"','$SD = "http://127.0.0.1:7860"') | Set-Content $Settings -Encoding UTF8
}
. $Settings
$ProgressPreference = "SilentlyContinue"
function Pause-Menu { Write-Host ""; [void](Read-Host "Press ENTER to return to menu") }
function Header {
 Clear-Host
 Write-Host "========================================" -ForegroundColor DarkCyan
 Write-Host "             PCCODING 1.0.1             " -ForegroundColor Cyan
 Write-Host "========================================" -ForegroundColor DarkCyan
 Write-Host "Model: $Model"
}
function Check-Ollama {
 try {
  $null = Invoke-RestMethod -Uri "$Ollama/api/tags" -Method Get -TimeoutSec 5
  return $true
 } catch { return $false }
}
function Ask-AI([string]$Prompt) {
 $payload = @{model=$Model; prompt=$Prompt; stream=$false}
 $json = $payload | ConvertTo-Json -Depth 6
 Write-Host "`nPCCoding is thinking... (large requests can take a while)" -ForegroundColor Yellow
 try {
  $response = Invoke-RestMethod -Uri "$Ollama/api/generate" -Method Post -Body ([Text.Encoding]::UTF8.GetBytes($json)) -ContentType "application/json; charset=utf-8" -TimeoutSec 900
  if ([string]::IsNullOrWhiteSpace([string]$response.response)) { throw "Ollama returned an empty response." }
  return [string]$response.response
 } catch {
  Write-Host "`nOllama request failed: $($_.Exception.Message)" -ForegroundColor Red
  return $null
 }
}
function Chat {
 Write-Host "`nChat mode. Type /back to return."
 while ($true) {
  $q = Read-Host "`nYou"
  if ($q -eq "/back" -or $q -eq "/bye") { break }
  if ([string]::IsNullOrWhiteSpace($q)) { continue }
  $answer = Ask-AI $q
  if ($null -ne $answer) { Write-Host "`nPCCoding:`n$answer" -ForegroundColor Cyan }
 }
}
function Create-Code {
 $task = Read-Host "What should the code do?"
 if ([string]::IsNullOrWhiteSpace($task)) { return }
 $name = Read-Host "File name (without extension)"
 if ([string]::IsNullOrWhiteSpace($name)) { return }
 $ext = Read-Host "Extension (py, js, bat, html, txt...)"
 if ([string]::IsNullOrWhiteSpace($ext)) { return }
 if ($name -match '[\\/:*?"<>|]' -or $ext -match '[\\/:*?"<>|.]') {
  Write-Host "Invalid file name or extension." -ForegroundColor Red; return
 }
 $answer = Ask-AI "Return only complete source code. Do not use Markdown fences. Task: $task"
 if ($null -eq $answer) { return }
 $folder = Join-Path $Root "workspace"
 New-Item -ItemType Directory -Force -Path $folder | Out-Null
 $path = Join-Path $folder "$name.$ext"
 [IO.File]::WriteAllText($path, $answer, [Text.UTF8Encoding]::new($false))
 Write-Host "`nSaved successfully: $path" -ForegroundColor Green
}
function Command-Assistant {
 $task = Read-Host "Describe the Windows task"
 if ([string]::IsNullOrWhiteSpace($task)) { return }
 $answer = Ask-AI "Suggest one safe Windows CMD command for this task. Return only the command, no Markdown. Do not suggest deletion, formatting, registry changes, downloads or privilege escalation. Task: $task"
 if ($null -eq $answer) { return }
 $command = ($answer -split "`r?`n" | Where-Object { $_.Trim() } | Select-Object -First 1).Trim().Trim('`')
 Write-Host "`nSuggested command:`n$command" -ForegroundColor Cyan
 Write-Host "WARNING: Commands can change your PC. Inspect it before approving." -ForegroundColor Yellow
 if ((Read-Host "Type YES to execute, anything else to cancel") -ceq "YES") {
  Write-Host "`nExecuting..." -ForegroundColor Yellow
  cmd.exe /d /c $command
 } else { Write-Host "Cancelled." -ForegroundColor Yellow }
}
function Image-Mode {
 Write-Host "Image generation requires a separate local Stable Diffusion WebUI with --api." -ForegroundColor Yellow
 Write-Host "Expected API: $SD"
 try { $null = Invoke-RestMethod "$SD/sdapi/v1/options" -TimeoutSec 3 } catch {
  Write-Host "Stable Diffusion API is not responding. No image was generated." -ForegroundColor Red
  return
 }
 $prompt = Read-Host "Image prompt"
 if ([string]::IsNullOrWhiteSpace($prompt)) { return }
 $body = @{prompt=$prompt; steps=20; width=512; height=512} | ConvertTo-Json
 Write-Host "Generating image... this may take several minutes." -ForegroundColor Yellow
 try {
  $result = Invoke-RestMethod -Uri "$SD/sdapi/v1/txt2img" -Method Post -Body ([Text.Encoding]::UTF8.GetBytes($body)) -ContentType "application/json" -TimeoutSec 900
  $folder = Join-Path $Root "generated"; New-Item -ItemType Directory -Force $folder | Out-Null
  $file = Join-Path $folder ("image_{0}.png" -f (Get-Date -Format "yyyyMMdd_HHmmss"))
  [IO.File]::WriteAllBytes($file, [Convert]::FromBase64String($result.images[0]))
  Write-Host "Saved: $file" -ForegroundColor Green
 } catch { Write-Host "Image generation failed: $($_.Exception.Message)" -ForegroundColor Red }
}
while ($true) {
 Header
 if (Check-Ollama) { Write-Host "Ollama: ONLINE" -ForegroundColor Green } else { Write-Host "Ollama: OFFLINE" -ForegroundColor Red }
 Write-Host ""
 Write-Host "[1] Chat"
 Write-Host "[2] Code Creator"
 Write-Host "[3] Command Assistant (asks before execution)"
 Write-Host "[4] Local Image Generator"
 Write-Host "[5] Settings"
 Write-Host "[0] Exit"
 $choice = Read-Host "`nSelect an option"
 switch ($choice) {
  "1" { if (Check-Ollama) { Chat } else { Write-Host "Start Ollama and try again." -ForegroundColor Red; Pause-Menu } }
  "2" { if (Check-Ollama) { Create-Code; Pause-Menu } else { Write-Host "Start Ollama and try again." -ForegroundColor Red; Pause-Menu } }
  "3" { if (Check-Ollama) { Command-Assistant; Pause-Menu } else { Write-Host "Start Ollama and try again." -ForegroundColor Red; Pause-Menu } }
  "4" { Image-Mode; Pause-Menu }
  "5" {
   Write-Host "Current model: $Model"
   $newModel = Read-Host "New model name (ENTER to keep current)"
   if (![string]::IsNullOrWhiteSpace($newModel)) {
    $Model = $newModel
    @('$Model = "'+$Model+'"','$Ollama = "'+$Ollama+'"','$SD = "'+$SD+'"') | Set-Content $Settings -Encoding UTF8
   }
   Pause-Menu
  }
  "0" { break }
  default { Write-Host "Invalid option." -ForegroundColor Red; Pause-Menu }
 }
 if ($choice -eq "0") { break }
}
