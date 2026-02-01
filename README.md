# VE-E-II - Github Automation Tool

✨ **VE-E-II** is a command-line automation tool designed to streamline GitHub repository management directly from your terminal. This tool eliminates the need to open a browser. Simply use an intuitive and user-friendly command-line interface to create, commit, push, and delete repositories in seconds.

## Core Features

**Create Repository** - Generates new repositories on your GitHub account with custom configuration including repository name, description, privacy status, SSH/HTTPS protocol selection, automatic README.md generation, and open-source license selection (MIT, Apache 2.0, GNU GPLv3).

**Commit Repository** - Performs staging and commit operations for file changes automatically with descriptive commit messages, including a preview of file status that will be committed.

**Push Repository** - Pushes code to GitHub with automatic branch name detection and automatic initial commit for empty repositories, eliminating push errors on newly created repositories.

**Delete Repository** - Removes repositories from GitHub with dual safety confirmations to prevent accidental deletion, with an option to clean up local remote origin as well.

**Beautiful Interface** - Terminal UI featuring color-coded output, ASCII art headers, and formatted messages for superior user experience.

## System Requirements

Before installation, ensure your system has the following:

**Nim Programming Language** - Version 1.6.0 or higher required to compile source code.

**Git** - Version 2.20 or higher, required for all git operations.

**GitHub Token** - Personal Access Token from GitHub with scopes `repo` (full control of private repositories), `delete_repo` (delete repositories), and `public_repo` (access public repositories).

**Terminal/Command Prompt** - Bash/Zsh (Linux/macOS), PowerShell/Command Prompt (Windows), or Termux (Android).

**Internet Connection** - Stable internet connection required for API calls to GitHub.

## Creating GitHub Token

Before installing VE-E-II, you must create a GitHub Personal Access Token.

### Steps to Create Token

Navigate to https://github.com/settings/tokens/new in your web browser.

Log in to your GitHub account if not already logged in.

On the "New personal access token" page, fill the Name field with a token name such as "VE-E-II Automation Tool".

In the Expiration section, select token validity duration such as "30 days" or "No expiration".

In the Select scopes section, check the following checkboxes:
- `repo` - grants full control for private and public repositories
- `delete_repo` - grants permission to delete repositories

Click the "Generate token" button at the bottom of the form.

Copy the generated token (format: ghp_xxxxxxxxxxxxxxxxxxxx) and save it securely as it cannot be viewed again.

## Installation per Device

### Ubuntu/Debian Linux

**Install Nim**

Open terminal and run command to update package manager:
```
sudo apt update
sudo apt upgrade -y
```

Install Nim using apt package manager:
```
sudo apt install -y nim
```

Verify Nim installation by checking version:
```
nim --version
```

Install build essential for dependencies:
```
sudo apt install -y build-essential curl
```

**Install Git**

Check if git is already installed:
```
git --version
```

If not, install with command:
```
sudo apt install -y git
```

**Setup VE-E-II**

Clone VE-E-II repository from GitHub:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile Nim source code into binary executable:
```
nim compile -d:release ve.nim
```

Compilation process takes several minutes and produces executable file `ve`.

Move executable to a directory in PATH so it can be accessed from anywhere:
```
sudo mv ve /usr/local/bin/
sudo chmod +x /usr/local/bin/ve
```

Verify installation succeeded:
```
ve --version
```

**Setup GitHub Token**

Open `.bashrc` or `.zshrc` file in home directory:
```
nano ~/.bashrc
```

