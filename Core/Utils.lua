-- Atlasloot Classic Forever Prettier - Utility & Skinning Helpers
local addonName, Prettier = ...
local Utils = {}
Prettier.Utils = Utils

local Media = Prettier.Media
local Colors = Media.Colors

Utils.SkinnedFrames = setmetatable({}, { __mode = "k" })

--- Applies any given backdrop table (e.g. Media.Backdrops.Inset / Row / Popup) with Mixin fallback
function Utils.SetBackdrop(frame, backdrop, bgColor, borderColor)
    if not frame or type(frame) ~= "table" then return end
    backdrop = backdrop or Media.Backdrops.Inset
    bgColor = bgColor or Colors.Surface
    borderColor = borderColor or Colors.Border

    Utils.SkinnedFrames[frame] = {
        backdrop = backdrop,
        bgColor = bgColor,
        borderColor = borderColor,
    }

    if not frame.SetBackdrop and _G.BackdropTemplateMixin then
        Mixin(frame, _G.BackdropTemplateMixin)
        if frame.OnBackdropLoaded then
            pcall(frame.OnBackdropLoaded, frame)
        end
    end

    if frame.SetBackdrop then
        frame:SetBackdrop(backdrop)
        frame:SetBackdropColor(unpack(bgColor))
        frame:SetBackdropBorderColor(unpack(borderColor))
    else
        Utils.CreateBorderLines(frame, borderColor)
    end
end

function Utils.RefreshAllBackdrops()
    for frame, info in pairs(Utils.SkinnedFrames) do
        if frame and frame.SetBackdrop and info then
            frame:SetBackdrop(info.backdrop or Media.Backdrops.Inset)
            frame:SetBackdropColor(unpack(info.bgColor or Colors.Surface))
            frame:SetBackdropBorderColor(unpack(info.borderColor or Colors.Border))
        end
    end
end

--- Applies the authentic Blizzard Inset backdrop (Tooltip-Border with Bronze/Gold edge)
function Utils.SetInsetBackdrop(frame, bgColor, borderColor)
    return Utils.SetBackdrop(frame, Media.Backdrops.Inset, bgColor, borderColor)
end

--- Applies a modern flat backdrop with 1px border to any frame
function Utils.SetBackdropModern(frame, bgColor, borderColor)
    if not frame or type(frame) ~= "table" then return end
    bgColor = bgColor or Colors.Surface
    borderColor = borderColor or Colors.Border

    if frame.SetBackdrop then
        frame:SetBackdrop(Media.Backdrops.Inset)
        frame:SetBackdropColor(unpack(bgColor))
        frame:SetBackdropBorderColor(unpack(borderColor))
    else
        Utils.CreateBorderLines(frame, borderColor)
        if not frame.__prettierBg and frame.CreateTexture then
            frame.__prettierBg = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
            frame.__prettierBg:SetAllPoints(frame)
            frame.__prettierBg:SetColorTexture(unpack(bgColor))
        elseif frame.__prettierBg then
            frame.__prettierBg:SetColorTexture(unpack(bgColor))
        end
    end
end

--- Creates 4 crisp 1px border lines around a frame
function Utils.CreateBorderLines(frame, borderColor, offset)
    if not frame or type(frame) ~= "table" or not frame.CreateTexture then return end
    borderColor = borderColor or Colors.Border
    offset = offset or 0

    if not frame.__prettierBorders then
        local t = frame:CreateTexture(nil, "BORDER", nil, 6)
        t:SetPoint("TOPLEFT", frame, "TOPLEFT", -offset, offset)
        t:SetPoint("BOTTOMRIGHT", frame, "TOPRIGHT", offset, offset - 1)
        t:SetColorTexture(unpack(borderColor))

        local b = frame:CreateTexture(nil, "BORDER", nil, 6)
        b:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", -offset, -offset + 1)
        b:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", offset, -offset)
        b:SetColorTexture(unpack(borderColor))

        local l = frame:CreateTexture(nil, "BORDER", nil, 6)
        l:SetPoint("TOPLEFT", frame, "TOPLEFT", -offset, offset)
        l:SetPoint("BOTTOMRIGHT", frame, "BOTTOMLEFT", -offset + 1, -offset)
        l:SetColorTexture(unpack(borderColor))

        local r = frame:CreateTexture(nil, "BORDER", nil, 6)
        r:SetPoint("TOPLEFT", frame, "TOPRIGHT", offset - 1, offset)
        r:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", offset, -offset)
        r:SetColorTexture(unpack(borderColor))

        frame.__prettierBorders = { t = t, b = b, l = l, r = r }
    else
        for _, line in pairs(frame.__prettierBorders) do
            line:SetColorTexture(unpack(borderColor))
        end
    end
