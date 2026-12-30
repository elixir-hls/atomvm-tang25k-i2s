# Changelog

## 0.2.0 (unreleased)

Needs elixir_hls 0.4.

- **Renamed:** the package `atomvm_tang25k_i2s` is `ehls_i2s`. The module `EHLS.I2S` keeps its name.
- The example is a `def` with a `@spec` (elixir-hls has no `defhls` any more).
- The functions of `transform` give a list, `{[y], next}`, as `Stream.transform/3`'s (elixir-hls 0.4).

## 0.1.0 (2026-11-20)

As `atomvm_tang25k_i2s`: `i2s_out()`, a pipeline's sink for I2S amplifiers.