Add this line at the end of file:
```
export GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

Replace `ghp_xxxxxxxxxxxxxxxxxxxx` with your previously created token.

Save file with Ctrl+X, Y, Enter.

Reload shell configuration:
```
source ~/.bashrc
```

### Fedora/RHEL/CentOS Linux

**Install Nim**

Run command to install from Fedora repository:
```
sudo dnf install -y nim
```

Verify Nim version:
```
nim --version
```

Install development tools:
```
sudo dnf groupinstall "Development Tools" -y
```

**Install Git**

Check git installation:
```
git --version
```

Install if not present:
```
sudo dnf install -y git
```

**Setup VE-E-II**

Clone repository:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile source code:
```
nim compile -d:release ve.nim
```

Move to system PATH:
```
sudo mv ve /usr/local/bin/
sudo chmod +x /usr/local/bin/ve
```

Test installation:
```
ve --version
```

**Setup GitHub Token**

Edit `.bashrc`:
```
nano ~/.bashrc
```

Add environment variable:
```
export GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

Reload configuration:
```
source ~/.bashrc
```

### macOS (Intel and Apple Silicon)

**Install Nim**

If you don't have Homebrew, install it first:
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Install Nim using Homebrew:
```
brew install nim
```

Verify installation:
```
nim --version
```

**Install Git**

Git usually comes pre-installed on macOS, but if not:
```
brew install git
```

Check git version:
```
git --version
```

**Setup VE-E-II**

Clone repository:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile source code (Intel Mac):
```
nim compile -d:release ve.nim
```

For Apple Silicon Mac, compile with this flag:
```
nim compile -d:release --cpu:arm64 ve.nim
```

Move executable to PATH:
```
sudo mv ve /usr/local/bin/
sudo chmod +x /usr/local/bin/ve
```

Verify:
```
ve --version
```

**Setup GitHub Token**

Edit shell configuration file (Bash or Zsh depending on macOS version):
```
nano ~/.zshrc
```

Or for older Bash:
```
nano ~/.bash_profile
```

Add this line:
```
export GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

Reload configuration:
```
source ~/.zshrc
```

### Windows 10/11 (PowerShell)

**Install Nim**

Open PowerShell as Administrator. Click Windows Start, type "PowerShell", right-click and select "Run as Administrator".

Download Nim installer from https://nim-lang.org/download.html, select Windows installer (.exe).

Run the downloaded installer and follow the setup wizard. Make sure to check the option "Add Nim to PATH".

Verify installation by opening a new PowerShell:
```
nim --version
```

**Install Git**

Download Git for Windows from https://git-scm.com/download/win.

Run the installer and follow the setup wizard. Use default options if you have no specific preferences.

Make sure to check the option "Add Git to PATH" during installation.

Verify git is installed in a new PowerShell:
```
git --version
```

**Install Visual Studio Build Tools** (required for compilation)

Download Visual Studio Build Tools from https://visualstudio.microsoft.com/downloads/.

Run the installer and select "Desktop development with C++" workload.

Complete installation with Microsoft Visual C++ compiler.

**Setup VE-E-II**

Open PowerShell (no need for Administrator for this step).

Clone repository:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile source code:
```
nim compile -d:release ve.nim
```

This process generates file `ve.exe`.

Move executable to a directory in PATH. Identify PATH directory with command:
```
$env:PATH -split ';'
```

Use directory such as `C:\Program Files\Nim\bin` or create custom directory.

Move file:
```
Move-Item -Path .\ve.exe -Destination "C:\Program Files\Nim\bin\ve.exe"
```

Verify:
```
ve --version
```

**Setup GitHub Token**

Open PowerShell and edit profile with command:
```
notepad $PROFILE
```

If file doesn't exist, it will prompt to create. Click yes.

Add this line:
```
$env:GITHUB_TOKEN = "ghp_xxxxxxxxxxxxxxxxxxxx"
```

Replace token with your previously created token.

Save file (Ctrl+S) and close.

Reload profile:
```
. $PROFILE
```

Verify environment variable:
```
$env:GITHUB_TOKEN
```

### Windows 10/11 (Command Prompt / CMD)

**Install Nim, Git, Visual Studio Build Tools**

Follow the same steps as the PowerShell section above for all three components.

**Setup VE-E-II**

Open Command Prompt (Win+R, type `cmd`, Enter).

Clone repository:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile source code:
```
nim compile -d:release ve.nim
```

Move `ve.exe` to PATH directory such as `C:\Program Files\Nim\bin`.

**Setup GitHub Token**

In Command Prompt, set environment variable for current session:
```
set GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

