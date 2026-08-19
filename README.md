# mybrain-cli

Prebuilt binaries of the `mybrain` command-line client — a REST client for
[mybrain](https://github.com/jryannel/mybrain), a CLI-first second-brain and
task system. That project's source stays private; this repo exists only to
host downloadable releases of the CLI, published automatically whenever a
version is tagged there.

## Install

macOS or Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/jryannel/mybrain-cli/main/install.sh | sh
```

Installs to `~/.local/bin` by default — set `MYBRAIN_INSTALL_DIR` to
change that, or `MYBRAIN_VERSION` (e.g. `v0.2.0`) to install a specific
release instead of the latest.

Windows, or installing by hand: grab the archive for your platform from
[Releases](https://github.com/jryannel/mybrain-cli/releases/latest) —
`mybrain_<os>_<arch>.tar.gz` (macOS/Linux) or `mybrain_windows_amd64.zip` —
and put the extracted binary on your `PATH`. Each release also carries a
`checksums.txt`.

## Usage

```sh
export MYBRAIN_BASE_URL=https://your-mybrain-server
mybrain login --email you@example.com --password '...'
mybrain use <workspace-id>       # mybrain whoami lists the ones you belong to
mybrain --help
```

Every response prints as short text by default; pass `--json` for the
exact API response, or `--jq '<expr>'` to filter it with a real jq
expression. `mybrain <resource> --help` is the full reference for that
resource's flags.

## Building from source

You'll need access to the private `mybrain` repo:

```sh
git clone https://github.com/jryannel/mybrain
cd mybrain && go build -o mybrain ./cmd/mybrain
```
