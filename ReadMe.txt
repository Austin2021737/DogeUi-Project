DogeUi
======

A simple, customisable Roblox UI template with a clean dark theme, smooth
animations and a mobile-friendly layout.

FILES
-----

DogeUi.lua
The main Roblox LocalScript.

ReadMe.txt
This guide.

SETUP
-----

1. Open Roblox Studio.
2. Open the experience you own or are authorised to edit.
3. In Explorer, open StarterPlayer.
4. Open StarterPlayerScripts.
5. Add a LocalScript.
6. Paste the contents of DogeUi.lua into it.
7. Run the experience to test the interface.

CUSTOMISATION
-------------

At the top of DogeUi.lua, edit the CONFIG table.

- Title: changes the title shown in the UI.
- Icon: replace YOURASSETHERE with your image asset ID.
- WindowWidth / WindowHeight: changes the main window dimensions.
- RoundedCorners: true enables rounded corners; false makes them square.
- CornerRadius: changes the default corner radius.
- Tabs: add, remove or rename tabs and configure their buttons and toggles.

MINIMISED PILL
--------------

The minimise button hides the main window and displays a capsule-shaped pill
at the top of the screen. Tap the pill to restore the window.

The pill is 190 x 43 pixels and uses a 21.5-pixel corner radius, which is
half its height and gives it fully rounded ends.

EMPTY TABS
----------

If a tab has no buttons or toggles, it displays:

Nothing Yet
:(

NOTES
-----

- This is a LocalScript UI template.
- Test the layout on both desktop and mobile.
- Replace placeholder text and asset IDs with your own.
- Only use scripts and assets you own or are allowed to use.
