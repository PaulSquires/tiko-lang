'' What inc/crt says of each target's C library: sizes and values measured from its headers.
#include once "crt/stdio.bi"
#include once "crt/wchar.bi"
#include once "crt/setjmp.bi"
#ifndef __FB_WIN32__
#include once "crt/pthread.bi"
#include once "crt/fcntl.bi"
#endif

#macro want( what, n )
    #if (what) <> (n)
        #error want n: what
    #endif
#endmacro

#ifdef __FB_DARWIN__
    want( sizeof( pthread_t ), 8 )
    want( sizeof( pthread_attr_t ), 64 )
    want( sizeof( pthread_mutex_t ), 64 )
    want( sizeof( pthread_mutexattr_t ), 16 )
    want( sizeof( pthread_cond_t ), 48 )
    want( sizeof( pthread_condattr_t ), 16 )
    want( sizeof( pthread_rwlock_t ), 200 )
    want( sizeof( pthread_rwlockattr_t ), 24 )
    want( sizeof( pthread_once_t ), 16 )
    want( sizeof( mbstate_t ), 128 )
    dim shared as pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER
    dim shared as pthread_cond_t c = PTHREAD_COND_INITIALIZER
    dim shared as pthread_rwlock_t r = PTHREAD_RWLOCK_INITIALIZER
#elseif defined( __FB_WIN32__ )
    want( sizeof( mbstate_t ), 8 )
#elseif defined( __FB_ARM__ )
    want( sizeof( pthread_mutex_t ), 48 )
    want( sizeof( pthread_attr_t ), 64 )
    want( sizeof( mbstate_t ), 8 )
    want( O_DIRECTORY, 16384 )
    want( O_NOFOLLOW, 32768 )
    want( O_DIRECT, 65536 )
#else
    want( sizeof( pthread_mutex_t ), 40 )
    want( sizeof( pthread_attr_t ), 56 )
    want( sizeof( mbstate_t ), 8 )
    want( O_DIRECTORY, 65536 )
    want( O_NOFOLLOW, 131072 )
    want( O_DIRECT, 16384 )
#endif

'' The size of the buffer is an argument everywhere but in the Windows library's own function.
dim as wstring * 32 buf, form = "%d"
#ifdef __FB_WIN32__
swprintf( @buf, @form, 42 )
#else
swprintf( @buf, 32, @form, 42 )
#endif

sub Fill cdecl( byval dst as wstring ptr, byval f as wstring ptr, ... )
    dim as cva_list ap
    cva_start( ap, f )
#ifdef __FB_WIN32__
    vswprintf( dst, f, ap )
#else
    vswprintf( dst, 32, f, ap )
#endif
    cva_end( ap )
end sub
