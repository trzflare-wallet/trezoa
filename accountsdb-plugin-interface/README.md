<p align="center">
  <a href="https://trezoa.com">
    <img alt="Trezoa" src="https://i.imgur.com/nGubBV8.jpeg" width="250" />
  </a>
</p>

# Trezoa AccountsDb Plugin Interface

This crate enables an AccountsDb plugin to be plugged into the Trezoa Validator runtime to take actions
at the time of each account update; for example, saving the account state to an external database. The plugin must implement the `AccountsDbPlugin` trait. Please see the detail of the `accountsdb_plugin_interface.rs` for the interface definition.

The plugin should produce a `cdylib` dynamic library, which must expose a `C` function `_create_plugin()` that
instantiates the implementation of the interface.

The `trezoa-accountsdb-plugin-postgres` crate provides an example of how to create a plugin which saves the accounts data into an
external PostgreSQL databases.

More information about Trezoa is available in the [Trezoa documentation](https://docs.trezoa.com/).

Still have questions?  Ask us on [Discord](https://discordapp.com/invite/pquxPsq)
