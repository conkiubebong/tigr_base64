# Decoding

## Strict decoders

Use these for input you did not produce yourself.

| Function | Alphabet | `=` padding |
|---|---|---|
| `b64_decode_checked(s)` | standard | required |
| `b64_decode_raw_checked(s)` | standard | not allowed |
| `b64url_decode_checked(s)` | URL-safe | not allowed |
| `b64url_decode_checked(s, True)` | URL-safe | required |

The second parameter of `b64url_decode_checked` is `padded`, `False` by default.

Each returns a `Base64DecodeResult` with two fields:

| Field | Type | Meaning |
|---|---|---|
| `error` | `int` | 0 on success, 1 on failure |
| `data` | `list[int]` | the decoded bytes; empty on failure |

Input is rejected when:

- it holds a character outside the chosen alphabet, including whitespace and newlines;
- its length is impossible, or the padding is missing, extra or not wanted by that function;
- the unused bits of the last character are not zero (`Zh==` instead of `Zg==`).

```tigr
from base64 import b64_decode_checked, b64url_decode_checked

def main() -> None:
    good = b64_decode_checked("Zg==")
    print(good.error, good.data)        # 0 [102]
    bad = b64_decode_checked("Zh==")
    print(bad.error, len(bad.data))     # 1 0
    token = b64url_decode_checked("-_8")
    print(token.error, token.data)      # 0 [251, 255]

main()
```

## Lenient decoders

`b64_decode(s)` (standard) and `b64url_decode(s)` (URL-safe) return a `list[int]` directly and report no errors:

- trailing `=` characters are removed;
- any other character outside the alphabet, including whitespace, is **not skipped**: it counts as the value 0, so the output is silently wrong;
- a single character left over after the last group of four is dropped;
- non-zero unused bits are accepted.

```tigr
from base64 import b64_decode

def main() -> None:
    print(b64_decode("Zg=="))   # [102]
    print(b64_decode("!g=="))   # [2]

main()
```

Remove line breaks from wrapped text before decoding it, with either kind of decoder.
