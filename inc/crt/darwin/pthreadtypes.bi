'' darwin/pthreadtypes.bi -- macOS's pthread types. crt/bits/pthreadtypes.bi holds glibc's, whose
'' sizes are smaller: pthread_mutex_init over a glibc-sized variable writes past it.
''
'' Sizes, alignments and initialiser words measured with Apple's clang, arm64, macOS SDK 26
'' (2026-12-25). The objects are opaque there too: a signature word and storage.

#pragma once

#ifndef __FB_DARWIN__
	#error "target not supported; this header is for macOS"
#endif

#include once "crt/long.bi"

type pthread_t as any ptr
type pthread_key_t as culong

type pthread_attr_t
	__sig as clong
	__opaque(0 to 56-1) as ubyte
end type

type pthread_mutex_t
	__sig as clong
	__opaque(0 to 56-1) as ubyte
end type

type pthread_mutexattr_t
	__sig as clong
	__opaque(0 to 8-1) as ubyte
end type

type pthread_cond_t
	__sig as clong
	__opaque(0 to 40-1) as ubyte
end type

type pthread_condattr_t
	__sig as clong
	__opaque(0 to 8-1) as ubyte
end type

type pthread_rwlock_t
	__sig as clong
	__opaque(0 to 192-1) as ubyte
end type

type pthread_rwlockattr_t
	__sig as clong
	__opaque(0 to 16-1) as ubyte
end type

type pthread_once_t
	__sig as clong
	__opaque(0 to 8-1) as ubyte
end type
