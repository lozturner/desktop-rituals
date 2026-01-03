# Desktop Rituals

**Turn your Miro drawings into live Windows automations**

## Concept

This repo implements a "drawing-to-automation" framework: each sketch you make on your Miro board becomes a runnable script that performs an action on your Windows desktop.

- Draw a button labeled "show desktop" → run a PowerShell script that minimizes all windows
- Draw a browser icon → launch Chrome with specific tabs
- Draw a workflow diagram → chain multiple scripts together

## Structure

```
desktop-rituals/
├── modules/
│   ├── press-show-desktop/
│   │   ├── icon.png          # Export of the Miro drawing
│   │   ├── action.ps1        # PowerShell script that performs the action
│   │   └── meta.json         # Metadata: description, trigger type, tags
│   └── [future-modules]/
├── launcher/
│   └── Run-All-On-Login.ps1  # Launcher script for startup automation
└── README.md
```

## Usage

1. **Clone this repo**:
   ```powershell
   git clone https://github.com/lozturner/desktop-rituals.git
   cd desktop-rituals
   ```

2. **Run a module manually**:
   ```powershell
   cd modules/press-show-desktop
   .\action.ps1
   ```

3. **Set up login automation**:
   ```powershell
   cd launcher
   .\Run-All-On-Login.ps1
   ```

## How it works

1. You sketch a control or action on your Miro board
2. Export that drawing as `icon.png`
3. Write a PowerShell script (`action.ps1`) that implements the behavior
4. Add a `meta.json` file describing the module
5. Next time you log in, the launcher runs your selected modules automatically

In your mental model: when you open the Miro board and see that drawing, it means the corresponding automation is "alive" and ready to act.

## First Module: PRESS / show desktop

The inaugural module implements the hand-drawn "PRESS" button with "show desktop" label.

- **Drawing**: A rectangular button with "PRESS" text and "show desktop" below it
- **Action**: Toggles Windows "Show Desktop" (Win+D)
- **Trigger**: Manual execution or startup script

See `modules/press-show-desktop/` for the full implementation.

## Adding new modules

1. Create a new folder under `modules/` named after your drawing
2. Add `icon.png` (exported from Miro)
3. Write `action.ps1` with your automation logic
4. Create `meta.json`:
   ```json
   {
     "name": "your-module-name",
     "description": "What this drawing does",
     "trigger": "manual" | "login" | "timed",
     "tags": ["desktop", "window-management"]
   }
   ```

## License

MIT
