# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

macOS menu bar utility app. Users create items that run scripts and display results in the menu bar. Written in Objective-C with AppleScript support.

## Build & Development

```bash
# Install dependencies
pod install

# Open workspace (NOT .xcodeproj)
open TextBar.xcworkspace

# Build & run from Xcode
# Target: TextBar
# Minimum deployment: macOS 10.10
```

## Architecture

**RSAppDelegate** (`RSAppDelegate.h/.m`)
- Main app controller
- Manages status bar, preferences window, all UI windows
- Coordinates TextBarItem lifecycle (creation, refresh, deletion)
- Handles image caching and menu rendering
- Contains operation queue for script execution

**RSTextBarItem** (`RSTextBarItem.h/.m`)
- Model for individual menu bar items
- Properties: name, script, refresh interval, action type, keyboard shortcut
- Manages own NSStatusItem and refresh timer
- Executes script via RSTextBarScript, displays result in menu bar
- Supports clipboard actions, custom action scripts
- Import/export via .textbar files

**RSTextBarScript** (`RSTextBarScript.h/.m`)
- Script execution engine
- Creates NSTask with user's shell/environment
- Parses script output (text, HTML, ANSI codes)
- Maintains scriptContext for script state

**AppleScript Support**
- RSTextBarScript*.h/m classes: AppleScript commands (refresh, get items, etc.)
- TextBarVerbs.sdef: AppleScript dictionary

**Key Features**
- Scripts run on timers, refresh menu bar with output
- HTML output via WebView popover
- ANSI escape code support (AMR_ANSIEscapeHelper)
- Global keyboard shortcuts (MASShortcut)
- Web server for external control (GCDWebServer)

## Dependencies (CocoaPods)

- **GCDWebServer**: HTTP server for remote control
- **MASShortcut**: Global keyboard shortcuts

## File Structure

```
TextBar/
├── RSAppDelegate.m/h          # Main controller
├── RSTextBarItem.m/h          # Item model
├── RSTextBarScript.m/h        # Script executor
├── RSTextBarScript*.m/h       # AppleScript commands
├── RSTextBarOptions.m/h       # Preferences
├── Helpers/                   # Utilities (keychain, secure storage)
├── NS*+Extended.m/h           # Category extensions
└── Base.lproj/MainMenu.xib   # Main interface
```

## Common Tasks

**Test a script manually**
Items execute scripts via shell. Test with:
```bash
bash -c 'your script here'
```

**Debug script execution**
Check RSTextBarScript executeWithEnvironment:andCompletionBlock: for script execution logic.

**Add new action type**
Modify RSTextBarItem executeItemAction and RSAppDelegate itemActionSelector.

**AppleScript debugging**
Scripts in RSTextBarScript*.m handle AppleScript verbs defined in TextBarVerbs.sdef.
