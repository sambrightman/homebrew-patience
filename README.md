# homebrew-patience

[![brew test-bot status](https://github.com/sambrightman/homebrew-patience/workflows/brew%20test-bot/badge.svg)](https://github.com/sambrightman/homebrew-patience/actions)

Perhaps there isn't a need to make it hard to use Python 2 immediately that it is unsupported upstream? [Patience makes better Homebrew](https://blog.homebrewing.org/home-brewing-timeline-fermentation-times/).

## How do I install these formulae?
`brew install sambrightman/patience/<formula>`

Or `brew tap sambrightman/patience` and then `brew install <formula>`.

Homebrew asks you to trust taps other than its own first: `brew trust sambrightman/patience`.

## Changing a formula
Open the pull request as a draft, so it can't be merged by accident: merging skips publishing the bottles. Once the tests pass, run the [brew pr-pull](https://github.com/sambrightman/homebrew-patience/actions/workflows/publish.yml) workflow with its number.

## Documentation
`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
