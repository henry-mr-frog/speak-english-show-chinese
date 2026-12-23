# Test-InCall: true while a Claude program is recording from a microphone, which means that a voice call is open.
Add-Type -TypeDefinition @'
using System; using System.Collections.Generic; using System.Runtime.InteropServices;
[ComImport, Guid("BCDE0395-E52F-467C-8E3D-C4579291692E")] class MMEnum { }
[ComImport, Guid("A95664D2-9614-4F35-A746-DE8DB63617E6"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IMMEnum { int EnumAudioEndpoints(int flow, int mask, out IMMCol c); }
[ComImport, Guid("0BD7A1BE-7A1A-44DB-8397-CC5392387B5E"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IMMCol { int GetCount(out int n); int Item(int i, out IMMDev d); }
[ComImport, Guid("D666063F-1587-4E43-81F1-B948E807363F"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IMMDev { int Activate(ref Guid g, int ctx, IntPtr p, [MarshalAs(UnmanagedType.IUnknown)] out object o); }
[ComImport, Guid("77AA99A0-1BD6-484F-8BC7-2C654C9A9B6F"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IMgr { int A(); int B(); int GetSessionEnumerator(out ISesEnum e); }
[ComImport, Guid("E2F5BB11-0570-40CA-ACDD-3AA01277DEE8"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface ISesEnum { int GetCount(out int n); int GetSession(int i, [MarshalAs(UnmanagedType.IUnknown)] out object s); }
[ComImport, Guid("BFB7FF88-7239-4FC9-8FA2-07C950BE9C6D"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface ISes { int GetState(out int s); int a(); int b(); int c(); int d(); int e(); int f(); int g(); int h(); int i(); int j(); int GetProcessId(out int pid); }
public static class Mic {
  public static List<int> Pids() {
    var r = new List<int>(); IMMCol c; ((IMMEnum)new MMEnum()).EnumAudioEndpoints(1, 1, out c); int n; c.GetCount(out n);
    for (int i = 0; i < n; i++) { IMMDev d; c.Item(i, out d); var g = new Guid("77AA99A0-1BD6-484F-8BC7-2C654C9A9B6F"); object o; if (d.Activate(ref g, 23, IntPtr.Zero, out o) != 0) continue;
      ISesEnum e; ((IMgr)o).GetSessionEnumerator(out e); int m; e.GetCount(out m);
      for (int k = 0; k < m; k++) { object s; e.GetSession(k, out s); int st, p; ((ISes)s).GetState(out st); ((ISes)s).GetProcessId(out p); if (st == 1) r.Add(p); } }
    return r; } }
'@
function Test-InCall { foreach ($id in [Mic]::Pids()) { if ((Get-Process -Id $id -ErrorAction SilentlyContinue).ProcessName -match '^claude') { return $true } }; return $false }
