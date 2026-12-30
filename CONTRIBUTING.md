# Contributing to WAiNK

## Report a problem

[Open an issue](https://github.com/chillaxnet/WAiNK/issues/new/choose) and pick a template. For an incorrect suggestion, tell us the actual car, the first few guesses and the viewing angle. For an incorrect price, include the market, year, trim and a link to the source.

Keep identifying details out of public reports. You can describe a photo without uploading it. If you share a screenshot, remove faces, plates, addresses and location data first. Use the [security policy](SECURITY.md) for sensitive reports.

## Propose a change

1. Fork the repository, clone your fork and create a branch such as `fix/engine-selection`.
2. Keep the change focused. Use English for project documentation and match the existing interface language for app text.
3. Follow the [test instructions](docs/TECHNIQUE.md#test-the-interface). For recognition or camera changes, describe what you tested on a physical Android device.
4. Check `git diff --stat` for unexpected binaries. Keep signing keys, access tokens, personal photos and local configuration out of the commit.
5. Open a pull request against `main`. Explain what changed and how someone else can reproduce the result.

For catalog changes, include the source, license and model year. Distinguish a new-car starting price from a used-car estimate. Do not reorder labels without updating the matching recognition references.

## Community

Be specific and respectful. Discuss the change under review, give people time to respond and credit their work. Do not post personal information or material you lack permission to share.
