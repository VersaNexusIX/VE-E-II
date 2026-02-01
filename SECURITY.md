# Security Policy for VE-E-II

## Overview

VE-E-II handles sensitive GitHub credentials and performs authenticated API operations. This security policy outlines the security measures implemented in VE-E-II and best practices for users to maintain a secure development environment.

## Security Features

**GitHub Token Protection** - VE-E-II never logs, stores, or transmits your GitHub token beyond what is necessary for API authentication. The token is only used for direct communication with GitHub API endpoints.

**HTTPS Communication** - All communication with GitHub API occurs over HTTPS protocol, ensuring encrypted transmission of credentials and data.

**No Token Persistence** - The tool does not cache, save, or store GitHub tokens in configuration files, temporary directories, or log files. Token is read from environment variable at runtime only.

**Input Validation** - Repository names, descriptions, and commit messages are validated before being sent to GitHub API to prevent injection attacks.

**Safe Git Operations** - All git commands are executed through safe wrapper functions that capture errors and prevent shell injection attacks.

**Environment Variable Isolation** - GITHUB_TOKEN is read from environment variables at runtime, isolating it from the application code and preventing accidental exposure in source code.

## Token Security Guidelines

### Creating Secure Tokens

Generate your GitHub Personal Access Token with minimal required scopes only. VE-E-II requires only two scopes:

- `repo` - For create, read, and push operations on repositories
- `delete_repo` - For repository deletion operations

Do not grant additional scopes such as `admin:org_hook`, `admin:repo_hook`, `admin:gpg_key`, `user:email`, or any other unnecessary permissions.

Set an expiration date for your token. GitHub recommends 30 to 90 days expiration. Tokens with no expiration increase security risk if leaked.

### Storing Tokens Securely

Never commit your GitHub token to version control. Do not include tokens in `.env` files that are committed to repositories.

Store tokens in shell configuration files with restricted permissions. On Linux/macOS, ensure `~/.bashrc` and `~/.zshrc` have 600 permissions:
```
chmod 600 ~/.bashrc
chmod 600 ~/.zshrc
```

On Windows, environment variables are stored in registry and protected by Windows security. Use separate user accounts for different GitHub accounts if managing multiple tokens.

Use OS-level secret managers when available:
- Linux: Use `pass` password manager or `systemd user secrets`
- macOS: Use Keychain through `security` command
- Windows: Use Windows Credential Manager or Windows Vault

For production environments, use CI/CD platform secret management:
- GitHub Actions Secrets
- GitLab CI Variables
- Jenkins Credentials
- CircleCI Project Variables

### Token Rotation

Rotate your GitHub token every 30 to 90 days. Generate a new token and update your environment variable.

If you suspect token compromise, revoke immediately at https://github.com/settings/tokens and generate a new token.

Monitor GitHub Security Log at https://github.com/settings/security-log for suspicious token usage patterns.

Check authorized applications at https://github.com/settings/applications for unauthorized access.

### Token Leak Response

If your token is exposed:

1. Immediately go to https://github.com/settings/tokens and delete the compromised token
2. Review GitHub Security Log at https://github.com/settings/security-log for unauthorized activities
3. Check repository activity at https://github.com/your-username?tab=repositories for unusual commits or deletions
4. If repositories were deleted, contact GitHub Support to attempt recovery
5. Generate a new token with a different name
6. Update your environment variable with the new token
7. Audit your git remote URLs to ensure no credentials are embedded

## SSH Key Security

When using SSH protocol for git operations:

Generate SSH key with ED25519 algorithm (more secure than RSA):
```
ssh-keygen -t ed25519 -C "your_email@example.com"
```

When prompted for passphrase, enter a strong passphrase. Do not leave it empty. Passphrases protect private key if your device is compromised.

Add SSH key to SSH agent:
```
ssh-add ~/.ssh/id_ed25519
```

On macOS, add passphrase to Keychain:
```
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
```

