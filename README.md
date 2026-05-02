# TesteDB — Lazarus + SQLite

Projeto minimalista em Lazarus demonstrando conexão com banco de dados SQLite.

## Requisitos

- [Lazarus IDE](https://www.lazarus-ide.org/) (qualquer versão recente)
- `sqlite3.dll` na pasta do executável (baixar em [sqlite.org/download](https://www.sqlite.org/download.html))
  - Win64: `sqlite-dll-win64-x64-*.zip`
  - Win32: `sqlite-dll-win32-x86-*.zip`

## Como usar

1. Clone o repositório
2. Copie o `sqlite3.dll` para a pasta do projeto
3. Abra o `TesteDB.lpi` no Lazarus
4. Pressione **F9** para compilar e executar
5. Clique no botão **Conectar**

O arquivo `testedb.db` será criado automaticamente na primeira execução.

## Estrutura

```
TesteDB/
├── sqlite3.dll       ← baixar manualmente (não versionado)
├── TesteDB.lpi
├── TesteDB.lpr
├── uMain.pas
└── uMain.lfm
```

## Pacote necessário

No Lazarus: `Project > Project Inspector > (+) > sqlite3laz`

## Componentes utilizados

- `TSQLite3Connection` — gerencia a conexão com o arquivo `.db`
- `TSQLTransaction` — controla as transações

## Observação

O `sqlite3.dll` **não está incluso** no repositório. Baixe a versão correta para sua arquitetura (32 ou 64 bits) e coloque na pasta do projeto antes de compilar.
