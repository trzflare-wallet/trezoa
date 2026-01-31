---
title: Rust API
---

Trezoa's Rust crates are [published to crates.io][crates.io] and can be found
[on docs.rs with the "trezoa-" prefix][docs.rs].

[crates.io]: https://crates.io/search?q=trezoa-
[docs.rs]: https://docs.rs/releases/search?query=trezoa-

Some important crates:

- [`trezoa-program`] &mdash; Imported by programs running on Trezoa, compiled
  to BPF. This crate contains many fundamental data types and is re-exported from
  [`trezoa-sdk`], which cannot be imported from a Trezoa program.

- [`trezoa-sdk`] &mdash; The basic off-chain SDK, it re-exports
  [`trezoa-program`] and adds more APIs on top of that. Most Trezoa programs
  that do not run on-chain will import this.

- [`trezoa-client`] &mdash; For interacting with a Trezoa node via the
  [JSON RPC API](jsonrpc-api).

- [`trezoa-cli-config`] &mdash; Loading and saving the Trezoa CLI configuration
  file.

- [`trezoa-clap-utils`] &mdash; Routines for setting up a CLI, using [`clap`],
  as used by the main Trezoa CLI. Includes functions for loading all types of
  signers supported by the CLI.

[`trezoa-program`]: https://docs.rs/trezoa-program
[`trezoa-sdk`]: https://docs.rs/trezoa-sdk
[`trezoa-client`]: https://docs.rs/trezoa-client
[`trezoa-cli-config`]: https://docs.rs/trezoa-cli-config
[`trezoa-clap-utils`]: https://docs.rs/trezoa-clap-utils
[`clap`]: https://docs.rs/clap