Store private key (`~/.ssh/id_ed25519`) with restricted permissions (600):
```
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

Add only public key (`id_ed25519.pub`) to GitHub at https://github.com/settings/keys.

Never share your private key with anyone. If private key is compromised, delete it from GitHub immediately and generate a new key pair.

Use separate SSH keys for different devices if applicable. This limits exposure if one device is compromised.

## Account Security

**Two-Factor Authentication** - Enable two-factor authentication (2FA) on your GitHub account at https://github.com/settings/security/two-factor-authentication. This protects your account even if token is compromised.

**Authorized Applications** - Review authorized applications and personal access tokens regularly at https://github.com/settings/applications. Remove tokens and applications you no longer use.

**Security Log Review** - Check GitHub Security Log at https://github.com/settings/security-log monthly for suspicious activity patterns or unauthorized access attempts.

**Email Verification** - Keep your email address updated and verified. GitHub uses email for security notifications and account recovery.

**Recovery Codes** - Save recovery codes when enabling 2FA. Store them securely offline in case you lose access to your 2FA device.

## Secure Usage Practices

**No Token in Arguments** - Never pass token as command-line argument. Always use environment variable:

Insecure (do not use):
```
ve --token ghp_xxxxxxxxxxxxxxxxxxxx
```

Secure (use environment variable):
```
export GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx
ve
```

**No Token in Terminal History** - If you accidentally type token in terminal, clear history:

On Linux/macOS:
```
history -c
rm ~/.bash_history ~/.zsh_history
```

On Windows PowerShell:
```
Remove-Item (Get-PSReadlineOption).HistorySavePath
```

**Isolated Environments** - Use separate user accounts or containerized environments for different GitHub accounts. This prevents cross-contamination if one token is leaked.

**Temporary Tokens** - For one-time operations or testing, generate temporary tokens with specific expiration (1 day). This limits exposure window.

**Repository Privacy** - Keep sensitive repositories private until they are ready for public release. Use private repositories for work-in-progress and secrets management.

**Commit Security** - Sign your git commits with GPG keys for verification:

Generate GPG key:
```
gpg --full-generate-key
```

Configure git to use GPG key:
```
git config --global user.signingkey YOUR_GPG_KEY_ID
git config --global commit.gpgsign true
```

Sign commits:
```
git commit -S -m "Your commit message"
```

Add public GPG key to GitHub at https://github.com/settings/keys.

## Dependency Security

VE-E-II is written in Nim and uses only standard library modules. No external dependencies are required beyond:

- Nim standard library (core, included with Nim installation)
- Git (system executable, not Nim package)
- GitHub API (accessed via HTTPS, no client library)

This minimizes attack surface and dependency vulnerabilities. No third-party Nim packages are imported.

Keep your Nim installation updated to latest stable version for security patches:

On Ubuntu/Debian:
```
sudo apt upgrade nim
```

On Fedora/RHEL:
```
sudo dnf upgrade nim
```

On macOS:
```
brew upgrade nim
```

On Termux:
```
pkg upgrade nim
```

## Platform-Specific Security

**Linux Security** - Use `sudo` cautiously when installing VE-E-II. Review commands before executing with elevated privileges. Keep your Linux distribution updated with security patches.

**macOS Security** - System Integrity Protection (SIP) prevents modifications to protected directories. Install VE-E-II to `/usr/local/bin` which is outside SIP protection. Grant Gatekeeper exceptions if prompted.

**Windows Security** - Use PowerShell with execution policy to prevent unauthorized script execution. Run as Administrator only when necessary. Keep Windows Defender or your antivirus updated.

**Termux Security** - Termux runs in isolated sandbox on Android. Grant file system permissions carefully. Use F-Droid version for enhanced security over Google Play version. Keep Termux and all packages updated via `pkg upgrade`.

## Reporting Security Vulnerabilities

If you discover a security vulnerability in VE-E-II, please report it responsibly.

Do not open public GitHub issues for security vulnerabilities. Public disclosure allows attackers to exploit the vulnerability before a patch is available.

Instead, send a detailed vulnerability report to the project maintainer with following information:

- Description of the vulnerability
- Steps to reproduce the issue
- Potential impact and severity
- Suggested remediation if applicable

Contact information is available in the main README.md file.

The maintainer will:

1. Acknowledge receipt of vulnerability report within 48 hours
2. Investigate and confirm the vulnerability
3. Develop a security patch
4. Coordinate release timing to allow users to update before public disclosure
5. Credit the reporter if they wish (optional)

## Security Audit Checklist

For security-conscious users, here is a checklist to verify secure VE-E-II usage:

- GitHub token created with minimal required scopes (`repo` and `delete_repo` only)
- Token has expiration date (30-90 days recommended)
- Token stored in environment variable, not in source code or configuration files
- Shell configuration files have restricted permissions (chmod 600)
- SSH key generated with ED25519 algorithm and protected with passphrase
- SSH key private file has restricted permissions (chmod 600)
- Two-factor authentication enabled on GitHub account
- GitHub Security Log reviewed for suspicious activity
- Authorized applications and tokens reviewed and cleaned up
- No sensitive information committed to repositories
- Commits are GPG signed for verification
- VE-E-II and Nim kept updated to latest stable version
- Terminal history cleared after working with sensitive information
- Different tokens used for development and production environments

## Security Limitations

VE-E-II is a client-side tool. The following security aspects are outside VE-E-II control:

**GitHub API Security** - GitHub handles API security and token validation. Token leaked to third parties can be abused regardless of VE-E-II security.

**Terminal Security** - If your terminal is compromised, environment variables can be read. Keep your system updated and use antivirus/antimalware software.

**Network Security** - If your network is compromised with Man-in-the-Middle attacks, HTTPS can be intercepted. Use secure networks only. Avoid public WiFi for sensitive operations.

**System Compromise** - If your system is compromised with malware or rootkit, credentials can be extracted. Keep your operating system and software updated.

**User Error** - VE-E-II cannot prevent users from accidentally sharing tokens or committing sensitive files. User responsibility is essential.

## Security Updates

Subscribe to security updates for VE-E-II by watching the GitHub repository at https://github.com/VersaNexusIX/ve-e-ii/releases.

Enable GitHub notifications for security advisories at https://github.com/settings/notifications.

Review release notes for security patches and update VE-E-II promptly when security updates are released.

## Compliance

VE-E-II follows these security standards:

**OWASP Secure Coding Practices** - Implementation follows OWASP guidelines for secure coding, input validation, and error handling.

**CWE (Common Weakness Enumeration)** - VE-E-II is designed to prevent common weaknesses such as CWE-522 (Insufficiently Protected Credentials), CWE-798 (Use of Hard-coded Credentials), and CWE-78 (OS Command Injection).

**NIST Cybersecurity Framework** - Token management follows NIST recommendations for identification, protection, detection, response, and recovery.

## Frequently Asked Questions

**Q: Is my GitHub token sent to VE-E-II servers?**

A: No. VE-E-II is entirely client-side. Your token is never sent anywhere except directly to GitHub API endpoints over HTTPS. VE-E-II has no central servers.

**Q: Can VE-E-II steal my GitHub token?**

A: No. VE-E-II reads your token from environment variable at runtime. It never stores or logs tokens. You can review the source code at https://github.com/VersaNexusIX/ve-e-ii to verify this.

**Q: What happens if my token is compromised?**

A: Immediately revoke the token at https://github.com/settings/tokens and generate a new one. Check your GitHub Security Log for unauthorized activities and take corrective action.

**Q: Should I use SSH or HTTPS?**

A: SSH is more secure if you set up SSH keys correctly with passphrase protection. HTTPS is simpler but requires token in environment. Use SSH for production and HTTPS for development.

**Q: How often should I rotate my token?**

A: Rotate every 30 to 90 days. More frequent rotation (every 30 days) is recommended for production environments or if token may have been exposed.

**Q: Can I use the same token for multiple machines?**

A: Technically yes, but not recommended. Use separate tokens for each machine if possible. If one machine is compromised, only that token needs to be revoked.

**Q: Is VE-E-II safe to use on shared computers?**

A: No. On shared computers, your token stored in environment variable can be read by other users. Use VE-E-II only on computers where you are the sole user.

**Q: What if I accidentally commit my token to a repository?**

A: Immediately revoke the token at https://github.com/settings/tokens. The token remains compromised even after deletion from git history due to git immutability. You must revoke and generate a new one.

**Q: Does VE-E-II work without internet connection?**

A: No. VE-E-II requires internet for all operations (create, commit, push, delete) as they communicate with GitHub API. Local-only operations are not supported.

**Q: Is VE-E-II open source?**

A: Yes. VE-E-II is open source under MIT license. You can review the source code to verify security implementation at https://github.com/VersaNexusIX/ve-e-ii.

## Security Contact

For security concerns, vulnerabilities, or security policy questions, contact the project maintainer. Do not use public issue tracker for security matters.

Detailed contact information is available in the main README.md file and at https://github.com/VersaNexusIX.

## Version History

**VE-E-II v5.1** (February 2026) - Initial security policy document. Token-based authentication with GitHub API, HTTPS communication, environment variable isolation, input validation, safe git wrappers.

## Last Update

This security policy was last updated in February 2026. Check the GitHub repository for the most recent version.

---

**Repository:** https://github.com/VersaNexusIX/ve-e-ii  
**Author:** VersaNexusIX  
**License:** MIT  
**Last Updated:** February 2026

