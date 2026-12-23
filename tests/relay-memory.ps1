# Local relay benchmark. Synthetic frames only. No DNS, hosts or adapter changes.
param([int]$Connections=64)
$ErrorActionPreference='Stop'
Add-Type -Path (Join-Path (Split-Path -Parent $PSScriptRoot) 'emydpi-proxy.cs')
Add-Type -TypeDefinition @'
using System;
using System.Net;
using System.Net.Sockets;
using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using System.Reflection;
using System.Threading;
using System.Text;
public class RelayBench {
    static void Sample(string label) {
        using (var p = Process.GetCurrentProcess())
            Console.WriteLine("{0}: WS={1:F1} MiB Private={2:F1} MiB Threads={3} Handles={4}",label,p.WorkingSet64/1048576.0,p.PrivateMemorySize64/1048576.0,p.Threads.Count,p.HandleCount);
    }
    public static void Run(Type t,int count) {
        const BindingFlags flags=BindingFlags.NonPublic|BindingFlags.Static;
        var f=new TcpListener(IPAddress.Loopback,0);
        var b=new TcpListener(IPAddress.Loopback,0);
        var sockets=new List<TcpClient>();
        f.Start(); b.Start();
        try {
            t.GetField("TargetPort").SetValue(null,((IPEndPoint)b.LocalEndpoint).Port);
            var cache=(IDictionary)t.GetField("Cache",flags).GetValue(null);
            Type ct=t.GetNestedType("CacheEntry",BindingFlags.NonPublic);
            var entry=Activator.CreateInstance(ct);
            ct.GetField("Ips").SetValue(entry,new string[]{"127.0.0.1"});
            ct.GetField("Expires").SetValue(entry,DateTime.Now.AddMinutes(10));
            cache["discord.com"]=entry;
            var hello=new byte[69];
            hello[0]=22; hello[1]=3; hello[2]=1; hello[4]=64; hello[5]=1; hello[8]=60;
            hello[48]=20; hello[52]=16; hello[54]=14; hello[57]=11;
            Encoding.ASCII.GetBytes("discord.com").CopyTo(hello,58);
            var handle=t.GetMethod("Handle",flags);
            Sample("Start");
            for(int i=0;i<count;i++){
                var c=new TcpClient("127.0.0.1",((IPEndPoint)f.LocalEndpoint).Port);
                sockets.Add(c);
                var incoming=f.AcceptTcpClient();
                var thread=new Thread(delegate(object o){ handle.Invoke(null,new object[]{o}); },256*1024);
                thread.IsBackground=true;
                thread.Start(incoming);
                c.ReceiveTimeout=5000;
                c.GetStream().Write(hello,0,hello.Length);
                if(!b.Server.Poll(4000000,SelectMode.SelectRead))throw new Exception("backend timeout");
                var s=b.AcceptTcpClient();
                sockets.Add(s);
                s.ReceiveTimeout=5000;
                for(int k=0;k<hello.Length;k++)if(s.GetStream().ReadByte()!=hello[k])throw new Exception("hello");
                s.GetStream().WriteByte(22);
                if(c.GetStream().ReadByte()!=22)throw new Exception("reply");
                c.GetStream().WriteByte(42);
                if(s.GetStream().ReadByte()!=42)throw new Exception("upload");
                s.GetStream().WriteByte(43);
                if(c.GetStream().ReadByte()!=43)throw new Exception("download");
                if(i==3)Sample("Warm");
            }
            Thread.Sleep(500);
            Sample("Active "+count);
            // Verify the first connection still transfers several buffers after fan-out.
            byte[] payload = new byte[98317];
            new Random(241).NextBytes(payload);
            for (int direction=0; direction<2; ++direction) {
                var writer=sockets[direction].GetStream();
                var reader=sockets[1-direction].GetStream();
                IAsyncResult pending=writer.BeginWrite(payload,0,payload.Length,null,null);
                byte[] block=new byte[5000];
                for(int off=0;off<payload.Length;) {
                    int n=reader.Read(block,0,Math.Min(block.Length,payload.Length-off));
                    if(n==0)throw new Exception("truncated relay");
                    for(int j=0;j<n;++j)if(block[j]!=payload[off+j])throw new Exception("relay corruption");
                    off+=n;
                }
                writer.EndWrite(pending);
            }
            Console.WriteLine("PASS multi-buffer transfer in both directions");
        } finally {
            foreach(var s in sockets)s.Close();
            b.Stop(); f.Stop();
        }
        Thread.Sleep(2500);
        Sample("Closed");
    }
}
'@
[RelayBench]::Run([EmyProxy],$Connections)
