-- main.lua
local tasks_mod = require("tasks")

local function print_help()
  print([[
To-Do CLI em Lua
Uso:
  lua main.lua add "Comprar leite"      -> adiciona tarefa
  lua main.lua list                     -> lista pendentes
  lua main.lua list all                 -> lista todas (inclui concluídas)
  lua main.lua done 2                   -> marca/desmarca tarefa com id 2
  lua main.lua rm 3                     -> remove tarefa com id 3
  lua main.lua help                     -> mostra essa ajuda
]])
end

local args = {...}
local cmd = args[1]

local tasks = tasks_mod.load()

if not cmd or cmd == "help" then
  print_help()
  os.exit()
end

if cmd == "add" then
  local title = args[2]
  if not title then
    print("Use: lua main.lua add \"Titulo da tarefa\"")
    os.exit(1)
  end
  local item = tasks_mod.add(tasks, title)
  print("Tarefa adicionada: ["..item.id.."] "..item.title)
  os.exit()
end

if cmd == "list" then
  local opt = args[2]
  if opt == "all" then
    tasks_mod.list(tasks, true)
  else
    tasks_mod.list(tasks, false)
  end
  os.exit()
end

if cmd == "done" then
  local id = tonumber(args[2])
  if not id then
    print("Use: lua main.lua done <id>")
    os.exit(1)
  end
  local t = tasks_mod.toggle(tasks, id)
  if t then
    print("Tarefa atualizada: ["..t.id.."] "..(t.done and "CONCLUÍDA" or "PENDENTE"))
  else
    print("Tarefa com id "..id.." não encontrada.")
  end
  os.exit()
end

if cmd == "rm" or cmd == "remove" then
  local id = tonumber(args[2])
  if not id then
    print("Use: lua main.lua rm <id>")
    os.exit(1)
  end
  local t = tasks_mod.remove(tasks, id)
  if t then
    print("Removida tarefa: ["..t.id.."] "..t.title)
  else
    print("Tarefa com id "..id.." não encontrada.")
  end
  os.exit()
end

print("Comando desconhecido: "..tostring(cmd))
print_help()