end

--- Sets color for border lines
function Utils.SetBorderColor(frame, color)
    if not frame or type(frame) ~= "table" or not color then return end
    if Utils.SkinnedFrames[frame] then
        Utils.SkinnedFrames[frame].borderColor = color
    end
    if frame.__prettierBorders then
        for _, line in pairs(frame.__prettierBorders) do
            line:SetColorTexture(unpack(color))
        end
    elseif frame.SetBackdropBorderColor then
        frame:SetBackdropBorderColor(unpack(color))
    end
end

--- Sets background color for backdrop or modern bg
function Utils.SetBackgroundColor(frame, color)
    if not frame or type(frame) ~= "table" or not color then return end
    if Utils.SkinnedFrames[frame] then
        Utils.SkinnedFrames[frame].bgColor = color
    end
    if frame.SetBackdropColor then
        frame:SetBackdropColor(unpack(color))
    elseif frame.__prettierBg then
        frame.__prettierBg:SetColorTexture(unpack(color))
    end
end

--- Strips default Blizzard textures from a frame
function Utils.StripTextures(frame, kill)
    if not frame or not frame.GetNumRegions then return end
    local thumb = (frame.GetThumbTexture and frame:GetThumbTexture()) or nil
    for i = 1, frame:GetNumRegions() do
        local region = select(i, frame:GetRegions())
        if region and region:GetObjectType() == "Texture"
            and region ~= thumb
            and not region.__isPrettierScrollTex then
            if kill and region.Kill then
                region:Kill()
            else
                region:SetTexture(nil)
                region:SetAlpha(0)
            end
        end
    end
end

--- Zooms in an icon by stripping the default border
function Utils.CropIcon(texture)
    if not texture then return end
    texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
end

--- Applies the authentic Blizzard UI icon frame (Interface\Buttons\UI-Quickslot2) around an icon texture
function Utils.ApplyIconBorder(icon, borderTex, iconSize)
    if not icon then return nil end
    local parent = icon:GetParent()
    local border = borderTex or icon.__blizzBorder
    if not border and parent and parent.CreateTexture then
        border = parent:CreateTexture(nil, "OVERLAY", nil, 2)
    end
    if not border then return nil end
    icon.__blizzBorder = border
    if border.SetDrawLayer then
        border:SetDrawLayer("OVERLAY", 2)
    end
    local w = iconSize or icon:GetWidth()
    if not w or w <= 0 then w = 20 end
    local bSize = math.floor(w * (37 / 22) + 0.5)
    border:SetTexture("Interface\\Buttons\\UI-Quickslot2")
    border:SetTexCoord(0, 1, 0, 1)
    border:SetVertexColor(1, 1, 1, 1)
    border:ClearAllPoints()
    border:SetPoint("CENTER", icon, "CENTER", 0, 0)
    border:SetSize(bSize, bSize)
    border:Show()
    return border
end

--- Returns quality RGB colors with fallback
function Utils.GetQualityColor(qualityID)
    if not qualityID then
        return unpack(Colors.Quality[1])
    end
    if _G.ITEM_QUALITY_COLORS and _G.ITEM_QUALITY_COLORS[qualityID] then
        local q = _G.ITEM_QUALITY_COLORS[qualityID]
        return q.r, q.g, q.b
    end
    local fallback = Colors.Quality[qualityID] or Colors.Quality[1]
    return unpack(fallback)
end

--- Styles a standard button into a modern button
function Utils.SkinButton(button)
    if not button or button.__isSkinnedByPrettier then return end
    button.__isSkinnedByPrettier = true

    -- Background
    local bg = button:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints(button)
    bg:SetColorTexture(unpack(Colors.Element))
    button.__btnBg = bg

    -- Border
    Utils.CreateBorderLines(button, Colors.Border)

    -- Hover highlight
    local hl = button:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints(button)
    hl:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.15)
    button:SetHighlightTexture(hl)

    button:HookScript("OnEnter", function(self)
        if self.__btnBg then
            self.__btnBg:SetColorTexture(unpack(Colors.ElementHover))
        end
        Utils.SetBorderColor(self, Colors.AccentGold)
    end)
    button:HookScript("OnLeave", function(self)
        if self.__btnBg then
            self.__btnBg:SetColorTexture(unpack(Colors.Element))
        end
        Utils.SetBorderColor(self, Colors.Border)
    end)
