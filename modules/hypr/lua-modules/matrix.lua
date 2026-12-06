-- Matrix (3x3, 4x4 etc) Workspace Layouts
-- Change/add binds at bottom of file
-- Change animation style in below function

matrixSize = 3 -- Change me if you want, does YourNum x YourNum

local function set_ws_style(style)
    for _, leaf in ipairs({ "workspaces", "workspacesIn", "workspacesOut" }) do
        hl.animation({
            leaf = leaf,
            enabled = true,
            speed = 1.94,
            bezier = "almostLinear",
            style = style, -- Dynamic left/right/up/down, do not change
        })
    end
end

hl.on("hyprland.start", function()
  hl.dispatch(hl.dsp.focus({ workspace = "4" }))
end)

matrixMax = (matrixSize - 1)

local function clamp(n)
        return math.max(0, math.min(n, matrixMax))
end

function moveWorkspace(dir)
    currentWorkspace = hl.get_active_workspace()
    if currentWorkspace == nil or currentWorkspace.id < 1 then
        return
    end
    local row = math.floor(((currentWorkspace.id - 1) / matrixSize))
    local col = ((currentWorkspace.id - 1) % matrixSize)
    local newRow = row
    local newCol = col
    local style

    if dir == "up" then
       newRow = clamp(row - 1)
       style = "slidevert"
    elseif dir == "down" then
        newRow = clamp(row + 1)
        style = "slidevert"
    elseif dir == "left" then
        newCol = clamp(col - 1)
        style = "slide"
    elseif dir == "right" then
        newCol = clamp(col + 1)
        style = "slide"
    else
        return
    end
    newWorkspace = (newRow * matrixSize + newCol + 1)
    if newWorkspace == currentWorkspace.id then
        return
    end
    set_ws_style(style)
    hl.dispatch(hl.dsp.focus({ workspace = newWorkspace }))
end

hl.bind("CTRL + ALT + Up",    function() moveWorkspace("up") end)
hl.bind("CTRL + ALT + Down",  function() moveWorkspace("down") end)
hl.bind("CTRL + ALT + Left",  function() moveWorkspace("left") end)
hl.bind("CTRL + ALT + Right", function() moveWorkspace("right") end)
