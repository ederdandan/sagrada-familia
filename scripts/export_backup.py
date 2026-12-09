#!/usr/bin/env python3
"""Backup das tabelas públicas do Supabase do Ministério de Música
Sagrada Família em JSON, para reuso em outros projetos.

Uso: python3 scripts/export_backup.py
Lê a URL e a chave anon de js/config.js (chave pública por natureza).
Exporta só as tabelas de repertório, que são públicas no app:
  musicas, missas, missa_itens, momentos_personalizados
NÃO exporta (de propósito):
  perfis              — dados pessoais dos músicos (e-mail, nome, avatar)
  push_subscriptions  — chaves de push dos aparelhos
  app_config          — contém a chave PRIVADA VAPID
  push_envios         — log operacional, sem valor fora do app
Saída: backup/<tabela>.json + backup/manifest.json
"""
import json
import re
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CONFIG = RAIZ / "js" / "config.js"
DESTINO = RAIZ / "backup"
TABELAS = ["musicas", "missas", "missa_itens", "momentos_personalizados"]

texto = CONFIG.read_text(encoding="utf-8")
url = re.search(r"supabaseUrl:\s*'([^']+)'", texto).group(1)
chave = re.search(r"supabaseAnonKey:\s*'([^']+)'", texto).group(1)


def buscar(tabela):
    linhas = []
    offset = 0
    while True:
        req = urllib.request.Request(
            f"{url}/rest/v1/{tabela}?select=*&order=id&limit=1000&offset={offset}",
            headers={"apikey": chave, "Authorization": f"Bearer {chave}"},
        )
        with urllib.request.urlopen(req, timeout=60) as resp:
            lote = json.loads(resp.read().decode("utf-8"))
        linhas.extend(lote)
        if len(lote) < 1000:
            break
        offset += 1000
    return linhas


def main():
    DESTINO.mkdir(exist_ok=True)
    agora = datetime.now(timezone.utc).isoformat(timespec="seconds")
    manifest = {
        "projeto": "Ministério de Música Sagrada Família",
        "origem": url,
        "exportado_em": agora,
        "tabelas": {},
        "excluidas": {
            "perfis": "dados pessoais dos músicos",
            "push_subscriptions": "chaves de push dos aparelhos",
            "app_config": "contém a chave privada VAPID",
            "push_envios": "log operacional",
        },
        "observacao": (
            "Foto do banco no momento da exportação. "
            "Restaurar com: importar cada arquivo na tabela de mesmo nome, "
            "respeitando as chaves (musicas.id, missas.id, missa_itens.id, "
            "momentos_personalizados.slug) e a ordem missas/musicas antes de "
            "missa_itens."
        ),
    }
    for tabela in TABELAS:
        linhas = buscar(tabela)
        (DESTINO / f"{tabela}.json").write_text(
            json.dumps(linhas, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        manifest["tabelas"][tabela] = len(linhas)
        print(f"{tabela}: {len(linhas)} linhas")
    (DESTINO / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print("manifest.json gravado em", DESTINO)


if __name__ == "__main__":
    main()
