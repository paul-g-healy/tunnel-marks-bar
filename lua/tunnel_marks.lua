local M = {}
function M.render()
  local raw = os.getenv("SSH_TUNNELS") or ""
  for item in raw:gmatch("[^,]+") do
    local name, port = item:match("([^:]+):(%d+)")
    if name and port then
      io.write(string.format("%s | %s\n", name, string.rep("#", tonumber(port) % 10 + 1)))
    end
  end
end
return M