#!/bin/bash
# fieldstrace.sh [--linux] [--record <phase>] -- RFC 0020's probes: derive fields and visitfields.
#
# The same harness as build/derivetrace.sh (read its header: baselines per phase, TWIN-OF,
# TIKO-ONLY, the Linux lane), over tests/semantic/fields instead of tests/semantic/derive.
#
#   bash build/fieldstrace.sh                 windows-x86_64: diff against the latest .pN-trace
#   bash build/fieldstrace.sh --linux         linux-x86_64, cross-compiled, linked and run in WSL
#   bash build/fieldstrace.sh --record pN     write .pN-trace (and, for p0, .fbc-trace)
TRACE_DIR=tests/semantic/fields TRACE_OUT=build/.fieldstrace \
    exec bash "$(dirname "$0")/derivetrace.sh" "$@"
