# CallGen (Termux)

CallGen is a Termux utility for managing call log CSV files and number lists with online license verification.

## Requirements

- Android device with **Termux**
- Active internet connection (required for license verification)
- **Termux:API** app installed from F-Droid (required if you use system call log import)
- Valid license key

## Installation (Termux)
#  pkg install git -y
1. Clone the repository:
   ```bash
   git clone <YOUR_REPO_URL>
   cd <YOUR_REPO_FOLDER>

 * Run the setup script:
   chmod +x setup.sh && ./setup.sh

 * Grant storage permission if prompted by termux-setup-storage, and install the Termux:API APK from F-Droid if needed.
Running the App
Start the launcher from your Termux home directory:
~/callgen.sh

Or from inside the home folder:
./callgen.sh

On first launch, enter your license key when prompted.
Files Used
 * setup.sh — Installs required Termux packages, sets up permissions, and creates ~/callgen.sh
 * requirements.txt — Package and setup notes
 * ~/callgen.sh — Launcher script that runs callgen
 * ~/callgen-build/callgen — Compiled executable
Troubleshooting
 * termux-call-log not found: Install termux-api (pkg install termux-api) and also install the Termux:API app from F-Droid.
 * App exits immediately: Check that your internet connection is on, your license key is valid/not expired, and you are launching via ~/callgen.sh.
 * Storage errors: Run termux-setup-storage and allow storage access in Android settings.

<FollowUp label="Want me to add a short License & Usage notice section at the bottom?" query="Add a concise License and Usage notice section to the user README.md."/>


