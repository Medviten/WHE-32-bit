--[[
    The Demon Hunter class (F-172) in Character Creation: a button and the class's texts.
    Its button goes above the top row's right end, mirroring F-100's Hero above the left end, and the other classes keep
    the stock slots. Buttons follow ChrClasses.dbc's order, so the Demon Hunter (class 12) would otherwise take a stock
    slot. It has no cell in the class icon atlas, so its button and big icon use the Warglaive icon.
    Load it after F-100's HeroClass_CharacterCreate.lua when both are in GlueXML.toc: this file lays out the Hero too.
--]]

local DH_ICON = "Interface\\Icons\\INV_Weapon_Glave_01";

if ( MAX_CLASSES_PER_RACE < 12 ) then
    MAX_CLASSES_PER_RACE = 12;
end
CLASS_ICON_TCOORDS["DEMONHUNTER"] = {0.07, 0.93, 0.07, 0.93};

CLASS_DEMONHUNTER = "Demon Hunters are Illidari who took a demon's power into themselves. They gave up their eyes for spectral sight, fight with twin warglaives and can transform into a demon.|n|nThis is a hero class.";
CLASS_DEMONHUNTER_FEMALE = CLASS_DEMONHUNTER;
CLASS_INFO_DEMONHUNTER0 = "- Role: Damage";
CLASS_INFO_DEMONHUNTER1 = "- Light Armor (Leather)";
CLASS_INFO_DEMONHUNTER2 = "- Fights with a weapon in each hand";
CLASS_INFO_DEMONHUNTER3 = "- Double jumps, glides and transforms into a demon";
CLASS_INFO_DEMONHUNTER4 = "- Uses energy as a resource";
DEMONHUNTER_DISABLED = "Demon Hunter\nOnly elves can become Demon Hunters.";

for i=11, MAX_CLASSES_PER_RACE do
    if ( not _G["CharacterCreateClassButton"..i] ) then
        local button = CreateFrame("CheckButton", "CharacterCreateClassButton"..i, CharacterCreateClassButton10:GetParent(), "CharacterCreateClassButtonTemplate");
        button:SetID(i);
        button:Hide();
    end
end

-- The stock slots: where CharacterCreate.xml puts the ten class buttons, read before any script moves them. An anchor
-- to another class button names the slot that button stands in.
local slots = {};
local slotOf = {};
for i=1, 10 do
    slotOf[_G["CharacterCreateClassButton"..i]] = i;
end
for i=1, 10 do
    local point, relativeTo, relativePoint, x, y = _G["CharacterCreateClassButton"..i]:GetPoint(1);
    slots[i] = {point, slotOf[relativeTo] or relativeTo, relativePoint, x, y};
end

local normalTexture = CharacterCreateClassButton1NormalTexture:GetTexture();
local pushedTexture = CharacterCreateClassButton1PushedTexture:GetTexture();
local classIcon = CharacterCreateClassIcon:GetTexture();

local originalEnumerateClasses = CharacterCreateEnumerateClasses;
function CharacterCreateEnumerateClasses(...)
    originalEnumerateClasses(...);

    local index = 1;
    local heroButton, demonHunterButton;
    local slotButtons = {};
    for i=1, select("#", ...), 3 do
        local classButton = _G["CharacterCreateClassButton"..index];
        local file = strupper(select(i+1, ...) or "");
        if ( file == "DEMONHUNTER" ) then
            _G["CharacterCreateClassButton"..index.."NormalTexture"]:SetTexture(DH_ICON);
            _G["CharacterCreateClassButton"..index.."PushedTexture"]:SetTexture(DH_ICON);
            demonHunterButton = classButton;
        elseif ( file == "HERO" ) then
            heroButton = classButton; -- F-100's script has set its icon
        else
            _G["CharacterCreateClassButton"..index.."NormalTexture"]:SetTexture(normalTexture);
            _G["CharacterCreateClassButton"..index.."PushedTexture"]:SetTexture(pushedTexture);
            if ( #slotButtons < #slots ) then
                table.insert(slotButtons, classButton);
            end
        end
        index = index + 1;
    end

    -- Clear every anchor first, so no button is left anchored to one that is about to be anchored to it.
    for i=1, MAX_CLASSES_PER_RACE do
        _G["CharacterCreateClassButton"..i]:ClearAllPoints();
    end
    for slot, slotButton in ipairs(slotButtons) do
        local anchor = slots[slot];
        local relativeTo = anchor[2];
        if ( type(relativeTo) == "number" ) then
            relativeTo = slotButtons[relativeTo];
        end
        slotButton:SetPoint(anchor[1], relativeTo, anchor[3], anchor[4], anchor[5]);
    end
    local parent = CharacterCreateClassButton1:GetParent();
    if ( heroButton ) then
        heroButton:SetPoint("BOTTOM", slotButtons[1] or parent, slotButtons[1] and "TOP" or "BOTTOM", 0, 6);
    end
    if ( demonHunterButton ) then
        local topRight = slotButtons[math.min(5, #slotButtons)];
        if ( topRight ) then
            demonHunterButton:SetPoint("BOTTOM", topRight, "TOP", 0, 6);
        else
            demonHunterButton:SetPoint("BOTTOM", parent, "BOTTOM", 0, 6);
        end
    end
end

local originalSetCharacterClass = SetCharacterClass;
function SetCharacterClass(id)
    originalSetCharacterClass(id);

    local _, classFileName = GetSelectedClass();
    if ( classFileName == "DEMONHUNTER" ) then
        CharacterCreateClassIcon:SetTexture(DH_ICON);
    elseif ( classFileName ~= "HERO" ) then
        CharacterCreateClassIcon:SetTexture(classIcon);
    end
end
