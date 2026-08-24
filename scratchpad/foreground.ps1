Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Fg {
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
  [DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr h);
}
"@
$p = Get-Process chrome -ErrorAction SilentlyContinue |
     Where-Object { $_.MainWindowTitle -ne '' } | Select-Object -First 1
if ($p) {
  [Fg]::ShowWindow($p.MainWindowHandle, 9) | Out-Null   # SW_RESTORE
  [Fg]::BringWindowToTop($p.MainWindowHandle) | Out-Null
  [Fg]::SetForegroundWindow($p.MainWindowHandle) | Out-Null
  "foregrounded: $($p.Id) $($p.MainWindowTitle)"
} else { "no chrome window found" }
