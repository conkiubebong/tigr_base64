# tigr_base64 documentation

- [Encoding](encoding.md): the two alphabets, with and without padding.
- [Decoding](decoding.md): strict decoders for untrusted input, and the lenient ones.

Bytes are a `list[int]` with values 0 to 255. Everything is imported from `base64`.

## Platforms

The tests are run on Windows x64 and Linux x64. Other targets, including Android, have not been verified.

## Running the tests

From the repository root. `smoke_test.tg` uses `hexcodec` from a checkout of `tigr_bytesutil` next to this one. `checked_decode.tg` compares against a corpus written by Go.

```
daomai run --path . --path ../tigr_bytesutil tests/smoke_test.tg
go run tests/go_reference.go reference.txt
daomai run --path . tests/checked_decode.tg reference.txt
```

## Where the code is

The [module map](../MODULE_MAP.md) lists the source file and its public names.
