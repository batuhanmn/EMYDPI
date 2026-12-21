$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Add-Type -Path (Join-Path $root 'emydpi-proxy.cs')

Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Net;
using System.Net.Sockets;
using System.Reflection;
using System.Threading;

public static class TlsFlightTests {
    static byte[] Join(params byte[][] parts) {
        List<byte> b = new List<byte>();
        foreach (byte[] p in parts) b.AddRange(p);
        return b.ToArray();
    }
    static byte[] Record(byte type, byte[] body) {
        return Join(new byte[] {type, 3, 3, (byte)(body.Length >> 8), (byte)body.Length}, body);
    }
    static byte[] Message(byte type, byte[] body) {
        return Join(new byte[] {type, (byte)(body.Length >> 16), (byte)(body.Length >> 8), (byte)body.Length}, body);
    }
    static byte[] Hello(bool tls13, bool retry) {
        byte[] random = new byte[32];
        if (retry) random = new byte[] {0xcf,0x21,0xad,0x74,0xe5,0x9a,0x61,0x11,0xbe,0x1d,0x8c,0x02,0x1e,0x65,0xb8,0x91,
            0xc2,0xa2,0x11,0x16,0x7a,0xbb,0x8c,0x5e,0x07,0x9e,0x09,0xe2,0xc8,0xa8,0x33,0x9c};
        byte[] body = Join(new byte[] {3,3}, random, new byte[] {0,0,0x2f,0});
        if (tls13) body = Join(body, new byte[] {0,6,0,43,0,2,3,4});
        return Message(2, body);
    }
    static void Check(Type proxy, string name, byte[] wire, bool expectSuccess) {
        TcpListener listener = new TcpListener(IPAddress.Loopback, 0);
        listener.Start();
        int port = ((IPEndPoint)listener.LocalEndpoint).Port;
        Thread sender = new Thread(delegate() {
            try {
                using (TcpClient c = listener.AcceptTcpClient()) {
                    NetworkStream ns = c.GetStream();
                    for (int i = 0; i < wire.Length; i += 3)
                        ns.Write(wire, i, Math.Min(3, wire.Length - i));
                }
            } catch { }
        });
        sender.IsBackground = true; sender.Start();
        bool success = false;
        try {
            using (TcpClient c = new TcpClient("127.0.0.1", port)) {
                MethodInfo m = proxy.GetMethod("ReadServerFlight", BindingFlags.NonPublic | BindingFlags.Static);
                byte[] result = (byte[])m.Invoke(null, new object[] {c.Client});
                success = result.Length == wire.Length;
                if (success) for (int i = 0; i < wire.Length; i++) if (result[i] != wire[i]) success = false;
            }
        } catch (TargetInvocationException) { }
        finally { listener.Stop(); sender.Join(2000); }
        if (success != expectSuccess) throw new Exception("Failed: " + name);
        Console.WriteLine("PASS " + name);
    }
    public static void Run(Type proxy) {
        byte[] h = Hello(false, false);
        byte[] first = new byte[9], rest = new byte[h.Length - 9];
        Array.Copy(h, first, 9); Array.Copy(h, 9, rest, 0, rest.Length);
        Check(proxy, "TLS 1.2 fragmented", Join(Record(22,first), Record(22,rest), Record(22,Message(11,new byte[]{1,2})), Record(22,Message(14,new byte[0]))), true);
        Check(proxy, "TLS 1.2 resumed", Join(Record(22,h), Record(20,new byte[]{1}), Record(22,new byte[]{9,8,7})), true);
        Check(proxy, "TLS 1.3", Join(Record(22,Hello(true,false)), Record(20,new byte[]{1}), Record(23,new byte[]{4,5,6})), true);
        Check(proxy, "HelloRetryRequest", Record(22,Hello(true,true)), true);
        Check(proxy, "alert after ServerHello", Join(Record(22,h), Record(21,new byte[]{2,40})), false);
        Check(proxy, "truncated flight", Record(22,h), false);
    }
}
'@
[TlsFlightTests]::Run([EmyProxy])