For permanent setup (persists after restart), use setx:
```
setx GITHUB_TOKEN ghp_xxxxxxxxxxxxxxxxxxxx
```

Verify token is set:
```
echo %GITHUB_TOKEN%
```

**Note on Windows CMD** - Environment variables use different syntax than PowerShell. If using Command Prompt, use `%GITHUB_TOKEN%` instead of `$env:GITHUB_TOKEN`.

### Android (Termux)

**Install Termux**

Download Termux from F-Droid store at https://f-droid.org/en/packages/com.termux/ (recommended for security).

Alternatively, download from Google Play Store at https://play.google.com/store/apps/details?id=com.termux.

Install the application on your Android device.

Grant file system permissions when prompted.

**Install Nim**

Open Termux application and update package manager:
```
pkg update
pkg upgrade -y
```

Install Nim from Termux repository:
```
pkg install -y nim
```

Verify installation:
```
nim --version
```

Install build essentials and Git:
```
pkg install -y build-essential git
```

**Install Git**

Git is included in build-essential but verify installation:
```
git --version
```

If not installed separately:
```
pkg install -y git
```

**Setup VE-E-II**

Create a working directory for projects:
```
mkdir -p ~/projects
cd ~/projects
```

Clone VE-E-II repository:
```
git clone https://github.com/VersaNexusIX/ve-e-ii.git
cd ve-e-ii
```

Compile source code:
```
nim compile -d:release ve.nim
```

Compilation may take 5-10 minutes on mobile device due to limited processing power.

Create symlink in termux bin directory for easy access:
```
ln -s ~/projects/ve-e-ii/ve ~/bin/ve
```

Verify installation:
```
ve --version
```

**Setup GitHub Token**

Edit `.bashrc` file in home directory:
```
nano ~/.bashrc
```

Add this line at the end:
```
export GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
```

Replace `ghp_xxxxxxxxxxxxxxxxxxxx` with your GitHub token.

Save with Ctrl+X, Y, Enter.

Reload configuration:
```
source ~/.bashrc
```

Verify token is set:
```
echo $GITHUB_TOKEN
```

**Termux-Specific Considerations**

Termux has limited storage compared to desktop systems. Use `termux-setup-storage` to access device storage if needed.

Compilation on Android devices takes longer due to hardware limitations. Be patient during the compile step.

Battery usage increases during git operations. Keep device plugged in if performing large push operations.

Termux can be kept running in background, allowing you to execute git operations while using other apps.

File paths in Termux use Unix-style (`/home/user`) instead of Android style (`/sdcard`).

## Usage

Run the application with command:
```
ve
```

Tool displays main menu with 5 command options:

**1. Create Repo (Robust)** - Creates new repository with interactive setup. Tool will ask:
- Repository name (required)
- Description (optional)
- Private or public (default: public)
- SSH or HTTPS protocol (default: SSH)
- Generate README.md automatically (default: yes)
- License choice: MIT, Apache 2.0, GNU GPLv3, or skip (default: skip)

After configuration is complete, tool will:
- Create repository on GitHub
- Initialize git in local folder
- Setup remote origin
- Generate README and LICENSE if selected

Example usage:
```
$ ve
[INFO] 🌱 Setup Repository Baru...
Repository Name: my-awesome-project
Description (Optional): A web application for task management
Private? (y/n) [n]: n
Select Remote Protocol:
1. SSH (git@github.com...)
2. HTTPS (https://github.com...)
Choice [1]: 1
Create README.md? (y/n) [y]: y
Select License:
1. MIT
2. Apache 2.0
3. GNU GPLv3
4. Skip
Choice [4]: 1
[SUCCESS] Repo 'my-awesome-project' created!
```

