# mod-farsight-remote

Lets [Farsight](https://github.com/Willzman/Farsight) remote sessions use the Auction House and collect
auction house mail without standing at an auctioneer or a mailbox. Characters are never moved or
teleported, and the module writes to no database itself: the core's own AH and mail handlers do the work.

## How a session becomes a remote session

All of these must hold:
- the connection comes from `FarsightRemote.AllowedAddress` (loopback only: the headless client runs on
  the server);
- `CMSG_AUTH_SESSION` carries HMAC-SHA1(`FarsightRemote.Secret`, auth digest ‖ account name) in the 20
  bytes the core reads and ignores. The digest is bound to the connection's server seed and session key;
- the account is not a bot account (`FarsightRemote.BotAccountPrefixes`) and has no GM level.

The character must also be in the world, alive and out of combat.

## What a remote session may do

- Auction House (`ServerScript::OnRemoteAuctioneer`): every AH request uses the auction house of the
  auctioneer spawn configured for the character's faction (`FarsightRemote.AuctioneerAlliance` /
  `AuctioneerHorde`). Auctions created remotely are stored with that spawn, so they load normally.
- Mail (`ServerScript::OnRemoteMailbox`): list mail, and mark read or take items/money from **auction
  house mail only**. Sending, returning and other mail stay mailbox-only.

Who may start a remote session, and on which realm, is decided by Farsight's backend (real players on
their own accounts on Stable; test player accounts on Development).

## Test commands (Development only)

`.fstest power [all|<name>] [amount]` and `.fstest combo [count]` set the power and combo points of the
character that types them, so Farsight's spell audit can test spells that need energy, rage, focus,
runic power, chi, holy power or combo points (`.cheat power` only skips taking the cost; `Spell::CheckPower`
still wants the resource). Power names: mana, rage, focus, energy, runicpower, soulshards, eclipse,
holypower, chi, shadoworbs, embers, demonicfury, arcanecharges; no amount means the maximum (raw values:
rage and runic power count tenths); `.fstest power show` only reports them. Combo points go on the selected creature.

`.fstest dummy <enemy|friend> [count 1-5] [health % 1-100]` summons temporary training dummies (entry 46647, gone
after 3 minutes) in a ring 3 yards around the selected creature (or in front of the character), with 1,000,000
max health at that percent (the dummy's own script may put it back to full when it resets); `friend` puts them
on the character's faction and under PvP rules, as a player's pet (a player can only heal creatures under PvP
rules or flagged as party members or player aids), so heals can target them. It prints their guids. `.fstest health <percent>` sets the selected creature's health (a maximum under 1,000 becomes
1,000,000 first; the training dummies have 2), for "target below 20% health" spells. Farsight's spell audit
uses both.

They work only with `FarsightRemote.TestCommands.Enable = 1` (Development; leave it off on Stable), only for
characters on the accounts in `FarsightRemote.TestCommands.Accounts`, and only on the character itself.

## Core changes

- `ScriptMgr`: `ServerScript::OnRemoteAuctioneer` and `OnRemoteMailbox`.
- `AuctionHouseHandler.cpp`: the auctioneer check goes through `WorldSession::GetAuctioneerFaction`,
  which asks the hook only when no auctioneer is in reach.
- `MailHandler.cpp`: list / mark read / take item / take money ask the hook only when no mailbox is in
  reach (auction mail only, except the list).

## Setup

Copy `conf/farsight_remote.conf.dist` to `farsight_remote.conf` next to `worldserver.conf`, set
`FarsightRemote.Enable = 1` and a secret (`openssl rand -hex 32`), make the file readable only by the
server's user, and give Farsight the same secret.
