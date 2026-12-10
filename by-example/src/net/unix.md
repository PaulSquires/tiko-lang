# Unix Sockets

A Unix domain socket is a connection between two programs on the same machine,
named by a path on the file system instead of an address and a port. It is how
a program behind a web server such as nginx usually listens: nginx connects to
the socket file, and no port is opened to the network. `UnixListener` and
`UnixStream` work like `TcpListener` and `TcpStream`, with a path where those
take an address.

```tiko
{{#include ../../examples/net/unix.tiko}}
```

**Output**

```text
{{#include ../../examples/net/unix.out}}
```

`Bind` creates the socket file and starts listening; `Close` removes the file.
A server that stopped without closing leaves the file behind, and binding the
same path again fails with `NET_ADDRESS_IN_USE`. Passing `true` for
`replaceStale` removes such a file first, but only when it is a socket that
nothing answers on: a regular file at that path, or a server still running
there, is left alone and the `Bind` fails as before.

Once connected, a `UnixStream` is an `fs.Stream` like a `TcpStream`, so the same
`WriteUtf8`, `ReadExact` and `ReadToEnd` work, a read can time out with
`SetReadTimeout`, and a `TlsStream` can run over it. `LocalPath( )` and
`PeerPath( )` give the path at each end; a client's end has none, so an accepted
connection's `PeerPath( )` is empty.

A path must fit the system's limit, about a hundred bytes (107 on Linux and
Windows, 103 on macOS); a longer one is `NET_PATH_TOO_LONG`. A path with nothing
there is `NET_NOT_FOUND`. Unix sockets work on Linux, macOS, and Windows 10
version 1803 or later.

The file gets the permissions any new file of the program gets. A server that
another program connects to, nginx for one, may have to change them after
`Bind` so that program can write to the socket.

### Activities

1. Bind a second `UnixListener` to the same path while the first is open, and
   print the failure's `Message( )`.
2. Leave out `server.Close( )`, run the program twice without `replaceStale`,
   and see what the second `Bind` says.
