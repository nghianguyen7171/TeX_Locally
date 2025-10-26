# Global LaTeX Editor Settings for Cursor AI

This guide explains how the LaTeX editor settings are configured to apply to **all projects** on your computer.

## What Was Configured

The word wrapping and editor settings have been added to your **global Cursor settings** at:

```
~/.config/Cursor/User/settings.json
```

This means these settings will apply to **all LaTeX projects** you open in Cursor AI on this computer.

## Settings Added

### Global Editor Settings
- `editor.wordWrap: "on"` - Enable word wrapping
- `editor.wordWrapColumn: 0` - Dynamic wrapping based on viewport
- `editor.rulers: [80]` - Show 80-column ruler
- `editor.renderWhitespace: "selection"` - Show whitespace on selected lines

### LaTeX-Specific Settings
Applied to both `[tex]` and `[latex]` file types:
- `editor.wordWrap: "on"` - Overleaf-like paragraph display
- `editor.tabSize: 2` - Use 2-space indentation
- `editor.insertSpaces: true` - Convert tabs to spaces
- `editor.formatOnSave: false` - Don't auto-format LaTeX files
- `editor.wordWrapMinified: true` - Optimize wrapping for readability

### File Associations
- `*.tex` files treated as `tex`
- `*.ltx` files treated as `latex`

## How to Apply

### For Current Projects

If you have any LaTeX files already open in Cursor:

1. **Reload Window**: Press `Ctrl+R` (Linux/Windows) or `Cmd+R` (macOS)
2. **Or restart Cursor**: Close and reopen Cursor AI

### For New Projects

No action needed! These settings apply automatically to all LaTeX projects.

## What This Gives You

✅ **Automatic word wrapping** in all `.tex` files
✅ **Overleaf-like paragraph display** instead of single long lines
✅ **Dynamic wrapping** that adapts when you resize your editor window
✅ **Visual ruler** at 80 columns for reference
✅ **Consistent editing experience** across all LaTeX projects

## Workspace vs Global Settings

Your current project (LaTeX_Local) has these settings configured in both places:

1. **Global Settings** (`~/.config/Cursor/User/settings.json`)
   - Applies to ALL projects
   - Editor display settings (word wrap, rulers, etc.)

2. **Project Settings** (`.vscode/settings.json` in this project)
   - Applies to THIS project only
   - LaTeX Workshop build configuration
   - Compilation settings
   - Bibliography settings

You can have a minimal `.vscode/settings.json` in other projects if you only want to override specific LaTeX Workshop settings. The global settings will handle the editor display.

## Verifying the Settings

To check if the global settings are active:

1. Open any `.tex` file in any Cursor project
2. The text should wrap automatically to fit your window width
3. You should see a vertical ruler at column 80
4. When you resize your editor window, the text should re-wrap

## Overriding for Specific Projects

If you need different settings for a specific project, you can add overrides to that project's `.vscode/settings.json`. For example:

```json
{
    "[tex]": {
        "editor.tabSize": 4,
        "editor.rulers": [100]
    }
}
```

Project-specific settings will override the global settings for that project only.

## Troubleshooting

### Settings Not Applying?

1. **Reload Window**: `Ctrl+R` or `Cmd+R`
2. **Restart Cursor**: Close and reopen completely
3. **Check File**: Verify `~/.config/Cursor/User/settings.json` contains the settings
4. **Check Syntax**: Ensure the JSON is valid (no trailing commas, etc.)

### Want to Disable Word Wrap?

You can disable it globally by editing `~/.config/Cursor/User/settings.json`:

Change:
```json
"editor.wordWrap": "on",
```

To:
```json
"editor.wordWrap": "off",
```

Or disable for LaTeX files only:
```json
"[tex]": {
    "editor.wordWrap": "off"
}
```

## Location of Settings File

The global settings file is located at:

```
~/.config/Cursor/User/settings.json
```

Or use the full path:
```
/home/orlab/.config/Cursor/User/settings.json
```

You can edit this file directly, or use the GUI:
1. Press `Ctrl+,` (or `Cmd+,` on macOS) to open Settings
2. Click the "Open User Settings (JSON)" icon (top right)
3. Edit the settings

## Summary

✅ **Global settings configured** at `~/.config/Cursor/User/settings.json`
✅ **Applies to all LaTeX projects** automatically
✅ **Word wrapping enabled** for better readability
✅ **Overleaf-like display** for all `.tex` files
✅ **No additional setup needed** for new projects

These settings will now work in **any LaTeX project** you open in Cursor AI!

