# Security policy

MotionCraft opens untrusted media, projects, interchange files, fonts and presets, and offers CLI,
control-channel and MCP automation. Reports about those inputs, the automation boundary,
dependencies or release artifacts are welcome.

## Reporting a vulnerability

Report privately through GitHub: **Security › Report a vulnerability** on
[this repository](https://github.com/krishnashahane/motioncraft/security/advisories/new).
Do not open a public issue for a security problem, and do not attach working exploits, private
projects or sensitive crash dumps anywhere public.

A useful report has the MotionCraft version or commit, OS and architecture, the affected component,
the impact, reproduction steps and any workaround. For a parsing problem, describe the file format,
its size and SHA-256, and whether the sample is synthetic. Strip personal paths and credentials from
logs.

Please give the maintainers time to fix the problem before disclosing details. Only the latest
release and `main` receive security fixes.

## Regression samples

A regression fixture must be minimized, redistributable, free of private content, and documented
with the expected safe failure, plus an `.attribution` sidecar and a row in `ATTRIBUTION.md`.
