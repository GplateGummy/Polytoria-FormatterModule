-- [VERSION 1]
-- Made by GplateGam

local Formatter = {}
Formatter.Version = "V1"

local function ColorToHex(ColorValue)
    local r, g, b, a = math.floor(ColorValue.r * 255), math.floor(ColorValue.g * 255), math.floor(ColorValue.b * 255), math.floor(ColorValue.a * 255)
    return string.format("#%02X%02X%02X%02X", r, g, b, a)
end

-- [[ BASIC STYLING ]] --

function Formatter.Bold(Text) return "<b>" .. Text .. "</b>" end
function Formatter.Italic(Text) return "<i>" .. Text .. "</i>" end
function Formatter.Underline(Text) return "<u>" .. Text .. "</u>" end
function Formatter.Strike(Text) return "<s>" .. Text .. "</s>" end
function Formatter.Superscript(Text) return "<sup>" .. Text .. "</sup>" end
function Formatter.Subscript(Text) return "<sub>" .. Text .. "</sub>" end
function Formatter.Size(Text, Pixels) return string.format("<size=%d>%s</size>", Pixels, Text) end

-- [[ APPEARANCE ]] --

function Formatter.Color(Text, ColorValue)
    return string.format("<color=%s>%s</color>", ColorToHex(ColorValue), Text)
end

function Formatter.Alpha(Text, AlphaValue)
    local Clamped = math.max(0, math.min(1, AlphaValue))
    local Hex = string.format("%02X", math.floor(Clamped * 255))
    return string.format("<alpha=#%s>%s</alpha>", Hex, Text)
end

function Formatter.Mark(Text, ColorValue)
    return string.format("<mark=%s>%s</mark>", ColorToHex(ColorValue), Text)
end

-- [[ LAYOUT & SPACING ]] --

function Formatter.Align(Text, Mode)
    return string.format("<align=%s>%s</align>", Mode:lower(), Text)
end

function Formatter.Indent(Text, Percent)
    return string.format("<indent=%d%%>%s</indent>", Percent, Text)
end

function Formatter.LineIndent(Text, Pixels)
    return string.format("<line-indent=%d>%s</line-indent>", Pixels, Text)
end

function Formatter.Space(Pixels)
    return string.format("<space=%d>", Pixels)
end

function Formatter.Break()
    return "<br>"
end

function Formatter.Margin(Text, LeftPercent, RightPercent)
    return string.format("<margin-left=%d%%><margin-right=%d%%>%s</margin>", LeftPercent, RightPercent or 0, Text)
end

function Formatter.Position(Text, XCoord)
    return string.format("<pos=%d>%s", XCoord, Text)
end

function Formatter.VOffset(Text, Offset)
    return string.format("<voffset=%.2f>%s</voffset>", Offset, Text)
end

-- [[ TYPOGRAPHY & CASE ]] --

function Formatter.Font(Text, FontName)
    return string.format("<font=\"%s\">%s</font>", FontName, Text)
end

function Formatter.Monospace(Text) return "<mspace=1em>" .. Text .. "</mspace>" end
function Formatter.AllCaps(Text) return "<allcaps>" .. Text .. "</allcaps>" end
function Formatter.Uppercase(Text) return "<uppercase>" .. Text .. "</uppercase>" end
function Formatter.Lowercase(Text) return "<lowercase>" .. Text .. "</lowercase>" end

function Formatter.Rotate(Text, Degrees)
    return string.format("<rotate=%d>%s</rotate>", Degrees, Text)
end

function Formatter.Scale(Text, Percent)
    return string.format("<scale=%d%%>%s</scale>", Percent, Text)
end

function Formatter.CharSpacing(Text, Pixels)
    return string.format("<cspace=%.2f>%s</cspace>", Pixels, Text)
end

-- [[ EMBEDDED & LINKS ]] --

function Formatter.Sprite(NameOrIndex)
    if type(NameOrIndex) == "string" then
        return string.format('<sprite name="%s">', NameOrIndex)
    else
        return string.format('<sprite index=%d>', NameOrIndex)
    end
end

function Formatter.Link(Text, URL)
    return string.format('<a href="%s">%s</a>', URL, Text)
end

-- [[ UTILITY ]] --

function Formatter.Strip(Text) return (Text:gsub("<[^>]+>", "")) end
function Formatter.NoParse(Text) return "<noparse>" .. Text .. "</noparse>" end
function Formatter.Combine(...) return table.concat({ ... }) end

return Formatter
