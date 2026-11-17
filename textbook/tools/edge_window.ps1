# Keep the Edge window renderable for Console captures without stealing the user's focus.
# -Mode bottom : restore (no activation) and place behind other windows
# -Mode state  : just report state
param([ValidateSet("bottom","top","state")][string]$Mode = "state")
Add-Type @"
using System; using System.Runtime.InteropServices; using System.Text;
public class EW {
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
  [DllImport("user32.dll")] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
  [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr after, int x, int y, int cx, int cy, uint f);
}
"@
$script:h = [IntPtr]::Zero
[EW]::EnumWindows({ param($w,$l) if ([EW]::IsWindowVisible($w)) { $sb = New-Object System.Text.StringBuilder 512; [void][EW]::GetWindowText($w,$sb,512); if ($sb.ToString() -like "*Microsoft*Edge*") { $script:h = $w; return $false } }; return $true }, [IntPtr]::Zero) | Out-Null
if ($script:h -eq [IntPtr]::Zero) { "no-edge-window"; exit 1 }
if ($Mode -ne "state" -and [EW]::IsIconic($script:h)) { [void][EW]::ShowWindow($script:h, 4) }   # SW_SHOWNOACTIVATE
if ($Mode -eq "bottom") { [void][EW]::SetWindowPos($script:h, [IntPtr]1, 0, 0, 0, 0, 0x0013) }      # HWND_BOTTOM, NOSIZE|NOMOVE|NOACTIVATE
"hwnd=$($script:h) iconic=$([EW]::IsIconic($script:h))"
