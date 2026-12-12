[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string] $Binary,
    [Parameter(Mandatory = $true)][string] $EvidenceDirectory
)

# Use an isolated configuration on a Windows desktop. This uses the OS UIA provider,
# independently of Native SDK's internal automation tree and input protocol.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes
$binaryPath = (Resolve-Path -LiteralPath $Binary).Path
$evidence = [IO.Path]::GetFullPath($EvidenceDirectory)
New-Item -ItemType Directory -Force -Path $evidence | Out-Null
$config = Join-Path $evidence ('accessibility-' + [guid]::NewGuid().ToString('N') + '.toml')
[IO.File]::WriteAllText($config, "# Native OS accessibility fixture`ngoose_config_version = 2`n", [Text.UTF8Encoding]::new($false))
$process = $null
$window = $null

function Wait-For([scriptblock] $Check, [string] $Description) {
    $deadline = [DateTime]::UtcNow.AddSeconds(20)
    do {
        if ($process.HasExited) { throw "Settings exited while waiting for $Description" }
        if (& $Check) { return }
        Start-Sleep -Milliseconds 100
    } while ([DateTime]::UtcNow -lt $deadline)
    $window.FindAll([Windows.Automation.TreeScope]::Descendants, [Windows.Automation.Condition]::TrueCondition) | ForEach-Object {
        [ordered]@{ name = $_.Current.Name; type = $_.Current.ControlType.ProgrammaticName; enabled = $_.Current.IsEnabled }
    } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $evidence 'failed-tree.json') -Encoding utf8
    throw "Native accessibility did not provide $Description"
}

function Find-Named([string] $Name) {
    $condition = [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::NameProperty, $Name)
    return $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition)
}

function Invoke-Named([string] $Name) {
    $condition = [Windows.Automation.AndCondition]::new(
        [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::NameProperty, $Name),
        [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::Button))
    Wait-For { $found = $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition); $null -ne $found -and $found.Current.IsEnabled } $Name
    $element = $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition)
    $pattern = $element.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern)
    $pattern.Invoke()
}

function Wait-Saved {
    # Poll the native UI while Rust performs atomic replacement. Holding the
    # destination open with Get-Content can itself deny replacement on Windows.
    Wait-For {
        $null -eq (Find-Named 'Unsaved changes') -and
        $null -ne (Find-Named 'Saved. The goose will use these settings when it starts.')
    } 'the completed native save response'
}

