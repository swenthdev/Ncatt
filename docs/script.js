(() => {
  "use strict";

  const root = document.documentElement;
  const STORE = "ncatt-docs";

  /* ---------- preferences ---------- */

  const prefs = (() => {
    try {
      return JSON.parse(localStorage.getItem(STORE) || "{}");
    } catch (_) {
      return {};
    }
  })();

  const savePref = (key, value) => {
    prefs[key] = value;
    try {
      localStorage.setItem(STORE, JSON.stringify(prefs));
    } catch (_) {}
  };

  const lang = () => root.dataset.lang || "es";
  const t = (obj) => (typeof obj === "string" ? obj : obj[lang()] ?? obj.es);

  /* ---------- data ---------- */

  const CATS = {
    general: { es: "General", en: "General", c: "var(--overlay2)" },
    buffers: { es: "Buffers", en: "Buffers", c: "var(--teal)" },
    find: { es: "Buscar", en: "Find", c: "var(--mauve)" },
    lsp: { es: "LSP", en: "LSP", c: "var(--blue)" },
    completion: { es: "Completado", en: "Completion", c: "var(--sky)" },
    diagnostics: { es: "Diagnósticos", en: "Diagnostics", c: "var(--yellow)" },
    git: { es: "Git", en: "Git", c: "var(--peach)" },
    debug: { es: "Depuración", en: "Debugging", c: "var(--red)" },
  };

  // [category, keys (array = alternatives), es, en, mode]
  const KEYMAPS = [
    ["general", ["<C-s>"], "Guardar archivo", "Save file", "n i v"],
    ["general", ["<leader>h"], "Quitar el resaltado de búsqueda", "Clear search highlight", "n"],
    ["general", ["J", "K"], "Mover la selección abajo / arriba", "Move selection down / up", "v"],
    ["general", ["<", ">"], "Indentar sin perder la selección", "Indent and keep the selection", "v"],
    ["general", ["<C-h>", "<C-j>", "<C-k>", "<C-l>"], "Moverse entre splits y paneles de tmux", "Move between splits and tmux panes", "n"],
    ["general", ["<C-n>"], "Neo-tree desde la raíz del proyecto", "Neo-tree from the project root", "n"],
    ["general", ["<leader>?"], "Atajos de este buffer (which-key)", "Keymaps of this buffer (which-key)", "n"],
    ["general", ["<leader>m"], "Historial de notificaciones", "Notification history", "n"],
    ["general", ["<leader>uc"], "Activar / desactivar el contexto fijo", "Toggle sticky context", "n"],
    ["general", ["<leader>uf"], "Activar / desactivar formateo al guardar", "Toggle format on save", "n"],
    ["general", ["<leader>gf"], "Formatear archivo o selección", "Format file or selection", "n v"],
    ["general", ["<Esc><Esc>"], "Salir del modo terminal", "Exit terminal mode", "t"],

    ["buffers", ["<S-l>", "<S-h>"], "Buffer siguiente / anterior", "Next / previous buffer", "n"],
    ["buffers", ["<leader>bn", "<leader>bp"], "Ciclar buffers (bufferline)", "Cycle buffers (bufferline)", "n"],
    ["buffers", ["<leader>bd"], "Cerrar el buffer actual", "Close current buffer", "n"],
    ["buffers", ["<leader>bo"], "Cerrar los demás buffers", "Close other buffers", "n"],
    ["buffers", ["<leader>br", "<leader>bl"], "Cerrar buffers a la derecha / izquierda", "Close buffers to the right / left", "n"],
    ["buffers", ["<leader>b1", "<leader>b5"], "Ir al buffer 1 … 5", "Go to buffer 1 … 5", "n"],
    ["buffers", ["<leader>bf"], "Buffers en Neo-tree flotante", "Buffers in a floating Neo-tree", "n"],

    ["find", ["<C-p>"], "Buscar archivos", "Find files", "n"],
    ["find", ["<leader>fg"], "Buscar texto (live grep)", "Live grep", "n"],
    ["find", ["<leader><leader>"], "Archivos recientes", "Recent files", "n"],
    ["find", ["<leader>fb"], "Buscar buffers", "Find buffers", "n"],
    ["find", ["<leader>f/"], "Buscar en este archivo", "Search in this file", "n"],
    ["find", ["<leader>fs"], "Buscar la palabra bajo el cursor", "Search word under cursor", "n"],
    ["find", ["<leader>fc"], "Archivos desde la carpeta del archivo actual", "Files from the current file's folder", "n"],
    ["find", ["<leader>fr", "<leader>fR"], "Archivos / texto desde /", "Files / text from /", "n"],
    ["find", ["<leader>fG"], "Archivos cambiados en Git", "Git changed files", "n"],
    ["find", ["<leader>ft"], "Buscar TODOs", "Find TODOs", "n"],
    ["find", ["<leader>fh"], "Buscar en la ayuda", "Find help", "n"],
    ["find", ["<leader>fk"], "Buscar atajos", "Find keymaps", "n"],
    ["find", ["<leader>fx"], "Buscar diagnósticos", "Find diagnostics", "n"],
    ["find", ["<leader>fp"], "Reabrir el último buscador", "Reopen last picker", "n"],

    ["lsp", ["K"], "Documentación flotante", "Hover documentation", "n"],
    ["lsp", ["gd"], "Ir a la definición", "Go to definition", "n"],
    ["lsp", ["gD"], "Ir a la declaración", "Go to declaration", "n"],
    ["lsp", ["gi"], "Ir a la implementación", "Go to implementation", "n"],
    ["lsp", ["gy"], "Ir a la definición de tipo", "Go to type definition", "n"],
    ["lsp", ["<leader>gr"], "Referencias", "References", "n"],
    ["lsp", ["<leader>ca"], "Acción de código", "Code action", "n v"],
    ["lsp", ["<leader>rn"], "Renombrar símbolo", "Rename symbol", "n"],
    ["lsp", ["<leader>fd", "<leader>fw"], "Símbolos del documento / del proyecto", "Document / workspace symbols", "n"],
    ["lsp", ["<leader>e"], "Diagnóstico de la línea", "Line diagnostics", "n"],
    ["lsp", ["<C-k>"], "Ayuda de la firma", "Signature help", "i"],
    ["lsp", ["<leader>uh"], "Activar / desactivar inlay hints", "Toggle inlay hints", "n"],

    ["completion", ["<C-Space>"], "Abrir el autocompletado", "Trigger completion", "i"],
    ["completion", ["<CR>"], "Confirmar la sugerencia", "Confirm suggestion", "i"],
    ["completion", ["<Tab>", "<S-Tab>"], "Siguiente / anterior sugerencia o salto de snippet", "Next / previous item or snippet jump", "i s"],
    ["completion", ["<C-e>"], "Cerrar el autocompletado", "Close completion", "i"],
    ["completion", ["<C-b>", "<C-f>"], "Desplazar la documentación", "Scroll documentation", "i"],
    ["completion", ["<C-l>", "<C-j>"], "Saltar adelante / atrás en un snippet", "Jump forward / back in a snippet", "i s"],

    ["diagnostics", ["<leader>xx"], "Diagnósticos del proyecto (Trouble)", "Project diagnostics (Trouble)", "n"],
    ["diagnostics", ["<leader>xb"], "Diagnósticos de este archivo", "Diagnostics of this file", "n"],
    ["diagnostics", ["<leader>xs"], "Esquema de símbolos", "Symbols outline", "n"],
    ["diagnostics", ["<leader>xq"], "Lista quickfix", "Quickfix list", "n"],
    ["diagnostics", ["<leader>xt"], "Lista de TODOs", "TODO list", "n"],
    ["diagnostics", ["]t", "[t"], "TODO siguiente / anterior", "Next / previous TODO", "n"],

    ["git", ["]h", "[h"], "Cambio (hunk) siguiente / anterior", "Next / previous hunk", "n"],
    ["git", ["<leader>gs"], "Preparar el cambio (stage hunk)", "Stage hunk", "n v"],
    ["git", ["<leader>gR"], "Descartar el cambio (reset hunk)", "Reset hunk", "n v"],
    ["git", ["<leader>gS"], "Preparar el archivo completo", "Stage file", "n"],
    ["git", ["<leader>gp"], "Vista previa del cambio", "Preview hunk", "n"],
    ["git", ["<leader>gb"], "Blame de la línea", "Blame line", "n"],
    ["git", ["<leader>gt"], "Blame en línea activado / desactivado", "Toggle inline blame", "n"],
    ["git", ["<leader>gv"], "Vista de diferencias (Diffview)", "Diff view (Diffview)", "n"],
    ["git", ["<leader>gh", "<leader>gH"], "Historial del archivo / del repositorio", "File / repository history", "n"],
    ["git", ["<leader>gq"], "Cerrar Diffview", "Close Diffview", "n"],
    ["git", ["<leader>lg"], "Abrir LazyGit", "Open LazyGit", "n"],
    ["git", ["<leader>lf"], "LazyGit del repo del archivo actual", "LazyGit for the current file's repo", "n"],

    ["debug", ["<F5>"], "Iniciar / continuar", "Start / continue", "n"],
    ["debug", ["<F10>"], "Paso por encima", "Step over", "n"],
    ["debug", ["<F11>", "<F12>"], "Entrar / salir de la función", "Step into / out", "n"],
    ["debug", ["<leader>db"], "Punto de interrupción", "Toggle breakpoint", "n"],
    ["debug", ["<leader>dB"], "Punto de interrupción condicional", "Conditional breakpoint", "n"],
    ["debug", ["<leader>dc"], "Ejecutar hasta el cursor", "Run to cursor", "n"],
    ["debug", ["<leader>dr"], "REPL de depuración", "Debug REPL", "n"],
    ["debug", ["<leader>du"], "Interfaz de depuración", "Debug UI", "n"],
    ["debug", ["<leader>dt"], "Detener la depuración", "Stop debugging", "n"],
  ];

  const PLUGIN_GROUPS = [
    {
      icon: "bx-palette", c: "var(--mauve)", title: { es: "Interfaz", en: "Interface" },
      items: [
        ["catppuccin/nvim", "catppuccin.lua", "Tema principal: Mocha en oscuro, Latte en claro.", "Main theme: Mocha when dark, Latte when light."],
        ["goolord/alpha-nvim", "alpha.lua", "Pantalla de inicio.", "Startup dashboard."],
        ["akinsho/bufferline.nvim", "bufferline.lua", "Barra superior de buffers con iconos.", "Top buffer bar with icons."],
        ["nvim-lualine/lualine.nvim", "lualine.lua", "Barra de estado inferior.", "Bottom statusline."],
        ["folke/noice.nvim", "noice.lua", "Línea de comandos y mensajes flotantes.", "Floating cmdline and messages."],
        ["rcarriga/nvim-notify", "notify.lua", "Notificaciones animadas.", "Animated notifications."],
        ["lukas-reineke/indent-blankline.nvim", "indent-blank-line.lua", "Guías de indentación.", "Indent guides."],
        ["brenoprata10/nvim-highlight-colors", "editor.lua", "Muestra los colores dentro del código.", "Shows colours inline in code."],
      ],
    },
    {
      icon: "bx-compass", c: "var(--teal)", title: { es: "Navegación", en: "Navigation" },
      items: [
        ["nvim-neo-tree/neo-tree.nvim", "neo-tree.lua", "Explorador de archivos.", "File explorer."],
        ["nvim-telescope/telescope.nvim", "telescope.lua", "Buscador de archivos, texto y más (fzf nativo).", "Finder for files, text and more (native fzf)."],
        ["nvim-telescope/telescope-ui-select.nvim", "telescope.lua", "vim.ui.select con Telescope.", "vim.ui.select through Telescope."],
        ["alexghergh/nvim-tmux-navigation", "nvim-tmux-navigation.lua", "Ctrl+hjkl entre Neovim y tmux.", "Ctrl+hjkl across Neovim and tmux."],
        ["folke/which-key.nvim", "editor.lua", "Muestra qué teclas siguen a un prefijo.", "Shows which keys follow a prefix."],
        ["Shatur/neovim-session-manager", "neovim-session-manager.lua", "Guarda y restaura sesiones.", "Saves and restores sessions."],
      ],
    },
    {
      icon: "bx-code-alt", c: "var(--blue)", title: { es: "LSP y completado", en: "LSP & completion" },
      items: [
        ["williamboman/mason.nvim", "lsp-config.lua", "Instala servidores, formateadores y depuradores.", "Installs servers, formatters and debuggers."],
        ["williamboman/mason-lspconfig.nvim", "lsp-config.lua", "Instala y activa los servidores LSP.", "Installs and enables the LSP servers."],
        ["neovim/nvim-lspconfig", "lsp-config.lua", "Configuración de servidores con vim.lsp.config().", "Server configs through vim.lsp.config()."],
        ["b0o/SchemaStore.nvim", "lsp-config.lua", "Esquemas JSON/YAML (package.json, workflows…).", "JSON/YAML schemas (package.json, workflows…)."],
        ["hrsh7th/nvim-cmp", "completions.lua", "Autocompletado: LSP, buffer, rutas, cmdline.", "Completion: LSP, buffer, paths, cmdline."],
        ["L3MON4D3/LuaSnip", "completions.lua", "Snippets, con friendly-snippets.", "Snippets, with friendly-snippets."],
        ["onsails/lspkind.nvim", "completions.lua", "Iconos en el menú de autocompletado.", "Icons in the completion menu."],
        ["folke/lazydev.nvim", "lazydev.lua", "Mejor LSP para configurar Neovim en Lua.", "Better LSP for Neovim Lua config."],
      ],
    },
    {
      icon: "bx-file-blank", c: "var(--green)", title: { es: "Edición", en: "Editing" },
      items: [
        ["nvim-treesitter/nvim-treesitter", "treesitter.lua", "Resaltado e indentación por árbol sintáctico.", "Syntax-tree highlighting and indent."],
        ["nvim-treesitter/nvim-treesitter-context", "editor.lua", "Fija arriba la función en la que estás.", "Pins the current function at the top."],
        ["windwp/nvim-ts-autotag", "treesitter.lua", "Cierra y renombra etiquetas HTML/JSX.", "Closes and renames HTML/JSX tags."],
        ["windwp/nvim-autopairs", "autopairs.lua", "Cierra (), {}, [] y comillas.", "Closes (), {}, [] and quotes."],
        ["kylechui/nvim-surround", "editor.lua", "Añade, cambia o quita lo que rodea un texto.", "Add, change or delete surroundings."],
        ["folke/todo-comments.nvim", "editor.lua", "Resalta y lista TODO, FIX, NOTE…", "Highlights and lists TODO, FIX, NOTE…"],
        ["stevearc/conform.nvim", "formatting.lua", "Formateo por lenguaje.", "Per-language formatting."],
        ["folke/trouble.nvim", "editor.lua", "Paneles de diagnósticos, símbolos y quickfix.", "Diagnostics, symbols and quickfix panels."],
      ],
    },
    {
      icon: "bx-git-branch", c: "var(--peach)", title: { es: "Git", en: "Git" },
      items: [
        ["lewis6991/gitsigns.nvim", "git-stuff.lua", "Cambios en el margen, hunks y blame.", "Gutter changes, hunks and blame."],
        ["tpope/vim-fugitive", "git-stuff.lua", "Comandos :Git dentro de Neovim.", ":Git commands inside Neovim."],
        ["sindrets/diffview.nvim", "git-stuff.lua", "Diferencias lado a lado e historial.", "Side-by-side diffs and history."],
        ["kdheepak/lazygit.nvim", "editor.lua", "LazyGit en una ventana flotante.", "LazyGit in a floating window."],
      ],
    },
    {
      icon: "bx-bug", c: "var(--red)", title: { es: "Depuración", en: "Debugging" },
      items: [
        ["mfussenegger/nvim-dap", "debug.lua", "Cliente del Debug Adapter Protocol.", "Debug Adapter Protocol client."],
        ["rcarriga/nvim-dap-ui", "debug.lua", "Paneles de variables, pila y consola.", "Variables, stack and console panels."],
        ["theHamsta/nvim-dap-virtual-text", "debug.lua", "Valores de variables junto al código.", "Variable values next to the code."],
        ["jay-babu/mason-nvim-dap.nvim", "debug.lua", "Instala los adaptadores con Mason.", "Installs the adapters with Mason."],
      ],
    },
  ];

  const LSP_SERVERS = [
    ["ts_ls", "TypeScript · JavaScript", "var(--blue)"],
    ["html", "HTML", "var(--peach)"],
    ["cssls", "CSS", "var(--sapphire)"],
    ["jsonls", "JSON", "var(--yellow)"],
    ["jdtls", "Java", "var(--maroon)"],
    ["rust_analyzer", "Rust", "var(--peach)"],
    ["gopls", "Go", "var(--sky)"],
    ["clangd", "C · C++", "var(--blue)"],
    ["pyright", "Python", "var(--yellow)"],
    ["intelephense", "PHP", "var(--lavender)"],
    ["bashls", "Bash", "var(--green)"],
    ["yamlls", "YAML", "var(--red)"],
    ["dockerls", "Dockerfile", "var(--sapphire)"],
    ["sqlls", "SQL", "var(--teal)"],
    ["taplo", "TOML", "var(--peach)"],
    ["terraformls", "Terraform", "var(--mauve)"],
    ["marksman", "Markdown", "var(--text)"],
    ["lemminx", "XML · SVG", "var(--flamingo)"],
    ["lua_ls", "Lua", "var(--blue)"],
    ["qmlls", "QML (Qt)", "var(--green)"],
  ];

  /* ---------- helpers ---------- */

  const $ = (sel, ctx = document) => ctx.querySelector(sel);
  const $$ = (sel, ctx = document) => Array.from(ctx.querySelectorAll(sel));

  const el = (tag, attrs = {}, children = []) => {
    const node = document.createElement(tag);
    Object.entries(attrs).forEach(([k, v]) => {
      if (k === "text") node.textContent = v;
      else if (k === "style") node.style.cssText = v;
      else node.setAttribute(k, v);
    });
    [].concat(children).forEach((child) => child && node.append(child));
    return node;
  };

  const normalize = (s) =>
    s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").trim();

  const toast = (() => {
    const node = $(".toast");
    let timer;
    return (msg) => {
      node.textContent = msg;
      node.classList.add("show");
      clearTimeout(timer);
      timer = setTimeout(() => node.classList.remove("show"), 1600);
    };
  })();

  // "<leader>gf" -> [Space] [g] [f]
  const renderKeys = (combo) => {
    const frag = document.createDocumentFragment();
    let rest = combo;
    if (rest.startsWith("<leader>")) {
      frag.append(el("kbd", { text: "Space" }));
      rest = rest.slice(8);
      if (rest === "<leader>") {
        frag.append(el("kbd", { text: "Space" }));
        return frag;
      }
      [...rest].forEach((ch) => frag.append(el("kbd", { text: ch })));
      return frag;
    }
    const tokens = rest.match(/<[^>]+>|./g) || [];
    tokens.forEach((tok) => {
      let label = tok;
      const m = tok.match(/^<(.+)>$/);
      if (m) {
        label = m[1]
          .replace(/^C-/i, "Ctrl+")
          .replace(/^S-/i, "Shift+")
          .replace(/^CR$/i, "Enter")
          .replace(/^Esc$/i, "Esc");
        label = label.replace(/Ctrl\+(\w)$/, (_, c) => "Ctrl+" + c.toLowerCase());
      }
      frag.append(el("kbd", { text: label }));
    });
    return frag;
  };

  /* ---------- theme ---------- */

  const setTheme = (latte) => {
    root.classList.toggle("latte", latte);
    $('meta[name="theme-color"]').setAttribute("content", latte ? "#eff1f5" : "#1e1e2e");
  };

  $(".theme-btn").addEventListener("click", () => {
    const latte = !root.classList.contains("latte");
    setTheme(latte);
    savePref("theme", latte ? "latte" : "mocha");
  });
  setTheme(root.classList.contains("latte"));

  /* ---------- language ---------- */

  const applyLanguage = (code) => {
    root.lang = code;
    root.dataset.lang = code;
    const search = $("#search");
    search.placeholder = search.dataset["ph" + (code === "en" ? "En" : "Es")];
    search.setAttribute("aria-label", code === "en" ? "Search" : "Buscar");
    renderPlugins();
    renderCats();
    renderKeymaps();
  };

  $(".lang-btn").addEventListener("click", () => {
    const next = lang() === "es" ? "en" : "es";
    savePref("lang", next);
    applyLanguage(next);
  });

  /* ---------- plugins + LSP ---------- */

  function renderPlugins() {
    const host = $("#plugin-groups");
    host.replaceChildren(
      ...PLUGIN_GROUPS.map((group) =>
        el("div", { class: "plugin-group", style: `--c:${group.c}` }, [
          el("h3", {}, [el("i", { class: `bx ${group.icon}` }), t(group.title)]),
          el(
            "div",
            { class: "plugin-grid" },
            group.items.map(([repo, file, es, en]) =>
              el(
                "a",
                {
                  class: "plugin",
                  href: `https://github.com/${repo}`,
                  target: "_blank",
                  rel: "noopener noreferrer",
                },
                [
                  el("span", { class: "p-name", text: repo.split("/")[1] }),
                  el("span", { class: "p-desc", text: lang() === "en" ? en : es }),
                  el("span", { class: "p-file", text: `lua/plugins/${file}` }),
                ]
              )
            )
          ),
        ])
      )
    );
  }

  $("#lsp-chips").replaceChildren(
    ...LSP_SERVERS.map(([name, langName, c]) =>
      el("span", { class: "chip", style: `--c:${c}` }, [el("b", { text: name }), langName])
    )
  );

  /* ---------- keymap explorer ---------- */

  let activeCat = "all";
  const filterInput = $("#keymap-filter");

  function renderCats() {
    const host = $("#keymap-cats");
    const all = { es: "Todos", en: "All" };
    const buttons = [["all", all], ...Object.entries(CATS)].map(([id, label]) => {
      const btn = el("button", {
        type: "button",
        "data-cat": id,
        "aria-pressed": String(id === activeCat),
        text: t(label),
      });
      if (id === activeCat) btn.classList.add("active");
      btn.addEventListener("click", () => {
        activeCat = id;
        renderCats();
        renderKeymaps();
      });
      return btn;
    });
    host.replaceChildren(...buttons);
  }

  function keymapText(row) {
    const [cat, keys, es, en] = row;
    const readable = keys.join(" ").replace(/<leader>/g, "space ");
    return normalize(`${keys.join(" ")} ${readable} ${es} ${en} ${CATS[cat].es} ${CATS[cat].en}`);
  }

  function renderKeymaps() {
    const q = normalize(filterInput.value);
    const rows = KEYMAPS.filter(
      (row) => (activeCat === "all" || row[0] === activeCat) && (!q || keymapText(row).includes(q))
    );

    $("#keymap-body").replaceChildren(
      ...rows.map(([cat, keys, es, en, mode]) => {
        const keyCell = el("td");
        keys.forEach((combo, i) => {
          if (i) keyCell.append(el("span", { class: "sep", text: "/" }));
          keyCell.append(renderKeys(combo));
        });
        const action = el("td", {}, [lang() === "en" ? en : es]);
        if (activeCat === "all") {
          action.append(el("span", { class: "cat", style: `--c:${CATS[cat].c}`, text: t(CATS[cat]) }));
        }
        return el("tr", {}, [keyCell, action, el("td", { text: mode })]);
      })
    );
    $("#keymap-empty").hidden = rows.length > 0;
  }

  filterInput.addEventListener("input", renderKeymaps);

  // links like <a href="#atajos" data-filter="debug"> preselect a category
  $$("a[data-filter]").forEach((a) =>
    a.addEventListener("click", () => {
      activeCat = a.dataset.filter;
      filterInput.value = "";
      renderCats();
      renderKeymaps();
    })
  );

  /* ---------- screenshots ---------- */

  const SHOT_SIZES = {
    ncatt: { mocha: [1836, 1080], latte: [1836, 1080] },
    "neo-tree": { mocha: [1836, 1080], latte: [1836, 1080] },
    split: { mocha: [1836, 1080], latte: [1836, 1080] },
  };

  $$(".tab").forEach((tab) =>
    tab.addEventListener("click", () => {
      $$(".tab").forEach((x) => {
        x.classList.toggle("active", x === tab);
        x.setAttribute("aria-selected", String(x === tab));
      });
      const shot = tab.dataset.shot;
      $(".gallery-title").textContent = shot === "ncatt" ? "nvim" : `nvim — ${shot}`;
      $$(".gallery img").forEach((img) => {
        const flavor = img.dataset.flavor;
        const [w, h] = SHOT_SIZES[shot][flavor];
        img.src = `./assets/${shot}-${flavor}.png`;
        img.width = w;
        img.height = h;
        img.alt = `${tab.textContent.trim()} (${flavor})`;
      });
    })
  );

  /* ---------- copy buttons ---------- */

  $$(".copy-btn").forEach((btn) =>
    btn.addEventListener("click", async () => {
      const code = btn.closest(".code-block").querySelector("code");
      const text = code.innerText
        .split("\n")
        .map((line) => line.replace(/^\$\s?/, ""))
        .join("\n")
        .trim();
      try {
        await navigator.clipboard.writeText(text);
        btn.classList.add("done");
        btn.firstElementChild.className = "bx bx-check";
        toast(lang() === "en" ? "Copied to clipboard" : "Copiado al portapapeles");
        setTimeout(() => {
          btn.classList.remove("done");
          btn.firstElementChild.className = "bx bx-copy";
        }, 1500);
      } catch (_) {
        toast(lang() === "en" ? "Could not copy" : "No se pudo copiar");
      }
    })
  );

  /* ---------- heading anchors ---------- */

  $$(".doc-section").forEach((section) => {
    const h2 = $("h2", section);
    if (!h2) return;
    h2.append(el("a", { class: "anchor", href: `#${section.id}`, "aria-label": "#", text: "#" }));
  });

  /* ---------- sidebar (mobile) ---------- */

  const sidebar = $("#sidebar");
  const backdrop = $(".sidebar-backdrop");
  const menuBtn = $(".menu-btn");

  const setMenu = (open) => {
    sidebar.classList.toggle("open", open);
    backdrop.hidden = !open;
    menuBtn.setAttribute("aria-expanded", String(open));
    menuBtn.firstElementChild.className = open ? "bx bx-x" : "bx bx-menu";
    document.body.classList.toggle("menu-open", open);
  };

  menuBtn.addEventListener("click", () => setMenu(!sidebar.classList.contains("open")));
  backdrop.addEventListener("click", () => setMenu(false));
  $$("a", sidebar).forEach((a) => a.addEventListener("click", () => setMenu(false)));
  matchMedia("(min-width: 961px)").addEventListener("change", (e) => e.matches && setMenu(false));

  /* ---------- scrollspy ---------- */

  const navLinks = new Map($$("a", sidebar).map((a) => [a.getAttribute("href").slice(1), a]));
  const sections = $$("main section[id]");

  const spy = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        navLinks.forEach((a) => a.classList.remove("active"));
        navLinks.get(entry.target.id)?.classList.add("active");
      });
    },
    { rootMargin: "-30% 0px -65% 0px" }
  );
  sections.forEach((s) => spy.observe(s));

  // at the very top the hero is the current section
  const markTop = () => {
    if (window.scrollY > 80) return;
    navLinks.forEach((a) => a.classList.remove("active"));
    navLinks.get("inicio")?.classList.add("active");
  };
  window.addEventListener("scroll", markTop, { passive: true });
  setTimeout(markTop, 50);

  /* ---------- global search ---------- */

  const searchInput = $("#search");
  const results = $(".search-results");
  let matches = [];
  let active = -1;

  const buildIndex = () => {
    const entries = [];
    sections.forEach((section) => {
      const h2 = $("h2", section) || $("h1", section);
      if (h2) {
        const visible = $$(lang() === "en" ? ".en" : ".es", h2)[0];
        entries.push({
          type: lang() === "en" ? "Section" : "Sección",
          c: "var(--mauve)",
          label: (visible || h2).textContent.replace("#", "").trim(),
          haystack: normalize(section.textContent),
          go: () => section.scrollIntoView(),
        });
      }
    });
    KEYMAPS.forEach((row) => {
      entries.push({
        type: lang() === "en" ? "Keymap" : "Atajo",
        c: "var(--blue)",
        label: lang() === "en" ? row[3] : row[2],
        sub: row[1].join(" ").replace(/<leader>/g, "␣"),
        haystack: keymapText(row),
        go: () => {
          activeCat = row[0];
          filterInput.value = "";
          renderCats();
          renderKeymaps();
          $("#atajos").scrollIntoView();
        },
      });
    });
    PLUGIN_GROUPS.forEach((group) =>
      group.items.forEach(([repo, file, es, en]) =>
        entries.push({
          type: "Plugin",
          c: "var(--green)",
          label: repo.split("/")[1],
          sub: file,
          haystack: normalize(`${repo} ${file} ${es} ${en}`),
          go: () => $("#plugins").scrollIntoView(),
        })
      )
    );
    return entries;
  };

  const score = (entry, q) => {
    const label = normalize(entry.label);
    if (label === q) return 4;
    if (label.startsWith(q)) return 3;
    if (label.includes(q)) return 2;
    if (entry.haystack.includes(q)) return 1;
    return 0;
  };

  const closeResults = () => {
    results.hidden = true;
    active = -1;
  };

  const choose = (entry) => {
    if (!entry) return;
    closeResults();
    searchInput.blur();
    entry.go();
  };

  const runSearch = () => {
    const q = normalize(searchInput.value);
    if (!q) {
      closeResults();
      return;
    }
    matches = buildIndex()
      .map((entry) => ({ entry, s: score(entry, q) }))
      .filter((x) => x.s > 0)
      .sort((a, b) => b.s - a.s)
      .slice(0, 8)
      .map((x) => x.entry);

    active = -1;
    if (!matches.length) {
      results.replaceChildren(
        el("div", { class: "r-empty", text: lang() === "en" ? "No results" : "Sin resultados" })
      );
    } else {
      results.replaceChildren(
        ...matches.map((entry) => {
          const btn = el("button", { type: "button", role: "option" }, [
            el("span", { class: "r-type", style: `--c:${entry.c}`, text: entry.type }),
            el("span", { text: entry.label }),
            entry.sub ? el("span", { class: "r-sub", text: entry.sub }) : null,
          ]);
          btn.addEventListener("click", () => choose(entry));
          return btn;
        })
      );
    }
    results.hidden = false;
  };

  const highlight = () =>
    $$("button", results).forEach((b, i) => b.classList.toggle("active", i === active));

  searchInput.addEventListener("input", runSearch);
  searchInput.addEventListener("focus", () => searchInput.value && runSearch());
  searchInput.addEventListener("keydown", (e) => {
    if (e.key === "Escape") {
      closeResults();
      searchInput.blur();
      return;
    }
    if (!matches.length || results.hidden) return;
    if (e.key === "ArrowDown") {
      e.preventDefault();
      active = (active + 1) % matches.length;
      highlight();
    } else if (e.key === "ArrowUp") {
      e.preventDefault();
      active = active <= 0 ? matches.length - 1 : active - 1;
      highlight();
    } else if (e.key === "Enter") {
      e.preventDefault();
      choose(matches[Math.max(active, 0)]);
    }
  });

  document.addEventListener("click", (e) => {
    if (!e.target.closest(".search")) closeResults();
  });

  // "/" or Ctrl+K focuses the search, like in Neovim and most docs sites
  document.addEventListener("keydown", (e) => {
    const typing = /INPUT|TEXTAREA/.test(document.activeElement.tagName);
    if ((e.key === "/" && !typing) || ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k")) {
      e.preventDefault();
      searchInput.focus();
      searchInput.select();
    }
    if (e.key === "Escape") setMenu(false);
  });

  /* ---------- init ---------- */

  applyLanguage(lang());
})();
