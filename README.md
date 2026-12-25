# SOLANA PUZZLE HUNTER

Live website: https://leohuynh1.github.io/solana-puzzle-hunter/

## Features
- Five puzzle levels, hints, scoring and local progress.
- Optional email magic-link sign-in through Supabase.
- Shared global leaderboard backed by Supabase.
- Local play remains available before backend configuration.
- No wallet connection, deposits, tokens, payments, or prize claims.

## Supabase setup required to activate online accounts
1. In Supabase Project Settings / API (or Connect), copy the Project URL and the publishable key (or legacy anon public key).
2. Edit supabase-config.js and replace both placeholders. These values are intended for browser use. Never use a secret or service_role key.
3. In Supabase SQL Editor, run the complete contents of supabase-schema.sql.
4. In Supabase Authentication URL Configuration, add https://leohuynh1.github.io as an allowed redirect URL and set the site URL appropriately.
5. Configure email delivery if the default test email limit is insufficient.
6. Commit the updated config to main; GitHub Pages deploys automatically.

## Security limitation
The first online leaderboard is community-submitted, not cheat-proof: the browser submits score totals. Do not use it for prizes, payments, token rewards, or valuable competitions. A trusted server-side scoring endpoint and rate limiting must be added first.

## Privacy
The leaderboard publicly displays player-chosen nicknames and scores. Never ask players for seed phrases, private keys, passwords, or wallet recovery codes.
