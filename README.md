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


## Development roadmap
1. **Game polish:** clear puzzle wording, reliable answer checking, one hint per level, and mobile usability.
2. **Player profiles:** optional sign-in and server-side progress storage.
3. **Leaderboard:** server-validated scores, anti-cheat checks, and fair ranking rules.
4. **Solana integration:** optional wallet connection for identity only at first; never request seed phrases or private keys.
5. **Project sustainability:** transparent sponsorship or optional cosmetic purchases, with clear terms. No deposits or promised token rewards in the prototype.

Build in this order. Do not add payments, token rewards, or wallet transactions until the game, privacy, security, and legal requirements have been reviewed.
