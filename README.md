# vulut-bench

Basit, bağımsız ve tek komutluk **Linux sunucu / VDS benchmark** aracı. CPU, disk I/O, RAM ve Türkiye lokasyonuna ağ hızını (ping + indirme) ölçer. Bağımlılık gerektirmez; standart `openssl`, `dd`, `ping` ve `curl` kullanır.

> A simple, dependency-free one-command **Linux server / VPS benchmark**. Measures CPU, disk I/O, RAM and network speed (latency + download) to a Turkey location.

## Kullanım / Usage

```bash
bash <(curl -s https://raw.githubusercontent.com/KULLANICI/vulut-bench/main/bench.sh)
```

ya da / or:

```bash
curl -O https://raw.githubusercontent.com/KULLANICI/vulut-bench/main/bench.sh
bash bench.sh
```

## Ne ölçer? / What it measures

| Test | Açıklama |
|------|----------|
| **Sistem** | İşlemci modeli, çekirdek, RAM, disk, OS/kernel |
| **CPU** | `openssl sha256` tek çekirdek hızı |
| **Disk I/O** | `dd` ile 1 GB ardışık yazma hızı |
| **Ağ** | Türkiye lokasyonuna (İstanbul Başakşehir) ping + indirme (Mbps) |

## Örnek Çıktı / Sample Output

```
vulut-bench  ·  Linux Sunucu / VDS Benchmark
------------------------------------------------------------
Sistem Bilgisi
  İşlemci   : AMD Ryzen 9 ...
  Çekirdek  : 8
  RAM       : 32Gi
  Disk (/)  : 200G (180G boş)
Disk I/O Testi
  Yazma hızı : 1.4 GB/s
Ağ Testi (Türkiye lokasyonu)
  Ping       : 12.4 ms
  İndirme    : 940.0 Mbps
```

## Neden Türkiye lokasyonu?

Sunucunuzun Türkiye'deki kullanıcılara gerçek gecikmesini görmek için ağ testi, İstanbul Başakşehir (Tier III DataCasa) lokasyonundaki bir test noktasına yapılır. Yurt dışı sunucularla kendi sunucunuzu karşılaştırmak için idealdir.

Tarayıcıdan hızlı bir test için: **https://www.vulut.com/blog/araclar/ping-testi.html**

## Katkı / Lisans

MIT lisanslı, PR'lara açıktır. Türkiye lokasyonlu, NVMe SSD'li Ryzen VDS sunucular: [vulut.com](https://www.vulut.com/sunucu/vds-server)
