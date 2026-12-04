-- office-bears: laptop panel off, two Dell S2725DC (converted from office-bears.conf)
local left  = "desc:Dell Inc. DELL S2725DC 4YQMQC4"
local right = "desc:Dell Inc. DELL S2725DC DR13RC4"

hl.monitor({ output = "eDP-1", disabled = true })
hl.monitor({ output = left,  mode = "2560x1440@143.97", position = "0x0",    scale = "1.0" })
hl.monitor({ output = right, mode = "2560x1440@143.97", position = "2560x0", scale = "1.0" })

hl.workspace_rule({ workspace = "1", monitor = right })
hl.workspace_rule({ workspace = "2", monitor = left })
hl.workspace_rule({ workspace = "3", monitor = left })
hl.workspace_rule({ workspace = "4", monitor = right })
