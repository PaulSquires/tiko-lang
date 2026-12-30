[Home](Home) › [Preprocessor](Category-Preprocessor) › **#lang**

# #lang

Preprocessor statement to set the compiler dialect.

## Syntax

```freebasic
#lang "lang"
```

## Description

tiko has one dialect, `"fb"`, and `#lang "fb"` is accepted so that FreeBASIC sources that say it compile. Any other dialect is error `TKO0317`.

 `#lang` may not be used in any compound statement, scope, or subroutine. However, it may be nested in module level preprocessor statements or used in an include file.

## Remarks

### Differences from QB

- New to FreeBASIC

### See also

- [`__FB_LANG__`](Fb-Lang)

## Examples

`#lang "fb"`

---

**Category:** [Preprocessor](Category-Preprocessor)  
**Kind:** keyword

---

*Reproduced from the [FreeBASIC Wiki Manual](https://www.freebasic.net/wiki/) under the [GNU Free Documentation License 1.3](https://www.gnu.org/licenses/fdl-1.3.html) — with no Invariant Sections, no Front-Cover Texts and no Back-Cover Texts. Copyright © the FreeBASIC project and wiki contributors. See [License](License).*