**2. Commit Repo (Secure)** - Performs staging and commit of file changes. Tool will:
- Display status of file changes (`git status`)
- Request commit message from user
- Stage all files with `git add .`
- Commit with user-provided message

Commit message cannot be empty. If folder is not a git repository, tool will error and request to initialize git first.

Example usage:
```
$ ve
[INFO] 📝 Commit Changes...
M  src/main.py
M  README.md
?? .gitignore
Commit Message: Add main feature and update docs
[SUCCESS] Commit succeeded!
```

**3. Push Repo (Auto-Init)** - Pushes code to GitHub. Tool automatically:
- Detects current branch name
- If repository is empty (no HEAD), performs initial commit
- Pushes to detected branch with `-u` flag (set upstream)
- Handles errors with troubleshooting tips

Auto-Init feature ensures initial commit is created before push if repository is empty.

Example usage:
```
$ ve
[INFO] 🚀 Preparing Takeoff...
[INFO] Target Branch: main
[INFO] Pushing to origin/main...
[SUCCESS] Push succeeded!
```

**4. Delete Repo** - Deletes repository from GitHub with dual safety confirmations:
- First, user must input repository name (case-sensitive)
- Second, user must type "delete" to confirm deletion
- Option to delete remote origin in local git as well

Danger zone is indicated with ASCII art and red color. This is an irreversible operation so be careful.

Example usage:
```
$ ve
⚠️  DANGER ZONE ⚠️
Repository Name to Delete (Case Sensitive): my-old-project
Type 'delete' to destroy 'my-old-project': delete
[SUCCESS] Repo 'my-old-project' has been deleted forever...
Delete local remote origin? (y/n) [n]: y
[INFO] Local remote deleted.
```

**0. Exit** - Exit the application.

## Environment Variables

Application requires one environment variable to function:

**GITHUB_TOKEN** - Personal Access Token from your GitHub account. Format: `ghp_xxxxxxxxxxxxxxxxxxxx`. This token must have `repo` and `delete_repo` scopes. If variable is not set, application will error at startup.

Check if token is set:

Linux/macOS/Termux:
```
echo $GITHUB_TOKEN
```

Windows PowerShell:
```
$env:GITHUB_TOKEN
```

Windows Command Prompt:
```
echo %GITHUB_TOKEN%
```

## Troubleshooting

**Error: "Environment Variable 'GITHUB_TOKEN' belum di-set!"**

This means GITHUB_TOKEN environment variable is not detected. Solution:
- Ensure you have created GitHub token at https://github.com/settings/tokens/new
- Ensure you have added export/set GITHUB_TOKEN in shell configuration file
- For Linux/macOS/Termux, ensure you ran `source ~/.bashrc` or `source ~/.zshrc` after editing file
- For Windows, close and open new PowerShell/CMD after setting environment variable
- Check with `echo $GITHUB_TOKEN` (Linux/macOS/Termux) or `echo %GITHUB_TOKEN%` (Windows CMD) or `$env:GITHUB_TOKEN` (Windows PowerShell)

**Error: "Git binary not found"**

Git is not installed or not in PATH. Solution:
- For Ubuntu/Debian: `sudo apt install -y git`
- For Fedora/RHEL: `sudo dnf install -y git`
- For macOS: `brew install git`
- For Termux: `pkg install -y git`
- For Windows, install from https://git-scm.com/download/win and check "Add Git to PATH"
- Restart terminal/PowerShell after installation

**Error: "Bukan git repo atau git belum init"** (on commit/push)

Current folder is not a git repository. Solution:
- Use "Create Repo" command first to setup repository
- Or manually init with `git init` and setup remote

**Error: "Gagal push (Exit Code 128)" or authentication error**

