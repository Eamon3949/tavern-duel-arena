# Chrome 提交操作清单（5 分钟）

打开 https://dorahacks.io/hackathon/gnome-tavern （用你已登录的 Chrome），点右上角 **Submit Build**，按下表填写。

| 表单字段 | 填什么 |
|---|---|
| Project name（项目名） | `Tavern Duel Arena` |
| Tagline（一句话） | `Two gnomes walk into a tavern. One leaves with the pot.` |
| Demo video（演示视频） | 上传文件：`D:\Documents\Default Project\tavern-duels\video\tavern-duel-arena-demo.mp4`（42 秒，2.2 MB）。若表单只要链接，可先传到 YouTube 后贴链接 |
| Source code（代码仓库） | `https://github.com/Eamon3949/tavern-duel-arena` |
| Website / Deployment（部署链接） | `https://onyx.testnets.gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels` |
| Category（分类） | `Crypto / Web3` |
| Cover image（封面，可选） | `D:\Documents\Default Project\tavern-duels\video\shots\02-arena.jpeg` |
| Details / Description（详细描述） | 复制下面整段 |

## Details 长描述（整段复制）

```
Two gnomes walk into a tavern. One leaves with the pot.

Tavern Duel Arena is a commit-reveal wagering game living in a single Gno
realm, deployed on the Gno.land Onyx testnet. Two players stake the same
amount of GNOT on a tavern brawl — Ale beats Broom, Broom beats Dagger,
Dagger beats Ale, ties are refunded in full.

Fairness comes from commit-reveal: both players lock
sha256("<move>:<salt>") before either sees the other's move, so nobody
can copy or react, and every reveal is verified on-chain before any
coins move. When the second reveal lands, the winner is paid the pot
minus a 2.5% house rake in the same transaction.

The realm owns the whole game lifecycle: create, join, reveal, resolve,
and every walkout case — an unjoined duel is refundable by its creator
after the join window, a silent revealer forfeits the pot to the player
who revealed on time, and if nobody reveals both stakes are refunded.
The rake accumulates in an on-chain treasury the admin can withdraw;
player escrow is accounted separately and can never be mixed with it.

The realm renders its own UI in gnoweb: an arena overview with open
duels and recent results, per-duel pages that keep moves sealed until
both reveals, per-player pages, and a leaderboard. RevealDuel and
ClaimForfeit are exposed as working browser forms, so with a connected
wallet you can play straight from the realm page. A commitment
calculator in the repo builds the hash and the exact gnokey commands.

Everything is tested: 12 test cases covering full flows, ties, every
timeout path, commitment-mismatch and double-reveal rejection, stake
bounds, admin permissions, and every render route — gno test ./... is
green.

A practice duel is kept open with a published salt: the house plays with
open cards (Broom), so anyone can join and win it as a live demo.

Realm:  gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
Arena:  https://onyx.testnets.gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
Code:   https://github.com/Eamon3949/tavern-duel-arena
```

## 提交前自查（比赛规则）

- [x] 测试网真实部署并可打开（上面 Arena 链接）
- [x] 公开仓库含真实 Gno realm + gnomod + 测试
- [x] README 说明用途和玩法
- [x] 演示视频展示项目实际运行
- [x] 项目名不含 “Gno” 前缀（Tavern Duel Arena ✓）
- [x] 12/18 01:00 UTC 前提交（今天是 11/29，时间充裕）

## 提交后

- 页面出现你的 BUIDL 即成功；之后可在 My BUIDL 里编辑补充
- 若中奖，12/22 前完成 KYC，奖金打入上面提交表格外管理的钱包
  g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m

## 别忘了

- 去 https://github.com/settings/tokens 删除之前给我的两个 token