'' darwin/pthread.bi -- macOS's pthread.h. crt/pthread.bi is glibc's, whose types, constants and
'' initialisers are all different here; it includes this file instead on macOS.
''
'' The constants were measured with Apple's clang, arm64, macOS SDK 26 (2026-12-25). Only what
'' macOS has is declared: no spin locks, barriers, robust mutexes, timed locks or affinity.

#pragma once

#include once "crt/sched.bi"
#include once "crt/time.bi"
#include once "crt/darwin/pthreadtypes.bi"

extern "C"

const _PTHREAD_H = 1

const PTHREAD_CREATE_JOINABLE = 1
const PTHREAD_CREATE_DETACHED = 2
const PTHREAD_INHERIT_SCHED = 1
const PTHREAD_EXPLICIT_SCHED = 2
const PTHREAD_CANCEL_ENABLE = 1
const PTHREAD_CANCEL_DISABLE = 0
const PTHREAD_CANCEL_DEFERRED = 2
const PTHREAD_CANCEL_ASYNCHRONOUS = 0
const PTHREAD_CANCELED = cptr(any ptr, 1)
const PTHREAD_SCOPE_SYSTEM = 1
const PTHREAD_SCOPE_PROCESS = 2
const PTHREAD_PROCESS_SHARED = 1
const PTHREAD_PROCESS_PRIVATE = 2
const PTHREAD_PRIO_NONE = 0
const PTHREAD_PRIO_INHERIT = 1
const PTHREAD_PRIO_PROTECT = 2
const PTHREAD_MUTEX_NORMAL = 0
const PTHREAD_MUTEX_ERRORCHECK = 1
const PTHREAD_MUTEX_RECURSIVE = 2
const PTHREAD_MUTEX_DEFAULT = PTHREAD_MUTEX_NORMAL

#define PTHREAD_MUTEX_INITIALIZER (&h32AAABA7)
#define PTHREAD_ERRORCHECK_MUTEX_INITIALIZER (&h32AAABA1)
#define PTHREAD_RECURSIVE_MUTEX_INITIALIZER (&h32AAABA2)
#define PTHREAD_COND_INITIALIZER (&h3CB0B1BB)
#define PTHREAD_RWLOCK_INITIALIZER (&h2DA8B3B4)
#define PTHREAD_ONCE_INIT (&h30B1BCBA)

