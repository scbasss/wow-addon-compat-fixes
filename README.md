# wow-addon-compat-fixes

Root-cause diagnosis and compatibility patches for WoW Classic addons broken by
client and API changes on the modern engine behind Classic Anniversary/BCC/Wrath.
Each addon gets its own folder with a plain-language writeup of what broke, the
error trail that proves it, and a small patch file -- not a full copy of the addon.

## Fixes

- [InvenRaidFrames3](./InvenRaidFrames3-TBC-Anniversary-Fix) -- restores the removed `DebuffTypeColor` global that was silently killing the options panel.
