{ theme, ... }:

with theme;

let
  name = "default";
in
{
  home.file.".config/nvim/colors/${name}.lua".text = ''
    vim.cmd("highlight clear")

    if vim.fn.exists("syntax_on") then
        vim.cmd("syntax reset")
    end

    vim.g.colors_name = "${name}"
    vim.o.background = "dark"
    vim.o.termguicolors = true

    local c = {
      base00 = "${base00}",
      base01 = "${base01}",
      base02 = "${base02}",
      base03 = "${base03}",
      base04 = "${base04}",
      base05 = "${base05}",
      base06 = "${base06}",
      base07 = "${base07}",
      base08 = "${base08}",
      base09 = "${base09}",
      base0A = "${base0A}",
      base0B = "${base0B}",
      base0C = "${base0C}",
      base0D = "${base0D}",
      base0E = "${base0E}",
      base0F = "${base0F}",
    }

    local function highlight(group, opts)
      if opts.link then
        local link_attrs = vim.api.nvim_get_hl(0, { name = opts.link, link = false }) or {}
        local new_opts = vim.tbl_deep_extend("force", {}, link_attrs, opts)
        new_opts.link = nil
        vim.api.nvim_set_hl(0, group, new_opts)
      else
        vim.api.nvim_set_hl(0, group, opts)
      end
    end

    -- Editor
    highlight("Directory", { fg = c.base0D })
    highlight("EndOfBuffer", { fg = c.base01 })
    highlight("Normal", { fg = c.base05 })
    highlight("NormalNC", { fg = c.base04 })
    highlight("Title", { fg = c.base0D, bold = true })

    -- Cursor
    highlight("ColorColumn", { bg = c.base01 })
    highlight("CursorColumn", { bg = c.base01 })
    highlight("Cursor", { fg = c.base00, bg = c.base05 })
    highlight("CursorIM", { fg = c.base00, bg = c.base05 })
    highlight("CursorLine", { bg = c.base01 })
    highlight("lCursor", { fg = c.base00, bg = c.base05 })

    -- Gutters
    highlight("CursorLineNr", { fg = c.base0A, bold = true })
    highlight("FoldColumn", { fg = c.base03 })
    highlight("Folded", { fg = c.base04, bg = c.base01 })
    highlight("LineNr", { fg = c.base03 })
    highlight("SignColumn", { fg = c.base01 })

    -- Splits
    highlight("StatusLine", { fg = c.base05, bg = c.base01 })
    highlight("StatusLineNC", { fg = c.base04, bg = c.base01 })
    highlight("VertSplit", { fg = c.base02 })
    highlight("WinBar", { fg = c.base05 })
    highlight("WinBarNC", { fg = c.base04, bg = c.base01 })
    highlight("WinSeparator", { fg = c.base02 })

    -- Floats
    highlight("FloatBorder", { fg = c.base03, bg = c.base01 })
    highlight("FloatTitle", { fg = c.base0D, bg = c.base01, bold = true })
    highlight("NormalFloat", { fg = c.base05, bg = c.base01 })

    -- Popup menu
    highlight("PmenuExtra", { fg = c.base04, bg = c.base01 })
    highlight("PmenuExtraSel", { fg = c.base0B, bg = c.base02, bold = true })
    highlight("Pmenu", { fg = c.base05, bg = c.base01 })
    highlight("PmenuKind", { fg = c.base0D })
    highlight("PmenuKindSel", { fg = c.base0D, bg = c.base02 })
    highlight("PmenuMatch", { fg = c.base0A, bold = true })
    highlight("PmenuSbar", { fg = c.base04, bg = c.base01 })
    highlight("PmenuSel", { fg = c.base06, bg = c.base02, bold = true })
    highlight("PmenuThumb", { fg = c.base03, bg = c.base03 })
    highlight("WildMenu", { fg = c.base00, bg = c.base0D })

    -- Search
    highlight("CurSearch", { fg = c.base00, bg = c.base0B, bold = true })
    highlight("IncSearch", { fg = c.base00, bg = c.base0A, bold = true })
    highlight("MatchParen", { fg = c.base0A, bg = c.base02, bold = true })
    highlight("QuickFixLine", { bg = c.base02 })
    highlight("Search", { fg = c.base00, bg = c.base09 })
    highlight("Substitute", { fg = c.base00, bg = c.base08 })
    highlight("Visual", { bg = c.base02 })
    highlight("VisualNOS", { bg = c.base02 })

    -- Diffs
    highlight("DiffAdded", { fg = c.base0B })
    highlight("DiffAdd", { fg = c.base00, bg = c.base0B })
    highlight("DiffChanged", { fg = c.base09 })
    highlight("DiffChange", { fg = c.base00, bg = c.base09 })
    highlight("DiffDelete", { fg = c.base00, bg = c.base08 })
    highlight("DiffRemoved", { fg = c.base08 })
    highlight("DiffText", { fg = c.base00, bg = c.base0A })

    -- Messages
    highlight("ErrorMsg", { fg = c.base08 })
    highlight("ModeMsg", { fg = c.base05 })
    highlight("MoreMsg", { fg = c.base0C })
    highlight("MsgArea", { fg = c.base05 })
    highlight("MsgSeparator", { fg = c.base03 })
    highlight("NvimInternalError", { fg = c.base00, bg = c.base08 })
    highlight("Question", { fg = c.base0D })
    highlight("WarningMsg", { fg = c.base0A })

    -- Tabs
    highlight("TabLineFill", { link = "TabLine" })
    highlight("TabLine", { link = "StatusLineNC" })
    highlight("TabLineSel", { link = "StatusLine" })

    -- Spelling
    highlight("SpellBad", { sp = c.base08, undercurl = true })
    highlight("SpellCap", { sp = c.base0A, undercurl = true })
    highlight("SpellLocal", { sp = c.base0C, undercurl = true })
    highlight("SpellRare", { sp = c.base0E, undercurl = true })

    -- Whitespace
    highlight("Conceal", {})
    highlight("NonText", { fg = c.base02 })
    highlight("SpecialKey", { fg = c.base03 })
    highlight("Whitespace", { fg = c.base02 })

    -- Terminal
    highlight("TermCursor", { fg = c.base00, bg = c.base05 })
    highlight("TermCursorNC", { fg = c.base00, bg = c.base04 })
    highlight("Terminal", { fg = c.base05 })

    -- Basic Formatting
    highlight("Bold", { bold = true })
    highlight("Debug", { fg = c.base08 })
    highlight("Italic", { italic = true })
    highlight("TooLong", { bg = c.base02 })
    highlight("Underlined", { underline = true })

    -- Core Syntax
    highlight("Boolean", { fg = c.base08 })
    highlight("Character", { fg = c.base0B })
    highlight("Comment", { fg = c.base04, italic = true })
    highlight("Conditional", { fg = c.base0E })
    highlight("Constant", { fg = c.base09 })
    highlight("Define", { fg = c.base0E })
    highlight("Delimiter", { fg = c.base04 })
    highlight("Error", { fg = c.base08, bg = c.base01 })
    highlight("Exception", { fg = c.base08 })
    highlight("Float", { link = "Number" })
    highlight("Function", { fg = c.base0D })
    highlight("Identifier", { fg = c.base05 })
    highlight("Include", { fg = c.base0E })
    highlight("Keyword", { fg = c.base0E })
    highlight("Label", { fg = c.base0C })
    highlight("Macro", { fg = c.base0C })
    highlight("Number", { fg = c.base09 })
    highlight("Operator", { fg = c.base0C })
    highlight("PreCondit", { fg = c.base0E })
    highlight("PreProc", { fg = c.base0E })
    highlight("Repeat", { fg = c.base0E })
    highlight("SpecialChar", { fg = c.base09 })
    highlight("SpecialComment", { fg = c.base0C, italic = true })
    highlight("Special", { fg = c.base0F, bold = true })
    highlight("Statement", { fg = c.base0E })
    highlight("StorageClass", { fg = c.base0A })
    highlight("String", { fg = c.base0B })
    highlight("Structure", { fg = c.base0A })
    highlight("Tag", { fg = c.base08 })
    highlight("Todo", { fg = c.base00, bg = c.base0A, bold = true })
    highlight("Typedef", { fg = c.base0A })
    highlight("Type", { fg = c.base0A })

    -- Help Pages
    highlight("helpHeader", { fg = c.base0E })
    highlight("helpHeadline", { fg = c.base0D, bold = true })
    highlight("helpHyperTextJump", { fg = c.base0C })
    highlight("helpSpecial", { fg = c.base09 })

    -- TreeSitter
    highlight("@attribute", { fg = c.base0A })
    highlight("@boolean", { link = "Boolean" })
    highlight("@character", { link = "Character" })
    highlight("@comment.error", { fg = c.base08, bold = true })
    highlight("@comment", { link = "Comment" })
    highlight("@comment.note", { fg = c.base0C, bold = true })
    highlight("@comment.todo", { link = "Todo" })
    highlight("@comment.warning", { fg = c.base0A, bold = true })
    highlight("@conditional", { link = "Conditional" })
    highlight("@constant.builtin", { fg = c.base06, bold = true })
    highlight("@constant", { link = "Constant" })
    highlight("@constant.macro", { fg = c.base09 })
    highlight("@constructor", { fg = c.base0A })
    highlight("@error", { fg = c.base08 })
    highlight("@exception", { link = "Exception" })
    highlight("@field", { fg = c.base06 })
    highlight("@float", { link = "Float" })
    highlight("@function.builtin", { fg = c.base0C })
    highlight("@function.call", { link = "Function" })
    highlight("@function", { link = "Function" })
    highlight("@function.macro", { fg = c.base0C })
    highlight("@include", { link = "Include" })
    highlight("@keyword.conditional", { link = "Conditional" })
    highlight("@keyword.exception", { link = "Exception" })
    highlight("@keyword.function", { fg = c.base0E })
    highlight("@keyword.import", { link = "Include" })
    highlight("@keyword", { link = "Keyword" })
    highlight("@keyword.operator", { fg = c.base0E })
    highlight("@keyword.repeat", { link = "Repeat" })
    highlight("@keyword.return", { fg = c.base08, italic = true })
    highlight("@label", { link = "Label" })
    highlight("@markup.code.block", { link = "markdownCodeBlock" })
    highlight("@markup.emphasis", { italic = true })
    highlight("@markup.environment", { link = "Macro" })
    highlight("@markup.environment.name", { link = "Type" })
    highlight("@markup.heading.1.markdown", { link = "markdownH1" })
    highlight("@markup.heading.2.markdown", { link = "markdownH1" })
    highlight("@markup.heading.3.markdown", { link = "markdownH1" })
    highlight("@markup.heading.4.markdown", { link = "markdownH1" })
    highlight("@markup.heading.5.markdown", { link = "markdownH1" })
    highlight("@markup.heading.6.markdown", { link = "markdownH1" })
    highlight("@markup.heading.7.markdown", { link = "markdownH1" })
    highlight("@markup.heading.8.markdown", { link = "markdownH1" })
    highlight("@markup.heading", { link = "Title" })
    highlight("@markup.heading.marker", { link = "markdownHeadingDelimiter" })
    highlight("@markup.italic", { italic = true })
    highlight("@markup.link.description", { fg = c.base04, underline = true, italic = true })
    highlight("@markup.link.destination", { link = "markdownUrl" })
    highlight("@markup.link.label.markdown_inline", { link = "markdownItalic" })
    highlight("@markup.link.label.symbol", { link = "markdownItalic" })
    highlight("@markup.link.label", { underline = true })
    highlight("@markup.link", { link = "markdownUrl" })
    highlight("@markup", { link = "Normal" })
    highlight("@markup.link.title", { link = "Title" })
    highlight("@markup.link.url", { link = "markdownUrl" })
    highlight("@markup.list.bullet", { link = "markdownListMarker" })
    highlight("@markup.list.checked", { link = "markdownListMarker" })
    highlight("@markup.list", { link = "markdownListMarker" })
    highlight("@markup.list.markdown", { link = "markdownListMarker" })
    highlight("@markup.list.ordered", { link = "markdownOrderedListMarker" })
    highlight("@markup.list.unchecked", { link = "markdownListMarker" })
    highlight("@markup.literal", { link = "markdownCode" })
    highlight("@markup.math", { link = "Special" })
    highlight("@markup.quote", { link = "markdownBlockquote" })
    highlight("@markup.raw", { link = "String" })
    highlight("@markup.raw.markdown_inline", { link = "String" })
    highlight("@markup.rule", { link = "Comment" })
    highlight("@markup.strikethrough", { strikethrough = true })
    highlight("@markup.strong", { bold = true })
    highlight("@markup.underline", { underline = true })
    highlight("@method.call", { fg = c.base0D })
    highlight("@method", { fg = c.base0D })
    highlight("@module.builtin", { fg = c.base0C })
    highlight("@module", { fg = c.base0C })
    highlight("@namespace", { fg = c.base0C })
    highlight("@number.date.effective", { fg = c.base0D })
    highlight("@number.date", { fg = c.base0C })
    highlight("@number.float", { link = "Float" })
    highlight("@number.interval", { fg = c.base09 })
    highlight("@number", { link = "Number" })
    highlight("@number.quantity", { fg = c.base0B })
    highlight("@number.quantity.negative", { fg = c.base08 })
    highlight("@number.status", { fg = c.base0C })
    highlight("@operator", { link = "Operator" })
    highlight("@property", { fg = c.base06 })
    highlight("@punctuation.bracket", { fg = c.base05 })
    highlight("@punctuation.delimiter", { link = "Delimiter" })
    highlight("@punctuation.special", { fg = c.base0F })
    highlight("@reference", { fg = c.base0D })
    highlight("@repeat", { link = "Repeat" })
    highlight("@string.escape", { fg = c.base0F })
    highlight("@string", { link = "String" })
    highlight("@string.regex", { fg = c.base0C })
    highlight("@string.regexp", { fg = c.base0C })
    highlight("@string.special", { link = "SpecialChar" })
    highlight("@symbol", { fg = c.base0F, bold = true })
    highlight("@tag.attribute", { fg = c.base0A })
    highlight("@tag.builtin.tsx", { link = "@tag" })
    highlight("@tag.delimiter", { fg = c.base04 })
    highlight("@tag", { fg = c.base08 })
    highlight("@text.emphasis", { fg = c.base0A, italic = true })
    highlight("@text", { fg = c.base05 })
    highlight("@text.literal.commodity", { fg = c.base0D })
    highlight("@text.literal", { fg = c.base0B })
    highlight("@text.strike", { fg = c.base04, strikethrough = true })
    highlight("@text.strong", { fg = c.base06, bold = true })
    highlight("@text.title", { fg = c.base0D, bold = true })
    highlight("@text.underline", { fg = c.base0A, underline = true })
    highlight("@text.uri", { fg = c.base0C, underline = true })
    highlight("@type.builtin", { fg = c.base0A })
    highlight("@type.definition", { link = "Typedef" })
    highlight("@type", { link = "Type" })
    highlight("@type.qualifier", { link = "Keyword" })
    highlight("@variable.builtin", { fg = c.base08 })
    highlight("@variable", { fg = c.base07 })
    highlight("@variable.member", { fg = c.base06 })
    highlight("@variable.parameter", { fg = c.base06 })

    -- Markdown
    highlight("markdownBlockquote", { fg = c.base04 })
    highlight("markdownBoldItalic", { bold = true, italic = true })
    highlight("markdownBold", { link = "Bold" })
    highlight("markdownCodeBlock", { link = "markdownCode" })
    highlight("markdownCodeDelimiter", { link = "markdownCode" })
    highlight("markdownCode", { link = "String" })
    highlight("markdownH1", { fg = c.base0D, bold = true })
    highlight("markdownH2", { link = "markdownH1" })
    highlight("markdownH3", { link = "markdownH1" })
    highlight("markdownH4", { link = "markdownH1" })
    highlight("markdownH5", { link = "markdownH1" })
    highlight("markdownH6", { link = "markdownH1" })
    highlight("markdownHeadingDelimiter", { link = "markdownH1" })
    highlight("markdownHeadingRule", { link = "markdownH1" })
    highlight("markdownItalic", { link = "Italic" })
    highlight("markdownListMarker", { fg = c.base08 })
    highlight("markdownOrderedListMarker", { fg = c.base08 })
    highlight("markdownRule", { link = "Comment" })
    highlight("markdownUrl", { fg = c.base0C, underline = true })

    -- LSP / Diagnostics Core
    highlight("DiagnosticError", { fg = c.base08 })
    highlight("DiagnosticFloatingError", { fg = c.base08 })
    highlight("DiagnosticFloatingHint", { fg = c.base04 })
    highlight("DiagnosticFloatingInfo", { fg = c.base0C })
    highlight("DiagnosticFloatingWarn", { fg = c.base0A })
    highlight("DiagnosticHint", { fg = c.base04 })
    highlight("DiagnosticInfo", { fg = c.base0C })
    highlight("DiagnosticOk", { fg = c.base0B })
    highlight("DiagnosticSignError", { fg = c.base08 })
    highlight("DiagnosticSignHint", { fg = c.base04 })
    highlight("DiagnosticSignInfo", { fg = c.base0C })
    highlight("DiagnosticSignWarn", { fg = c.base0A })
    highlight("DiagnosticUnderlineError", { sp = c.base08, undercurl = true })
    highlight("DiagnosticUnderlineHint", { sp = c.base04, undercurl = true })
    highlight("DiagnosticUnderlineInfo", { sp = c.base0C, undercurl = true })
    highlight("DiagnosticUnderlineWarn", { sp = c.base0A, undercurl = true })
    highlight("DiagnosticVirtualTextError", { fg = c.base08 })
    highlight("DiagnosticVirtualTextHint", { fg = c.base04 })
    highlight("DiagnosticVirtualTextInfo", { fg = c.base0C })
    highlight("DiagnosticVirtualTextWarn", { fg = c.base0A })
    highlight("DiagnosticWarn", { fg = c.base0A })
    highlight("HealthError", { fg = c.base08 })
    highlight("HealthSuccess", { fg = c.base0B })
    highlight("HealthWarning", { fg = c.base0A })

    -- LSP References
    highlight("LspCodeLens", { fg = c.base04 })
    highlight("LspReferenceRead", { bg = c.base02 })
    highlight("LspReferenceText", { bg = c.base02 })
    highlight("LspReferenceWrite", { bg = c.base02 })
    highlight("LspSignatureActiveParameter", { fg = c.base0A, bold = true })

    -- Semantic Tokens
    highlight("@lsp.mod.builtin", { link = "Special" })
    highlight("@lsp.mod.readonly", { link = "@constant" })
    highlight("@lsp.mod.typeHint", { link = "Type" })
    highlight("@lsp.type.boolean", { link = "@boolean" })
    highlight("@lsp.type.builtinConstant", { link = "@constant.builtin" })
    highlight("@lsp.type.builtinType", { link = "@type.builtin" })
    highlight("@lsp.type.class", { link = "Structure" })
    highlight("@lsp.type.comment", { link = "@comment" })
    highlight("@lsp.type.decorator", { link = "Decorator" })
    highlight("@lsp.type.decorator.markdown", { link = "Structure" })
    highlight("@lsp.type.enum", { link = "@type" })
    highlight("@lsp.type.enumMember", { link = "@constant" })
    highlight("@lsp.type.escapeSequence", { link = "@string.escape" })
    highlight("@lsp.type.formatSpecifier", { link = "@punctuation.special" })
    highlight("@lsp.type.function", { link = "Function" })
    highlight("@lsp.type.interface", { link = "@type" })
    highlight("@lsp.type.keyword", { link = "Keyword" })
    highlight("@lsp.type.macro", { link = "Macro" })
    highlight("@lsp.type.magicFunction", { link = "@function.builtin" })
    highlight("@lsp.type.method", { link = "@method" })
    highlight("@lsp.typemod.class.defaultLibrary", { link = "@type.builtin" })
    highlight("@lsp.typemod.enum.defaultLibrary", { link = "@type.builtin" })
    highlight("@lsp.typemod.enumMember.defaultLibrary", { link = "@constant.builtin" })
    highlight("@lsp.typemod.function.builtin", { link = "@function.builtin" })
    highlight("@lsp.typemod.function.defaultLibrary", { link = "@function.builtin" })
    highlight("@lsp.typemod.function.readonly", { link = "@method" })
    highlight("@lsp.typemod.keyword.async", { link = "Keyword" })
    highlight("@lsp.typemod.keyword.documentation", { link = "Special" })
    highlight("@lsp.typemod.macro.defaultLibrary", { link = "@function.builtin" })
    highlight("@lsp.typemod.method.defaultLibrary", { link = "@function.builtin" })
    highlight("@lsp.typemod.operator.controlFlow", { link = "@exception" })
    highlight("@lsp.typemod.operator.injected", { link = "@operator" })
    highlight("@lsp.typemod.string.injected", { link = "@string" })
    highlight("@lsp.typemod.variable.defaultLibrary", { link = "@variable.builtin" })
    highlight("@lsp.typemod.variable.global", { link = "@constant" })
    highlight("@lsp.typemod.variable.injected", { link = "@variable" })
    highlight("@lsp.typemod.variable.static", { link = "@constant" })
    highlight("@lsp.type.namespace", { link = "@namespace" })
    highlight("@lsp.type.number", { link = "@number" })
    highlight("@lsp.type.operator", { link = "@operator" })
    highlight("@lsp.type.parameter", { link = "@variable.parameter" })
    highlight("@lsp.type.property", { link = "@property" })
    highlight("@lsp.type.selfKeyword", { link = "@variable.builtin" })
    highlight("@lsp.type.selfParameter", { link = "@variable.builtin" })
    highlight("@lsp.type.string.rust", { link = "@string" })
    highlight("@lsp.type.struct", { link = "Structure" })
    highlight("@lsp.type.typeAlias", { link = "@type.definition" })
    highlight("@lsp.type.type", { link = "@type" })
    highlight("@lsp.type.typeParameter", { link = "Typedef" })
    highlight("@lsp.type.unresolvedReference", { link = "Error" })
    highlight("@lsp.type.variable", { link = "@variable" })

    -- nvim-cmp
    highlight("CmpItemAbbr", { fg = c.base05 })
    highlight("CmpItemAbbrMatch", { fg = c.base0D, bold = true })
    highlight("CmpItemAbbrMatchFuzzy", { fg = c.base0C, bold = true })
    highlight("CmpItemKindClass", { fg = c.base0A })
    highlight("CmpItemKindColor", { fg = c.base08 })
    highlight("CmpItemKindConstant", { fg = c.base09 })
    highlight("CmpItemKindConstructor", { fg = c.base0A })
    highlight("CmpItemKindEnum", { fg = c.base0A })
    highlight("CmpItemKindEnumMember", { fg = c.base09 })
    highlight("CmpItemKindEvent", { fg = c.base09 })
    highlight("CmpItemKindField", { fg = c.base06 })
    highlight("CmpItemKindFile", { fg = c.base05 })
    highlight("CmpItemKindFolder", { fg = c.base0D })
    highlight("CmpItemKindFunction", { fg = c.base0D })
    highlight("CmpItemKindInterface", { fg = c.base0A })
    highlight("CmpItemKindKeyword", { fg = c.base0E })
    highlight("CmpItemKindMethod", { fg = c.base0D })
    highlight("CmpItemKindModule", { fg = c.base0C })
    highlight("CmpItemKindOperator", { fg = c.base0C })
    highlight("CmpItemKindProperty", { fg = c.base06 })
    highlight("CmpItemKindReference", { fg = c.base0F })
    highlight("CmpItemKindSnippet", { fg = c.base0F })
    highlight("CmpItemKindStruct", { fg = c.base0A })
    highlight("CmpItemKindText", { fg = c.base0B })
    highlight("CmpItemKindTypeParameter", { fg = c.base0A })
    highlight("CmpItemKindUnit", { fg = c.base09 })
    highlight("CmpItemKindValue", { fg = c.base09 })
    highlight("CmpItemKindVariable", { fg = c.base05 })
    highlight("CmpItemMenu", { fg = c.base04, italic = true })

    -- blink.cmp
    highlight("BlinkCmpGhostText", { fg = c.base03 })
    highlight("BlinkCmpKindClass", { link = "CmpItemKindClass" })
    highlight("BlinkCmpKindColor", { link = "CmpItemKindColor" })
    highlight("BlinkCmpKindConstant", { link = "CmpItemKindConstant" })
    highlight("BlinkCmpKindConstructor", { link = "CmpItemKindConstructor" })
    highlight("BlinkCmpKindEnum", { link = "CmpItemKindEnum" })
    highlight("BlinkCmpKindEnumMember", { link = "CmpItemKindEnumMember" })
    highlight("BlinkCmpKindEvent", { link = "CmpItemKindEvent" })
    highlight("BlinkCmpKind", { fg = c.base05 })
    highlight("BlinkCmpKindField", { link = "CmpItemKindField" })
    highlight("BlinkCmpKindFile", { link = "CmpItemKindFile" })
    highlight("BlinkCmpKindFolder", { link = "CmpItemKindFolder" })
    highlight("BlinkCmpKindFunction", { link = "CmpItemKindFunction" })
    highlight("BlinkCmpKindInterface", { link = "CmpItemKindInterface" })
    highlight("BlinkCmpKindKeyword", { link = "CmpItemKindKeyword" })
    highlight("BlinkCmpKindMethod", { link = "CmpItemKindMethod" })
    highlight("BlinkCmpKindModule", { link = "CmpItemKindModule" })
    highlight("BlinkCmpKindOperator", { link = "CmpItemKindOperator" })
    highlight("BlinkCmpKindProperty", { link = "CmpItemKindProperty" })
    highlight("BlinkCmpKindReference", { link = "CmpItemKindReference" })
    highlight("BlinkCmpKindSnippet", { link = "CmpItemKindSnippet" })
    highlight("BlinkCmpKindStruct", { link = "CmpItemKindStruct" })
    highlight("BlinkCmpKindText", { link = "CmpItemKindText" })
    highlight("BlinkCmpKindTypeParameter", { link = "CmpItemKindTypeParameter" })
    highlight("BlinkCmpKindUnit", { link = "CmpItemKindUnit" })
    highlight("BlinkCmpKindValue", { link = "CmpItemKindValue" })
    highlight("BlinkCmpKindVariable", { link = "CmpItemKindVariable" })
    highlight("BlinkCmpLabelDeprecated", { fg = c.base04, strikethrough = true })
    highlight("BlinkCmpLabel", { link = "CmpItemAbbr" })
    highlight("BlinkCmpLabelMatch", { link = "CmpItemAbbrMatch" })
    highlight("BlinkCmpMenuBorder", { fg = c.base03, bg = c.base01 })
    highlight("BlinkCmpMenu", { fg = c.base05, bg = c.base01 })
    highlight("BlinkCmpMenuSelection", { fg = c.base00, bg = c.base0D, bold = true })
    highlight("BlinkCmpSource", { link = "CmpItemMenu" })

    -- blink.pairs
    highlight("BlinkPairsCyan", { fg = c.base0C })
    highlight("BlinkPairsPurple", { fg = c.base0E })
    highlight("BlinkPairsYellow", { fg = c.base0A })

    -- Gitsigns
    highlight("GitSignsAdd", { fg = c.base0B })
    highlight("GitSignsAddLn", { fg = c.base0B })
    highlight("GitSignsAddNr", { fg = c.base0B })
    highlight("GitSignsChange", { fg = c.base09 })
    highlight("GitSignsChangeLn", { fg = c.base09 })
    highlight("GitSignsChangeNr", { fg = c.base09 })
    highlight("GitSignsCurrentLineBlame", { link = "Comment" })
    highlight("GitSignsDelete", { fg = c.base08 })
    highlight("GitSignsDeleteLn", { fg = c.base08 })
    highlight("GitSignsDeleteNr", { fg = c.base08 })

    -- StatusLine
    highlight("StatusCommand", { fg = c.base00, bg = c.base0A })
    highlight("StatusInsert", { fg = c.base00, bg = c.base0B })
    highlight("StatusNormal", { fg = c.base00, bg = c.base0D })
    highlight("StatusReplace", { fg = c.base00, bg = c.base08 })
    highlight("StatusTerminal", { fg = c.base00, bg = c.base0C })
    highlight("StatusVisual", { fg = c.base00, bg = c.base0E })

    -- LuaLine
    highlight("LuaLineInsertA", { fg = c.base00, bg = c.base0B, bold = true })
    highlight("LuaLineNormalA", { fg = c.base00, bg = c.base0D, bold = true })
    highlight("LuaLineNormalB", { fg = c.base05, bg = c.base00 })
    highlight("LuaLineNormalC", { fg = c.base05, bg = c.base00 })
    highlight("LuaLineReplaceA", { fg = c.base00, bg = c.base08, bold = true })
    highlight("LuaLineVisualA", { fg = c.base00, bg = c.base0E, bold = true })

    -- Incline
    highlight("InclineNormal", { fg = c.base05, bg = c.base02 })
    highlight("InclineNormalNC", { fg = c.base04, bg = c.base01 })

    -- oil
    highlight("OilDir", { fg = c.base0D, bold = true })
    highlight("OilDirIcon", { fg = c.base0D })
    highlight("OilFile", { fg = c.base05 })
    highlight("OilLink", { fg = c.base0C })
    highlight("OilLinkTarget", { fg = c.base04, italic = true })
    highlight("OilOrphanLink", { fg = c.base08 })
    highlight("OilOrphanLinkTarget", { fg = c.base08, italic = true })
    highlight("OilSocket", { fg = c.base0E })
    highlight("OilCreate", { fg = c.base0B })
    highlight("OilDelete", { fg = c.base08 })
    highlight("OilMove", { fg = c.base09 })
    highlight("OilCopy", { fg = c.base0C })
    highlight("OilChange", { fg = c.base0A })
    highlight("OilRestore", { fg = c.base0B })
    highlight("OilPurge", { fg = c.base08, bold = true })
    highlight("OilTrash", { fg = c.base08 })
    highlight("OilTrashSourcePath", { fg = c.base04 })

    -- indent-blankline
    highlight("IblIndent", { fg = c.base01 })
    highlight("IblWhitespace", { fg = c.base01 })
    highlight("IblScope", { fg = c.base03 })

    -- fff
    highlight("FFFFileInfoSection", { link = "FloatTitle" })
    highlight("FFFFileInfoSeparator", { link = "FloatBorder" })
    highlight("FFFFileInfoLabel", { link = "Comment" })
    highlight("FFFFileInfoValue", { fg = c.base05 })
    highlight("FFFFileInfoValueDim", { link = "NonText" })
    highlight("FFFFileInfoSize", { link = "Number" })
    highlight("FFFFileInfoType", { link = "Type" })
    highlight("FFFFileInfoPath", { link = "Directory" })
    highlight("FFFFileInfoScorePos", { link = "DiagnosticOk" })
    highlight("FFFFileInfoScoreNeg", { link = "DiagnosticError" })
    highlight("FFFFileInfoTotalScore", { fg = c.base09, bold = true })
    highlight("FFFFileInfoMatchType", { fg = c.base0C, bold = true })
    highlight("FFFSelected", { bg = c.base02 })
    highlight("FFFSelectedActive", { fg = c.base06, bg = c.base02, bold = true })

    -- Terminal
    vim.g.terminal_color_0 = c.base01
    vim.g.terminal_color_1 = c.base08
    vim.g.terminal_color_2 = c.base0B
    vim.g.terminal_color_3 = c.base09
    vim.g.terminal_color_4 = c.base0D
    vim.g.terminal_color_5 = c.base0F
    vim.g.terminal_color_6 = c.base0E
    vim.g.terminal_color_7 = c.base07
    vim.g.terminal_color_8 = c.base02
    vim.g.terminal_color_9 = c.base08
    vim.g.terminal_color_10 = c.base0B
    vim.g.terminal_color_11 = c.base09
    vim.g.terminal_color_12 = c.base0D
    vim.g.terminal_color_13 = c.base0F
    vim.g.terminal_color_14 = c.base0E
    vim.g.terminal_color_15 = c.base06
  '';
}
