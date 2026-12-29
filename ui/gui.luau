-- Asterium GUI (Wexside-style glass panel, logo + title)
local Gui = {}
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Theme = {
    Bg = Color3.fromRGB(12, 14, 18),
    Panel = Color3.fromRGB(18, 21, 26),
    Panel2 = Color3.fromRGB(22, 26, 32),
    Accent = Color3.fromRGB(0, 170, 255),
    Accent2 = Color3.fromRGB(150, 90, 255),
    Text = Color3.fromRGB(235, 238, 245),
    Sub = Color3.fromRGB(135, 142, 155),
    Line = Color3.fromRGB(32, 36, 44),
    Line2 = Color3.fromRGB(48, 54, 66),
    ToggleOn = Color3.fromRGB(0, 170, 255),
    ToggleOff = Color3.fromRGB(42, 47, 58),
    Chip = Color3.fromRGB(25, 28, 36),
    White = Color3.fromRGB(255, 255, 255),
    Green = Color3.fromRGB(80, 220, 130),
}

local function new(c, p, par)
    local o = Instance.new(c)
    for k, v in pairs(p or {}) do o[k] = v end
    if par then o.Parent = par end
    return o
end

local function corner(p, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, p) end
local function stroke(p, c, t) return new("UIStroke", {Color = c or Theme.Line, Thickness = t or 1}, p) end
local function pad(p, n) return new("UIPadding", {PaddingLeft=UDim.new(0,n), PaddingRight=UDim.new(0,n), PaddingTop=UDim.new(0,n), PaddingBottom=UDim.new(0,n)}, p) end

local function createSnow(screen)
    local layer = new("Frame", {Parent=screen, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ZIndex=0})
    local visible = true
    for i = 1, 35 do
        local s = math.random(2, 4)
        local f = new("Frame", {
            Parent=layer, Size=UDim2.new(0,s,0,s),
            Position=UDim2.new(math.random(),0,math.random(),0),
            BackgroundColor3=Color3.fromRGB(200,210,230),
            BackgroundTransparency=math.random(90,96)/100,
            BorderSizePixel=0, ZIndex=0
        })
        corner(f, s)
        local spd, drift = math.random(15,35)/1000, math.random(-8,8)/1000
        task.spawn(function()
            while f.Parent do
                if visible then
                    local y = f.Position.Y.Scale + spd
                    local x = f.Position.X.Scale + drift
                    if y > 1 then y = -0.05; x = math.random() end
                    f.Position = UDim2.new(x,0,y,0)
                end
                task.wait(1/60)
            end
        end)
    end
    return function(v) visible = v; layer.Visible = v end
end

