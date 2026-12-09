# Security Policy

## Reporting a Vulnerability

**Please do not open a public issue for security vulnerabilities.**

Report them privately through GitHub instead:

1. Go to the [Security Advisories](../../security/advisories/new) page of this repository.
2. Click "Report a vulnerability".
3. Describe the problem in as much detail as you can.

### What to Include

- A description of the vulnerability
- Steps to reproduce it
- The potential impact
- A suggested fix, if you have one

### What to Expect

This project is maintained by one person, on a best-effort basis. Reports are
read and acknowledged as soon as possible, and you will be kept informed of
progress on a fix. You will be credited in the advisory unless you prefer to
remain anonymous.

## Supported Versions

Only the latest version on the `main` branch is supported. Fixes are not
backported.

## Security Features

This repository has the following GitHub security features enabled:

- Branch protection on `main`
- Private vulnerability reporting
- Secret scanning with push protection
- Dependabot alerts and security updates
- Code scanning (CodeQL)

## For Contributors

- Never commit secrets (API keys, passwords, tokens).
- Keep dependencies up to date.
