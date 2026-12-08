# 🧠 Ncatt

> Neovim configuration in Lua using `lazy.nvim`.

<p align="center"><img src="docs/logo/ncatt-logo-color.svg" height="140" alt="Ncatt" /></p>

📖 **Docs:** [ncatt.kooltrack.com](https://ncatt.kooltrack.com/)

[**English**](#english) | [**Español**](#espanol)

---

## English

### ✨ Overview

**Ncatt** is a modular Neovim setup built in **Lua** with **`lazy.nvim`**.
It is focused on a clean UI, LSP, Telescope, Neo-tree, Treesitter, Git tools, and a Catppuccin-based visual style.

### 📸 Screenshots

<p align="center">
  <img src="imgs/ncatt-latte.png" width="300" />
  <img src="imgs/ncatt-mocha.png" width="300" />
  <br />
  <img src="imgs/neo-tree-latte.png" width="300" />
  <img src="imgs/neo-tree-mocha.png" width="300" />
  <br />
  <img src="imgs/split-latte.png" width="300" />
  <img src="imgs/split-mocha.png" width="300" />
</p>

### ⚙️ Current baseline

- Recommended Neovim version: `0.11.3+`
- Plugin manager: `lazy.nvim`
- Lua helper: `lazydev.nvim`
- External tools: `git`, `node`, `npm`, `ripgrep`, `fd`, `unzip`, `make` + a C compiler (Treesitter parsers, fzf-native); `lazygit` is optional

### 🚀 What was refreshed

- Formatting moved from `none-ls` to `conform.nvim`; the formatters (stylua, prettier, ruff, goimports, shfmt, clang-format) are installed by Mason on first start
- LSP keymaps on attach, inlay hints, document highlight, JSON/YAML schemas, and QML support (`qmlls`, Qt's own language server)
- New helpers: which-key, Trouble, todo-comments, nvim-surround, sticky context, inline colour swatches, Diffview and LazyGit
- Debugging with `nvim-dap` (Go, Python, C/C++/Rust, Node) and its UI
- Snippets (`friendly-snippets`), path completion, Telescope 0.2 with the native fzf sorter
- Editor options: system clipboard, persistent undo, smart-case search, live `:s` preview
- Faster startup: LSP, completion and formatting load on demand
- `asm_lsp` was dropped from the automatic installs (Mason needs `cargo` to build it)

### ⌨️ Main keymaps

Leader is `Space`; press it and wait to see every keymap (which-key).

| Keys | Action |
|---|---|
| `Ctrl+p` / `Space f g` | Find files / search text |
| `Ctrl+n` | File tree (Neo-tree) |
| `gd` `gi` `gy` / `Space g r` | Definition, implementation, type / references |
| `Space c a` / `Space r n` | Code action / rename |
| `Space g f` / `Space u f` | Format / toggle format on save |
| `Space x x` | Diagnostics list (Trouble) |
| `Space l g` / `Space g v` | LazyGit / diff view |
| `]h` `[h` / `Space g s` | Next, previous git hunk / stage hunk |
| `F5` / `Space d b` | Start debugging / toggle breakpoint |
| `Shift+l` `Shift+h` / `Space b d` | Next, previous buffer / close buffer |

### 📁 Main structure

- `init.lua`: bootstraps `lazy.nvim` and starts the config
- `lua/vim-options.lua`: core editor options and base keymaps
- `lua/weckt-palette.lua`: the Catppuccin palette of the active flavour, shared by the UI plugins
- `lua/plugins/`: one file per plugin or feature area (`editor.lua`, `formatting.lua` and `debug.lua` are the new ones)
- `docs/HOW_NCATT_WORKS.md`: simple explanation of how Ncatt works

### 🎨 Theme

Ncatt follows `vim.o.background`: Catppuccin Mocha when dark, Latte when light.
`flavor.lua` (optional, written by a system theme switcher such as weckt) can set the background and `vim.g.weckt_colorscheme` before the plugins load.

### 🛠️ Installation

```bash
git clone https://github.com/swenthdev/Ncatt.git ~/.config/nvim
nvim
```

Then run `:Lazy sync` if needed.

### 📚 Extra notes

- Images live in [`imgs/`](imgs)
- Project guide: [`docs/HOW_NCATT_WORKS.md`](docs/HOW_NCATT_WORKS.md)

### 📝 License

This project is licensed under the **Ncatt Use and Improvement License v1.1** (*Licencia de Uso y Mejora*): personal use only, modifications welcome, no commercial use.
See `LICENSE.txt` for details.

---

## Español

### ✨ Resumen

**Ncatt** es una configuración modular de Neovim hecha en **Lua** con **`lazy.nvim`**.
Está enfocada en una interfaz limpia, LSP, Telescope, Neo-tree, Treesitter, herramientas Git y una apariencia basada en Catppuccin.

### 📸 Capturas

<p align="center">
  <img src="imgs/ncatt-latte.png" width="300" />
  <img src="imgs/ncatt-mocha.png" width="300" />
  <br />
  <img src="imgs/neo-tree-latte.png" width="300" />
  <img src="imgs/neo-tree-mocha.png" width="300" />
  <br />
  <img src="imgs/split-latte.png" width="300" />
  <img src="imgs/split-mocha.png" width="300" />
</p>

### ⚙️ Base actual

- Versión recomendada de Neovim: `0.11.3+`
- Gestor de plugins: `lazy.nvim`
- Ayudante para Lua: `lazydev.nvim`
- Herramientas externas: `git`, `node`, `npm`, `ripgrep`, `fd`, `unzip`, `make` y un compilador de C (parsers de Treesitter, fzf-native); `lazygit` es opcional

### 🚀 Qué se actualizó

- El formateo pasó de `none-ls` a `conform.nvim`; Mason instala los formateadores (stylua, prettier, ruff, goimports, shfmt, clang-format) en el primer arranque
- Atajos LSP al conectar el servidor, inlay hints, resaltado del símbolo, esquemas JSON/YAML y soporte para QML (`qmlls`, el servidor de Qt)
- Ayudas nuevas: which-key, Trouble, todo-comments, nvim-surround, contexto fijo, muestras de color en el código, Diffview y LazyGit
- Depuración con `nvim-dap` (Go, Python, C/C++/Rust, Node) y su interfaz
- Snippets (`friendly-snippets`), autocompletado de rutas, Telescope 0.2 con el ordenador nativo fzf
- Opciones del editor: portapapeles del sistema, undo persistente, búsqueda smart-case, vista previa de `:s`
- Arranque más rápido: LSP, autocompletado y formateo cargan bajo demanda
- `asm_lsp` salió de las instalaciones automáticas (Mason necesita `cargo` para compilarlo)

### ⌨️ Atajos principales

El líder es `Espacio`; púlsalo y espera para ver todos los atajos (which-key).

| Teclas | Acción |
|---|---|
| `Ctrl+p` / `Espacio f g` | Buscar archivos / buscar texto |
| `Ctrl+n` | Árbol de archivos (Neo-tree) |
| `gd` `gi` `gy` / `Espacio g r` | Definición, implementación, tipo / referencias |
| `Espacio c a` / `Espacio r n` | Acción de código / renombrar |
| `Espacio g f` / `Espacio u f` | Formatear / activar formateo al guardar |
| `Espacio x x` | Lista de diagnósticos (Trouble) |
| `Espacio l g` / `Espacio g v` | LazyGit / vista de diffs |
| `]h` `[h` / `Espacio g s` | Siguiente, anterior cambio de git / preparar cambio |
| `F5` / `Espacio d b` | Iniciar depuración / punto de interrupción |
| `Shift+l` `Shift+h` / `Espacio b d` | Buffer siguiente, anterior / cerrar buffer |

### 📁 Estructura principal

- `init.lua`: inicializa `lazy.nvim` y arranca la config
- `lua/vim-options.lua`: opciones base del editor y atajos principales
- `lua/weckt-palette.lua`: la paleta Catppuccin del sabor activo, compartida por los plugins de interfaz
- `lua/plugins/`: un archivo por plugin o área funcional (`editor.lua`, `formatting.lua` y `debug.lua` son los nuevos)
- `docs/HOW_NCATT_WORKS.md`: explicación simple de cómo funciona Ncatt

### 🎨 Tema

Ncatt sigue `vim.o.background`: Catppuccin Mocha en oscuro y Latte en claro.
`flavor.lua` (opcional, lo escribe un cambiador de tema del sistema como weckt) puede fijar el fondo y `vim.g.weckt_colorscheme` antes de cargar los plugins.

### 🛠️ Instalación

```bash
git clone https://github.com/swenthdev/Ncatt.git ~/.config/nvim
nvim
```

Luego ejecuta `:Lazy sync` si hace falta.

### 📚 Notas extra

- Las imágenes están en [`imgs/`](imgs)
- Guía del proyecto: [`docs/HOW_NCATT_WORKS.md`](docs/HOW_NCATT_WORKS.md)

### 📝 Licencia

Este proyecto está licenciado bajo la **Licencia de Uso y Mejora v1.1** de Ncatt: solo uso personal, se permiten modificaciones y no se permite el uso comercial.
Revisa `LICENSE.txt` para más detalles.
