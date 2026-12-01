# Neovim playground

Small projects for testing the Neovim LSP setup. Delete this folder before merging `nvim-cleanup`.

Open Neovim from inside a language folder, for example:

```sh
cd playground/go && nvim main.go
```

## Setup

`.venv` and `node_modules` aren't committed. Recreate them with:

```sh
cd playground/python && python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
cd playground/javascript && npm install
```

## Files

| Language | Clean code | Deliberate problems | Run | Test |
|---|---|---|---|---|
| Go | `go/main.go` | `go/issues/issues.go` | `go run .` | `go test .` |
| Python | `python/main.py` | `python/issues.py` | `.venv/bin/python main.py` | `.venv/bin/python -m unittest` |
| Rust | `rust/src/main.rs` | `rust/src/issues.rs` | `cargo run` | `cargo test` |
| JavaScript | `javascript/main.js` | `javascript/issues.js` | `node main.js` | `npm test` |

`python/uses_venv.py` imports `rich`, which is only installed in `.venv`.

## What to try

In a clean file, put the cursor on `greet` where it's called:

| Keys | Expected |
|---|---|
| `,md` | Jumps to the definition |
| `,mD` | Opens the definition in a vertical split |
| `,mn` | Lists references |
| `,mr` | Renames it |
| `K` or `,mi` | Shows documentation |
| `,gf` | Formats the file |

Then check the rest:

- **Completion:** type `gre` on a new line. The menu should open, `<Tab>` should move down and `<S-Tab>` or `<C-k>` up.
- **Snippets:** type `func` on an empty line and press `<C-j>`. It should expand into a function.
- **Diagnostics:** open each issues file. Each one has comments saying what should be reported.
- **Python virtualenv:** in `uses_venv.py`, `,md` on `Console` should open a file under `.venv`.
- **Go:** `:GoTest` should pass. Messy formatting should be fixed when you save.
- **Switching languages:** open files from two languages with `:edit`, go back and forth, and check `,md` still works.
