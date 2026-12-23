# Loopback-only concurrent connection regression test.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ($PSVersionTable.PSEdition -eq 'Core') {
    Add-Type -Path (Join-Path $root 'emydpi-proxy.cs') -CompilerOptions '/nowarn:SYSLIB0014,SYSLIB0039'
} else {
    Add-Type -Path (Join-Path $root 'emydpi-proxy.cs')
}
Add-Type -TypeDefinition @'
using System;
using System.Net;
using System.Net.Sockets;
using System.Reflection;
using System.Threading;

public static class ConnectStress {
    public static void Run(Type proxy) {
        const int workers = 16, perWorker = 80;
        var listener = new TcpListener(IPAddress.Loopback, 0);
        listener.Start(256);
        int port = ((IPEndPoint)listener.LocalEndpoint).Port;
        proxy.GetField("TargetPort").SetValue(null, port);
        var connect = proxy.GetMethod("ConnectWithTimeout", BindingFlags.NonPublic | BindingFlags.Static);
        int failures = 0;
        var gate = new ManualResetEvent(false);
        var accept = new Thread(delegate() {
            try {
                while (true) {
                    using (Socket socket = listener.AcceptSocket()) {
                        socket.LingerState = new LingerOption(true, 0);
                    }
                }
            } catch (SocketException) { } catch (ObjectDisposedException) { }
        });
        accept.IsBackground = true;
        accept.Start();
        var threads = new Thread[workers];
        try {
            for (int i = 0; i < workers; i++) {
                threads[i] = new Thread(delegate() {
                    gate.WaitOne();
                    for (int j = 0; j < perWorker; j++) {
                        try {
                            using (Socket socket = (Socket)connect.Invoke(null, new object[] { "127.0.0.1", 10000 })) {
                                if (socket == null) Interlocked.Increment(ref failures);
                                else socket.LingerState = new LingerOption(true, 0);
                            }
                        } catch { Interlocked.Increment(ref failures); }
                    }
                });
                threads[i].IsBackground = true;
                threads[i].Start();
            }
            gate.Set();
            foreach (Thread thread in threads) if (!thread.Join(60000)) throw new TimeoutException();
            if (failures != 0) throw new Exception("Unexpected loopback failures: " + failures);
            Console.WriteLine("PASS " + (workers * perWorker) + " concurrent loopback connections");
        } finally {
            listener.Stop();
            accept.Join(2000);
            gate.Dispose();
        }
    }
}
'@
[ConnectStress]::Run([EmyProxy])
