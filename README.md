# Lua To-Do CLI

Pequeno gerenciador de tarefas em linha de comando escrito em Lua.

## Requisitos
- Lua 5.3+ ou LuaJIT

## Como usar
- Adicionar: `lua main.lua add "Comprar pão"`
- Listar pendentes: `lua main.lua list`
- Listar todas: `lua main.lua list all`
- Marcar/desmarcar: `lua main.lua done 2`
- Remover: `lua main.lua rm 3`

O arquivo `tasks.db` é gerado automaticamente na mesma pasta.