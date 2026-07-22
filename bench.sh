#!/usr/bin/env bash
# vulut-bench — Basit ve bağımsız Linux sunucu/VDS benchmark aracı
# CPU, disk I/O, RAM ve ağ (Türkiye lokasyonuna) hızını tek komutla ölçer.
# Kullanım:  bash <(curl -s https://raw.githubusercontent.com/<KULLANICI>/vulut-bench/main/bench.sh)
# Lisans: MIT  |  https://www.vulut.com
set -u
C_R='\033[0;36m'; C_G='\033[0;32m'; C_Y='\033[1;33m'; C_N='\033[0m'; C_B='\033[1m'

line(){ printf '%s\n' "------------------------------------------------------------"; }
hdr(){ printf "${C_B}${C_R}%s${C_N}\n" "$1"; }

clear 2>/dev/null || true
printf "${C_B}vulut-bench${C_N}  ·  Linux Sunucu / VDS Benchmark  ·  https://www.vulut.com\n"
line

# ---------- Sistem Bilgisi ----------
hdr "Sistem Bilgisi"
CPU_MODEL=$(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | sed 's/^ *//')
CPU_CORES=$(nproc 2>/dev/null || grep -c processor /proc/cpuinfo)
MEM_TOTAL=$(free -h 2>/dev/null | awk '/Mem:/{print $2}')
DISK_TOTAL=$(df -h / 2>/dev/null | awk 'NR==2{print $2" ("$4" boş)"}')
OS_NAME=$( . /etc/os-release 2>/dev/null; echo "${PRETTY_NAME:-$(uname -s)}" )
KERNEL=$(uname -r)
printf "  İşlemci   : %s\n" "${CPU_MODEL:-bilinmiyor}"
printf "  Çekirdek  : %s\n" "$CPU_CORES"
printf "  RAM       : %s\n" "${MEM_TOTAL:-?}"
printf "  Disk (/)  : %s\n" "${DISK_TOTAL:-?}"
printf "  İşletim S.: %s (kernel %s)\n" "$OS_NAME" "$KERNEL"
line

# ---------- CPU ----------
hdr "CPU Testi (openssl sha256, tek çekirdek)"
if command -v openssl >/dev/null 2>&1; then
  SPEED=$(openssl speed -elapsed sha256 2>/dev/null | awk '/^sha256/{print $(NF)}' | tail -1)
  printf "  sha256 çıktısı: ${C_G}%s${C_N} (1024 bayt bloklarda, yüksek = iyi)\n" "${SPEED:-ölçülemedi}"
else
  printf "  openssl bulunamadı, CPU testi atlandı.\n"
fi
line

# ---------- Disk I/O ----------
hdr "Disk I/O Testi (dd, 1GB ardışık yazma)"
TMP=$(mktemp 2>/dev/null || echo /tmp/vbench.tmp)
DDW=$(LC_ALL=C dd if=/dev/zero of="$TMP" bs=1M count=1024 conv=fdatasync oflag=direct 2>&1 | tail -1 | grep -oE '[0-9.]+ [GMk]B/s' | tail -1)
[ -z "$DDW" ] && DDW=$(LC_ALL=C dd if=/dev/zero of="$TMP" bs=1M count=1024 conv=fdatasync 2>&1 | tail -1 | grep -oE '[0-9.]+ [GMk]B/s' | tail -1)
printf "  Yazma hızı : ${C_G}%s${C_N}\n" "${DDW:-ölçülemedi}"
rm -f "$TMP"
line

# ---------- Ağ / Gecikme ----------
hdr "Ağ Testi (Türkiye lokasyonu · Vulut · İstanbul Başakşehir)"
PING_HOST="blog.vulut.com"
if command -v ping >/dev/null 2>&1; then
  PING_MS=$(ping -c 4 -q "$PING_HOST" 2>/dev/null | awk -F'/' '/rtt|round-trip/{print $5" ms"}')
  printf "  Ping (%s): ${C_G}%s${C_N}\n" "$PING_HOST" "${PING_MS:-ölçülemedi}"
fi
if command -v curl >/dev/null 2>&1; then
  DLSPEED=$(curl -o /dev/null -s -w '%{speed_download}' "https://blog.vulut.com/speedtest/50mb.bin?t=$RANDOM" 2>/dev/null)
  if [ -n "$DLSPEED" ] && [ "${DLSPEED%.*}" -gt 0 ] 2>/dev/null; then
    MBPS=$(awk -v b="$DLSPEED" 'BEGIN{printf "%.1f", b*8/1000000}')
    printf "  İndirme    : ${C_G}%s Mbps${C_N} (Vulut test sunucusundan)\n" "$MBPS"
  fi
fi
line

printf "${C_Y}Bu sunucu Vulut'ta değil mi?${C_N} Türkiye lokasyonlu, NVMe SSD'li Ryzen VDS için:\n"
printf "  ${C_B}https://www.vulut.com/sunucu/vds-server${C_N}\n"
printf "Hız testini tarayıcıdan yapmak için: https://www.vulut.com/blog/araclar/ping-testi.html\n"
line