end

--- Styles a scrollbar cleanly
function Utils.SkinScrollBar(scrollbar)
    if not scrollbar then return end

    local thumb = scrollbar.GetThumbTexture and scrollbar:GetThumbTexture()
    local name = scrollbar:GetName()
    local parent = scrollbar:GetParent()
    local parentName = parent and parent.GetName and parent:GetName()
    if name then
        local up = _G[name.."ScrollUpButton"] or _G[name.."UpButton"]
        local down = _G[name.."ScrollDownButton"] or _G[name.."DownButton"]
        if up then
            up:Hide()
            up:SetAlpha(0)
            up:EnableMouse(false)
            if not up.__prettierHideHooked and up.HookScript then
                up.__prettierHideHooked = true
                up:HookScript("OnShow", function(self) self:Hide() end)
            end
        end
        if down then
            down:Hide()
            down:SetAlpha(0)
            down:EnableMouse(false)
            if not down.__prettierHideHooked and down.HookScript then
                down.__prettierHideHooked = true
                down:HookScript("OnShow", function(self) self:Hide() end)
            end
        end
        for _, suffix in ipairs({ "BG", "Top", "Bottom", "Middle", "Track" }) do
            local tex = _G[name .. suffix] or (parentName and _G[parentName .. suffix])
            if tex and tex ~= thumb and not tex.__isPrettierScrollTex and tex.SetAlpha then
                tex:SetAlpha(0)
                tex:Hide()
            end
        end
    end

    Utils.StripTextures(scrollbar)

    if parent and not scrollbar.__prettierCustomAnchors then
        scrollbar:ClearAllPoints()
        scrollbar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -4, -8)
        scrollbar:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -4, 8)
        scrollbar:SetWidth(7)
    end

    local sbWidth = scrollbar:GetWidth()
    if not sbWidth or sbWidth <= 0 or sbWidth > 14 then
        sbWidth = 7
        scrollbar:SetWidth(sbWidth)
    end

    if parent and parent.GetFrameLevel and scrollbar.SetFrameLevel then
        scrollbar:SetFrameLevel((parent:GetFrameLevel() or 5) + 20)
    end
    scrollbar:SetAlpha(1)

    if not scrollbar.__prettierTrack and scrollbar.CreateTexture then
        local track = scrollbar:CreateTexture(nil, "BACKGROUND")
        track.__isPrettierScrollTex = true
        track:SetAllPoints(scrollbar)
        scrollbar.__prettierTrack = track
    end
    if scrollbar.__prettierTrack then
        scrollbar.__prettierTrack.__isPrettierScrollTex = true
        scrollbar.__prettierTrack:SetColorTexture(0.04, 0.04, 0.05, 0.88)
        scrollbar.__prettierTrack:SetAlpha(1)
        scrollbar.__prettierTrack:Show()
    end

    if not scrollbar.__prettierTrackBorder and scrollbar.CreateTexture then
        local bLeft = scrollbar:CreateTexture(nil, "BORDER")
        bLeft.__isPrettierScrollTex = true
        bLeft:SetPoint("TOPLEFT", scrollbar, "TOPLEFT", 0, 0)
        bLeft:SetPoint("BOTTOMLEFT", scrollbar, "BOTTOMLEFT", 0, 0)
        bLeft:SetWidth(1)
        bLeft:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.65)

        local bRight = scrollbar:CreateTexture(nil, "BORDER")
        bRight.__isPrettierScrollTex = true
        bRight:SetPoint("TOPRIGHT", scrollbar, "TOPRIGHT", 0, 0)
        bRight:SetPoint("BOTTOMRIGHT", scrollbar, "BOTTOMRIGHT", 0, 0)
        bRight:SetWidth(1)
        bRight:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.65)

        scrollbar.__prettierTrackBorder = { bLeft, bRight }
    elseif scrollbar.__prettierTrackBorder then
        for _, line in ipairs(scrollbar.__prettierTrackBorder) do
            line:SetColorTexture(Colors.Border[1], Colors.Border[2], Colors.Border[3], 0.65)
            line:SetAlpha(1)
            line:Show()
        end
    end

    if thumb then
        thumb.__isPrettierScrollTex = true
        thumb:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
        thumb:SetAlpha(1)
        thumb:Show()
        thumb:SetSize(math.max(4, sbWidth - 2), 34)
    end

    if not scrollbar.__prettierHoverHooked and scrollbar.HookScript then
        scrollbar.__prettierHoverHooked = true
        scrollbar:HookScript("OnEnter", function(self)
            local t = self.GetThumbTexture and self:GetThumbTexture()
            if t then
                t:SetColorTexture(1.0, 0.88, 0.40, 1.0)
                t:SetAlpha(1)
            end
        end)
        scrollbar:HookScript("OnLeave", function(self)
            local t = self.GetThumbTexture and self:GetThumbTexture()
            if t then
                t:SetColorTexture(Colors.AccentGold[1], Colors.AccentGold[2], Colors.AccentGold[3], 0.90)
                t:SetAlpha(1)
            end
        end)
    end

    if parent and not parent.__prettierScrollRangeHooked and parent.HookScript then
        parent.__prettierScrollRangeHooked = true
        parent:HookScript("OnScrollRangeChanged", function(self, _, yrange)
            local sb = self.ScrollBar or scrollbar
            if not sb then return end
            yrange = yrange or (self.GetVerticalScrollRange and self:GetVerticalScrollRange()) or 0
            if self.__prettierNeedsScroll or yrange > 1 then
                local maxVal = math.max(yrange, self.__prettierMaxScroll or 1)
                sb:SetMinMaxValues(0, maxVal)
                sb:Show()
                sb:SetAlpha(1)
                local t = sb.GetThumbTexture and sb:GetThumbTexture()
                if t then
                    t:Show()
                    t:SetAlpha(1)
                end
            else
                if self.__prettierNeedsScroll == false then
                    sb:Hide()
                end
            end
        end)
    end
