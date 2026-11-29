#!/usr/bin/env bash
# verifier-tp.sh — vérification automatique du TP final (chapitre 29)
#
# Usage :
#   ./verifier-tp.sh client                 # à lancer sur cli-lan
#   sudo ./verifier-tp.sh server            # à lancer sur srv-gw
#   ./verifier-tp.sh wan 192.168.1.50       # à lancer depuis l'hôte / le WAN
#
# Les variables GW, LDAP_USER et FTP_HOST sont surchargeables :
#   GW=192.168.56.1 ./verifier-tp.sh client

set -uo pipefail

GW="${GW:-192.168.56.1}"
LDAP_USER="${LDAP_USER:-tpuser}"
FTP_HOST="${FTP_HOST:-ftp.tp.lan}"
FAIL=0

green() { printf '\033[32mOK\033[0m     %s\n' "$1"; }
red()   { printf '\033[31mÉCHEC\033[0m  %s\n' "$1"; FAIL=$((FAIL + 1)); }

check() {
    local label="$1"; shift
    if "$@" >/dev/null 2>&1; then green "$label"; else red "$label"; fi
}

need() {
    command -v "$1" >/dev/null 2>&1 || { echo "Outil manquant : $1" >&2; exit 2; }
}

client_checks() {
    need ip
    need ping
    need getent
    echo "=== Client LAN ==="
    check "Adresse dans le LAN" bash -c "ip -4 addr show | grep -q '192\.168\.56\.'"
    check "Passage par $GW" bash -c "ip route get 1.1.1.1 2>/dev/null | grep -q '$GW'"
    check "Ping passerelle" ping -c 2 -W 1 "$GW"
    check "Ping Internet (NAT)" ping -c 2 -W 1 1.1.1.1

    if command -v dig >/dev/null 2>&1; then
        check "DNS local (routeur.tp.lan)" bash -c "dig +time=2 +tries=1 +short @$GW routeur.tp.lan | grep -q '^192\.168\.56\.1$'"
        check "DNS externe (example.org)" bash -c "dig +time=2 +tries=1 +short @$GW example.org | grep -q ."
    else
        red "DNS : dig absent (installer dnsutils)"
    fi

    check "LDAP ($LDAP_USER)" bash -c "getent passwd '$LDAP_USER' | grep -q '$LDAP_USER'"
    if command -v nc >/dev/null 2>&1; then
        check "FTP port 21" timeout 3 nc -z -w 2 "$FTP_HOST" 21
    else
        red "FTP : nc absent"
    fi
}

server_checks() {
    echo "=== Serveur srv-gw ==="
    check "ip_forward = 1" bash -c '[ "$(sysctl -n net.ipv4.ip_forward)" = "1" ]'
    for service in dnsmasq slapd vsftpd nftables; do
        check "Service $service actif" systemctl is-active --quiet "$service"
    done
    if command -v nft >/dev/null 2>&1 && [ "$(id -u)" -eq 0 ]; then
        check "NAT masquerade présent" bash -c 'nft list table ip nat 2>/dev/null | grep -q masquerade'
    else
        echo "  (contrôle NAT manuel : sudo nft list table ip nat)"
    fi
}

wan_checks() {
    local ip="$1"
    need nc
    echo "=== Depuis le WAN vers $ip (les ports DOIVENT être fermés) ==="
    for port in 21 53 389 40000; do
        if timeout 3 nc -z -w 2 "$ip" "$port" >/dev/null 2>&1; then
            red "Port $port ouvert depuis le WAN"
        else
            green "Port $port fermé depuis le WAN"
        fi
    done
}

case "${1:-client}" in
    client)
        client_checks
        ;;
    server)
        server_checks
        ;;
    wan)
        [[ -n "${2:-}" ]] || { echo "Usage: $0 wan <IP_WAN>" >&2; exit 2; }
        wan_checks "$2"
        ;;
    *)
        echo "Usage: $0 {client|server|wan <IP_WAN>}" >&2
        exit 2
        ;;
esac

echo
if [ "$FAIL" -eq 0 ]; then
    echo "Tous les contrôles sont passés."
else
    echo "$FAIL contrôle(s) en échec."
fi
exit "$FAIL"
