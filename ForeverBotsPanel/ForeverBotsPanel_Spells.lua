-- ForeverBots Panel: the Spells tab inside the Bot Window (/fbp bots).
--
-- Shows every active spell learned by the selected bot plus every spell of its
-- active pet, with exact Spell IDs and pet autocast state (SPELLS_REQ / SPELLS_RESP).
-- Left-click casts the spell (cast / petcast) on your target; right-click toggles
-- autocast on autocastable pet abilities (petauto <id> on|off); Shift-click prints
-- the spell name and numeric Spell ID to chat for easy macro creation.

local ADDON, ns = ...
local K = ns.Manager and ns.Manager.Kit
if not (K and ns.Manager.AddPage) then return end
local T, I = K.T, K.I

if ns.Net and ns.Net.ANSWERS then ns.Net.ANSWERS["SPELLS_RESP"] = true end

local ROW_H = 24
local ROWS  = 11
local LIST_TOP = 54

local sp = {
    botId   = nil,
    petName = "",
    entries = {},       -- { kind = "B"|"P", id = num, auto = -1|0|1, name = str, icon = tex }
    filter  = "all",    -- "all" | "bot" | "pet"
    search  = "",
    offset  = 0,
    loading = false,
    err     = nil,
    pane    = nil,
}

local function UI() return K.UI() end
local function Net() return ns.Net end

local function SpellNameAndIcon(id)
    local name, icon
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, info = pcall(C_Spell.GetSpellInfo, id)
        if ok and type(info) == "table" then
            name = info.name
            icon = info.iconID
        end
    end
    if not name and GetSpellInfo then
        local ok, n, _, tex = pcall(GetSpellInfo, id)
        if ok then name, icon = n, tex end
    end
    if not icon then
        if C_Spell and C_Spell.GetSpellTexture then
            local ok, tex = pcall(C_Spell.GetSpellTexture, id)
            if ok then icon = tex end
        elseif GetSpellTexture then
            local ok, tex = pcall(GetSpellTexture, id)
            if ok then icon = tex end
        end
    end
    return name or ("Spell #" .. tostring(id)), icon or (I .. "INV_Misc_QuestionMark")
end

