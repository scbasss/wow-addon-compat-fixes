# InvenRaidFrames3 - TBC Anniversary compatibility fix

**Client:** WoW Classic Anniversary (TBC), build 2.5.6.68775

**Addon:** InvenRaidFrames3 (classic.12.5f) + InvenRaidFrames3_Option

## What's actually wrong

Blizzard removed the global Lua table `DebuffTypeColor` from the client in the
patch around July 2026. Lots of addons read it directly. InvenRaidFrames3 is one of them.

`InvenRaidFrames3/Profile.lua` builds the addon's entire default-settings table at
file load. Near the bottom of that table it does:

```lua
Magic   = { DebuffTypeColor.Magic.r,   DebuffTypeColor.Magic.g,   DebuffTypeColor.Magic.b },
Curse   = { DebuffTypeColor.Curse.r,   DebuffTypeColor.Curse.g,   DebuffTypeColor.Curse.b },
Disease = { DebuffTypeColor.Disease.r, DebuffTypeColor.Disease.g, DebuffTypeColor.Disease.b },
Poison  = { DebuffTypeColor.Poison.r,  DebuffTypeColor.Poison.g,  DebuffTypeColor.Poison.b },
none    = { DebuffTypeColor.none.r,    DebuffTypeColor.none.g,    DebuffTypeColor.none.b },
```

`DebuffTypeColor` is now nil, so that line throws and Profile.lua stops executing
right there. Everything defined after that point in the file never gets created --
including `IRF3:InitDB()` and `IRF3:ApplyPorfile()`.

That's why the error log then shows, in order:

```
Profile.lua:117: attempt to index global 'DebuffTypeColor' (a nil value)
Core.lua:208: attempt to call a nil value      -- IRF3:ApplyPorfile()  (never defined)
Core.lua:260: attempt to call a nil value      -- self:InitDB()        (never defined)
```

and then roughly forty distinct lines of `attempt to index field 'db' (a nil value)`
across every file in `InvenRaidFrames3_Option/Menus/*.lua` and `Preview.lua`.
`InitDB()` never ran, so `IRF3.db` is nil, so every options widget dies the instant
it's touched. That's the "clicking anything in the options does nothing" symptom.

## The fix

Paste [`compat-shim.lua`](./compat-shim.lua) at the very top of
`InvenRaidFrames3/Profile.lua`, above the existing `local IRF3 = _G[...]` line.
Save, fully close WoW, reopen. These are Blizzard's own historical debuff colors,
so the frames look the way they always did.

The same shim fixes ShadowedUnitFrames and any other addon hitting this exact
problem -- it's the same compatibility patch the ShadowedUnitFrames community landed on.

## Also worth knowing

This addon's version (classic.12.5f) is already `C_AddOns`-safe -- `Core.lua` has
`local GetAddOnMetadata = _G.GetAddOnMetadata or C_AddOns.GetAddOnMetadata` -- so
the well-known TBC "addon API moved to C_AddOns" migration is not this addon's problem.

The upstream repo for this addon appears to be abandoned, so this kind of client-side
patch is likely the only fix this addon will get. It's kept out of this repo since
it isn't mine to redistribute -- only the original diagnostic and the patch are here.
