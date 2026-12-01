# mind-flow-tech/homebrew-tap

Homebrew tap for Mind Flow Tech tools.

## Serena CLI

```sh
brew install mind-flow-tech/tap/serena
```

That single command taps this repository (`mind-flow-tech/homebrew-tap`, which
Homebrew resolves as `mind-flow-tech/tap`) and installs the formula. Then:

```sh
serena --version
```

The formula installs the published [`@serena-ai/cli`](https://www.npmjs.com/package/@serena-ai/cli)
npm package and depends on Homebrew's `node`. A standalone-binary formula can
replace it once release assets are published.

Other install routes and the full CLI reference: <https://withserena.ai>.

## Maintaining

`Formula/serena.rb` tracks the `@serena-ai/cli` version on npm. To bump by hand:

```sh
brew bump-formula-pr --version <x.y.z> mind-flow-tech/tap/serena
# or edit url + sha256 (shasum -a 256 of the downloaded tarball) and run:
brew audit --strict --online mind-flow-tech/tap/serena
brew test mind-flow-tech/tap/serena
```

## License

[MIT](LICENSE)
