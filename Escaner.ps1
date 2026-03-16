$services = @{
    21   = "FTP"
    22   = "SSH"
    80   = "HTTP"
    443  = "HTTPS"
    3389 = "RDP"
}

$ip = Read-Host "Introduce la IP a escanear"

for ($p = 1; $p -le 1024; $p++) {

    try {

        $tcp = New-Object System.Net.Sockets.TcpClient

        $iar = $tcp.BeginConnect($ip, $p, $null, $null)
        $wait = $iar.AsyncWaitHandle.WaitOne(200)

        if ($wait -and $tcp.Connected) {

            $tcp.EndConnect($iar)

            if ($services.ContainsKey($p)) {
                $service = $services[$p]
            }
            else {
                $service = "Desconocido"
            }

            Write-Host "[+] Puerto $p abierto -> $service"

            $tcp.Close()
        }

    }
    catch {

    }
}