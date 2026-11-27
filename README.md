# nilo-agent

The local assistant behind the island's Agent: a single-file Python program (`agent.py`) that talks JSON
lines on stdin/stdout and drives an Ollama model with tools. Forked from
[poligle/Nihil-Shell](https://github.com/poligle/Nihil-Shell) (`home/nilo`, MIT, see LICENSE), at c08e12c.

- Three access levels: chat (web search through SearXNG, pages, a look at this computer, opening apps),
  terminal (files, git and commands in one repository, every change on a confirm card) and system
  (windows, screenshots, clicks, typing, keys, media, quick controls).
- `nilo.md` is the context the model gets on every question; `--config` is the JSON the Nix module writes
  (tool paths, Ollama address, models); `--state` is where its settings are kept.
- `hello` lists `features`, so a shell never shows a control this agent can't answer.
- `python3 -I test_agent.py` runs the tests.
