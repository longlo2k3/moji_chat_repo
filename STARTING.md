# Start script

Usage examples (run from repository root):

PowerShell example (recommended):

```powershell
PowerShell -ExecutionPolicy Bypass -File .\start-project.ps1 -mode web
PowerShell -ExecutionPolicy Bypass -File .\start-project.ps1 -mode mobile
```

- `web` mode: launches backend and frontend.
- `mobile` mode: launches backend and reactnative.

Notes:

- The script opens separate PowerShell windows for each service so logs remain visible.
- Ensure you have Node.js, npm, and Expo CLI installed for the respective projects.

NPM single-command (recommended)

Install dev dependencies at repository root (adds `concurrently`):

```powershell
npm install
```

Run backend + frontend with one command:

```powershell
npm run dev:web
```

Run backend + reactnative with one command:

```powershell
npm run dev:mobile
```

Notes:

- `dev:web` runs `npm run dev` in `backend` and `frontend` concurrently.
- `dev:mobile` runs `npm run dev` in `backend` and `npm run start` in `reactnative` concurrently.
