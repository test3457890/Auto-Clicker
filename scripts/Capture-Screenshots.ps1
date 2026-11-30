param(
    [Parameter(Mandatory=$true)][string]$AutoHotkey,
    [string]$OutputDirectory = 'docs/screenshots'
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
using System.Drawing;
using System.Drawing.Imaging;
public static class PulseCapture {
    public delegate bool EnumProc(IntPtr hwnd, IntPtr data);
    [StructLayout(LayoutKind.Sequential)]
    public struct RECT { public int Left, Top, Right, Bottom; }
    [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc cb, IntPtr data);
    [DllImport("user32.dll")] static extern bool EnumChildWindows(IntPtr h, EnumProc cb, IntPtr data);
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
    [DllImport("user32.dll", CharSet=CharSet.Unicode)] static extern IntPtr SendMessageTimeout(IntPtr h, uint msg, IntPtr w, StringBuilder l, uint flags, uint timeout, out IntPtr result);
    [DllImport("user32.dll")] static extern bool PostMessage(IntPtr h, uint msg, IntPtr w, IntPtr l);
    [DllImport("user32.dll")] static extern bool SetForegroundWindow(IntPtr h);
    [DllImport("user32.dll")] static extern bool GetWindowRect(IntPtr h, out RECT rect);
    [DllImport("user32.dll")] static extern bool PrintWindow(IntPtr h, IntPtr dc, uint flags);
    public static string Text(IntPtr h) {
        var b = new StringBuilder(1024); IntPtr result;
        SendMessageTimeout(h, 0xD, (IntPtr)b.Capacity, b, 2, 500, out result);
        return b.ToString();
    }
    public static IntPtr Window(int pid, string title) {
        IntPtr found = IntPtr.Zero;
        EnumWindows(delegate(IntPtr h, IntPtr d) {
            uint owner; GetWindowThreadProcessId(h, out owner);
            if(owner == pid && IsWindowVisible(h) && Text(h) == title) { found=h; return false; }
            return true;
        }, IntPtr.Zero);
        return found;
    }
    public static IntPtr Child(IntPtr parent, string label, bool prefix) {
        IntPtr found = IntPtr.Zero;
        EnumChildWindows(parent, delegate(IntPtr h, IntPtr d) {
            string s=Text(h);
            if(prefix ? s.StartsWith(label, StringComparison.Ordinal) : s.Replace("&","")==label) { found=h; return false; }
            return true;
        }, IntPtr.Zero);
        return found;
    }
    public static void Click(IntPtr parent, string label) {
        IntPtr h=Child(parent,label,false);
        if(h==IntPtr.Zero) throw new Exception("Missing control: "+label);
        SetForegroundWindow(parent);
        if(!PostMessage(h,0xF5,IntPtr.Zero,IntPtr.Zero)) throw new Exception("Could not click "+label);
    }
    public static void Activate(IntPtr h) { SetForegroundWindow(h); }
    public static void Save(IntPtr h, string path) {
        RECT r;
        if(!GetWindowRect(h,out r)) throw new Exception("Window rectangle unavailable");
        int w=r.Right-r.Left, v=r.Bottom-r.Top;
        if(w<150 || v<100 || w>4000 || v>4000) throw new Exception("Unexpected window dimensions");
        using(var bmp=new Bitmap(w,v,PixelFormat.Format32bppArgb)) {
            using(var g=Graphics.FromImage(bmp)) {
                IntPtr dc=g.GetHdc(); bool ok;
                try { ok=PrintWindow(h,dc,2); } finally { g.ReleaseHdc(dc); }
                if(!ok) throw new Exception("PrintWindow failed");
            }
            var colors=new HashSet<int>();
            for(int y=0;y<v;y+=4) for(int x=0;x<w;x+=4) colors.Add(bmp.GetPixel(x,y).ToArgb() & 0xFFFFFF);
            if(colors.Count<12) throw new Exception("Blank or incomplete window capture");
            using(var opaque=new Bitmap(w,v,PixelFormat.Format24bppRgb)) {
                using(var g=Graphics.FromImage(opaque)) g.DrawImageUnscaled(bmp,0,0);
                opaque.Save(path,ImageFormat.Png);
            }
        }
    }
}
'@
$directory = [IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Force -Path $directory | Out-Null
function Wait-For([scriptblock]$Condition, [string]$Description) {
    $deadline = [DateTime]::UtcNow.AddSeconds(12)
    do {
        $result = & $Condition
        if ($result) { return $result }
        Start-Sleep -Milliseconds 100
    } while ([DateTime]::UtcNow -lt $deadline)
    throw "Timed out: $Description"
}
function Find-Window([string]$Title) {
    Wait-For { $h = [PulseCapture]::Window($process.Id,$Title); if ($h -ne [IntPtr]::Zero) { $h } } $Title
}
function Wait-Status([string]$Prefix) {
    Wait-For { $h = [PulseCapture]::Child($main,$Prefix,$true); if ($h -ne [IntPtr]::Zero) { [PulseCapture]::Text($h) } } $Prefix
}
function Capture([IntPtr]$Window,[string]$Name) {
    [PulseCapture]::Save($Window,(Join-Path $directory "$Name.png"))
    Write-Host "Captured $Name.png from the live application window."
}
function Confirm {
    $dialog = Find-Window 'Confirm schedule'
    [PulseCapture]::Click($dialog,'Yes')
}
$scriptPath = (Resolve-Path 'src/PulseClick.ahk').Path
$process = Start-Process -FilePath $AutoHotkey -ArgumentList @('/ErrorStdOut', ('"' + $scriptPath + '"')) -PassThru
try {
    $main = Find-Window 'PulseSuite | PulseClick'
    Wait-Status 'Ready.' | Out-Null
    Capture $main '01-main-interface'
    [PulseCapture]::Click($main,'Open test target')
    $target = Find-Window 'PulseSuite - Local test target'
    Wait-Status 'Target ready.' | Out-Null
    Capture $target '02-local-test-window'
    Capture $main '03-target-ready'
    [PulseCapture]::Click($main,'Arm schedule')
    Confirm
    Wait-Status 'Armed for ' | Out-Null
    Capture $main '04-armed-schedule'
    [PulseCapture]::Click($main,'Cancel')
    Wait-Status 'Canceled.' | Out-Null
    Capture $main '05-canceled'
    [PulseCapture]::Click($main,'Test in 5 seconds')
    Confirm
    Wait-Status 'Armed for ' | Out-Null
    [PulseCapture]::Activate($target)
    # Only capture completion if the app itself reports the expected outcome.
    try {
        Wait-Status 'Dry run passed.' | Out-Null
        Capture $main '06-dry-run-completed'
    } catch {
        Write-Warning 'Dry-run completion could not be verified on this desktop.'
    }
} finally {
    if (!$process.HasExited) { Stop-Process -Id $process.Id -Force }
}
