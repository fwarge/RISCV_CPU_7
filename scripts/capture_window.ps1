param(
    [Parameter(Mandatory = $true)]
    [string]$OutputPath,

    [string]$ProcessName = "vivado",

    [int]$WaitSeconds = 10
)

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName Microsoft.VisualBasic

Add-Type @"
using System;
using System.Runtime.InteropServices;

public static class NativeCapture
{
    [StructLayout(LayoutKind.Sequential)]
    public struct RECT
    {
        public int Left;
        public int Top;
        public int Right;
        public int Bottom;
    }

    [DllImport("user32.dll")]
    public static extern bool SetProcessDPIAware();

    [DllImport("user32.dll")]
    public static extern bool GetWindowRect(IntPtr hWnd, out RECT rect);

    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);

    [DllImport("user32.dll")]
    public static extern bool SetForegroundWindow(IntPtr hWnd);
}
"@

[void][NativeCapture]::SetProcessDPIAware()

$deadline = (Get-Date).AddSeconds($WaitSeconds)
$target = $null

while ((Get-Date) -lt $deadline) {
    $candidate = Get-Process -Name $ProcessName -ErrorAction SilentlyContinue |
        Where-Object { $_.MainWindowHandle -ne 0 } |
        Sort-Object StartTime -Descending |
        Select-Object -First 1

    if ($null -ne $candidate) {
        $target = $candidate
        break
    }

    Start-Sleep -Milliseconds 500
}

if ($null -eq $target) {
    throw "No visible window found for process '$ProcessName'."
}

$hwnd = $target.MainWindowHandle

[void][NativeCapture]::ShowWindow($hwnd, 3)
Start-Sleep -Milliseconds 500
[void][Microsoft.VisualBasic.Interaction]::AppActivate($target.Id)
Start-Sleep -Seconds 2
[void][NativeCapture]::SetForegroundWindow($hwnd)
Start-Sleep -Milliseconds 500

$rect = New-Object NativeCapture+RECT
if (-not [NativeCapture]::GetWindowRect($hwnd, [ref]$rect)) {
    throw "GetWindowRect failed."
}

$width = [Math]::Max(1, $rect.Right - $rect.Left)
$height = [Math]::Max(1, $rect.Bottom - $rect.Top)
$bitmap = New-Object System.Drawing.Bitmap($width, $height)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)

$graphics.CopyFromScreen(
    $rect.Left,
    $rect.Top,
    0,
    0,
    (New-Object System.Drawing.Size($width, $height)),
    [System.Drawing.CopyPixelOperation]::SourceCopy
)

$fullDirectory = [System.IO.Path]::GetDirectoryName($OutputPath)
if (-not [string]::IsNullOrWhiteSpace($fullDirectory)) {
    [System.IO.Directory]::CreateDirectory($fullDirectory) | Out-Null
}

$bitmap.Save($OutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$bitmap.Dispose()

Write-Output "CAPTURED $OutputPath $width x $height"
