# DoraHacks submission — copy-paste text

## Project name
Tavern Duel Arena

## Tagline
Two gnomes walk into a tavern. One leaves with the pot.

## Short description
A commit-reveal wagering game as a single Gno realm: two players stake the same
GNOT on a tavern brawl (🍺 Ale vs 🧹 Broom vs 🗡️ Dagger), the winner's pot is paid
automatically when the second reveal lands, and deadline rules protect every stake.
The arena UI is served by the realm itself through gnoweb.

## Long description
Two players stake the same GNOT on a tavern brawl — Ale beats Broom, Broom beats
Dagger, Dagger beats Ale, ties are refunded in full. Fairness comes from
commit-reveal: both players lock sha256("<move>:<salt>") before either sees the
other's move, so nobody can copy or react, and reveals are verified on-chain
before payout.

The realm handles the full game lifecycle: create, join, reveal, resolve,
and every walkout case — an unjoined duel is refundable by its creator, a silent
revealer forfeits the pot to the player who revealed on time, and if nobody
reveals both stakes are refunded. The house rake (2.5% by default, admin-tunable)
accumulates in an on-chain treasury the admin can withdraw; player escrow is
accounted separately and never mixable.

The game is playable end-to-end on the Onyx testnet with gnokey, and the realm
renders its own interface in gnoweb: the arena overview with open duels and recent
results, per-duel pages that keep moves sealed until reveal, per-player pages, a
leaderboard, and working forms for RevealDuel and ClaimForfeit. A standalone
commitment calculator in the repo builds the hash and the exact gnokey commands.

Everything is tested: 12 test cases covering full flows, ties, every timeout path,
commitment-mismatch and double-reveal rejection, stake bounds, admin permissions,
and every render route — `gno test ./...` is green.

## Submission checklist
- [x] Live deployment on the Gno.land testnet (onyx-1)
      gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
      UI: https://onyx.testnets.gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
- [x] Public code repository: https://github.com/Eamon3949/tavern-duel-arena
- [x] Genuine Gno component: the `duels` realm (+ gnomod, tests)
- [x] README explaining what it does and how to use it
- [x] Demo video (42 s): video/tavern-duel-arena-demo.mp4
- [x] Short description (above)

## Demo video outline (already rendered)
1. Title
2. Arena home on gnoweb (live)
3. Duel #1 detail — sealed moves, revealed moves, result, payout
4. Terminal: the four real transactions and the DuelWon event
5. Player stats
6. Leaderboard
7. End card with links

## Prize wallet
g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m (dedicated testnet key; mnemonic stored
in keys/tavern-mnemonic.txt inside the repo working copy, gitignored)

## Submission status

- [x] Submitted on DoraHacks (2026-11-29) - **Build Submitted, Under Review**
- [x] Build page: https://dorahacks.io/build/52395
- [x] Hackathon page listing: Gnome Tavern Hackathon | Builds 70
