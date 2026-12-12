# Standalone tools

| Tool | Source | Install |
| --- | --- | --- |
| Pixi | Prefix.dev | `curl -fsSL https://pixi.sh/install.sh \| sh` |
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

Neovim and the portable CLI tools are declared in
`home/.pixi/manifests/pixi-global.toml` and installed by `pixi global sync` on
Linux and Windows alike. Neovim tracks 0.12 patch releases; Node.js tracks the
newest LTS major; Tree-sitter CLI tracks 0.27, whose parser ABI Neovim 0.12
supports.

RTK v1 renamed `proxy` to `bypass`, removed `--ultra-compact`, and relicensed
the default binary; the `rtk-oss` edition remains Apache-licensed.

## Oh My Pi scout-exec agent

`home/.omp/agent/agents/scout-exec.md` is bundled Scout (same structured output
and `@smol` model) plus `bash` and `eval` for read-only analysis. Both bootstraps
link only this file into `~/.omp/agent/agents/`; Windows uses a hard link, so the
repository must share a volume with `$HOME`. Select it with
`agent: "scout-exec"` in a fresh OMP session. Its no-write rule is
instruction-only: Bash and eval are not sandboxed.
