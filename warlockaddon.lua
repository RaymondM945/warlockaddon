local isinfront = true

local box = CreateFrame("Frame", "MyBlackBox", UIParent)
box:SetSize(25, 25)
box:SetPoint("CENTER")

box.texture = box:CreateTexture(nil, "BACKGROUND")
box.texture:SetAllPoints()
box.texture:SetColorTexture(0, 0, 0, 1)

local loopFrame = CreateFrame("Frame")

loopFrame:SetScript("OnUpdate", function(self, elapsed)
	if
		UnitExists("playertarget")
		and UnitCanAttack("player", "target")
		and not UnitIsPlayer("target")
		and not UnitIsDead("target")
	then
		local spellName = "Shoot"
		local inRange = IsSpellInRange(spellName, "target")
		if inRange == 1 then
			if not IsAutoRepeatSpell("Shoot") then
				box.texture:SetColorTexture(0, 1, 0, 1)
			else
				box.texture:SetColorTexture(1, 0, 0, 1)
			end
		else
			box.texture:SetColorTexture(1, 1, 0, 1)
		end
	else
		box.texture:SetColorTexture(0, 0, 0, 1)
	end
end)

local f = CreateFrame("Frame")
f:RegisterEvent("UI_ERROR_MESSAGE")

f:SetScript("OnEvent", function(self, event, messageType, message)
	if message == SPELL_FAILED_UNIT_NOT_INFRONT or message == SPELL_FAILED_NOT_INFRONT then
		print("Facing error:", message)
		isinfront = false
	else
		isinfront = true
	end
end)
