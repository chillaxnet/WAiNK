# GitHub releases and contributions

The default branch of [chillaxnet/WAiNK](https://github.com/chillaxnet/WAiNK) is `main`. Keep the repository private while reviewing distribution rights for the bundled assets.

## Get build 14

Download **WAiNK.apk** from [Releases](https://github.com/chillaxnet/WAiNK/releases) when available. Alternatively, select **Code → Download ZIP**, extract the entire archive and follow the [offline installation instructions](../README.md#install-waink). Python 3.11 or later can reconstruct the signed APK from the files in `packages/`.

## Publish build 14 manually

Check the [release workflow](../.github/workflows/release.yml) first. If the release already exists or a run is in progress, skip this step. Otherwise, sign in with GitHub CLI, restore the APK and run these checks from a clean clone of the private repository.

```sh
gh repo view --json nameWithOwner,visibility
gh release list
git fetch --tags
git tag --list build-14
sha256sum -c SHA256SUMS
```

If the repository is correct, the checksum matches and the tag is absent, publish the verified APK from the build 14 revision.

```sh
gh release create build-14 release/WAiNK.apk SHA256SUMS --target "$(git rev-parse HEAD)" --title WAiNK --notes-file docs/RELEASE.md
```

## Submit a change

1. Create a branch with `git switch -c feature/car-details`.
2. Make your changes and [run the interface tests](TECHNIQUE.md#test-the-interface).
3. Review the diff, commit your changes and run `git push -u origin HEAD`.
4. Open a pull request with `gh pr create --web`. Review the changes and test results before merging.

Keep the original build 14 release and its checksum available for restoration.