Usually because SSH key is not setup or token is invalid. Solution:
- If using SSH, ensure SSH key is added to GitHub: https://github.com/settings/keys
- Generate SSH key if not present: `ssh-keygen -t ed25519 -C "your_email@example.com"`
- Ensure GitHub token is valid and not expired
- Try test connection with `git ls-remote https://github.com/VersaNexusIX/ve-e-ii.git`

**Error: "Gagal compile" or "nim: command not found"**

Nim is not installed or not in PATH. Solution:
- Ensure you followed Nim installation steps for your OS in Installation section
- Ensure you restarted terminal after installing Nim
- Check with `nim --version`

**Tool runs slowly when creating repository**

This is normal if fetching license content from GitHub API or internet connection is slow. Wait a few seconds for process to complete.

**Repository created but local folder is not initialized with git**

Sometimes race condition occurs. Solution:
- Manually setup by opening terminal in folder
- Run command: `git init` and `git remote add origin https://github.com/YourUsername/repo-name.git`

**Termux-Specific: "Permission denied" when accessing files**

Termux runs in isolated environment. Solution:
- Use `termux-setup-storage` to grant storage permissions
- Use `~/storage/downloads` for accessing device downloads
- Use `~/projects` for your git repositories

**Termux-Specific: Compilation fails with "not enough memory"**

Android device ran out of memory. Solution:
- Close other applications running
- Restart Termux session with `exit` and reopen
- Ensure at least 500MB free storage available

## Tips and Tricks

**SSH is more secure than HTTPS** - SSH requires key pair setup but is more secure and doesn't need password input on every push.

**Generate SSH Key** (if you don't have one):
```
ssh-keygen -t ed25519 -C "your_email@example.com"
```

Press Enter for all prompts (default path and no passphrase).

Add public key to GitHub: https://github.com/settings/keys, click "New SSH key", paste contents of `~/.ssh/id_ed25519.pub`.

**Write descriptive commit messages** - Use format like "Add feature X", "Fix bug Y", "Update documentation" instead of just "update" or "fix".

**Use .gitignore** - Create `.gitignore` file in repository root to exclude files that shouldn't be committed (node_modules, __pycache__, .env, etc).

Example `.gitignore` for Python project:
```
__pycache__/
*.py[cod]
*$py.class
.env
venv/
.vscode/
```

**Token management** - For security, generate token with limited duration (30-90 days) and rotate tokens periodically.

**Private repository** - For sensitive projects or work in progress, set repository as private when creating.

**Multiple accounts** - Store different tokens in different shell sessions or scripts for managing multiple GitHub accounts.

## Limitations and Known Issues

**API Rate Limiting** - GitHub API has 60 requests per hour limit for unauthenticated requests and 5000 per hour for authenticated requests. This tool uses authentication so most operations won't hit this limitation.

**Default branch name** - Tool attempts auto-detect branch name in order: current branch → default branch from config → fallback to "main". If issues occur, manually specify branch name in git config.

**License content fetch** - Fetching license from GitHub API requires stable internet connection. If fetch fails, LICENSE file won't be generated but repository will still be created.

**Windows path handling** - On Windows, if path contains spaces or special characters, ensure they are properly quoted in command line.

**Termux performance** - Compilation and large push operations take significantly longer on mobile devices due to hardware limitations.

## Contributing

For contributions or bug reports, please open an issue at repository: https://github.com/VersaNexusIX/ve-e-ii/issues

## License

This project uses MIT License. See LICENSE file for details.

## Support

For further assistance or questions, please contact author or open an issue on GitHub repository.

---

**Last Updated:** February 2026  
**Repository:** https://github.com/VersaNexusIX/ve-e-ii  
**Author:** VersaNexusIX  
**Supported Platforms:** Linux (Ubuntu, Debian, Fedora, RHEL, CentOS), macOS (Intel, Apple Silicon), Windows 10/11, Android (Termux)
