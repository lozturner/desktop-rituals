# Show-Desktop.ps1
# Toggles Windows "Show Desktop" functionality
# Part of the Desktop Rituals framework

# Create WScript.Shell COM object for sending keys
$shell = New-Object -ComObject "WScript.Shell"

# Wait briefly to ensure the shell is ready
Start-Sleep -Milliseconds 200

# Send Win+D key combination to toggle Show Desktop
# This is the Windows keyboard shortcut for showing/hiding desktop
$shell.SendKeys("^{ESC}")  # Press and release Win key
Start-Sleep -Milliseconds 100

# Alternative method using Windows API (more reliable)
Add-Type @"
    using System;
    using System.Runtime.InteropServices;
    public class Desktop {
        [DllImport("user32.dll")]
        public static extern IntPtr FindWindow(string lpClassName, string lpWindowName);
        [DllImport("user32.dll")]
        public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
        [DllImport("user32.dll")]
        public static extern int SendMessage(IntPtr hWnd, int Msg, IntPtr wParam, IntPtr lParam);
        
        public const int WM_COMMAND = 0x111;
        public const int MIN_ALL = 419;
        public const int MIN_ALL_UNDO = 416;
        
        public static void ToggleDesktop() {
            IntPtr lHwnd = FindWindow("Shell_TrayWnd", null);
            SendMessage(lHwnd, WM_COMMAND, (IntPtr)MIN_ALL, IntPtr.Zero);
        }
    }
"@

# Execute the toggle
[Desktop]::ToggleDesktop()

Write-Host "Show Desktop toggled successfully" -ForegroundColor Green
