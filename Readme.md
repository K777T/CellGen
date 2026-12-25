# CallGen (Termux)

CallGen is a Termux utility for managing call log CSV files and number lists with online license verification.

## Requirements

- Android device with **Termux**
- Active internet connection (required for license verification)
- **Termux:API** app installed from F-Droid (required if you use system call log import)
- Valid license key (`CG-...`)

## Installation (Termux)

1. Install `git` and clone the repository:
   ```bash
   pkg install git -y
   git clone [https://github.com/K777T/CellGen.git](https://github.com/K777T/CellGen.git)
   cd CellGen

 * Run the setup script:
   chmod +x setup.sh && ./setup.sh

 * Grant storage permission if prompted by termux-setup-storage, and install the Termux:API APK from F-Droid if you plan to import system call logs.
Running the App
Start the launcher from your Termux home directory:
~/callgen.sh

Or, if you are already in ~:
./callgen.sh

On first launch, enter your license key when prompted.
Files in Repository & Setup
 * setup.sh — Installs required Termux packages, sets up storage permissions, and prepares the launcher
 * callgen.sh — Launcher script that runs the callgen binary
 * callgen-build/ — Build files and compiled callgen executable
 * requirement.txt — Package and environment notes
 * Readme.md — User setup and usage guide
Troubleshooting
 * termux-call-log not found: Run pkg install termux-api and install the Termux:API app from F-Droid.
 * App exits immediately: Check that your internet connection is active, your license key is valid and not expired, and you are launching via ~/callgen.sh.
 * Storage errors: Run termux-setup-storage and allow storage access in Android app settings.
 * Auth / binary errors: Make sure you did not rename, strip, or modify the binary inside callgen-build/, and re-verify your key with the admin if needed.
License & Usage Notice
 * Each license key is intended for authorized use and may bind to a single device.
 * Use this utility only on data and devices you are authorized to manage.
   