local function ParseResponse(fields)
    local out = {}
    local guid = tonumber(fields and fields[1]) or 0
    local petName = (fields and fields[2]) or ""
    for i = 3, #(fields or {}) do
        local rec = fields[i]
        if type(rec) == "string" then
            local kind, idStr, autoStr = strsplit(",", rec)
            local id = tonumber(idStr)
            local autoState = tonumber(autoStr) or -1
            if (kind == "B" or kind == "P") and id and id > 0 then
                local name, icon = SpellNameAndIcon(id)
                out[#out + 1] = { kind = kind, id = id, auto = autoState, name = name, icon = icon }
            end
        end
    end
    table.sort(out, function(a, b)
        if a.kind ~= b.kind then return a.kind == "P" end -- active pet spells first
        if a.name ~= b.name then return a.name < b.name end
        return a.id < b.id
    end)
    return guid, petName, out
end

local function Filtered()
    local q = strlower(strtrim(sp.search or ""))
    local out = {}
    for _, e in ipairs(sp.entries) do
        local ok = (sp.filter == "all")
            or (sp.filter == "bot" and e.kind == "B")
            or (sp.filter == "pet" and e.kind == "P")
        if ok and q ~= "" then
            ok = strfind(strlower(e.name), q, 1, true) ~= nil
                or strfind(tostring(e.id), q, 1, true) ~= nil
        end
        if ok then out[#out + 1] = e end
    end
    return out
end

local function Counts()
    local b, p = 0, 0
    for _, e in ipairs(sp.entries) do
        if e.kind == "P" then p = p + 1 else b = b + 1 end
    end
    return b + p, b, p
end

local Refresh

local function Request(bot)
    if not (bot and bot.id and bot.online) then
        sp.botId = bot and bot.id or nil
        sp.petName = ""
        sp.entries = {}
        sp.err = bot and not bot.online and T("Bot is offline.") or nil
        sp.loading = false
        if Refresh then Refresh(bot) end
        return
    end
    if sp.botId ~= bot.id then
        sp.botId = bot.id
        sp.petName = ""
        sp.entries = {}
        sp.offset = 0
        sp.err = nil
    end
    sp.loading = true
    if Refresh then Refresh(bot) end
    local reqBotId = bot.id
    Net().Request("SPELLS_REQ", { tostring(reqBotId) }, function(fields, why)
        if sp.botId ~= reqBotId then return end
        sp.loading = false
        if not fields then
            sp.err = T("No answer from the server (%s)."):format(tostring(why))
        else
            local _, petName, list = ParseResponse(fields)
            sp.petName = petName
            sp.entries = list
            sp.err = nil
        end
        if Refresh then Refresh(K.SelectedBot()) end
    end)
end

Refresh = function(bot)
    local p = sp.pane
    if not p then return end
    local th = UI().THEME
    local total, nBot, nPet = Counts()

    local function PaintChip(btn, key, label)
        local active = (sp.filter == key)
        if btn.bg then
            local bgc = active and { 0.19, 0.22, 0.29, 1 } or th.btn
            btn.bg:SetColorTexture(bgc[1], bgc[2], bgc[3], bgc[4] or 1)
        end
        if btn.label then
            btn.label:SetText(label)
            local c = active and th.gold or th.text
            btn.label:SetTextColor(c[1], c[2], c[3])
        end
    end
    PaintChip(p.fAll, "all", T("All (%d)"):format(total))
    PaintChip(p.fBot, "bot", T("Bot (%d)"):format(nBot))
    PaintChip(p.fPet, "pet", T("Pet (%d)"):format(nPet))

    if sp.err then
        p.info:SetText(sp.err)
        p.info:SetTextColor(th.bad[1], th.bad[2], th.bad[3])
    elseif not (bot and bot.online) then
        p.info:SetText(T("Select an online bot to inspect its spells."))
        p.info:SetTextColor(th.muted[1], th.muted[2], th.muted[3])
    elseif sp.loading and total == 0 then
        p.info:SetText(T("Loading spells..."))
        p.info:SetTextColor(th.gold[1], th.gold[2], th.gold[3])
    else
        local petTxt = (sp.petName ~= "") and (T("Pet: ") .. sp.petName) or T("No active pet")
        p.info:SetText(petTxt .. "   |cff8fa3b8" .. T("Left-click: Cast · Right-click Pet: Autocast · Shift-click: ID") .. "|r")
        p.info:SetTextColor(th.text[1], th.text[2], th.text[3])
    end

    local list = Filtered()
    local maxOff = math.max(0, #list - ROWS)
    if sp.offset > maxOff then sp.offset = maxOff end

    for i = 1, ROWS do
        local row = p.rows[i]
        local e = list[i + sp.offset]
        if e then
            row.entry = e
            row.icon:SetTexture(e.icon)
            row.name:SetText(e.name)
            if e.kind == "P" then
                row.name:SetTextColor(0.58, 0.86, 1.0)
            else
                row.name:SetTextColor(th.text[1], th.text[2], th.text[3])
            end
            row.idText:SetText("#" .. tostring(e.id))

            if e.kind == "P" then
                if e.auto == 1 then
                    row.badge:SetText("|cff4ce07a[PET · AUTO ON]|r")
                elseif e.auto == 0 then
                    row.badge:SetText("|cffe06666[PET · AUTO OFF]|r")
                else
                    row.badge:SetText("|cff9fd4ff[PET]|r")
                end
                row.badge:Show()
            else
                row.badge:SetText("")
                row.badge:Hide()
            end
            row:Show()
        else
            row.entry = nil
            row:Hide()
        end
    end

    if #list > ROWS then
        p.scrollInfo:SetText(T("%d–%d / %d (scroll)"):format(sp.offset + 1, math.min(sp.offset + ROWS, #list), #list))
        p.scrollInfo:Show()
    elseif #list > 0 then
        p.scrollInfo:SetText(T("%d spell(s)"):format(#list))
        p.scrollInfo:Show()
    else
        p.scrollInfo:Hide()
    end
end

local function Build(parent)
    sp.pane = parent
    local th = UI().THEME

    -- Top filter chips + search box
    local function MakeChip(x, w, key, label)
        local b = CreateFrame("Button", nil, parent)
        b:SetSize(w, 22)
        b:SetPoint("TOPLEFT", parent, "TOPLEFT", x, 0)
        b.bd = UI().Tex(b, "BACKGROUND", th.border)
        b.bd:SetAllPoints()
        b.bg = UI().Tex(b, "BORDER", th.btn)
        b.bg:SetPoint("TOPLEFT", 1, -1)
        b.bg:SetPoint("BOTTOMRIGHT", -1, 1)
        b.label = UI().NewText(b, 10, th.text)
        b.label:SetPoint("CENTER")
        b.label:SetText(label)
        b:SetScript("OnClick", function()
            sp.filter = key
            sp.offset = 0
            Refresh(K.SelectedBot())
        end)
        b:SetScript("OnEnter", function(self)
            self.bg:SetColorTexture(0.22, 0.25, 0.33, 1)
        end)
        b:SetScript("OnLeave", function() Refresh(K.SelectedBot()) end)
        return b
    end

    parent.fAll = MakeChip(0, 74, "all", T("All (0)"))
    parent.fBot = MakeChip(78, 74, "bot", T("Bot (0)"))
    parent.fPet = MakeChip(156, 74, "pet", T("Pet (0)"))

    local sbox = K.Box(parent, th.header)
    sbox:SetSize(K.PANE_W - 238, 22)
    sbox:SetPoint("TOPLEFT", parent, "TOPLEFT", 238, 0)
    local sb = CreateFrame("EditBox", nil, sbox)
    sb:SetPoint("TOPLEFT", sbox, "TOPLEFT", 2, -1)
    sb:SetPoint("BOTTOMRIGHT", sbox, "BOTTOMRIGHT", -2, 1)
    sb:SetAutoFocus(false)
    sb:SetFontObject(GameFontHighlightSmall)
    sb:SetTextInsets(4, 4, 0, 0)
    local ph = UI().NewText(sb, 10, th.muted)
    ph:SetPoint("LEFT", sb, "LEFT", 6, 0)
    ph:SetText(T("Search spell or ID..."))
    sb:SetScript("OnTextChanged", function(self)
        sp.search = self:GetText() or ""
        sp.offset = 0
        ph:SetShown(sp.search == "")
        Refresh(K.SelectedBot())
    end)
    sb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    sb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    parent.searchBox = sb

    -- Info / pet bar
    parent.info = UI().NewText(parent, 10, th.muted)
    parent.info:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -28)
    parent.info:SetWidth(K.PANE_W)
    parent.info:SetJustifyH("LEFT")

    -- Scrollable spell list container
    local box = K.Box(parent, th.header)
    box:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -LIST_TOP)
    box:SetSize(K.PANE_W, ROWS * ROW_H + 4)
    box:EnableMouseWheel(true)
    box:SetScript("OnMouseWheel", function(_, delta)
        sp.offset = math.max(0, sp.offset - delta * 2)
        Refresh(K.SelectedBot())
    end)

    parent.rows = {}
    for i = 1, ROWS do
        local r = CreateFrame("Button", nil, box)
        r:SetSize(K.PANE_W - 4, ROW_H - 1)
        r:SetPoint("TOPLEFT", box, "TOPLEFT", 2, -2 - (i - 1) * ROW_H)
        r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        r.bg = UI().Tex(r, "BACKGROUND", (i % 2 == 0) and th.btn or th.header)
        r.bg:SetAllPoints()
        r.bg:SetAlpha(0.55)

        r.icon = r:CreateTexture(nil, "ARTWORK")
        r.icon:SetSize(19, 19)
        r.icon:SetPoint("LEFT", r, "LEFT", 4, 0)
        r.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        r.name = UI().NewText(r, 11, th.text)
        r.name:SetPoint("LEFT", r.icon, "RIGHT", 6, 0)
        r.name:SetWidth(220)
        r.name:SetJustifyH("LEFT")

        r.idText = UI().NewText(r, 10, th.gold)
        r.idText:SetPoint("RIGHT", r, "RIGHT", -6, 0)
        r.idText:SetWidth(72)
        r.idText:SetJustifyH("RIGHT")

        r.badge = UI().NewText(r, 10, th.muted)
        r.badge:SetPoint("RIGHT", r.idText, "LEFT", -6, 0)
        r.badge:SetWidth(145)
        r.badge:SetJustifyH("RIGHT")

        r:SetScript("OnEnter", function(self)
            self.bg:SetAlpha(0.95)
            local e = self.entry
            if not e then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            if GameTooltip.SetSpellByID then
                pcall(GameTooltip.SetSpellByID, GameTooltip, e.id)
            else
                GameTooltip:SetText(e.name, 1, 1, 1)
            end
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(string.format("Spell ID: %d (%s)", e.id, e.kind == "P" and "Pet" or "Bot"), 0.55, 0.85, 1.0)
            if e.kind == "P" and e.auto ~= -1 then
                GameTooltip:AddLine(T("Left-click: Pet Cast  |  Right-click: Toggle Autocast  |  Shift-click: Print ID"), 0.7, 0.7, 0.7)
            else
                GameTooltip:AddLine(T("Left-click: Cast on target  |  Shift-click: Print ID"), 0.7, 0.7, 0.7)
            end
            GameTooltip:Show()
        end)
        r:SetScript("OnLeave", function(self)
            self.bg:SetAlpha(0.55)
            GameTooltip:Hide()
        end)
        r:SetScript("OnClick", function(self, btn)
            local e = self.entry
            if not e then return end
            if IsShiftKeyDown and IsShiftKeyDown() then
                local line = string.format("[%s] Spell ID: %d (%s)", e.name, e.id, e.kind == "P" and "Pet" or "Bot")
                if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
                    DEFAULT_CHAT_FRAME:AddMessage("|cff9fd4ffForeverBotsPanel:|r " .. line)
                end
                return
            end
            local bot = K.SelectedBot()
            if not (bot and bot.online) then return end
            if btn == "RightButton" and e.kind == "P" and e.auto ~= -1 then
                local want = (e.auto == 1) and "off" or "on"
                K.Order("petauto", tostring(e.id), want)
                e.auto = (want == "on") and 1 or 0
                Refresh(bot)
                K.After(1.2, function() Request(K.SelectedBot()) end)
                return
            end
            if e.kind == "P" then
                K.Order("petcast", tostring(e.id))
            else
                K.Order("cast", tostring(e.id))
            end
        end)
        parent.rows[i] = r
    end

    parent.scrollInfo = UI().NewText(parent, 10, th.muted)
    parent.scrollInfo:SetPoint("TOPRIGHT", box, "BOTTOMRIGHT", -2, -4)
end

ns.Manager.AddPage("spells", {
    every   = 15,
    build   = Build,
    refresh = Refresh,
    request = Request,
}, "Spells", I .. "INV_Misc_Book_09", 6)
