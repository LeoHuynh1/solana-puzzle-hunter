# SOLANA PUZZLE HUNTER

A responsive browser puzzle game inspired by the Solana ecosystem.

## Prototype features
- Three short puzzle levels
- Answer checking, hints, score, and level progression
- Progress saved locally in the browser
- Responsive mobile and desktop layout
- No wallet connection, deposits, tokens, payments, or prize claims

## Run
Open `index.html` in a modern browser. No build step or package installation is required.

## GitHub Pages
1. Open **Settings → Pages**.
2. Under **Build and deployment**, choose **GitHub Actions** as the source.
3. The workflow at `.github/workflows/pages.yml` deploys the static site on pushes to `main`.
4. Expected URL: https://leohuynh1.github.io/solana-puzzle-hunter/

GitHub Pages may require a public repository or an eligible GitHub plan for private-repository publishing.

## Current limitations
Scores are stored locally and are not a global or tamper-resistant leaderboard. The game is not yet connected to Solana and does not handle money or rewards. Never enter a seed phrase, private key, password, or wallet recovery code into this project.