try {
    $start = [Diagnostics.ProcessStartInfo]::new()
    $start.FileName = $binaryPath
    $start.Arguments = '--config "' + $config + '"'
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $process = [Diagnostics.Process]::Start($start)
    Wait-For { $process.Refresh(); $process.MainWindowHandle -ne [IntPtr]::Zero } 'the native window'
    $window = [Windows.Automation.AutomationElement]::FromHandle($process.MainWindowHandle)
    Wait-For { $null -ne (Find-Named 'Start at login') } 'loaded Home controls'
    Invoke-Named 'General'
    Wait-For { $null -ne (Find-Named 'First wander (seconds)') } 'loaded settings'
    Invoke-Named 'Appearance'
    Wait-For { $null -ne (Find-Named 'Reduced motion') } 'the appearance page'
    $toggle = (Find-Named 'Reduced motion').GetCurrentPattern([Windows.Automation.TogglePattern]::Pattern)
    if ($toggle.Current.ToggleState -ne [Windows.Automation.ToggleState]::Off) { throw 'Fixture switch did not start off' }
    $toggle.Toggle()
    Wait-For { $toggle.Current.ToggleState -eq [Windows.Automation.ToggleState]::On } 'the changed switch state'
    Invoke-Named 'Save & apply'
    Wait-Saved
    Wait-For { (Get-Content -LiteralPath $config -Raw) -match 'reduced_motion = true' } 'persisted switch state'
    Invoke-Named 'General'
    Wait-For { $null -ne (Find-Named 'First wander (seconds)') } 'the general page'
    # Both a label and a button carry the field name; select the interactive one.
    $condition = [Windows.Automation.AndCondition]::new(
        [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::NameProperty, 'First wander (seconds)'),
        [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::Button))
    Wait-For { $found = $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition); $null -ne $found -and $found.Current.IsEnabled } 'the enabled setting editor'
    $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition).GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
    Wait-For { $null -ne (Find-Named 'Edit setting') } 'the editor dialog'
    if ($null -ne (Find-Named 'General')) { throw 'Modal exposed obscured page controls' }
    $condition = [Windows.Automation.PropertyCondition]::new([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::Edit)
    $field = $window.FindFirst([Windows.Automation.TreeScope]::Descendants, $condition)
    if ($field.Current.Name -ne 'First wander (seconds)') { throw 'Editor has no accessible name' }
    $value = $field.GetCurrentPattern([Windows.Automation.ValuePattern]::Pattern)
    if ($value.Current.IsReadOnly -or $value.Current.Value -ne '20') { throw 'Editor value is unavailable or wrong' }
    $value.SetValue('25')
    Wait-For { $value.Current.Value -eq '25' } 'the edited value'
    Invoke-Named 'Apply to draft'
    Wait-For { $null -eq (Find-Named 'Edit setting') } 'dialog dismissal'
    Invoke-Named 'Save & apply'
    Wait-Saved
    Wait-For { (Get-Content -LiteralPath $config -Raw) -match 'first_wander_time_seconds = 25' } 'the saved numeric value'
    Wait-For { $null -ne (Find-Named 'Saved. The goose will use these settings when it starts.') } 'the readable saved status'
    # Dirty badges on the largest page exceed the former 128-node ceiling.
    Invoke-Named 'Behavior'
    foreach ($name in @('Honk on the hour', 'Travel across monitors', 'Allow cursor nabs',
        'Random cursor nabs', 'Prevent all cursor nabs', 'Prevent window rides',
        'Ride supported windows', 'Bring notes and memes')) {
        Wait-For { $null -ne (Find-Named $name) } $name
        $toggle = (Find-Named $name).GetCurrentPattern([Windows.Automation.TogglePattern]::Pattern)
        $wasOn = $toggle.Current.ToggleState
        $toggle.Toggle()
        Wait-For { $toggle.Current.ToggleState -ne $wasOn } ('changed ' + $name)
    }
    Invoke-Named 'Save & apply'
    Wait-Saved
    Wait-For { $text = Get-Content -LiteralPath $config -Raw; $text -match 'no_mouse_steal = true' -and $text -match 'can_attack_mouse = false' } 'the saved full-page changes'
    Invoke-Named 'Platform & status'
    Wait-For {
        $window.FindAll([Windows.Automation.TreeScope]::Descendants, [Windows.Automation.Condition]::TrueCondition) | Where-Object {
            $_.Current.Name -match 'Goose: stopped' -and $_.Current.Name -match 'Fullscreen observation: unprobed' -and $_.Current.Name -match 'Do not disturb: unprobed'
        } | Select-Object -First 1
    } 'independent native fullscreen and do-not-disturb status'
    $window.FindAll([Windows.Automation.TreeScope]::Descendants, [Windows.Automation.Condition]::TrueCondition) | ForEach-Object {
        [ordered]@{ name = $_.Current.Name; type = $_.Current.ControlType.ProgrammaticName; enabled = $_.Current.IsEnabled }
    } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $evidence 'platform-status-tree.json') -Encoding utf8
    [ordered]@{
        schema = 'honk300.settings-uia-smoke.v1'
        binary = $binaryPath
        ok = $true
        checks = @('native-names', 'invoke-pattern', 'toggle-pattern', 'value-pattern', 'modal-isolation', 'save-readback', 'largest-dirty-page', 'independent-presence-status')
    } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $evidence 'result.json') -Encoding utf8
} finally {
    if ($null -ne $process) {
        if (-not $process.HasExited) {
            $process.CloseMainWindow() | Out-Null
            if (-not $process.WaitForExit(10000)) { $process.Kill(); $process.WaitForExit() }
        }
        $process.Dispose()
    }
}
