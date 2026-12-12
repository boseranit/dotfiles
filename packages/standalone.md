# Standalone tools

| Tool | Source | Install |
| --- | --- | --- |
| Pixi | Prefix.dev | `curl -fsSL https://pixi.sh/install.sh \| sh` |
| Pixi (Windows) | [Prefix.dev](https://pixi.prefix.dev/latest/installation/) | `irm https://pixi.sh/install.ps1 \| iex` |
| Codex | OpenAI | `curl -fsSL https://chatgpt.com/codex/install.sh \| sh` |
| Codex (Windows) | OpenAI | `irm https://chatgpt.com/codex/install.ps1 \| iex` |
| Oh My Pi | [omp.sh](https://omp.sh) | `curl -fsSL https://omp.sh/install \| sh` |
| Oh My Pi (Windows) | [omp.sh](https://omp.sh) | `irm https://omp.sh/install.ps1 \| iex` |
| RTK | [Upstream installer](https://github.com/rtk-ai/rtk) | `curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh \| sh` |
| QMK (WSL) | QMK | `curl -fsSL https://install.qmk.fm \| sh` |
| psmux (Windows) | WinGet | `winget install --id marlocarlo.psmux --exact` |
| Tmux Plugin Manager | GitHub | `git clone https://github.com/tmux-plugins/tpm ~/.local/share/tmux/plugins/tpm` |

After installing TPM, reload tmux and press `prefix + I`. Move plugins from an
older `~/.config/tmux/plugins/` to `~/.local/share/tmux/plugins/` unless the
destination already exists.

The [Pixi manifest](../home/.pixi/manifests/pixi-global.toml) owns Neovim and
the portable CLI tools on both platforms. Keep Neovim on 0.12 from the
[0.12.7 security fixes](https://github.com/neovim/neovim/commit/96097f57c767ade032da024a1be55686e8c4badd)
onwards, [Node](https://github.com/nodejs/Release#release-schedule) on 26,
Tree-sitter CLI on 0.27 and [Ruff](https://docs.astral.sh/ruff/versioning/)
on 0.17. Review series changes separately from routine updates.

RTK v1 renamed `proxy` to `bypass`, removed `--ultra-compact`, and relicensed
the default binary; the `rtk-oss` edition remains Apache-licensed.

## Oh My Pi scout-exec agent

`home/.omp/agent/agents/scout-exec.md` is bundled Scout (same structured output
and `@smol` model) plus `bash` and `eval` for read-only analysis. Both bootstraps
link only this file into `~/.omp/agent/agents/`; Windows uses a hard link, so the
repository must share a volume with `$HOME`. Select it with
`agent: "scout-exec"` in a fresh OMP session. Its no-write rule is
instruction-only: Bash and eval are not sandboxed.
