
if vim.g.loaded_dojo then
  return
end
vim.g.loaded_dojo = true

local challenges = {
  {
    name = "Change inside quotes",
    keys = [[ci" then type, then Esc]],
    task = 'Make the quoted text say:  goodbye',
    start = { 'greeting = "hello world"' },
    target = { 'greeting = "goodbye"' },
  },
  {
    name = "Delete a word",
    keys = "move with w, then daw",
    task = 'Delete the word "sly".',
    start = { "the quick brown sly fox jumps" },
    target = { "the quick brown fox jumps" },
  },
  {
    name = "Change inside parens",
    keys = "ci( then type, then Esc",
    task = "Change the function argument to:  value",
    start = { "print(oldargument)" },
    target = { "print(value)" },
  },
  {
    name = "Delete to a character",
    keys = "df-",
    task = "Delete up to and including the first hyphen.",
    start = { "hello-world-foo" },
    target = { "world-foo" },
  },
  {
    name = "Join lines",
    keys = "J",
    task = "Join the two lines into one (J inserts a space).",
    start = { "roses are red", "violets are blue" },
    target = { "roses are red violets are blue" },
  },
  {
    name = "Duplicate a line",
    keys = "yyp",
    task = "Make a second identical copy of the line.",
    start = { "duplicate this line" },
    target = { "duplicate this line", "duplicate this line" },
  },
  {
    name = "Move a line",
    keys = "dd on 'line C', then p",
    task = "Reorder the lines so they read A, B, C.",
    start = { "line A", "line C", "line B" },
    target = { "line A", "line B", "line C" },
  },
  {
    name = "Dot / cgn repeat",
    keys = [[/foo<CR>  cgn bar <Esc>  then . . ]],
    task = 'Rename every "foo" to "bar".',
    start = { "foo = 1", "foo = 2", "foo = 3" },
    target = { "bar = 1", "bar = 2", "bar = 3" },
  },
  {
    name = "Visual block insert",
    keys = "Ctrl-V (select column), I, type '- ', Esc",
    task = 'Prefix every line with "- ".',
    start = { "alpha", "beta", "gamma" },
    target = { "- alpha", "- beta", "- gamma" },
  },
  {
    name = "Record a macro",
    keys = "qq  I Hello,  <Esc> A ! <Esc> j  q   then @q @q",
    task = 'Wrap each line as:  Hello, <name>!',
    start = { "alice", "bob", "carol" },
    target = { "Hello, alice!", "Hello, bob!", "Hello, carol!" },
  },
  {
    name = "Global delete",
    keys = [[:g/^#/d]],
    task = "Delete every comment line (lines starting with #).",
    start = { "keep 1", "# comment", "keep 2", "# comment", "keep 3" },
    target = { "keep 1", "keep 2", "keep 3" },
  },
  {
    name = "Substitute with capture groups",
    keys = [[:%s/\v(\w+) (\w+)/\2, \1/]],
    task = 'Turn each "First Last" into "Last, First".',
    start = { "John Smith", "Jane Doe" },
    target = { "Smith, John", "Doe, Jane" },
  },
}

local sessions = {}

local function task_lines(c, n)
  return {
    ("  DOJO  %d/%d    %s"):format(n, #challenges, c.name),
    "  " .. string.rep("-", 60),
    "  TASK:      " .. c.task,
    "  PRACTICE:  " .. c.keys,
    "",
    "  Edit the buffer below to match the goal, then run :DojoCheck",
    "  :DojoReset · :DojoNext · :DojoPrev · :tabclose to quit",
  }
end

local function load(arg)
  local n = tonumber(arg)
  if not n or not challenges[n] then
    vim.notify("Dojo: no challenge " .. tostring(arg) .. " (try :Dojo)", vim.log.levels.ERROR)
    return
  end
  local c = challenges[n]

  vim.cmd("tabnew")
  local twin = vim.api.nvim_get_current_win()
  local tbuf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(tbuf, 0, -1, false, task_lines(c, n))
  vim.bo[tbuf].buftype = "nofile"
  vim.bo[tbuf].bufhidden = "wipe"
  vim.bo[tbuf].modifiable = false
  pcall(vim.api.nvim_buf_set_name, tbuf, "[Dojo Task " .. n .. "]")

  vim.cmd("belowright new")
  local wbuf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(wbuf, 0, -1, false, vim.deepcopy(c.start))
  vim.bo[wbuf].buftype = "nofile"
  vim.bo[wbuf].bufhidden = "wipe"
  pcall(vim.api.nvim_buf_set_name, wbuf, "[Dojo Work " .. n .. "]")
  sessions[wbuf] = { idx = n }

  vim.api.nvim_win_set_height(twin, 8)
  vim.api.nvim_win_set_cursor(0, { 1, 0 })
end

local function check()
  local buf = vim.api.nvim_get_current_buf()
  local s = sessions[buf]
  if not s then
    vim.notify("Dojo: run :DojoCheck from inside a challenge's edit buffer.", vim.log.levels.WARN)
    return
  end
  local target = challenges[s.idx].target
  local cur = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  if table.concat(cur, "\n") == table.concat(target, "\n") then
    vim.notify(
      ("PASS  Challenge %d (%s) solved!"):format(s.idx, challenges[s.idx].name),
      vim.log.levels.INFO
    )
  else
    local d = 1
    for i = 1, math.max(#cur, #target) do
      if cur[i] ~= target[i] then
        d = i
        break
      end
    end
    vim.notify(
      ("Not yet. First difference at line %d:\n   yours: %s\n   goal:  %s"):format(
        d, cur[d] or "(missing line)", target[d] or "(extra line)"
      ),
      vim.log.levels.WARN
    )
  end
end

local function reset()
  local buf = vim.api.nvim_get_current_buf()
  local s = sessions[buf]
  if not s then
    return
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.deepcopy(challenges[s.idx].start))
  vim.notify("Dojo: reset challenge " .. s.idx, vim.log.levels.INFO)
end

local function step(delta)
  local buf = vim.api.nvim_get_current_buf()
  local s = sessions[buf]
  local base = s and s.idx or 0
  local target = base + delta
  if challenges[target] then
    load(target)
  else
    vim.notify("Dojo: no more challenges that way.", vim.log.levels.INFO)
  end
end

local function list()
  local lines = {
    "  VIM DOJO   -   :Dojo <n> to start a challenge",
    "  " .. string.rep("-", 56),
    "",
  }
  for i, c in ipairs(challenges) do
    lines[#lines + 1] = ("  %2d.  %-30s  [%s]"):format(i, c.name, c.keys)
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "  In a challenge:  :DojoCheck  :DojoReset  :DojoNext  :DojoPrev"
  lines[#lines + 1] = "  Quit a challenge: :tabclose"

  vim.cmd("tabnew")
  local b = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(b, 0, -1, false, lines)
  vim.bo[b].buftype = "nofile"
  vim.bo[b].bufhidden = "wipe"
  vim.bo[b].modifiable = false
  pcall(vim.api.nvim_buf_set_name, b, "[Dojo]")
end

vim.api.nvim_create_user_command("Dojo", function(opts)
  if opts.args == "" then
    list()
  else
    load(opts.args)
  end
end, { nargs = "?", desc = "Vim Dojo: list or start a practice challenge" })

vim.api.nvim_create_user_command("DojoCheck", check, { desc = "Vim Dojo: check your answer" })
vim.api.nvim_create_user_command("DojoReset", reset, { desc = "Vim Dojo: reset the current challenge" })
vim.api.nvim_create_user_command("DojoNext", function() step(1) end, { desc = "Vim Dojo: next challenge" })
vim.api.nvim_create_user_command("DojoPrev", function() step(-1) end, { desc = "Vim Dojo: previous challenge" })
