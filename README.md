# Nightingale Homelab

A production-grade self-hosted homelab running on Ubuntu Server 24.04 LTS, orchestrated with Docker Compose. Built to demonstrate infrastructure, networking, and DevOps skills.

## Services

| Service | Purpose | Exposed at |
|---|---|---|
| Nginx Proxy Manager | Reverse proxy + Let's Encrypt SSL | Internal |
| Nextcloud | Self-hosted cloud storage | files.nightingalelab.duckdns.org |
| Vaultwarden | Password manager (Bitwarden-compatible) | passwords.nightingalelab.duckdns.org |
| Jellyfin | Media streaming server | media.nightingalelab.duckdns.org |
| Gitea | Self-hosted Git service | git.nightingalelab.duckdns.org |
| Grafana | Metrics and log dashboards | monitor.nightingalelab.duckdns.org |
| Prometheus | Metrics collection | Internal |
| Loki | Log aggregation | Internal |
| Promtail | Log shipping agent | Internal |
| Node Exporter | Host system metrics | Internal |
| cAdvisor | Container metrics | Internal |
| Portainer | Docker management UI | portainer.nightingalelab.duckdns.org |
| wg-easy | WireGuard VPN | vpn.nightingalelab.duckdns.org |
| PostgreSQL | Database for Nextcloud | Internal |
| Redis | Cache for Nextcloud | Internal |

## Tech Stack

- **OS**: Ubuntu Server 24.04 LTS
- **Virtualisation**: VMware Workstation Pro
- **Containers**: Docker Engine + Docker Compose v2
- **Reverse Proxy**: Nginx Proxy Manager with wildcard SSL (DNS-01 via DuckDNS)
- **VPN**: WireGuard (wg-easy) with split tunnelling
- **Remote Access**: Tailscale overlay network as CGNAT workaround
- **Monitoring**: Prometheus + Grafana + Loki + Promtail
- **Backups**: Restic (encrypted, 7 daily / 4 weekly / 3 monthly retention)
- **Security**: UFW firewall, Fail2Ban, unattended security upgrades
- **DNS**: DuckDNS with automated cron-based IP updater

## Key Features

- Wildcard SSL certificate covering all subdomains via DNS-01 challenge
- Split-tunnel WireGuard VPN — only homelab traffic routes through VPN, preserving normal internet for clients
- Tailscale overlay network bypasses ISP CGNAT without a VPS or port forwarding
- Grafana dashboards for host metrics, container metrics, and log exploration
- Automated encrypted backups running nightly via cron
- Fail2Ban bans IPs after 5 failed SSH attempts within 10 minutes

## Project Structure

    /opt/homelab/
    ├── docker-compose.yml        # All 15 services defined as code
    ├── .env.example              # Variable template (no secrets committed)
    ├── configs/
    │   ├── prometheus/           # Scrape configs
    │   ├── loki/                 # Log storage and retention
    │   └── promtail/             # Docker log shipping
    └── scripts/
        ├── ddns-update.sh        # DuckDNS IP updater (cron, every 5 min)
        └── backup.sh             # Restic backup (cron, nightly 02:00)

## Lessons Learned

- Docker and UFW interact at the iptables level. Reloading UFW flushes Docker routing rules. Fix: set DEFAULT_FORWARD_POLICY=ACCEPT and restart Docker.
- bcrypt hashes containing dollar signs must be double-escaped in Docker Compose env files to prevent variable interpolation.
- ISP CGNAT blocks all inbound port forwarding. Tailscale solves this without a VPS.
- Let's Encrypt DNS-01 challenges need TXT record propagation time — 120 seconds is sufficient for DuckDNS.
