-- InvenRaidFrames3 compatibility shim for WoW Classic Anniversary (TBC), client 2.5.6+
-- Restores the global DebuffTypeColor table Blizzard removed from the client in the
-- July 2026 patch. InvenRaidFrames3/Profile.lua reads this table while building its
-- default settings, so on 2.5.6+ that file aborted partway through and IRF3.db was
-- never constructed, which is why every options menu failed with
-- "attempt to index field 'db' (a nil value)" the instant you clicked it.
--
-- Fix: paste this block at the very top of InvenRaidFrames3/Profile.lua, above the
-- existing "local IRF3 = _G[...]" line.

if type(_G.DebuffTypeColor) ~= "table" then
  local dtc = {
    ["none"] = { r = 0.80, g = 0.00, b = 0.00 },
    ["Magic"] = { r = 0.20, g = 0.60, b = 1.00 },
    ["Curse"] = { r = 0.60, g = 0.00, b = 1.00 },
    ["Disease"] = { r = 0.60, g = 0.40, b = 0.00 },
    ["Poison"] = { r = 0.00, g = 0.60, b = 0.00 },
  }
  dtc[""] = dtc["none"]
  _G.DebuffTypeColor = dtc
end
