# tigr_base64

RFC 4648 Base64 and Base64url encoding and decoding for Tigr, with strict and lenient decoders. Tested on Windows x64 and Linux x64.

## Install

```
daomai install tigr_base64
```

## Quick start

```tigr
from base64 import b64_encode, b64_decode_checked

def main() -> None:
    encoded: str = b64_encode([104, 101, 108, 108, 111])    # "hello"
    print(encoded)                                          # aGVsbG8=
    result = b64_decode_checked(encoded)
    print(result.error, result.data)                        # 0 [104, 101, 108, 108, 111]

main()
```

Data is a `list[int]` of bytes (0 to 255).

## Imports

| Import | Gives | Pages |
|---|---|---|
| `base64` | standard and URL-safe encoders, strict and lenient decoders | [Encoding](base64/docs/encoding.md), [Decoding](base64/docs/decoding.md) |

Full index: [base64/docs/README.md](base64/docs/README.md). Licence: MIT or Apache-2.0.