function Gui.newWindow(cfg)
    local ScreenGui = new("ScreenGui", {
        Name = cfg.Name or "Asterium",
        Parent = game:GetService("CoreGui"),
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    })
    local setSnow = createSnow(ScreenGui)

    local Main = new("Frame", {
        Parent=ScreenGui,
        Size=UDim2.new(0, 1180, 0, 680),
        Position=UDim2.new(0.5, -590, 0.5, -340),
        BackgroundColor3=Theme.Bg,
        BorderSizePixel=0,
        ClipsDescendants=true,
        ZIndex=2
    })
    corner(Main, 14)
    stroke(Main, Theme.Line2, 1)

    -- Левая панель
    local Sidebar = new("Frame", {
        Parent=Main, Size=UDim2.new(0, 200, 1, 0),
        BackgroundColor3=Theme.Panel, BorderSizePixel=0, ZIndex=3
    })
    corner(Sidebar, 14)

    -- Логотип
    local Logo = new("Frame", {
        Parent=Sidebar,
        Size=UDim2.new(0, 26, 0, 26),
        Position=UDim2.new(0, 14, 0, 12),
        BackgroundColor3=Theme.Accent,
        BorderSizePixel=0,
        ZIndex=5
    })
    corner(Logo, 6)
    stroke(Logo, Theme.Accent2, 1)
    new("TextLabel", {
        Parent=Logo, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
        Text="A", Font=Enum.Font.GothamBold, TextSize=16,
        TextColor3=Theme.White, ZIndex=6
    })

    -- Название
    new("TextLabel", {
        Parent=Sidebar,
        Size=UDim2.new(1, -56, 0, 48),
        Position=UDim2.new(0, 46, 0, 10),
        BackgroundTransparency=1,
        Text="ASTERIUM",
        Font=Enum.Font.GothamBold,
        TextSize=16,
        TextColor3=Theme.Text,
        TextXAlignment=Enum.TextXAlignment.Left,
        ZIndex=5
    })

    local Nav = new("ScrollingFrame", {
        Parent=Sidebar, Size=UDim2.new(1, -12, 1, -150), Position=UDim2.new(0, 6, 0, 62),
        BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, CanvasSize=UDim2.new(0,0,0,0)
    })
    new("UIListLayout", {Parent=Nav, Padding=UDim.new(0,4), SortOrder=Enum.SortOrder.LayoutOrder})

    -- Профиль
    local Profile = new("Frame", {
        Parent=Sidebar, Size=UDim2.new(1, -16, 0, 42), Position=UDim2.new(0, 8, 1, -50),
        BackgroundColor3=Theme.Panel2, BorderSizePixel=0, ZIndex=5
    })
    corner(Profile, 8)
    new("TextLabel", {
        Parent=Profile, Size=UDim2.new(1,-40,0,16), Position=UDim2.new(0,32,0,6),
        BackgroundTransparency=1, Text="markushv", Font=Enum.Font.GothamBold,
        TextSize=12, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=6
    })
    new("TextLabel", {
        Parent=Profile, Size=UDim2.new(1,-40,0,12), Position=UDim2.new(0,32,0,22),
        BackgroundTransparency=1, Text="LIFETIME", Font=Enum.Font.Gotham,
        TextSize=10, TextColor3=Theme.Accent, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=6
    })

    -- Центр
    local Mid = new("Frame", {
        Parent=Main, Size=UDim2.new(1, -200 - 320, 1, 0),
        Position=UDim2.new(0, 200, 0, 0), BackgroundColor3=Theme.Panel2,
        BorderSizePixel=0, ZIndex=3
    })
    local MidHeader = new("Frame", {
        Parent=Mid, Size=UDim2.new(1,0,0,48), BackgroundColor3=Theme.Panel,
        BorderSizePixel=0, ZIndex=4
    })
    new("TextLabel", {
        Parent=MidHeader, Size=UDim2.new(0,200,1,0), Position=UDim2.new(0,16,0,0),
        BackgroundTransparency=1, Text="Combat", Font=Enum.Font.GothamBold,
        TextSize=15, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5
    })

    local ColLeft = new("ScrollingFrame", {
        Parent=Mid, Size=UDim2.new(0.5, -12, 1, -60), Position=UDim2.new(0, 8, 0, 52),
        BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, CanvasSize=UDim2.new(0,0,0,0)
    })
    new("UIListLayout", {Parent=ColLeft, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})

    local ColRight = new("ScrollingFrame", {
        Parent=Mid, Size=UDim2.new(0.5, -12, 1, -60), Position=UDim2.new(0.5, 4, 0, 52),
        BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, CanvasSize=UDim2.new(0,0,0,0)
    })
    new("UIListLayout", {Parent=ColRight, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})

    -- Правая панель
    local Right = new("Frame", {
        Parent=Main, Size=UDim2.new(0, 320, 1, 0), Position=UDim2.new(1, -320, 0, 0),
        BackgroundColor3=Theme.Panel, BorderSizePixel=0, ZIndex=3
    })
    corner(Right, 14)
    new("TextLabel", {
        Parent=Right, Size=UDim2.new(1,-24,0,24), Position=UDim2.new(0,12,0,10),
        BackgroundTransparency=1, Text="Nearby enemies", Font=Enum.Font.GothamBold,
        TextSize=13, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5
    })

    local EnemyList = new("ScrollingFrame", {
        Parent=Right, Size=UDim2.new(1,-24,0,190), Position=UDim2.new(0,12,0,38),
        BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, CanvasSize=UDim2.new(0,0,0,0)
    })
    new("UIListLayout", {Parent=EnemyList, Padding=UDim.new(0,4), SortOrder=Enum.SortOrder.LayoutOrder})
    for i = 1, 3 do
        local row = new("Frame", {
            Parent=EnemyList, Size=UDim2.new(1,0,0,34), BackgroundColor3=Theme.Panel2, BorderSizePixel=0
        })
        corner(row, 6)
        new("TextLabel", {
            Parent=row, Size=UDim2.new(0.6,0,1,0), Position=UDim2.new(0,8,0,0),
            BackgroundTransparency=1, Text="ProDuck", Font=Enum.Font.Gotham,
            TextSize=12, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left
        })
        new("TextLabel", {
            Parent=row, Size=UDim2.new(0.3,0,1,0), Position=UDim2.new(0.7,0,0,0),
            BackgroundTransparency=1, Text="16 HP", Font=Enum.Font.Gotham,
            TextSize=11, TextColor3=Theme.Green, TextXAlignment=Enum.TextXAlignment.Right
        })
    end

    new("TextLabel", {
        Parent=Right, Size=UDim2.new(1,-24,0,20), Position=UDim2.new(0,12,0,236),
        BackgroundTransparency=1, Text="Active functions", Font=Enum.Font.GothamBold,
        TextSize=13, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5
    })
    local FuncList = new("ScrollingFrame", {
        Parent=Right, Size=UDim2.new(1,-24,1,-270), Position=UDim2.new(0,12,0,260),
        BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, CanvasSize=UDim2.new(0,0,0,0)
    })
    new("UIListLayout", {Parent=FuncList, Padding=UDim.new(0,4), SortOrder=Enum.SortOrder.LayoutOrder})
    local functions = {"Auto Potion","Auto Totem","Attack Aura","Auto Sprint","Strafe","No Delay","No Slow","No Push","Velocity","Shield","AutoRegister","Client Sounds"}
    for _, name in ipairs(functions) do
        local row = new("TextLabel", {
            Parent=FuncList, Size=UDim2.new(1,0,0,22), BackgroundColor3=Theme.Panel2,
            Text=name, Font=Enum.Font.Gotham, TextSize=11, TextColor3=Theme.Accent,
            TextXAlignment=Enum.TextXAlignment.Left, BorderSizePixel=0
        })
        corner(row, 5)
        pad(row, 4)
    end

    local Pages = {}
    local activeBtn

    local Win = { ScreenGui=ScreenGui, SetSnow=setSnow, Main=Main }
    function Win:SetSize(w,h) Main.Size = UDim2.new(0,w,0,h) end

    function Win:Tab(name)
        local btn = new("TextButton", {
            Parent=Nav, Size=UDim2.new(1,0,0,34), BackgroundColor3=Theme.Panel,
            BackgroundTransparency=1, Text="   "..name, Font=Enum.Font.Gotham,
            TextSize=13, TextColor3=Theme.Sub, TextXAlignment=Enum.TextXAlignment.Left,
            BorderSizePixel=0, AutoButtonColor=false, ZIndex=5
        })
        corner(btn, 8)

        local page = new("ScrollingFrame", {
            Parent=ColLeft, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
            BorderSizePixel=0, CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=2, Visible=false
        })
        local pageR = new("ScrollingFrame", {
            Parent=ColRight, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
            BorderSizePixel=0, CanvasSize=UDim2.new(0,0,0,0), ScrollBarThickness=2, Visible=false
        })
        new("UIListLayout", {Parent=page, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})
        new("UIListLayout", {Parent=pageR, Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder})
        Pages[btn] = {page, pageR}

        btn.MouseButton1Click:Connect(function()
            for b,p in pairs(Pages) do
                local sel = (b == btn)
                p[1].Visible = sel; p[2].Visible = sel
                TweenService:Create(b, TweenInfo.new(0.15), {
                    TextColor3 = sel and Theme.Text or Theme.Sub,
                    BackgroundTransparency = sel and 0 or 1
                }):Play()
            end
            activeBtn = btn
        end)

        local Tab = {}
        function Tab:Section(text)
            return new("TextLabel", {
                Parent=page, Size=UDim2.new(1,0,0,20), BackgroundTransparency=1,
                Text=text, Font=Enum.Font.GothamBold, TextSize=12,
                TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left
            })
        end

        function Tab:Toggle(cfg)
            local holder = new("Frame", {Parent=page, Size=UDim2.new(1,0,0,30), BackgroundColor3=Theme.Panel, BorderSizePixel=0})
            corner(holder, 6)
            new("TextLabel", {
                Parent=holder, Size=UDim2.new(1,-56,1,0), Position=UDim2.new(0,10,0,0),
                BackgroundTransparency=1, Text=cfg.Name, Font=Enum.Font.Gotham,
                TextSize=12, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left
            })
            local sw = new("Frame", {
                Parent=holder, Size=UDim2.new(0,36,0,18), Position=UDim2.new(1,-46,0.5,-9),
                BackgroundColor3=cfg.CurrentValue and Theme.ToggleOn or Theme.ToggleOff, BorderSizePixel=0
            })
            corner(sw, 9)
            local knob = new("Frame", {
                Parent=sw, Size=UDim2.new(0,14,0,14),
                Position=cfg.CurrentValue and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7),
                BackgroundColor3=Theme.White, BorderSizePixel=0
            })
            corner(knob, 7)
            local state = cfg.CurrentValue or false
            local btn = new("TextButton", {Parent=holder, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=""})
            btn.MouseButton1Click:Connect(function()
                state = not state
                if cfg.Callback then cfg.Callback(state) end
                TweenService:Create(sw, TweenInfo.new(0.15), {BackgroundColor3=state and Theme.ToggleOn or Theme.ToggleOff}):Play()
                TweenService:Create(knob, TweenInfo.new(0.15), {
                    Position = state and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
                }):Play()
            end)
            return holder
        end

        function Tab:ToggleRight(cfg)
            local holder = new("Frame", {Parent=pageR, Size=UDim2.new(1,0,0,30), BackgroundColor3=Theme.Panel, BorderSizePixel=0})
            corner(holder, 6)
            new("TextLabel", {
                Parent=holder, Size=UDim2.new(1,-56,1,0), Position=UDim2.new(0,10,0,0),
                BackgroundTransparency=1, Text=cfg.Name, Font=Enum.Font.Gotham,
                TextSize=12, TextColor3=Theme.Text, TextXAlignment=Enum.TextXAlignment.Left
            })
            local sw = new("Frame", {
                Parent=holder, Size=UDim2.new(0,36,0,18), Position=UDim2.new(1,-46,0.5,-9),
                BackgroundColor3=cfg.CurrentValue and Theme.ToggleOn or Theme.ToggleOff, BorderSizePixel=0
            })
            corner(sw, 9)
            local knob = new("Frame", {
                Parent=sw, Size=UDim2.new(0,14,0,14),
                Position=cfg.CurrentValue and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7),
                BackgroundColor3=Theme.White, BorderSizePixel=0
            })
            corner(knob, 7)
            local state = cfg.CurrentValue or false
            local btn = new("TextButton", {Parent=holder, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=""})
            btn.MouseButton1Click:Connect(function()
                state = not state
                if cfg.Callback then cfg.Callback(state) end
                TweenService:Create(sw, TweenInfo.new(0.15), {BackgroundColor3=state and Theme.ToggleOn or Theme.ToggleOff}):Play()
                TweenService:Create(knob, TweenInfo.new(0.15), {
                    Position = state and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
                }):Play()
            end)
            return holder
        end

        function Tab:Button(cfg)
            local b = new("TextButton", {
                Parent=page, Size=UDim2.new(1,0,0,30), BackgroundColor3=Theme.Panel,
                Text=cfg.Name, Font=Enum.Font.Gotham, TextSize=12,
                TextColor3=Theme.Text, BorderSizePixel=0, AutoButtonColor=false
            })
            corner(b, 6)
            b.MouseButton1Click:Connect(function()
                if cfg.Callback then cfg.Callback() end
            end)
            return b
        end

        return Tab
    end

    local CloseBtn = new("TextButton", {
        Parent=Main, Size=UDim2.new(0,28,0,28), Position=UDim2.new(1,-38,0,8),
        BackgroundColor3=Theme.Panel, Text="✕", Font=Enum.Font.GothamBold,
        TextSize=13, TextColor3=Theme.Sub, BorderSizePixel=0, AutoButtonColor=false, ZIndex=10
    })
    corner(CloseBtn, 6)
    CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

    local dragging, dragStart, startPos
    MidHeader.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local d = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                                      startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.KeyCode == Enum.KeyCode.RightControl then
            Main.Visible = not Main.Visible
        end
    end)

    return Win
end

return Gui
