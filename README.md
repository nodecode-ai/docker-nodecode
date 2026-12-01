# nodecode

[Nodecode](https://nodecode.ai) is a coding agent that lives in a running Common Lisp image and improves itself as it works. This is the official container image of the [Nodecode release](https://github.com/nodecode-ai/nodecode/releases), built by Foresight Labs.

## Run it

```sh
docker run -it --rm -v "$PWD":/work -v nodecode-home:/home/nodecode foresightlabs/nodecode
```

- Your project is mounted at `/work`.
- The `nodecode-home` volume keeps sessions, memory, cells and your sign-in between runs.
- The first run opens setup: sign in to nodecode.ai, or pick a provider and add its key.

## Sign in from a headless box

```sh
docker run -it --rm -v nodecode-home:/home/nodecode foresightlabs/nodecode login
```

It prints a link and a code. Open the link on any device and allow the machine.

## Notes

- Registries: `docker.io/foresightlabs/nodecode` (public, no login). The same build is also at `ghcr.io/nodecode-ai/nodecode`; that package is private for now, so run `docker login ghcr.io` first if you pull from there.
- Tags: `0.1.19` and `latest`, x86_64 Linux, amd64.
- The container runs as uid 1000. If your user has another uid and cannot write `/work`, run with `--user "$(id -u):$(id -g)"` and a home volume of your own.
- On Fedora or RHEL with SELinux, add `:z` to the project mount: `-v "$PWD":/work:z`.
- `docker run --rm foresightlabs/nodecode --help` lists every command.

## Links

- Website: [nodecode.ai](https://nodecode.ai)
- Docs: [nodecode.ai/docs](https://nodecode.ai/docs)
- Source: [github.com/nodecode-ai/nodecode](https://github.com/nodecode-ai/nodecode)
- This image: [hub.docker.com/r/foresightlabs/nodecode](https://hub.docker.com/r/foresightlabs/nodecode) and [github.com/nodecode-ai/docker-nodecode](https://github.com/nodecode-ai/docker-nodecode)

MIT licensed. Made by [Foresight Labs](https://foresight-labs.eu).
