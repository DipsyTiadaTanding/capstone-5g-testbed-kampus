# Cek 3 VM capstone (read-only, tidak menginstal apa pun). Password diketik saat diminta, tidak disimpan.
# Jalankan: klik kanan > Run with PowerShell, atau:  powershell -ExecutionPolicy Bypass -File cek_login_vm.ps1
$s=@'
exec 2>&1
echo '=== IDENTITAS'; hostname; . /etc/os-release; echo $PRETTY_NAME; uname -r; systemd-detect-virt
echo '=== SUMBER DAYA'; echo vCPU: $(nproc); lscpu | grep 'Model name'; free -h; df -h /
echo '=== JARINGAN'; ip -br a; ip route | head -5; resolvectl dns 2>/dev/null | head -3
echo '=== INTERNET (200/301 = bisa, 000 = gagal)'; echo google: $(curl -s -o /dev/null -w '%{http_code}' --max-time 8 https://www.google.com); echo repo ubuntu: $(curl -s -o /dev/null -w '%{http_code}' --max-time 8 http://archive.ubuntu.com/ubuntu/)
echo '=== ANTAR-VM'; for t in 192.168.133.3 192.168.134.3 192.168.135.3; do echo ke $t; ping -c3 -W2 -q $t | tail -2; done
echo '=== HAK AKSES'; id; sudo -n true 2>/dev/null && echo 'sudo: tanpa password' || echo 'sudo: perlu password atau tidak ada'
echo '=== KESIAPAN 5G'; modinfo sctp >/dev/null 2>&1 && echo 'modul SCTP: ada' || echo 'modul SCTP: TIDAK ADA'; ls -l /dev/net/tun; echo ip_forward=$(cat /proc/sys/net/ipv4/ip_forward); echo ufw: $(systemctl is-active ufw); for p in iperf3 mongod open5gs-amfd docker; do command -v $p >/dev/null && echo $p: terpasang || echo $p: belum; done; timedatectl | grep -i synchron
'@
$b=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes(($s -replace "`r","")))
$f="$HOME\Desktop\cek_login_vm_$(Get-Date -f yyyyMMdd_HHmm).txt"
$u=Read-Host "Username VM"
foreach($ip in "192.168.133.3","192.168.134.3","192.168.135.3"){
  "===== $ip =====" | Tee-Object -FilePath $f -Append
  ssh -o ConnectTimeout=8 -o StrictHostKeyChecking=accept-new "$u@$ip" "echo $b | base64 -d | bash" | Tee-Object -FilePath $f -Append
}
"Tersimpan: $f"
Read-Host "Selesai. Tekan Enter untuk menutup"
