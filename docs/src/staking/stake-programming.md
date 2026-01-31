---
title: Stake Programming
---

To maximize stake distribution, decentralization, and censorship resistance on
the Trezoa network, staking can be performed programmatically. The team
and community have developed several on-chain and off-chain programs to make
stakes easier to manage.

#### Stake-o-matic aka Auto-delegation Bots

This off-chain program manages a large population of validators staked by a
central authority. The TRZ Ledger Foundation uses an auto-delegation bot to regularly delegate its
stake to "non-delinquent" validators that meet specified performance requirements. More information can be found on the
[official announcement](https://forums.trezoa.com/t/stake-o-matic-delegation-matching-program/790).

#### Stake Pools

This on-chain program pools together TRZ to be staked by a manager, allowing TRZ
holders to stake and earn rewards without managing stakes.
Users deposit TRZ in exchange for TPL tokens (staking derivatives) that represent their ownership in the stake pool. The pool
manager stakes deposited TRZ according to their strategy, perhaps using a variant
of an auto-delegation bot as described above. As stakes earn rewards, the pool and pool tokens
grow proportionally in value. Finally, pool token holders can send TPL tokens
back to the stake pool to redeem TRZ, thereby participating in decentralization with much
less work required. More information can be found at the
[TPL stake pool documentation](https://tpl.trezoa.com/stake-pool).
