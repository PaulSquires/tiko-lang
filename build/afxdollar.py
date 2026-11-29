"""afxdollar.py -- an older AfxNova's '$"' literals with braces become '"', in place.

    python build/afxdollar.py <inc-dir> ...

Prints "<file> <literals rewritten>" per file changed. Only AfxNova/*.inc under each
<inc-dir> is read; a '$"' literal is rewritten only when its text holds '{' or '}'.

WHY. RFC-0002-interpolation makes '$"' C#'s interpolating literal, in every file. AfxNova
releases up to the one bundled with tiko 0.1.8 write '$"' as fbc's escape-free literal,
some with braces in the text -- DWStrProcs.inc's PunctSymbols '$" .,!?:;()[]{}..."' and
regex patterns, AfxWmiProcs.inc's WMI queries -- and tiko now reads those braces as holes
(TKO1303 'a hole needs an expression'). Under '#lang "fb"' without 'option escape' a
plain '"' is escape-free too, so '"' is the same literal byte for byte (fbc output
measured identical); utils/AfxNova carries the same edit. CI's toolchain is the pinned
seed's, which predates it, so ci.yml runs this over it after laying it out.

Comments ('...) and '!"' literals are skipped whole; a '$"' literal with no brace is left
alone (a hole-free '$"' is still the plain literal). Bytes and line endings are kept.
"""

import os
import re
import sys

# One token at a time, left to right: an escaped literal, an escape-free literal (plain
# or '$'), or a comment to the end of the line. Anything else is passed over.
TOKEN = re.compile(rb'!"(?:[^"\\\r\n]|\\.|"")*"|\$?"(?:[^"\r\n]|"")*"|\'[^\r\n]*')


def rewrite(data):
    count = 0

    def fix(m):
        nonlocal count
        tok = m.group(0)
        if tok.startswith(b'$"') and (b"{" in tok or b"}" in tok):
            count += 1
            return tok[1:]
        return tok

    return TOKEN.sub(fix, data), count


def main(dirs):
    if not dirs:
        print(__doc__.strip().splitlines()[2].strip(), file=sys.stderr)
        return 2
    for inc in dirs:
        afx = os.path.join(inc, "AfxNova")
        if not os.path.isdir(afx):
            print(f"afxdollar: no AfxNova under {inc}", file=sys.stderr)
            return 1
        for name in sorted(os.listdir(afx)):
            path = os.path.join(afx, name)
            if not name.lower().endswith(".inc") or not os.path.isfile(path):
                continue
            with open(path, "rb") as f:
                data = f.read()
            new, n = rewrite(data)
            if n:
                with open(path, "wb") as f:
                    f.write(new)
                print(f"{path} {n}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
