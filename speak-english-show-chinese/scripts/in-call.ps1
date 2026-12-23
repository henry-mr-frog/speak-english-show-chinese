# is claude using the mic? PowerShell can't ask Core Audio directly, hence the C#
Add-Type @'
using System; using System.Collections.Generic; using System.Runtime.InteropServices;
[ComImport, Guid("BCDE0395-E52F-467C-8E3D-C4579291692E")] class Enumerator { }
[ComImport, InterfaceType(1), Guid("A95664D2-9614-4F35-A746-DE8DB63617E6")] interface IEnumerator { IDevices Devices(int flow, int state); }
[ComImport, InterfaceType(1), Guid("0BD7A1BE-7A1A-44DB-8397-CC5392387B5E")] interface IDevices { int Count(); IDevice Item(int i); }
[ComImport, InterfaceType(1), Guid("D666063F-1587-4E43-81F1-B948E807363F")] interface IDevice { IManager Activate(ref Guid id, int ctx, IntPtr p); }
[ComImport, InterfaceType(1), Guid("77AA99A0-1BD6-484F-8BC7-2C654C9A9B6F")] interface IManager { void _1(); void _2(); ISessions Sessions(); }
[ComImport, InterfaceType(1), Guid("E2F5BB11-0570-40CA-ACDD-3AA01277DEE8")] interface ISessions { int Count(); ISession Item(int i); }
[ComImport, InterfaceType(1), Guid("BFB7FF88-7239-4FC9-8FA2-07C950BE9C6D")] interface ISession { int State(); void _1(); void _2(); void _3(); void _4(); void _5(); void _6(); void _7(); void _8(); void _9(); void _10(); int Pid(); }
public static class Mic {
  public static List<int> Pids() {
    var pids = new List<int>();
    var id = typeof(IManager).GUID;
    var mics = ((IEnumerator)new Enumerator()).Devices(1, 1);
    for (int i = 0; i < mics.Count(); i++) try {
      var all = mics.Item(i).Activate(ref id, 23, IntPtr.Zero).Sessions();
      for (int k = 0; k < all.Count(); k++) if (all.Item(k).State() == 1) pids.Add(all.Item(k).Pid());
    } catch (COMException) { }
    return pids;
  }
}
'@
function Test-InCall { [bool]([Mic]::Pids() | ForEach-Object { Get-Process -Id $_ -ErrorAction SilentlyContinue } | Where-Object Name -like 'claude*') }
