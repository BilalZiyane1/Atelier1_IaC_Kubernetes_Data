#!/usr/bin/env bash
# Renvoie l'adresse IP d'une machine Multipass, au format JSON attendu par Terraform.
# La colonne "IPv4" est repérée par son nom, car sa position change selon les versions.
multipass list --format csv | awk -F, -v nom="$1" '
  NR == 1   { for (i = 1; i <= NF; i++) if ($i == "IPv4") col = i }
  $1 == nom { ip = $col }
  END       { printf "{\"ip\": \"%s\"}\n", ip }'