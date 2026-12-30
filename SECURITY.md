# Security and privacy reports

Start with the latest code on `main` and identify the APK build you tested. Never post credentials, signing keys, private photographs or step-by-step exploit details in public issues.

## Report privately

Open the [Security tab](https://github.com/chillaxnet/WAiNK/security). If **Report a vulnerability** is available, use it to contact the maintainer privately. Otherwise, open a public issue titled **Private reporting channel requested** and ask the maintainer for a private contact method. Leave technical details out of that issue.

In the private report, include the Android version, affected build, observed impact and a minimal reproduction with synthetic data. Remove device identifiers and personal information from logs.

## Check the APK

For build 14, compare the SHA-256 digest with [SHA256SUMS](SHA256SUMS). If it differs, do not install the file. The [restoration script](scripts/restore.py) checks this digest before extracting the recognition model.
