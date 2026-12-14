# Encoding

| Function | Alphabet | `=` padding | RFC 4648 |
|---|---|---|---|
| `b64_encode(data)` | standard (`+`, `/`) | yes | section 4 |
| `b64_encode_raw(data)` | standard (`+`, `/`) | no | |
| `b64url_encode(data)` | URL-safe (`-`, `_`) | no | section 5 |
| `b64url_encode_padded(data)` | URL-safe (`-`, `_`) | yes | section 5 |

Each takes a `list[int]` and returns a `str`. An empty list gives an empty string.

```tigr
from base64 import b64_encode, b64_encode_raw, b64url_encode, b64url_encode_padded

def main() -> None:
    data: list[int] = [251, 255]
    print(b64_encode(data))             # +/8=
    print(b64_encode_raw(data))         # +/8
    print(b64url_encode(data))          # -_8
    print(b64url_encode_padded(data))   # -_8=

main()
```

The encoders do not check the input values. Pass only integers from 0 to 255.

See [Decoding](decoding.md) for the reverse direction.
