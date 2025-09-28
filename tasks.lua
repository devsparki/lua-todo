-- tasks.lua
local M = {}
local dbfile = "tasks.db"

local function read_file(path)
  local f = io.open(path, "r")
  if not f then return nil end
  local content = f:read("*a")
  f:close()
  return content
end

local function write_file(path, content)
  local f = io.open(path, "w")
  if not f then return false end
  f:write(content)
  f:close()
  return true
end

local function serialize(tbl)
  local parts = {"["}
  for i, t in ipairs(tbl) do
    local p = string.format('{"id":%d,"title":"%s","done":%s}',
      t.id,
      t.title:gsub('"', '\"'),
      t.done and "true" or "false")
    table.insert(parts, p)
    if i < #tbl then table.insert(parts, ",") end
  end
  table.insert(parts, "]")
  return table.concat(parts)
end

local function deserialize(s)
  if not s or s == "" then return {} end
  local res = {}
  for id, title, done in s:gmatch('{"id":(%d+),"title":"(.-)","done":(true|false)}') do
    table.insert(res, { id = tonumber(id), title = title:gsub('\"', '"'), done = (done=="true") })
  end
  return res
end

function M.load()
  local raw = read_file(dbfile) or ""
  local tasks = deserialize(raw)
  return tasks
end

function M.save(tasks)
  local s = serialize(tasks)
  return write_file(dbfile, s)
end

function M.add(tasks, title)
  local maxid = 0
  for _, t in ipairs(tasks) do if t.id > maxid then maxid = t.id end end
  local item = { id = maxid + 1, title = title, done = false }
  table.insert(tasks, item)
  M.save(tasks)
  return item
end

function M.list(tasks, show_all)
  for _, t in ipairs(tasks) do
    if show_all or not t.done then
      local status = t.done and "[x]" or "[ ]"
      print(string.format("%d. %s %s", t.id, status, t.title))
    end
  end
end

function M.toggle(tasks, id)
  for _, t in ipairs(tasks) do
    if t.id == id then
      t.done = not t.done
      M.save(tasks)
      return t
    end
  end
  return nil
end

function M.remove(tasks, id)
  for i, t in ipairs(tasks) do
    if t.id == id then
      table.remove(tasks, i)
      M.save(tasks)
      return t
    end
  end
  return nil
end

return M