declare function pthread_create(byval __newthread as pthread_t ptr, byval __attr as const pthread_attr_t ptr, byval __start_routine as function(byval as any ptr) as any ptr, byval __arg as any ptr) as long
declare sub pthread_exit(byval __retval as any ptr)
declare function pthread_join(byval __th as pthread_t, byval __thread_return as any ptr ptr) as long
declare function pthread_detach(byval __th as pthread_t) as long
declare function pthread_self() as pthread_t
declare function pthread_equal(byval __thread1 as pthread_t, byval __thread2 as pthread_t) as long
declare function pthread_attr_init(byval __attr as pthread_attr_t ptr) as long
declare function pthread_attr_destroy(byval __attr as pthread_attr_t ptr) as long
declare function pthread_attr_getdetachstate(byval __attr as const pthread_attr_t ptr, byval __detachstate as long ptr) as long
declare function pthread_attr_setdetachstate(byval __attr as pthread_attr_t ptr, byval __detachstate as long) as long
declare function pthread_attr_getguardsize(byval __attr as const pthread_attr_t ptr, byval __guardsize as uinteger ptr) as long
declare function pthread_attr_setguardsize(byval __attr as pthread_attr_t ptr, byval __guardsize as uinteger) as long
declare function pthread_attr_getschedparam(byval __attr as const pthread_attr_t ptr, byval __param as sched_param ptr) as long
declare function pthread_attr_setschedparam(byval __attr as pthread_attr_t ptr, byval __param as const sched_param ptr) as long
declare function pthread_attr_getschedpolicy(byval __attr as const pthread_attr_t ptr, byval __policy as long ptr) as long
declare function pthread_attr_setschedpolicy(byval __attr as pthread_attr_t ptr, byval __policy as long) as long
declare function pthread_attr_getinheritsched(byval __attr as const pthread_attr_t ptr, byval __inherit as long ptr) as long
declare function pthread_attr_setinheritsched(byval __attr as pthread_attr_t ptr, byval __inherit as long) as long
declare function pthread_attr_getscope(byval __attr as const pthread_attr_t ptr, byval __scope as long ptr) as long
declare function pthread_attr_setscope(byval __attr as pthread_attr_t ptr, byval __scope as long) as long
declare function pthread_attr_getstackaddr(byval __attr as const pthread_attr_t ptr, byval __stackaddr as any ptr ptr) as long
declare function pthread_attr_setstackaddr(byval __attr as pthread_attr_t ptr, byval __stackaddr as any ptr) as long
declare function pthread_attr_getstacksize(byval __attr as const pthread_attr_t ptr, byval __stacksize as uinteger ptr) as long
declare function pthread_attr_setstacksize(byval __attr as pthread_attr_t ptr, byval __stacksize as uinteger) as long
declare function pthread_attr_getstack(byval __attr as const pthread_attr_t ptr, byval __stackaddr as any ptr ptr, byval __stacksize as uinteger ptr) as long
declare function pthread_attr_setstack(byval __attr as pthread_attr_t ptr, byval __stackaddr as any ptr, byval __stacksize as uinteger) as long
declare function pthread_setschedparam(byval __target_thread as pthread_t, byval __policy as long, byval __param as const sched_param ptr) as long
declare function pthread_getschedparam(byval __target_thread as pthread_t, byval __policy as long ptr, byval __param as sched_param ptr) as long
declare function pthread_getname_np(byval __target_thread as pthread_t, byval __buf as zstring ptr, byval __buflen as uinteger) as long
declare function pthread_getconcurrency() as long
declare function pthread_setconcurrency(byval __level as long) as long
declare function pthread_once(byval __once_control as pthread_once_t ptr, byval __init_routine as sub()) as long
declare function pthread_setcancelstate(byval __state as long, byval __oldstate as long ptr) as long
declare function pthread_setcanceltype(byval __type as long, byval __oldtype as long ptr) as long
declare function pthread_cancel(byval __th as pthread_t) as long
declare sub pthread_testcancel()
declare function pthread_mutex_init(byval __mutex as pthread_mutex_t ptr, byval __mutexattr as const pthread_mutexattr_t ptr) as long
declare function pthread_mutex_destroy(byval __mutex as pthread_mutex_t ptr) as long
declare function pthread_mutex_trylock(byval __mutex as pthread_mutex_t ptr) as long
declare function pthread_mutex_lock(byval __mutex as pthread_mutex_t ptr) as long
declare function pthread_mutex_unlock(byval __mutex as pthread_mutex_t ptr) as long
declare function pthread_mutex_getprioceiling(byval __mutex as const pthread_mutex_t ptr, byval __prioceiling as long ptr) as long
declare function pthread_mutex_setprioceiling(byval __mutex as pthread_mutex_t ptr, byval __prioceiling as long, byval __old_ceiling as long ptr) as long
declare function pthread_mutexattr_init(byval __attr as pthread_mutexattr_t ptr) as long
declare function pthread_mutexattr_destroy(byval __attr as pthread_mutexattr_t ptr) as long
declare function pthread_mutexattr_getpshared(byval __attr as const pthread_mutexattr_t ptr, byval __pshared as long ptr) as long
declare function pthread_mutexattr_setpshared(byval __attr as pthread_mutexattr_t ptr, byval __pshared as long) as long
declare function pthread_mutexattr_gettype(byval __attr as const pthread_mutexattr_t ptr, byval __kind as long ptr) as long
declare function pthread_mutexattr_settype(byval __attr as pthread_mutexattr_t ptr, byval __kind as long) as long
declare function pthread_mutexattr_getprotocol(byval __attr as const pthread_mutexattr_t ptr, byval __protocol as long ptr) as long
declare function pthread_mutexattr_setprotocol(byval __attr as pthread_mutexattr_t ptr, byval __protocol as long) as long
declare function pthread_mutexattr_getprioceiling(byval __attr as const pthread_mutexattr_t ptr, byval __prioceiling as long ptr) as long
declare function pthread_mutexattr_setprioceiling(byval __attr as pthread_mutexattr_t ptr, byval __prioceiling as long) as long
declare function pthread_rwlock_init(byval __rwlock as pthread_rwlock_t ptr, byval __attr as const pthread_rwlockattr_t ptr) as long
declare function pthread_rwlock_destroy(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlock_rdlock(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlock_tryrdlock(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlock_wrlock(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlock_trywrlock(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlock_unlock(byval __rwlock as pthread_rwlock_t ptr) as long
declare function pthread_rwlockattr_init(byval __attr as pthread_rwlockattr_t ptr) as long
declare function pthread_rwlockattr_destroy(byval __attr as pthread_rwlockattr_t ptr) as long
declare function pthread_rwlockattr_getpshared(byval __attr as const pthread_rwlockattr_t ptr, byval __pshared as long ptr) as long
declare function pthread_rwlockattr_setpshared(byval __attr as pthread_rwlockattr_t ptr, byval __pshared as long) as long
declare function pthread_cond_init(byval __cond as pthread_cond_t ptr, byval __cond_attr as const pthread_condattr_t ptr) as long
declare function pthread_cond_destroy(byval __cond as pthread_cond_t ptr) as long
declare function pthread_cond_signal(byval __cond as pthread_cond_t ptr) as long
declare function pthread_cond_broadcast(byval __cond as pthread_cond_t ptr) as long
declare function pthread_cond_wait(byval __cond as pthread_cond_t ptr, byval __mutex as pthread_mutex_t ptr) as long
declare function pthread_cond_timedwait(byval __cond as pthread_cond_t ptr, byval __mutex as pthread_mutex_t ptr, byval __abstime as const timespec ptr) as long
declare function pthread_condattr_init(byval __attr as pthread_condattr_t ptr) as long
declare function pthread_condattr_destroy(byval __attr as pthread_condattr_t ptr) as long
declare function pthread_condattr_getpshared(byval __attr as const pthread_condattr_t ptr, byval __pshared as long ptr) as long
declare function pthread_condattr_setpshared(byval __attr as pthread_condattr_t ptr, byval __pshared as long) as long
declare function pthread_key_create(byval __key as pthread_key_t ptr, byval __destr_function as sub(byval as any ptr)) as long
declare function pthread_key_delete(byval __key as pthread_key_t) as long
declare function pthread_getspecific(byval __key as pthread_key_t) as any ptr
declare function pthread_setspecific(byval __key as pthread_key_t, byval __pointer as const any ptr) as long
declare function pthread_atfork(byval __prepare as sub(), byval __parent as sub(), byval __child as sub()) as long
'' One argument: a thread names only itself.
declare function pthread_setname_np(byval __name as const zstring ptr) as long
declare sub pthread_yield_np()

end extern