end

--- Updates a ScrollFrame's ScrollBar visibility, range, and thumb state reliably
function Utils.UpdateScrollBar(scrollFrame, totalHeight, visibleHeight)
    if not scrollFrame then return false end
    local sb = scrollFrame.ScrollBar or (scrollFrame:GetName() and _G[scrollFrame:GetName() .. "ScrollBar"])
    if sb and not scrollFrame.ScrollBar then
        scrollFrame.ScrollBar = sb
    end
    local visH = visibleHeight or (scrollFrame.GetHeight and scrollFrame:GetHeight()) or 365
    if not visH or visH <= 10 then visH = 365 end
    local totH = totalHeight or 0
    local needsScroll = totH > (visH + 4)
    local maxScroll = math.max(0, totH - visH)
    scrollFrame.__prettierNeedsScroll = needsScroll
    scrollFrame.__prettierMaxScroll = maxScroll

    if scrollFrame.UpdateScrollChildRect then
        pcall(scrollFrame.UpdateScrollChildRect, scrollFrame)
    end

    if sb then
        Utils.SkinScrollBar(sb)
        if needsScroll then
            sb:SetMinMaxValues(0, math.max(1, maxScroll))
            local curVal = sb:GetValue() or 0
            if curVal > maxScroll then
                sb:SetValue(maxScroll)
                scrollFrame:SetVerticalScroll(maxScroll)
            end
            sb:Show()
            sb:SetAlpha(1)
            local thumb = sb.GetThumbTexture and sb:GetThumbTexture()
            if thumb then
                thumb:Show()
                thumb:SetAlpha(1)
            end
            if sb.__prettierTrack then
                sb.__prettierTrack:Show()
                sb.__prettierTrack:SetAlpha(1)
            end
        else
            scrollFrame:SetVerticalScroll(0)
            sb:SetMinMaxValues(0, 0)
            sb:SetValue(0)
            sb:Hide()
        end
    end

    if C_Timer and C_Timer.After then
        C_Timer.After(0, function()
            if not scrollFrame or not scrollFrame:IsShown() then return end
            local liveSb = scrollFrame.ScrollBar
            if not liveSb then return end
            if scrollFrame.UpdateScrollChildRect then
                pcall(scrollFrame.UpdateScrollChildRect, scrollFrame)
            end
            if scrollFrame.__prettierNeedsScroll then
                local liveVisH = (scrollFrame.GetHeight and scrollFrame:GetHeight()) or visH
                if not liveVisH or liveVisH <= 10 then liveVisH = visH end
                local liveRange = math.max(1, (scrollFrame.GetVerticalScrollRange and scrollFrame:GetVerticalScrollRange()) or 0, totH - liveVisH)
                liveSb:SetMinMaxValues(0, liveRange)
                liveSb:Show()
                liveSb:SetAlpha(1)
                local t = liveSb.GetThumbTexture and liveSb:GetThumbTexture()
                if t then
                    t:Show()
                    t:SetAlpha(1)
                end
            else
                liveSb:Hide()
            end
        end)
    end

    return needsScroll
end
